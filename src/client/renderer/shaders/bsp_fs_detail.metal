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

struct _1365
{
    int _m0[1];
};

struct _1382
{
    int _m0[1];
};

struct _3899
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3901
{
    int _m0;
    _3899 _m1[1];
};

struct _3931
{
    int _m0;
    _3899 _m1[1];
};

struct _3938
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _34162 = {};
constant float4 _36946 = {};

constant spvUnsafeArray<float2, 16> _3352 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4676 [[color(0)]];
    float m_4822 [[color(1)]];
};

struct main0_in
{
    float3 m_4644_m0 [[user(locn0)]];
    float3 m_4644_m1 [[user(locn1)]];
    float3 m_4644_m2 [[user(locn2)]];
    float3 m_4644_m3 [[user(locn3)]];
    float3 m_4644_m4 [[user(locn4)]];
    float3 m_4644_m5 [[user(locn5)]];
    float2 m_4644_m6 [[user(locn6)]];
    float3 m_4644_m7 [[user(locn7)]];
    float4 m_4644_m8 [[user(locn8)]];
    float3 m_4644_m9 [[user(locn9)]];
    float3 m_4644_m10 [[user(locn10)]];
    float m_4644_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _364& _366 [[buffer(0)]], constant _3938& _3940 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _3901& _3903 [[buffer(3)]], const device _3931& _3933 [[buffer(4)]], const device _1365& _1367 [[buffer(5)]], const device _1382& _1384 [[buffer(6)]], texture2d_array<float> _1015 [[texture(0)]], depth2d<float> _3087 [[texture(1)]], depth2d<float> _3098 [[texture(2)]], depth2d<float> _3109 [[texture(3)]], depth2d<float> _3120 [[texture(4)]], depth2d<float> _3131 [[texture(5)]], depth2d<float> _3138 [[texture(6)]], texture3d<float> _1441 [[texture(7)]], texture3d<float> _1456 [[texture(8)]], texturecube<float> _938 [[texture(9)]], texture2d<float> _1172 [[texture(10)]], texture2d<float> _1176 [[texture(11)]], texture2d<float> _4641 [[texture(12)]], texture2d_array<float> _4878 [[texture(13)]], depth2d_array<float> _2647 [[texture(14)]], texture2d<float> _2531 [[texture(15)]], sampler _1015Smplr [[sampler(0)]], sampler _3087Smplr [[sampler(1)]], sampler _3098Smplr [[sampler(2)]], sampler _3109Smplr [[sampler(3)]], sampler _3120Smplr [[sampler(4)]], sampler _3131Smplr [[sampler(5)]], sampler _3138Smplr [[sampler(6)]], sampler _1441Smplr [[sampler(7)]], sampler _1456Smplr [[sampler(8)]], sampler _938Smplr [[sampler(9)]], sampler _1172Smplr [[sampler(10)]], sampler _1176Smplr [[sampler(11)]], sampler _4641Smplr [[sampler(12)]], sampler _4878Smplr [[sampler(13)]], sampler _2647Smplr [[sampler(14)]], sampler _2531Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _286 _4644 = {};
    _4644._m0 = in.m_4644_m0;
    _4644._m1 = in.m_4644_m1;
    _4644._m2 = in.m_4644_m2;
    _4644._m3 = in.m_4644_m3;
    _4644._m4 = in.m_4644_m4;
    _4644._m5 = in.m_4644_m5;
    _4644._m6 = in.m_4644_m6;
    _4644._m7 = in.m_4644_m7;
    _4644._m8 = in.m_4644_m8;
    _4644._m9 = in.m_4644_m9;
    _4644._m10 = in.m_4644_m10;
    _4644._m11 = in.m_4644_m11;
    do
    {
        out.m_4822 = gl_FragCoord.z;
        if (_366._m25 != 0)
        {
            out.m_4676 = float4(1.0);
            break;
        }
        bool _4836 = _1039._m14 == 0;
        bool _4844;
        if (_4836)
        {
            _4844 = (_1039._m7 & 24576) != 0;
        }
        else
        {
            _4844 = _4836;
        }
        bool _4851;
        if (_4844)
        {
            _4851 = (_1039._m7 & 112) == 0;
        }
        else
        {
            _4851 = _4844;
        }
        bool _4857;
        if (_4851)
        {
            _4857 = _3940._m2 >= 0;
        }
        else
        {
            _4857 = _4851;
        }
        if (_4857)
        {
            float2 _4868 = gl_FragCoord.xy / float2(_366._m0.zw);
            float2 _36142;
            if (_3940._m3 != 0)
            {
                float2 _30572 = _4868;
                _30572.x = 1.0 - _4868.x;
                _36142 = _30572;
            }
            else
            {
                _36142 = _4868;
            }
            float3 _4886 = float3(_36142, float(_3940._m2));
            out.m_4676 = float4(_4878.sample(_4878Smplr, _4886.xy, uint(rint(_4886.z))).xyz, 1.0);
            break;
        }
        float _5455;
        float3 _4897 = fast::normalize(-_4644._m2);
        float _4901 = length(_4644._m2);
        float2 _4906;
        _4906.x = _1015.calculate_clamped_lod(_1015Smplr, _4644._m6);
        _4906.y = _1015.calculate_unclamped_lod(_1015Smplr, _4644._m6);
        float2 _34214;
        do
        {
            _5455 = _1039._m12;
            if (_5455 == 0.0)
            {
                _34214 = _4644._m6;
                break;
            }
            float _5654 = 1.0 - fast::clamp((_4901 - _366._m17) * 0.001953125, 0.0, 1.0);
            if (_5654 <= 0.0)
            {
                _34214 = _4644._m6;
                break;
            }
            float3 _5487 = fast::normalize(_4897 * float3x3(_4644._m4, _4644._m5, _4644._m3));
            float2 _5500 = ((_5487.xy / float2(fast::max(_5487.z, 0.100000001490116119384765625))) * _5455) * _5455;
            float _5506 = length(_5500) / exp2(_4906.y);
            float _5510 = fast::clamp((_5506 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5654;
            if (_5510 <= 0.0)
            {
                _34214 = _4644._m6;
                break;
            }
            float _5530 = fast::clamp(ceil(((_5506 * _5510) * 2.0) * _366._m20), 1.0, 64.0 * _366._m20);
            float2 _5540 = (_5500 * _5510) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy));
            float2 _5543 = _5540 / float2(_5530);
            float _5545 = 1.0 / _5530;
            float2 _5555 = _4644._m6 + (_5540 * (1.0 - _1039._m13));
            float3 _5679 = float3(_5555, 1.0);
            float _5672 = 1.0 - _1015.sample(_1015Smplr, _5679.xy, uint(rint(_5679.z)), level(_4906.y)).w;
            float _34200;
            float _34201;
            float _34204;
            float _34206;
            float2 _34210;
            float2 _34212;
            float2 _34212_copy;
            _34212 = _5555;
            _34210 = _5555;
            _34206 = 0.0;
            _34204 = _5672;
            _34201 = _5672;
            _34200 = 0.0;
            for (int _34199 = 0; (_34199 < int(_5530)) && (_34200 < _34201); )
            {
                float2 _5579 = _34212 - _5543;
                float3 _5697 = float3(_5579, 1.0);
                _34212_copy = _34212;
                _34212 = _5579;
                _34210 = _34212_copy;
                _34206 = _34200;
                _34204 = _34201;
                _34201 = 1.0 - _1015.sample(_1015Smplr, _5697.xy, uint(rint(_5697.z)), level(_4906.y)).w;
                _34200 += _5545;
                _34199++;
                continue;
            }
            float _34203;
            float _34205;
            float _34207;
            float _34208;
            float2 _34209;
            float2 _34211;
            _34211 = _34212;
            _34209 = _34210;
            _34208 = _34200;
            _34207 = _34201;
            _34205 = _34206;
            _34203 = _34204;
            for (int _34202 = 0; _34202 < _366._m22; )
            {
                float2 _5600 = _34209 + _34211;
                float2 _5601 = _5600 * 0.5;
                float _5604 = _34205 + _34208;
                float _5605 = _5604 * 0.5;
                float3 _5715 = float3(_5601, 1.0);
                float _5708 = 1.0 - _1015.sample(_1015Smplr, _5715.xy, uint(rint(_5715.z)), level(_4906.y)).w;
                bool _5612 = _5605 < _5708;
                bool2 _36948 = bool2(_5612);
                _34211 = select(_5601, _34211, _36948);
                _34209 = select(_34209, _5601, _36948);
                _34208 = _5612 ? _34208 : _5605;
                _34207 = _5612 ? _34207 : _5708;
                _34205 = _5612 ? _5605 : _34205;
                _34203 = _5612 ? _5708 : _34203;
                _34202++;
                continue;
            }
            float _5628 = _34203 - _34205;
            _34214 = mix(_34209, _34211, float2(fast::clamp(_5628 / fast::max(_5628 - (_34207 - _34208), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4836)
        {
            float3 _5725 = float3(_34214, 0.0);
            float4 _5726 = _1015.sample(_1015Smplr, _5725.xy, uint(rint(_5725.z)));
            float4 _35285;
            if (_366._m26 == 2)
            {
                float3 _35283;
                do
                {
                    int3 _5786 = clamp(int3(floor(((_4644._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _5813 = (((((_5786.z * int(_366._m5._m3.y)) + _5786.y) * int(_366._m5._m3.x)) + _5786.x) * 2) + 1;
                    if (_1367._m0[_5813] < 3)
                    {
                        _35283 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1367._m0[_5813] < 6)
                        {
                            _35283 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1367._m0[_5813] < 9)
                            {
                                _35283 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35283 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5735 = _35283 * (0.5 + dot(_5726.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _30578 = _5726;
                _30578.x = _5735.x;
                _30578.y = _5735.y;
                _30578.z = _5735.z;
                _35285 = _30578;
            }
            else
            {
                _35285 = _5726;
            }
            out.m_4676 = _35285;
            out.m_4676 *= _4644._m8;
            float _5832 = _4901 - _366._m17;
            float _5834 = fast::clamp(_5832 * 0.0078125, 0.0, 1.0);
            float3 _35397;
            float3 _35398;
            float3 _35403;
            if (_5834 < 1.0)
            {
                float4 _35325;
                float3 _35326;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _35326 = fast::normalize(_4644._m3);
                    _35325 = float4(_35285.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _5966 = float3(_34214, 1.0);
                    float3 _5977 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _6001 = float3(_34214, 2.0);
                    float4 _6002 = _1015.sample(_1015Smplr, _6001.xy, uint(rint(_6001.z)));
                    float2 _6034;
                    _6034.x = _1015.calculate_clamped_lod(_1015Smplr, _34214);
                    _6034.y = _1015.calculate_unclamped_lod(_1015Smplr, _34214);
                    float _6056 = powr(1.0 + (_1039._m11 * _6002.w), 4.0);
                    _35326 = fast::normalize(float3x3(_4644._m4, _4644._m5, _4644._m3) * (((_1015.sample(_1015Smplr, _5966.xy, uint(rint(_5966.z))).xyz * 2.0) - float3(1.0)) * _5977));
                    _35325 = float4(_6002.xyz * _1039._m10, _6056 * fast::min(1.0 / (1.0 + (_6056 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _5966.xy, uint(rint(_5966.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5977), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6056 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _5966.xy, uint(rint(_5966.z)), level(fast::max(1.0, _6034.x))).xyz * 2.0) - float3(1.0)) * _5977), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6108 = powr(fast::max(_35325.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _30593;
                _30593.x = _6108.x;
                _30593.y = _6108.y;
                _30593.z = _6108.z;
                float _6116 = fract(sin(dot(_4644._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5846 = sin(_6116);
                float _5848 = cos(_6116);
                float3 _6231 = fast::normalize(_4644._m1);
                float _6252 = 0.5 * _6231.z;
                float4 _6290 = _1456.sample(_1456Smplr, _4644._m7);
                float4 _6297 = _1456.sample(_1456Smplr, _4644._m7);
                float _6262 = fast::max(0.25, _6290.y) * (1.0 - (_6297.x * _366._m16));
                float3 _35328;
                _35328 = float3(0.0);
                for (int _35327 = 0; _35327 < _366._m27; )
                {
                    float3 _6350 = (_366._m29[_35327]._m1.xyz * _366._m29[_35327]._m1.w) * _366._m13;
                    _35328 += (powr(fast::max(mix(float3(dot(_6350, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6350, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_366._m29[_35327]._m0.z, 0.0));
                    _35327++;
                    continue;
                }
                float3 _6285 = (powr(fast::max((powr(float3(2.0) + _938.sample(_938Smplr, _6231, level(6.0)).xyz, float3(2.0)) * float3(_366._m12)) * _6262, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6252)) + (((_35328 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6262), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6252));
                float3 _35340;
                float3 _35343;
                if (_366._m23 == 0)
                {
                    int3 _6391 = clamp(int3(floor(((_4644._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _6412 = ((((_6391.z * int(_366._m5._m3.y)) + _6391.y) * int(_366._m5._m3.x)) + _6391.x) * 2;
                    int _6418 = _6412 + 1;
                    float3 _35341;
                    float3 _35344;
                    _35344 = float3(0.0);
                    _35341 = float3(0.0);
                    float3 _36110;
                    float3 _36111;
                    for (int _35329 = 0; _35329 < _1367._m0[_6418]; _35344 = _36111, _35341 = _36110, _35329++)
                    {
                        int _6161 = _1367._m0[_6412] + _35329;
                        do
                        {
                            float3 _6458 = _3903._m1[_1384._m0[_6161]]._m0.xyz - _4644._m0;
                            float _6467 = fast::clamp(1.0 - (length(_6458) / _3903._m1[_1384._m0[_6161]]._m0.w), 0.0, 1.0);
                            if (_6467 <= 0.0)
                            {
                                _36111 = _35344;
                                _36110 = _35341;
                                break;
                            }
                            float3 _6481 = fast::normalize(_366._m2 * float4(_6458, 0.0)).xyz;
                            bool _6492 = _1039._m14 != 0;
                            float _6496 = dot(_6481, _35326);
                            float _35926;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _6492)
                            {
                                _35926 = abs(_6496);
                            }
                            else
                            {
                                _35926 = fast::max(0.0, _6496);
                            }
                            if ((_6467 * _35926) <= 0.0)
                            {
                                _36111 = _35344;
                                _36110 = _35341;
                                break;
                            }
                            float3 _6588 = (_3903._m1[_1384._m0[_6161]]._m1.xyz * _3903._m1[_1384._m0[_6161]]._m1.w) * _366._m13;
                            float3 _6601 = powr(fast::max(mix(float3(dot(_6588, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6588, float3(_366._m14)) * _6467, float3(0.0)), float3(2.2000000476837158203125));
                            float _35984;
                            do
                            {
                                if (_3903._m1[_1384._m0[_6161]]._m2.x < 0.0)
                                {
                                    _35984 = 1.0;
                                    break;
                                }
                                float2 _6664 = float2(int2(_3087.get_width(), _3087.get_height()));
                                float2 _6671 = _3903._m1[_1384._m0[_6161]]._m2 / _6664;
                                float3 _6681 = _4644._m0 - _3903._m1[_1384._m0[_6161]]._m0.xyz;
                                float _6693 = ((_3903._m1[_1384._m0[_6161]]._m0.w * 3.0) * (length(_6681) / _3903._m1[_1384._m0[_6161]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6715 = (_4644._m0 + ((_4644._m1 * _6693) * (1.0 - fast::max(dot(_4644._m1, fast::normalize(-_6681)), 0.0)))) - _3903._m1[_1384._m0[_6161]]._m0.xyz;
                                float _6721 = length(_6715) / _3903._m1[_1384._m0[_6161]]._m0.w;
                                float3 _6852 = abs(_6715);
                                float _6854 = _6852.x;
                                float _6856 = _6852.y;
                                bool _6857 = _6854 >= _6856;
                                bool _6865;
                                if (_6857)
                                {
                                    _6865 = _6854 >= _6852.z;
                                }
                                else
                                {
                                    _6865 = _6857;
                                }
                                int _35929;
                                if (_6865)
                                {
                                    _35929 = (_6715.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6891 = _6856 >= _6854;
                                    bool _6899;
                                    if (_6891)
                                    {
                                        _6899 = _6856 >= _6852.z;
                                    }
                                    else
                                    {
                                        _6899 = _6891;
                                    }
                                    int _35931;
                                    if (_6899)
                                    {
                                        _35931 = (_6715.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _35931 = (_6715.z > 0.0) ? 4 : 5;
                                    }
                                    _35929 = _35931;
                                }
                                float3 _35934;
                                float3 _35939;
                                if (_35929 == 0)
                                {
                                    _35939 = float3(0.0, -1.0, 0.0);
                                    _35934 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _35935;
                                    float3 _35940;
                                    if (_35929 == 1)
                                    {
                                        _35940 = float3(0.0, -1.0, 0.0);
                                        _35935 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _35936;
                                        float3 _35941;
                                        if (_35929 == 2)
                                        {
                                            _35941 = float3(0.0, 0.0, 1.0);
                                            _35936 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6963 = _35929 == 3;
                                            float3 _35937;
                                            if (_6963)
                                            {
                                                _35937 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _35937 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35929 == 4));
                                            }
                                            _35941 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6963));
                                            _35936 = _35937;
                                        }
                                        _35940 = _35941;
                                        _35935 = _35936;
                                    }
                                    _35939 = _35940;
                                    _35934 = _35935;
                                }
                                float2 _6733 = float2(0.5) / _6664;
                                float2 _6736 = _6671 + _6733;
                                float2 _6742 = (_6671 + float2(0.03125)) - _6733;
                                float _6749 = _6467 * fast::clamp(1.0 - (_4901 * 0.00048828125), 0.0, 1.0);
                                int _35944;
                                if (_6749 > 0.300000011920928955078125)
                                {
                                    _35944 = 1;
                                }
                                else
                                {
                                    _35944 = (_6749 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6762 = max(1, (_366._m18 / _35944));
                                float _35946;
                                _35946 = 0.0;
                                float _6836;
                                for (int _35945 = 0; _35945 < _6762; _35946 = _6836, _35945++)
                                {
                                    float3 _6808 = _6715 + (((_35934 * ((_5848 * _3352[_35945].x) - (_5846 * _3352[_35945].y))) - (_35939 * ((_5846 * _3352[_35945].x) + (_5848 * _3352[_35945].y)))) * _6693);
                                    float3 _6980 = abs(_6808);
                                    float _6982 = _6980.x;
                                    float _6984 = _6980.y;
                                    bool _6985 = _6982 >= _6984;
                                    bool _6993;
                                    if (_6985)
                                    {
                                        _6993 = _6982 >= _6980.z;
                                    }
                                    else
                                    {
                                        _6993 = _6985;
                                    }
                                    float _35947;
                                    float _35952;
                                    float _35957;
                                    int _35962;
                                    if (_6993)
                                    {
                                        bool _6999 = _6808.x > 0.0;
                                        float _35948;
                                        if (_6999)
                                        {
                                            _35948 = -_6808.z;
                                        }
                                        else
                                        {
                                            _35948 = _6808.z;
                                        }
                                        _35962 = _6999 ? 0 : 1;
                                        _35957 = _6982;
                                        _35952 = -_6808.y;
                                        _35947 = _35948;
                                    }
                                    else
                                    {
                                        bool _7019 = _6984 >= _6982;
                                        bool _7027;
                                        if (_7019)
                                        {
                                            _7027 = _6984 >= _6980.z;
                                        }
                                        else
                                        {
                                            _7027 = _7019;
                                        }
                                        float _35949;
                                        float _35954;
                                        float _35959;
                                        int _35964;
                                        if (_7027)
                                        {
                                            bool _7033 = _6808.y > 0.0;
                                            float _35955;
                                            if (_7033)
                                            {
                                                _35955 = _6808.z;
                                            }
                                            else
                                            {
                                                _35955 = -_6808.z;
                                            }
                                            _35964 = _7033 ? 2 : 3;
                                            _35959 = _6984;
                                            _35954 = _35955;
                                            _35949 = _6808.x;
                                        }
                                        else
                                        {
                                            bool _7051 = _6808.z > 0.0;
                                            float _35951;
                                            if (_7051)
                                            {
                                                _35951 = _6808.x;
                                            }
                                            else
                                            {
                                                _35951 = -_6808.x;
                                            }
                                            _35964 = _7051 ? 4 : 5;
                                            _35959 = _6980.z;
                                            _35954 = -_6808.y;
                                            _35949 = _35951;
                                        }
                                        _35962 = _35964;
                                        _35957 = _35959;
                                        _35952 = _35954;
                                        _35947 = _35949;
                                    }
                                    float2 _7076 = (float2(_35947, _35952) / float2(2.0 * _35957)) + float2(0.5);
                                    _7076.y = 1.0 - _7076.y;
                                    float3 _6832 = float3(fast::clamp(_6671 + (_7076 * float2(0.03125)), _6736, _6742), _6721);
                                    float _35967;
                                    do
                                    {
                                        if (_35962 == 0)
                                        {
                                            _35967 = _3087.sample_compare(_3087Smplr, _6832.xy, _6721);
                                            break;
                                        }
                                        else
                                        {
                                            if (_35962 == 1)
                                            {
                                                _35967 = _3098.sample_compare(_3098Smplr, _6832.xy, _6721);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35962 == 2)
                                                {
                                                    _35967 = _3109.sample_compare(_3109Smplr, _6832.xy, _6721);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35962 == 3)
                                                    {
                                                        _35967 = _3120.sample_compare(_3120Smplr, _6832.xy, _6721);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35962 == 4)
                                                        {
                                                            _35967 = _3131.sample_compare(_3131Smplr, _6832.xy, _6721);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _35967 = _3138.sample_compare(_3138Smplr, _6832.xy, _6721);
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
                                    _6836 = _35946 + _35967;
                                }
                                _35984 = _35946 / float(_6762);
                                break;
                            } while(false);
                            if (_35984 <= 0.0)
                            {
                                _36111 = _35344;
                                _36110 = _35341;
                                break;
                            }
                            bool _6529 = !_6492;
                            bool _6535;
                            if (_6529)
                            {
                                _6535 = _366._m19 != 0;
                            }
                            else
                            {
                                _6535 = _6529;
                            }
                            float _36097;
                            if (_6535)
                            {
                                float _36064;
                                do
                                {
                                    float3 _7170 = fast::normalize(float3(dot(_6481, _4644._m4), dot(_6481, _4644._m5), dot(_6481, _4644._m3)));
                                    float2 _7183 = ((_7170.xy / float2(fast::max(_7170.z, 0.100000001490116119384765625))) * _5455) * _5455;
                                    float _7189 = length(_7183) / exp2(_4906.y);
                                    float _7291 = fast::clamp((_7189 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7291 <= 0.0)
                                    {
                                        _36064 = 1.0;
                                        break;
                                    }
                                    float3 _7298 = float3(_34214, 1.0);
                                    float4 _7300 = _1015.sample(_1015Smplr, _7298.xy, uint(rint(_7298.z)), level(_4906.y));
                                    float _7301 = _7300.w;
                                    float _7202 = 1.0 - _7301;
                                    float _7205 = _7291 * _7202;
                                    float _7222 = fast::clamp(ceil(((_7189 * _7205) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                    float3 _7239 = float3((_7183 * _7205) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _7202) / float3(_7222);
                                    float _36059;
                                    float3 _36062;
                                    _36062 = float3(_34214, _7301);
                                    _36059 = 0.0;
                                    int _36058 = 0;
                                    for (;;)
                                    {
                                        bool _7251 = _36058 < int(_7222);
                                        bool _7257;
                                        if (_7251)
                                        {
                                            _7257 = (_36059 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7257 = _7251;
                                        }
                                        if (_7257)
                                        {
                                            float3 _7261 = _36062 + _7239;
                                            float3 _7308 = float3(_7261.xy, 1.0);
                                            _36062 = _7261;
                                            _36059 = fast::max(_36059, _1015.sample(_1015Smplr, _7308.xy, uint(rint(_7308.z)), level(_4906.y)).w - _7261.z);
                                            _36058++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36064 = fast::clamp(1.0 - (_36059 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6542 = _35984 * _36064;
                                if (_6542 <= 0.0)
                                {
                                    _36111 = _35344;
                                    _36110 = _35341;
                                    break;
                                }
                                _36097 = _6542;
                            }
                            else
                            {
                                _36097 = _35984;
                            }
                            _36111 = _35344 + ((_6601 * _35926) * _36097);
                            _36110 = _35341 + (((_6601 * _36097) * _30593.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6481 + _4897), _35326)), _35325.w));
                            break;
                        } while(false);
                    }
                    _35343 = _35344;
                    _35340 = _35341;
                }
                else
                {
                    _35343 = float3(0.0);
                    _35340 = float3(0.0);
                }
                float3 _35339;
                float3 _35342;
                _35342 = _35343;
                _35339 = _35340;
                spvUnsafeArray<uint4, 4> _6129;
                float3 _36331;
                float3 _36332;
                for (int _35330 = 0; _35330 < _3933._m0; _35342 = _36332, _35339 = _36331, _35330++)
                {
                    _6129[0] = _3940._m1[0u];
                    _6129[1] = _3940._m1[1u];
                    _6129[2] = _3940._m1[2u];
                    _6129[3] = _3940._m1[3u];
                    if ((_6129[_35330 >> 7][(_35330 >> 5) & 3] & (1u << uint(_35330 & 31))) != 0u)
                    {
                        float3 _35893;
                        float3 _35894;
                        do
                        {
                            float3 _7384 = _3933._m1[_35330]._m0.xyz - _4644._m0;
                            float _7393 = fast::clamp(1.0 - (length(_7384) / _3933._m1[_35330]._m0.w), 0.0, 1.0);
                            if (_7393 <= 0.0)
                            {
                                _35894 = _35342;
                                _35893 = _35339;
                                break;
                            }
                            float3 _7407 = fast::normalize(_366._m2 * float4(_7384, 0.0)).xyz;
                            bool _7418 = _1039._m14 != 0;
                            float _7422 = dot(_7407, _35326);
                            float _35709;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _7418)
                            {
                                _35709 = abs(_7422);
                            }
                            else
                            {
                                _35709 = fast::max(0.0, _7422);
                            }
                            if ((_7393 * _35709) <= 0.0)
                            {
                                _35894 = _35342;
                                _35893 = _35339;
                                break;
                            }
                            float3 _7514 = (_3933._m1[_35330]._m1.xyz * _3933._m1[_35330]._m1.w) * _366._m13;
                            float3 _7527 = powr(fast::max(mix(float3(dot(_7514, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7514, float3(_366._m14)) * _7393, float3(0.0)), float3(2.2000000476837158203125));
                            float _35767;
                            do
                            {
                                if (_3933._m1[_35330]._m2.x < 0.0)
                                {
                                    _35767 = 1.0;
                                    break;
                                }
                                float2 _7590 = float2(int2(_3087.get_width(), _3087.get_height()));
                                float2 _7597 = _3933._m1[_35330]._m2 / _7590;
                                float3 _7607 = _4644._m0 - _3933._m1[_35330]._m0.xyz;
                                float _7619 = ((_3933._m1[_35330]._m0.w * 3.0) * (length(_7607) / _3933._m1[_35330]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7641 = (_4644._m0 + ((_4644._m1 * _7619) * (1.0 - fast::max(dot(_4644._m1, fast::normalize(-_7607)), 0.0)))) - _3933._m1[_35330]._m0.xyz;
                                float _7647 = length(_7641) / _3933._m1[_35330]._m0.w;
                                float3 _7778 = abs(_7641);
                                float _7780 = _7778.x;
                                float _7782 = _7778.y;
                                bool _7783 = _7780 >= _7782;
                                bool _7791;
                                if (_7783)
                                {
                                    _7791 = _7780 >= _7778.z;
                                }
                                else
                                {
                                    _7791 = _7783;
                                }
                                int _35712;
                                if (_7791)
                                {
                                    _35712 = (_7641.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7817 = _7782 >= _7780;
                                    bool _7825;
                                    if (_7817)
                                    {
                                        _7825 = _7782 >= _7778.z;
                                    }
                                    else
                                    {
                                        _7825 = _7817;
                                    }
                                    int _35714;
                                    if (_7825)
                                    {
                                        _35714 = (_7641.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _35714 = (_7641.z > 0.0) ? 4 : 5;
                                    }
                                    _35712 = _35714;
                                }
                                float3 _35717;
                                float3 _35722;
                                if (_35712 == 0)
                                {
                                    _35722 = float3(0.0, -1.0, 0.0);
                                    _35717 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _35718;
                                    float3 _35723;
                                    if (_35712 == 1)
                                    {
                                        _35723 = float3(0.0, -1.0, 0.0);
                                        _35718 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _35719;
                                        float3 _35724;
                                        if (_35712 == 2)
                                        {
                                            _35724 = float3(0.0, 0.0, 1.0);
                                            _35719 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7889 = _35712 == 3;
                                            float3 _35720;
                                            if (_7889)
                                            {
                                                _35720 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _35720 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35712 == 4));
                                            }
                                            _35724 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7889));
                                            _35719 = _35720;
                                        }
                                        _35723 = _35724;
                                        _35718 = _35719;
                                    }
                                    _35722 = _35723;
                                    _35717 = _35718;
                                }
                                float2 _7659 = float2(0.5) / _7590;
                                float2 _7662 = _7597 + _7659;
                                float2 _7668 = (_7597 + float2(0.03125)) - _7659;
                                float _7675 = _7393 * fast::clamp(1.0 - (_4901 * 0.00048828125), 0.0, 1.0);
                                int _35727;
                                if (_7675 > 0.300000011920928955078125)
                                {
                                    _35727 = 1;
                                }
                                else
                                {
                                    _35727 = (_7675 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7688 = max(1, (_366._m18 / _35727));
                                float _35729;
                                _35729 = 0.0;
                                float _7762;
                                for (int _35728 = 0; _35728 < _7688; _35729 = _7762, _35728++)
                                {
                                    float3 _7734 = _7641 + (((_35717 * ((_5848 * _3352[_35728].x) - (_5846 * _3352[_35728].y))) - (_35722 * ((_5846 * _3352[_35728].x) + (_5848 * _3352[_35728].y)))) * _7619);
                                    float3 _7906 = abs(_7734);
                                    float _7908 = _7906.x;
                                    float _7910 = _7906.y;
                                    bool _7911 = _7908 >= _7910;
                                    bool _7919;
                                    if (_7911)
                                    {
                                        _7919 = _7908 >= _7906.z;
                                    }
                                    else
                                    {
                                        _7919 = _7911;
                                    }
                                    float _35730;
                                    float _35735;
                                    float _35740;
                                    int _35745;
                                    if (_7919)
                                    {
                                        bool _7925 = _7734.x > 0.0;
                                        float _35731;
                                        if (_7925)
                                        {
                                            _35731 = -_7734.z;
                                        }
                                        else
                                        {
                                            _35731 = _7734.z;
                                        }
                                        _35745 = _7925 ? 0 : 1;
                                        _35740 = _7908;
                                        _35735 = -_7734.y;
                                        _35730 = _35731;
                                    }
                                    else
                                    {
                                        bool _7945 = _7910 >= _7908;
                                        bool _7953;
                                        if (_7945)
                                        {
                                            _7953 = _7910 >= _7906.z;
                                        }
                                        else
                                        {
                                            _7953 = _7945;
                                        }
                                        float _35732;
                                        float _35737;
                                        float _35742;
                                        int _35747;
                                        if (_7953)
                                        {
                                            bool _7959 = _7734.y > 0.0;
                                            float _35738;
                                            if (_7959)
                                            {
                                                _35738 = _7734.z;
                                            }
                                            else
                                            {
                                                _35738 = -_7734.z;
                                            }
                                            _35747 = _7959 ? 2 : 3;
                                            _35742 = _7910;
                                            _35737 = _35738;
                                            _35732 = _7734.x;
                                        }
                                        else
                                        {
                                            bool _7977 = _7734.z > 0.0;
                                            float _35734;
                                            if (_7977)
                                            {
                                                _35734 = _7734.x;
                                            }
                                            else
                                            {
                                                _35734 = -_7734.x;
                                            }
                                            _35747 = _7977 ? 4 : 5;
                                            _35742 = _7906.z;
                                            _35737 = -_7734.y;
                                            _35732 = _35734;
                                        }
                                        _35745 = _35747;
                                        _35740 = _35742;
                                        _35735 = _35737;
                                        _35730 = _35732;
                                    }
                                    float2 _8002 = (float2(_35730, _35735) / float2(2.0 * _35740)) + float2(0.5);
                                    _8002.y = 1.0 - _8002.y;
                                    float3 _7758 = float3(fast::clamp(_7597 + (_8002 * float2(0.03125)), _7662, _7668), _7647);
                                    float _35750;
                                    do
                                    {
                                        if (_35745 == 0)
                                        {
                                            _35750 = _3087.sample_compare(_3087Smplr, _7758.xy, _7647);
                                            break;
                                        }
                                        else
                                        {
                                            if (_35745 == 1)
                                            {
                                                _35750 = _3098.sample_compare(_3098Smplr, _7758.xy, _7647);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35745 == 2)
                                                {
                                                    _35750 = _3109.sample_compare(_3109Smplr, _7758.xy, _7647);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35745 == 3)
                                                    {
                                                        _35750 = _3120.sample_compare(_3120Smplr, _7758.xy, _7647);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35745 == 4)
                                                        {
                                                            _35750 = _3131.sample_compare(_3131Smplr, _7758.xy, _7647);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _35750 = _3138.sample_compare(_3138Smplr, _7758.xy, _7647);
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
                                    _7762 = _35729 + _35750;
                                }
                                _35767 = _35729 / float(_7688);
                                break;
                            } while(false);
                            if (_35767 <= 0.0)
                            {
                                _35894 = _35342;
                                _35893 = _35339;
                                break;
                            }
                            bool _7455 = !_7418;
                            bool _7461;
                            if (_7455)
                            {
                                _7461 = _366._m19 != 0;
                            }
                            else
                            {
                                _7461 = _7455;
                            }
                            float _35880;
                            if (_7461)
                            {
                                float _35847;
                                do
                                {
                                    float3 _8096 = fast::normalize(float3(dot(_7407, _4644._m4), dot(_7407, _4644._m5), dot(_7407, _4644._m3)));
                                    float2 _8109 = ((_8096.xy / float2(fast::max(_8096.z, 0.100000001490116119384765625))) * _5455) * _5455;
                                    float _8115 = length(_8109) / exp2(_4906.y);
                                    float _8217 = fast::clamp((_8115 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8217 <= 0.0)
                                    {
                                        _35847 = 1.0;
                                        break;
                                    }
                                    float3 _8224 = float3(_34214, 1.0);
                                    float4 _8226 = _1015.sample(_1015Smplr, _8224.xy, uint(rint(_8224.z)), level(_4906.y));
                                    float _8227 = _8226.w;
                                    float _8128 = 1.0 - _8227;
                                    float _8131 = _8217 * _8128;
                                    float _8148 = fast::clamp(ceil(((_8115 * _8131) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                    float3 _8165 = float3((_8109 * _8131) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _8128) / float3(_8148);
                                    float _35842;
                                    float3 _35845;
                                    _35845 = float3(_34214, _8227);
                                    _35842 = 0.0;
                                    int _35841 = 0;
                                    for (;;)
                                    {
                                        bool _8177 = _35841 < int(_8148);
                                        bool _8183;
                                        if (_8177)
                                        {
                                            _8183 = (_35842 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8183 = _8177;
                                        }
                                        if (_8183)
                                        {
                                            float3 _8187 = _35845 + _8165;
                                            float3 _8234 = float3(_8187.xy, 1.0);
                                            _35845 = _8187;
                                            _35842 = fast::max(_35842, _1015.sample(_1015Smplr, _8234.xy, uint(rint(_8234.z)), level(_4906.y)).w - _8187.z);
                                            _35841++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _35847 = fast::clamp(1.0 - (_35842 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7468 = _35767 * _35847;
                                if (_7468 <= 0.0)
                                {
                                    _35894 = _35342;
                                    _35893 = _35339;
                                    break;
                                }
                                _35880 = _7468;
                            }
                            else
                            {
                                _35880 = _35767;
                            }
                            _35894 = _35342 + ((_7527 * _35709) * _35880);
                            _35893 = _35339 + (((_7527 * _35880) * _30593.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7407 + _4897), _35326)), _35325.w));
                            break;
                        } while(false);
                        _36332 = _35894;
                        _36331 = _35893;
                    }
                    else
                    {
                        _36332 = _35342;
                        _36331 = _35339;
                    }
                }
                float3 _35393;
                do
                {
                    float4 _8357 = _1441.sample(_1441Smplr, _4644._m7);
                    float3 _8365 = ((_8357.xyz * 2.0) - float3(1.0)) * _366._m15;
                    float _8283 = length(_8365);
                    if (_8283 == 0.0)
                    {
                        _35393 = _35342;
                        break;
                    }
                    float _8309 = _8283 * ((dot(_4644._m3, fast::normalize(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz) * _8365)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8309 == 0.0)
                    {
                        _35393 = _35342;
                        break;
                    }
                    float3 _8325 = (_4644._m0 * 0.0500000007450580596923828125) + float3(float(_366._m11) * 0.0005000000237487256526947021484375);
                    float3 _8380 = floor(_8325);
                    float3 _8383 = _8325 - _8380;
                    float3 _8391 = (_8383 * _8383) * (float3(3.0) - (_8383 * 2.0));
                    float3 _8465 = fract(_8380 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8474 = _8465 + float3(dot(_8465, _8465.yxz + float3(19.1900005340576171875)));
                    float _8476 = _8474.x;
                    float _8478 = _8474.y;
                    float _8481 = _8474.z;
                    float3 _8508 = fract((_8380 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8517 = _8508 + float3(dot(_8508, _8508.yxz + float3(19.1900005340576171875)));
                    float _8519 = _8517.x;
                    float _8521 = _8517.y;
                    float _8524 = _8517.z;
                    float _8405 = _8391.x;
                    float3 _8551 = fract((_8380 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8560 = _8551 + float3(dot(_8551, _8551.yxz + float3(19.1900005340576171875)));
                    float _8562 = _8560.x;
                    float _8564 = _8560.y;
                    float _8567 = _8560.z;
                    float3 _8594 = fract((_8380 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8603 = _8594 + float3(dot(_8594, _8594.yxz + float3(19.1900005340576171875)));
                    float _8605 = _8603.x;
                    float _8607 = _8603.y;
                    float _8610 = _8603.z;
                    float _8423 = _8391.z;
                    float3 _8637 = fract((_8380 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8646 = _8637 + float3(dot(_8637, _8637.yxz + float3(19.1900005340576171875)));
                    float _8648 = _8646.x;
                    float _8650 = _8646.y;
                    float _8653 = _8646.z;
                    float3 _8680 = fract((_8380 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8689 = _8680 + float3(dot(_8680, _8680.yxz + float3(19.1900005340576171875)));
                    float _8691 = _8689.x;
                    float _8693 = _8689.y;
                    float _8696 = _8689.z;
                    float3 _8723 = fract((_8380 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8732 = _8723 + float3(dot(_8723, _8723.yxz + float3(19.1900005340576171875)));
                    float _8734 = _8732.x;
                    float _8736 = _8732.y;
                    float _8739 = _8732.z;
                    float3 _8766 = fract((_8380 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8775 = _8766 + float3(dot(_8766, _8766.yxz + float3(19.1900005340576171875)));
                    float _8777 = _8775.x;
                    float _8779 = _8775.y;
                    float _8782 = _8775.z;
                    float _8460 = mix(mix(mix(dot(_8383, float3(-1.0) + (fract(float3((_8476 + _8478) * _8481, (_8476 + _8481) * _8478, (_8478 + _8481) * _8476)) * 2.0)), dot(_8383 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8519 + _8521) * _8524, (_8519 + _8524) * _8521, (_8521 + _8524) * _8519)) * 2.0)), _8405), mix(dot(_8383 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8562 + _8564) * _8567, (_8562 + _8567) * _8564, (_8564 + _8567) * _8562)) * 2.0)), dot(_8383 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8605 + _8607) * _8610, (_8605 + _8610) * _8607, (_8607 + _8610) * _8605)) * 2.0)), _8405), _8423), mix(mix(dot(_8383 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8648 + _8650) * _8653, (_8648 + _8653) * _8650, (_8650 + _8653) * _8648)) * 2.0)), dot(_8383 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8691 + _8693) * _8696, (_8691 + _8696) * _8693, (_8693 + _8696) * _8691)) * 2.0)), _8405), mix(dot(_8383 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8734 + _8736) * _8739, (_8734 + _8739) * _8736, (_8736 + _8739) * _8734)) * 2.0)), dot(_8383 - float3(1.0), float3(-1.0) + (fract(float3((_8777 + _8779) * _8782, (_8777 + _8782) * _8779, (_8779 + _8782) * _8777)) * 2.0)), _8405), _8423), _8391.y);
                    _35393 = _35342 + fast::max(float3(0.0), ((_6285 + _35342) * _8309) * fast::clamp(powr(1.019999980926513671875 - abs(_8460), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8832 = (_1039._m7 & 112) != int(0u);
                bool _8836 = (_1039._m7 & 8) != int(0u);
                bool _8839 = _1039._m14 != 0;
                float _8977 = 1.0 - fast::clamp(_5832 * 0.001953125, 0.0, 1.0);
                float3 _35395;
                float3 _35396;
                _35396 = _35393;
                _35395 = _35339;
                float3 _36345;
                float3 _36346;
                float _36509;
                float _35584;
                for (int _35394 = 0; _35394 < _366._m27; _35584 = _36509, _35396 = _36346, _35395 = _36345, _35394++)
                {
                    float3 _8861 = fast::normalize(_366._m2 * float4(_366._m29[_35394]._m0.xyz, 0.0)).xyz;
                    float _8865 = dot(_8861, _35326);
                    float _35552;
                    if ((_8832 || _8836) || _8839)
                    {
                        _35552 = abs(_8865);
                    }
                    else
                    {
                        _35552 = fast::max(0.0, _8865);
                    }
                    if (_35552 <= 0.0)
                    {
                        _36509 = _35584;
                        _36346 = _35396;
                        _36345 = _35395;
                        continue;
                    }
                    float _35601;
                    if (_366._m29[_35394]._m5 > 0.0)
                    {
                        float _9021 = mix(1.0, _2531.sample(_2531Smplr, (((_4644._m0.xy + (_366._m41.xy * (_366._m41.z - _4644._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_35394]._m5 * fast::clamp(1.0 - ((_4644._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                        if (_9021 <= 0.0)
                        {
                            _36509 = _35584;
                            _36346 = _35396;
                            _36345 = _35395;
                            continue;
                        }
                        _35601 = _9021;
                    }
                    else
                    {
                        _35601 = 1.0;
                    }
                    float _35579;
                    do
                    {
                        if (_366._m29[_35394]._m3 == 0)
                        {
                            _35579 = 1.0;
                            break;
                        }
                        float2 _9073 = float2(1.0) / float2(int3(_2647.get_width(), _2647.get_height(), _2647.get_array_size()).xy);
                        bool _35571;
                        float _35580;
                        int _35555 = 0;
                        for (;;)
                        {
                            if (_35555 < _366._m29[_35394]._m3)
                            {
                                int _9156 = _35555 / 4;
                                int _9158 = spvSMod(_35555, 4);
                                float4 _9174 = _366._m29[_35394]._m7[_35555] * float4(_4644._m0 + (_6231 * _366._m29[_35394]._m2[_9156][_9158]), 1.0);
                                float _9177 = _9174.x * 0.5;
                                float _9178 = _9177 + 0.5;
                                float _9181 = _9174.y * 0.5;
                                float _9182 = 0.5 - _9181;
                                float _9184 = _9174.z;
                                float3 _9185 = float3(_9178, _9182, _9184);
                                float _9201 = _9073.x * 2.0;
                                float _9202 = fast::min(fast::min(_9178, _9182), fast::min(0.5 - _9177, _9181 + 0.5)) - _9201;
                                if ((isunordered(_9202, 0.0) || _9202 < 0.0))
                                {
                                    _35555++;
                                    continue;
                                }
                                float _9250 = float(_366._m29[_35394]._m4 + _35555);
                                int _35556;
                                float _35557;
                                _35557 = 0.0;
                                _35556 = -1;
                                float _35578;
                                for (; _35556 <= 1; _35557 = _35578, _35556++)
                                {
                                    _35578 = _35557;
                                    for (int _35576 = -1; _35576 <= 1; )
                                    {
                                        float4 _9277 = float4(_9185.xy + (float2(float(_35556), float(_35576)) * _9073), _9250, _9184);
                                        _35578 += _2647.sample_compare(_2647Smplr, _9277.xy, uint(rint(_9277.z)), _9184);
                                        _35576++;
                                        continue;
                                    }
                                }
                                float _9291 = _35557 * 0.111111111938953399658203125;
                                int _9222 = _35555 + 1;
                                bool _9228 = _366._m29[_35394]._m6 > 0.0;
                                float _35558;
                                if ((_9222 == _366._m29[_35394]._m3) && _9228)
                                {
                                    _35558 = mix(1.0, _9291, fast::clamp(_9202 / _366._m29[_35394]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35558 = _9291;
                                }
                                float _9098 = _9202 * 10.0;
                                bool _9100 = _9098 < 1.0;
                                bool _9107;
                                if (_9100)
                                {
                                    _9107 = _9222 < _366._m29[_35394]._m3;
                                }
                                else
                                {
                                    _9107 = _9100;
                                }
                                float _35568;
                                if (_9107)
                                {
                                    float4 _9316 = _366._m29[_35394]._m7[_9222] * float4(_4644._m0 + (_6231 * _366._m29[_35394]._m2[_9222 / 4][spvSMod(_9222, 4)]), 1.0);
                                    float _9319 = _9316.x * 0.5;
                                    float _9320 = _9319 + 0.5;
                                    float _9323 = _9316.y * 0.5;
                                    float _9324 = 0.5 - _9323;
                                    float _9326 = _9316.z;
                                    float3 _9327 = float3(_9320, _9324, _9326);
                                    float _9344 = fast::min(fast::min(_9320, _9324), fast::min(0.5 - _9319, _9323 + 0.5)) - _9201;
                                    float _35569;
                                    if (_9344 >= 0.0)
                                    {
                                        float _9392 = float(_366._m29[_35394]._m4 + _9222);
                                        int _35563;
                                        float _35564;
                                        _35564 = 0.0;
                                        _35563 = -1;
                                        float _35575;
                                        for (; _35563 <= 1; _35564 = _35575, _35563++)
                                        {
                                            _35575 = _35564;
                                            for (int _35573 = -1; _35573 <= 1; )
                                            {
                                                float4 _9419 = float4(_9327.xy + (float2(float(_35563), float(_35573)) * _9073), _9392, _9326);
                                                _35575 += _2647.sample_compare(_2647Smplr, _9419.xy, uint(rint(_9419.z)), _9326);
                                                _35573++;
                                                continue;
                                            }
                                        }
                                        float _9433 = _35564 * 0.111111111938953399658203125;
                                        float _35565;
                                        if (((_35555 + 2) == _366._m29[_35394]._m3) && _9228)
                                        {
                                            _35565 = mix(1.0, _9433, fast::clamp(_9344 / _366._m29[_35394]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _35565 = _9433;
                                        }
                                        _35569 = mix(_35565, _35558, _9098);
                                    }
                                    else
                                    {
                                        float _35570;
                                        if (_9228)
                                        {
                                            _35570 = mix(1.0, _35558, _9098);
                                        }
                                        else
                                        {
                                            _35570 = _35558;
                                        }
                                        _35569 = _35570;
                                    }
                                    _35568 = _35569;
                                }
                                else
                                {
                                    _35568 = _35558;
                                }
                                _35580 = _35568;
                                _35571 = true;
                                break;
                            }
                            else
                            {
                                _35580 = _35584;
                                _35571 = false;
                                break;
                            }
                        }
                        if (_35571)
                        {
                            _35579 = _35580;
                            break;
                        }
                        _35579 = 1.0;
                        break;
                    } while(false);
                    float _8907 = _35601 * _35579;
                    if (_8907 <= 0.0)
                    {
                        _36509 = _35579;
                        _36346 = _35396;
                        _36345 = _35395;
                        continue;
                    }
                    bool _8913 = !_8839;
                    bool _8919;
                    if (_8913)
                    {
                        _8919 = _366._m19 != 0;
                    }
                    else
                    {
                        _8919 = _8913;
                    }
                    bool _8925;
                    if (_8919)
                    {
                        _8925 = _5455 != 0.0;
                    }
                    else
                    {
                        _8925 = _8919;
                    }
                    float _35699;
                    if (_8925 && (_8977 > 0.0))
                    {
                        float _35654;
                        do
                        {
                            float3 _9471 = fast::normalize(float3(dot(_8861, _4644._m4), dot(_8861, _4644._m5), dot(_8861, _4644._m3)));
                            float2 _9484 = ((_9471.xy / float2(fast::max(_9471.z, 0.100000001490116119384765625))) * _5455) * _5455;
                            float _9490 = length(_9484) / exp2(_4906.y);
                            float _9592 = fast::clamp((_9490 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9592 <= 0.0)
                            {
                                _35654 = 1.0;
                                break;
                            }
                            float3 _9599 = float3(_34214, 1.0);
                            float4 _9601 = _1015.sample(_1015Smplr, _9599.xy, uint(rint(_9599.z)), level(_4906.y));
                            float _9602 = _9601.w;
                            float _9503 = 1.0 - _9602;
                            float _9506 = _9592 * _9503;
                            float _9523 = fast::clamp(ceil(((_9490 * _9506) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                            float3 _9540 = float3((_9484 * _9506) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _9503) / float3(_9523);
                            float _35649;
                            float3 _35652;
                            _35652 = float3(_34214, _9602);
                            _35649 = 0.0;
                            int _35648 = 0;
                            for (;;)
                            {
                                bool _9552 = _35648 < int(_9523);
                                bool _9558;
                                if (_9552)
                                {
                                    _9558 = (_35649 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9558 = _9552;
                                }
                                if (_9558)
                                {
                                    float3 _9562 = _35652 + _9540;
                                    float3 _9609 = float3(_9562.xy, 1.0);
                                    _35652 = _9562;
                                    _35649 = fast::max(_35649, _1015.sample(_1015Smplr, _9609.xy, uint(rint(_9609.z)), level(_4906.y)).w - _9562.z);
                                    _35648++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _35654 = fast::clamp(1.0 - (_35649 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8937 = _8907 * mix(1.0, _35654, _8977);
                        if (_8937 <= 0.0)
                        {
                            _36509 = _35579;
                            _36346 = _35396;
                            _36345 = _35395;
                            continue;
                        }
                        _35699 = _8937;
                    }
                    else
                    {
                        _35699 = _8907;
                    }
                    float3 _9632 = (_366._m29[_35394]._m1.xyz * _366._m29[_35394]._m1.w) * _366._m13;
                    float3 _9645 = powr(fast::max(mix(float3(dot(_9632, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9632, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _36509 = _35579;
                    _36346 = _35396 + ((_9645 * _35552) * _35699);
                    _36345 = _35395 + (((_9645 * _35699) * _30593.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8861 + _4897), _35326)), _35325.w));
                }
                _35403 = _35395;
                _35398 = _35396;
                _35397 = _6285;
            }
            else
            {
                _35403 = float3(0.0);
                _35398 = float3(0.0);
                _35397 = float3(0.0);
            }
            float3 _35412;
            float3 _35413;
            float3 _35414;
            if (_5834 > 0.0)
            {
                float3 _5872 = float3(_5834);
                bool _9697;
                if (_4836)
                {
                    _9697 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _9697 = _4836;
                }
                float3 _9700 = fast::normalize(_4644._m1);
                float3 _35400;
                _35400 = float3(0.0);
                float3 _36347;
                for (int _35399 = 0; _35399 < _366._m27; _35400 = _36347, _35399++)
                {
                    float _9713 = dot(_366._m29[_35399]._m0.xyz, _9700);
                    float _35530;
                    if (_9697)
                    {
                        _35530 = fast::max(0.0, _9713);
                    }
                    else
                    {
                        _35530 = abs(_9713);
                    }
                    if (_35530 <= 0.0)
                    {
                        _36347 = _35400;
                        continue;
                    }
                    float _35532;
                    if (_366._m29[_35399]._m5 > 0.0)
                    {
                        _35532 = mix(1.0, _2531.sample(_2531Smplr, (((_4644._m0.xy + (_366._m41.xy * (_366._m41.z - _4644._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_35399]._m5 * fast::clamp(1.0 - ((_4644._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _35532 = 1.0;
                    }
                    float _35545;
                    if (_35532 > 0.0)
                    {
                        float _35535;
                        do
                        {
                            int _9829 = _366._m29[_35399]._m3 - 1;
                            if (_9829 < 0)
                            {
                                _35535 = 1.0;
                                break;
                            }
                            float4 _9910 = _366._m29[_35399]._m7[_9829] * float4(_4644._m0 + (_9700 * _366._m29[_35399]._m2[_9829 / 4][spvSMod(_9829, 4)]), 1.0);
                            float _9913 = _9910.x * 0.5;
                            float _9914 = _9913 + 0.5;
                            float _9917 = _9910.y * 0.5;
                            float _9918 = 0.5 - _9917;
                            float _9920 = _9910.z;
                            float _9938 = fast::min(fast::min(_9914, _9918), fast::min(0.5 - _9913, _9917 + 0.5)) - ((float2(1.0) / float2(int3(_2647.get_width(), _2647.get_height(), _2647.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9938, 0.0) || _9938 < 0.0))
                            {
                                _35535 = 1.0;
                                break;
                            }
                            float4 _9865 = float4(_9914, _9918, float(_366._m29[_35399]._m4 + _9829), _9920);
                            float _9867 = _2647.sample_compare(_2647Smplr, _9865.xy, uint(rint(_9865.z)), _9920);
                            float _35534;
                            if (_366._m29[_35399]._m6 > 0.0)
                            {
                                _35534 = mix(1.0, _9867, fast::clamp(_9938 / _366._m29[_35399]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _35534 = _9867;
                            }
                            _35535 = _35534;
                            break;
                        } while(false);
                        _35545 = _35532 * _35535;
                    }
                    else
                    {
                        _35545 = _35532;
                    }
                    float3 _9960 = (_366._m29[_35399]._m1.xyz * _366._m29[_35399]._m1.w) * _366._m13;
                    _36347 = _35400 + ((powr(fast::max(mix(float3(dot(_9960, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9960, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35530) * _35545);
                }
                _35414 = mix(_35397, _4644._m9, _5872);
                _35413 = mix(_35398, _4644._m10 + _35400, _5872);
                _35412 = _35403 * (1.0 - _5834);
            }
            else
            {
                _35414 = _35397;
                _35413 = _35398;
                _35412 = _35403;
            }
            float3 _4962 = _35414 + _35413;
            float4 _4964 = out.m_4676;
            float3 _9994 = powr(fast::max((powr(fast::max(_4964.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _4962) + _35412, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4676.x = _9994.x;
            out.m_4676.y = _9994.y;
            out.m_4676.z = _9994.z;
            float _10002 = _366._m6.w * _366._m34;
            float3 _10076 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
            float3 _10077 = -_10076;
            float _10029 = _10077.z;
            float _10033 = fast::min(_10029, _4644._m0.z);
            float _10037 = fast::max(_10029, _4644._m0.z);
            float _10040 = _10037 - _10033;
            float _35461;
            if (_10040 > 1.0)
            {
                _35461 = ((fast::min(_10037, _366._m35) - fast::min(_10033, _366._m35)) + (_366._m37 * (exp((-fast::max(fast::max(_10033, _366._m35) - _366._m35, 0.0)) / _366._m37) - exp((-fast::max(fast::max(_10037, _366._m35) - _366._m35, 0.0)) / _366._m37)))) / _10040;
            }
            else
            {
                _35461 = exp((-fast::max((0.5 * (_10033 + _10037)) - _366._m35, 0.0)) / _366._m37);
            }
            float _10016 = _10002 * smoothstep(_366._m7.x, fast::max(_366._m7.y, _366._m7.x + 1.0), _4901 * mix(_35461, 1.0, _366._m36));
            float4 _4985 = out.m_4676;
            float3 _4991 = float3(_10016);
            float3 _4992 = mix(_4985.xyz, _366._m6.xyz, _4991);
            out.m_4676.x = _4992.x;
            out.m_4676.y = _4992.y;
            out.m_4676.z = _4992.z;
            float _35466;
            do
            {
                if (_366._m6.w <= 0.0)
                {
                    _35466 = 0.0;
                    break;
                }
                float _35462;
                do
                {
                    if (_366._m28.y <= 0.0)
                    {
                        _35462 = 0.0;
                        break;
                    }
                    _35462 = smoothstep(_366._m28.x, fast::max(_366._m28.y, _366._m28.x + 1.0), distance(_10077, _4644._m0));
                    break;
                } while(false);
                float _35465;
                do
                {
                    if (_366._m7.w <= 0.0)
                    {
                        _35465 = 0.0;
                        break;
                    }
                    float _35464;
                    _35464 = 0.0;
                    for (int _35463 = 0; _35463 < 16; )
                    {
                        float2 _10244 = mix(_10077.xy, _4644._m0.xy, float2((float(_35463) + 0.5) * 0.0625));
                        float2 _10255 = fast::min(_10244 - _366._m8.xy, _366._m8.zw - _10244);
                        _35464 += (1.0 - smoothstep(0.0, _366._m7.w, fast::min(_10255.x, _10255.y)));
                        _35463++;
                        continue;
                    }
                    _35465 = 1.0 - exp(-(((_35464 * 0.375) * distance(_10077.xy, _4644._m0.xy)) / _366._m7.w));
                    break;
                } while(false);
                _35466 = _366._m6.w * fast::max(_35462, _35465);
                break;
            } while(false);
            bool _5005 = _35466 > 0.0;
            if (_5005)
            {
                float4 _5008 = out.m_4676;
                float3 _10295 = fast::normalize(_4644._m0 + _10076);
                float4 _10329 = _938.sample(_938Smplr, float3(-_10295.x, _10295.yz));
                float _10352 = fast::max(dot(_10295, _366._m31.xyz), 0.0);
                float _10356 = 1.0 - abs(_10295.z);
                float _35468;
                do
                {
                    if (_366._m7.z <= 0.0)
                    {
                        _35468 = 0.0;
                        break;
                    }
                    float3 _10411 = fast::normalize(_10295);
                    float _10413 = _10411.z;
                    float _35467;
                    if (_10413 > 0.0)
                    {
                        _35467 = fast::clamp((fast::max(_366._m35 - _10029, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_10029, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_10413 * _366._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _35467 = 1.0;
                    }
                    _35468 = (_10002 * (1.0 - smoothstep(0.0, _366._m7.z, _10413))) * mix(_35467, 1.0, _366._m36);
                    break;
                } while(false);
                float3 _5016 = mix(_5008.xyz, mix((_10329.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_10352 * _10352) * _10352) * _10352) * _10356) * _10356) + (0.5 * powr(_10352, 64.0)))), _366._m6.xyz, float3(fast::max(_35468, _366._m6.w * _366._m30.w))), float3(_35466));
                out.m_4676.x = _5016.x;
                out.m_4676.y = _5016.y;
                out.m_4676.z = _5016.z;
            }
            if (_1039._m31 != 0)
            {
                do
                {
                    float _10512 = (1.0 - _10016) * (1.0 - _35466);
                    for (int _35469 = 0; _35469 < 2; _35469++)
                    {
                        if ((_1039._m31 & (1 << _35469)) == 0)
                        {
                            continue;
                        }
                        float4 _10535 = _4641.sample(_4641Smplr, (_4644._m6 * _1039._m32[_35469].xy));
                        float _35527;
                        if (_1039._m32[_35469].w > 0.0)
                        {
                            _35527 = 1.0 - smoothstep(_1039._m32[_35469].z, _1039._m32[_35469].w, _4901);
                        }
                        else
                        {
                            _35527 = 1.0;
                        }
                        float4 _10561 = out.m_4676;
                        float3 _10563 = _10561.xyz * (float3(1.0) - ((_10535.xyz * _4644._m8.xyz) * (_10512 * _35527)));
                        out.m_4676.x = _10563.x;
                        out.m_4676.y = _10563.y;
                        out.m_4676.z = _10563.z;
                    }
                    if ((_1039._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _10582 = _1039._m25 > 0.0;
                    bool _10590;
                    if (_10582)
                    {
                        _10590 = _4901 >= _1039._m25;
                    }
                    else
                    {
                        _10590 = _10582;
                    }
                    if (_10590)
                    {
                        break;
                    }
                    float2 _10785 = float2(_4644._m0.x - _1039._m28, _1039._m29 - _4644._m0.y) * _1039._m30;
                    float2 _10789 = fast::clamp(_10785, float2(0.0), float2(1.0));
                    float4 _10792 = _1176.sample(_1176Smplr, _10789);
                    float2 _10794 = _4644._m0.xy * 1.7000000476837158203125;
                    float2 _11343 = fract(_10794);
                    int2 _11346 = int2(floor(_10794));
                    float2 _11354 = (_11343 * _11343) * (float2(3.0) - (_11343 * 2.0));
                    uint2 _11399 = (uint2(_11346) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11401 = _11399.y;
                    uint _11405 = _11399.x + (_11401 * 1664525u);
                    uint2 _36774 = uint2(_11405, _11401 + (_11405 * 1664525u));
                    uint2 _11418 = _36774 ^ (_36774 >> uint2(16u));
                    uint _11420 = _11418.y;
                    uint _11424 = _11418.x + (_11420 * 1664525u);
                    uint2 _36775 = uint2(_11424, _11420 + (_11424 * 1664525u));
                    uint2 _11437 = _36775 ^ (_36775 >> uint2(16u));
                    uint2 _11451 = (uint2(_11346 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11453 = _11451.y;
                    uint _11457 = _11451.x + (_11453 * 1664525u);
                    uint2 _36776 = uint2(_11457, _11453 + (_11457 * 1664525u));
                    uint2 _11470 = _36776 ^ (_36776 >> uint2(16u));
                    uint _11472 = _11470.y;
                    uint _11476 = _11470.x + (_11472 * 1664525u);
                    uint2 _36777 = uint2(_11476, _11472 + (_11476 * 1664525u));
                    uint2 _11489 = _36777 ^ (_36777 >> uint2(16u));
                    uint2 _11503 = (uint2(_11346 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11505 = _11503.y;
                    uint _11509 = _11503.x + (_11505 * 1664525u);
                    uint2 _36778 = uint2(_11509, _11505 + (_11509 * 1664525u));
                    uint2 _11522 = _36778 ^ (_36778 >> uint2(16u));
                    uint _11524 = _11522.y;
                    uint _11528 = _11522.x + (_11524 * 1664525u);
                    uint2 _36779 = uint2(_11528, _11524 + (_11528 * 1664525u));
                    uint2 _11541 = _36779 ^ (_36779 >> uint2(16u));
                    uint2 _11555 = (uint2(_11346 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11557 = _11555.y;
                    uint _11561 = _11555.x + (_11557 * 1664525u);
                    uint2 _36780 = uint2(_11561, _11557 + (_11561 * 1664525u));
                    uint2 _11574 = _36780 ^ (_36780 >> uint2(16u));
                    uint _11576 = _11574.y;
                    uint _11580 = _11574.x + (_11576 * 1664525u);
                    uint2 _36781 = uint2(_11580, _11576 + (_11580 * 1664525u));
                    uint2 _11593 = _36781 ^ (_36781 >> uint2(16u));
                    float _11381 = _11354.x;
                    float2 _10801 = (_4644._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _11613 = fract(_10801);
                    int2 _11616 = int2(floor(_10801));
                    float2 _11624 = (_11613 * _11613) * (float2(3.0) - (_11613 * 2.0));
                    uint2 _11669 = (uint2(_11616) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11671 = _11669.y;
                    uint _11675 = _11669.x + (_11671 * 1664525u);
                    uint2 _36782 = uint2(_11675, _11671 + (_11675 * 1664525u));
                    uint2 _11688 = _36782 ^ (_36782 >> uint2(16u));
                    uint _11690 = _11688.y;
                    uint _11694 = _11688.x + (_11690 * 1664525u);
                    uint2 _36783 = uint2(_11694, _11690 + (_11694 * 1664525u));
                    uint2 _11707 = _36783 ^ (_36783 >> uint2(16u));
                    uint2 _11721 = (uint2(_11616 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11723 = _11721.y;
                    uint _11727 = _11721.x + (_11723 * 1664525u);
                    uint2 _36784 = uint2(_11727, _11723 + (_11727 * 1664525u));
                    uint2 _11740 = _36784 ^ (_36784 >> uint2(16u));
                    uint _11742 = _11740.y;
                    uint _11746 = _11740.x + (_11742 * 1664525u);
                    uint2 _36785 = uint2(_11746, _11742 + (_11746 * 1664525u));
                    uint2 _11759 = _36785 ^ (_36785 >> uint2(16u));
                    uint2 _11773 = (uint2(_11616 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11775 = _11773.y;
                    uint _11779 = _11773.x + (_11775 * 1664525u);
                    uint2 _36786 = uint2(_11779, _11775 + (_11779 * 1664525u));
                    uint2 _11792 = _36786 ^ (_36786 >> uint2(16u));
                    uint _11794 = _11792.y;
                    uint _11798 = _11792.x + (_11794 * 1664525u);
                    uint2 _36787 = uint2(_11798, _11794 + (_11798 * 1664525u));
                    uint2 _11811 = _36787 ^ (_36787 >> uint2(16u));
                    uint2 _11825 = (uint2(_11616 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11827 = _11825.y;
                    uint _11831 = _11825.x + (_11827 * 1664525u);
                    uint2 _36788 = uint2(_11831, _11827 + (_11831 * 1664525u));
                    uint2 _11844 = _36788 ^ (_36788 >> uint2(16u));
                    uint _11846 = _11844.y;
                    uint _11850 = _11844.x + (_11846 * 1664525u);
                    uint2 _36789 = uint2(_11850, _11846 + (_11850 * 1664525u));
                    uint2 _11863 = _36789 ^ (_36789 >> uint2(16u));
                    float _11651 = _11624.x;
                    float _10810 = ((_10792.z * 255.0) - 128.0) * 0.25;
                    float _10813 = _10810 + (((mix(mix(float((_11437.x ^ _11437.y) >> 8u) * 5.9604644775390625e-08, float((_11489.x ^ _11489.y) >> 8u) * 5.9604644775390625e-08, _11381), mix(float((_11541.x ^ _11541.y) >> 8u) * 5.9604644775390625e-08, float((_11593.x ^ _11593.y) >> 8u) * 5.9604644775390625e-08, _11381), _11354.y) - 0.5) * 0.5) + ((mix(mix(float((_11707.x ^ _11707.y) >> 8u) * 5.9604644775390625e-08, float((_11759.x ^ _11759.y) >> 8u) * 5.9604644775390625e-08, _11651), mix(float((_11811.x ^ _11811.y) >> 8u) * 5.9604644775390625e-08, float((_11863.x ^ _11863.y) >> 8u) * 5.9604644775390625e-08, _11651), _11624.y) - 0.5) * 0.89999997615814208984375));
                    float _10816 = fast::max(fwidth(_10813), 0.0199999995529651641845703125);
                    float _10820 = _10792.x * 15.9375;
                    float _10825 = smoothstep(-_10816, _10816, _10813);
                    float2 _10829 = (_4644._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _11883 = fract(_10829);
                    int2 _11886 = int2(floor(_10829));
                    float2 _11894 = (_11883 * _11883) * (float2(3.0) - (_11883 * 2.0));
                    uint2 _11939 = (uint2(_11886) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11941 = _11939.y;
                    uint _11945 = _11939.x + (_11941 * 1664525u);
                    uint2 _36790 = uint2(_11945, _11941 + (_11945 * 1664525u));
                    uint2 _11958 = _36790 ^ (_36790 >> uint2(16u));
                    uint _11960 = _11958.y;
                    uint _11964 = _11958.x + (_11960 * 1664525u);
                    uint2 _36791 = uint2(_11964, _11960 + (_11964 * 1664525u));
                    uint2 _11977 = _36791 ^ (_36791 >> uint2(16u));
                    uint2 _11991 = (uint2(_11886 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _11993 = _11991.y;
                    uint _11997 = _11991.x + (_11993 * 1664525u);
                    uint2 _36792 = uint2(_11997, _11993 + (_11997 * 1664525u));
                    uint2 _12010 = _36792 ^ (_36792 >> uint2(16u));
                    uint _12012 = _12010.y;
                    uint _12016 = _12010.x + (_12012 * 1664525u);
                    uint2 _36793 = uint2(_12016, _12012 + (_12016 * 1664525u));
                    uint2 _12029 = _36793 ^ (_36793 >> uint2(16u));
                    uint2 _12043 = (uint2(_11886 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12045 = _12043.y;
                    uint _12049 = _12043.x + (_12045 * 1664525u);
                    uint2 _36794 = uint2(_12049, _12045 + (_12049 * 1664525u));
                    uint2 _12062 = _36794 ^ (_36794 >> uint2(16u));
                    uint _12064 = _12062.y;
                    uint _12068 = _12062.x + (_12064 * 1664525u);
                    uint2 _36795 = uint2(_12068, _12064 + (_12068 * 1664525u));
                    uint2 _12081 = _36795 ^ (_36795 >> uint2(16u));
                    uint2 _12095 = (uint2(_11886 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12097 = _12095.y;
                    uint _12101 = _12095.x + (_12097 * 1664525u);
                    uint2 _36796 = uint2(_12101, _12097 + (_12101 * 1664525u));
                    uint2 _12114 = _36796 ^ (_36796 >> uint2(16u));
                    uint _12116 = _12114.y;
                    uint _12120 = _12114.x + (_12116 * 1664525u);
                    uint2 _36797 = uint2(_12120, _12116 + (_12120 * 1664525u));
                    uint2 _12133 = _36797 ^ (_36797 >> uint2(16u));
                    float _11921 = _11894.x;
                    float _11930 = mix(mix(float((_11977.x ^ _11977.y) >> 8u) * 5.9604644775390625e-08, float((_12029.x ^ _12029.y) >> 8u) * 5.9604644775390625e-08, _11921), mix(float((_12081.x ^ _12081.y) >> 8u) * 5.9604644775390625e-08, float((_12133.x ^ _12133.y) >> 8u) * 5.9604644775390625e-08, _11921), _11894.y);
                    float2 _10845 = (_4644._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12153 = fract(_10845);
                    int2 _12156 = int2(floor(_10845));
                    float2 _12164 = (_12153 * _12153) * (float2(3.0) - (_12153 * 2.0));
                    uint2 _12209 = (uint2(_12156) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12211 = _12209.y;
                    uint _12215 = _12209.x + (_12211 * 1664525u);
                    uint2 _36798 = uint2(_12215, _12211 + (_12215 * 1664525u));
                    uint2 _12228 = _36798 ^ (_36798 >> uint2(16u));
                    uint _12230 = _12228.y;
                    uint _12234 = _12228.x + (_12230 * 1664525u);
                    uint2 _36799 = uint2(_12234, _12230 + (_12234 * 1664525u));
                    uint2 _12247 = _36799 ^ (_36799 >> uint2(16u));
                    uint2 _12261 = (uint2(_12156 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12263 = _12261.y;
                    uint _12267 = _12261.x + (_12263 * 1664525u);
                    uint2 _36800 = uint2(_12267, _12263 + (_12267 * 1664525u));
                    uint2 _12280 = _36800 ^ (_36800 >> uint2(16u));
                    uint _12282 = _12280.y;
                    uint _12286 = _12280.x + (_12282 * 1664525u);
                    uint2 _36801 = uint2(_12286, _12282 + (_12286 * 1664525u));
                    uint2 _12299 = _36801 ^ (_36801 >> uint2(16u));
                    uint2 _12313 = (uint2(_12156 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12315 = _12313.y;
                    uint _12319 = _12313.x + (_12315 * 1664525u);
                    uint2 _36802 = uint2(_12319, _12315 + (_12319 * 1664525u));
                    uint2 _12332 = _36802 ^ (_36802 >> uint2(16u));
                    uint _12334 = _12332.y;
                    uint _12338 = _12332.x + (_12334 * 1664525u);
                    uint2 _36803 = uint2(_12338, _12334 + (_12338 * 1664525u));
                    uint2 _12351 = _36803 ^ (_36803 >> uint2(16u));
                    uint2 _12365 = (uint2(_12156 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12367 = _12365.y;
                    uint _12371 = _12365.x + (_12367 * 1664525u);
                    uint2 _36804 = uint2(_12371, _12367 + (_12371 * 1664525u));
                    uint2 _12384 = _36804 ^ (_36804 >> uint2(16u));
                    uint _12386 = _12384.y;
                    uint _12390 = _12384.x + (_12386 * 1664525u);
                    uint2 _36805 = uint2(_12390, _12386 + (_12390 * 1664525u));
                    uint2 _12403 = _36805 ^ (_36805 >> uint2(16u));
                    float _12191 = _12164.x;
                    float _10849 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _11930), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _11930), _10813) * (1.0 - _10825)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12247.x ^ _12247.y) >> 8u) * 5.9604644775390625e-08, float((_12299.x ^ _12299.y) >> 8u) * 5.9604644775390625e-08, _12191), mix(float((_12351.x ^ _12351.y) >> 8u) * 5.9604644775390625e-08, float((_12403.x ^ _12403.y) >> 8u) * 5.9604644775390625e-08, _12191), _12164.y)));
                    float2 _10851 = _4644._m0.xy * 0.23299999535083770751953125;
                    float2 _12418 = dfdx(_10851);
                    float2 _12420 = dfdy(_10851);
                    float _12425 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _12439 = (0.5 * exp2(log2(fast::max(fast::max(length(_12418), length(_12420)) * _12425, 1.0)))) / _12425;
                    float2 _12447 = fast::clamp(fract(_10851), float2(_12439), float2(1.0 - _12439));
                    float3 _12462 = _1172.sample(_1172Smplr, float2(_12447.x, _12447.y * 0.5), gradient2d(_12418 * float2(1.0, 0.5), _12420 * float2(1.0, 0.5))).xyz;
                    float2 _10861 = (float2(_4644._m0.y, -_4644._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _12472 = dfdx(_10861);
                    float2 _12474 = dfdy(_10861);
                    float _12479 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _12493 = (0.5 * exp2(log2(fast::max(fast::max(length(_12472), length(_12474)) * _12479, 1.0)))) / _12479;
                    float2 _12501 = fast::clamp(fract(_10861), float2(_12493), float2(1.0 - _12493));
                    float2 _10875 = float2(1.0) / float2(int2(_1176.get_width(), _1176.get_height()));
                    float2 _10880 = float2(_10875.x, 0.0);
                    float2 _10897 = float2(0.0, _10875.y);
                    float _10915 = floor((_10792.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _10936 = (_4644._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _12531 = fract(_10936);
                    int2 _12534 = int2(floor(_10936));
                    float2 _12542 = (_12531 * _12531) * (float2(3.0) - (_12531 * 2.0));
                    uint2 _12587 = (uint2(_12534) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12589 = _12587.y;
                    uint _12593 = _12587.x + (_12589 * 1664525u);
                    uint2 _36806 = uint2(_12593, _12589 + (_12593 * 1664525u));
                    uint2 _12606 = _36806 ^ (_36806 >> uint2(16u));
                    uint _12608 = _12606.y;
                    uint _12612 = _12606.x + (_12608 * 1664525u);
                    uint2 _36807 = uint2(_12612, _12608 + (_12612 * 1664525u));
                    uint2 _12625 = _36807 ^ (_36807 >> uint2(16u));
                    uint2 _12639 = (uint2(_12534 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12641 = _12639.y;
                    uint _12645 = _12639.x + (_12641 * 1664525u);
                    uint2 _36808 = uint2(_12645, _12641 + (_12645 * 1664525u));
                    uint2 _12658 = _36808 ^ (_36808 >> uint2(16u));
                    uint _12660 = _12658.y;
                    uint _12664 = _12658.x + (_12660 * 1664525u);
                    uint2 _36809 = uint2(_12664, _12660 + (_12664 * 1664525u));
                    uint2 _12677 = _36809 ^ (_36809 >> uint2(16u));
                    uint2 _12691 = (uint2(_12534 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12693 = _12691.y;
                    uint _12697 = _12691.x + (_12693 * 1664525u);
                    uint2 _36810 = uint2(_12697, _12693 + (_12697 * 1664525u));
                    uint2 _12710 = _36810 ^ (_36810 >> uint2(16u));
                    uint _12712 = _12710.y;
                    uint _12716 = _12710.x + (_12712 * 1664525u);
                    uint2 _36811 = uint2(_12716, _12712 + (_12716 * 1664525u));
                    uint2 _12729 = _36811 ^ (_36811 >> uint2(16u));
                    uint2 _12743 = (uint2(_12534 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12745 = _12743.y;
                    uint _12749 = _12743.x + (_12745 * 1664525u);
                    uint2 _36812 = uint2(_12749, _12745 + (_12749 * 1664525u));
                    uint2 _12762 = _36812 ^ (_36812 >> uint2(16u));
                    uint _12764 = _12762.y;
                    uint _12768 = _12762.x + (_12764 * 1664525u);
                    uint2 _36813 = uint2(_12768, _12764 + (_12768 * 1664525u));
                    uint2 _12781 = _36813 ^ (_36813 >> uint2(16u));
                    float _12569 = _12542.x;
                    float _10940 = ((_10820 - _10810) * ((dot(float2(_1176.sample(_1176Smplr, (_10789 + _10880)).z - _1176.sample(_1176Smplr, (_10789 - _10880)).z, _1176.sample(_1176Smplr, (_10789 - _10897)).z - _1176.sample(_1176Smplr, (_10789 + _10897)).z), float2(-sin(_10915), cos(_10915))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_12625.x ^ _12625.y) >> 8u) * 5.9604644775390625e-08, float((_12677.x ^ _12677.y) >> 8u) * 5.9604644775390625e-08, _12569), mix(float((_12729.x ^ _12729.y) >> 8u) * 5.9604644775390625e-08, float((_12781.x ^ _12781.y) >> 8u) * 5.9604644775390625e-08, _12569), _12542.y) - 0.5));
                    float _10943 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _10820);
                    float2 _10957 = (_4644._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _12801 = fract(_10957);
                    int2 _12804 = int2(floor(_10957));
                    float2 _12812 = (_12801 * _12801) * (float2(3.0) - (_12801 * 2.0));
                    uint2 _12857 = (uint2(_12804) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12859 = _12857.y;
                    uint _12863 = _12857.x + (_12859 * 1664525u);
                    uint2 _36814 = uint2(_12863, _12859 + (_12863 * 1664525u));
                    uint2 _12876 = _36814 ^ (_36814 >> uint2(16u));
                    uint _12878 = _12876.y;
                    uint _12882 = _12876.x + (_12878 * 1664525u);
                    uint2 _36815 = uint2(_12882, _12878 + (_12882 * 1664525u));
                    uint2 _12895 = _36815 ^ (_36815 >> uint2(16u));
                    uint2 _12909 = (uint2(_12804 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12911 = _12909.y;
                    uint _12915 = _12909.x + (_12911 * 1664525u);
                    uint2 _36816 = uint2(_12915, _12911 + (_12915 * 1664525u));
                    uint2 _12928 = _36816 ^ (_36816 >> uint2(16u));
                    uint _12930 = _12928.y;
                    uint _12934 = _12928.x + (_12930 * 1664525u);
                    uint2 _36817 = uint2(_12934, _12930 + (_12934 * 1664525u));
                    uint2 _12947 = _36817 ^ (_36817 >> uint2(16u));
                    uint2 _12961 = (uint2(_12804 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12963 = _12961.y;
                    uint _12967 = _12961.x + (_12963 * 1664525u);
                    uint2 _36818 = uint2(_12967, _12963 + (_12967 * 1664525u));
                    uint2 _12980 = _36818 ^ (_36818 >> uint2(16u));
                    uint _12982 = _12980.y;
                    uint _12986 = _12980.x + (_12982 * 1664525u);
                    uint2 _36819 = uint2(_12986, _12982 + (_12986 * 1664525u));
                    uint2 _12999 = _36819 ^ (_36819 >> uint2(16u));
                    uint2 _13013 = (uint2(_12804 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13015 = _13013.y;
                    uint _13019 = _13013.x + (_13015 * 1664525u);
                    uint2 _36820 = uint2(_13019, _13015 + (_13019 * 1664525u));
                    uint2 _13032 = _36820 ^ (_36820 >> uint2(16u));
                    uint _13034 = _13032.y;
                    uint _13038 = _13032.x + (_13034 * 1664525u);
                    uint2 _36821 = uint2(_13038, _13034 + (_13038 * 1664525u));
                    uint2 _13051 = _36821 ^ (_36821 >> uint2(16u));
                    float _12839 = _12812.x;
                    float2 _10972 = (_4644._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13071 = fract(_10972);
                    int2 _13074 = int2(floor(_10972));
                    float2 _13082 = (_13071 * _13071) * (float2(3.0) - (_13071 * 2.0));
                    uint2 _13127 = (uint2(_13074) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13129 = _13127.y;
                    uint _13133 = _13127.x + (_13129 * 1664525u);
                    uint2 _36822 = uint2(_13133, _13129 + (_13133 * 1664525u));
                    uint2 _13146 = _36822 ^ (_36822 >> uint2(16u));
                    uint _13148 = _13146.y;
                    uint _13152 = _13146.x + (_13148 * 1664525u);
                    uint2 _36823 = uint2(_13152, _13148 + (_13152 * 1664525u));
                    uint2 _13165 = _36823 ^ (_36823 >> uint2(16u));
                    uint2 _13179 = (uint2(_13074 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13181 = _13179.y;
                    uint _13185 = _13179.x + (_13181 * 1664525u);
                    uint2 _36824 = uint2(_13185, _13181 + (_13185 * 1664525u));
                    uint2 _13198 = _36824 ^ (_36824 >> uint2(16u));
                    uint _13200 = _13198.y;
                    uint _13204 = _13198.x + (_13200 * 1664525u);
                    uint2 _36825 = uint2(_13204, _13200 + (_13204 * 1664525u));
                    uint2 _13217 = _36825 ^ (_36825 >> uint2(16u));
                    uint2 _13231 = (uint2(_13074 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13233 = _13231.y;
                    uint _13237 = _13231.x + (_13233 * 1664525u);
                    uint2 _36826 = uint2(_13237, _13233 + (_13237 * 1664525u));
                    uint2 _13250 = _36826 ^ (_36826 >> uint2(16u));
                    uint _13252 = _13250.y;
                    uint _13256 = _13250.x + (_13252 * 1664525u);
                    uint2 _36827 = uint2(_13256, _13252 + (_13256 * 1664525u));
                    uint2 _13269 = _36827 ^ (_36827 >> uint2(16u));
                    uint2 _13283 = (uint2(_13074 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13285 = _13283.y;
                    uint _13289 = _13283.x + (_13285 * 1664525u);
                    uint2 _36828 = uint2(_13289, _13285 + (_13289 * 1664525u));
                    uint2 _13302 = _36828 ^ (_36828 >> uint2(16u));
                    uint _13304 = _13302.y;
                    uint _13308 = _13302.x + (_13304 * 1664525u);
                    uint2 _36829 = uint2(_13308, _13304 + (_13308 * 1664525u));
                    uint2 _13321 = _36829 ^ (_36829 >> uint2(16u));
                    float _13109 = _13082.x;
                    float2 _10978 = (_4644._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _13341 = fract(_10978);
                    int2 _13344 = int2(floor(_10978));
                    float2 _13352 = (_13341 * _13341) * (float2(3.0) - (_13341 * 2.0));
                    uint2 _13397 = (uint2(_13344) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13399 = _13397.y;
                    uint _13403 = _13397.x + (_13399 * 1664525u);
                    uint2 _36830 = uint2(_13403, _13399 + (_13403 * 1664525u));
                    uint2 _13416 = _36830 ^ (_36830 >> uint2(16u));
                    uint _13418 = _13416.y;
                    uint _13422 = _13416.x + (_13418 * 1664525u);
                    uint2 _36831 = uint2(_13422, _13418 + (_13422 * 1664525u));
                    uint2 _13435 = _36831 ^ (_36831 >> uint2(16u));
                    uint2 _13449 = (uint2(_13344 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13451 = _13449.y;
                    uint _13455 = _13449.x + (_13451 * 1664525u);
                    uint2 _36832 = uint2(_13455, _13451 + (_13455 * 1664525u));
                    uint2 _13468 = _36832 ^ (_36832 >> uint2(16u));
                    uint _13470 = _13468.y;
                    uint _13474 = _13468.x + (_13470 * 1664525u);
                    uint2 _36833 = uint2(_13474, _13470 + (_13474 * 1664525u));
                    uint2 _13487 = _36833 ^ (_36833 >> uint2(16u));
                    uint2 _13501 = (uint2(_13344 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13503 = _13501.y;
                    uint _13507 = _13501.x + (_13503 * 1664525u);
                    uint2 _36834 = uint2(_13507, _13503 + (_13507 * 1664525u));
                    uint2 _13520 = _36834 ^ (_36834 >> uint2(16u));
                    uint _13522 = _13520.y;
                    uint _13526 = _13520.x + (_13522 * 1664525u);
                    uint2 _36835 = uint2(_13526, _13522 + (_13526 * 1664525u));
                    uint2 _13539 = _36835 ^ (_36835 >> uint2(16u));
                    uint2 _13553 = (uint2(_13344 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13555 = _13553.y;
                    uint _13559 = _13553.x + (_13555 * 1664525u);
                    uint2 _36836 = uint2(_13559, _13555 + (_13559 * 1664525u));
                    uint2 _13572 = _36836 ^ (_36836 >> uint2(16u));
                    uint _13574 = _13572.y;
                    uint _13578 = _13572.x + (_13574 * 1664525u);
                    uint2 _36837 = uint2(_13578, _13574 + (_13578 * 1664525u));
                    uint2 _13591 = _36837 ^ (_36837 >> uint2(16u));
                    float _13379 = _13352.x;
                    float _10995 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_10940))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _10820))) * _10943) * _10825) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13165.x ^ _13165.y) >> 8u) * 5.9604644775390625e-08, float((_13217.x ^ _13217.y) >> 8u) * 5.9604644775390625e-08, _13109), mix(float((_13269.x ^ _13269.y) >> 8u) * 5.9604644775390625e-08, float((_13321.x ^ _13321.y) >> 8u) * 5.9604644775390625e-08, _13109), _13082.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_13435.x ^ _13435.y) >> 8u) * 5.9604644775390625e-08, float((_13487.x ^ _13487.y) >> 8u) * 5.9604644775390625e-08, _13379), mix(float((_13539.x ^ _13539.y) >> 8u) * 5.9604644775390625e-08, float((_13591.x ^ _13591.y) >> 8u) * 5.9604644775390625e-08, _13379), _13352.y)));
                    float3 _11000 = (_12462 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1172.sample(_1172Smplr, float2(_12501.x, _12501.y * 0.5), gradient2d(_12472 * float2(1.0, 0.5), _12474 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10940 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_10940 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_12895.x ^ _12895.y) >> 8u) * 5.9604644775390625e-08, float((_12947.x ^ _12947.y) >> 8u) * 5.9604644775390625e-08, _12839), mix(float((_12999.x ^ _12999.y) >> 8u) * 5.9604644775390625e-08, float((_13051.x ^ _13051.y) >> 8u) * 5.9604644775390625e-08, _12839), _12812.y))) * _10943) * _10825)));
                    float3 _11007 = mix(_11000, _11000 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _10995));
                    float _11021 = _10785.x;
                    float _11028 = _10785.y;
                    float _11040 = _10792.w * 63.75;
                    float2 _11044 = (_4644._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _13611 = fract(_11044);
                    int2 _13614 = int2(floor(_11044));
                    float2 _13622 = (_13611 * _13611) * (float2(3.0) - (_13611 * 2.0));
                    uint2 _13667 = (uint2(_13614) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13669 = _13667.y;
                    uint _13673 = _13667.x + (_13669 * 1664525u);
                    uint2 _36838 = uint2(_13673, _13669 + (_13673 * 1664525u));
                    uint2 _13686 = _36838 ^ (_36838 >> uint2(16u));
                    uint _13688 = _13686.y;
                    uint _13692 = _13686.x + (_13688 * 1664525u);
                    uint2 _36839 = uint2(_13692, _13688 + (_13692 * 1664525u));
                    uint2 _13705 = _36839 ^ (_36839 >> uint2(16u));
                    uint2 _13719 = (uint2(_13614 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13721 = _13719.y;
                    uint _13725 = _13719.x + (_13721 * 1664525u);
                    uint2 _36840 = uint2(_13725, _13721 + (_13725 * 1664525u));
                    uint2 _13738 = _36840 ^ (_36840 >> uint2(16u));
                    uint _13740 = _13738.y;
                    uint _13744 = _13738.x + (_13740 * 1664525u);
                    uint2 _36841 = uint2(_13744, _13740 + (_13744 * 1664525u));
                    uint2 _13757 = _36841 ^ (_36841 >> uint2(16u));
                    uint2 _13771 = (uint2(_13614 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13773 = _13771.y;
                    uint _13777 = _13771.x + (_13773 * 1664525u);
                    uint2 _36842 = uint2(_13777, _13773 + (_13777 * 1664525u));
                    uint2 _13790 = _36842 ^ (_36842 >> uint2(16u));
                    uint _13792 = _13790.y;
                    uint _13796 = _13790.x + (_13792 * 1664525u);
                    uint2 _36843 = uint2(_13796, _13792 + (_13796 * 1664525u));
                    uint2 _13809 = _36843 ^ (_36843 >> uint2(16u));
                    uint2 _13823 = (uint2(_13614 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13825 = _13823.y;
                    uint _13829 = _13823.x + (_13825 * 1664525u);
                    uint2 _36844 = uint2(_13829, _13825 + (_13829 * 1664525u));
                    uint2 _13842 = _36844 ^ (_36844 >> uint2(16u));
                    uint _13844 = _13842.y;
                    uint _13848 = _13842.x + (_13844 * 1664525u);
                    uint2 _36845 = uint2(_13848, _13844 + (_13848 * 1664525u));
                    uint2 _13861 = _36845 ^ (_36845 >> uint2(16u));
                    float _13649 = _13622.x;
                    float _11047 = (mix(mix(float((_13705.x ^ _13705.y) >> 8u) * 5.9604644775390625e-08, float((_13757.x ^ _13757.y) >> 8u) * 5.9604644775390625e-08, _13649), mix(float((_13809.x ^ _13809.y) >> 8u) * 5.9604644775390625e-08, float((_13861.x ^ _13861.y) >> 8u) * 5.9604644775390625e-08, _13649), _13622.y) - 0.5) * 1.60000002384185791015625;
                    float _11058 = (1.0 - smoothstep(1.0 + _11047, 3.0 + _11047, _11040)) * (1.0 - step(60.0, _11040));
                    float3 _11070 = fast::normalize(_4644._m1);
                    float2 _11074 = (_4644._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _13881 = fract(_11074);
                    int2 _13884 = int2(floor(_11074));
                    float2 _13892 = (_13881 * _13881) * (float2(3.0) - (_13881 * 2.0));
                    uint2 _13937 = (uint2(_13884) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13939 = _13937.y;
                    uint _13943 = _13937.x + (_13939 * 1664525u);
                    uint2 _36846 = uint2(_13943, _13939 + (_13943 * 1664525u));
                    uint2 _13956 = _36846 ^ (_36846 >> uint2(16u));
                    uint _13958 = _13956.y;
                    uint _13962 = _13956.x + (_13958 * 1664525u);
                    uint2 _36847 = uint2(_13962, _13958 + (_13962 * 1664525u));
                    uint2 _13975 = _36847 ^ (_36847 >> uint2(16u));
                    uint2 _13989 = (uint2(_13884 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13991 = _13989.y;
                    uint _13995 = _13989.x + (_13991 * 1664525u);
                    uint2 _36848 = uint2(_13995, _13991 + (_13995 * 1664525u));
                    uint2 _14008 = _36848 ^ (_36848 >> uint2(16u));
                    uint _14010 = _14008.y;
                    uint _14014 = _14008.x + (_14010 * 1664525u);
                    uint2 _36849 = uint2(_14014, _14010 + (_14014 * 1664525u));
                    uint2 _14027 = _36849 ^ (_36849 >> uint2(16u));
                    uint2 _14041 = (uint2(_13884 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14043 = _14041.y;
                    uint _14047 = _14041.x + (_14043 * 1664525u);
                    uint2 _36850 = uint2(_14047, _14043 + (_14047 * 1664525u));
                    uint2 _14060 = _36850 ^ (_36850 >> uint2(16u));
                    uint _14062 = _14060.y;
                    uint _14066 = _14060.x + (_14062 * 1664525u);
                    uint2 _36851 = uint2(_14066, _14062 + (_14066 * 1664525u));
                    uint2 _14079 = _36851 ^ (_36851 >> uint2(16u));
                    uint2 _14093 = (uint2(_13884 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14095 = _14093.y;
                    uint _14099 = _14093.x + (_14095 * 1664525u);
                    uint2 _36852 = uint2(_14099, _14095 + (_14099 * 1664525u));
                    uint2 _14112 = _36852 ^ (_36852 >> uint2(16u));
                    uint _14114 = _14112.y;
                    uint _14118 = _14112.x + (_14114 * 1664525u);
                    uint2 _36853 = uint2(_14118, _14114 + (_14118 * 1664525u));
                    uint2 _14131 = _36853 ^ (_36853 >> uint2(16u));
                    float _13919 = _13892.x;
                    float2 _11081 = (_4644._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14151 = fract(_11081);
                    int2 _14154 = int2(floor(_11081));
                    float2 _14162 = (_14151 * _14151) * (float2(3.0) - (_14151 * 2.0));
                    uint2 _14207 = (uint2(_14154) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14209 = _14207.y;
                    uint _14213 = _14207.x + (_14209 * 1664525u);
                    uint2 _36854 = uint2(_14213, _14209 + (_14213 * 1664525u));
                    uint2 _14226 = _36854 ^ (_36854 >> uint2(16u));
                    uint _14228 = _14226.y;
                    uint _14232 = _14226.x + (_14228 * 1664525u);
                    uint2 _36855 = uint2(_14232, _14228 + (_14232 * 1664525u));
                    uint2 _14245 = _36855 ^ (_36855 >> uint2(16u));
                    uint2 _14259 = (uint2(_14154 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14261 = _14259.y;
                    uint _14265 = _14259.x + (_14261 * 1664525u);
                    uint2 _36856 = uint2(_14265, _14261 + (_14265 * 1664525u));
                    uint2 _14278 = _36856 ^ (_36856 >> uint2(16u));
                    uint _14280 = _14278.y;
                    uint _14284 = _14278.x + (_14280 * 1664525u);
                    uint2 _36857 = uint2(_14284, _14280 + (_14284 * 1664525u));
                    uint2 _14297 = _36857 ^ (_36857 >> uint2(16u));
                    uint2 _14311 = (uint2(_14154 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14313 = _14311.y;
                    uint _14317 = _14311.x + (_14313 * 1664525u);
                    uint2 _36858 = uint2(_14317, _14313 + (_14317 * 1664525u));
                    uint2 _14330 = _36858 ^ (_36858 >> uint2(16u));
                    uint _14332 = _14330.y;
                    uint _14336 = _14330.x + (_14332 * 1664525u);
                    uint2 _36859 = uint2(_14336, _14332 + (_14336 * 1664525u));
                    uint2 _14349 = _36859 ^ (_36859 >> uint2(16u));
                    uint2 _14363 = (uint2(_14154 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14365 = _14363.y;
                    uint _14369 = _14363.x + (_14365 * 1664525u);
                    uint2 _36860 = uint2(_14369, _14365 + (_14369 * 1664525u));
                    uint2 _14382 = _36860 ^ (_36860 >> uint2(16u));
                    uint _14384 = _14382.y;
                    uint _14388 = _14382.x + (_14384 * 1664525u);
                    uint2 _36861 = uint2(_14388, _14384 + (_14388 * 1664525u));
                    uint2 _14401 = _36861 ^ (_36861 >> uint2(16u));
                    float _14189 = _14162.x;
                    float2 _11089 = (_4644._m0.xy * 9.0) + float2(71.0);
                    float2 _14421 = fract(_11089);
                    int2 _14424 = int2(floor(_11089));
                    float2 _14432 = (_14421 * _14421) * (float2(3.0) - (_14421 * 2.0));
                    uint2 _14477 = (uint2(_14424) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14479 = _14477.y;
                    uint _14483 = _14477.x + (_14479 * 1664525u);
                    uint2 _36862 = uint2(_14483, _14479 + (_14483 * 1664525u));
                    uint2 _14496 = _36862 ^ (_36862 >> uint2(16u));
                    uint _14498 = _14496.y;
                    uint _14502 = _14496.x + (_14498 * 1664525u);
                    uint2 _36863 = uint2(_14502, _14498 + (_14502 * 1664525u));
                    uint2 _14515 = _36863 ^ (_36863 >> uint2(16u));
                    uint2 _14529 = (uint2(_14424 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14531 = _14529.y;
                    uint _14535 = _14529.x + (_14531 * 1664525u);
                    uint2 _36864 = uint2(_14535, _14531 + (_14535 * 1664525u));
                    uint2 _14548 = _36864 ^ (_36864 >> uint2(16u));
                    uint _14550 = _14548.y;
                    uint _14554 = _14548.x + (_14550 * 1664525u);
                    uint2 _36865 = uint2(_14554, _14550 + (_14554 * 1664525u));
                    uint2 _14567 = _36865 ^ (_36865 >> uint2(16u));
                    uint2 _14581 = (uint2(_14424 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14583 = _14581.y;
                    uint _14587 = _14581.x + (_14583 * 1664525u);
                    uint2 _36866 = uint2(_14587, _14583 + (_14587 * 1664525u));
                    uint2 _14600 = _36866 ^ (_36866 >> uint2(16u));
                    uint _14602 = _14600.y;
                    uint _14606 = _14600.x + (_14602 * 1664525u);
                    uint2 _36867 = uint2(_14606, _14602 + (_14606 * 1664525u));
                    uint2 _14619 = _36867 ^ (_36867 >> uint2(16u));
                    uint2 _14633 = (uint2(_14424 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14635 = _14633.y;
                    uint _14639 = _14633.x + (_14635 * 1664525u);
                    uint2 _36868 = uint2(_14639, _14635 + (_14639 * 1664525u));
                    uint2 _14652 = _36868 ^ (_36868 >> uint2(16u));
                    uint _14654 = _14652.y;
                    uint _14658 = _14652.x + (_14654 * 1664525u);
                    uint2 _36869 = uint2(_14658, _14654 + (_14658 * 1664525u));
                    uint2 _14671 = _36869 ^ (_36869 >> uint2(16u));
                    float _14459 = _14432.x;
                    float _11093 = (((mix(mix(float((_13975.x ^ _13975.y) >> 8u) * 5.9604644775390625e-08, float((_14027.x ^ _14027.y) >> 8u) * 5.9604644775390625e-08, _13919), mix(float((_14079.x ^ _14079.y) >> 8u) * 5.9604644775390625e-08, float((_14131.x ^ _14131.y) >> 8u) * 5.9604644775390625e-08, _13919), _13892.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14245.x ^ _14245.y) >> 8u) * 5.9604644775390625e-08, float((_14297.x ^ _14297.y) >> 8u) * 5.9604644775390625e-08, _14189), mix(float((_14349.x ^ _14349.y) >> 8u) * 5.9604644775390625e-08, float((_14401.x ^ _14401.y) >> 8u) * 5.9604644775390625e-08, _14189), _14162.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_14515.x ^ _14515.y) >> 8u) * 5.9604644775390625e-08, float((_14567.x ^ _14567.y) >> 8u) * 5.9604644775390625e-08, _14459), mix(float((_14619.x ^ _14619.y) >> 8u) * 5.9604644775390625e-08, float((_14671.x ^ _14671.y) >> 8u) * 5.9604644775390625e-08, _14459), _14432.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11096 = _11070.z;
                    float _11099 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11096 + fast::clamp(_11093, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11103 = powr(abs(_11070.xy), float2(4.0));
                    float2 _11112 = _11103 / float2((_11103.x + _11103.y) + 9.9999997473787516355514526367188e-05);
                    float _11118 = _11112.x;
                    float _11119 = mix(_4644._m0.y, _4644._m0.x, _11118);
                    float2 _11130 = float2(_4644._m0.xz);
                    float2 _11131 = _11130 * 0.20000000298023223876953125;
                    float2 _14686 = dfdx(_11131);
                    float2 _14688 = dfdy(_11131);
                    float _14693 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14707 = (0.5 * exp2(log2(fast::max(fast::max(length(_14686), length(_14688)) * _14693, 1.0)))) / _14693;
                    float2 _14715 = fast::clamp(fract(_11131), float2(_14707), float2(1.0 - _14707));
                    float2 _11137 = float2(_4644._m0.yz);
                    float2 _11138 = _11137 * 0.20000000298023223876953125;
                    float2 _14740 = dfdx(_11138);
                    float2 _14742 = dfdy(_11138);
                    float _14747 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14761 = (0.5 * exp2(log2(fast::max(fast::max(length(_14740), length(_14742)) * _14747, 1.0)))) / _14747;
                    float2 _14769 = fast::clamp(fract(_11138), float2(_14761), float2(1.0 - _14761));
                    float3 _11142 = float3(_11118);
                    float2 _11145 = _4644._m0.xy * 0.20000000298023223876953125;
                    float2 _14794 = dfdx(_11145);
                    float2 _14796 = dfdy(_11145);
                    float _14801 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14815 = (0.5 * exp2(log2(fast::max(fast::max(length(_14794), length(_14796)) * _14801, 1.0)))) / _14801;
                    float2 _14823 = fast::clamp(fract(_11145), float2(_14815), float2(1.0 - _14815));
                    float3 _11148 = float3(smoothstep(0.5, 0.800000011920928955078125, _11096));
                    float2 _11157 = (_11130 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14848 = dfdx(_11157);
                    float2 _14850 = dfdy(_11157);
                    float _14855 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14869 = (0.5 * exp2(log2(fast::max(fast::max(length(_14848), length(_14850)) * _14855, 1.0)))) / _14855;
                    float2 _14877 = fast::clamp(fract(_11157), float2(_14869), float2(1.0 - _14869));
                    float2 _11166 = (_11137 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14902 = dfdx(_11166);
                    float2 _14904 = dfdy(_11166);
                    float _14909 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14923 = (0.5 * exp2(log2(fast::max(fast::max(length(_14902), length(_14904)) * _14909, 1.0)))) / _14909;
                    float2 _14931 = fast::clamp(fract(_11166), float2(_14923), float2(1.0 - _14923));
                    float2 _11175 = (_4644._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _14956 = dfdx(_11175);
                    float2 _14958 = dfdy(_11175);
                    float _14963 = float(int2(_1172.get_width(), _1172.get_height()).x);
                    float _14977 = (0.5 * exp2(log2(fast::max(fast::max(length(_14956), length(_14958)) * _14963, 1.0)))) / _14963;
                    float2 _14985 = fast::clamp(fract(_11175), float2(_14977), float2(1.0 - _14977));
                    float2 _11183 = (_4644._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15015 = fract(_11183);
                    int2 _15018 = int2(floor(_11183));
                    float2 _15026 = (_15015 * _15015) * (float2(3.0) - (_15015 * 2.0));
                    uint2 _15071 = (uint2(_15018) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15073 = _15071.y;
                    uint _15077 = _15071.x + (_15073 * 1664525u);
                    uint2 _36870 = uint2(_15077, _15073 + (_15077 * 1664525u));
                    uint2 _15090 = _36870 ^ (_36870 >> uint2(16u));
                    uint _15092 = _15090.y;
                    uint _15096 = _15090.x + (_15092 * 1664525u);
                    uint2 _36871 = uint2(_15096, _15092 + (_15096 * 1664525u));
                    uint2 _15109 = _36871 ^ (_36871 >> uint2(16u));
                    uint2 _15123 = (uint2(_15018 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15125 = _15123.y;
                    uint _15129 = _15123.x + (_15125 * 1664525u);
                    uint2 _36872 = uint2(_15129, _15125 + (_15129 * 1664525u));
                    uint2 _15142 = _36872 ^ (_36872 >> uint2(16u));
                    uint _15144 = _15142.y;
                    uint _15148 = _15142.x + (_15144 * 1664525u);
                    uint2 _36873 = uint2(_15148, _15144 + (_15148 * 1664525u));
                    uint2 _15161 = _36873 ^ (_36873 >> uint2(16u));
                    uint2 _15175 = (uint2(_15018 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15177 = _15175.y;
                    uint _15181 = _15175.x + (_15177 * 1664525u);
                    uint2 _36874 = uint2(_15181, _15177 + (_15181 * 1664525u));
                    uint2 _15194 = _36874 ^ (_36874 >> uint2(16u));
                    uint _15196 = _15194.y;
                    uint _15200 = _15194.x + (_15196 * 1664525u);
                    uint2 _36875 = uint2(_15200, _15196 + (_15200 * 1664525u));
                    uint2 _15213 = _36875 ^ (_36875 >> uint2(16u));
                    uint2 _15227 = (uint2(_15018 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15229 = _15227.y;
                    uint _15233 = _15227.x + (_15229 * 1664525u);
                    uint2 _36876 = uint2(_15233, _15229 + (_15233 * 1664525u));
                    uint2 _15246 = _36876 ^ (_36876 >> uint2(16u));
                    uint _15248 = _15246.y;
                    uint _15252 = _15246.x + (_15248 * 1664525u);
                    uint2 _36877 = uint2(_15252, _15248 + (_15252 * 1664525u));
                    uint2 _15265 = _36877 ^ (_36877 >> uint2(16u));
                    float _15053 = _15026.x;
                    float2 _11196 = (float2(_4644._m0.x + _4644._m0.y, _4644._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _15285 = fract(_11196);
                    int2 _15288 = int2(floor(_11196));
                    float2 _15296 = (_15285 * _15285) * (float2(3.0) - (_15285 * 2.0));
                    uint2 _15341 = (uint2(_15288) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15343 = _15341.y;
                    uint _15347 = _15341.x + (_15343 * 1664525u);
                    uint2 _36878 = uint2(_15347, _15343 + (_15347 * 1664525u));
                    uint2 _15360 = _36878 ^ (_36878 >> uint2(16u));
                    uint _15362 = _15360.y;
                    uint _15366 = _15360.x + (_15362 * 1664525u);
                    uint2 _36879 = uint2(_15366, _15362 + (_15366 * 1664525u));
                    uint2 _15379 = _36879 ^ (_36879 >> uint2(16u));
                    uint2 _15393 = (uint2(_15288 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15395 = _15393.y;
                    uint _15399 = _15393.x + (_15395 * 1664525u);
                    uint2 _36880 = uint2(_15399, _15395 + (_15399 * 1664525u));
                    uint2 _15412 = _36880 ^ (_36880 >> uint2(16u));
                    uint _15414 = _15412.y;
                    uint _15418 = _15412.x + (_15414 * 1664525u);
                    uint2 _36881 = uint2(_15418, _15414 + (_15418 * 1664525u));
                    uint2 _15431 = _36881 ^ (_36881 >> uint2(16u));
                    uint2 _15445 = (uint2(_15288 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15447 = _15445.y;
                    uint _15451 = _15445.x + (_15447 * 1664525u);
                    uint2 _36882 = uint2(_15451, _15447 + (_15451 * 1664525u));
                    uint2 _15464 = _36882 ^ (_36882 >> uint2(16u));
                    uint _15466 = _15464.y;
                    uint _15470 = _15464.x + (_15466 * 1664525u);
                    uint2 _36883 = uint2(_15470, _15466 + (_15470 * 1664525u));
                    uint2 _15483 = _36883 ^ (_36883 >> uint2(16u));
                    uint2 _15497 = (uint2(_15288 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15499 = _15497.y;
                    uint _15503 = _15497.x + (_15499 * 1664525u);
                    uint2 _36884 = uint2(_15503, _15499 + (_15503 * 1664525u));
                    uint2 _15516 = _36884 ^ (_36884 >> uint2(16u));
                    uint _15518 = _15516.y;
                    uint _15522 = _15516.x + (_15518 * 1664525u);
                    uint2 _36885 = uint2(_15522, _15518 + (_15522 * 1664525u));
                    uint2 _15535 = _36885 ^ (_36885 >> uint2(16u));
                    float _15323 = _15296.x;
                    float2 _11219 = float2(_11119 * 0.17000000178813934326171875, _4644._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _15555 = fract(_11219);
                    int2 _15558 = int2(floor(_11219));
                    float2 _15566 = (_15555 * _15555) * (float2(3.0) - (_15555 * 2.0));
                    uint2 _15611 = (uint2(_15558) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15613 = _15611.y;
                    uint _15617 = _15611.x + (_15613 * 1664525u);
                    uint2 _36886 = uint2(_15617, _15613 + (_15617 * 1664525u));
                    uint2 _15630 = _36886 ^ (_36886 >> uint2(16u));
                    uint _15632 = _15630.y;
                    uint _15636 = _15630.x + (_15632 * 1664525u);
                    uint2 _36887 = uint2(_15636, _15632 + (_15636 * 1664525u));
                    uint2 _15649 = _36887 ^ (_36887 >> uint2(16u));
                    uint2 _15663 = (uint2(_15558 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15665 = _15663.y;
                    uint _15669 = _15663.x + (_15665 * 1664525u);
                    uint2 _36888 = uint2(_15669, _15665 + (_15669 * 1664525u));
                    uint2 _15682 = _36888 ^ (_36888 >> uint2(16u));
                    uint _15684 = _15682.y;
                    uint _15688 = _15682.x + (_15684 * 1664525u);
                    uint2 _36889 = uint2(_15688, _15684 + (_15688 * 1664525u));
                    uint2 _15701 = _36889 ^ (_36889 >> uint2(16u));
                    uint2 _15715 = (uint2(_15558 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15717 = _15715.y;
                    uint _15721 = _15715.x + (_15717 * 1664525u);
                    uint2 _36890 = uint2(_15721, _15717 + (_15721 * 1664525u));
                    uint2 _15734 = _36890 ^ (_36890 >> uint2(16u));
                    uint _15736 = _15734.y;
                    uint _15740 = _15734.x + (_15736 * 1664525u);
                    uint2 _36891 = uint2(_15740, _15736 + (_15740 * 1664525u));
                    uint2 _15753 = _36891 ^ (_36891 >> uint2(16u));
                    uint2 _15767 = (uint2(_15558 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15769 = _15767.y;
                    uint _15773 = _15767.x + (_15769 * 1664525u);
                    uint2 _36892 = uint2(_15773, _15769 + (_15773 * 1664525u));
                    uint2 _15786 = _36892 ^ (_36892 >> uint2(16u));
                    uint _15788 = _15786.y;
                    uint _15792 = _15786.x + (_15788 * 1664525u);
                    uint2 _36893 = uint2(_15792, _15788 + (_15792 * 1664525u));
                    uint2 _15805 = _36893 ^ (_36893 >> uint2(16u));
                    float _15593 = _15566.x;
                    float2 _11230 = float2(_11119 * 0.300000011920928955078125, 3.0);
                    float2 _15825 = fract(_11230);
                    int2 _15828 = int2(floor(_11230));
                    float2 _15836 = (_15825 * _15825) * (float2(3.0) - (_15825 * 2.0));
                    uint2 _15881 = (uint2(_15828) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15883 = _15881.y;
                    uint _15887 = _15881.x + (_15883 * 1664525u);
                    uint2 _36894 = uint2(_15887, _15883 + (_15887 * 1664525u));
                    uint2 _15900 = _36894 ^ (_36894 >> uint2(16u));
                    uint _15902 = _15900.y;
                    uint _15906 = _15900.x + (_15902 * 1664525u);
                    uint2 _36895 = uint2(_15906, _15902 + (_15906 * 1664525u));
                    uint2 _15919 = _36895 ^ (_36895 >> uint2(16u));
                    uint2 _15933 = (uint2(_15828 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15935 = _15933.y;
                    uint _15939 = _15933.x + (_15935 * 1664525u);
                    uint2 _36896 = uint2(_15939, _15935 + (_15939 * 1664525u));
                    uint2 _15952 = _36896 ^ (_36896 >> uint2(16u));
                    uint _15954 = _15952.y;
                    uint _15958 = _15952.x + (_15954 * 1664525u);
                    uint2 _36897 = uint2(_15958, _15954 + (_15958 * 1664525u));
                    uint2 _15971 = _36897 ^ (_36897 >> uint2(16u));
                    uint2 _15985 = (uint2(_15828 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15987 = _15985.y;
                    uint _15991 = _15985.x + (_15987 * 1664525u);
                    uint2 _36898 = uint2(_15991, _15987 + (_15991 * 1664525u));
                    uint2 _16004 = _36898 ^ (_36898 >> uint2(16u));
                    uint _16006 = _16004.y;
                    uint _16010 = _16004.x + (_16006 * 1664525u);
                    uint2 _36899 = uint2(_16010, _16006 + (_16010 * 1664525u));
                    uint2 _16023 = _36899 ^ (_36899 >> uint2(16u));
                    uint2 _16037 = (uint2(_15828 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16039 = _16037.y;
                    uint _16043 = _16037.x + (_16039 * 1664525u);
                    uint2 _36900 = uint2(_16043, _16039 + (_16043 * 1664525u));
                    uint2 _16056 = _36900 ^ (_36900 >> uint2(16u));
                    uint _16058 = _16056.y;
                    uint _16062 = _16056.x + (_16058 * 1664525u);
                    uint2 _36901 = uint2(_16062, _16058 + (_16062 * 1664525u));
                    uint2 _16075 = _36901 ^ (_36901 >> uint2(16u));
                    float _15863 = _15836.x;
                    float _11234 = fract(((_4644._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_15649.x ^ _15649.y) >> 8u) * 5.9604644775390625e-08, float((_15701.x ^ _15701.y) >> 8u) * 5.9604644775390625e-08, _15593), mix(float((_15753.x ^ _15753.y) >> 8u) * 5.9604644775390625e-08, float((_15805.x ^ _15805.y) >> 8u) * 5.9604644775390625e-08, _15593), _15566.y))) + (0.5 * mix(mix(float((_15919.x ^ _15919.y) >> 8u) * 5.9604644775390625e-08, float((_15971.x ^ _15971.y) >> 8u) * 5.9604644775390625e-08, _15863), mix(float((_16023.x ^ _16023.y) >> 8u) * 5.9604644775390625e-08, float((_16075.x ^ _16075.y) >> 8u) * 5.9604644775390625e-08, _15863), _15836.y)));
                    float2 _11243 = float2(_11119 * 0.3300000131130218505859375, _4644._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16095 = fract(_11243);
                    int2 _16098 = int2(floor(_11243));
                    float2 _16106 = (_16095 * _16095) * (float2(3.0) - (_16095 * 2.0));
                    uint2 _16151 = (uint2(_16098) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16153 = _16151.y;
                    uint _16157 = _16151.x + (_16153 * 1664525u);
                    uint2 _36902 = uint2(_16157, _16153 + (_16157 * 1664525u));
                    uint2 _16170 = _36902 ^ (_36902 >> uint2(16u));
                    uint _16172 = _16170.y;
                    uint _16176 = _16170.x + (_16172 * 1664525u);
                    uint2 _36903 = uint2(_16176, _16172 + (_16176 * 1664525u));
                    uint2 _16189 = _36903 ^ (_36903 >> uint2(16u));
                    uint2 _16203 = (uint2(_16098 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16205 = _16203.y;
                    uint _16209 = _16203.x + (_16205 * 1664525u);
                    uint2 _36904 = uint2(_16209, _16205 + (_16209 * 1664525u));
                    uint2 _16222 = _36904 ^ (_36904 >> uint2(16u));
                    uint _16224 = _16222.y;
                    uint _16228 = _16222.x + (_16224 * 1664525u);
                    uint2 _36905 = uint2(_16228, _16224 + (_16228 * 1664525u));
                    uint2 _16241 = _36905 ^ (_36905 >> uint2(16u));
                    uint2 _16255 = (uint2(_16098 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16257 = _16255.y;
                    uint _16261 = _16255.x + (_16257 * 1664525u);
                    uint2 _36906 = uint2(_16261, _16257 + (_16261 * 1664525u));
                    uint2 _16274 = _36906 ^ (_36906 >> uint2(16u));
                    uint _16276 = _16274.y;
                    uint _16280 = _16274.x + (_16276 * 1664525u);
                    uint2 _36907 = uint2(_16280, _16276 + (_16280 * 1664525u));
                    uint2 _16293 = _36907 ^ (_36907 >> uint2(16u));
                    uint2 _16307 = (uint2(_16098 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16309 = _16307.y;
                    uint _16313 = _16307.x + (_16309 * 1664525u);
                    uint2 _36908 = uint2(_16313, _16309 + (_16313 * 1664525u));
                    uint2 _16326 = _36908 ^ (_36908 >> uint2(16u));
                    uint _16328 = _16326.y;
                    uint _16332 = _16326.x + (_16328 * 1664525u);
                    uint2 _36909 = uint2(_16332, _16328 + (_16332 * 1664525u));
                    uint2 _16345 = _36909 ^ (_36909 >> uint2(16u));
                    float _16133 = _16106.x;
                    float2 _11271 = float2((_11119 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4644._m0.z), _4644._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _16365 = fract(_11271);
                    int2 _16368 = int2(floor(_11271));
                    float2 _16376 = (_16365 * _16365) * (float2(3.0) - (_16365 * 2.0));
                    uint2 _16421 = (uint2(_16368) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16423 = _16421.y;
                    uint _16427 = _16421.x + (_16423 * 1664525u);
                    uint2 _36910 = uint2(_16427, _16423 + (_16427 * 1664525u));
                    uint2 _16440 = _36910 ^ (_36910 >> uint2(16u));
                    uint _16442 = _16440.y;
                    uint _16446 = _16440.x + (_16442 * 1664525u);
                    uint2 _36911 = uint2(_16446, _16442 + (_16446 * 1664525u));
                    uint2 _16459 = _36911 ^ (_36911 >> uint2(16u));
                    uint2 _16473 = (uint2(_16368 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16475 = _16473.y;
                    uint _16479 = _16473.x + (_16475 * 1664525u);
                    uint2 _36912 = uint2(_16479, _16475 + (_16479 * 1664525u));
                    uint2 _16492 = _36912 ^ (_36912 >> uint2(16u));
                    uint _16494 = _16492.y;
                    uint _16498 = _16492.x + (_16494 * 1664525u);
                    uint2 _36913 = uint2(_16498, _16494 + (_16498 * 1664525u));
                    uint2 _16511 = _36913 ^ (_36913 >> uint2(16u));
                    uint2 _16525 = (uint2(_16368 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16527 = _16525.y;
                    uint _16531 = _16525.x + (_16527 * 1664525u);
                    uint2 _36914 = uint2(_16531, _16527 + (_16531 * 1664525u));
                    uint2 _16544 = _36914 ^ (_36914 >> uint2(16u));
                    uint _16546 = _16544.y;
                    uint _16550 = _16544.x + (_16546 * 1664525u);
                    uint2 _36915 = uint2(_16550, _16546 + (_16550 * 1664525u));
                    uint2 _16563 = _36915 ^ (_36915 >> uint2(16u));
                    uint2 _16577 = (uint2(_16368 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16579 = _16577.y;
                    uint _16583 = _16577.x + (_16579 * 1664525u);
                    uint2 _36916 = uint2(_16583, _16579 + (_16583 * 1664525u));
                    uint2 _16596 = _36916 ^ (_36916 >> uint2(16u));
                    uint _16598 = _16596.y;
                    uint _16602 = _16596.x + (_16598 * 1664525u);
                    uint2 _36917 = uint2(_16602, _16598 + (_16602 * 1664525u));
                    uint2 _16615 = _36917 ^ (_36917 >> uint2(16u));
                    float _16403 = _16376.x;
                    float2 _11285 = float2(_11119 * 2.099999904632568359375, _4644._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _16635 = fract(_11285);
                    int2 _16638 = int2(floor(_11285));
                    float2 _16646 = (_16635 * _16635) * (float2(3.0) - (_16635 * 2.0));
                    uint2 _16691 = (uint2(_16638) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16693 = _16691.y;
                    uint _16697 = _16691.x + (_16693 * 1664525u);
                    uint2 _36918 = uint2(_16697, _16693 + (_16697 * 1664525u));
                    uint2 _16710 = _36918 ^ (_36918 >> uint2(16u));
                    uint _16712 = _16710.y;
                    uint _16716 = _16710.x + (_16712 * 1664525u);
                    uint2 _36919 = uint2(_16716, _16712 + (_16716 * 1664525u));
                    uint2 _16729 = _36919 ^ (_36919 >> uint2(16u));
                    uint2 _16743 = (uint2(_16638 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16745 = _16743.y;
                    uint _16749 = _16743.x + (_16745 * 1664525u);
                    uint2 _36920 = uint2(_16749, _16745 + (_16749 * 1664525u));
                    uint2 _16762 = _36920 ^ (_36920 >> uint2(16u));
                    uint _16764 = _16762.y;
                    uint _16768 = _16762.x + (_16764 * 1664525u);
                    uint2 _36921 = uint2(_16768, _16764 + (_16768 * 1664525u));
                    uint2 _16781 = _36921 ^ (_36921 >> uint2(16u));
                    uint2 _16795 = (uint2(_16638 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16797 = _16795.y;
                    uint _16801 = _16795.x + (_16797 * 1664525u);
                    uint2 _36922 = uint2(_16801, _16797 + (_16801 * 1664525u));
                    uint2 _16814 = _36922 ^ (_36922 >> uint2(16u));
                    uint _16816 = _16814.y;
                    uint _16820 = _16814.x + (_16816 * 1664525u);
                    uint2 _36923 = uint2(_16820, _16816 + (_16820 * 1664525u));
                    uint2 _16833 = _36923 ^ (_36923 >> uint2(16u));
                    uint2 _16847 = (uint2(_16638 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16849 = _16847.y;
                    uint _16853 = _16847.x + (_16849 * 1664525u);
                    uint2 _36924 = uint2(_16853, _16849 + (_16853 * 1664525u));
                    uint2 _16866 = _36924 ^ (_36924 >> uint2(16u));
                    uint _16868 = _16866.y;
                    uint _16872 = _16866.x + (_16868 * 1664525u);
                    uint2 _36925 = uint2(_16872, _16868 + (_16872 * 1664525u));
                    uint2 _16885 = _36925 ^ (_36925 >> uint2(16u));
                    float _16673 = _16646.x;
                    float3 _11295 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_14715.x, (_14715.y + 1.0) * 0.5), gradient2d(_14686 * float2(1.0, 0.5), _14688 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_14769.x, (_14769.y + 1.0) * 0.5), gradient2d(_14740 * float2(1.0, 0.5), _14742 * float2(1.0, 0.5))).xyz, _11142), _1172.sample(_1172Smplr, float2(_14823.x, (_14823.y + 1.0) * 0.5), gradient2d(_14794 * float2(1.0, 0.5), _14796 * float2(1.0, 0.5))).xyz, _11148), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_14877.x, (_14877.y + 1.0) * 0.5), gradient2d(_14848 * float2(1.0, 0.5), _14850 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_14931.x, (_14931.y + 1.0) * 0.5), gradient2d(_14902 * float2(1.0, 0.5), _14904 * float2(1.0, 0.5))).xyz, _11142), _1172.sample(_1172Smplr, float2(_14985.x, (_14985.y + 1.0) * 0.5), gradient2d(_14956 * float2(1.0, 0.5), _14958 * float2(1.0, 0.5))).xyz, _11148), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11234) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11234))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11234) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16189.x ^ _16189.y) >> 8u) * 5.9604644775390625e-08, float((_16241.x ^ _16241.y) >> 8u) * 5.9604644775390625e-08, _16133), mix(float((_16293.x ^ _16293.y) >> 8u) * 5.9604644775390625e-08, float((_16345.x ^ _16345.y) >> 8u) * 5.9604644775390625e-08, _16133), _16106.y)))));
                    float _11300 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_16459.x ^ _16459.y) >> 8u) * 5.9604644775390625e-08, float((_16511.x ^ _16511.y) >> 8u) * 5.9604644775390625e-08, _16403), mix(float((_16563.x ^ _16563.y) >> 8u) * 5.9604644775390625e-08, float((_16615.x ^ _16615.y) >> 8u) * 5.9604644775390625e-08, _16403), _16376.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_16729.x ^ _16729.y) >> 8u) * 5.9604644775390625e-08, float((_16781.x ^ _16781.y) >> 8u) * 5.9604644775390625e-08, _16673), mix(float((_16833.x ^ _16833.y) >> 8u) * 5.9604644775390625e-08, float((_16885.x ^ _16885.y) >> 8u) * 5.9604644775390625e-08, _16673), _16646.y) - 0.5))));
                    float _11305 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15109.x ^ _15109.y) >> 8u) * 5.9604644775390625e-08, float((_15161.x ^ _15161.y) >> 8u) * 5.9604644775390625e-08, _15053), mix(float((_15213.x ^ _15213.y) >> 8u) * 5.9604644775390625e-08, float((_15265.x ^ _15265.y) >> 8u) * 5.9604644775390625e-08, _15053), _15026.y)) + (0.4000000059604644775390625 * mix(mix(float((_15379.x ^ _15379.y) >> 8u) * 5.9604644775390625e-08, float((_15431.x ^ _15431.y) >> 8u) * 5.9604644775390625e-08, _15323), mix(float((_15483.x ^ _15483.y) >> 8u) * 5.9604644775390625e-08, float((_15535.x ^ _15535.y) >> 8u) * 5.9604644775390625e-08, _15323), _15296.y)));
                    float3 _11318 = mix(mix(mix(_11007, _11007 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_10849 * 0.89999997615814208984375)), _12462 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11058)), ((_11295 * (1.0 - _11300)) * (0.800000011920928955078125 + _11305)) / fast::max(_1039._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11099));
                    float4 _10611 = float4(_11318, fast::max(fast::max(fast::max(_10825 * 0.949999988079071044921875, _10849 * 0.550000011920928955078125) * (((step(0.0, _11021) * step(_11021, 1.0)) * step(0.0, _11028)) * step(_11028, 1.0)), _11058 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11099))) * select(_4644._m8, _1039._m0, bool4((_1039._m31 & 8) != 0));
                    float4 _35483;
                    if (_10582)
                    {
                        float4 _32335 = _10611;
                        _32335.w = _10611.w * (1.0 - smoothstep(_1039._m24, _1039._m25, _4901));
                        _35483 = _32335;
                    }
                    else
                    {
                        _35483 = _10611;
                    }
                    if ((isunordered(_35483.w, 0.0040000001899898052215576171875) || _35483.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _10659 = mix(powr(fast::max((powr(fast::max(_35483.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _4962, float3(_1039._m19))) + (_35412 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875)), _366._m6.xyz, _4991);
                    float3 _35522;
                    if (_5005)
                    {
                        float3 _16918 = fast::normalize(_4644._m0 + _10076);
                        float4 _16952 = _938.sample(_938Smplr, float3(-_16918.x, _16918.yz));
                        float _16975 = fast::max(dot(_16918, _366._m31.xyz), 0.0);
                        float _16979 = 1.0 - abs(_16918.z);
                        float _35521;
                        do
                        {
                            if (_366._m7.z <= 0.0)
                            {
                                _35521 = 0.0;
                                break;
                            }
                            float3 _17034 = fast::normalize(_16918);
                            float _17036 = _17034.z;
                            float _35520;
                            if (_17036 > 0.0)
                            {
                                _35520 = fast::clamp((fast::max(_366._m35 - _10029, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_10029, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_17036 * _366._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _35520 = 1.0;
                            }
                            _35521 = (_10002 * (1.0 - smoothstep(0.0, _366._m7.z, _17036))) * mix(_35520, 1.0, _366._m36);
                            break;
                        } while(false);
                        _35522 = mix(_10659, mix((_16952.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_16975 * _16975) * _16975) * _16975) * _16979) * _16979) + (0.5 * powr(_16975, 64.0)))), _366._m6.xyz, float3(fast::max(_35521, _366._m6.w * _366._m30.w))), float3(_35466));
                    }
                    else
                    {
                        _35522 = _10659;
                    }
                    float4 _10671 = out.m_4676;
                    float3 _10677 = mix(_10671.xyz, _35522, float3(_35483.w));
                    out.m_4676.x = _10677.x;
                    out.m_4676.y = _10677.y;
                    out.m_4676.z = _10677.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5039 = (_1039._m14 & 6291456) != 0;
            bool _5045;
            if (_5039)
            {
                _5045 = _3940._m2 >= 0;
            }
            else
            {
                _5045 = _5039;
            }
            bool _5053;
            if (_5045)
            {
                _5053 = _3940._m3 != 0;
            }
            else
            {
                _5053 = _5045;
            }
            float2 _34217;
            if (_5045)
            {
                _34217 = gl_FragCoord.xy / float2(_366._m0.zw);
            }
            else
            {
                _34217 = _34214;
            }
            float2 _34224;
            if (_5053)
            {
                float2 _32347 = _34217;
                _32347.x = 1.0 - _34217.x;
                _34224 = _32347;
            }
            else
            {
                _34224 = _34217;
            }
            bool _5085;
            if (_5045)
            {
                _5085 = (_1039._m14 & 16384) == 16384;
            }
            else
            {
                _5085 = _5045;
            }
            float2 _34225;
            if (_5085)
            {
                float3 _5091 = fast::normalize(_4644._m3);
                float3 _17121 = float3(_34214, 1.0);
                float4 _17122 = _1015.sample(_1015Smplr, _17121.xy, uint(rint(_17121.z)));
                float2 _5123 = (fast::normalize(float3x3(_4644._m4, _4644._m5, _5091) * (((_17122.xyz * 2.0) - float3(1.0)) * float3(_1039._m9, _1039._m9, 1.0))) - _5091).xy * _1039._m23;
                float _5126 = -_5123.y;
                float2 _32350 = _5123;
                _32350.y = _5126;
                float2 _34221;
                if (_5053)
                {
                    _34221 = float2(-_5123.x, _5126);
                }
                else
                {
                    _34221 = _32350;
                }
                _34225 = _34224 + _34221;
            }
            else
            {
                _34225 = _34224;
            }
            float4 _34236;
            if (_5045)
            {
                float3 _5148 = float3(_34225, float(_3940._m2));
                _34236 = float4(_4878.sample(_4878Smplr, _5148.xy, uint(rint(_5148.z))).xyz, 1.0);
            }
            else
            {
                float4 _34237;
                if ((_1039._m14 & 33554432) == 33554432)
                {
                    float3 _17192 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
                    float3 _17193 = -_17192;
                    float3 _17148 = fast::normalize(_4644._m0 + _17192);
                    float3 _17153 = faceforward(fast::normalize(_4644._m1), _17148, _4644._m1);
                    float _17158 = fast::clamp(1.0 + dot(_17153, _17148), 0.0, 1.0);
                    float3 _17161 = reflect(_17148, _17153);
                    float4 _17209 = _938.sample(_938Smplr, float3(-_17161.x, _17161.yz));
                    float _17232 = fast::max(dot(_17161, _366._m31.xyz), 0.0);
                    float _17236 = 1.0 - abs(_17161.z);
                    float _34235;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34235 = 0.0;
                            break;
                        }
                        float3 _17291 = fast::normalize(_17161);
                        float _17293 = _17291.z;
                        float _34234;
                        if (_17293 > 0.0)
                        {
                            float _17297 = _17193.z;
                            _34234 = fast::clamp((fast::max(_366._m35 - _17297, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_17297, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_17293 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34234 = 1.0;
                        }
                        _34235 = ((_366._m6.w * _366._m34) * (1.0 - smoothstep(0.0, _366._m7.z, _17293))) * mix(_34234, 1.0, _366._m36);
                        break;
                    } while(false);
                    float3 _17220 = mix((_17209.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_17232 * _17232) * _17232) * _17232) * _17236) * _17236) + (0.5 * powr(_17232, 64.0)))), _366._m6.xyz, float3(fast::max(_34235, _366._m6.w * _366._m30.w)));
                    _34237 = float4(_17220, mix(0.07999999821186065673828125, 1.0, (((_17158 * _17158) * _17158) * _17158) * _17158));
                }
                else
                {
                    float4 _34238;
                    if ((_1039._m14 & 67108864) == 67108864)
                    {
                        bool _5182 = (_1039._m14 & 16777216) == 16777216;
                        bool _5190;
                        if (_5182)
                        {
                            _5190 = _4901 >= _1039._m25;
                        }
                        else
                        {
                            _5190 = _5182;
                        }
                        if (_5190)
                        {
                            discard_fragment();
                        }
                        float2 _17470 = float2(_4644._m0.x - _1039._m28, _1039._m29 - _4644._m0.y) * _1039._m30;
                        float2 _17474 = fast::clamp(_17470, float2(0.0), float2(1.0));
                        float4 _17477 = _1176.sample(_1176Smplr, _17474);
                        float2 _17479 = _4644._m0.xy * 1.7000000476837158203125;
                        float2 _18028 = fract(_17479);
                        int2 _18031 = int2(floor(_17479));
                        float2 _18039 = (_18028 * _18028) * (float2(3.0) - (_18028 * 2.0));
                        uint2 _18084 = (uint2(_18031) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18086 = _18084.y;
                        uint _18090 = _18084.x + (_18086 * 1664525u);
                        uint2 _36557 = uint2(_18090, _18086 + (_18090 * 1664525u));
                        uint2 _18103 = _36557 ^ (_36557 >> uint2(16u));
                        uint _18105 = _18103.y;
                        uint _18109 = _18103.x + (_18105 * 1664525u);
                        uint2 _36558 = uint2(_18109, _18105 + (_18109 * 1664525u));
                        uint2 _18122 = _36558 ^ (_36558 >> uint2(16u));
                        uint2 _18136 = (uint2(_18031 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18138 = _18136.y;
                        uint _18142 = _18136.x + (_18138 * 1664525u);
                        uint2 _36559 = uint2(_18142, _18138 + (_18142 * 1664525u));
                        uint2 _18155 = _36559 ^ (_36559 >> uint2(16u));
                        uint _18157 = _18155.y;
                        uint _18161 = _18155.x + (_18157 * 1664525u);
                        uint2 _36560 = uint2(_18161, _18157 + (_18161 * 1664525u));
                        uint2 _18174 = _36560 ^ (_36560 >> uint2(16u));
                        uint2 _18188 = (uint2(_18031 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18190 = _18188.y;
                        uint _18194 = _18188.x + (_18190 * 1664525u);
                        uint2 _36561 = uint2(_18194, _18190 + (_18194 * 1664525u));
                        uint2 _18207 = _36561 ^ (_36561 >> uint2(16u));
                        uint _18209 = _18207.y;
                        uint _18213 = _18207.x + (_18209 * 1664525u);
                        uint2 _36562 = uint2(_18213, _18209 + (_18213 * 1664525u));
                        uint2 _18226 = _36562 ^ (_36562 >> uint2(16u));
                        uint2 _18240 = (uint2(_18031 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18242 = _18240.y;
                        uint _18246 = _18240.x + (_18242 * 1664525u);
                        uint2 _36563 = uint2(_18246, _18242 + (_18246 * 1664525u));
                        uint2 _18259 = _36563 ^ (_36563 >> uint2(16u));
                        uint _18261 = _18259.y;
                        uint _18265 = _18259.x + (_18261 * 1664525u);
                        uint2 _36564 = uint2(_18265, _18261 + (_18265 * 1664525u));
                        uint2 _18278 = _36564 ^ (_36564 >> uint2(16u));
                        float _18066 = _18039.x;
                        float2 _17486 = (_4644._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _18298 = fract(_17486);
                        int2 _18301 = int2(floor(_17486));
                        float2 _18309 = (_18298 * _18298) * (float2(3.0) - (_18298 * 2.0));
                        uint2 _18354 = (uint2(_18301) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18356 = _18354.y;
                        uint _18360 = _18354.x + (_18356 * 1664525u);
                        uint2 _36565 = uint2(_18360, _18356 + (_18360 * 1664525u));
                        uint2 _18373 = _36565 ^ (_36565 >> uint2(16u));
                        uint _18375 = _18373.y;
                        uint _18379 = _18373.x + (_18375 * 1664525u);
                        uint2 _36566 = uint2(_18379, _18375 + (_18379 * 1664525u));
                        uint2 _18392 = _36566 ^ (_36566 >> uint2(16u));
                        uint2 _18406 = (uint2(_18301 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18408 = _18406.y;
                        uint _18412 = _18406.x + (_18408 * 1664525u);
                        uint2 _36567 = uint2(_18412, _18408 + (_18412 * 1664525u));
                        uint2 _18425 = _36567 ^ (_36567 >> uint2(16u));
                        uint _18427 = _18425.y;
                        uint _18431 = _18425.x + (_18427 * 1664525u);
                        uint2 _36568 = uint2(_18431, _18427 + (_18431 * 1664525u));
                        uint2 _18444 = _36568 ^ (_36568 >> uint2(16u));
                        uint2 _18458 = (uint2(_18301 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18460 = _18458.y;
                        uint _18464 = _18458.x + (_18460 * 1664525u);
                        uint2 _36569 = uint2(_18464, _18460 + (_18464 * 1664525u));
                        uint2 _18477 = _36569 ^ (_36569 >> uint2(16u));
                        uint _18479 = _18477.y;
                        uint _18483 = _18477.x + (_18479 * 1664525u);
                        uint2 _36570 = uint2(_18483, _18479 + (_18483 * 1664525u));
                        uint2 _18496 = _36570 ^ (_36570 >> uint2(16u));
                        uint2 _18510 = (uint2(_18301 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18512 = _18510.y;
                        uint _18516 = _18510.x + (_18512 * 1664525u);
                        uint2 _36571 = uint2(_18516, _18512 + (_18516 * 1664525u));
                        uint2 _18529 = _36571 ^ (_36571 >> uint2(16u));
                        uint _18531 = _18529.y;
                        uint _18535 = _18529.x + (_18531 * 1664525u);
                        uint2 _36572 = uint2(_18535, _18531 + (_18535 * 1664525u));
                        uint2 _18548 = _36572 ^ (_36572 >> uint2(16u));
                        float _18336 = _18309.x;
                        float _17495 = ((_17477.z * 255.0) - 128.0) * 0.25;
                        float _17498 = _17495 + (((mix(mix(float((_18122.x ^ _18122.y) >> 8u) * 5.9604644775390625e-08, float((_18174.x ^ _18174.y) >> 8u) * 5.9604644775390625e-08, _18066), mix(float((_18226.x ^ _18226.y) >> 8u) * 5.9604644775390625e-08, float((_18278.x ^ _18278.y) >> 8u) * 5.9604644775390625e-08, _18066), _18039.y) - 0.5) * 0.5) + ((mix(mix(float((_18392.x ^ _18392.y) >> 8u) * 5.9604644775390625e-08, float((_18444.x ^ _18444.y) >> 8u) * 5.9604644775390625e-08, _18336), mix(float((_18496.x ^ _18496.y) >> 8u) * 5.9604644775390625e-08, float((_18548.x ^ _18548.y) >> 8u) * 5.9604644775390625e-08, _18336), _18309.y) - 0.5) * 0.89999997615814208984375));
                        float _17501 = fast::max(fwidth(_17498), 0.0199999995529651641845703125);
                        float _17505 = _17477.x * 15.9375;
                        float _17510 = smoothstep(-_17501, _17501, _17498);
                        float2 _17514 = (_4644._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _18568 = fract(_17514);
                        int2 _18571 = int2(floor(_17514));
                        float2 _18579 = (_18568 * _18568) * (float2(3.0) - (_18568 * 2.0));
                        uint2 _18624 = (uint2(_18571) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18626 = _18624.y;
                        uint _18630 = _18624.x + (_18626 * 1664525u);
                        uint2 _36575 = uint2(_18630, _18626 + (_18630 * 1664525u));
                        uint2 _18643 = _36575 ^ (_36575 >> uint2(16u));
                        uint _18645 = _18643.y;
                        uint _18649 = _18643.x + (_18645 * 1664525u);
                        uint2 _36576 = uint2(_18649, _18645 + (_18649 * 1664525u));
                        uint2 _18662 = _36576 ^ (_36576 >> uint2(16u));
                        uint2 _18676 = (uint2(_18571 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18678 = _18676.y;
                        uint _18682 = _18676.x + (_18678 * 1664525u);
                        uint2 _36577 = uint2(_18682, _18678 + (_18682 * 1664525u));
                        uint2 _18695 = _36577 ^ (_36577 >> uint2(16u));
                        uint _18697 = _18695.y;
                        uint _18701 = _18695.x + (_18697 * 1664525u);
                        uint2 _36578 = uint2(_18701, _18697 + (_18701 * 1664525u));
                        uint2 _18714 = _36578 ^ (_36578 >> uint2(16u));
                        uint2 _18728 = (uint2(_18571 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18730 = _18728.y;
                        uint _18734 = _18728.x + (_18730 * 1664525u);
                        uint2 _36579 = uint2(_18734, _18730 + (_18734 * 1664525u));
                        uint2 _18747 = _36579 ^ (_36579 >> uint2(16u));
                        uint _18749 = _18747.y;
                        uint _18753 = _18747.x + (_18749 * 1664525u);
                        uint2 _36580 = uint2(_18753, _18749 + (_18753 * 1664525u));
                        uint2 _18766 = _36580 ^ (_36580 >> uint2(16u));
                        uint2 _18780 = (uint2(_18571 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18782 = _18780.y;
                        uint _18786 = _18780.x + (_18782 * 1664525u);
                        uint2 _36581 = uint2(_18786, _18782 + (_18786 * 1664525u));
                        uint2 _18799 = _36581 ^ (_36581 >> uint2(16u));
                        uint _18801 = _18799.y;
                        uint _18805 = _18799.x + (_18801 * 1664525u);
                        uint2 _36582 = uint2(_18805, _18801 + (_18805 * 1664525u));
                        uint2 _18818 = _36582 ^ (_36582 >> uint2(16u));
                        float _18606 = _18579.x;
                        float _18615 = mix(mix(float((_18662.x ^ _18662.y) >> 8u) * 5.9604644775390625e-08, float((_18714.x ^ _18714.y) >> 8u) * 5.9604644775390625e-08, _18606), mix(float((_18766.x ^ _18766.y) >> 8u) * 5.9604644775390625e-08, float((_18818.x ^ _18818.y) >> 8u) * 5.9604644775390625e-08, _18606), _18579.y);
                        float2 _17530 = (_4644._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _18838 = fract(_17530);
                        int2 _18841 = int2(floor(_17530));
                        float2 _18849 = (_18838 * _18838) * (float2(3.0) - (_18838 * 2.0));
                        uint2 _18894 = (uint2(_18841) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18896 = _18894.y;
                        uint _18900 = _18894.x + (_18896 * 1664525u);
                        uint2 _36583 = uint2(_18900, _18896 + (_18900 * 1664525u));
                        uint2 _18913 = _36583 ^ (_36583 >> uint2(16u));
                        uint _18915 = _18913.y;
                        uint _18919 = _18913.x + (_18915 * 1664525u);
                        uint2 _36584 = uint2(_18919, _18915 + (_18919 * 1664525u));
                        uint2 _18932 = _36584 ^ (_36584 >> uint2(16u));
                        uint2 _18946 = (uint2(_18841 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18948 = _18946.y;
                        uint _18952 = _18946.x + (_18948 * 1664525u);
                        uint2 _36585 = uint2(_18952, _18948 + (_18952 * 1664525u));
                        uint2 _18965 = _36585 ^ (_36585 >> uint2(16u));
                        uint _18967 = _18965.y;
                        uint _18971 = _18965.x + (_18967 * 1664525u);
                        uint2 _36586 = uint2(_18971, _18967 + (_18971 * 1664525u));
                        uint2 _18984 = _36586 ^ (_36586 >> uint2(16u));
                        uint2 _18998 = (uint2(_18841 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19000 = _18998.y;
                        uint _19004 = _18998.x + (_19000 * 1664525u);
                        uint2 _36587 = uint2(_19004, _19000 + (_19004 * 1664525u));
                        uint2 _19017 = _36587 ^ (_36587 >> uint2(16u));
                        uint _19019 = _19017.y;
                        uint _19023 = _19017.x + (_19019 * 1664525u);
                        uint2 _36588 = uint2(_19023, _19019 + (_19023 * 1664525u));
                        uint2 _19036 = _36588 ^ (_36588 >> uint2(16u));
                        uint2 _19050 = (uint2(_18841 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19052 = _19050.y;
                        uint _19056 = _19050.x + (_19052 * 1664525u);
                        uint2 _36589 = uint2(_19056, _19052 + (_19056 * 1664525u));
                        uint2 _19069 = _36589 ^ (_36589 >> uint2(16u));
                        uint _19071 = _19069.y;
                        uint _19075 = _19069.x + (_19071 * 1664525u);
                        uint2 _36590 = uint2(_19075, _19071 + (_19075 * 1664525u));
                        uint2 _19088 = _36590 ^ (_36590 >> uint2(16u));
                        float _18876 = _18849.x;
                        float _17534 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _18615), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _18615), _17498) * (1.0 - _17510)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_18932.x ^ _18932.y) >> 8u) * 5.9604644775390625e-08, float((_18984.x ^ _18984.y) >> 8u) * 5.9604644775390625e-08, _18876), mix(float((_19036.x ^ _19036.y) >> 8u) * 5.9604644775390625e-08, float((_19088.x ^ _19088.y) >> 8u) * 5.9604644775390625e-08, _18876), _18849.y)));
                        float2 _17536 = _4644._m0.xy * 0.23299999535083770751953125;
                        float2 _19103 = dfdx(_17536);
                        float2 _19105 = dfdy(_17536);
                        float _19110 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _19124 = (0.5 * exp2(log2(fast::max(fast::max(length(_19103), length(_19105)) * _19110, 1.0)))) / _19110;
                        float2 _19132 = fast::clamp(fract(_17536), float2(_19124), float2(1.0 - _19124));
                        float3 _19147 = _1172.sample(_1172Smplr, float2(_19132.x, _19132.y * 0.5), gradient2d(_19103 * float2(1.0, 0.5), _19105 * float2(1.0, 0.5))).xyz;
                        float2 _17546 = (float2(_4644._m0.y, -_4644._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19157 = dfdx(_17546);
                        float2 _19159 = dfdy(_17546);
                        float _19164 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _19178 = (0.5 * exp2(log2(fast::max(fast::max(length(_19157), length(_19159)) * _19164, 1.0)))) / _19164;
                        float2 _19186 = fast::clamp(fract(_17546), float2(_19178), float2(1.0 - _19178));
                        float2 _17560 = float2(1.0) / float2(int2(_1176.get_width(), _1176.get_height()));
                        float2 _17565 = float2(_17560.x, 0.0);
                        float2 _17582 = float2(0.0, _17560.y);
                        float _17600 = floor((_17477.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _17621 = (_4644._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19216 = fract(_17621);
                        int2 _19219 = int2(floor(_17621));
                        float2 _19227 = (_19216 * _19216) * (float2(3.0) - (_19216 * 2.0));
                        uint2 _19272 = (uint2(_19219) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19274 = _19272.y;
                        uint _19278 = _19272.x + (_19274 * 1664525u);
                        uint2 _36591 = uint2(_19278, _19274 + (_19278 * 1664525u));
                        uint2 _19291 = _36591 ^ (_36591 >> uint2(16u));
                        uint _19293 = _19291.y;
                        uint _19297 = _19291.x + (_19293 * 1664525u);
                        uint2 _36592 = uint2(_19297, _19293 + (_19297 * 1664525u));
                        uint2 _19310 = _36592 ^ (_36592 >> uint2(16u));
                        uint2 _19324 = (uint2(_19219 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19326 = _19324.y;
                        uint _19330 = _19324.x + (_19326 * 1664525u);
                        uint2 _36593 = uint2(_19330, _19326 + (_19330 * 1664525u));
                        uint2 _19343 = _36593 ^ (_36593 >> uint2(16u));
                        uint _19345 = _19343.y;
                        uint _19349 = _19343.x + (_19345 * 1664525u);
                        uint2 _36594 = uint2(_19349, _19345 + (_19349 * 1664525u));
                        uint2 _19362 = _36594 ^ (_36594 >> uint2(16u));
                        uint2 _19376 = (uint2(_19219 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19378 = _19376.y;
                        uint _19382 = _19376.x + (_19378 * 1664525u);
                        uint2 _36595 = uint2(_19382, _19378 + (_19382 * 1664525u));
                        uint2 _19395 = _36595 ^ (_36595 >> uint2(16u));
                        uint _19397 = _19395.y;
                        uint _19401 = _19395.x + (_19397 * 1664525u);
                        uint2 _36596 = uint2(_19401, _19397 + (_19401 * 1664525u));
                        uint2 _19414 = _36596 ^ (_36596 >> uint2(16u));
                        uint2 _19428 = (uint2(_19219 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19430 = _19428.y;
                        uint _19434 = _19428.x + (_19430 * 1664525u);
                        uint2 _36597 = uint2(_19434, _19430 + (_19434 * 1664525u));
                        uint2 _19447 = _36597 ^ (_36597 >> uint2(16u));
                        uint _19449 = _19447.y;
                        uint _19453 = _19447.x + (_19449 * 1664525u);
                        uint2 _36598 = uint2(_19453, _19449 + (_19453 * 1664525u));
                        uint2 _19466 = _36598 ^ (_36598 >> uint2(16u));
                        float _19254 = _19227.x;
                        float _17625 = ((_17505 - _17495) * ((dot(float2(_1176.sample(_1176Smplr, (_17474 + _17565)).z - _1176.sample(_1176Smplr, (_17474 - _17565)).z, _1176.sample(_1176Smplr, (_17474 - _17582)).z - _1176.sample(_1176Smplr, (_17474 + _17582)).z), float2(-sin(_17600), cos(_17600))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_19310.x ^ _19310.y) >> 8u) * 5.9604644775390625e-08, float((_19362.x ^ _19362.y) >> 8u) * 5.9604644775390625e-08, _19254), mix(float((_19414.x ^ _19414.y) >> 8u) * 5.9604644775390625e-08, float((_19466.x ^ _19466.y) >> 8u) * 5.9604644775390625e-08, _19254), _19227.y) - 0.5));
                        float _17628 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _17505);
                        float2 _17642 = (_4644._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _19486 = fract(_17642);
                        int2 _19489 = int2(floor(_17642));
                        float2 _19497 = (_19486 * _19486) * (float2(3.0) - (_19486 * 2.0));
                        uint2 _19542 = (uint2(_19489) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19544 = _19542.y;
                        uint _19548 = _19542.x + (_19544 * 1664525u);
                        uint2 _36599 = uint2(_19548, _19544 + (_19548 * 1664525u));
                        uint2 _19561 = _36599 ^ (_36599 >> uint2(16u));
                        uint _19563 = _19561.y;
                        uint _19567 = _19561.x + (_19563 * 1664525u);
                        uint2 _36600 = uint2(_19567, _19563 + (_19567 * 1664525u));
                        uint2 _19580 = _36600 ^ (_36600 >> uint2(16u));
                        uint2 _19594 = (uint2(_19489 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19596 = _19594.y;
                        uint _19600 = _19594.x + (_19596 * 1664525u);
                        uint2 _36601 = uint2(_19600, _19596 + (_19600 * 1664525u));
                        uint2 _19613 = _36601 ^ (_36601 >> uint2(16u));
                        uint _19615 = _19613.y;
                        uint _19619 = _19613.x + (_19615 * 1664525u);
                        uint2 _36602 = uint2(_19619, _19615 + (_19619 * 1664525u));
                        uint2 _19632 = _36602 ^ (_36602 >> uint2(16u));
                        uint2 _19646 = (uint2(_19489 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19648 = _19646.y;
                        uint _19652 = _19646.x + (_19648 * 1664525u);
                        uint2 _36603 = uint2(_19652, _19648 + (_19652 * 1664525u));
                        uint2 _19665 = _36603 ^ (_36603 >> uint2(16u));
                        uint _19667 = _19665.y;
                        uint _19671 = _19665.x + (_19667 * 1664525u);
                        uint2 _36604 = uint2(_19671, _19667 + (_19671 * 1664525u));
                        uint2 _19684 = _36604 ^ (_36604 >> uint2(16u));
                        uint2 _19698 = (uint2(_19489 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19700 = _19698.y;
                        uint _19704 = _19698.x + (_19700 * 1664525u);
                        uint2 _36605 = uint2(_19704, _19700 + (_19704 * 1664525u));
                        uint2 _19717 = _36605 ^ (_36605 >> uint2(16u));
                        uint _19719 = _19717.y;
                        uint _19723 = _19717.x + (_19719 * 1664525u);
                        uint2 _36606 = uint2(_19723, _19719 + (_19723 * 1664525u));
                        uint2 _19736 = _36606 ^ (_36606 >> uint2(16u));
                        float _19524 = _19497.x;
                        float2 _17657 = (_4644._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _19756 = fract(_17657);
                        int2 _19759 = int2(floor(_17657));
                        float2 _19767 = (_19756 * _19756) * (float2(3.0) - (_19756 * 2.0));
                        uint2 _19812 = (uint2(_19759) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19814 = _19812.y;
                        uint _19818 = _19812.x + (_19814 * 1664525u);
                        uint2 _36607 = uint2(_19818, _19814 + (_19818 * 1664525u));
                        uint2 _19831 = _36607 ^ (_36607 >> uint2(16u));
                        uint _19833 = _19831.y;
                        uint _19837 = _19831.x + (_19833 * 1664525u);
                        uint2 _36608 = uint2(_19837, _19833 + (_19837 * 1664525u));
                        uint2 _19850 = _36608 ^ (_36608 >> uint2(16u));
                        uint2 _19864 = (uint2(_19759 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19866 = _19864.y;
                        uint _19870 = _19864.x + (_19866 * 1664525u);
                        uint2 _36609 = uint2(_19870, _19866 + (_19870 * 1664525u));
                        uint2 _19883 = _36609 ^ (_36609 >> uint2(16u));
                        uint _19885 = _19883.y;
                        uint _19889 = _19883.x + (_19885 * 1664525u);
                        uint2 _36610 = uint2(_19889, _19885 + (_19889 * 1664525u));
                        uint2 _19902 = _36610 ^ (_36610 >> uint2(16u));
                        uint2 _19916 = (uint2(_19759 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19918 = _19916.y;
                        uint _19922 = _19916.x + (_19918 * 1664525u);
                        uint2 _36611 = uint2(_19922, _19918 + (_19922 * 1664525u));
                        uint2 _19935 = _36611 ^ (_36611 >> uint2(16u));
                        uint _19937 = _19935.y;
                        uint _19941 = _19935.x + (_19937 * 1664525u);
                        uint2 _36612 = uint2(_19941, _19937 + (_19941 * 1664525u));
                        uint2 _19954 = _36612 ^ (_36612 >> uint2(16u));
                        uint2 _19968 = (uint2(_19759 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19970 = _19968.y;
                        uint _19974 = _19968.x + (_19970 * 1664525u);
                        uint2 _36613 = uint2(_19974, _19970 + (_19974 * 1664525u));
                        uint2 _19987 = _36613 ^ (_36613 >> uint2(16u));
                        uint _19989 = _19987.y;
                        uint _19993 = _19987.x + (_19989 * 1664525u);
                        uint2 _36614 = uint2(_19993, _19989 + (_19993 * 1664525u));
                        uint2 _20006 = _36614 ^ (_36614 >> uint2(16u));
                        float _19794 = _19767.x;
                        float2 _17663 = (_4644._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20026 = fract(_17663);
                        int2 _20029 = int2(floor(_17663));
                        float2 _20037 = (_20026 * _20026) * (float2(3.0) - (_20026 * 2.0));
                        uint2 _20082 = (uint2(_20029) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20084 = _20082.y;
                        uint _20088 = _20082.x + (_20084 * 1664525u);
                        uint2 _36615 = uint2(_20088, _20084 + (_20088 * 1664525u));
                        uint2 _20101 = _36615 ^ (_36615 >> uint2(16u));
                        uint _20103 = _20101.y;
                        uint _20107 = _20101.x + (_20103 * 1664525u);
                        uint2 _36616 = uint2(_20107, _20103 + (_20107 * 1664525u));
                        uint2 _20120 = _36616 ^ (_36616 >> uint2(16u));
                        uint2 _20134 = (uint2(_20029 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20136 = _20134.y;
                        uint _20140 = _20134.x + (_20136 * 1664525u);
                        uint2 _36617 = uint2(_20140, _20136 + (_20140 * 1664525u));
                        uint2 _20153 = _36617 ^ (_36617 >> uint2(16u));
                        uint _20155 = _20153.y;
                        uint _20159 = _20153.x + (_20155 * 1664525u);
                        uint2 _36618 = uint2(_20159, _20155 + (_20159 * 1664525u));
                        uint2 _20172 = _36618 ^ (_36618 >> uint2(16u));
                        uint2 _20186 = (uint2(_20029 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20188 = _20186.y;
                        uint _20192 = _20186.x + (_20188 * 1664525u);
                        uint2 _36619 = uint2(_20192, _20188 + (_20192 * 1664525u));
                        uint2 _20205 = _36619 ^ (_36619 >> uint2(16u));
                        uint _20207 = _20205.y;
                        uint _20211 = _20205.x + (_20207 * 1664525u);
                        uint2 _36620 = uint2(_20211, _20207 + (_20211 * 1664525u));
                        uint2 _20224 = _36620 ^ (_36620 >> uint2(16u));
                        uint2 _20238 = (uint2(_20029 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20240 = _20238.y;
                        uint _20244 = _20238.x + (_20240 * 1664525u);
                        uint2 _36621 = uint2(_20244, _20240 + (_20244 * 1664525u));
                        uint2 _20257 = _36621 ^ (_36621 >> uint2(16u));
                        uint _20259 = _20257.y;
                        uint _20263 = _20257.x + (_20259 * 1664525u);
                        uint2 _36622 = uint2(_20263, _20259 + (_20263 * 1664525u));
                        uint2 _20276 = _36622 ^ (_36622 >> uint2(16u));
                        float _20064 = _20037.x;
                        float _17680 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_17625))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _17505))) * _17628) * _17510) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_19850.x ^ _19850.y) >> 8u) * 5.9604644775390625e-08, float((_19902.x ^ _19902.y) >> 8u) * 5.9604644775390625e-08, _19794), mix(float((_19954.x ^ _19954.y) >> 8u) * 5.9604644775390625e-08, float((_20006.x ^ _20006.y) >> 8u) * 5.9604644775390625e-08, _19794), _19767.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20120.x ^ _20120.y) >> 8u) * 5.9604644775390625e-08, float((_20172.x ^ _20172.y) >> 8u) * 5.9604644775390625e-08, _20064), mix(float((_20224.x ^ _20224.y) >> 8u) * 5.9604644775390625e-08, float((_20276.x ^ _20276.y) >> 8u) * 5.9604644775390625e-08, _20064), _20037.y)));
                        float3 _17685 = (_19147 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1172.sample(_1172Smplr, float2(_19186.x, _19186.y * 0.5), gradient2d(_19157 * float2(1.0, 0.5), _19159 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_17625 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_17625 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_19580.x ^ _19580.y) >> 8u) * 5.9604644775390625e-08, float((_19632.x ^ _19632.y) >> 8u) * 5.9604644775390625e-08, _19524), mix(float((_19684.x ^ _19684.y) >> 8u) * 5.9604644775390625e-08, float((_19736.x ^ _19736.y) >> 8u) * 5.9604644775390625e-08, _19524), _19497.y))) * _17628) * _17510)));
                        float3 _17692 = mix(_17685, _17685 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _17680));
                        float _17706 = _17470.x;
                        float _17713 = _17470.y;
                        float _17725 = _17477.w * 63.75;
                        float2 _17729 = (_4644._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _20296 = fract(_17729);
                        int2 _20299 = int2(floor(_17729));
                        float2 _20307 = (_20296 * _20296) * (float2(3.0) - (_20296 * 2.0));
                        uint2 _20352 = (uint2(_20299) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20354 = _20352.y;
                        uint _20358 = _20352.x + (_20354 * 1664525u);
                        uint2 _36624 = uint2(_20358, _20354 + (_20358 * 1664525u));
                        uint2 _20371 = _36624 ^ (_36624 >> uint2(16u));
                        uint _20373 = _20371.y;
                        uint _20377 = _20371.x + (_20373 * 1664525u);
                        uint2 _36625 = uint2(_20377, _20373 + (_20377 * 1664525u));
                        uint2 _20390 = _36625 ^ (_36625 >> uint2(16u));
                        uint2 _20404 = (uint2(_20299 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20406 = _20404.y;
                        uint _20410 = _20404.x + (_20406 * 1664525u);
                        uint2 _36626 = uint2(_20410, _20406 + (_20410 * 1664525u));
                        uint2 _20423 = _36626 ^ (_36626 >> uint2(16u));
                        uint _20425 = _20423.y;
                        uint _20429 = _20423.x + (_20425 * 1664525u);
                        uint2 _36627 = uint2(_20429, _20425 + (_20429 * 1664525u));
                        uint2 _20442 = _36627 ^ (_36627 >> uint2(16u));
                        uint2 _20456 = (uint2(_20299 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20458 = _20456.y;
                        uint _20462 = _20456.x + (_20458 * 1664525u);
                        uint2 _36628 = uint2(_20462, _20458 + (_20462 * 1664525u));
                        uint2 _20475 = _36628 ^ (_36628 >> uint2(16u));
                        uint _20477 = _20475.y;
                        uint _20481 = _20475.x + (_20477 * 1664525u);
                        uint2 _36629 = uint2(_20481, _20477 + (_20481 * 1664525u));
                        uint2 _20494 = _36629 ^ (_36629 >> uint2(16u));
                        uint2 _20508 = (uint2(_20299 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20510 = _20508.y;
                        uint _20514 = _20508.x + (_20510 * 1664525u);
                        uint2 _36630 = uint2(_20514, _20510 + (_20514 * 1664525u));
                        uint2 _20527 = _36630 ^ (_36630 >> uint2(16u));
                        uint _20529 = _20527.y;
                        uint _20533 = _20527.x + (_20529 * 1664525u);
                        uint2 _36631 = uint2(_20533, _20529 + (_20533 * 1664525u));
                        uint2 _20546 = _36631 ^ (_36631 >> uint2(16u));
                        float _20334 = _20307.x;
                        float _17732 = (mix(mix(float((_20390.x ^ _20390.y) >> 8u) * 5.9604644775390625e-08, float((_20442.x ^ _20442.y) >> 8u) * 5.9604644775390625e-08, _20334), mix(float((_20494.x ^ _20494.y) >> 8u) * 5.9604644775390625e-08, float((_20546.x ^ _20546.y) >> 8u) * 5.9604644775390625e-08, _20334), _20307.y) - 0.5) * 1.60000002384185791015625;
                        float _17743 = (1.0 - smoothstep(1.0 + _17732, 3.0 + _17732, _17725)) * (1.0 - step(60.0, _17725));
                        float3 _17755 = fast::normalize(_4644._m1);
                        float2 _17759 = (_4644._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _20566 = fract(_17759);
                        int2 _20569 = int2(floor(_17759));
                        float2 _20577 = (_20566 * _20566) * (float2(3.0) - (_20566 * 2.0));
                        uint2 _20622 = (uint2(_20569) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20624 = _20622.y;
                        uint _20628 = _20622.x + (_20624 * 1664525u);
                        uint2 _36632 = uint2(_20628, _20624 + (_20628 * 1664525u));
                        uint2 _20641 = _36632 ^ (_36632 >> uint2(16u));
                        uint _20643 = _20641.y;
                        uint _20647 = _20641.x + (_20643 * 1664525u);
                        uint2 _36633 = uint2(_20647, _20643 + (_20647 * 1664525u));
                        uint2 _20660 = _36633 ^ (_36633 >> uint2(16u));
                        uint2 _20674 = (uint2(_20569 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20676 = _20674.y;
                        uint _20680 = _20674.x + (_20676 * 1664525u);
                        uint2 _36634 = uint2(_20680, _20676 + (_20680 * 1664525u));
                        uint2 _20693 = _36634 ^ (_36634 >> uint2(16u));
                        uint _20695 = _20693.y;
                        uint _20699 = _20693.x + (_20695 * 1664525u);
                        uint2 _36635 = uint2(_20699, _20695 + (_20699 * 1664525u));
                        uint2 _20712 = _36635 ^ (_36635 >> uint2(16u));
                        uint2 _20726 = (uint2(_20569 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20728 = _20726.y;
                        uint _20732 = _20726.x + (_20728 * 1664525u);
                        uint2 _36636 = uint2(_20732, _20728 + (_20732 * 1664525u));
                        uint2 _20745 = _36636 ^ (_36636 >> uint2(16u));
                        uint _20747 = _20745.y;
                        uint _20751 = _20745.x + (_20747 * 1664525u);
                        uint2 _36637 = uint2(_20751, _20747 + (_20751 * 1664525u));
                        uint2 _20764 = _36637 ^ (_36637 >> uint2(16u));
                        uint2 _20778 = (uint2(_20569 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20780 = _20778.y;
                        uint _20784 = _20778.x + (_20780 * 1664525u);
                        uint2 _36638 = uint2(_20784, _20780 + (_20784 * 1664525u));
                        uint2 _20797 = _36638 ^ (_36638 >> uint2(16u));
                        uint _20799 = _20797.y;
                        uint _20803 = _20797.x + (_20799 * 1664525u);
                        uint2 _36639 = uint2(_20803, _20799 + (_20803 * 1664525u));
                        uint2 _20816 = _36639 ^ (_36639 >> uint2(16u));
                        float _20604 = _20577.x;
                        float2 _17766 = (_4644._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _20836 = fract(_17766);
                        int2 _20839 = int2(floor(_17766));
                        float2 _20847 = (_20836 * _20836) * (float2(3.0) - (_20836 * 2.0));
                        uint2 _20892 = (uint2(_20839) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20894 = _20892.y;
                        uint _20898 = _20892.x + (_20894 * 1664525u);
                        uint2 _36640 = uint2(_20898, _20894 + (_20898 * 1664525u));
                        uint2 _20911 = _36640 ^ (_36640 >> uint2(16u));
                        uint _20913 = _20911.y;
                        uint _20917 = _20911.x + (_20913 * 1664525u);
                        uint2 _36641 = uint2(_20917, _20913 + (_20917 * 1664525u));
                        uint2 _20930 = _36641 ^ (_36641 >> uint2(16u));
                        uint2 _20944 = (uint2(_20839 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20946 = _20944.y;
                        uint _20950 = _20944.x + (_20946 * 1664525u);
                        uint2 _36642 = uint2(_20950, _20946 + (_20950 * 1664525u));
                        uint2 _20963 = _36642 ^ (_36642 >> uint2(16u));
                        uint _20965 = _20963.y;
                        uint _20969 = _20963.x + (_20965 * 1664525u);
                        uint2 _36643 = uint2(_20969, _20965 + (_20969 * 1664525u));
                        uint2 _20982 = _36643 ^ (_36643 >> uint2(16u));
                        uint2 _20996 = (uint2(_20839 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20998 = _20996.y;
                        uint _21002 = _20996.x + (_20998 * 1664525u);
                        uint2 _36644 = uint2(_21002, _20998 + (_21002 * 1664525u));
                        uint2 _21015 = _36644 ^ (_36644 >> uint2(16u));
                        uint _21017 = _21015.y;
                        uint _21021 = _21015.x + (_21017 * 1664525u);
                        uint2 _36645 = uint2(_21021, _21017 + (_21021 * 1664525u));
                        uint2 _21034 = _36645 ^ (_36645 >> uint2(16u));
                        uint2 _21048 = (uint2(_20839 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21050 = _21048.y;
                        uint _21054 = _21048.x + (_21050 * 1664525u);
                        uint2 _36646 = uint2(_21054, _21050 + (_21054 * 1664525u));
                        uint2 _21067 = _36646 ^ (_36646 >> uint2(16u));
                        uint _21069 = _21067.y;
                        uint _21073 = _21067.x + (_21069 * 1664525u);
                        uint2 _36647 = uint2(_21073, _21069 + (_21073 * 1664525u));
                        uint2 _21086 = _36647 ^ (_36647 >> uint2(16u));
                        float _20874 = _20847.x;
                        float2 _17774 = (_4644._m0.xy * 9.0) + float2(71.0);
                        float2 _21106 = fract(_17774);
                        int2 _21109 = int2(floor(_17774));
                        float2 _21117 = (_21106 * _21106) * (float2(3.0) - (_21106 * 2.0));
                        uint2 _21162 = (uint2(_21109) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21164 = _21162.y;
                        uint _21168 = _21162.x + (_21164 * 1664525u);
                        uint2 _36648 = uint2(_21168, _21164 + (_21168 * 1664525u));
                        uint2 _21181 = _36648 ^ (_36648 >> uint2(16u));
                        uint _21183 = _21181.y;
                        uint _21187 = _21181.x + (_21183 * 1664525u);
                        uint2 _36649 = uint2(_21187, _21183 + (_21187 * 1664525u));
                        uint2 _21200 = _36649 ^ (_36649 >> uint2(16u));
                        uint2 _21214 = (uint2(_21109 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21216 = _21214.y;
                        uint _21220 = _21214.x + (_21216 * 1664525u);
                        uint2 _36650 = uint2(_21220, _21216 + (_21220 * 1664525u));
                        uint2 _21233 = _36650 ^ (_36650 >> uint2(16u));
                        uint _21235 = _21233.y;
                        uint _21239 = _21233.x + (_21235 * 1664525u);
                        uint2 _36651 = uint2(_21239, _21235 + (_21239 * 1664525u));
                        uint2 _21252 = _36651 ^ (_36651 >> uint2(16u));
                        uint2 _21266 = (uint2(_21109 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21268 = _21266.y;
                        uint _21272 = _21266.x + (_21268 * 1664525u);
                        uint2 _36652 = uint2(_21272, _21268 + (_21272 * 1664525u));
                        uint2 _21285 = _36652 ^ (_36652 >> uint2(16u));
                        uint _21287 = _21285.y;
                        uint _21291 = _21285.x + (_21287 * 1664525u);
                        uint2 _36653 = uint2(_21291, _21287 + (_21291 * 1664525u));
                        uint2 _21304 = _36653 ^ (_36653 >> uint2(16u));
                        uint2 _21318 = (uint2(_21109 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21320 = _21318.y;
                        uint _21324 = _21318.x + (_21320 * 1664525u);
                        uint2 _36654 = uint2(_21324, _21320 + (_21324 * 1664525u));
                        uint2 _21337 = _36654 ^ (_36654 >> uint2(16u));
                        uint _21339 = _21337.y;
                        uint _21343 = _21337.x + (_21339 * 1664525u);
                        uint2 _36655 = uint2(_21343, _21339 + (_21343 * 1664525u));
                        uint2 _21356 = _36655 ^ (_36655 >> uint2(16u));
                        float _21144 = _21117.x;
                        float _17778 = (((mix(mix(float((_20660.x ^ _20660.y) >> 8u) * 5.9604644775390625e-08, float((_20712.x ^ _20712.y) >> 8u) * 5.9604644775390625e-08, _20604), mix(float((_20764.x ^ _20764.y) >> 8u) * 5.9604644775390625e-08, float((_20816.x ^ _20816.y) >> 8u) * 5.9604644775390625e-08, _20604), _20577.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_20930.x ^ _20930.y) >> 8u) * 5.9604644775390625e-08, float((_20982.x ^ _20982.y) >> 8u) * 5.9604644775390625e-08, _20874), mix(float((_21034.x ^ _21034.y) >> 8u) * 5.9604644775390625e-08, float((_21086.x ^ _21086.y) >> 8u) * 5.9604644775390625e-08, _20874), _20847.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21200.x ^ _21200.y) >> 8u) * 5.9604644775390625e-08, float((_21252.x ^ _21252.y) >> 8u) * 5.9604644775390625e-08, _21144), mix(float((_21304.x ^ _21304.y) >> 8u) * 5.9604644775390625e-08, float((_21356.x ^ _21356.y) >> 8u) * 5.9604644775390625e-08, _21144), _21117.y) - 0.5) * 0.02999999932944774627685546875);
                        float _17781 = _17755.z;
                        float _17784 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _17781 + fast::clamp(_17778, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _17788 = powr(abs(_17755.xy), float2(4.0));
                        float2 _17797 = _17788 / float2((_17788.x + _17788.y) + 9.9999997473787516355514526367188e-05);
                        float _17803 = _17797.x;
                        float _17804 = mix(_4644._m0.y, _4644._m0.x, _17803);
                        float2 _17815 = float2(_4644._m0.xz);
                        float2 _17816 = _17815 * 0.20000000298023223876953125;
                        float2 _21371 = dfdx(_17816);
                        float2 _21373 = dfdy(_17816);
                        float _21378 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21392 = (0.5 * exp2(log2(fast::max(fast::max(length(_21371), length(_21373)) * _21378, 1.0)))) / _21378;
                        float2 _21400 = fast::clamp(fract(_17816), float2(_21392), float2(1.0 - _21392));
                        float2 _17822 = float2(_4644._m0.yz);
                        float2 _17823 = _17822 * 0.20000000298023223876953125;
                        float2 _21425 = dfdx(_17823);
                        float2 _21427 = dfdy(_17823);
                        float _21432 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21446 = (0.5 * exp2(log2(fast::max(fast::max(length(_21425), length(_21427)) * _21432, 1.0)))) / _21432;
                        float2 _21454 = fast::clamp(fract(_17823), float2(_21446), float2(1.0 - _21446));
                        float3 _17827 = float3(_17803);
                        float2 _17830 = _4644._m0.xy * 0.20000000298023223876953125;
                        float2 _21479 = dfdx(_17830);
                        float2 _21481 = dfdy(_17830);
                        float _21486 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21500 = (0.5 * exp2(log2(fast::max(fast::max(length(_21479), length(_21481)) * _21486, 1.0)))) / _21486;
                        float2 _21508 = fast::clamp(fract(_17830), float2(_21500), float2(1.0 - _21500));
                        float3 _17833 = float3(smoothstep(0.5, 0.800000011920928955078125, _17781));
                        float2 _17842 = (_17815 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21533 = dfdx(_17842);
                        float2 _21535 = dfdy(_17842);
                        float _21540 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21554 = (0.5 * exp2(log2(fast::max(fast::max(length(_21533), length(_21535)) * _21540, 1.0)))) / _21540;
                        float2 _21562 = fast::clamp(fract(_17842), float2(_21554), float2(1.0 - _21554));
                        float2 _17851 = (_17822 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21587 = dfdx(_17851);
                        float2 _21589 = dfdy(_17851);
                        float _21594 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21608 = (0.5 * exp2(log2(fast::max(fast::max(length(_21587), length(_21589)) * _21594, 1.0)))) / _21594;
                        float2 _21616 = fast::clamp(fract(_17851), float2(_21608), float2(1.0 - _21608));
                        float2 _17860 = (_4644._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _21641 = dfdx(_17860);
                        float2 _21643 = dfdy(_17860);
                        float _21648 = float(int2(_1172.get_width(), _1172.get_height()).x);
                        float _21662 = (0.5 * exp2(log2(fast::max(fast::max(length(_21641), length(_21643)) * _21648, 1.0)))) / _21648;
                        float2 _21670 = fast::clamp(fract(_17860), float2(_21662), float2(1.0 - _21662));
                        float2 _17868 = (_4644._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _21700 = fract(_17868);
                        int2 _21703 = int2(floor(_17868));
                        float2 _21711 = (_21700 * _21700) * (float2(3.0) - (_21700 * 2.0));
                        uint2 _21756 = (uint2(_21703) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21758 = _21756.y;
                        uint _21762 = _21756.x + (_21758 * 1664525u);
                        uint2 _36656 = uint2(_21762, _21758 + (_21762 * 1664525u));
                        uint2 _21775 = _36656 ^ (_36656 >> uint2(16u));
                        uint _21777 = _21775.y;
                        uint _21781 = _21775.x + (_21777 * 1664525u);
                        uint2 _36657 = uint2(_21781, _21777 + (_21781 * 1664525u));
                        uint2 _21794 = _36657 ^ (_36657 >> uint2(16u));
                        uint2 _21808 = (uint2(_21703 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21810 = _21808.y;
                        uint _21814 = _21808.x + (_21810 * 1664525u);
                        uint2 _36658 = uint2(_21814, _21810 + (_21814 * 1664525u));
                        uint2 _21827 = _36658 ^ (_36658 >> uint2(16u));
                        uint _21829 = _21827.y;
                        uint _21833 = _21827.x + (_21829 * 1664525u);
                        uint2 _36659 = uint2(_21833, _21829 + (_21833 * 1664525u));
                        uint2 _21846 = _36659 ^ (_36659 >> uint2(16u));
                        uint2 _21860 = (uint2(_21703 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21862 = _21860.y;
                        uint _21866 = _21860.x + (_21862 * 1664525u);
                        uint2 _36660 = uint2(_21866, _21862 + (_21866 * 1664525u));
                        uint2 _21879 = _36660 ^ (_36660 >> uint2(16u));
                        uint _21881 = _21879.y;
                        uint _21885 = _21879.x + (_21881 * 1664525u);
                        uint2 _36661 = uint2(_21885, _21881 + (_21885 * 1664525u));
                        uint2 _21898 = _36661 ^ (_36661 >> uint2(16u));
                        uint2 _21912 = (uint2(_21703 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21914 = _21912.y;
                        uint _21918 = _21912.x + (_21914 * 1664525u);
                        uint2 _36662 = uint2(_21918, _21914 + (_21918 * 1664525u));
                        uint2 _21931 = _36662 ^ (_36662 >> uint2(16u));
                        uint _21933 = _21931.y;
                        uint _21937 = _21931.x + (_21933 * 1664525u);
                        uint2 _36663 = uint2(_21937, _21933 + (_21937 * 1664525u));
                        uint2 _21950 = _36663 ^ (_36663 >> uint2(16u));
                        float _21738 = _21711.x;
                        float2 _17881 = (float2(_4644._m0.x + _4644._m0.y, _4644._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _21970 = fract(_17881);
                        int2 _21973 = int2(floor(_17881));
                        float2 _21981 = (_21970 * _21970) * (float2(3.0) - (_21970 * 2.0));
                        uint2 _22026 = (uint2(_21973) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22028 = _22026.y;
                        uint _22032 = _22026.x + (_22028 * 1664525u);
                        uint2 _36664 = uint2(_22032, _22028 + (_22032 * 1664525u));
                        uint2 _22045 = _36664 ^ (_36664 >> uint2(16u));
                        uint _22047 = _22045.y;
                        uint _22051 = _22045.x + (_22047 * 1664525u);
                        uint2 _36665 = uint2(_22051, _22047 + (_22051 * 1664525u));
                        uint2 _22064 = _36665 ^ (_36665 >> uint2(16u));
                        uint2 _22078 = (uint2(_21973 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22080 = _22078.y;
                        uint _22084 = _22078.x + (_22080 * 1664525u);
                        uint2 _36666 = uint2(_22084, _22080 + (_22084 * 1664525u));
                        uint2 _22097 = _36666 ^ (_36666 >> uint2(16u));
                        uint _22099 = _22097.y;
                        uint _22103 = _22097.x + (_22099 * 1664525u);
                        uint2 _36667 = uint2(_22103, _22099 + (_22103 * 1664525u));
                        uint2 _22116 = _36667 ^ (_36667 >> uint2(16u));
                        uint2 _22130 = (uint2(_21973 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22132 = _22130.y;
                        uint _22136 = _22130.x + (_22132 * 1664525u);
                        uint2 _36668 = uint2(_22136, _22132 + (_22136 * 1664525u));
                        uint2 _22149 = _36668 ^ (_36668 >> uint2(16u));
                        uint _22151 = _22149.y;
                        uint _22155 = _22149.x + (_22151 * 1664525u);
                        uint2 _36669 = uint2(_22155, _22151 + (_22155 * 1664525u));
                        uint2 _22168 = _36669 ^ (_36669 >> uint2(16u));
                        uint2 _22182 = (uint2(_21973 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22184 = _22182.y;
                        uint _22188 = _22182.x + (_22184 * 1664525u);
                        uint2 _36670 = uint2(_22188, _22184 + (_22188 * 1664525u));
                        uint2 _22201 = _36670 ^ (_36670 >> uint2(16u));
                        uint _22203 = _22201.y;
                        uint _22207 = _22201.x + (_22203 * 1664525u);
                        uint2 _36671 = uint2(_22207, _22203 + (_22207 * 1664525u));
                        uint2 _22220 = _36671 ^ (_36671 >> uint2(16u));
                        float _22008 = _21981.x;
                        float2 _17904 = float2(_17804 * 0.17000000178813934326171875, _4644._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22240 = fract(_17904);
                        int2 _22243 = int2(floor(_17904));
                        float2 _22251 = (_22240 * _22240) * (float2(3.0) - (_22240 * 2.0));
                        uint2 _22296 = (uint2(_22243) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22298 = _22296.y;
                        uint _22302 = _22296.x + (_22298 * 1664525u);
                        uint2 _36672 = uint2(_22302, _22298 + (_22302 * 1664525u));
                        uint2 _22315 = _36672 ^ (_36672 >> uint2(16u));
                        uint _22317 = _22315.y;
                        uint _22321 = _22315.x + (_22317 * 1664525u);
                        uint2 _36673 = uint2(_22321, _22317 + (_22321 * 1664525u));
                        uint2 _22334 = _36673 ^ (_36673 >> uint2(16u));
                        uint2 _22348 = (uint2(_22243 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22350 = _22348.y;
                        uint _22354 = _22348.x + (_22350 * 1664525u);
                        uint2 _36674 = uint2(_22354, _22350 + (_22354 * 1664525u));
                        uint2 _22367 = _36674 ^ (_36674 >> uint2(16u));
                        uint _22369 = _22367.y;
                        uint _22373 = _22367.x + (_22369 * 1664525u);
                        uint2 _36675 = uint2(_22373, _22369 + (_22373 * 1664525u));
                        uint2 _22386 = _36675 ^ (_36675 >> uint2(16u));
                        uint2 _22400 = (uint2(_22243 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22402 = _22400.y;
                        uint _22406 = _22400.x + (_22402 * 1664525u);
                        uint2 _36676 = uint2(_22406, _22402 + (_22406 * 1664525u));
                        uint2 _22419 = _36676 ^ (_36676 >> uint2(16u));
                        uint _22421 = _22419.y;
                        uint _22425 = _22419.x + (_22421 * 1664525u);
                        uint2 _36677 = uint2(_22425, _22421 + (_22425 * 1664525u));
                        uint2 _22438 = _36677 ^ (_36677 >> uint2(16u));
                        uint2 _22452 = (uint2(_22243 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22454 = _22452.y;
                        uint _22458 = _22452.x + (_22454 * 1664525u);
                        uint2 _36678 = uint2(_22458, _22454 + (_22458 * 1664525u));
                        uint2 _22471 = _36678 ^ (_36678 >> uint2(16u));
                        uint _22473 = _22471.y;
                        uint _22477 = _22471.x + (_22473 * 1664525u);
                        uint2 _36679 = uint2(_22477, _22473 + (_22477 * 1664525u));
                        uint2 _22490 = _36679 ^ (_36679 >> uint2(16u));
                        float _22278 = _22251.x;
                        float2 _17915 = float2(_17804 * 0.300000011920928955078125, 3.0);
                        float2 _22510 = fract(_17915);
                        int2 _22513 = int2(floor(_17915));
                        float2 _22521 = (_22510 * _22510) * (float2(3.0) - (_22510 * 2.0));
                        uint2 _22566 = (uint2(_22513) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22568 = _22566.y;
                        uint _22572 = _22566.x + (_22568 * 1664525u);
                        uint2 _36680 = uint2(_22572, _22568 + (_22572 * 1664525u));
                        uint2 _22585 = _36680 ^ (_36680 >> uint2(16u));
                        uint _22587 = _22585.y;
                        uint _22591 = _22585.x + (_22587 * 1664525u);
                        uint2 _36681 = uint2(_22591, _22587 + (_22591 * 1664525u));
                        uint2 _22604 = _36681 ^ (_36681 >> uint2(16u));
                        uint2 _22618 = (uint2(_22513 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22620 = _22618.y;
                        uint _22624 = _22618.x + (_22620 * 1664525u);
                        uint2 _36682 = uint2(_22624, _22620 + (_22624 * 1664525u));
                        uint2 _22637 = _36682 ^ (_36682 >> uint2(16u));
                        uint _22639 = _22637.y;
                        uint _22643 = _22637.x + (_22639 * 1664525u);
                        uint2 _36683 = uint2(_22643, _22639 + (_22643 * 1664525u));
                        uint2 _22656 = _36683 ^ (_36683 >> uint2(16u));
                        uint2 _22670 = (uint2(_22513 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22672 = _22670.y;
                        uint _22676 = _22670.x + (_22672 * 1664525u);
                        uint2 _36684 = uint2(_22676, _22672 + (_22676 * 1664525u));
                        uint2 _22689 = _36684 ^ (_36684 >> uint2(16u));
                        uint _22691 = _22689.y;
                        uint _22695 = _22689.x + (_22691 * 1664525u);
                        uint2 _36685 = uint2(_22695, _22691 + (_22695 * 1664525u));
                        uint2 _22708 = _36685 ^ (_36685 >> uint2(16u));
                        uint2 _22722 = (uint2(_22513 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22724 = _22722.y;
                        uint _22728 = _22722.x + (_22724 * 1664525u);
                        uint2 _36686 = uint2(_22728, _22724 + (_22728 * 1664525u));
                        uint2 _22741 = _36686 ^ (_36686 >> uint2(16u));
                        uint _22743 = _22741.y;
                        uint _22747 = _22741.x + (_22743 * 1664525u);
                        uint2 _36687 = uint2(_22747, _22743 + (_22747 * 1664525u));
                        uint2 _22760 = _36687 ^ (_36687 >> uint2(16u));
                        float _22548 = _22521.x;
                        float _17919 = fract(((_4644._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_22334.x ^ _22334.y) >> 8u) * 5.9604644775390625e-08, float((_22386.x ^ _22386.y) >> 8u) * 5.9604644775390625e-08, _22278), mix(float((_22438.x ^ _22438.y) >> 8u) * 5.9604644775390625e-08, float((_22490.x ^ _22490.y) >> 8u) * 5.9604644775390625e-08, _22278), _22251.y))) + (0.5 * mix(mix(float((_22604.x ^ _22604.y) >> 8u) * 5.9604644775390625e-08, float((_22656.x ^ _22656.y) >> 8u) * 5.9604644775390625e-08, _22548), mix(float((_22708.x ^ _22708.y) >> 8u) * 5.9604644775390625e-08, float((_22760.x ^ _22760.y) >> 8u) * 5.9604644775390625e-08, _22548), _22521.y)));
                        float2 _17928 = float2(_17804 * 0.3300000131130218505859375, _4644._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _22780 = fract(_17928);
                        int2 _22783 = int2(floor(_17928));
                        float2 _22791 = (_22780 * _22780) * (float2(3.0) - (_22780 * 2.0));
                        uint2 _22836 = (uint2(_22783) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22838 = _22836.y;
                        uint _22842 = _22836.x + (_22838 * 1664525u);
                        uint2 _36688 = uint2(_22842, _22838 + (_22842 * 1664525u));
                        uint2 _22855 = _36688 ^ (_36688 >> uint2(16u));
                        uint _22857 = _22855.y;
                        uint _22861 = _22855.x + (_22857 * 1664525u);
                        uint2 _36689 = uint2(_22861, _22857 + (_22861 * 1664525u));
                        uint2 _22874 = _36689 ^ (_36689 >> uint2(16u));
                        uint2 _22888 = (uint2(_22783 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22890 = _22888.y;
                        uint _22894 = _22888.x + (_22890 * 1664525u);
                        uint2 _36690 = uint2(_22894, _22890 + (_22894 * 1664525u));
                        uint2 _22907 = _36690 ^ (_36690 >> uint2(16u));
                        uint _22909 = _22907.y;
                        uint _22913 = _22907.x + (_22909 * 1664525u);
                        uint2 _36691 = uint2(_22913, _22909 + (_22913 * 1664525u));
                        uint2 _22926 = _36691 ^ (_36691 >> uint2(16u));
                        uint2 _22940 = (uint2(_22783 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22942 = _22940.y;
                        uint _22946 = _22940.x + (_22942 * 1664525u);
                        uint2 _36692 = uint2(_22946, _22942 + (_22946 * 1664525u));
                        uint2 _22959 = _36692 ^ (_36692 >> uint2(16u));
                        uint _22961 = _22959.y;
                        uint _22965 = _22959.x + (_22961 * 1664525u);
                        uint2 _36693 = uint2(_22965, _22961 + (_22965 * 1664525u));
                        uint2 _22978 = _36693 ^ (_36693 >> uint2(16u));
                        uint2 _22992 = (uint2(_22783 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22994 = _22992.y;
                        uint _22998 = _22992.x + (_22994 * 1664525u);
                        uint2 _36694 = uint2(_22998, _22994 + (_22998 * 1664525u));
                        uint2 _23011 = _36694 ^ (_36694 >> uint2(16u));
                        uint _23013 = _23011.y;
                        uint _23017 = _23011.x + (_23013 * 1664525u);
                        uint2 _36695 = uint2(_23017, _23013 + (_23017 * 1664525u));
                        uint2 _23030 = _36695 ^ (_36695 >> uint2(16u));
                        float _22818 = _22791.x;
                        float2 _17956 = float2((_17804 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4644._m0.z), _4644._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23050 = fract(_17956);
                        int2 _23053 = int2(floor(_17956));
                        float2 _23061 = (_23050 * _23050) * (float2(3.0) - (_23050 * 2.0));
                        uint2 _23106 = (uint2(_23053) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23108 = _23106.y;
                        uint _23112 = _23106.x + (_23108 * 1664525u);
                        uint2 _36696 = uint2(_23112, _23108 + (_23112 * 1664525u));
                        uint2 _23125 = _36696 ^ (_36696 >> uint2(16u));
                        uint _23127 = _23125.y;
                        uint _23131 = _23125.x + (_23127 * 1664525u);
                        uint2 _36697 = uint2(_23131, _23127 + (_23131 * 1664525u));
                        uint2 _23144 = _36697 ^ (_36697 >> uint2(16u));
                        uint2 _23158 = (uint2(_23053 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23160 = _23158.y;
                        uint _23164 = _23158.x + (_23160 * 1664525u);
                        uint2 _36698 = uint2(_23164, _23160 + (_23164 * 1664525u));
                        uint2 _23177 = _36698 ^ (_36698 >> uint2(16u));
                        uint _23179 = _23177.y;
                        uint _23183 = _23177.x + (_23179 * 1664525u);
                        uint2 _36699 = uint2(_23183, _23179 + (_23183 * 1664525u));
                        uint2 _23196 = _36699 ^ (_36699 >> uint2(16u));
                        uint2 _23210 = (uint2(_23053 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23212 = _23210.y;
                        uint _23216 = _23210.x + (_23212 * 1664525u);
                        uint2 _36700 = uint2(_23216, _23212 + (_23216 * 1664525u));
                        uint2 _23229 = _36700 ^ (_36700 >> uint2(16u));
                        uint _23231 = _23229.y;
                        uint _23235 = _23229.x + (_23231 * 1664525u);
                        uint2 _36701 = uint2(_23235, _23231 + (_23235 * 1664525u));
                        uint2 _23248 = _36701 ^ (_36701 >> uint2(16u));
                        uint2 _23262 = (uint2(_23053 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23264 = _23262.y;
                        uint _23268 = _23262.x + (_23264 * 1664525u);
                        uint2 _36702 = uint2(_23268, _23264 + (_23268 * 1664525u));
                        uint2 _23281 = _36702 ^ (_36702 >> uint2(16u));
                        uint _23283 = _23281.y;
                        uint _23287 = _23281.x + (_23283 * 1664525u);
                        uint2 _36703 = uint2(_23287, _23283 + (_23287 * 1664525u));
                        uint2 _23300 = _36703 ^ (_36703 >> uint2(16u));
                        float _23088 = _23061.x;
                        float2 _17970 = float2(_17804 * 2.099999904632568359375, _4644._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _23320 = fract(_17970);
                        int2 _23323 = int2(floor(_17970));
                        float2 _23331 = (_23320 * _23320) * (float2(3.0) - (_23320 * 2.0));
                        uint2 _23376 = (uint2(_23323) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23378 = _23376.y;
                        uint _23382 = _23376.x + (_23378 * 1664525u);
                        uint2 _36704 = uint2(_23382, _23378 + (_23382 * 1664525u));
                        uint2 _23395 = _36704 ^ (_36704 >> uint2(16u));
                        uint _23397 = _23395.y;
                        uint _23401 = _23395.x + (_23397 * 1664525u);
                        uint2 _36705 = uint2(_23401, _23397 + (_23401 * 1664525u));
                        uint2 _23414 = _36705 ^ (_36705 >> uint2(16u));
                        uint2 _23428 = (uint2(_23323 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23430 = _23428.y;
                        uint _23434 = _23428.x + (_23430 * 1664525u);
                        uint2 _36706 = uint2(_23434, _23430 + (_23434 * 1664525u));
                        uint2 _23447 = _36706 ^ (_36706 >> uint2(16u));
                        uint _23449 = _23447.y;
                        uint _23453 = _23447.x + (_23449 * 1664525u);
                        uint2 _36707 = uint2(_23453, _23449 + (_23453 * 1664525u));
                        uint2 _23466 = _36707 ^ (_36707 >> uint2(16u));
                        uint2 _23480 = (uint2(_23323 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23482 = _23480.y;
                        uint _23486 = _23480.x + (_23482 * 1664525u);
                        uint2 _36708 = uint2(_23486, _23482 + (_23486 * 1664525u));
                        uint2 _23499 = _36708 ^ (_36708 >> uint2(16u));
                        uint _23501 = _23499.y;
                        uint _23505 = _23499.x + (_23501 * 1664525u);
                        uint2 _36709 = uint2(_23505, _23501 + (_23505 * 1664525u));
                        uint2 _23518 = _36709 ^ (_36709 >> uint2(16u));
                        uint2 _23532 = (uint2(_23323 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23534 = _23532.y;
                        uint _23538 = _23532.x + (_23534 * 1664525u);
                        uint2 _36710 = uint2(_23538, _23534 + (_23538 * 1664525u));
                        uint2 _23551 = _36710 ^ (_36710 >> uint2(16u));
                        uint _23553 = _23551.y;
                        uint _23557 = _23551.x + (_23553 * 1664525u);
                        uint2 _36711 = uint2(_23557, _23553 + (_23557 * 1664525u));
                        uint2 _23570 = _36711 ^ (_36711 >> uint2(16u));
                        float _23358 = _23331.x;
                        float3 _17980 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_21400.x, (_21400.y + 1.0) * 0.5), gradient2d(_21371 * float2(1.0, 0.5), _21373 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_21454.x, (_21454.y + 1.0) * 0.5), gradient2d(_21425 * float2(1.0, 0.5), _21427 * float2(1.0, 0.5))).xyz, _17827), _1172.sample(_1172Smplr, float2(_21508.x, (_21508.y + 1.0) * 0.5), gradient2d(_21479 * float2(1.0, 0.5), _21481 * float2(1.0, 0.5))).xyz, _17833), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1172.sample(_1172Smplr, float2(_21562.x, (_21562.y + 1.0) * 0.5), gradient2d(_21533 * float2(1.0, 0.5), _21535 * float2(1.0, 0.5))).xyz, _1172.sample(_1172Smplr, float2(_21616.x, (_21616.y + 1.0) * 0.5), gradient2d(_21587 * float2(1.0, 0.5), _21589 * float2(1.0, 0.5))).xyz, _17827), _1172.sample(_1172Smplr, float2(_21670.x, (_21670.y + 1.0) * 0.5), gradient2d(_21641 * float2(1.0, 0.5), _21643 * float2(1.0, 0.5))).xyz, _17833), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _17919) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _17919))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _17919) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_22874.x ^ _22874.y) >> 8u) * 5.9604644775390625e-08, float((_22926.x ^ _22926.y) >> 8u) * 5.9604644775390625e-08, _22818), mix(float((_22978.x ^ _22978.y) >> 8u) * 5.9604644775390625e-08, float((_23030.x ^ _23030.y) >> 8u) * 5.9604644775390625e-08, _22818), _22791.y)))));
                        float _17985 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23144.x ^ _23144.y) >> 8u) * 5.9604644775390625e-08, float((_23196.x ^ _23196.y) >> 8u) * 5.9604644775390625e-08, _23088), mix(float((_23248.x ^ _23248.y) >> 8u) * 5.9604644775390625e-08, float((_23300.x ^ _23300.y) >> 8u) * 5.9604644775390625e-08, _23088), _23061.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_23414.x ^ _23414.y) >> 8u) * 5.9604644775390625e-08, float((_23466.x ^ _23466.y) >> 8u) * 5.9604644775390625e-08, _23358), mix(float((_23518.x ^ _23518.y) >> 8u) * 5.9604644775390625e-08, float((_23570.x ^ _23570.y) >> 8u) * 5.9604644775390625e-08, _23358), _23331.y) - 0.5))));
                        float _17990 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_21794.x ^ _21794.y) >> 8u) * 5.9604644775390625e-08, float((_21846.x ^ _21846.y) >> 8u) * 5.9604644775390625e-08, _21738), mix(float((_21898.x ^ _21898.y) >> 8u) * 5.9604644775390625e-08, float((_21950.x ^ _21950.y) >> 8u) * 5.9604644775390625e-08, _21738), _21711.y)) + (0.4000000059604644775390625 * mix(mix(float((_22064.x ^ _22064.y) >> 8u) * 5.9604644775390625e-08, float((_22116.x ^ _22116.y) >> 8u) * 5.9604644775390625e-08, _22008), mix(float((_22168.x ^ _22168.y) >> 8u) * 5.9604644775390625e-08, float((_22220.x ^ _22220.y) >> 8u) * 5.9604644775390625e-08, _22008), _21981.y)));
                        float3 _18003 = mix(mix(mix(_17692, _17692 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_17534 * 0.89999997615814208984375)), _19147 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_17743)), ((_17980 * (1.0 - _17985)) * (0.800000011920928955078125 + _17990)) / fast::max(_1039._m0.xyz, float3(0.0500000007450580596923828125)), float3(_17784));
                        float _18007 = fast::max(fast::max(fast::max(_17510 * 0.949999988079071044921875, _17534 * 0.550000011920928955078125) * (((step(0.0, _17706) * step(_17706, 1.0)) * step(0.0, _17713)) * step(_17713, 1.0)), _17743 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _17784));
                        if ((_18007 * _4644._m8.w) < 0.0040000001899898052215576171875)
                        {
                            discard_fragment();
                        }
                        _34238 = float4(_18003, _18007);
                    }
                    else
                    {
                        float4 _34226;
                        do
                        {
                            if ((_1039._m14 & 2048) == 2048)
                            {
                                _34226 = mix(_1172.sample(_1172Smplr, _34225), _1176.sample(_1176Smplr, _34225), float4(_1039._m21));
                                break;
                            }
                            _34226 = _1172.sample(_1172Smplr, _34225);
                            break;
                        } while(false);
                        _34238 = _34226;
                    }
                    _34237 = _34238;
                }
                _34236 = _34237;
            }
            float4 _5220 = _34236 * _4644._m8;
            float4 _34241;
            if (_366._m26 == 2)
            {
                float3 _34239;
                do
                {
                    int3 _23661 = clamp(int3(floor(((_4644._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                    int _23688 = (((((_23661.z * int(_366._m5._m3.y)) + _23661.y) * int(_366._m5._m3.x)) + _23661.x) * 2) + 1;
                    if (_1367._m0[_23688] < 3)
                    {
                        _34239 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1367._m0[_23688] < 6)
                        {
                            _34239 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1367._m0[_23688] < 9)
                            {
                                _34239 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _34239 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _23610 = _34239 * (0.5 + dot(_5220.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33855 = _5220;
                _33855.x = _23610.x;
                _33855.y = _23610.y;
                _33855.z = _23610.z;
                _34241 = _33855;
            }
            else
            {
                _34241 = _5220;
            }
            out.m_4676 = _34241;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _23707 = _4901 - _366._m17;
                float _23709 = fast::clamp(_23707 * 0.0078125, 0.0, 1.0);
                float3 _34565;
                float3 _34566;
                float3 _34571;
                if (_23709 < 1.0)
                {
                    float4 _34493;
                    float3 _34494;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _34494 = fast::normalize(_4644._m3);
                        _34493 = float4(_34241.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _23841 = float3(_34214, 1.0);
                        float3 _23852 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _23876 = float3(_34214, 2.0);
                        float4 _23877 = _1015.sample(_1015Smplr, _23876.xy, uint(rint(_23876.z)));
                        float2 _23909;
                        _23909.x = _1015.calculate_clamped_lod(_1015Smplr, _34214);
                        _23909.y = _1015.calculate_unclamped_lod(_1015Smplr, _34214);
                        float _23931 = powr(1.0 + (_1039._m11 * _23877.w), 4.0);
                        _34494 = fast::normalize(float3x3(_4644._m4, _4644._m5, _4644._m3) * (((_1015.sample(_1015Smplr, _23841.xy, uint(rint(_23841.z))).xyz * 2.0) - float3(1.0)) * _23852));
                        _34493 = float4(_23877.xyz * _1039._m10, _23931 * fast::min(1.0 / (1.0 + (_23931 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _23841.xy, uint(rint(_23841.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _23852), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_23931 * ((1.0 / fast::clamp(length(((_1015.sample(_1015Smplr, _23841.xy, uint(rint(_23841.z)), level(fast::max(1.0, _23909.x))).xyz * 2.0) - float3(1.0)) * _23852), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _23983 = powr(fast::max(_34493.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _33870;
                    _33870.x = _23983.x;
                    _33870.y = _23983.y;
                    _33870.z = _23983.z;
                    float _23991 = fract(sin(dot(_4644._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _23721 = sin(_23991);
                    float _23723 = cos(_23991);
                    float3 _24106 = fast::normalize(_4644._m1);
                    float _24127 = 0.5 * _24106.z;
                    float4 _24165 = _1456.sample(_1456Smplr, _4644._m7);
                    float4 _24172 = _1456.sample(_1456Smplr, _4644._m7);
                    float _24137 = fast::max(0.25, _24165.y) * (1.0 - (_24172.x * _366._m16));
                    float3 _34496;
                    _34496 = float3(0.0);
                    for (int _34495 = 0; _34495 < _366._m27; )
                    {
                        float3 _24225 = (_366._m29[_34495]._m1.xyz * _366._m29[_34495]._m1.w) * _366._m13;
                        _34496 += (powr(fast::max(mix(float3(dot(_24225, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24225, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_366._m29[_34495]._m0.z, 0.0));
                        _34495++;
                        continue;
                    }
                    float3 _24160 = (powr(fast::max((powr(float3(2.0) + _938.sample(_938Smplr, _24106, level(6.0)).xyz, float3(2.0)) * float3(_366._m12)) * _24137, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24127)) + (((_34496 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24137), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24127));
                    float3 _34508;
                    float3 _34511;
                    if (_366._m23 == 0)
                    {
                        int3 _24266 = clamp(int3(floor(((_4644._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                        int _24287 = ((((_24266.z * int(_366._m5._m3.y)) + _24266.y) * int(_366._m5._m3.x)) + _24266.x) * 2;
                        int _24293 = _24287 + 1;
                        float3 _34509;
                        float3 _34512;
                        _34512 = float3(0.0);
                        _34509 = float3(0.0);
                        float3 _35251;
                        float3 _35252;
                        for (int _34497 = 0; _34497 < _1367._m0[_24293]; _34512 = _35252, _34509 = _35251, _34497++)
                        {
                            int _24036 = _1367._m0[_24287] + _34497;
                            do
                            {
                                float3 _24333 = _3903._m1[_1384._m0[_24036]]._m0.xyz - _4644._m0;
                                float _24342 = fast::clamp(1.0 - (length(_24333) / _3903._m1[_1384._m0[_24036]]._m0.w), 0.0, 1.0);
                                if (_24342 <= 0.0)
                                {
                                    _35252 = _34512;
                                    _35251 = _34509;
                                    break;
                                }
                                float3 _24356 = fast::normalize(_366._m2 * float4(_24333, 0.0)).xyz;
                                bool _24367 = _1039._m14 != 0;
                                float _24371 = dot(_24356, _34494);
                                float _35067;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _24367)
                                {
                                    _35067 = abs(_24371);
                                }
                                else
                                {
                                    _35067 = fast::max(0.0, _24371);
                                }
                                if ((_24342 * _35067) <= 0.0)
                                {
                                    _35252 = _34512;
                                    _35251 = _34509;
                                    break;
                                }
                                float3 _24463 = (_3903._m1[_1384._m0[_24036]]._m1.xyz * _3903._m1[_1384._m0[_24036]]._m1.w) * _366._m13;
                                float3 _24476 = powr(fast::max(mix(float3(dot(_24463, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24463, float3(_366._m14)) * _24342, float3(0.0)), float3(2.2000000476837158203125));
                                float _35125;
                                do
                                {
                                    if (_3903._m1[_1384._m0[_24036]]._m2.x < 0.0)
                                    {
                                        _35125 = 1.0;
                                        break;
                                    }
                                    float2 _24539 = float2(int2(_3087.get_width(), _3087.get_height()));
                                    float2 _24546 = _3903._m1[_1384._m0[_24036]]._m2 / _24539;
                                    float3 _24556 = _4644._m0 - _3903._m1[_1384._m0[_24036]]._m0.xyz;
                                    float _24568 = ((_3903._m1[_1384._m0[_24036]]._m0.w * 3.0) * (length(_24556) / _3903._m1[_1384._m0[_24036]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _24590 = (_4644._m0 + ((_4644._m1 * _24568) * (1.0 - fast::max(dot(_4644._m1, fast::normalize(-_24556)), 0.0)))) - _3903._m1[_1384._m0[_24036]]._m0.xyz;
                                    float _24596 = length(_24590) / _3903._m1[_1384._m0[_24036]]._m0.w;
                                    float3 _24727 = abs(_24590);
                                    float _24729 = _24727.x;
                                    float _24731 = _24727.y;
                                    bool _24732 = _24729 >= _24731;
                                    bool _24740;
                                    if (_24732)
                                    {
                                        _24740 = _24729 >= _24727.z;
                                    }
                                    else
                                    {
                                        _24740 = _24732;
                                    }
                                    int _35070;
                                    if (_24740)
                                    {
                                        _35070 = (_24590.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _24766 = _24731 >= _24729;
                                        bool _24774;
                                        if (_24766)
                                        {
                                            _24774 = _24731 >= _24727.z;
                                        }
                                        else
                                        {
                                            _24774 = _24766;
                                        }
                                        int _35072;
                                        if (_24774)
                                        {
                                            _35072 = (_24590.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35072 = (_24590.z > 0.0) ? 4 : 5;
                                        }
                                        _35070 = _35072;
                                    }
                                    float3 _35075;
                                    float3 _35080;
                                    if (_35070 == 0)
                                    {
                                        _35080 = float3(0.0, -1.0, 0.0);
                                        _35075 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35076;
                                        float3 _35081;
                                        if (_35070 == 1)
                                        {
                                            _35081 = float3(0.0, -1.0, 0.0);
                                            _35076 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35077;
                                            float3 _35082;
                                            if (_35070 == 2)
                                            {
                                                _35082 = float3(0.0, 0.0, 1.0);
                                                _35077 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _24838 = _35070 == 3;
                                                float3 _35078;
                                                if (_24838)
                                                {
                                                    _35078 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35078 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35070 == 4));
                                                }
                                                _35082 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_24838));
                                                _35077 = _35078;
                                            }
                                            _35081 = _35082;
                                            _35076 = _35077;
                                        }
                                        _35080 = _35081;
                                        _35075 = _35076;
                                    }
                                    float2 _24608 = float2(0.5) / _24539;
                                    float2 _24611 = _24546 + _24608;
                                    float2 _24617 = (_24546 + float2(0.03125)) - _24608;
                                    float _24624 = _24342 * fast::clamp(1.0 - (_4901 * 0.00048828125), 0.0, 1.0);
                                    int _35085;
                                    if (_24624 > 0.300000011920928955078125)
                                    {
                                        _35085 = 1;
                                    }
                                    else
                                    {
                                        _35085 = (_24624 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _24637 = max(1, (_366._m18 / _35085));
                                    float _35087;
                                    _35087 = 0.0;
                                    float _24711;
                                    for (int _35086 = 0; _35086 < _24637; _35087 = _24711, _35086++)
                                    {
                                        float3 _24683 = _24590 + (((_35075 * ((_23723 * _3352[_35086].x) - (_23721 * _3352[_35086].y))) - (_35080 * ((_23721 * _3352[_35086].x) + (_23723 * _3352[_35086].y)))) * _24568);
                                        float3 _24855 = abs(_24683);
                                        float _24857 = _24855.x;
                                        float _24859 = _24855.y;
                                        bool _24860 = _24857 >= _24859;
                                        bool _24868;
                                        if (_24860)
                                        {
                                            _24868 = _24857 >= _24855.z;
                                        }
                                        else
                                        {
                                            _24868 = _24860;
                                        }
                                        float _35088;
                                        float _35093;
                                        float _35098;
                                        int _35103;
                                        if (_24868)
                                        {
                                            bool _24874 = _24683.x > 0.0;
                                            float _35089;
                                            if (_24874)
                                            {
                                                _35089 = -_24683.z;
                                            }
                                            else
                                            {
                                                _35089 = _24683.z;
                                            }
                                            _35103 = _24874 ? 0 : 1;
                                            _35098 = _24857;
                                            _35093 = -_24683.y;
                                            _35088 = _35089;
                                        }
                                        else
                                        {
                                            bool _24894 = _24859 >= _24857;
                                            bool _24902;
                                            if (_24894)
                                            {
                                                _24902 = _24859 >= _24855.z;
                                            }
                                            else
                                            {
                                                _24902 = _24894;
                                            }
                                            float _35090;
                                            float _35095;
                                            float _35100;
                                            int _35105;
                                            if (_24902)
                                            {
                                                bool _24908 = _24683.y > 0.0;
                                                float _35096;
                                                if (_24908)
                                                {
                                                    _35096 = _24683.z;
                                                }
                                                else
                                                {
                                                    _35096 = -_24683.z;
                                                }
                                                _35105 = _24908 ? 2 : 3;
                                                _35100 = _24859;
                                                _35095 = _35096;
                                                _35090 = _24683.x;
                                            }
                                            else
                                            {
                                                bool _24926 = _24683.z > 0.0;
                                                float _35092;
                                                if (_24926)
                                                {
                                                    _35092 = _24683.x;
                                                }
                                                else
                                                {
                                                    _35092 = -_24683.x;
                                                }
                                                _35105 = _24926 ? 4 : 5;
                                                _35100 = _24855.z;
                                                _35095 = -_24683.y;
                                                _35090 = _35092;
                                            }
                                            _35103 = _35105;
                                            _35098 = _35100;
                                            _35093 = _35095;
                                            _35088 = _35090;
                                        }
                                        float2 _24951 = (float2(_35088, _35093) / float2(2.0 * _35098)) + float2(0.5);
                                        _24951.y = 1.0 - _24951.y;
                                        float3 _24707 = float3(fast::clamp(_24546 + (_24951 * float2(0.03125)), _24611, _24617), _24596);
                                        float _35108;
                                        do
                                        {
                                            if (_35103 == 0)
                                            {
                                                _35108 = _3087.sample_compare(_3087Smplr, _24707.xy, _24596);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35103 == 1)
                                                {
                                                    _35108 = _3098.sample_compare(_3098Smplr, _24707.xy, _24596);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35103 == 2)
                                                    {
                                                        _35108 = _3109.sample_compare(_3109Smplr, _24707.xy, _24596);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35103 == 3)
                                                        {
                                                            _35108 = _3120.sample_compare(_3120Smplr, _24707.xy, _24596);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35103 == 4)
                                                            {
                                                                _35108 = _3131.sample_compare(_3131Smplr, _24707.xy, _24596);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35108 = _3138.sample_compare(_3138Smplr, _24707.xy, _24596);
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
                                        _24711 = _35087 + _35108;
                                    }
                                    _35125 = _35087 / float(_24637);
                                    break;
                                } while(false);
                                if (_35125 <= 0.0)
                                {
                                    _35252 = _34512;
                                    _35251 = _34509;
                                    break;
                                }
                                bool _24404 = !_24367;
                                bool _24410;
                                if (_24404)
                                {
                                    _24410 = _366._m19 != 0;
                                }
                                else
                                {
                                    _24410 = _24404;
                                }
                                float _35238;
                                if (_24410)
                                {
                                    float _35205;
                                    do
                                    {
                                        float3 _25045 = fast::normalize(float3(dot(_24356, _4644._m4), dot(_24356, _4644._m5), dot(_24356, _4644._m3)));
                                        float2 _25058 = ((_25045.xy / float2(fast::max(_25045.z, 0.100000001490116119384765625))) * _5455) * _5455;
                                        float _25064 = length(_25058) / exp2(_4906.y);
                                        float _25166 = fast::clamp((_25064 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25166 <= 0.0)
                                        {
                                            _35205 = 1.0;
                                            break;
                                        }
                                        float3 _25173 = float3(_34214, 1.0);
                                        float4 _25175 = _1015.sample(_1015Smplr, _25173.xy, uint(rint(_25173.z)), level(_4906.y));
                                        float _25176 = _25175.w;
                                        float _25077 = 1.0 - _25176;
                                        float _25080 = _25166 * _25077;
                                        float _25097 = fast::clamp(ceil(((_25064 * _25080) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                        float3 _25114 = float3((_25058 * _25080) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _25077) / float3(_25097);
                                        float _35200;
                                        float3 _35203;
                                        _35203 = float3(_34214, _25176);
                                        _35200 = 0.0;
                                        int _35199 = 0;
                                        for (;;)
                                        {
                                            bool _25126 = _35199 < int(_25097);
                                            bool _25132;
                                            if (_25126)
                                            {
                                                _25132 = (_35200 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25132 = _25126;
                                            }
                                            if (_25132)
                                            {
                                                float3 _25136 = _35203 + _25114;
                                                float3 _25183 = float3(_25136.xy, 1.0);
                                                _35203 = _25136;
                                                _35200 = fast::max(_35200, _1015.sample(_1015Smplr, _25183.xy, uint(rint(_25183.z)), level(_4906.y)).w - _25136.z);
                                                _35199++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35205 = fast::clamp(1.0 - (_35200 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _24417 = _35125 * _35205;
                                    if (_24417 <= 0.0)
                                    {
                                        _35252 = _34512;
                                        _35251 = _34509;
                                        break;
                                    }
                                    _35238 = _24417;
                                }
                                else
                                {
                                    _35238 = _35125;
                                }
                                _35252 = _34512 + ((_24476 * _35067) * _35238);
                                _35251 = _34509 + (((_24476 * _35238) * _33870.xyz) * powr(fast::max(0.0, dot(fast::normalize(_24356 + _4897), _34494)), _34493.w));
                                break;
                            } while(false);
                        }
                        _34511 = _34512;
                        _34508 = _34509;
                    }
                    else
                    {
                        _34511 = float3(0.0);
                        _34508 = float3(0.0);
                    }
                    float3 _34507;
                    float3 _34510;
                    _34510 = _34511;
                    _34507 = _34508;
                    spvUnsafeArray<uint4, 4> _24004;
                    float3 _36151;
                    float3 _36152;
                    for (int _34498 = 0; _34498 < _3933._m0; _34510 = _36152, _34507 = _36151, _34498++)
                    {
                        _24004[0] = _3940._m1[0u];
                        _24004[1] = _3940._m1[1u];
                        _24004[2] = _3940._m1[2u];
                        _24004[3] = _3940._m1[3u];
                        if ((_24004[_34498 >> 7][(_34498 >> 5) & 3] & (1u << uint(_34498 & 31))) != 0u)
                        {
                            float3 _35034;
                            float3 _35035;
                            do
                            {
                                float3 _25259 = _3933._m1[_34498]._m0.xyz - _4644._m0;
                                float _25268 = fast::clamp(1.0 - (length(_25259) / _3933._m1[_34498]._m0.w), 0.0, 1.0);
                                if (_25268 <= 0.0)
                                {
                                    _35035 = _34510;
                                    _35034 = _34507;
                                    break;
                                }
                                float3 _25282 = fast::normalize(_366._m2 * float4(_25259, 0.0)).xyz;
                                bool _25293 = _1039._m14 != 0;
                                float _25297 = dot(_25282, _34494);
                                float _34850;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || _25293)
                                {
                                    _34850 = abs(_25297);
                                }
                                else
                                {
                                    _34850 = fast::max(0.0, _25297);
                                }
                                if ((_25268 * _34850) <= 0.0)
                                {
                                    _35035 = _34510;
                                    _35034 = _34507;
                                    break;
                                }
                                float3 _25389 = (_3933._m1[_34498]._m1.xyz * _3933._m1[_34498]._m1.w) * _366._m13;
                                float3 _25402 = powr(fast::max(mix(float3(dot(_25389, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25389, float3(_366._m14)) * _25268, float3(0.0)), float3(2.2000000476837158203125));
                                float _34908;
                                do
                                {
                                    if (_3933._m1[_34498]._m2.x < 0.0)
                                    {
                                        _34908 = 1.0;
                                        break;
                                    }
                                    float2 _25465 = float2(int2(_3087.get_width(), _3087.get_height()));
                                    float2 _25472 = _3933._m1[_34498]._m2 / _25465;
                                    float3 _25482 = _4644._m0 - _3933._m1[_34498]._m0.xyz;
                                    float _25494 = ((_3933._m1[_34498]._m0.w * 3.0) * (length(_25482) / _3933._m1[_34498]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25516 = (_4644._m0 + ((_4644._m1 * _25494) * (1.0 - fast::max(dot(_4644._m1, fast::normalize(-_25482)), 0.0)))) - _3933._m1[_34498]._m0.xyz;
                                    float _25522 = length(_25516) / _3933._m1[_34498]._m0.w;
                                    float3 _25653 = abs(_25516);
                                    float _25655 = _25653.x;
                                    float _25657 = _25653.y;
                                    bool _25658 = _25655 >= _25657;
                                    bool _25666;
                                    if (_25658)
                                    {
                                        _25666 = _25655 >= _25653.z;
                                    }
                                    else
                                    {
                                        _25666 = _25658;
                                    }
                                    int _34853;
                                    if (_25666)
                                    {
                                        _34853 = (_25516.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25692 = _25657 >= _25655;
                                        bool _25700;
                                        if (_25692)
                                        {
                                            _25700 = _25657 >= _25653.z;
                                        }
                                        else
                                        {
                                            _25700 = _25692;
                                        }
                                        int _34855;
                                        if (_25700)
                                        {
                                            _34855 = (_25516.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _34855 = (_25516.z > 0.0) ? 4 : 5;
                                        }
                                        _34853 = _34855;
                                    }
                                    float3 _34858;
                                    float3 _34863;
                                    if (_34853 == 0)
                                    {
                                        _34863 = float3(0.0, -1.0, 0.0);
                                        _34858 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _34859;
                                        float3 _34864;
                                        if (_34853 == 1)
                                        {
                                            _34864 = float3(0.0, -1.0, 0.0);
                                            _34859 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _34860;
                                            float3 _34865;
                                            if (_34853 == 2)
                                            {
                                                _34865 = float3(0.0, 0.0, 1.0);
                                                _34860 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25764 = _34853 == 3;
                                                float3 _34861;
                                                if (_25764)
                                                {
                                                    _34861 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _34861 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_34853 == 4));
                                                }
                                                _34865 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25764));
                                                _34860 = _34861;
                                            }
                                            _34864 = _34865;
                                            _34859 = _34860;
                                        }
                                        _34863 = _34864;
                                        _34858 = _34859;
                                    }
                                    float2 _25534 = float2(0.5) / _25465;
                                    float2 _25537 = _25472 + _25534;
                                    float2 _25543 = (_25472 + float2(0.03125)) - _25534;
                                    float _25550 = _25268 * fast::clamp(1.0 - (_4901 * 0.00048828125), 0.0, 1.0);
                                    int _34868;
                                    if (_25550 > 0.300000011920928955078125)
                                    {
                                        _34868 = 1;
                                    }
                                    else
                                    {
                                        _34868 = (_25550 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25563 = max(1, (_366._m18 / _34868));
                                    float _34870;
                                    _34870 = 0.0;
                                    float _25637;
                                    for (int _34869 = 0; _34869 < _25563; _34870 = _25637, _34869++)
                                    {
                                        float3 _25609 = _25516 + (((_34858 * ((_23723 * _3352[_34869].x) - (_23721 * _3352[_34869].y))) - (_34863 * ((_23721 * _3352[_34869].x) + (_23723 * _3352[_34869].y)))) * _25494);
                                        float3 _25781 = abs(_25609);
                                        float _25783 = _25781.x;
                                        float _25785 = _25781.y;
                                        bool _25786 = _25783 >= _25785;
                                        bool _25794;
                                        if (_25786)
                                        {
                                            _25794 = _25783 >= _25781.z;
                                        }
                                        else
                                        {
                                            _25794 = _25786;
                                        }
                                        float _34871;
                                        float _34876;
                                        float _34881;
                                        int _34886;
                                        if (_25794)
                                        {
                                            bool _25800 = _25609.x > 0.0;
                                            float _34872;
                                            if (_25800)
                                            {
                                                _34872 = -_25609.z;
                                            }
                                            else
                                            {
                                                _34872 = _25609.z;
                                            }
                                            _34886 = _25800 ? 0 : 1;
                                            _34881 = _25783;
                                            _34876 = -_25609.y;
                                            _34871 = _34872;
                                        }
                                        else
                                        {
                                            bool _25820 = _25785 >= _25783;
                                            bool _25828;
                                            if (_25820)
                                            {
                                                _25828 = _25785 >= _25781.z;
                                            }
                                            else
                                            {
                                                _25828 = _25820;
                                            }
                                            float _34873;
                                            float _34878;
                                            float _34883;
                                            int _34888;
                                            if (_25828)
                                            {
                                                bool _25834 = _25609.y > 0.0;
                                                float _34879;
                                                if (_25834)
                                                {
                                                    _34879 = _25609.z;
                                                }
                                                else
                                                {
                                                    _34879 = -_25609.z;
                                                }
                                                _34888 = _25834 ? 2 : 3;
                                                _34883 = _25785;
                                                _34878 = _34879;
                                                _34873 = _25609.x;
                                            }
                                            else
                                            {
                                                bool _25852 = _25609.z > 0.0;
                                                float _34875;
                                                if (_25852)
                                                {
                                                    _34875 = _25609.x;
                                                }
                                                else
                                                {
                                                    _34875 = -_25609.x;
                                                }
                                                _34888 = _25852 ? 4 : 5;
                                                _34883 = _25781.z;
                                                _34878 = -_25609.y;
                                                _34873 = _34875;
                                            }
                                            _34886 = _34888;
                                            _34881 = _34883;
                                            _34876 = _34878;
                                            _34871 = _34873;
                                        }
                                        float2 _25877 = (float2(_34871, _34876) / float2(2.0 * _34881)) + float2(0.5);
                                        _25877.y = 1.0 - _25877.y;
                                        float3 _25633 = float3(fast::clamp(_25472 + (_25877 * float2(0.03125)), _25537, _25543), _25522);
                                        float _34891;
                                        do
                                        {
                                            if (_34886 == 0)
                                            {
                                                _34891 = _3087.sample_compare(_3087Smplr, _25633.xy, _25522);
                                                break;
                                            }
                                            else
                                            {
                                                if (_34886 == 1)
                                                {
                                                    _34891 = _3098.sample_compare(_3098Smplr, _25633.xy, _25522);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_34886 == 2)
                                                    {
                                                        _34891 = _3109.sample_compare(_3109Smplr, _25633.xy, _25522);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_34886 == 3)
                                                        {
                                                            _34891 = _3120.sample_compare(_3120Smplr, _25633.xy, _25522);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_34886 == 4)
                                                            {
                                                                _34891 = _3131.sample_compare(_3131Smplr, _25633.xy, _25522);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _34891 = _3138.sample_compare(_3138Smplr, _25633.xy, _25522);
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
                                        _25637 = _34870 + _34891;
                                    }
                                    _34908 = _34870 / float(_25563);
                                    break;
                                } while(false);
                                if (_34908 <= 0.0)
                                {
                                    _35035 = _34510;
                                    _35034 = _34507;
                                    break;
                                }
                                bool _25330 = !_25293;
                                bool _25336;
                                if (_25330)
                                {
                                    _25336 = _366._m19 != 0;
                                }
                                else
                                {
                                    _25336 = _25330;
                                }
                                float _35021;
                                if (_25336)
                                {
                                    float _34988;
                                    do
                                    {
                                        float3 _25971 = fast::normalize(float3(dot(_25282, _4644._m4), dot(_25282, _4644._m5), dot(_25282, _4644._m3)));
                                        float2 _25984 = ((_25971.xy / float2(fast::max(_25971.z, 0.100000001490116119384765625))) * _5455) * _5455;
                                        float _25990 = length(_25984) / exp2(_4906.y);
                                        float _26092 = fast::clamp((_25990 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26092 <= 0.0)
                                        {
                                            _34988 = 1.0;
                                            break;
                                        }
                                        float3 _26099 = float3(_34214, 1.0);
                                        float4 _26101 = _1015.sample(_1015Smplr, _26099.xy, uint(rint(_26099.z)), level(_4906.y));
                                        float _26102 = _26101.w;
                                        float _26003 = 1.0 - _26102;
                                        float _26006 = _26092 * _26003;
                                        float _26023 = fast::clamp(ceil(((_25990 * _26006) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                        float3 _26040 = float3((_25984 * _26006) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _26003) / float3(_26023);
                                        float _34983;
                                        float3 _34986;
                                        _34986 = float3(_34214, _26102);
                                        _34983 = 0.0;
                                        int _34982 = 0;
                                        for (;;)
                                        {
                                            bool _26052 = _34982 < int(_26023);
                                            bool _26058;
                                            if (_26052)
                                            {
                                                _26058 = (_34983 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26058 = _26052;
                                            }
                                            if (_26058)
                                            {
                                                float3 _26062 = _34986 + _26040;
                                                float3 _26109 = float3(_26062.xy, 1.0);
                                                _34986 = _26062;
                                                _34983 = fast::max(_34983, _1015.sample(_1015Smplr, _26109.xy, uint(rint(_26109.z)), level(_4906.y)).w - _26062.z);
                                                _34982++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _34988 = fast::clamp(1.0 - (_34983 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25343 = _34908 * _34988;
                                    if (_25343 <= 0.0)
                                    {
                                        _35035 = _34510;
                                        _35034 = _34507;
                                        break;
                                    }
                                    _35021 = _25343;
                                }
                                else
                                {
                                    _35021 = _34908;
                                }
                                _35035 = _34510 + ((_25402 * _34850) * _35021);
                                _35034 = _34507 + (((_25402 * _35021) * _33870.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25282 + _4897), _34494)), _34493.w));
                                break;
                            } while(false);
                            _36152 = _35035;
                            _36151 = _35034;
                        }
                        else
                        {
                            _36152 = _34510;
                            _36151 = _34507;
                        }
                    }
                    float3 _34561;
                    do
                    {
                        float4 _26232 = _1441.sample(_1441Smplr, _4644._m7);
                        float3 _26240 = ((_26232.xyz * 2.0) - float3(1.0)) * _366._m15;
                        float _26158 = length(_26240);
                        if (_26158 == 0.0)
                        {
                            _34561 = _34510;
                            break;
                        }
                        float _26184 = _26158 * ((dot(_4644._m3, fast::normalize(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz) * _26240)) < (-0.25)) ? 0.25 : 1.0);
                        if (_26184 == 0.0)
                        {
                            _34561 = _34510;
                            break;
                        }
                        float3 _26200 = (_4644._m0 * 0.0500000007450580596923828125) + float3(float(_366._m11) * 0.0005000000237487256526947021484375);
                        float3 _26255 = floor(_26200);
                        float3 _26258 = _26200 - _26255;
                        float3 _26266 = (_26258 * _26258) * (float3(3.0) - (_26258 * 2.0));
                        float3 _26340 = fract(_26255 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26349 = _26340 + float3(dot(_26340, _26340.yxz + float3(19.1900005340576171875)));
                        float _26351 = _26349.x;
                        float _26353 = _26349.y;
                        float _26356 = _26349.z;
                        float3 _26383 = fract((_26255 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26392 = _26383 + float3(dot(_26383, _26383.yxz + float3(19.1900005340576171875)));
                        float _26394 = _26392.x;
                        float _26396 = _26392.y;
                        float _26399 = _26392.z;
                        float _26280 = _26266.x;
                        float3 _26426 = fract((_26255 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26435 = _26426 + float3(dot(_26426, _26426.yxz + float3(19.1900005340576171875)));
                        float _26437 = _26435.x;
                        float _26439 = _26435.y;
                        float _26442 = _26435.z;
                        float3 _26469 = fract((_26255 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26478 = _26469 + float3(dot(_26469, _26469.yxz + float3(19.1900005340576171875)));
                        float _26480 = _26478.x;
                        float _26482 = _26478.y;
                        float _26485 = _26478.z;
                        float _26298 = _26266.z;
                        float3 _26512 = fract((_26255 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26521 = _26512 + float3(dot(_26512, _26512.yxz + float3(19.1900005340576171875)));
                        float _26523 = _26521.x;
                        float _26525 = _26521.y;
                        float _26528 = _26521.z;
                        float3 _26555 = fract((_26255 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26564 = _26555 + float3(dot(_26555, _26555.yxz + float3(19.1900005340576171875)));
                        float _26566 = _26564.x;
                        float _26568 = _26564.y;
                        float _26571 = _26564.z;
                        float3 _26598 = fract((_26255 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26607 = _26598 + float3(dot(_26598, _26598.yxz + float3(19.1900005340576171875)));
                        float _26609 = _26607.x;
                        float _26611 = _26607.y;
                        float _26614 = _26607.z;
                        float3 _26641 = fract((_26255 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26650 = _26641 + float3(dot(_26641, _26641.yxz + float3(19.1900005340576171875)));
                        float _26652 = _26650.x;
                        float _26654 = _26650.y;
                        float _26657 = _26650.z;
                        float _26335 = mix(mix(mix(dot(_26258, float3(-1.0) + (fract(float3((_26351 + _26353) * _26356, (_26351 + _26356) * _26353, (_26353 + _26356) * _26351)) * 2.0)), dot(_26258 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_26394 + _26396) * _26399, (_26394 + _26399) * _26396, (_26396 + _26399) * _26394)) * 2.0)), _26280), mix(dot(_26258 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_26437 + _26439) * _26442, (_26437 + _26442) * _26439, (_26439 + _26442) * _26437)) * 2.0)), dot(_26258 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_26480 + _26482) * _26485, (_26480 + _26485) * _26482, (_26482 + _26485) * _26480)) * 2.0)), _26280), _26298), mix(mix(dot(_26258 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_26523 + _26525) * _26528, (_26523 + _26528) * _26525, (_26525 + _26528) * _26523)) * 2.0)), dot(_26258 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_26566 + _26568) * _26571, (_26566 + _26571) * _26568, (_26568 + _26571) * _26566)) * 2.0)), _26280), mix(dot(_26258 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_26609 + _26611) * _26614, (_26609 + _26614) * _26611, (_26611 + _26614) * _26609)) * 2.0)), dot(_26258 - float3(1.0), float3(-1.0) + (fract(float3((_26652 + _26654) * _26657, (_26652 + _26657) * _26654, (_26654 + _26657) * _26652)) * 2.0)), _26280), _26298), _26266.y);
                        _34561 = _34510 + fast::max(float3(0.0), ((_24160 + _34510) * _26184) * fast::clamp(powr(1.019999980926513671875 - abs(_26335), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _26707 = (_1039._m7 & 112) != int(0u);
                    bool _26711 = (_1039._m7 & 8) != int(0u);
                    bool _26714 = _1039._m14 != 0;
                    float _26852 = 1.0 - fast::clamp(_23707 * 0.001953125, 0.0, 1.0);
                    float3 _34563;
                    float3 _34564;
                    _34564 = _34561;
                    _34563 = _34507;
                    float3 _36165;
                    float3 _36166;
                    float _36321;
                    float _34711;
                    for (int _34562 = 0; _34562 < _366._m27; _34711 = _36321, _34564 = _36166, _34563 = _36165, _34562++)
                    {
                        float3 _26736 = fast::normalize(_366._m2 * float4(_366._m29[_34562]._m0.xyz, 0.0)).xyz;
                        float _26740 = dot(_26736, _34494);
                        float _34679;
                        if ((_26707 || _26711) || _26714)
                        {
                            _34679 = abs(_26740);
                        }
                        else
                        {
                            _34679 = fast::max(0.0, _26740);
                        }
                        if (_34679 <= 0.0)
                        {
                            _36321 = _34711;
                            _36166 = _34564;
                            _36165 = _34563;
                            continue;
                        }
                        float _34742;
                        if (_366._m29[_34562]._m5 > 0.0)
                        {
                            float _26896 = mix(1.0, _2531.sample(_2531Smplr, (((_4644._m0.xy + (_366._m41.xy * (_366._m41.z - _4644._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_34562]._m5 * fast::clamp(1.0 - ((_4644._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                            if (_26896 <= 0.0)
                            {
                                _36321 = _34711;
                                _36166 = _34564;
                                _36165 = _34563;
                                continue;
                            }
                            _34742 = _26896;
                        }
                        else
                        {
                            _34742 = 1.0;
                        }
                        float _34706;
                        do
                        {
                            if (_366._m29[_34562]._m3 == 0)
                            {
                                _34706 = 1.0;
                                break;
                            }
                            float2 _26948 = float2(1.0) / float2(int3(_2647.get_width(), _2647.get_height(), _2647.get_array_size()).xy);
                            bool _34698;
                            float _34707;
                            int _34682 = 0;
                            for (;;)
                            {
                                if (_34682 < _366._m29[_34562]._m3)
                                {
                                    int _27031 = _34682 / 4;
                                    int _27033 = spvSMod(_34682, 4);
                                    float4 _27049 = _366._m29[_34562]._m7[_34682] * float4(_4644._m0 + (_24106 * _366._m29[_34562]._m2[_27031][_27033]), 1.0);
                                    float _27052 = _27049.x * 0.5;
                                    float _27053 = _27052 + 0.5;
                                    float _27056 = _27049.y * 0.5;
                                    float _27057 = 0.5 - _27056;
                                    float _27059 = _27049.z;
                                    float3 _27060 = float3(_27053, _27057, _27059);
                                    float _27076 = _26948.x * 2.0;
                                    float _27077 = fast::min(fast::min(_27053, _27057), fast::min(0.5 - _27052, _27056 + 0.5)) - _27076;
                                    if ((isunordered(_27077, 0.0) || _27077 < 0.0))
                                    {
                                        _34682++;
                                        continue;
                                    }
                                    float _27125 = float(_366._m29[_34562]._m4 + _34682);
                                    int _34683;
                                    float _34684;
                                    _34684 = 0.0;
                                    _34683 = -1;
                                    float _34705;
                                    for (; _34683 <= 1; _34684 = _34705, _34683++)
                                    {
                                        _34705 = _34684;
                                        for (int _34703 = -1; _34703 <= 1; )
                                        {
                                            float4 _27152 = float4(_27060.xy + (float2(float(_34683), float(_34703)) * _26948), _27125, _27059);
                                            _34705 += _2647.sample_compare(_2647Smplr, _27152.xy, uint(rint(_27152.z)), _27059);
                                            _34703++;
                                            continue;
                                        }
                                    }
                                    float _27166 = _34684 * 0.111111111938953399658203125;
                                    int _27097 = _34682 + 1;
                                    bool _27103 = _366._m29[_34562]._m6 > 0.0;
                                    float _34685;
                                    if ((_27097 == _366._m29[_34562]._m3) && _27103)
                                    {
                                        _34685 = mix(1.0, _27166, fast::clamp(_27077 / _366._m29[_34562]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _34685 = _27166;
                                    }
                                    float _26973 = _27077 * 10.0;
                                    bool _26975 = _26973 < 1.0;
                                    bool _26982;
                                    if (_26975)
                                    {
                                        _26982 = _27097 < _366._m29[_34562]._m3;
                                    }
                                    else
                                    {
                                        _26982 = _26975;
                                    }
                                    float _34695;
                                    if (_26982)
                                    {
                                        float4 _27191 = _366._m29[_34562]._m7[_27097] * float4(_4644._m0 + (_24106 * _366._m29[_34562]._m2[_27097 / 4][spvSMod(_27097, 4)]), 1.0);
                                        float _27194 = _27191.x * 0.5;
                                        float _27195 = _27194 + 0.5;
                                        float _27198 = _27191.y * 0.5;
                                        float _27199 = 0.5 - _27198;
                                        float _27201 = _27191.z;
                                        float3 _27202 = float3(_27195, _27199, _27201);
                                        float _27219 = fast::min(fast::min(_27195, _27199), fast::min(0.5 - _27194, _27198 + 0.5)) - _27076;
                                        float _34696;
                                        if (_27219 >= 0.0)
                                        {
                                            float _27267 = float(_366._m29[_34562]._m4 + _27097);
                                            int _34690;
                                            float _34691;
                                            _34691 = 0.0;
                                            _34690 = -1;
                                            float _34702;
                                            for (; _34690 <= 1; _34691 = _34702, _34690++)
                                            {
                                                _34702 = _34691;
                                                for (int _34700 = -1; _34700 <= 1; )
                                                {
                                                    float4 _27294 = float4(_27202.xy + (float2(float(_34690), float(_34700)) * _26948), _27267, _27201);
                                                    _34702 += _2647.sample_compare(_2647Smplr, _27294.xy, uint(rint(_27294.z)), _27201);
                                                    _34700++;
                                                    continue;
                                                }
                                            }
                                            float _27308 = _34691 * 0.111111111938953399658203125;
                                            float _34692;
                                            if (((_34682 + 2) == _366._m29[_34562]._m3) && _27103)
                                            {
                                                _34692 = mix(1.0, _27308, fast::clamp(_27219 / _366._m29[_34562]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _34692 = _27308;
                                            }
                                            _34696 = mix(_34692, _34685, _26973);
                                        }
                                        else
                                        {
                                            float _34697;
                                            if (_27103)
                                            {
                                                _34697 = mix(1.0, _34685, _26973);
                                            }
                                            else
                                            {
                                                _34697 = _34685;
                                            }
                                            _34696 = _34697;
                                        }
                                        _34695 = _34696;
                                    }
                                    else
                                    {
                                        _34695 = _34685;
                                    }
                                    _34707 = _34695;
                                    _34698 = true;
                                    break;
                                }
                                else
                                {
                                    _34707 = _34711;
                                    _34698 = false;
                                    break;
                                }
                            }
                            if (_34698)
                            {
                                _34706 = _34707;
                                break;
                            }
                            _34706 = 1.0;
                            break;
                        } while(false);
                        float _26782 = _34742 * _34706;
                        if (_26782 <= 0.0)
                        {
                            _36321 = _34706;
                            _36166 = _34564;
                            _36165 = _34563;
                            continue;
                        }
                        bool _26788 = !_26714;
                        bool _26794;
                        if (_26788)
                        {
                            _26794 = _366._m19 != 0;
                        }
                        else
                        {
                            _26794 = _26788;
                        }
                        bool _26800;
                        if (_26794)
                        {
                            _26800 = _5455 != 0.0;
                        }
                        else
                        {
                            _26800 = _26794;
                        }
                        float _34840;
                        if (_26800 && (_26852 > 0.0))
                        {
                            float _34795;
                            do
                            {
                                float3 _27346 = fast::normalize(float3(dot(_26736, _4644._m4), dot(_26736, _4644._m5), dot(_26736, _4644._m3)));
                                float2 _27359 = ((_27346.xy / float2(fast::max(_27346.z, 0.100000001490116119384765625))) * _5455) * _5455;
                                float _27365 = length(_27359) / exp2(_4906.y);
                                float _27467 = fast::clamp((_27365 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_27467 <= 0.0)
                                {
                                    _34795 = 1.0;
                                    break;
                                }
                                float3 _27474 = float3(_34214, 1.0);
                                float4 _27476 = _1015.sample(_1015Smplr, _27474.xy, uint(rint(_27474.z)), level(_4906.y));
                                float _27477 = _27476.w;
                                float _27378 = 1.0 - _27477;
                                float _27381 = _27467 * _27378;
                                float _27398 = fast::clamp(ceil(((_27365 * _27381) * 2.0) * _366._m21), 1.0, 16.0 * _366._m21);
                                float3 _27415 = float3((_27359 * _27381) * (float2(1.0) / float2(int3(_1015.get_width(), _1015.get_height(), _1015.get_array_size()).xy)), _27378) / float3(_27398);
                                float _34790;
                                float3 _34793;
                                _34793 = float3(_34214, _27477);
                                _34790 = 0.0;
                                int _34789 = 0;
                                for (;;)
                                {
                                    bool _27427 = _34789 < int(_27398);
                                    bool _27433;
                                    if (_27427)
                                    {
                                        _27433 = (_34790 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _27433 = _27427;
                                    }
                                    if (_27433)
                                    {
                                        float3 _27437 = _34793 + _27415;
                                        float3 _27484 = float3(_27437.xy, 1.0);
                                        _34793 = _27437;
                                        _34790 = fast::max(_34790, _1015.sample(_1015Smplr, _27484.xy, uint(rint(_27484.z)), level(_4906.y)).w - _27437.z);
                                        _34789++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _34795 = fast::clamp(1.0 - (_34790 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _26812 = _26782 * mix(1.0, _34795, _26852);
                            if (_26812 <= 0.0)
                            {
                                _36321 = _34706;
                                _36166 = _34564;
                                _36165 = _34563;
                                continue;
                            }
                            _34840 = _26812;
                        }
                        else
                        {
                            _34840 = _26782;
                        }
                        float3 _27507 = (_366._m29[_34562]._m1.xyz * _366._m29[_34562]._m1.w) * _366._m13;
                        float3 _27520 = powr(fast::max(mix(float3(dot(_27507, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27507, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _36321 = _34706;
                        _36166 = _34564 + ((_27520 * _34679) * _34840);
                        _36165 = _34563 + (((_27520 * _34840) * _33870.xyz) * powr(fast::max(0.0, dot(fast::normalize(_26736 + _4897), _34494)), _34493.w));
                    }
                    _34571 = _34563;
                    _34566 = _34564;
                    _34565 = _24160;
                }
                else
                {
                    _34571 = float3(0.0);
                    _34566 = float3(0.0);
                    _34565 = float3(0.0);
                }
                float3 _34580;
                float3 _34581;
                float3 _34582;
                if (_23709 > 0.0)
                {
                    float3 _23747 = float3(_23709);
                    bool _27572;
                    if (_4836)
                    {
                        _27572 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _27572 = _4836;
                    }
                    float3 _27575 = fast::normalize(_4644._m1);
                    float3 _34568;
                    _34568 = float3(0.0);
                    float3 _36167;
                    for (int _34567 = 0; _34567 < _366._m27; _34568 = _36167, _34567++)
                    {
                        float _27588 = dot(_366._m29[_34567]._m0.xyz, _27575);
                        float _34657;
                        if (_27572)
                        {
                            _34657 = fast::max(0.0, _27588);
                        }
                        else
                        {
                            _34657 = abs(_27588);
                        }
                        if (_34657 <= 0.0)
                        {
                            _36167 = _34568;
                            continue;
                        }
                        float _34659;
                        if (_366._m29[_34567]._m5 > 0.0)
                        {
                            _34659 = mix(1.0, _2531.sample(_2531Smplr, (((_4644._m0.xy + (_366._m41.xy * (_366._m41.z - _4644._m0.z))) - _366._m40.xy) * _366._m40.zw), level(0.0)).x, _366._m29[_34567]._m5 * fast::clamp(1.0 - ((_4644._m0.z - _366._m41.z) * _366._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _34659 = 1.0;
                        }
                        float _34672;
                        if (_34659 > 0.0)
                        {
                            float _34662;
                            do
                            {
                                int _27704 = _366._m29[_34567]._m3 - 1;
                                if (_27704 < 0)
                                {
                                    _34662 = 1.0;
                                    break;
                                }
                                float4 _27785 = _366._m29[_34567]._m7[_27704] * float4(_4644._m0 + (_27575 * _366._m29[_34567]._m2[_27704 / 4][spvSMod(_27704, 4)]), 1.0);
                                float _27788 = _27785.x * 0.5;
                                float _27789 = _27788 + 0.5;
                                float _27792 = _27785.y * 0.5;
                                float _27793 = 0.5 - _27792;
                                float _27795 = _27785.z;
                                float _27813 = fast::min(fast::min(_27789, _27793), fast::min(0.5 - _27788, _27792 + 0.5)) - ((float2(1.0) / float2(int3(_2647.get_width(), _2647.get_height(), _2647.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_27813, 0.0) || _27813 < 0.0))
                                {
                                    _34662 = 1.0;
                                    break;
                                }
                                float4 _27740 = float4(_27789, _27793, float(_366._m29[_34567]._m4 + _27704), _27795);
                                float _27742 = _2647.sample_compare(_2647Smplr, _27740.xy, uint(rint(_27740.z)), _27795);
                                float _34661;
                                if (_366._m29[_34567]._m6 > 0.0)
                                {
                                    _34661 = mix(1.0, _27742, fast::clamp(_27813 / _366._m29[_34567]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _34661 = _27742;
                                }
                                _34662 = _34661;
                                break;
                            } while(false);
                            _34672 = _34659 * _34662;
                        }
                        else
                        {
                            _34672 = _34659;
                        }
                        float3 _27835 = (_366._m29[_34567]._m1.xyz * _366._m29[_34567]._m1.w) * _366._m13;
                        _36167 = _34568 + ((powr(fast::max(mix(float3(dot(_27835, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27835, float3(_366._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _34657) * _34672);
                    }
                    _34582 = mix(_34565, _4644._m9, _23747);
                    _34581 = mix(_34566, _4644._m10 + _34568, _23747);
                    _34580 = _34571 * (1.0 - _23709);
                }
                else
                {
                    _34582 = _34565;
                    _34581 = _34566;
                    _34580 = _34571;
                }
                float4 _5272 = out.m_4676;
                float3 _27869 = powr(fast::max((powr(fast::max(_5272.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _34582 + _34581, float3(_1039._m19))) + (_34580 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4676.x = _27869.x;
                out.m_4676.y = _27869.y;
                out.m_4676.z = _27869.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _5297 = out.m_4676;
                float3 _5299 = _5297.xyz + (_34241.xyz * _1039._m20);
                out.m_4676.x = _5299.x;
                out.m_4676.y = _5299.y;
                out.m_4676.z = _5299.z;
            }
            float4 _5307 = out.m_4676;
            float4 _34655;
            do
            {
                float _28002 = _366._m6.w * _366._m34;
                float3 _28076 = transpose(float3x3(_366._m2[0].xyz, _366._m2[1].xyz, _366._m2[2].xyz)) * _366._m2[3].xyz;
                float3 _28077 = -_28076;
                float _28029 = _28077.z;
                float _28033 = fast::min(_28029, _4644._m0.z);
                float _28037 = fast::max(_28029, _4644._m0.z);
                float _28040 = _28037 - _28033;
                float _34632;
                if (_28040 > 1.0)
                {
                    _34632 = ((fast::min(_28037, _366._m35) - fast::min(_28033, _366._m35)) + (_366._m37 * (exp((-fast::max(fast::max(_28033, _366._m35) - _366._m35, 0.0)) / _366._m37) - exp((-fast::max(fast::max(_28037, _366._m35) - _366._m35, 0.0)) / _366._m37)))) / _28040;
                }
                else
                {
                    _34632 = exp((-fast::max((0.5 * (_28033 + _28037)) - _366._m35, 0.0)) / _366._m37);
                }
                float _28016 = _28002 * smoothstep(_366._m7.x, fast::max(_366._m7.y, _366._m7.x + 1.0), _4901 * mix(_34632, 1.0, _366._m36));
                float _34637;
                do
                {
                    if (_366._m6.w <= 0.0)
                    {
                        _34637 = 0.0;
                        break;
                    }
                    float _34633;
                    do
                    {
                        if (_366._m28.y <= 0.0)
                        {
                            _34633 = 0.0;
                            break;
                        }
                        _34633 = smoothstep(_366._m28.x, fast::max(_366._m28.y, _366._m28.x + 1.0), distance(_28077, _4644._m0));
                        break;
                    } while(false);
                    float _34636;
                    do
                    {
                        if (_366._m7.w <= 0.0)
                        {
                            _34636 = 0.0;
                            break;
                        }
                        float _34635;
                        _34635 = 0.0;
                        for (int _34634 = 0; _34634 < 16; )
                        {
                            float2 _28244 = mix(_28077.xy, _4644._m0.xy, float2((float(_34634) + 0.5) * 0.0625));
                            float2 _28255 = fast::min(_28244 - _366._m8.xy, _366._m8.zw - _28244);
                            _34635 += (1.0 - smoothstep(0.0, _366._m7.w, fast::min(_28255.x, _28255.y)));
                            _34634++;
                            continue;
                        }
                        _34636 = 1.0 - exp(-(((_34635 * 0.375) * distance(_28077.xy, _4644._m0.xy)) / _366._m7.w));
                        break;
                    } while(false);
                    _34637 = _366._m6.w * fast::max(_34633, _34636);
                    break;
                } while(false);
                float _34644;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _34644 = 1.0 - smoothstep(_1039._m24, _1039._m25, _4901);
                }
                else
                {
                    _34644 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _27911 = mix(_5307.xyz, _366._m6.xyz, float3(_28016));
                    float4 _34112;
                    _34112.x = _27911.x;
                    _34112.y = _27911.y;
                    _34112.z = _27911.z;
                    float3 _28295 = fast::normalize(_4644._m0 + _28076);
                    float4 _28329 = _938.sample(_938Smplr, float3(-_28295.x, _28295.yz));
                    float _28352 = fast::max(dot(_28295, _366._m31.xyz), 0.0);
                    float _28356 = 1.0 - abs(_28295.z);
                    float _34650;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34650 = 0.0;
                            break;
                        }
                        float3 _28411 = fast::normalize(_28295);
                        float _28413 = _28411.z;
                        float _34649;
                        if (_28413 > 0.0)
                        {
                            _34649 = fast::clamp((fast::max(_366._m35 - _28029, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_28029, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_28413 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34649 = 1.0;
                        }
                        _34650 = (_28002 * (1.0 - smoothstep(0.0, _366._m7.z, _28413))) * mix(_34649, 1.0, _366._m36);
                        break;
                    } while(false);
                    _34655 = float4(mix(_34112.xyz, mix((_28329.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_28352 * _28352) * _28352) * _28352) * _28356) * _28356) + (0.5 * powr(_28352, 64.0)))), _366._m6.xyz, float3(fast::max(_34650, _366._m6.w * _366._m30.w))), float3(_34637)), _5307.w * _34644);
                    break;
                }
                float4 _34656;
                if (_1039._m26 < 0.0)
                {
                    if (_34644 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _27952 = mix(_5307.xyz, _366._m6.xyz, float3(_28016));
                    float4 _34134 = _5307;
                    _34134.x = _27952.x;
                    _34134.y = _27952.y;
                    _34134.z = _27952.z;
                    float3 _28496 = fast::normalize(_4644._m0 + _28076);
                    float4 _28530 = _938.sample(_938Smplr, float3(-_28496.x, _28496.yz));
                    float _28553 = fast::max(dot(_28496, _366._m31.xyz), 0.0);
                    float _28557 = 1.0 - abs(_28496.z);
                    float _34646;
                    do
                    {
                        if (_366._m7.z <= 0.0)
                        {
                            _34646 = 0.0;
                            break;
                        }
                        float3 _28612 = fast::normalize(_28496);
                        float _28614 = _28612.z;
                        float _34645;
                        if (_28614 > 0.0)
                        {
                            _34645 = fast::clamp((fast::max(_366._m35 - _28029, 0.0) + (_366._m37 * exp((-fast::max(fast::max(_28029, _366._m35) - _366._m35, 0.0)) / _366._m37))) / (_28614 * _366._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34645 = 1.0;
                        }
                        _34646 = (_28002 * (1.0 - smoothstep(0.0, _366._m7.z, _28614))) * mix(_34645, 1.0, _366._m36);
                        break;
                    } while(false);
                    float3 _27965 = mix(_34134.xyz, mix((_28530.xyz * _366._m30.xyz) + (_366._m33.xyz * ((((((_28553 * _28553) * _28553) * _28553) * _28557) * _28557) + (0.5 * powr(_28553, 64.0)))), _366._m6.xyz, float3(fast::max(_34646, _366._m6.w * _366._m30.w))), float3(_34637));
                    float4 _34147 = _34134;
                    _34147.x = _27965.x;
                    _34147.y = _27965.y;
                    _34147.z = _27965.z;
                    _34656 = _34147;
                }
                else
                {
                    _34656 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _5307, float4(((1.0 - _28016) * (1.0 - _34637)) * _34644));
                }
                _34655 = _34656;
                break;
            } while(false);
            out.m_4676 = _34655;
        }
        if (_366._m26 == 1)
        {
            float3 _35526;
            do
            {
                int3 _28741 = clamp(int3(floor(((_4644._m0 - _366._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_366._m5._m3.xyz) - int3(1));
                int _28768 = (((((_28741.z * int(_366._m5._m3.y)) + _28741.y) * int(_366._m5._m3.x)) + _28741.x) * 2) + 1;
                if (_1367._m0[_28768] < 3)
                {
                    _35526 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1367._m0[_28768] < 6)
                    {
                        _35526 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1367._m0[_28768] < 9)
                        {
                            _35526 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _35526 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4676.x = _35526.x;
            out.m_4676.y = _35526.y;
            out.m_4676.z = _35526.z;
        }
        break;
    } while(false);
    return out;
}


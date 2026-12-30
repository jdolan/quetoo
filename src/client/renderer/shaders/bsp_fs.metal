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

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

struct _263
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

struct _326
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _331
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

struct _333
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _326 _m5;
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
    _331 _m29[2];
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

struct _1005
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
};

struct _1292
{
    int _m0[1];
};

struct _1309
{
    int _m0[1];
};

struct _2861
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2863
{
    int _m0;
    _2861 _m1[1];
};

struct _2893
{
    int _m0;
    _2861 _m1[1];
};

struct _2900
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _16191 = {};
constant float3 _16195 = {};
constant float4 _16205 = {};

constant spvUnsafeArray<float2, 16> _2310 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3500 [[color(0)]];
    float m_3488 [[color(1)]];
};

struct main0_in
{
    float3 m_3566_m0 [[user(locn0)]];
    float3 m_3566_m1 [[user(locn1)]];
    float3 m_3566_m2 [[user(locn2)]];
    float3 m_3566_m3 [[user(locn3)]];
    float3 m_3566_m4 [[user(locn4)]];
    float3 m_3566_m5 [[user(locn5)]];
    float2 m_3566_m6 [[user(locn6)]];
    float3 m_3566_m7 [[user(locn7)]];
    float4 m_3566_m8 [[user(locn8)]];
    float3 m_3566_m9 [[user(locn9)]];
    float3 m_3566_m10 [[user(locn10)]];
    float m_3566_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2900& _2902 [[buffer(1)]], constant _1005& _1007 [[buffer(2)]], const device _2863& _2865 [[buffer(3)]], const device _2893& _2895 [[buffer(4)]], const device _1292& _1294 [[buffer(5)]], const device _1309& _1311 [[buffer(6)]], texture2d_array<float> _984 [[texture(0)]], texture2d<float> _2043 [[texture(1)]], texture2d<float> _2054 [[texture(2)]], texture2d<float> _2065 [[texture(3)]], texture2d<float> _2076 [[texture(4)]], texture2d<float> _2087 [[texture(5)]], texture2d<float> _2094 [[texture(6)]], texture3d<float> _1368 [[texture(7)]], texture3d<float> _1383 [[texture(8)]], texturecube<float> _907 [[texture(9)]], texture2d<float> _1140 [[texture(10)]], texture2d<float> _1144 [[texture(11)]], texture2d<float> _3821 [[texture(12)]], texture2d_array<float> _3547 [[texture(13)]], texture2d_array<float> _1677 [[texture(14)]], texture2d<float> _1561 [[texture(15)]], sampler _984Smplr [[sampler(0)]], sampler _2043Smplr [[sampler(1)]], sampler _2054Smplr [[sampler(2)]], sampler _2065Smplr [[sampler(3)]], sampler _2076Smplr [[sampler(4)]], sampler _2087Smplr [[sampler(5)]], sampler _2094Smplr [[sampler(6)]], sampler _1368Smplr [[sampler(7)]], sampler _1383Smplr [[sampler(8)]], sampler _907Smplr [[sampler(9)]], sampler _1140Smplr [[sampler(10)]], sampler _1144Smplr [[sampler(11)]], sampler _3821Smplr [[sampler(12)]], sampler _3547Smplr [[sampler(13)]], sampler _1677Smplr [[sampler(14)]], sampler _1561Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3566 = {};
    _3566._m0 = in.m_3566_m0;
    _3566._m1 = in.m_3566_m1;
    _3566._m2 = in.m_3566_m2;
    _3566._m3 = in.m_3566_m3;
    _3566._m4 = in.m_3566_m4;
    _3566._m5 = in.m_3566_m5;
    _3566._m6 = in.m_3566_m6;
    _3566._m7 = in.m_3566_m7;
    _3566._m8 = in.m_3566_m8;
    _3566._m9 = in.m_3566_m9;
    _3566._m10 = in.m_3566_m10;
    _3566._m11 = in.m_3566_m11;
    do
    {
        out.m_3488 = gl_FragCoord.z;
        if (_335._m25 != 0)
        {
            out.m_3500 = float4(1.0);
            break;
        }
        bool _3505 = _1007._m14 == 0;
        bool _3513;
        if (_3505)
        {
            _3513 = (_1007._m7 & 24576) != 0;
        }
        else
        {
            _3513 = _3505;
        }
        bool _3520;
        if (_3513)
        {
            _3520 = (_1007._m7 & 112) == 0;
        }
        else
        {
            _3520 = _3513;
        }
        bool _3526;
        if (_3520)
        {
            _3526 = _2902._m2 >= 0;
        }
        else
        {
            _3526 = _3520;
        }
        if (_3526)
        {
            float2 _3537 = gl_FragCoord.xy / float2(_335._m0.zw);
            float2 _18057;
            if (_2902._m3 != 0)
            {
                float2 _15626 = _3537;
                _15626.x = 1.0 - _3537.x;
                _18057 = _15626;
            }
            else
            {
                _18057 = _3537;
            }
            float3 _3555 = float3(_18057, float(_2902._m2));
            out.m_3500 = float4(_3547.sample(_3547Smplr, _3555.xy, uint(rint(_3555.z))).xyz, 1.0);
            break;
        }
        float _4184;
        float3 _3571 = fast::normalize(-_3566._m2);
        float _3576 = length(_3566._m2);
        float2 _3583;
        _3583.x = _984.calculate_clamped_lod(_984Smplr, _3566._m6);
        _3583.y = _984.calculate_unclamped_lod(_984Smplr, _3566._m6);
        float2 _16243;
        do
        {
            _4184 = _1007._m12;
            if (_4184 == 0.0)
            {
                _16243 = _3566._m6;
                break;
            }
            float _4383 = 1.0 - fast::clamp((_3576 - _335._m17) * 0.001953125, 0.0, 1.0);
            if (_4383 <= 0.0)
            {
                _16243 = _3566._m6;
                break;
            }
            float3 _4216 = fast::normalize(_3571 * float3x3(_3566._m4, _3566._m5, _3566._m3));
            float2 _4229 = ((_4216.xy / float2(fast::max(_4216.z, 0.100000001490116119384765625))) * _4184) * _4184;
            float _4235 = length(_4229) / exp2(_3583.y);
            float _4239 = fast::clamp((_4235 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4383;
            if (_4239 <= 0.0)
            {
                _16243 = _3566._m6;
                break;
            }
            float _4259 = fast::clamp(ceil(((_4235 * _4239) * 2.0) * _335._m20), 1.0, 64.0 * _335._m20);
            float2 _4269 = (_4229 * _4239) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy));
            float2 _4272 = _4269 / float2(_4259);
            float _4274 = 1.0 / _4259;
            float2 _4284 = _3566._m6 + (_4269 * (1.0 - _1007._m13));
            float3 _4408 = float3(_4284, 1.0);
            float _4401 = 1.0 - _984.sample(_984Smplr, _4408.xy, uint(rint(_4408.z)), level(_3583.y)).w;
            float _16229;
            float _16230;
            float _16233;
            float _16235;
            float2 _16239;
            float2 _16241;
            float2 _16241_copy;
            _16241 = _4284;
            _16239 = _4284;
            _16235 = 0.0;
            _16233 = _4401;
            _16230 = _4401;
            _16229 = 0.0;
            for (int _16228 = 0; (_16228 < int(_4259)) && (_16229 < _16230); )
            {
                float2 _4308 = _16241 - _4272;
                float3 _4426 = float3(_4308, 1.0);
                _16241_copy = _16241;
                _16241 = _4308;
                _16239 = _16241_copy;
                _16235 = _16229;
                _16233 = _16230;
                _16230 = 1.0 - _984.sample(_984Smplr, _4426.xy, uint(rint(_4426.z)), level(_3583.y)).w;
                _16229 += _4274;
                _16228++;
                continue;
            }
            float _16232;
            float _16234;
            float _16236;
            float _16237;
            float2 _16238;
            float2 _16240;
            _16240 = _16241;
            _16238 = _16239;
            _16237 = _16229;
            _16236 = _16230;
            _16234 = _16235;
            _16232 = _16233;
            for (int _16231 = 0; _16231 < _335._m22; )
            {
                float2 _4329 = _16238 + _16240;
                float2 _4330 = _4329 * 0.5;
                float _4333 = _16234 + _16237;
                float _4334 = _4333 * 0.5;
                float3 _4444 = float3(_4330, 1.0);
                float _4437 = 1.0 - _984.sample(_984Smplr, _4444.xy, uint(rint(_4444.z)), level(_3583.y)).w;
                bool _4341 = _4334 < _4437;
                bool2 _18301 = bool2(_4341);
                _16240 = select(_4330, _16240, _18301);
                _16238 = select(_16238, _4330, _18301);
                _16237 = _4341 ? _16237 : _4334;
                _16236 = _4341 ? _16236 : _4437;
                _16234 = _4341 ? _4334 : _16234;
                _16232 = _4341 ? _4437 : _16232;
                _16231++;
                continue;
            }
            float _4357 = _16232 - _16234;
            _16243 = mix(_16238, _16240, float2(fast::clamp(_4357 / fast::max(_4357 - (_16236 - _16237), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3505)
        {
            float3 _4454 = float3(_16243, 0.0);
            float4 _4455 = _984.sample(_984Smplr, _4454.xy, uint(rint(_4454.z)));
            float4 _17312;
            if (_335._m26 == 2)
            {
                float3 _17310;
                do
                {
                    int3 _4515 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4542 = (((((_4515.z * int(_335._m5._m3.y)) + _4515.y) * int(_335._m5._m3.x)) + _4515.x) * 2) + 1;
                    if (_1294._m0[_4542] < 3)
                    {
                        _17310 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1294._m0[_4542] < 6)
                        {
                            _17310 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1294._m0[_4542] < 9)
                            {
                                _17310 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17310 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4464 = _17310 * (0.5 + dot(_4455.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15632 = _4455;
                _15632.x = _4464.x;
                _15632.y = _4464.y;
                _15632.z = _4464.z;
                _17312 = _15632;
            }
            else
            {
                _17312 = _4455;
            }
            out.m_3500 = _17312;
            out.m_3500 *= _3566._m8;
            float _4560 = _3576 - _335._m17;
            float _4562 = fast::clamp(_4560 * 0.0078125, 0.0, 1.0);
            bool _4567 = _4562 < 1.0;
            float4 _17358;
            float3 _17359;
            if ((_335._m27 > 0) || _4567)
            {
                float4 _17352;
                float3 _17353;
                if ((_1007._m14 & 131072) == 131072)
                {
                    _17353 = fast::normalize(_3566._m3);
                    _17352 = float4(_17312.xyz, powr(1.0 + _1007._m11, 4.0));
                }
                else
                {
                    float3 _4699 = float3(_16243, 1.0);
                    float3 _4710 = float3(_1007._m9, _1007._m9, 1.0);
                    float3 _4734 = float3(_16243, 2.0);
                    float4 _4735 = _984.sample(_984Smplr, _4734.xy, uint(rint(_4734.z)));
                    float2 _4767;
                    _4767.x = _984.calculate_clamped_lod(_984Smplr, _16243);
                    _4767.y = _984.calculate_unclamped_lod(_984Smplr, _16243);
                    float _4789 = powr(fma(_1007._m11, _4735.w, 1.0), 4.0);
                    _17353 = fast::normalize(float3x3(_3566._m4, _3566._m5, _3566._m3) * (((_984.sample(_984Smplr, _4699.xy, uint(rint(_4699.z))).xyz * 2.0) - float3(1.0)) * _4710));
                    _17352 = float4(_4735.xyz * _1007._m10, _4789 * fast::min(1.0 / fma(_4789, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4699.xy, uint(rint(_4699.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4710), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_4789, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4699.xy, uint(rint(_4699.z)), level(fast::max(1.0, _4767.x))).xyz * 2.0) - float3(1.0)) * _4710), 0.0, 1.0)) - 1.0, 1.0)));
                }
                float3 _4841 = powr(fast::max(_17352.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15647 = _17352;
                _15647.x = _4841.x;
                _15647.y = _4841.y;
                _15647.z = _4841.z;
                _17359 = _17353;
                _17358 = _15647;
            }
            else
            {
                _17359 = _16195;
                _17358 = _16205;
            }
            float3 _17439;
            float3 _17440;
            float3 _17441;
            if (_4567)
            {
                float _4849 = fract(sin(dot(_3566._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4582 = sin(_4849);
                float _4584 = cos(_4849);
                float3 _4964 = fast::normalize(_3566._m1);
                float _4986 = fma(0.5, _4964.z, 0.5);
                float4 _5023 = _1383.sample(_1383Smplr, _3566._m7);
                float _4995 = fast::max(0.25, _5023.y) * fma(-_5023.x, _335._m16, 1.0);
                float3 _17370;
                _17370 = float3(0.0);
                for (int _17369 = 0; _17369 < _335._m27; )
                {
                    float3 _5083 = (_335._m29[_17369]._m1.xyz * _335._m29[_17369]._m1.w) * _335._m13;
                    _17370 += (powr(fast::max(mix(float3(dot(_5083, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5083, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17369]._m0.z, 0.0));
                    _17369++;
                    continue;
                }
                float3 _5018 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _4964, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4995, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _4986)) + (((_17370 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4995), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _4986));
                float3 _17382;
                float3 _17385;
                if (_335._m23 == 0)
                {
                    int3 _5124 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _5145 = ((((_5124.z * int(_335._m5._m3.y)) + _5124.y) * int(_335._m5._m3.x)) + _5124.x) * 2;
                    int _5151 = _5145 + 1;
                    float3 _17383;
                    float3 _17386;
                    _17386 = float3(0.0);
                    _17383 = float3(0.0);
                    float3 _18025;
                    float3 _18026;
                    for (int _17371 = 0; _17371 < _1294._m0[_5151]; _17386 = _18026, _17383 = _18025, _17371++)
                    {
                        int _4894 = _1294._m0[_5145] + _17371;
                        do
                        {
                            float3 _5191 = _2865._m1[_1311._m0[_4894]]._m0.xyz - _3566._m0;
                            float _5200 = fast::clamp(1.0 - (length(_5191) / _2865._m1[_1311._m0[_4894]]._m0.w), 0.0, 1.0);
                            if (_5200 <= 0.0)
                            {
                                _18026 = _17386;
                                _18025 = _17383;
                                break;
                            }
                            float3 _5214 = fast::normalize(_335._m2 * float4(_5191, 0.0)).xyz;
                            bool _5225 = _1007._m14 != 0;
                            float _5229 = dot(_5214, _17359);
                            float _17841;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _5225)
                            {
                                _17841 = abs(_5229);
                            }
                            else
                            {
                                _17841 = fast::max(0.0, _5229);
                            }
                            if ((_5200 * _17841) <= 0.0)
                            {
                                _18026 = _17386;
                                _18025 = _17383;
                                break;
                            }
                            float3 _5321 = (_2865._m1[_1311._m0[_4894]]._m1.xyz * _2865._m1[_1311._m0[_4894]]._m1.w) * _335._m13;
                            float3 _5334 = powr(fast::max(mix(float3(dot(_5321, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5321, float3(_335._m14)) * _5200, float3(0.0)), float3(2.2000000476837158203125));
                            float _17899;
                            do
                            {
                                if (_2865._m1[_1311._m0[_4894]]._m2.x < 0.0)
                                {
                                    _17899 = 1.0;
                                    break;
                                }
                                float2 _5397 = float2(int2(_2043.get_width(), _2043.get_height()));
                                float2 _5404 = _2865._m1[_1311._m0[_4894]]._m2 / _5397;
                                float3 _5414 = _3566._m0 - _2865._m1[_1311._m0[_4894]]._m0.xyz;
                                float _5426 = ((_2865._m1[_1311._m0[_4894]]._m0.w * 3.0) * (length(_5414) / _2865._m1[_1311._m0[_4894]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5448 = (_3566._m0 + ((_3566._m1 * _5426) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_5414)), 0.0)))) - _2865._m1[_1311._m0[_4894]]._m0.xyz;
                                float _5454 = length(_5448) / _2865._m1[_1311._m0[_4894]]._m0.w;
                                float3 _5585 = abs(_5448);
                                float _5587 = _5585.x;
                                float _5589 = _5585.y;
                                bool _5590 = _5587 >= _5589;
                                bool _5598;
                                if (_5590)
                                {
                                    _5598 = _5587 >= _5585.z;
                                }
                                else
                                {
                                    _5598 = _5590;
                                }
                                int _17844;
                                if (_5598)
                                {
                                    _17844 = (_5448.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5624 = _5589 >= _5587;
                                    bool _5632;
                                    if (_5624)
                                    {
                                        _5632 = _5589 >= _5585.z;
                                    }
                                    else
                                    {
                                        _5632 = _5624;
                                    }
                                    int _17846;
                                    if (_5632)
                                    {
                                        _17846 = (_5448.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17846 = (_5448.z > 0.0) ? 4 : 5;
                                    }
                                    _17844 = _17846;
                                }
                                float3 _17849;
                                float3 _17854;
                                if (_17844 == 0)
                                {
                                    _17854 = float3(0.0, -1.0, 0.0);
                                    _17849 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17850;
                                    float3 _17855;
                                    if (_17844 == 1)
                                    {
                                        _17855 = float3(0.0, -1.0, 0.0);
                                        _17850 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17851;
                                        float3 _17856;
                                        if (_17844 == 2)
                                        {
                                            _17856 = float3(0.0, 0.0, 1.0);
                                            _17851 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5696 = _17844 == 3;
                                            float3 _17852;
                                            if (_5696)
                                            {
                                                _17852 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17852 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17844 == 4));
                                            }
                                            _17856 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5696));
                                            _17851 = _17852;
                                        }
                                        _17855 = _17856;
                                        _17850 = _17851;
                                    }
                                    _17854 = _17855;
                                    _17849 = _17850;
                                }
                                float2 _5466 = float2(0.5) / _5397;
                                float2 _5469 = _5404 + _5466;
                                float2 _5475 = (_5404 + float2(0.03125)) - _5466;
                                float _5482 = _5200 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                int _17859;
                                if (_5482 > 0.300000011920928955078125)
                                {
                                    _17859 = 1;
                                }
                                else
                                {
                                    _17859 = (_5482 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5495 = max(1, (_335._m18 / _17859));
                                float _17861;
                                _17861 = 0.0;
                                float _5569;
                                for (int _17860 = 0; _17860 < _5495; _17861 = _5569, _17860++)
                                {
                                    float3 _5541 = _5448 + (((_17849 * fma(_4584, _2310[_17860].x, -(_4582 * _2310[_17860].y))) - (_17854 * fma(_4582, _2310[_17860].x, _4584 * _2310[_17860].y))) * _5426);
                                    float3 _5713 = abs(_5541);
                                    float _5715 = _5713.x;
                                    float _5717 = _5713.y;
                                    bool _5718 = _5715 >= _5717;
                                    bool _5726;
                                    if (_5718)
                                    {
                                        _5726 = _5715 >= _5713.z;
                                    }
                                    else
                                    {
                                        _5726 = _5718;
                                    }
                                    float _17862;
                                    float _17867;
                                    float _17872;
                                    int _17877;
                                    if (_5726)
                                    {
                                        bool _5732 = _5541.x > 0.0;
                                        float _17863;
                                        if (_5732)
                                        {
                                            _17863 = -_5541.z;
                                        }
                                        else
                                        {
                                            _17863 = _5541.z;
                                        }
                                        _17877 = _5732 ? 0 : 1;
                                        _17872 = _5715;
                                        _17867 = -_5541.y;
                                        _17862 = _17863;
                                    }
                                    else
                                    {
                                        bool _5752 = _5717 >= _5715;
                                        bool _5760;
                                        if (_5752)
                                        {
                                            _5760 = _5717 >= _5713.z;
                                        }
                                        else
                                        {
                                            _5760 = _5752;
                                        }
                                        float _17864;
                                        float _17869;
                                        float _17874;
                                        int _17879;
                                        if (_5760)
                                        {
                                            bool _5766 = _5541.y > 0.0;
                                            float _17870;
                                            if (_5766)
                                            {
                                                _17870 = _5541.z;
                                            }
                                            else
                                            {
                                                _17870 = -_5541.z;
                                            }
                                            _17879 = _5766 ? 2 : 3;
                                            _17874 = _5717;
                                            _17869 = _17870;
                                            _17864 = _5541.x;
                                        }
                                        else
                                        {
                                            bool _5784 = _5541.z > 0.0;
                                            float _17866;
                                            if (_5784)
                                            {
                                                _17866 = _5541.x;
                                            }
                                            else
                                            {
                                                _17866 = -_5541.x;
                                            }
                                            _17879 = _5784 ? 4 : 5;
                                            _17874 = _5713.z;
                                            _17869 = -_5541.y;
                                            _17864 = _17866;
                                        }
                                        _17877 = _17879;
                                        _17872 = _17874;
                                        _17867 = _17869;
                                        _17862 = _17864;
                                    }
                                    float2 _5809 = (float2(_17862, _17867) / float2(2.0 * _17872)) + float2(0.5);
                                    _5809.y = 1.0 - _5809.y;
                                    float3 _5565 = float3(fast::clamp(fma(_5809, float2(0.03125), _5404), _5469, _5475), _5454);
                                    float _17882;
                                    do
                                    {
                                        if (_17877 == 0)
                                        {
                                            _17882 = spvDepthCast(_2043).sample_compare(_2043Smplr, _5565.xy, _5454);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17877 == 1)
                                            {
                                                _17882 = spvDepthCast(_2054).sample_compare(_2054Smplr, _5565.xy, _5454);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17877 == 2)
                                                {
                                                    _17882 = spvDepthCast(_2065).sample_compare(_2065Smplr, _5565.xy, _5454);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17877 == 3)
                                                    {
                                                        _17882 = spvDepthCast(_2076).sample_compare(_2076Smplr, _5565.xy, _5454);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17877 == 4)
                                                        {
                                                            _17882 = spvDepthCast(_2087).sample_compare(_2087Smplr, _5565.xy, _5454);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17882 = spvDepthCast(_2094).sample_compare(_2094Smplr, _5565.xy, _5454);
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
                                    _5569 = _17861 + _17882;
                                }
                                _17899 = _17861 / float(_5495);
                                break;
                            } while(false);
                            if (_17899 <= 0.0)
                            {
                                _18026 = _17386;
                                _18025 = _17383;
                                break;
                            }
                            bool _5262 = !_5225;
                            bool _5268;
                            if (_5262)
                            {
                                _5268 = _335._m19 != 0;
                            }
                            else
                            {
                                _5268 = _5262;
                            }
                            float _18012;
                            if (_5268)
                            {
                                float _17979;
                                do
                                {
                                    float3 _5903 = fast::normalize(float3(dot(_5214, _3566._m4), dot(_5214, _3566._m5), dot(_5214, _3566._m3)));
                                    float2 _5916 = ((_5903.xy / float2(fast::max(_5903.z, 0.100000001490116119384765625))) * _4184) * _4184;
                                    float _5922 = length(_5916) / exp2(_3583.y);
                                    float _6024 = fast::clamp((_5922 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6024 <= 0.0)
                                    {
                                        _17979 = 1.0;
                                        break;
                                    }
                                    float3 _6031 = float3(_16243, 1.0);
                                    float4 _6033 = _984.sample(_984Smplr, _6031.xy, uint(rint(_6031.z)), level(_3583.y));
                                    float _6034 = _6033.w;
                                    float _5935 = 1.0 - _6034;
                                    float _5938 = _6024 * _5935;
                                    float _5955 = fast::clamp(ceil(((_5922 * _5938) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _5972 = float3((_5916 * _5938) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _5935) / float3(_5955);
                                    float _17974;
                                    float3 _17977;
                                    _17977 = float3(_16243, _6034);
                                    _17974 = 0.0;
                                    int _17973 = 0;
                                    for (;;)
                                    {
                                        bool _5984 = _17973 < int(_5955);
                                        bool _5990;
                                        if (_5984)
                                        {
                                            _5990 = (_17974 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _5990 = _5984;
                                        }
                                        if (_5990)
                                        {
                                            float3 _5994 = _17977 + _5972;
                                            float3 _6041 = float3(_5994.xy, 1.0);
                                            _17977 = _5994;
                                            _17974 = fast::max(_17974, _984.sample(_984Smplr, _6041.xy, uint(rint(_6041.z)), level(_3583.y)).w - _5994.z);
                                            _17973++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _17979 = fast::clamp(fma(-_17974, 32.0, 1.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5275 = _17899 * _17979;
                                if (_5275 <= 0.0)
                                {
                                    _18026 = _17386;
                                    _18025 = _17383;
                                    break;
                                }
                                _18012 = _5275;
                            }
                            else
                            {
                                _18012 = _17899;
                            }
                            _18026 = _17386 + ((_5334 * _17841) * _18012);
                            _18025 = _17383 + (((_5334 * _18012) * _17358.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5214 + _3571), _17359)), _17358.w));
                            break;
                        } while(false);
                    }
                    _17385 = _17386;
                    _17382 = _17383;
                }
                else
                {
                    _17385 = float3(0.0);
                    _17382 = float3(0.0);
                }
                float3 _17381;
                float3 _17384;
                _17384 = _17385;
                _17381 = _17382;
                spvUnsafeArray<uint4, 4> _4862;
                float3 _18155;
                float3 _18156;
                for (int _17372 = 0; _17372 < _2895._m0; _17384 = _18156, _17381 = _18155, _17372++)
                {
                    _4862[0] = _2902._m1[0];
                    _4862[1] = _2902._m1[1];
                    _4862[2] = _2902._m1[2];
                    _4862[3] = _2902._m1[3];
                    if ((_4862[_17372 >> 7][(_17372 >> 5) & 3] & (1u << uint(_17372 & 31))) != 0u)
                    {
                        float3 _17808;
                        float3 _17809;
                        do
                        {
                            float3 _6117 = _2895._m1[_17372]._m0.xyz - _3566._m0;
                            float _6126 = fast::clamp(1.0 - (length(_6117) / _2895._m1[_17372]._m0.w), 0.0, 1.0);
                            if (_6126 <= 0.0)
                            {
                                _17809 = _17384;
                                _17808 = _17381;
                                break;
                            }
                            float3 _6140 = fast::normalize(_335._m2 * float4(_6117, 0.0)).xyz;
                            bool _6151 = _1007._m14 != 0;
                            float _6155 = dot(_6140, _17359);
                            float _17624;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _6151)
                            {
                                _17624 = abs(_6155);
                            }
                            else
                            {
                                _17624 = fast::max(0.0, _6155);
                            }
                            if ((_6126 * _17624) <= 0.0)
                            {
                                _17809 = _17384;
                                _17808 = _17381;
                                break;
                            }
                            float3 _6247 = (_2895._m1[_17372]._m1.xyz * _2895._m1[_17372]._m1.w) * _335._m13;
                            float3 _6260 = powr(fast::max(mix(float3(dot(_6247, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6247, float3(_335._m14)) * _6126, float3(0.0)), float3(2.2000000476837158203125));
                            float _17682;
                            do
                            {
                                if (_2895._m1[_17372]._m2.x < 0.0)
                                {
                                    _17682 = 1.0;
                                    break;
                                }
                                float2 _6323 = float2(int2(_2043.get_width(), _2043.get_height()));
                                float2 _6330 = _2895._m1[_17372]._m2 / _6323;
                                float3 _6340 = _3566._m0 - _2895._m1[_17372]._m0.xyz;
                                float _6352 = ((_2895._m1[_17372]._m0.w * 3.0) * (length(_6340) / _2895._m1[_17372]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6374 = (_3566._m0 + ((_3566._m1 * _6352) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_6340)), 0.0)))) - _2895._m1[_17372]._m0.xyz;
                                float _6380 = length(_6374) / _2895._m1[_17372]._m0.w;
                                float3 _6511 = abs(_6374);
                                float _6513 = _6511.x;
                                float _6515 = _6511.y;
                                bool _6516 = _6513 >= _6515;
                                bool _6524;
                                if (_6516)
                                {
                                    _6524 = _6513 >= _6511.z;
                                }
                                else
                                {
                                    _6524 = _6516;
                                }
                                int _17627;
                                if (_6524)
                                {
                                    _17627 = (_6374.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6550 = _6515 >= _6513;
                                    bool _6558;
                                    if (_6550)
                                    {
                                        _6558 = _6515 >= _6511.z;
                                    }
                                    else
                                    {
                                        _6558 = _6550;
                                    }
                                    int _17629;
                                    if (_6558)
                                    {
                                        _17629 = (_6374.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17629 = (_6374.z > 0.0) ? 4 : 5;
                                    }
                                    _17627 = _17629;
                                }
                                float3 _17632;
                                float3 _17637;
                                if (_17627 == 0)
                                {
                                    _17637 = float3(0.0, -1.0, 0.0);
                                    _17632 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17633;
                                    float3 _17638;
                                    if (_17627 == 1)
                                    {
                                        _17638 = float3(0.0, -1.0, 0.0);
                                        _17633 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17634;
                                        float3 _17639;
                                        if (_17627 == 2)
                                        {
                                            _17639 = float3(0.0, 0.0, 1.0);
                                            _17634 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6622 = _17627 == 3;
                                            float3 _17635;
                                            if (_6622)
                                            {
                                                _17635 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17635 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17627 == 4));
                                            }
                                            _17639 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6622));
                                            _17634 = _17635;
                                        }
                                        _17638 = _17639;
                                        _17633 = _17634;
                                    }
                                    _17637 = _17638;
                                    _17632 = _17633;
                                }
                                float2 _6392 = float2(0.5) / _6323;
                                float2 _6395 = _6330 + _6392;
                                float2 _6401 = (_6330 + float2(0.03125)) - _6392;
                                float _6408 = _6126 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                int _17642;
                                if (_6408 > 0.300000011920928955078125)
                                {
                                    _17642 = 1;
                                }
                                else
                                {
                                    _17642 = (_6408 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6421 = max(1, (_335._m18 / _17642));
                                float _17644;
                                _17644 = 0.0;
                                float _6495;
                                for (int _17643 = 0; _17643 < _6421; _17644 = _6495, _17643++)
                                {
                                    float3 _6467 = _6374 + (((_17632 * fma(_4584, _2310[_17643].x, -(_4582 * _2310[_17643].y))) - (_17637 * fma(_4582, _2310[_17643].x, _4584 * _2310[_17643].y))) * _6352);
                                    float3 _6639 = abs(_6467);
                                    float _6641 = _6639.x;
                                    float _6643 = _6639.y;
                                    bool _6644 = _6641 >= _6643;
                                    bool _6652;
                                    if (_6644)
                                    {
                                        _6652 = _6641 >= _6639.z;
                                    }
                                    else
                                    {
                                        _6652 = _6644;
                                    }
                                    float _17645;
                                    float _17650;
                                    float _17655;
                                    int _17660;
                                    if (_6652)
                                    {
                                        bool _6658 = _6467.x > 0.0;
                                        float _17646;
                                        if (_6658)
                                        {
                                            _17646 = -_6467.z;
                                        }
                                        else
                                        {
                                            _17646 = _6467.z;
                                        }
                                        _17660 = _6658 ? 0 : 1;
                                        _17655 = _6641;
                                        _17650 = -_6467.y;
                                        _17645 = _17646;
                                    }
                                    else
                                    {
                                        bool _6678 = _6643 >= _6641;
                                        bool _6686;
                                        if (_6678)
                                        {
                                            _6686 = _6643 >= _6639.z;
                                        }
                                        else
                                        {
                                            _6686 = _6678;
                                        }
                                        float _17647;
                                        float _17652;
                                        float _17657;
                                        int _17662;
                                        if (_6686)
                                        {
                                            bool _6692 = _6467.y > 0.0;
                                            float _17653;
                                            if (_6692)
                                            {
                                                _17653 = _6467.z;
                                            }
                                            else
                                            {
                                                _17653 = -_6467.z;
                                            }
                                            _17662 = _6692 ? 2 : 3;
                                            _17657 = _6643;
                                            _17652 = _17653;
                                            _17647 = _6467.x;
                                        }
                                        else
                                        {
                                            bool _6710 = _6467.z > 0.0;
                                            float _17649;
                                            if (_6710)
                                            {
                                                _17649 = _6467.x;
                                            }
                                            else
                                            {
                                                _17649 = -_6467.x;
                                            }
                                            _17662 = _6710 ? 4 : 5;
                                            _17657 = _6639.z;
                                            _17652 = -_6467.y;
                                            _17647 = _17649;
                                        }
                                        _17660 = _17662;
                                        _17655 = _17657;
                                        _17650 = _17652;
                                        _17645 = _17647;
                                    }
                                    float2 _6735 = (float2(_17645, _17650) / float2(2.0 * _17655)) + float2(0.5);
                                    _6735.y = 1.0 - _6735.y;
                                    float3 _6491 = float3(fast::clamp(fma(_6735, float2(0.03125), _6330), _6395, _6401), _6380);
                                    float _17665;
                                    do
                                    {
                                        if (_17660 == 0)
                                        {
                                            _17665 = spvDepthCast(_2043).sample_compare(_2043Smplr, _6491.xy, _6380);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17660 == 1)
                                            {
                                                _17665 = spvDepthCast(_2054).sample_compare(_2054Smplr, _6491.xy, _6380);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17660 == 2)
                                                {
                                                    _17665 = spvDepthCast(_2065).sample_compare(_2065Smplr, _6491.xy, _6380);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17660 == 3)
                                                    {
                                                        _17665 = spvDepthCast(_2076).sample_compare(_2076Smplr, _6491.xy, _6380);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17660 == 4)
                                                        {
                                                            _17665 = spvDepthCast(_2087).sample_compare(_2087Smplr, _6491.xy, _6380);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17665 = spvDepthCast(_2094).sample_compare(_2094Smplr, _6491.xy, _6380);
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
                                    _6495 = _17644 + _17665;
                                }
                                _17682 = _17644 / float(_6421);
                                break;
                            } while(false);
                            if (_17682 <= 0.0)
                            {
                                _17809 = _17384;
                                _17808 = _17381;
                                break;
                            }
                            bool _6188 = !_6151;
                            bool _6194;
                            if (_6188)
                            {
                                _6194 = _335._m19 != 0;
                            }
                            else
                            {
                                _6194 = _6188;
                            }
                            float _17795;
                            if (_6194)
                            {
                                float _17762;
                                do
                                {
                                    float3 _6829 = fast::normalize(float3(dot(_6140, _3566._m4), dot(_6140, _3566._m5), dot(_6140, _3566._m3)));
                                    float2 _6842 = ((_6829.xy / float2(fast::max(_6829.z, 0.100000001490116119384765625))) * _4184) * _4184;
                                    float _6848 = length(_6842) / exp2(_3583.y);
                                    float _6950 = fast::clamp((_6848 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6950 <= 0.0)
                                    {
                                        _17762 = 1.0;
                                        break;
                                    }
                                    float3 _6957 = float3(_16243, 1.0);
                                    float4 _6959 = _984.sample(_984Smplr, _6957.xy, uint(rint(_6957.z)), level(_3583.y));
                                    float _6960 = _6959.w;
                                    float _6861 = 1.0 - _6960;
                                    float _6864 = _6950 * _6861;
                                    float _6881 = fast::clamp(ceil(((_6848 * _6864) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _6898 = float3((_6842 * _6864) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _6861) / float3(_6881);
                                    float _17757;
                                    float3 _17760;
                                    _17760 = float3(_16243, _6960);
                                    _17757 = 0.0;
                                    int _17756 = 0;
                                    for (;;)
                                    {
                                        bool _6910 = _17756 < int(_6881);
                                        bool _6916;
                                        if (_6910)
                                        {
                                            _6916 = (_17757 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6916 = _6910;
                                        }
                                        if (_6916)
                                        {
                                            float3 _6920 = _17760 + _6898;
                                            float3 _6967 = float3(_6920.xy, 1.0);
                                            _17760 = _6920;
                                            _17757 = fast::max(_17757, _984.sample(_984Smplr, _6967.xy, uint(rint(_6967.z)), level(_3583.y)).w - _6920.z);
                                            _17756++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _17762 = fast::clamp(fma(-_17757, 32.0, 1.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6201 = _17682 * _17762;
                                if (_6201 <= 0.0)
                                {
                                    _17809 = _17384;
                                    _17808 = _17381;
                                    break;
                                }
                                _17795 = _6201;
                            }
                            else
                            {
                                _17795 = _17682;
                            }
                            _17809 = _17384 + ((_6260 * _17624) * _17795);
                            _17808 = _17381 + (((_6260 * _17795) * _17358.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6140 + _3571), _17359)), _17358.w));
                            break;
                        } while(false);
                        _18156 = _17809;
                        _18155 = _17808;
                    }
                    else
                    {
                        _18156 = _17384;
                        _18155 = _17381;
                    }
                }
                float3 _17435;
                do
                {
                    float4 _7090 = _1368.sample(_1368Smplr, _3566._m7);
                    float3 _7098 = ((_7090.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _7016 = length(_7098);
                    if (_7016 == 0.0)
                    {
                        _17435 = _17384;
                        break;
                    }
                    float _7042 = _7016 * ((dot(_3566._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _7098)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7042 == 0.0)
                    {
                        _17435 = _17384;
                        break;
                    }
                    float3 _7058 = (_3566._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _7113 = floor(_7058);
                    float3 _7116 = _7058 - _7113;
                    float3 _7124 = (_7116 * _7116) * (float3(3.0) - (_7116 * 2.0));
                    float3 _7198 = fract(_7113 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7207 = _7198 + float3(dot(_7198, _7198.yxz + float3(19.1900005340576171875)));
                    float _7209 = _7207.x;
                    float _7211 = _7207.y;
                    float _7214 = _7207.z;
                    float3 _7241 = fract((_7113 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7250 = _7241 + float3(dot(_7241, _7241.yxz + float3(19.1900005340576171875)));
                    float _7252 = _7250.x;
                    float _7254 = _7250.y;
                    float _7257 = _7250.z;
                    float _7138 = _7124.x;
                    float3 _7284 = fract((_7113 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7293 = _7284 + float3(dot(_7284, _7284.yxz + float3(19.1900005340576171875)));
                    float _7295 = _7293.x;
                    float _7297 = _7293.y;
                    float _7300 = _7293.z;
                    float3 _7327 = fract((_7113 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7336 = _7327 + float3(dot(_7327, _7327.yxz + float3(19.1900005340576171875)));
                    float _7338 = _7336.x;
                    float _7340 = _7336.y;
                    float _7343 = _7336.z;
                    float _7156 = _7124.z;
                    float3 _7370 = fract((_7113 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7379 = _7370 + float3(dot(_7370, _7370.yxz + float3(19.1900005340576171875)));
                    float _7381 = _7379.x;
                    float _7383 = _7379.y;
                    float _7386 = _7379.z;
                    float3 _7413 = fract((_7113 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7422 = _7413 + float3(dot(_7413, _7413.yxz + float3(19.1900005340576171875)));
                    float _7424 = _7422.x;
                    float _7426 = _7422.y;
                    float _7429 = _7422.z;
                    float3 _7456 = fract((_7113 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7465 = _7456 + float3(dot(_7456, _7456.yxz + float3(19.1900005340576171875)));
                    float _7467 = _7465.x;
                    float _7469 = _7465.y;
                    float _7472 = _7465.z;
                    float3 _7499 = fract((_7113 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7508 = _7499 + float3(dot(_7499, _7499.yxz + float3(19.1900005340576171875)));
                    float _7510 = _7508.x;
                    float _7512 = _7508.y;
                    float _7515 = _7508.z;
                    float _7193 = mix(mix(mix(dot(_7116, float3(-1.0) + (fract(float3((_7209 + _7211) * _7214, (_7209 + _7214) * _7211, (_7211 + _7214) * _7209)) * 2.0)), dot(_7116 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7252 + _7254) * _7257, (_7252 + _7257) * _7254, (_7254 + _7257) * _7252)) * 2.0)), _7138), mix(dot(_7116 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7295 + _7297) * _7300, (_7295 + _7300) * _7297, (_7297 + _7300) * _7295)) * 2.0)), dot(_7116 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7338 + _7340) * _7343, (_7338 + _7343) * _7340, (_7340 + _7343) * _7338)) * 2.0)), _7138), _7156), mix(mix(dot(_7116 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7381 + _7383) * _7386, (_7381 + _7386) * _7383, (_7383 + _7386) * _7381)) * 2.0)), dot(_7116 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7424 + _7426) * _7429, (_7424 + _7429) * _7426, (_7426 + _7429) * _7424)) * 2.0)), _7138), mix(dot(_7116 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7467 + _7469) * _7472, (_7467 + _7472) * _7469, (_7469 + _7472) * _7467)) * 2.0)), dot(_7116 - float3(1.0), float3(-1.0) + (fract(float3((_7510 + _7512) * _7515, (_7510 + _7515) * _7512, (_7512 + _7515) * _7510)) * 2.0)), _7138), _7156), _7124.y);
                    _17435 = _17384 + fast::max(float3(0.0), ((_5018 + _17384) * _7042) * fast::clamp(powr(1.019999980926513671875 - abs(_7193), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _4596 = float3(_4562);
                _17441 = mix(_5018, _3566._m9, _4596);
                _17440 = mix(_17435, _3566._m10, _4596);
                _17439 = _17381 * (1.0 - _4562);
            }
            else
            {
                _17441 = _3566._m9;
                _17440 = _3566._m10;
                _17439 = float3(0.0);
            }
            bool _7565 = (_1007._m7 & 112) != int(0u);
            bool _7569 = (_1007._m7 & 8) != int(0u);
            bool _7572 = _1007._m14 != 0;
            float _7710 = 1.0 - fast::clamp(_4560 * 0.001953125, 0.0, 1.0);
            float3 _17454;
            float3 _17455;
            _17455 = _17440;
            _17454 = _17439;
            float3 _18169;
            float3 _18170;
            float _18234;
            float _17497;
            for (int _17453 = 0; _17453 < _335._m27; _17497 = _18234, _17455 = _18170, _17454 = _18169, _17453++)
            {
                float3 _7594 = fast::normalize(_335._m2 * float4(_335._m29[_17453]._m0.xyz, 0.0)).xyz;
                float _7598 = dot(_7594, _17359);
                float _17465;
                if ((_7565 || _7569) || _7572)
                {
                    _17465 = abs(_7598);
                }
                else
                {
                    _17465 = fast::max(0.0, _7598);
                }
                if (_17465 <= 0.0)
                {
                    _18234 = _17497;
                    _18170 = _17455;
                    _18169 = _17454;
                    continue;
                }
                float _17516;
                if (_335._m29[_17453]._m5 > 0.0)
                {
                    float _7754 = mix(1.0, _1561.sample(_1561Smplr, (((_3566._m0.xy + (_335._m41.xy * (_335._m41.z - _3566._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17453]._m5 * fast::clamp(fma(-(_3566._m0.z - _335._m41.z), _335._m41.w, 1.0), 0.0, 1.0));
                    if (_7754 <= 0.0)
                    {
                        _18234 = _17497;
                        _18170 = _17455;
                        _18169 = _17454;
                        continue;
                    }
                    _17516 = _7754;
                }
                else
                {
                    _17516 = 1.0;
                }
                float3 _7634 = fast::normalize(_3566._m1);
                float _17492;
                do
                {
                    if (_335._m29[_17453]._m3 == 0)
                    {
                        _17492 = 1.0;
                        break;
                    }
                    float2 _7806 = float2(1.0) / float2(int3(_1677.get_width(), _1677.get_height(), _1677.get_array_size()).xy);
                    bool _17484;
                    float _17493;
                    int _17468 = 0;
                    for (;;)
                    {
                        if (_17468 < _335._m29[_17453]._m3)
                        {
                            int _7889 = _17468 / 4;
                            int _7891 = spvSMod(_17468, 4);
                            float4 _7907 = _335._m29[_17453]._m7[_17468] * float4(_3566._m0 + (_7634 * _335._m29[_17453]._m2[_7889][_7891]), 1.0);
                            float _7911 = fma(_7907.x, 0.5, 0.5);
                            float _7915 = fma(-_7907.y, 0.5, 0.5);
                            float _7917 = _7907.z;
                            float3 _7918 = float3(_7911, _7915, _7917);
                            float _18290 = -_7806.x;
                            float _7935 = fma(_18290, 2.0, fast::min(fast::min(_7911, _7915), fast::min(1.0 - _7911, 1.0 - _7915)));
                            if (!(_7935 >= 0.0))
                            {
                                _17468++;
                                continue;
                            }
                            float _7983 = float(_335._m29[_17453]._m4 + _17468);
                            int _17469;
                            float _17470;
                            _17470 = 0.0;
                            _17469 = -1;
                            float _17491;
                            for (; _17469 <= 1; _17470 = _17491, _17469++)
                            {
                                _17491 = _17470;
                                for (int _17489 = -1; _17489 <= 1; )
                                {
                                    float4 _8010 = float4(fma(float2(float(_17469), float(_17489)), _7806, _7918.xy), _7983, _7917);
                                    _17491 += spvDepthCast(_1677).sample_compare(_1677Smplr, _8010.xy, uint(rint(_8010.z)), _7917);
                                    _17489++;
                                    continue;
                                }
                            }
                            float _8024 = _17470 * 0.111111111938953399658203125;
                            int _7955 = _17468 + 1;
                            bool _7961 = _335._m29[_17453]._m6 > 0.0;
                            float _17471;
                            if ((_7955 == _335._m29[_17453]._m3) && _7961)
                            {
                                _17471 = mix(1.0, _8024, fast::clamp(_7935 / _335._m29[_17453]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17471 = _8024;
                            }
                            float _7831 = _7935 * 10.0;
                            bool _7833 = _7831 < 1.0;
                            bool _7840;
                            if (_7833)
                            {
                                _7840 = _7955 < _335._m29[_17453]._m3;
                            }
                            else
                            {
                                _7840 = _7833;
                            }
                            float _17481;
                            if (_7840)
                            {
                                float4 _8049 = _335._m29[_17453]._m7[_7955] * float4(_3566._m0 + (_7634 * _335._m29[_17453]._m2[_7955 / 4][spvSMod(_7955, 4)]), 1.0);
                                float _8053 = fma(_8049.x, 0.5, 0.5);
                                float _8057 = fma(-_8049.y, 0.5, 0.5);
                                float _8059 = _8049.z;
                                float3 _8060 = float3(_8053, _8057, _8059);
                                float _8077 = fma(_18290, 2.0, fast::min(fast::min(_8053, _8057), fast::min(1.0 - _8053, 1.0 - _8057)));
                                float _17482;
                                if (_8077 >= 0.0)
                                {
                                    float _8125 = float(_335._m29[_17453]._m4 + _7955);
                                    int _17476;
                                    float _17477;
                                    _17477 = 0.0;
                                    _17476 = -1;
                                    float _17488;
                                    for (; _17476 <= 1; _17477 = _17488, _17476++)
                                    {
                                        _17488 = _17477;
                                        for (int _17486 = -1; _17486 <= 1; )
                                        {
                                            float4 _8152 = float4(fma(float2(float(_17476), float(_17486)), _7806, _8060.xy), _8125, _8059);
                                            _17488 += spvDepthCast(_1677).sample_compare(_1677Smplr, _8152.xy, uint(rint(_8152.z)), _8059);
                                            _17486++;
                                            continue;
                                        }
                                    }
                                    float _8166 = _17477 * 0.111111111938953399658203125;
                                    float _17478;
                                    if (((_17468 + 2) == _335._m29[_17453]._m3) && _7961)
                                    {
                                        _17478 = mix(1.0, _8166, fast::clamp(_8077 / _335._m29[_17453]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17478 = _8166;
                                    }
                                    _17482 = mix(_17478, _17471, _7831);
                                }
                                else
                                {
                                    float _17483;
                                    if (_7961)
                                    {
                                        _17483 = mix(1.0, _17471, _7831);
                                    }
                                    else
                                    {
                                        _17483 = _17471;
                                    }
                                    _17482 = _17483;
                                }
                                _17481 = _17482;
                            }
                            else
                            {
                                _17481 = _17471;
                            }
                            _17493 = _17481;
                            _17484 = true;
                            break;
                        }
                        else
                        {
                            _17493 = _17497;
                            _17484 = false;
                            break;
                        }
                    }
                    if (_17484)
                    {
                        _17492 = _17493;
                        break;
                    }
                    _17492 = 1.0;
                    break;
                } while(false);
                float _7640 = _17516 * _17492;
                if (_7640 <= 0.0)
                {
                    _18234 = _17492;
                    _18170 = _17455;
                    _18169 = _17454;
                    continue;
                }
                bool _7646 = !_7572;
                bool _7652;
                if (_7646)
                {
                    _7652 = _335._m19 != 0;
                }
                else
                {
                    _7652 = _7646;
                }
                bool _7658;
                if (_7652)
                {
                    _7658 = _4184 != 0.0;
                }
                else
                {
                    _7658 = _7652;
                }
                float _17614;
                if (_7658 && (_7710 > 0.0))
                {
                    float _17569;
                    do
                    {
                        float3 _8204 = fast::normalize(float3(dot(_7594, _3566._m4), dot(_7594, _3566._m5), dot(_7594, _3566._m3)));
                        float2 _8217 = ((_8204.xy / float2(fast::max(_8204.z, 0.100000001490116119384765625))) * _4184) * _4184;
                        float _8223 = length(_8217) / exp2(_3583.y);
                        float _8325 = fast::clamp((_8223 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                        if (_8325 <= 0.0)
                        {
                            _17569 = 1.0;
                            break;
                        }
                        float3 _8332 = float3(_16243, 1.0);
                        float4 _8334 = _984.sample(_984Smplr, _8332.xy, uint(rint(_8332.z)), level(_3583.y));
                        float _8335 = _8334.w;
                        float _8236 = 1.0 - _8335;
                        float _8239 = _8325 * _8236;
                        float _8256 = fast::clamp(ceil(((_8223 * _8239) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                        float3 _8273 = float3((_8217 * _8239) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _8236) / float3(_8256);
                        float _17564;
                        float3 _17567;
                        _17567 = float3(_16243, _8335);
                        _17564 = 0.0;
                        int _17563 = 0;
                        for (;;)
                        {
                            bool _8285 = _17563 < int(_8256);
                            bool _8291;
                            if (_8285)
                            {
                                _8291 = (_17564 * 32.0) < 1.0;
                            }
                            else
                            {
                                _8291 = _8285;
                            }
                            if (_8291)
                            {
                                float3 _8295 = _17567 + _8273;
                                float3 _8342 = float3(_8295.xy, 1.0);
                                _17567 = _8295;
                                _17564 = fast::max(_17564, _984.sample(_984Smplr, _8342.xy, uint(rint(_8342.z)), level(_3583.y)).w - _8295.z);
                                _17563++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        _17569 = fast::clamp(fma(-_17564, 32.0, 1.0), 0.0, 1.0);
                        break;
                    } while(false);
                    float _7670 = _7640 * mix(1.0, _17569, _7710);
                    if (_7670 <= 0.0)
                    {
                        _18234 = _17492;
                        _18170 = _17455;
                        _18169 = _17454;
                        continue;
                    }
                    _17614 = _7670;
                }
                else
                {
                    _17614 = _7640;
                }
                float3 _8365 = (_335._m29[_17453]._m1.xyz * _335._m29[_17453]._m1.w) * _335._m13;
                float3 _8378 = powr(fast::max(mix(float3(dot(_8365, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8365, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _18234 = _17492;
                _18170 = _17455 + ((_8378 * _17465) * _17614);
                _18169 = _17454 + (((_8378 * _17614) * _17358.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7594 + _3571), _17359)), _17358.w));
            }
            float4 _3641 = out.m_3500;
            float3 _8426 = powr(fast::max(fma(powr(fast::max(_3641.xyz, float3(0.0)), float3(2.2000000476837158203125)), _17441 + _17455, _17454), float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3500.x = _8426.x;
            out.m_3500.y = _8426.y;
            out.m_3500.z = _8426.z;
            float4 _3654 = out.m_3500;
            float _8434 = _335._m6.w * _335._m34;
            float3 _8509 = -(transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz);
            float _8461 = _8509.z;
            float _8465 = fast::min(_8461, _3566._m0.z);
            float _8469 = fast::max(_8461, _3566._m0.z);
            float _8472 = _8469 - _8465;
            float _17456;
            if (_8472 > 1.0)
            {
                _17456 = fma(_335._m37, exp((-fast::max(fast::max(_8465, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8469, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::min(_8469, _335._m35) - fast::min(_8465, _335._m35)) / _8472;
            }
            else
            {
                _17456 = exp((-fast::max(fma(0.5, _8465 + _8469, -_335._m35), 0.0)) / _335._m37);
            }
            float3 _3667 = mix(_3654.xyz, _335._m6.xyz, float3(_8434 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3576 * mix(_17456, 1.0, _335._m36))));
            out.m_3500.x = _3667.x;
            out.m_3500.y = _3667.y;
            out.m_3500.z = _3667.z;
            float _17461;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17461 = 0.0;
                    break;
                }
                float _17457;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17457 = 0.0;
                        break;
                    }
                    _17457 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8509, _3566._m0));
                    break;
                } while(false);
                float _17460;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17460 = 0.0;
                        break;
                    }
                    float _17459;
                    _17459 = 0.0;
                    for (int _17458 = 0; _17458 < 16; )
                    {
                        float2 _8676 = mix(_8509.xy, _3566._m0.xy, float2((float(_17458) + 0.5) * 0.0625));
                        float2 _8687 = fast::min(_8676 - _335._m8.xy, _335._m8.zw - _8676);
                        _17459 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8687.x, _8687.y)));
                        _17458++;
                        continue;
                    }
                    _17460 = 1.0 - exp(-(((_17459 * 0.375) * distance(_8509.xy, _3566._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17461 = _335._m6.w * fast::max(_17457, _17460);
                break;
            } while(false);
            if (_17461 > 0.0)
            {
                float4 _3683 = out.m_3500;
                float3 _8727 = fast::normalize(_3566._m0 - _8509);
                float4 _8761 = _907.sample(_907Smplr, float3(-_8727.x, _8727.yz));
                float _8784 = fast::max(dot(_8727, _335._m31.xyz), 0.0);
                float _8788 = 1.0 - abs(_8727.z);
                float _17463;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17463 = 0.0;
                        break;
                    }
                    float3 _8843 = fast::normalize(_8727);
                    float _8845 = _8843.z;
                    float _17462;
                    if (_8845 > 0.0)
                    {
                        _17462 = fast::clamp(fma(_335._m37, exp((-fast::max(fast::max(_8461, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::max(_335._m35 - _8461, 0.0)) / (_8845 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17462 = 1.0;
                    }
                    _17463 = (_8434 * (1.0 - smoothstep(0.0, _335._m7.z, _8845))) * mix(_17462, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3691 = mix(_3683.xyz, mix(fma(_8761.xyz, _335._m30.xyz, _335._m33.xyz * fma((((_8784 * _8784) * _8784) * _8784) * _8788, _8788, 0.5 * powr(_8784, 64.0))), _335._m6.xyz, float3(fast::max(_17463, _335._m6.w * _335._m30.w))), float3(_17461));
                out.m_3500.x = _3691.x;
                out.m_3500.y = _3691.y;
                out.m_3500.z = _3691.z;
            }
        }
        else
        {
            bool _3704 = (_1007._m14 & 6291456) != 0;
            bool _3710;
            if (_3704)
            {
                _3710 = _2902._m2 >= 0;
            }
            else
            {
                _3710 = _3704;
            }
            bool _3718;
            if (_3710)
            {
                _3718 = _2902._m3 != 0;
            }
            else
            {
                _3718 = _3710;
            }
            float2 _16246;
            if (_3710)
            {
                _16246 = gl_FragCoord.xy / float2(_335._m0.zw);
            }
            else
            {
                _16246 = _16243;
            }
            float2 _16253;
            if (_3718)
            {
                float2 _15885 = _16246;
                _15885.x = 1.0 - _16246.x;
                _16253 = _15885;
            }
            else
            {
                _16253 = _16246;
            }
            bool _3750;
            if (_3710)
            {
                _3750 = (_1007._m14 & 16384) == 16384;
            }
            else
            {
                _3750 = _3710;
            }
            float2 _16254;
            if (_3750)
            {
                float3 _3756 = fast::normalize(_3566._m3);
                float3 _8930 = float3(_16243, 1.0);
                float4 _8931 = _984.sample(_984Smplr, _8930.xy, uint(rint(_8930.z)));
                float2 _3788 = (fast::normalize(float3x3(_3566._m4, _3566._m5, _3756) * (((_8931.xyz * 2.0) - float3(1.0)) * float3(_1007._m9, _1007._m9, 1.0))) - _3756).xy * _1007._m23;
                float _3791 = -_3788.y;
                float2 _15888 = _3788;
                _15888.y = _3791;
                float2 _16250;
                if (_3718)
                {
                    _16250 = float2(-_3788.x, _3791);
                }
                else
                {
                    _16250 = _15888;
                }
                _16254 = _16253 + _16250;
            }
            else
            {
                _16254 = _16253;
            }
            float2 _16259;
            if ((_1007._m14 & 32768) == 32768)
            {
                float4 _3834 = _3821.sample(_3821Smplr, (select(_16254, _3566._m6, bool2(_3710)) + float2((float(_335._m11) * _1007._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _3840 = (_3834.xy - float2(0.5)) * _1007._m6.y;
                float2 _16260;
                if (_3710)
                {
                    float2 _3847 = dfdx(_3566._m6);
                    float2 _3851 = dfdy(_3566._m6);
                    float _3854 = _3847.x;
                    float _3856 = _3851.y;
                    float _3859 = _3851.x;
                    float _3861 = _3847.y;
                    float _3863 = fma(_3854, _3856, -(_3859 * _3861));
                    float2 _16261;
                    if (abs(_3863) > 9.9999999600419720025001879548654e-13)
                    {
                        float _3874 = _3840.x;
                        float _3879 = _3840.y;
                        float2 _3896 = float2(fma(_3856, _3874, -(_3859 * _3879)), fma(_3854, _3879, -(_3861 * _3874))) / float2(_3863);
                        float2 _16257;
                        if (_3718)
                        {
                            float2 _15906 = _3896;
                            _15906.x = -_3896.x;
                            _16257 = _15906;
                        }
                        else
                        {
                            _16257 = _3896;
                        }
                        _16261 = _16254 + (_16257 / float2(_335._m0.zw));
                    }
                    else
                    {
                        _16261 = _16254;
                    }
                    _16260 = _16261;
                }
                else
                {
                    _16260 = _16254 + _3840;
                }
                _16259 = _16260;
            }
            else
            {
                _16259 = _16254;
            }
            float4 _16265;
            if (_3710)
            {
                float3 _3926 = float3(_16259, float(_2902._m2));
                _16265 = float4(_3547.sample(_3547Smplr, _3926.xy, uint(rint(_3926.z))).xyz, 1.0);
            }
            else
            {
                float4 _16266;
                if ((_1007._m14 & 33554432) == 33554432)
                {
                    float3 _9002 = -(transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz);
                    float3 _8957 = fast::normalize(_3566._m0 - _9002);
                    float3 _8962 = faceforward(fast::normalize(_3566._m1), _8957, _3566._m1);
                    float _8967 = fast::clamp(1.0 + dot(_8962, _8957), 0.0, 1.0);
                    float3 _8970 = reflect(_8957, _8962);
                    float4 _9018 = _907.sample(_907Smplr, float3(-_8970.x, _8970.yz));
                    float _9041 = fast::max(dot(_8970, _335._m31.xyz), 0.0);
                    float _9045 = 1.0 - abs(_8970.z);
                    float _16264;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16264 = 0.0;
                            break;
                        }
                        float3 _9100 = fast::normalize(_8970);
                        float _9102 = _9100.z;
                        float _16263;
                        if (_9102 > 0.0)
                        {
                            float _9106 = _9002.z;
                            _16263 = fast::clamp(fma(_335._m37, exp((-fast::max(fast::max(_9106, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::max(_335._m35 - _9106, 0.0)) / (_9102 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16263 = 1.0;
                        }
                        _16264 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9102))) * mix(_16263, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16266 = float4(mix(fma(_9018.xyz, _335._m30.xyz, _335._m33.xyz * fma((((_9041 * _9041) * _9041) * _9041) * _9045, _9045, 0.5 * powr(_9041, 64.0))), _335._m6.xyz, float3(fast::max(_16264, _335._m6.w * _335._m30.w))), mix(0.07999999821186065673828125, 1.0, (((_8967 * _8967) * _8967) * _8967) * _8967));
                }
                else
                {
                    float4 _16262;
                    do
                    {
                        if ((_1007._m14 & 2048) == 2048)
                        {
                            _16262 = mix(_1140.sample(_1140Smplr, _16259), _1144.sample(_1144Smplr, _16259), float4(_1007._m21));
                            break;
                        }
                        _16262 = _1140.sample(_1140Smplr, _16259);
                        break;
                    } while(false);
                    _16266 = _16262;
                }
                _16265 = _16266;
            }
            float4 _3959 = _16265 * _3566._m8;
            float4 _16269;
            if (_335._m26 == 2)
            {
                float3 _16267;
                do
                {
                    int3 _9264 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9291 = (((((_9264.z * int(_335._m5._m3.y)) + _9264.y) * int(_335._m5._m3.x)) + _9264.x) * 2) + 1;
                    if (_1294._m0[_9291] < 3)
                    {
                        _16267 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1294._m0[_9291] < 6)
                        {
                            _16267 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1294._m0[_9291] < 9)
                            {
                                _16267 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16267 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9213 = _16267 * (0.5 + dot(_3959.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15918 = _3959;
                _15918.x = _9213.x;
                _15918.y = _9213.y;
                _15918.z = _9213.z;
                _16269 = _15918;
            }
            else
            {
                _16269 = _3959;
            }
            out.m_3500 = _16269;
            if ((_1007._m14 & 65536) == 65536)
            {
                float _9309 = _3576 - _335._m17;
                float _9311 = fast::clamp(_9309 * 0.0078125, 0.0, 1.0);
                bool _9316 = _9311 < 1.0;
                float4 _16582;
                float3 _16583;
                if ((_335._m27 > 0) || _9316)
                {
                    float4 _16576;
                    float3 _16577;
                    if ((_1007._m14 & 131072) == 131072)
                    {
                        _16577 = fast::normalize(_3566._m3);
                        _16576 = float4(_16269.xyz, powr(1.0 + _1007._m11, 4.0));
                    }
                    else
                    {
                        float3 _9448 = float3(_16243, 1.0);
                        float3 _9459 = float3(_1007._m9, _1007._m9, 1.0);
                        float3 _9483 = float3(_16243, 2.0);
                        float4 _9484 = _984.sample(_984Smplr, _9483.xy, uint(rint(_9483.z)));
                        float2 _9516;
                        _9516.x = _984.calculate_clamped_lod(_984Smplr, _16243);
                        _9516.y = _984.calculate_unclamped_lod(_984Smplr, _16243);
                        float _9538 = powr(fma(_1007._m11, _9484.w, 1.0), 4.0);
                        _16577 = fast::normalize(float3x3(_3566._m4, _3566._m5, _3566._m3) * (((_984.sample(_984Smplr, _9448.xy, uint(rint(_9448.z))).xyz * 2.0) - float3(1.0)) * _9459));
                        _16576 = float4(_9484.xyz * _1007._m10, _9538 * fast::min(1.0 / fma(_9538, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9448.xy, uint(rint(_9448.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9459), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_9538, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9448.xy, uint(rint(_9448.z)), level(fast::max(1.0, _9516.x))).xyz * 2.0) - float3(1.0)) * _9459), 0.0, 1.0)) - 1.0, 1.0)));
                    }
                    float3 _9590 = powr(fast::max(_16576.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15933 = _16576;
                    _15933.x = _9590.x;
                    _15933.y = _9590.y;
                    _15933.z = _9590.z;
                    _16583 = _16577;
                    _16582 = _15933;
                }
                else
                {
                    _16583 = _16195;
                    _16582 = _16205;
                }
                float3 _16663;
                float3 _16664;
                float3 _16665;
                if (_9316)
                {
                    float _9598 = fract(sin(dot(_3566._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9331 = sin(_9598);
                    float _9333 = cos(_9598);
                    float3 _9713 = fast::normalize(_3566._m1);
                    float _9735 = fma(0.5, _9713.z, 0.5);
                    float4 _9772 = _1383.sample(_1383Smplr, _3566._m7);
                    float _9744 = fast::max(0.25, _9772.y) * fma(-_9772.x, _335._m16, 1.0);
                    float3 _16594;
                    _16594 = float3(0.0);
                    for (int _16593 = 0; _16593 < _335._m27; )
                    {
                        float3 _9832 = (_335._m29[_16593]._m1.xyz * _335._m29[_16593]._m1.w) * _335._m13;
                        _16594 += (powr(fast::max(mix(float3(dot(_9832, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9832, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16593]._m0.z, 0.0));
                        _16593++;
                        continue;
                    }
                    float3 _9767 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _9713, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9744, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _9735)) + (((_16594 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9744), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _9735));
                    float3 _16606;
                    float3 _16609;
                    if (_335._m23 == 0)
                    {
                        int3 _9873 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9894 = ((((_9873.z * int(_335._m5._m3.y)) + _9873.y) * int(_335._m5._m3.x)) + _9873.x) * 2;
                        int _9900 = _9894 + 1;
                        float3 _16607;
                        float3 _16610;
                        _16610 = float3(0.0);
                        _16607 = float3(0.0);
                        float3 _17278;
                        float3 _17279;
                        for (int _16595 = 0; _16595 < _1294._m0[_9900]; _16610 = _17279, _16607 = _17278, _16595++)
                        {
                            int _9643 = _1294._m0[_9894] + _16595;
                            do
                            {
                                float3 _9940 = _2865._m1[_1311._m0[_9643]]._m0.xyz - _3566._m0;
                                float _9949 = fast::clamp(1.0 - (length(_9940) / _2865._m1[_1311._m0[_9643]]._m0.w), 0.0, 1.0);
                                if (_9949 <= 0.0)
                                {
                                    _17279 = _16610;
                                    _17278 = _16607;
                                    break;
                                }
                                float3 _9963 = fast::normalize(_335._m2 * float4(_9940, 0.0)).xyz;
                                bool _9974 = _1007._m14 != 0;
                                float _9978 = dot(_9963, _16583);
                                float _17094;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _9974)
                                {
                                    _17094 = abs(_9978);
                                }
                                else
                                {
                                    _17094 = fast::max(0.0, _9978);
                                }
                                if ((_9949 * _17094) <= 0.0)
                                {
                                    _17279 = _16610;
                                    _17278 = _16607;
                                    break;
                                }
                                float3 _10070 = (_2865._m1[_1311._m0[_9643]]._m1.xyz * _2865._m1[_1311._m0[_9643]]._m1.w) * _335._m13;
                                float3 _10083 = powr(fast::max(mix(float3(dot(_10070, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10070, float3(_335._m14)) * _9949, float3(0.0)), float3(2.2000000476837158203125));
                                float _17152;
                                do
                                {
                                    if (_2865._m1[_1311._m0[_9643]]._m2.x < 0.0)
                                    {
                                        _17152 = 1.0;
                                        break;
                                    }
                                    float2 _10146 = float2(int2(_2043.get_width(), _2043.get_height()));
                                    float2 _10153 = _2865._m1[_1311._m0[_9643]]._m2 / _10146;
                                    float3 _10163 = _3566._m0 - _2865._m1[_1311._m0[_9643]]._m0.xyz;
                                    float _10175 = ((_2865._m1[_1311._m0[_9643]]._m0.w * 3.0) * (length(_10163) / _2865._m1[_1311._m0[_9643]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10197 = (_3566._m0 + ((_3566._m1 * _10175) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_10163)), 0.0)))) - _2865._m1[_1311._m0[_9643]]._m0.xyz;
                                    float _10203 = length(_10197) / _2865._m1[_1311._m0[_9643]]._m0.w;
                                    float3 _10334 = abs(_10197);
                                    float _10336 = _10334.x;
                                    float _10338 = _10334.y;
                                    bool _10339 = _10336 >= _10338;
                                    bool _10347;
                                    if (_10339)
                                    {
                                        _10347 = _10336 >= _10334.z;
                                    }
                                    else
                                    {
                                        _10347 = _10339;
                                    }
                                    int _17097;
                                    if (_10347)
                                    {
                                        _17097 = (_10197.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10373 = _10338 >= _10336;
                                        bool _10381;
                                        if (_10373)
                                        {
                                            _10381 = _10338 >= _10334.z;
                                        }
                                        else
                                        {
                                            _10381 = _10373;
                                        }
                                        int _17099;
                                        if (_10381)
                                        {
                                            _17099 = (_10197.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17099 = (_10197.z > 0.0) ? 4 : 5;
                                        }
                                        _17097 = _17099;
                                    }
                                    float3 _17102;
                                    float3 _17107;
                                    if (_17097 == 0)
                                    {
                                        _17107 = float3(0.0, -1.0, 0.0);
                                        _17102 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17103;
                                        float3 _17108;
                                        if (_17097 == 1)
                                        {
                                            _17108 = float3(0.0, -1.0, 0.0);
                                            _17103 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17104;
                                            float3 _17109;
                                            if (_17097 == 2)
                                            {
                                                _17109 = float3(0.0, 0.0, 1.0);
                                                _17104 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10445 = _17097 == 3;
                                                float3 _17105;
                                                if (_10445)
                                                {
                                                    _17105 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17105 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17097 == 4));
                                                }
                                                _17109 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10445));
                                                _17104 = _17105;
                                            }
                                            _17108 = _17109;
                                            _17103 = _17104;
                                        }
                                        _17107 = _17108;
                                        _17102 = _17103;
                                    }
                                    float2 _10215 = float2(0.5) / _10146;
                                    float2 _10218 = _10153 + _10215;
                                    float2 _10224 = (_10153 + float2(0.03125)) - _10215;
                                    float _10231 = _9949 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _17112;
                                    if (_10231 > 0.300000011920928955078125)
                                    {
                                        _17112 = 1;
                                    }
                                    else
                                    {
                                        _17112 = (_10231 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10244 = max(1, (_335._m18 / _17112));
                                    float _17114;
                                    _17114 = 0.0;
                                    float _10318;
                                    for (int _17113 = 0; _17113 < _10244; _17114 = _10318, _17113++)
                                    {
                                        float3 _10290 = _10197 + (((_17102 * fma(_9333, _2310[_17113].x, -(_9331 * _2310[_17113].y))) - (_17107 * fma(_9331, _2310[_17113].x, _9333 * _2310[_17113].y))) * _10175);
                                        float3 _10462 = abs(_10290);
                                        float _10464 = _10462.x;
                                        float _10466 = _10462.y;
                                        bool _10467 = _10464 >= _10466;
                                        bool _10475;
                                        if (_10467)
                                        {
                                            _10475 = _10464 >= _10462.z;
                                        }
                                        else
                                        {
                                            _10475 = _10467;
                                        }
                                        float _17115;
                                        float _17120;
                                        float _17125;
                                        int _17130;
                                        if (_10475)
                                        {
                                            bool _10481 = _10290.x > 0.0;
                                            float _17116;
                                            if (_10481)
                                            {
                                                _17116 = -_10290.z;
                                            }
                                            else
                                            {
                                                _17116 = _10290.z;
                                            }
                                            _17130 = _10481 ? 0 : 1;
                                            _17125 = _10464;
                                            _17120 = -_10290.y;
                                            _17115 = _17116;
                                        }
                                        else
                                        {
                                            bool _10501 = _10466 >= _10464;
                                            bool _10509;
                                            if (_10501)
                                            {
                                                _10509 = _10466 >= _10462.z;
                                            }
                                            else
                                            {
                                                _10509 = _10501;
                                            }
                                            float _17117;
                                            float _17122;
                                            float _17127;
                                            int _17132;
                                            if (_10509)
                                            {
                                                bool _10515 = _10290.y > 0.0;
                                                float _17123;
                                                if (_10515)
                                                {
                                                    _17123 = _10290.z;
                                                }
                                                else
                                                {
                                                    _17123 = -_10290.z;
                                                }
                                                _17132 = _10515 ? 2 : 3;
                                                _17127 = _10466;
                                                _17122 = _17123;
                                                _17117 = _10290.x;
                                            }
                                            else
                                            {
                                                bool _10533 = _10290.z > 0.0;
                                                float _17119;
                                                if (_10533)
                                                {
                                                    _17119 = _10290.x;
                                                }
                                                else
                                                {
                                                    _17119 = -_10290.x;
                                                }
                                                _17132 = _10533 ? 4 : 5;
                                                _17127 = _10462.z;
                                                _17122 = -_10290.y;
                                                _17117 = _17119;
                                            }
                                            _17130 = _17132;
                                            _17125 = _17127;
                                            _17120 = _17122;
                                            _17115 = _17117;
                                        }
                                        float2 _10558 = (float2(_17115, _17120) / float2(2.0 * _17125)) + float2(0.5);
                                        _10558.y = 1.0 - _10558.y;
                                        float3 _10314 = float3(fast::clamp(fma(_10558, float2(0.03125), _10153), _10218, _10224), _10203);
                                        float _17135;
                                        do
                                        {
                                            if (_17130 == 0)
                                            {
                                                _17135 = spvDepthCast(_2043).sample_compare(_2043Smplr, _10314.xy, _10203);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17130 == 1)
                                                {
                                                    _17135 = spvDepthCast(_2054).sample_compare(_2054Smplr, _10314.xy, _10203);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17130 == 2)
                                                    {
                                                        _17135 = spvDepthCast(_2065).sample_compare(_2065Smplr, _10314.xy, _10203);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17130 == 3)
                                                        {
                                                            _17135 = spvDepthCast(_2076).sample_compare(_2076Smplr, _10314.xy, _10203);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17130 == 4)
                                                            {
                                                                _17135 = spvDepthCast(_2087).sample_compare(_2087Smplr, _10314.xy, _10203);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17135 = spvDepthCast(_2094).sample_compare(_2094Smplr, _10314.xy, _10203);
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
                                        _10318 = _17114 + _17135;
                                    }
                                    _17152 = _17114 / float(_10244);
                                    break;
                                } while(false);
                                if (_17152 <= 0.0)
                                {
                                    _17279 = _16610;
                                    _17278 = _16607;
                                    break;
                                }
                                bool _10011 = !_9974;
                                bool _10017;
                                if (_10011)
                                {
                                    _10017 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10017 = _10011;
                                }
                                float _17265;
                                if (_10017)
                                {
                                    float _17232;
                                    do
                                    {
                                        float3 _10652 = fast::normalize(float3(dot(_9963, _3566._m4), dot(_9963, _3566._m5), dot(_9963, _3566._m3)));
                                        float2 _10665 = ((_10652.xy / float2(fast::max(_10652.z, 0.100000001490116119384765625))) * _4184) * _4184;
                                        float _10671 = length(_10665) / exp2(_3583.y);
                                        float _10773 = fast::clamp((_10671 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_10773 <= 0.0)
                                        {
                                            _17232 = 1.0;
                                            break;
                                        }
                                        float3 _10780 = float3(_16243, 1.0);
                                        float4 _10782 = _984.sample(_984Smplr, _10780.xy, uint(rint(_10780.z)), level(_3583.y));
                                        float _10783 = _10782.w;
                                        float _10684 = 1.0 - _10783;
                                        float _10687 = _10773 * _10684;
                                        float _10704 = fast::clamp(ceil(((_10671 * _10687) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _10721 = float3((_10665 * _10687) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _10684) / float3(_10704);
                                        float _17227;
                                        float3 _17230;
                                        _17230 = float3(_16243, _10783);
                                        _17227 = 0.0;
                                        int _17226 = 0;
                                        for (;;)
                                        {
                                            bool _10733 = _17226 < int(_10704);
                                            bool _10739;
                                            if (_10733)
                                            {
                                                _10739 = (_17227 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _10739 = _10733;
                                            }
                                            if (_10739)
                                            {
                                                float3 _10743 = _17230 + _10721;
                                                float3 _10790 = float3(_10743.xy, 1.0);
                                                _17230 = _10743;
                                                _17227 = fast::max(_17227, _984.sample(_984Smplr, _10790.xy, uint(rint(_10790.z)), level(_3583.y)).w - _10743.z);
                                                _17226++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17232 = fast::clamp(fma(-_17227, 32.0, 1.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10024 = _17152 * _17232;
                                    if (_10024 <= 0.0)
                                    {
                                        _17279 = _16610;
                                        _17278 = _16607;
                                        break;
                                    }
                                    _17265 = _10024;
                                }
                                else
                                {
                                    _17265 = _17152;
                                }
                                _17279 = _16610 + ((_10083 * _17094) * _17265);
                                _17278 = _16607 + (((_10083 * _17265) * _16582.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9963 + _3571), _16583)), _16582.w));
                                break;
                            } while(false);
                        }
                        _16609 = _16610;
                        _16606 = _16607;
                    }
                    else
                    {
                        _16609 = float3(0.0);
                        _16606 = float3(0.0);
                    }
                    float3 _16605;
                    float3 _16608;
                    _16608 = _16609;
                    _16605 = _16606;
                    spvUnsafeArray<uint4, 4> _9611;
                    float3 _18066;
                    float3 _18067;
                    for (int _16596 = 0; _16596 < _2895._m0; _16608 = _18067, _16605 = _18066, _16596++)
                    {
                        _9611[0] = _2902._m1[0];
                        _9611[1] = _2902._m1[1];
                        _9611[2] = _2902._m1[2];
                        _9611[3] = _2902._m1[3];
                        if ((_9611[_16596 >> 7][(_16596 >> 5) & 3] & (1u << uint(_16596 & 31))) != 0u)
                        {
                            float3 _17061;
                            float3 _17062;
                            do
                            {
                                float3 _10866 = _2895._m1[_16596]._m0.xyz - _3566._m0;
                                float _10875 = fast::clamp(1.0 - (length(_10866) / _2895._m1[_16596]._m0.w), 0.0, 1.0);
                                if (_10875 <= 0.0)
                                {
                                    _17062 = _16608;
                                    _17061 = _16605;
                                    break;
                                }
                                float3 _10889 = fast::normalize(_335._m2 * float4(_10866, 0.0)).xyz;
                                bool _10900 = _1007._m14 != 0;
                                float _10904 = dot(_10889, _16583);
                                float _16877;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _10900)
                                {
                                    _16877 = abs(_10904);
                                }
                                else
                                {
                                    _16877 = fast::max(0.0, _10904);
                                }
                                if ((_10875 * _16877) <= 0.0)
                                {
                                    _17062 = _16608;
                                    _17061 = _16605;
                                    break;
                                }
                                float3 _10996 = (_2895._m1[_16596]._m1.xyz * _2895._m1[_16596]._m1.w) * _335._m13;
                                float3 _11009 = powr(fast::max(mix(float3(dot(_10996, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10996, float3(_335._m14)) * _10875, float3(0.0)), float3(2.2000000476837158203125));
                                float _16935;
                                do
                                {
                                    if (_2895._m1[_16596]._m2.x < 0.0)
                                    {
                                        _16935 = 1.0;
                                        break;
                                    }
                                    float2 _11072 = float2(int2(_2043.get_width(), _2043.get_height()));
                                    float2 _11079 = _2895._m1[_16596]._m2 / _11072;
                                    float3 _11089 = _3566._m0 - _2895._m1[_16596]._m0.xyz;
                                    float _11101 = ((_2895._m1[_16596]._m0.w * 3.0) * (length(_11089) / _2895._m1[_16596]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11123 = (_3566._m0 + ((_3566._m1 * _11101) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_11089)), 0.0)))) - _2895._m1[_16596]._m0.xyz;
                                    float _11129 = length(_11123) / _2895._m1[_16596]._m0.w;
                                    float3 _11260 = abs(_11123);
                                    float _11262 = _11260.x;
                                    float _11264 = _11260.y;
                                    bool _11265 = _11262 >= _11264;
                                    bool _11273;
                                    if (_11265)
                                    {
                                        _11273 = _11262 >= _11260.z;
                                    }
                                    else
                                    {
                                        _11273 = _11265;
                                    }
                                    int _16880;
                                    if (_11273)
                                    {
                                        _16880 = (_11123.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11299 = _11264 >= _11262;
                                        bool _11307;
                                        if (_11299)
                                        {
                                            _11307 = _11264 >= _11260.z;
                                        }
                                        else
                                        {
                                            _11307 = _11299;
                                        }
                                        int _16882;
                                        if (_11307)
                                        {
                                            _16882 = (_11123.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16882 = (_11123.z > 0.0) ? 4 : 5;
                                        }
                                        _16880 = _16882;
                                    }
                                    float3 _16885;
                                    float3 _16890;
                                    if (_16880 == 0)
                                    {
                                        _16890 = float3(0.0, -1.0, 0.0);
                                        _16885 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16886;
                                        float3 _16891;
                                        if (_16880 == 1)
                                        {
                                            _16891 = float3(0.0, -1.0, 0.0);
                                            _16886 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16887;
                                            float3 _16892;
                                            if (_16880 == 2)
                                            {
                                                _16892 = float3(0.0, 0.0, 1.0);
                                                _16887 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11371 = _16880 == 3;
                                                float3 _16888;
                                                if (_11371)
                                                {
                                                    _16888 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16888 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16880 == 4));
                                                }
                                                _16892 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11371));
                                                _16887 = _16888;
                                            }
                                            _16891 = _16892;
                                            _16886 = _16887;
                                        }
                                        _16890 = _16891;
                                        _16885 = _16886;
                                    }
                                    float2 _11141 = float2(0.5) / _11072;
                                    float2 _11144 = _11079 + _11141;
                                    float2 _11150 = (_11079 + float2(0.03125)) - _11141;
                                    float _11157 = _10875 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _16895;
                                    if (_11157 > 0.300000011920928955078125)
                                    {
                                        _16895 = 1;
                                    }
                                    else
                                    {
                                        _16895 = (_11157 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11170 = max(1, (_335._m18 / _16895));
                                    float _16897;
                                    _16897 = 0.0;
                                    float _11244;
                                    for (int _16896 = 0; _16896 < _11170; _16897 = _11244, _16896++)
                                    {
                                        float3 _11216 = _11123 + (((_16885 * fma(_9333, _2310[_16896].x, -(_9331 * _2310[_16896].y))) - (_16890 * fma(_9331, _2310[_16896].x, _9333 * _2310[_16896].y))) * _11101);
                                        float3 _11388 = abs(_11216);
                                        float _11390 = _11388.x;
                                        float _11392 = _11388.y;
                                        bool _11393 = _11390 >= _11392;
                                        bool _11401;
                                        if (_11393)
                                        {
                                            _11401 = _11390 >= _11388.z;
                                        }
                                        else
                                        {
                                            _11401 = _11393;
                                        }
                                        float _16898;
                                        float _16903;
                                        float _16908;
                                        int _16913;
                                        if (_11401)
                                        {
                                            bool _11407 = _11216.x > 0.0;
                                            float _16899;
                                            if (_11407)
                                            {
                                                _16899 = -_11216.z;
                                            }
                                            else
                                            {
                                                _16899 = _11216.z;
                                            }
                                            _16913 = _11407 ? 0 : 1;
                                            _16908 = _11390;
                                            _16903 = -_11216.y;
                                            _16898 = _16899;
                                        }
                                        else
                                        {
                                            bool _11427 = _11392 >= _11390;
                                            bool _11435;
                                            if (_11427)
                                            {
                                                _11435 = _11392 >= _11388.z;
                                            }
                                            else
                                            {
                                                _11435 = _11427;
                                            }
                                            float _16900;
                                            float _16905;
                                            float _16910;
                                            int _16915;
                                            if (_11435)
                                            {
                                                bool _11441 = _11216.y > 0.0;
                                                float _16906;
                                                if (_11441)
                                                {
                                                    _16906 = _11216.z;
                                                }
                                                else
                                                {
                                                    _16906 = -_11216.z;
                                                }
                                                _16915 = _11441 ? 2 : 3;
                                                _16910 = _11392;
                                                _16905 = _16906;
                                                _16900 = _11216.x;
                                            }
                                            else
                                            {
                                                bool _11459 = _11216.z > 0.0;
                                                float _16902;
                                                if (_11459)
                                                {
                                                    _16902 = _11216.x;
                                                }
                                                else
                                                {
                                                    _16902 = -_11216.x;
                                                }
                                                _16915 = _11459 ? 4 : 5;
                                                _16910 = _11388.z;
                                                _16905 = -_11216.y;
                                                _16900 = _16902;
                                            }
                                            _16913 = _16915;
                                            _16908 = _16910;
                                            _16903 = _16905;
                                            _16898 = _16900;
                                        }
                                        float2 _11484 = (float2(_16898, _16903) / float2(2.0 * _16908)) + float2(0.5);
                                        _11484.y = 1.0 - _11484.y;
                                        float3 _11240 = float3(fast::clamp(fma(_11484, float2(0.03125), _11079), _11144, _11150), _11129);
                                        float _16918;
                                        do
                                        {
                                            if (_16913 == 0)
                                            {
                                                _16918 = spvDepthCast(_2043).sample_compare(_2043Smplr, _11240.xy, _11129);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16913 == 1)
                                                {
                                                    _16918 = spvDepthCast(_2054).sample_compare(_2054Smplr, _11240.xy, _11129);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16913 == 2)
                                                    {
                                                        _16918 = spvDepthCast(_2065).sample_compare(_2065Smplr, _11240.xy, _11129);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16913 == 3)
                                                        {
                                                            _16918 = spvDepthCast(_2076).sample_compare(_2076Smplr, _11240.xy, _11129);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16913 == 4)
                                                            {
                                                                _16918 = spvDepthCast(_2087).sample_compare(_2087Smplr, _11240.xy, _11129);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16918 = spvDepthCast(_2094).sample_compare(_2094Smplr, _11240.xy, _11129);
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
                                        _11244 = _16897 + _16918;
                                    }
                                    _16935 = _16897 / float(_11170);
                                    break;
                                } while(false);
                                if (_16935 <= 0.0)
                                {
                                    _17062 = _16608;
                                    _17061 = _16605;
                                    break;
                                }
                                bool _10937 = !_10900;
                                bool _10943;
                                if (_10937)
                                {
                                    _10943 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10943 = _10937;
                                }
                                float _17048;
                                if (_10943)
                                {
                                    float _17015;
                                    do
                                    {
                                        float3 _11578 = fast::normalize(float3(dot(_10889, _3566._m4), dot(_10889, _3566._m5), dot(_10889, _3566._m3)));
                                        float2 _11591 = ((_11578.xy / float2(fast::max(_11578.z, 0.100000001490116119384765625))) * _4184) * _4184;
                                        float _11597 = length(_11591) / exp2(_3583.y);
                                        float _11699 = fast::clamp((_11597 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11699 <= 0.0)
                                        {
                                            _17015 = 1.0;
                                            break;
                                        }
                                        float3 _11706 = float3(_16243, 1.0);
                                        float4 _11708 = _984.sample(_984Smplr, _11706.xy, uint(rint(_11706.z)), level(_3583.y));
                                        float _11709 = _11708.w;
                                        float _11610 = 1.0 - _11709;
                                        float _11613 = _11699 * _11610;
                                        float _11630 = fast::clamp(ceil(((_11597 * _11613) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _11647 = float3((_11591 * _11613) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _11610) / float3(_11630);
                                        float _17010;
                                        float3 _17013;
                                        _17013 = float3(_16243, _11709);
                                        _17010 = 0.0;
                                        int _17009 = 0;
                                        for (;;)
                                        {
                                            bool _11659 = _17009 < int(_11630);
                                            bool _11665;
                                            if (_11659)
                                            {
                                                _11665 = (_17010 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11665 = _11659;
                                            }
                                            if (_11665)
                                            {
                                                float3 _11669 = _17013 + _11647;
                                                float3 _11716 = float3(_11669.xy, 1.0);
                                                _17013 = _11669;
                                                _17010 = fast::max(_17010, _984.sample(_984Smplr, _11716.xy, uint(rint(_11716.z)), level(_3583.y)).w - _11669.z);
                                                _17009++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17015 = fast::clamp(fma(-_17010, 32.0, 1.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10950 = _16935 * _17015;
                                    if (_10950 <= 0.0)
                                    {
                                        _17062 = _16608;
                                        _17061 = _16605;
                                        break;
                                    }
                                    _17048 = _10950;
                                }
                                else
                                {
                                    _17048 = _16935;
                                }
                                _17062 = _16608 + ((_11009 * _16877) * _17048);
                                _17061 = _16605 + (((_11009 * _17048) * _16582.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10889 + _3571), _16583)), _16582.w));
                                break;
                            } while(false);
                            _18067 = _17062;
                            _18066 = _17061;
                        }
                        else
                        {
                            _18067 = _16608;
                            _18066 = _16605;
                        }
                    }
                    float3 _16659;
                    do
                    {
                        float4 _11839 = _1368.sample(_1368Smplr, _3566._m7);
                        float3 _11847 = ((_11839.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11765 = length(_11847);
                        if (_11765 == 0.0)
                        {
                            _16659 = _16608;
                            break;
                        }
                        float _11791 = _11765 * ((dot(_3566._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11847)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11791 == 0.0)
                        {
                            _16659 = _16608;
                            break;
                        }
                        float3 _11807 = (_3566._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11862 = floor(_11807);
                        float3 _11865 = _11807 - _11862;
                        float3 _11873 = (_11865 * _11865) * (float3(3.0) - (_11865 * 2.0));
                        float3 _11947 = fract(_11862 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11956 = _11947 + float3(dot(_11947, _11947.yxz + float3(19.1900005340576171875)));
                        float _11958 = _11956.x;
                        float _11960 = _11956.y;
                        float _11963 = _11956.z;
                        float3 _11990 = fract((_11862 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11999 = _11990 + float3(dot(_11990, _11990.yxz + float3(19.1900005340576171875)));
                        float _12001 = _11999.x;
                        float _12003 = _11999.y;
                        float _12006 = _11999.z;
                        float _11887 = _11873.x;
                        float3 _12033 = fract((_11862 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12042 = _12033 + float3(dot(_12033, _12033.yxz + float3(19.1900005340576171875)));
                        float _12044 = _12042.x;
                        float _12046 = _12042.y;
                        float _12049 = _12042.z;
                        float3 _12076 = fract((_11862 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12085 = _12076 + float3(dot(_12076, _12076.yxz + float3(19.1900005340576171875)));
                        float _12087 = _12085.x;
                        float _12089 = _12085.y;
                        float _12092 = _12085.z;
                        float _11905 = _11873.z;
                        float3 _12119 = fract((_11862 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12128 = _12119 + float3(dot(_12119, _12119.yxz + float3(19.1900005340576171875)));
                        float _12130 = _12128.x;
                        float _12132 = _12128.y;
                        float _12135 = _12128.z;
                        float3 _12162 = fract((_11862 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12171 = _12162 + float3(dot(_12162, _12162.yxz + float3(19.1900005340576171875)));
                        float _12173 = _12171.x;
                        float _12175 = _12171.y;
                        float _12178 = _12171.z;
                        float3 _12205 = fract((_11862 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12214 = _12205 + float3(dot(_12205, _12205.yxz + float3(19.1900005340576171875)));
                        float _12216 = _12214.x;
                        float _12218 = _12214.y;
                        float _12221 = _12214.z;
                        float3 _12248 = fract((_11862 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12257 = _12248 + float3(dot(_12248, _12248.yxz + float3(19.1900005340576171875)));
                        float _12259 = _12257.x;
                        float _12261 = _12257.y;
                        float _12264 = _12257.z;
                        float _11942 = mix(mix(mix(dot(_11865, float3(-1.0) + (fract(float3((_11958 + _11960) * _11963, (_11958 + _11963) * _11960, (_11960 + _11963) * _11958)) * 2.0)), dot(_11865 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12001 + _12003) * _12006, (_12001 + _12006) * _12003, (_12003 + _12006) * _12001)) * 2.0)), _11887), mix(dot(_11865 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12044 + _12046) * _12049, (_12044 + _12049) * _12046, (_12046 + _12049) * _12044)) * 2.0)), dot(_11865 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12087 + _12089) * _12092, (_12087 + _12092) * _12089, (_12089 + _12092) * _12087)) * 2.0)), _11887), _11905), mix(mix(dot(_11865 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12130 + _12132) * _12135, (_12130 + _12135) * _12132, (_12132 + _12135) * _12130)) * 2.0)), dot(_11865 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12173 + _12175) * _12178, (_12173 + _12178) * _12175, (_12175 + _12178) * _12173)) * 2.0)), _11887), mix(dot(_11865 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12216 + _12218) * _12221, (_12216 + _12221) * _12218, (_12218 + _12221) * _12216)) * 2.0)), dot(_11865 - float3(1.0), float3(-1.0) + (fract(float3((_12259 + _12261) * _12264, (_12259 + _12264) * _12261, (_12261 + _12264) * _12259)) * 2.0)), _11887), _11905), _11873.y);
                        _16659 = _16608 + fast::max(float3(0.0), ((_9767 + _16608) * _11791) * fast::clamp(powr(1.019999980926513671875 - abs(_11942), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _9345 = float3(_9311);
                    _16665 = mix(_9767, _3566._m9, _9345);
                    _16664 = mix(_16659, _3566._m10, _9345);
                    _16663 = _16605 * (1.0 - _9311);
                }
                else
                {
                    _16665 = _3566._m9;
                    _16664 = _3566._m10;
                    _16663 = float3(0.0);
                }
                bool _12314 = (_1007._m7 & 112) != int(0u);
                bool _12318 = (_1007._m7 & 8) != int(0u);
                bool _12321 = _1007._m14 != 0;
                float _12459 = 1.0 - fast::clamp(_9309 * 0.001953125, 0.0, 1.0);
                float3 _16678;
                float3 _16679;
                _16679 = _16664;
                _16678 = _16663;
                float3 _18080;
                float3 _18081;
                float _18145;
                float _16733;
                for (int _16677 = 0; _16677 < _335._m27; _16733 = _18145, _16679 = _18081, _16678 = _18080, _16677++)
                {
                    float3 _12343 = fast::normalize(_335._m2 * float4(_335._m29[_16677]._m0.xyz, 0.0)).xyz;
                    float _12347 = dot(_12343, _16583);
                    float _16701;
                    if ((_12314 || _12318) || _12321)
                    {
                        _16701 = abs(_12347);
                    }
                    else
                    {
                        _16701 = fast::max(0.0, _12347);
                    }
                    if (_16701 <= 0.0)
                    {
                        _18145 = _16733;
                        _18081 = _16679;
                        _18080 = _16678;
                        continue;
                    }
                    float _16769;
                    if (_335._m29[_16677]._m5 > 0.0)
                    {
                        float _12503 = mix(1.0, _1561.sample(_1561Smplr, (((_3566._m0.xy + (_335._m41.xy * (_335._m41.z - _3566._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16677]._m5 * fast::clamp(fma(-(_3566._m0.z - _335._m41.z), _335._m41.w, 1.0), 0.0, 1.0));
                        if (_12503 <= 0.0)
                        {
                            _18145 = _16733;
                            _18081 = _16679;
                            _18080 = _16678;
                            continue;
                        }
                        _16769 = _12503;
                    }
                    else
                    {
                        _16769 = 1.0;
                    }
                    float3 _12383 = fast::normalize(_3566._m1);
                    float _16728;
                    do
                    {
                        if (_335._m29[_16677]._m3 == 0)
                        {
                            _16728 = 1.0;
                            break;
                        }
                        float2 _12555 = float2(1.0) / float2(int3(_1677.get_width(), _1677.get_height(), _1677.get_array_size()).xy);
                        bool _16720;
                        float _16729;
                        int _16704 = 0;
                        for (;;)
                        {
                            if (_16704 < _335._m29[_16677]._m3)
                            {
                                int _12638 = _16704 / 4;
                                int _12640 = spvSMod(_16704, 4);
                                float4 _12656 = _335._m29[_16677]._m7[_16704] * float4(_3566._m0 + (_12383 * _335._m29[_16677]._m2[_12638][_12640]), 1.0);
                                float _12660 = fma(_12656.x, 0.5, 0.5);
                                float _12664 = fma(-_12656.y, 0.5, 0.5);
                                float _12666 = _12656.z;
                                float3 _12667 = float3(_12660, _12664, _12666);
                                float _18271 = -_12555.x;
                                float _12684 = fma(_18271, 2.0, fast::min(fast::min(_12660, _12664), fast::min(1.0 - _12660, 1.0 - _12664)));
                                if (!(_12684 >= 0.0))
                                {
                                    _16704++;
                                    continue;
                                }
                                float _12732 = float(_335._m29[_16677]._m4 + _16704);
                                int _16705;
                                float _16706;
                                _16706 = 0.0;
                                _16705 = -1;
                                float _16727;
                                for (; _16705 <= 1; _16706 = _16727, _16705++)
                                {
                                    _16727 = _16706;
                                    for (int _16725 = -1; _16725 <= 1; )
                                    {
                                        float4 _12759 = float4(fma(float2(float(_16705), float(_16725)), _12555, _12667.xy), _12732, _12666);
                                        _16727 += spvDepthCast(_1677).sample_compare(_1677Smplr, _12759.xy, uint(rint(_12759.z)), _12666);
                                        _16725++;
                                        continue;
                                    }
                                }
                                float _12773 = _16706 * 0.111111111938953399658203125;
                                int _12704 = _16704 + 1;
                                bool _12710 = _335._m29[_16677]._m6 > 0.0;
                                float _16707;
                                if ((_12704 == _335._m29[_16677]._m3) && _12710)
                                {
                                    _16707 = mix(1.0, _12773, fast::clamp(_12684 / _335._m29[_16677]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16707 = _12773;
                                }
                                float _12580 = _12684 * 10.0;
                                bool _12582 = _12580 < 1.0;
                                bool _12589;
                                if (_12582)
                                {
                                    _12589 = _12704 < _335._m29[_16677]._m3;
                                }
                                else
                                {
                                    _12589 = _12582;
                                }
                                float _16717;
                                if (_12589)
                                {
                                    float4 _12798 = _335._m29[_16677]._m7[_12704] * float4(_3566._m0 + (_12383 * _335._m29[_16677]._m2[_12704 / 4][spvSMod(_12704, 4)]), 1.0);
                                    float _12802 = fma(_12798.x, 0.5, 0.5);
                                    float _12806 = fma(-_12798.y, 0.5, 0.5);
                                    float _12808 = _12798.z;
                                    float3 _12809 = float3(_12802, _12806, _12808);
                                    float _12826 = fma(_18271, 2.0, fast::min(fast::min(_12802, _12806), fast::min(1.0 - _12802, 1.0 - _12806)));
                                    float _16718;
                                    if (_12826 >= 0.0)
                                    {
                                        float _12874 = float(_335._m29[_16677]._m4 + _12704);
                                        int _16712;
                                        float _16713;
                                        _16713 = 0.0;
                                        _16712 = -1;
                                        float _16724;
                                        for (; _16712 <= 1; _16713 = _16724, _16712++)
                                        {
                                            _16724 = _16713;
                                            for (int _16722 = -1; _16722 <= 1; )
                                            {
                                                float4 _12901 = float4(fma(float2(float(_16712), float(_16722)), _12555, _12809.xy), _12874, _12808);
                                                _16724 += spvDepthCast(_1677).sample_compare(_1677Smplr, _12901.xy, uint(rint(_12901.z)), _12808);
                                                _16722++;
                                                continue;
                                            }
                                        }
                                        float _12915 = _16713 * 0.111111111938953399658203125;
                                        float _16714;
                                        if (((_16704 + 2) == _335._m29[_16677]._m3) && _12710)
                                        {
                                            _16714 = mix(1.0, _12915, fast::clamp(_12826 / _335._m29[_16677]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16714 = _12915;
                                        }
                                        _16718 = mix(_16714, _16707, _12580);
                                    }
                                    else
                                    {
                                        float _16719;
                                        if (_12710)
                                        {
                                            _16719 = mix(1.0, _16707, _12580);
                                        }
                                        else
                                        {
                                            _16719 = _16707;
                                        }
                                        _16718 = _16719;
                                    }
                                    _16717 = _16718;
                                }
                                else
                                {
                                    _16717 = _16707;
                                }
                                _16729 = _16717;
                                _16720 = true;
                                break;
                            }
                            else
                            {
                                _16729 = _16733;
                                _16720 = false;
                                break;
                            }
                        }
                        if (_16720)
                        {
                            _16728 = _16729;
                            break;
                        }
                        _16728 = 1.0;
                        break;
                    } while(false);
                    float _12389 = _16769 * _16728;
                    if (_12389 <= 0.0)
                    {
                        _18145 = _16728;
                        _18081 = _16679;
                        _18080 = _16678;
                        continue;
                    }
                    bool _12395 = !_12321;
                    bool _12401;
                    if (_12395)
                    {
                        _12401 = _335._m19 != 0;
                    }
                    else
                    {
                        _12401 = _12395;
                    }
                    bool _12407;
                    if (_12401)
                    {
                        _12407 = _4184 != 0.0;
                    }
                    else
                    {
                        _12407 = _12401;
                    }
                    float _16867;
                    if (_12407 && (_12459 > 0.0))
                    {
                        float _16822;
                        do
                        {
                            float3 _12953 = fast::normalize(float3(dot(_12343, _3566._m4), dot(_12343, _3566._m5), dot(_12343, _3566._m3)));
                            float2 _12966 = ((_12953.xy / float2(fast::max(_12953.z, 0.100000001490116119384765625))) * _4184) * _4184;
                            float _12972 = length(_12966) / exp2(_3583.y);
                            float _13074 = fast::clamp((_12972 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_13074 <= 0.0)
                            {
                                _16822 = 1.0;
                                break;
                            }
                            float3 _13081 = float3(_16243, 1.0);
                            float4 _13083 = _984.sample(_984Smplr, _13081.xy, uint(rint(_13081.z)), level(_3583.y));
                            float _13084 = _13083.w;
                            float _12985 = 1.0 - _13084;
                            float _12988 = _13074 * _12985;
                            float _13005 = fast::clamp(ceil(((_12972 * _12988) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                            float3 _13022 = float3((_12966 * _12988) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _12985) / float3(_13005);
                            float _16817;
                            float3 _16820;
                            _16820 = float3(_16243, _13084);
                            _16817 = 0.0;
                            int _16816 = 0;
                            for (;;)
                            {
                                bool _13034 = _16816 < int(_13005);
                                bool _13040;
                                if (_13034)
                                {
                                    _13040 = (_16817 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _13040 = _13034;
                                }
                                if (_13040)
                                {
                                    float3 _13044 = _16820 + _13022;
                                    float3 _13091 = float3(_13044.xy, 1.0);
                                    _16820 = _13044;
                                    _16817 = fast::max(_16817, _984.sample(_984Smplr, _13091.xy, uint(rint(_13091.z)), level(_3583.y)).w - _13044.z);
                                    _16816++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _16822 = fast::clamp(fma(-_16817, 32.0, 1.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _12419 = _12389 * mix(1.0, _16822, _12459);
                        if (_12419 <= 0.0)
                        {
                            _18145 = _16728;
                            _18081 = _16679;
                            _18080 = _16678;
                            continue;
                        }
                        _16867 = _12419;
                    }
                    else
                    {
                        _16867 = _12389;
                    }
                    float3 _13114 = (_335._m29[_16677]._m1.xyz * _335._m29[_16677]._m1.w) * _335._m13;
                    float3 _13127 = powr(fast::max(mix(float3(dot(_13114, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13114, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18145 = _16728;
                    _18081 = _16679 + ((_13127 * _16701) * _16867);
                    _18080 = _16678 + (((_13127 * _16867) * _16582.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12343 + _3571), _16583)), _16582.w));
                }
                float4 _4011 = out.m_3500;
                float3 _13175 = powr(fast::max(fma(powr(fast::max(_4011.xyz, float3(0.0)), float3(2.2000000476837158203125)), mix(float3(1.0), _16665 + _16679, float3(_1007._m19)), _16678 * _1007._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3500.x = _13175.x;
                out.m_3500.y = _13175.y;
                out.m_3500.z = _13175.z;
            }
            if ((_1007._m14 & 262144) == 262144)
            {
                float4 _4036 = out.m_3500;
                float3 _4038 = _4036.xyz + (_16269.xyz * _1007._m20);
                out.m_3500.x = _4038.x;
                out.m_3500.y = _4038.y;
                out.m_3500.z = _4038.z;
            }
            float4 _4046 = out.m_3500;
            float _13266 = _335._m6.w * _335._m34;
            float3 _13341 = -(transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz);
            float _13293 = _13341.z;
            float _13297 = fast::min(_13293, _3566._m0.z);
            float _13301 = fast::max(_13293, _3566._m0.z);
            float _13304 = _13301 - _13297;
            float _16683;
            if (_13304 > 1.0)
            {
                _16683 = fma(_335._m37, exp((-fast::max(fast::max(_13297, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13301, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::min(_13301, _335._m35) - fast::min(_13297, _335._m35)) / _13304;
            }
            else
            {
                _16683 = exp((-fast::max(fma(0.5, _13297 + _13301, -_335._m35), 0.0)) / _335._m37);
            }
            float _13279 = smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3576 * mix(_16683, 1.0, _335._m36));
            float _16688;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _16688 = 0.0;
                    break;
                }
                float _16684;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _16684 = 0.0;
                        break;
                    }
                    _16684 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13341, _3566._m0));
                    break;
                } while(false);
                float _16687;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _16687 = 0.0;
                        break;
                    }
                    float _16686;
                    _16686 = 0.0;
                    for (int _16685 = 0; _16685 < 16; )
                    {
                        float2 _13508 = mix(_13341.xy, _3566._m0.xy, float2((float(_16685) + 0.5) * 0.0625));
                        float2 _13519 = fast::min(_13508 - _335._m8.xy, _335._m8.zw - _13508);
                        _16686 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13519.x, _13519.y)));
                        _16685++;
                        continue;
                    }
                    _16687 = 1.0 - exp(-(((_16686 * 0.375) * distance(_13341.xy, _3566._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _16688 = _335._m6.w * fast::max(_16684, _16687);
                break;
            } while(false);
            float _16695;
            if ((_1007._m14 & 16777216) == 16777216)
            {
                _16695 = 1.0 - smoothstep(_1007._m24, _1007._m25, _3576);
            }
            else
            {
                _16695 = 1.0;
            }
            float4 _16700;
            if (_1007._m26 < 0.0)
            {
                if (_16695 < 0.5)
                {
                    discard_fragment();
                }
                float3 _13217 = mix(_4046.xyz, _335._m6.xyz, float3(_13266 * _13279));
                float4 _16163 = _4046;
                _16163.x = _13217.x;
                _16163.y = _13217.y;
                _16163.z = _13217.z;
                float3 _13559 = fast::normalize(_3566._m0 - _13341);
                float4 _13593 = _907.sample(_907Smplr, float3(-_13559.x, _13559.yz));
                float _13616 = fast::max(dot(_13559, _335._m31.xyz), 0.0);
                float _13620 = 1.0 - abs(_13559.z);
                float _16697;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16697 = 0.0;
                        break;
                    }
                    float3 _13675 = fast::normalize(_13559);
                    float _13677 = _13675.z;
                    float _16696;
                    if (_13677 > 0.0)
                    {
                        _16696 = fast::clamp(fma(_335._m37, exp((-fast::max(fast::max(_13293, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::max(_335._m35 - _13293, 0.0)) / (_13677 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16696 = 1.0;
                    }
                    _16697 = (_13266 * (1.0 - smoothstep(0.0, _335._m7.z, _13677))) * mix(_16696, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _13230 = mix(_16163.xyz, mix(fma(_13593.xyz, _335._m30.xyz, _335._m33.xyz * fma((((_13616 * _13616) * _13616) * _13616) * _13620, _13620, 0.5 * powr(_13616, 64.0))), _335._m6.xyz, float3(fast::max(_16697, _335._m6.w * _335._m30.w))), float3(_16688));
                float4 _16176 = _16163;
                _16176.x = _13230.x;
                _16176.y = _13230.y;
                _16176.z = _13230.z;
                _16700 = _16176;
            }
            else
            {
                _16700 = mix(float4(_1007._m26, _1007._m26, _1007._m26, _1007._m27), _4046, float4((fma(-_13266, _13279, 1.0) * (1.0 - _16688)) * _16695));
            }
            out.m_3500 = _16700;
        }
        if (_335._m26 == 1)
        {
            float3 _17464;
            do
            {
                int3 _13804 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13831 = (((((_13804.z * int(_335._m5._m3.y)) + _13804.y) * int(_335._m5._m3.x)) + _13804.x) * 2) + 1;
                if (_1294._m0[_13831] < 3)
                {
                    _17464 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1294._m0[_13831] < 6)
                    {
                        _17464 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1294._m0[_13831] < 9)
                        {
                            _17464 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17464 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3500.x = _17464.x;
            out.m_3500.y = _17464.y;
            out.m_3500.z = _17464.z;
        }
        break;
    } while(false);
    return out;
}


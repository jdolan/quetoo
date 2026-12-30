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

constant float _16208 = {};
constant float3 _16212 = {};
constant float4 _16222 = {};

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

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2900& _2902 [[buffer(1)]], constant _1005& _1007 [[buffer(2)]], const device _2863& _2865 [[buffer(3)]], const device _2893& _2895 [[buffer(4)]], const device _1292& _1294 [[buffer(5)]], const device _1309& _1311 [[buffer(6)]], texture2d_array<float> _984 [[texture(0)]], texture2d<float> _2043 [[texture(1)]], texture2d<float> _2054 [[texture(2)]], texture2d<float> _2065 [[texture(3)]], texture2d<float> _2076 [[texture(4)]], texture2d<float> _2087 [[texture(5)]], texture2d<float> _2094 [[texture(6)]], texture3d<float> _1368 [[texture(7)]], texture3d<float> _1383 [[texture(8)]], texturecube<float> _907 [[texture(9)]], texture2d<float> _1140 [[texture(10)]], texture2d<float> _1144 [[texture(11)]], texture2d<float> _3836 [[texture(12)]], texture2d_array<float> _3547 [[texture(13)]], texture2d_array<float> _1677 [[texture(14)]], texture2d<float> _1561 [[texture(15)]], sampler _984Smplr [[sampler(0)]], sampler _2043Smplr [[sampler(1)]], sampler _2054Smplr [[sampler(2)]], sampler _2065Smplr [[sampler(3)]], sampler _2076Smplr [[sampler(4)]], sampler _2087Smplr [[sampler(5)]], sampler _2094Smplr [[sampler(6)]], sampler _1368Smplr [[sampler(7)]], sampler _1383Smplr [[sampler(8)]], sampler _907Smplr [[sampler(9)]], sampler _1140Smplr [[sampler(10)]], sampler _1144Smplr [[sampler(11)]], sampler _3836Smplr [[sampler(12)]], sampler _3547Smplr [[sampler(13)]], sampler _1677Smplr [[sampler(14)]], sampler _1561Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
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
            float2 _18092;
            if (_2902._m3 != 0)
            {
                float2 _15642 = _3537;
                _15642.x = 1.0 - _3537.x;
                _18092 = _15642;
            }
            else
            {
                _18092 = _3537;
            }
            float3 _3555 = float3(_18092, float(_2902._m2));
            out.m_3500 = float4(_3547.sample(_3547Smplr, _3555.xy, uint(rint(_3555.z))).xyz, 1.0);
            break;
        }
        float _4199;
        float3 _3571 = fast::normalize(-_3566._m2);
        float _3576 = length(_3566._m2);
        float2 _3583;
        _3583.x = _984.calculate_clamped_lod(_984Smplr, _3566._m6);
        _3583.y = _984.calculate_unclamped_lod(_984Smplr, _3566._m6);
        float2 _16260;
        do
        {
            _4199 = _1007._m12;
            if (_4199 == 0.0)
            {
                _16260 = _3566._m6;
                break;
            }
            float _4398 = 1.0 - fast::clamp((_3576 - _335._m17) * 0.001953125, 0.0, 1.0);
            if (_4398 <= 0.0)
            {
                _16260 = _3566._m6;
                break;
            }
            float3 _4231 = fast::normalize(_3571 * float3x3(_3566._m4, _3566._m5, _3566._m3));
            float2 _4244 = ((_4231.xy / float2(fast::max(_4231.z, 0.100000001490116119384765625))) * _4199) * _4199;
            float _4250 = length(_4244) / exp2(_3583.y);
            float _4254 = fast::clamp((_4250 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4398;
            if (_4254 <= 0.0)
            {
                _16260 = _3566._m6;
                break;
            }
            float _4274 = fast::clamp(ceil(((_4250 * _4254) * 2.0) * _335._m20), 1.0, 64.0 * _335._m20);
            float2 _4284 = (_4244 * _4254) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy));
            float2 _4287 = _4284 / float2(_4274);
            float _4289 = 1.0 / _4274;
            float2 _4299 = _3566._m6 + (_4284 * (1.0 - _1007._m13));
            float3 _4423 = float3(_4299, 1.0);
            float _4416 = 1.0 - _984.sample(_984Smplr, _4423.xy, uint(rint(_4423.z)), level(_3583.y)).w;
            float _16246;
            float _16247;
            float _16250;
            float _16252;
            float2 _16256;
            float2 _16258;
            float2 _16258_copy;
            _16258 = _4299;
            _16256 = _4299;
            _16252 = 0.0;
            _16250 = _4416;
            _16247 = _4416;
            _16246 = 0.0;
            for (int _16245 = 0; (_16245 < int(_4274)) && (_16246 < _16247); )
            {
                float2 _4323 = _16258 - _4287;
                float3 _4441 = float3(_4323, 1.0);
                _16258_copy = _16258;
                _16258 = _4323;
                _16256 = _16258_copy;
                _16252 = _16246;
                _16250 = _16247;
                _16247 = 1.0 - _984.sample(_984Smplr, _4441.xy, uint(rint(_4441.z)), level(_3583.y)).w;
                _16246 += _4289;
                _16245++;
                continue;
            }
            float _16249;
            float _16251;
            float _16253;
            float _16254;
            float2 _16255;
            float2 _16257;
            _16257 = _16258;
            _16255 = _16256;
            _16254 = _16246;
            _16253 = _16247;
            _16251 = _16252;
            _16249 = _16250;
            for (int _16248 = 0; _16248 < _335._m22; )
            {
                float2 _4344 = _16255 + _16257;
                float2 _4345 = _4344 * 0.5;
                float _4348 = _16251 + _16254;
                float _4349 = _4348 * 0.5;
                float3 _4459 = float3(_4345, 1.0);
                float _4452 = 1.0 - _984.sample(_984Smplr, _4459.xy, uint(rint(_4459.z)), level(_3583.y)).w;
                bool _4356 = _4349 < _4452;
                bool2 _18336 = bool2(_4356);
                _16257 = select(_4345, _16257, _18336);
                _16255 = select(_16255, _4345, _18336);
                _16254 = _4356 ? _16254 : _4349;
                _16253 = _4356 ? _16253 : _4452;
                _16251 = _4356 ? _4349 : _16251;
                _16249 = _4356 ? _4452 : _16249;
                _16248++;
                continue;
            }
            float _4372 = _16249 - _16251;
            _16260 = mix(_16255, _16257, float2(fast::clamp(_4372 / fast::max(_4372 - (_16253 - _16254), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3505)
        {
            float3 _4469 = float3(_16260, 0.0);
            float4 _4470 = _984.sample(_984Smplr, _4469.xy, uint(rint(_4469.z)));
            if ((_1007._m7 & 1024) == 1024)
            {
                if (_4470.w < _1007._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17330;
            if (_335._m26 == 2)
            {
                float3 _17328;
                do
                {
                    int3 _4530 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4557 = (((((_4530.z * int(_335._m5._m3.y)) + _4530.y) * int(_335._m5._m3.x)) + _4530.x) * 2) + 1;
                    if (_1294._m0[_4557] < 3)
                    {
                        _17328 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1294._m0[_4557] < 6)
                        {
                            _17328 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1294._m0[_4557] < 9)
                            {
                                _17328 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17328 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4479 = _17328 * (0.5 + dot(_4470.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15649 = _4470;
                _15649.x = _4479.x;
                _15649.y = _4479.y;
                _15649.z = _4479.z;
                _17330 = _15649;
            }
            else
            {
                _17330 = _4470;
            }
            out.m_3500 = _17330;
            out.m_3500 *= _3566._m8;
            float _4575 = _3576 - _335._m17;
            float _4577 = fast::clamp(_4575 * 0.0078125, 0.0, 1.0);
            bool _4582 = _4577 < 1.0;
            float4 _17392;
            float3 _17393;
            if ((_335._m27 > 0) || _4582)
            {
                float4 _17386;
                float3 _17387;
                if ((_1007._m14 & 131072) == 131072)
                {
                    _17387 = fast::normalize(_3566._m3);
                    _17386 = float4(_17330.xyz, powr(1.0 + _1007._m11, 4.0));
                }
                else
                {
                    float3 _4714 = float3(_16260, 1.0);
                    float3 _4725 = float3(_1007._m9, _1007._m9, 1.0);
                    float3 _4749 = float3(_16260, 2.0);
                    float4 _4750 = _984.sample(_984Smplr, _4749.xy, uint(rint(_4749.z)));
                    float2 _4782;
                    _4782.x = _984.calculate_clamped_lod(_984Smplr, _16260);
                    _4782.y = _984.calculate_unclamped_lod(_984Smplr, _16260);
                    float _4804 = powr(fma(_1007._m11, _4750.w, 1.0), 4.0);
                    _17387 = fast::normalize(float3x3(_3566._m4, _3566._m5, _3566._m3) * (((_984.sample(_984Smplr, _4714.xy, uint(rint(_4714.z))).xyz * 2.0) - float3(1.0)) * _4725));
                    _17386 = float4(_4750.xyz * _1007._m10, _4804 * fast::min(1.0 / fma(_4804, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4714.xy, uint(rint(_4714.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4725), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_4804, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _4714.xy, uint(rint(_4714.z)), level(fast::max(1.0, _4782.x))).xyz * 2.0) - float3(1.0)) * _4725), 0.0, 1.0)) - 1.0, 1.0)));
                }
                float3 _4856 = powr(fast::max(_17386.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15664 = _17386;
                _15664.x = _4856.x;
                _15664.y = _4856.y;
                _15664.z = _4856.z;
                _17393 = _17387;
                _17392 = _15664;
            }
            else
            {
                _17393 = _16212;
                _17392 = _16222;
            }
            float3 _17473;
            float3 _17474;
            float3 _17475;
            if (_4582)
            {
                float _4864 = fract(sin(dot(_3566._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4597 = sin(_4864);
                float _4599 = cos(_4864);
                float3 _4979 = fast::normalize(_3566._m1);
                float _5001 = fma(0.5, _4979.z, 0.5);
                float4 _5038 = _1383.sample(_1383Smplr, _3566._m7);
                float _5010 = fast::max(0.25, _5038.y) * fma(-_5038.x, _335._m16, 1.0);
                float3 _17404;
                _17404 = float3(0.0);
                for (int _17403 = 0; _17403 < _335._m27; )
                {
                    float3 _5098 = (_335._m29[_17403]._m1.xyz * _335._m29[_17403]._m1.w) * _335._m13;
                    _17404 += (powr(fast::max(mix(float3(dot(_5098, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5098, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17403]._m0.z, 0.0));
                    _17403++;
                    continue;
                }
                float3 _5033 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _4979, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _5010, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _5001)) + (((_17404 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5010), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _5001));
                float3 _17416;
                float3 _17419;
                if (_335._m23 == 0)
                {
                    int3 _5139 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _5160 = ((((_5139.z * int(_335._m5._m3.y)) + _5139.y) * int(_335._m5._m3.x)) + _5139.x) * 2;
                    int _5166 = _5160 + 1;
                    float3 _17417;
                    float3 _17420;
                    _17420 = float3(0.0);
                    _17417 = float3(0.0);
                    float3 _18060;
                    float3 _18061;
                    for (int _17405 = 0; _17405 < _1294._m0[_5166]; _17420 = _18061, _17417 = _18060, _17405++)
                    {
                        int _4909 = _1294._m0[_5160] + _17405;
                        do
                        {
                            float3 _5206 = _2865._m1[_1311._m0[_4909]]._m0.xyz - _3566._m0;
                            float _5215 = fast::clamp(1.0 - (length(_5206) / _2865._m1[_1311._m0[_4909]]._m0.w), 0.0, 1.0);
                            if (_5215 <= 0.0)
                            {
                                _18061 = _17420;
                                _18060 = _17417;
                                break;
                            }
                            float3 _5229 = fast::normalize(_335._m2 * float4(_5206, 0.0)).xyz;
                            bool _5240 = _1007._m14 != 0;
                            float _5244 = dot(_5229, _17393);
                            float _17876;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _5240)
                            {
                                _17876 = abs(_5244);
                            }
                            else
                            {
                                _17876 = fast::max(0.0, _5244);
                            }
                            if ((_5215 * _17876) <= 0.0)
                            {
                                _18061 = _17420;
                                _18060 = _17417;
                                break;
                            }
                            float3 _5336 = (_2865._m1[_1311._m0[_4909]]._m1.xyz * _2865._m1[_1311._m0[_4909]]._m1.w) * _335._m13;
                            float3 _5349 = powr(fast::max(mix(float3(dot(_5336, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5336, float3(_335._m14)) * _5215, float3(0.0)), float3(2.2000000476837158203125));
                            float _17934;
                            do
                            {
                                if (_2865._m1[_1311._m0[_4909]]._m2.x < 0.0)
                                {
                                    _17934 = 1.0;
                                    break;
                                }
                                float2 _5412 = float2(int2(_2043.get_width(), _2043.get_height()));
                                float2 _5419 = _2865._m1[_1311._m0[_4909]]._m2 / _5412;
                                float3 _5429 = _3566._m0 - _2865._m1[_1311._m0[_4909]]._m0.xyz;
                                float _5441 = ((_2865._m1[_1311._m0[_4909]]._m0.w * 3.0) * (length(_5429) / _2865._m1[_1311._m0[_4909]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5463 = (_3566._m0 + ((_3566._m1 * _5441) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_5429)), 0.0)))) - _2865._m1[_1311._m0[_4909]]._m0.xyz;
                                float _5469 = length(_5463) / _2865._m1[_1311._m0[_4909]]._m0.w;
                                float3 _5600 = abs(_5463);
                                float _5602 = _5600.x;
                                float _5604 = _5600.y;
                                bool _5605 = _5602 >= _5604;
                                bool _5613;
                                if (_5605)
                                {
                                    _5613 = _5602 >= _5600.z;
                                }
                                else
                                {
                                    _5613 = _5605;
                                }
                                int _17879;
                                if (_5613)
                                {
                                    _17879 = (_5463.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5639 = _5604 >= _5602;
                                    bool _5647;
                                    if (_5639)
                                    {
                                        _5647 = _5604 >= _5600.z;
                                    }
                                    else
                                    {
                                        _5647 = _5639;
                                    }
                                    int _17881;
                                    if (_5647)
                                    {
                                        _17881 = (_5463.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17881 = (_5463.z > 0.0) ? 4 : 5;
                                    }
                                    _17879 = _17881;
                                }
                                float3 _17884;
                                float3 _17889;
                                if (_17879 == 0)
                                {
                                    _17889 = float3(0.0, -1.0, 0.0);
                                    _17884 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17885;
                                    float3 _17890;
                                    if (_17879 == 1)
                                    {
                                        _17890 = float3(0.0, -1.0, 0.0);
                                        _17885 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17886;
                                        float3 _17891;
                                        if (_17879 == 2)
                                        {
                                            _17891 = float3(0.0, 0.0, 1.0);
                                            _17886 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5711 = _17879 == 3;
                                            float3 _17887;
                                            if (_5711)
                                            {
                                                _17887 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17887 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17879 == 4));
                                            }
                                            _17891 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5711));
                                            _17886 = _17887;
                                        }
                                        _17890 = _17891;
                                        _17885 = _17886;
                                    }
                                    _17889 = _17890;
                                    _17884 = _17885;
                                }
                                float2 _5481 = float2(0.5) / _5412;
                                float2 _5484 = _5419 + _5481;
                                float2 _5490 = (_5419 + float2(0.03125)) - _5481;
                                float _5497 = _5215 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                int _17894;
                                if (_5497 > 0.300000011920928955078125)
                                {
                                    _17894 = 1;
                                }
                                else
                                {
                                    _17894 = (_5497 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5510 = max(1, (_335._m18 / _17894));
                                float _17896;
                                _17896 = 0.0;
                                float _5584;
                                for (int _17895 = 0; _17895 < _5510; _17896 = _5584, _17895++)
                                {
                                    float3 _5556 = _5463 + (((_17884 * fma(_4599, _2310[_17895].x, -(_4597 * _2310[_17895].y))) - (_17889 * fma(_4597, _2310[_17895].x, _4599 * _2310[_17895].y))) * _5441);
                                    float3 _5728 = abs(_5556);
                                    float _5730 = _5728.x;
                                    float _5732 = _5728.y;
                                    bool _5733 = _5730 >= _5732;
                                    bool _5741;
                                    if (_5733)
                                    {
                                        _5741 = _5730 >= _5728.z;
                                    }
                                    else
                                    {
                                        _5741 = _5733;
                                    }
                                    float _17897;
                                    float _17902;
                                    float _17907;
                                    int _17912;
                                    if (_5741)
                                    {
                                        bool _5747 = _5556.x > 0.0;
                                        float _17898;
                                        if (_5747)
                                        {
                                            _17898 = -_5556.z;
                                        }
                                        else
                                        {
                                            _17898 = _5556.z;
                                        }
                                        _17912 = _5747 ? 0 : 1;
                                        _17907 = _5730;
                                        _17902 = -_5556.y;
                                        _17897 = _17898;
                                    }
                                    else
                                    {
                                        bool _5767 = _5732 >= _5730;
                                        bool _5775;
                                        if (_5767)
                                        {
                                            _5775 = _5732 >= _5728.z;
                                        }
                                        else
                                        {
                                            _5775 = _5767;
                                        }
                                        float _17899;
                                        float _17904;
                                        float _17909;
                                        int _17914;
                                        if (_5775)
                                        {
                                            bool _5781 = _5556.y > 0.0;
                                            float _17905;
                                            if (_5781)
                                            {
                                                _17905 = _5556.z;
                                            }
                                            else
                                            {
                                                _17905 = -_5556.z;
                                            }
                                            _17914 = _5781 ? 2 : 3;
                                            _17909 = _5732;
                                            _17904 = _17905;
                                            _17899 = _5556.x;
                                        }
                                        else
                                        {
                                            bool _5799 = _5556.z > 0.0;
                                            float _17901;
                                            if (_5799)
                                            {
                                                _17901 = _5556.x;
                                            }
                                            else
                                            {
                                                _17901 = -_5556.x;
                                            }
                                            _17914 = _5799 ? 4 : 5;
                                            _17909 = _5728.z;
                                            _17904 = -_5556.y;
                                            _17899 = _17901;
                                        }
                                        _17912 = _17914;
                                        _17907 = _17909;
                                        _17902 = _17904;
                                        _17897 = _17899;
                                    }
                                    float2 _5824 = (float2(_17897, _17902) / float2(2.0 * _17907)) + float2(0.5);
                                    _5824.y = 1.0 - _5824.y;
                                    float3 _5580 = float3(fast::clamp(fma(_5824, float2(0.03125), _5419), _5484, _5490), _5469);
                                    float _17917;
                                    do
                                    {
                                        if (_17912 == 0)
                                        {
                                            _17917 = spvDepthCast(_2043).sample_compare(_2043Smplr, _5580.xy, _5469);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17912 == 1)
                                            {
                                                _17917 = spvDepthCast(_2054).sample_compare(_2054Smplr, _5580.xy, _5469);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17912 == 2)
                                                {
                                                    _17917 = spvDepthCast(_2065).sample_compare(_2065Smplr, _5580.xy, _5469);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17912 == 3)
                                                    {
                                                        _17917 = spvDepthCast(_2076).sample_compare(_2076Smplr, _5580.xy, _5469);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17912 == 4)
                                                        {
                                                            _17917 = spvDepthCast(_2087).sample_compare(_2087Smplr, _5580.xy, _5469);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17917 = spvDepthCast(_2094).sample_compare(_2094Smplr, _5580.xy, _5469);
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
                                    _5584 = _17896 + _17917;
                                }
                                _17934 = _17896 / float(_5510);
                                break;
                            } while(false);
                            if (_17934 <= 0.0)
                            {
                                _18061 = _17420;
                                _18060 = _17417;
                                break;
                            }
                            bool _5277 = !_5240;
                            bool _5283;
                            if (_5277)
                            {
                                _5283 = _335._m19 != 0;
                            }
                            else
                            {
                                _5283 = _5277;
                            }
                            float _18047;
                            if (_5283)
                            {
                                float _18014;
                                do
                                {
                                    float3 _5918 = fast::normalize(float3(dot(_5229, _3566._m4), dot(_5229, _3566._m5), dot(_5229, _3566._m3)));
                                    float2 _5931 = ((_5918.xy / float2(fast::max(_5918.z, 0.100000001490116119384765625))) * _4199) * _4199;
                                    float _5937 = length(_5931) / exp2(_3583.y);
                                    float _6039 = fast::clamp((_5937 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6039 <= 0.0)
                                    {
                                        _18014 = 1.0;
                                        break;
                                    }
                                    float3 _6046 = float3(_16260, 1.0);
                                    float4 _6048 = _984.sample(_984Smplr, _6046.xy, uint(rint(_6046.z)), level(_3583.y));
                                    float _6049 = _6048.w;
                                    float _5950 = 1.0 - _6049;
                                    float _5953 = _6039 * _5950;
                                    float _5970 = fast::clamp(ceil(((_5937 * _5953) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _5987 = float3((_5931 * _5953) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _5950) / float3(_5970);
                                    float _18009;
                                    float3 _18012;
                                    _18012 = float3(_16260, _6049);
                                    _18009 = 0.0;
                                    int _18008 = 0;
                                    for (;;)
                                    {
                                        bool _5999 = _18008 < int(_5970);
                                        bool _6005;
                                        if (_5999)
                                        {
                                            _6005 = (_18009 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6005 = _5999;
                                        }
                                        if (_6005)
                                        {
                                            float3 _6009 = _18012 + _5987;
                                            float3 _6056 = float3(_6009.xy, 1.0);
                                            _18012 = _6009;
                                            _18009 = fast::max(_18009, _984.sample(_984Smplr, _6056.xy, uint(rint(_6056.z)), level(_3583.y)).w - _6009.z);
                                            _18008++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18014 = fast::clamp(fma(-_18009, 32.0, 1.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5290 = _17934 * _18014;
                                if (_5290 <= 0.0)
                                {
                                    _18061 = _17420;
                                    _18060 = _17417;
                                    break;
                                }
                                _18047 = _5290;
                            }
                            else
                            {
                                _18047 = _17934;
                            }
                            _18061 = _17420 + ((_5349 * _17876) * _18047);
                            _18060 = _17417 + (((_5349 * _18047) * _17392.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5229 + _3571), _17393)), _17392.w));
                            break;
                        } while(false);
                    }
                    _17419 = _17420;
                    _17416 = _17417;
                }
                else
                {
                    _17419 = float3(0.0);
                    _17416 = float3(0.0);
                }
                float3 _17415;
                float3 _17418;
                _17418 = _17419;
                _17415 = _17416;
                spvUnsafeArray<uint4, 4> _4877;
                float3 _18190;
                float3 _18191;
                for (int _17406 = 0; _17406 < _2895._m0; _17418 = _18191, _17415 = _18190, _17406++)
                {
                    _4877[0] = _2902._m1[0];
                    _4877[1] = _2902._m1[1];
                    _4877[2] = _2902._m1[2];
                    _4877[3] = _2902._m1[3];
                    if ((_4877[_17406 >> 7][(_17406 >> 5) & 3] & (1u << uint(_17406 & 31))) != 0u)
                    {
                        float3 _17843;
                        float3 _17844;
                        do
                        {
                            float3 _6132 = _2895._m1[_17406]._m0.xyz - _3566._m0;
                            float _6141 = fast::clamp(1.0 - (length(_6132) / _2895._m1[_17406]._m0.w), 0.0, 1.0);
                            if (_6141 <= 0.0)
                            {
                                _17844 = _17418;
                                _17843 = _17415;
                                break;
                            }
                            float3 _6155 = fast::normalize(_335._m2 * float4(_6132, 0.0)).xyz;
                            bool _6166 = _1007._m14 != 0;
                            float _6170 = dot(_6155, _17393);
                            float _17659;
                            if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _6166)
                            {
                                _17659 = abs(_6170);
                            }
                            else
                            {
                                _17659 = fast::max(0.0, _6170);
                            }
                            if ((_6141 * _17659) <= 0.0)
                            {
                                _17844 = _17418;
                                _17843 = _17415;
                                break;
                            }
                            float3 _6262 = (_2895._m1[_17406]._m1.xyz * _2895._m1[_17406]._m1.w) * _335._m13;
                            float3 _6275 = powr(fast::max(mix(float3(dot(_6262, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6262, float3(_335._m14)) * _6141, float3(0.0)), float3(2.2000000476837158203125));
                            float _17717;
                            do
                            {
                                if (_2895._m1[_17406]._m2.x < 0.0)
                                {
                                    _17717 = 1.0;
                                    break;
                                }
                                float2 _6338 = float2(int2(_2043.get_width(), _2043.get_height()));
                                float2 _6345 = _2895._m1[_17406]._m2 / _6338;
                                float3 _6355 = _3566._m0 - _2895._m1[_17406]._m0.xyz;
                                float _6367 = ((_2895._m1[_17406]._m0.w * 3.0) * (length(_6355) / _2895._m1[_17406]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6389 = (_3566._m0 + ((_3566._m1 * _6367) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_6355)), 0.0)))) - _2895._m1[_17406]._m0.xyz;
                                float _6395 = length(_6389) / _2895._m1[_17406]._m0.w;
                                float3 _6526 = abs(_6389);
                                float _6528 = _6526.x;
                                float _6530 = _6526.y;
                                bool _6531 = _6528 >= _6530;
                                bool _6539;
                                if (_6531)
                                {
                                    _6539 = _6528 >= _6526.z;
                                }
                                else
                                {
                                    _6539 = _6531;
                                }
                                int _17662;
                                if (_6539)
                                {
                                    _17662 = (_6389.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6565 = _6530 >= _6528;
                                    bool _6573;
                                    if (_6565)
                                    {
                                        _6573 = _6530 >= _6526.z;
                                    }
                                    else
                                    {
                                        _6573 = _6565;
                                    }
                                    int _17664;
                                    if (_6573)
                                    {
                                        _17664 = (_6389.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17664 = (_6389.z > 0.0) ? 4 : 5;
                                    }
                                    _17662 = _17664;
                                }
                                float3 _17667;
                                float3 _17672;
                                if (_17662 == 0)
                                {
                                    _17672 = float3(0.0, -1.0, 0.0);
                                    _17667 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17668;
                                    float3 _17673;
                                    if (_17662 == 1)
                                    {
                                        _17673 = float3(0.0, -1.0, 0.0);
                                        _17668 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17669;
                                        float3 _17674;
                                        if (_17662 == 2)
                                        {
                                            _17674 = float3(0.0, 0.0, 1.0);
                                            _17669 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6637 = _17662 == 3;
                                            float3 _17670;
                                            if (_6637)
                                            {
                                                _17670 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17670 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17662 == 4));
                                            }
                                            _17674 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6637));
                                            _17669 = _17670;
                                        }
                                        _17673 = _17674;
                                        _17668 = _17669;
                                    }
                                    _17672 = _17673;
                                    _17667 = _17668;
                                }
                                float2 _6407 = float2(0.5) / _6338;
                                float2 _6410 = _6345 + _6407;
                                float2 _6416 = (_6345 + float2(0.03125)) - _6407;
                                float _6423 = _6141 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                int _17677;
                                if (_6423 > 0.300000011920928955078125)
                                {
                                    _17677 = 1;
                                }
                                else
                                {
                                    _17677 = (_6423 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6436 = max(1, (_335._m18 / _17677));
                                float _17679;
                                _17679 = 0.0;
                                float _6510;
                                for (int _17678 = 0; _17678 < _6436; _17679 = _6510, _17678++)
                                {
                                    float3 _6482 = _6389 + (((_17667 * fma(_4599, _2310[_17678].x, -(_4597 * _2310[_17678].y))) - (_17672 * fma(_4597, _2310[_17678].x, _4599 * _2310[_17678].y))) * _6367);
                                    float3 _6654 = abs(_6482);
                                    float _6656 = _6654.x;
                                    float _6658 = _6654.y;
                                    bool _6659 = _6656 >= _6658;
                                    bool _6667;
                                    if (_6659)
                                    {
                                        _6667 = _6656 >= _6654.z;
                                    }
                                    else
                                    {
                                        _6667 = _6659;
                                    }
                                    float _17680;
                                    float _17685;
                                    float _17690;
                                    int _17695;
                                    if (_6667)
                                    {
                                        bool _6673 = _6482.x > 0.0;
                                        float _17681;
                                        if (_6673)
                                        {
                                            _17681 = -_6482.z;
                                        }
                                        else
                                        {
                                            _17681 = _6482.z;
                                        }
                                        _17695 = _6673 ? 0 : 1;
                                        _17690 = _6656;
                                        _17685 = -_6482.y;
                                        _17680 = _17681;
                                    }
                                    else
                                    {
                                        bool _6693 = _6658 >= _6656;
                                        bool _6701;
                                        if (_6693)
                                        {
                                            _6701 = _6658 >= _6654.z;
                                        }
                                        else
                                        {
                                            _6701 = _6693;
                                        }
                                        float _17682;
                                        float _17687;
                                        float _17692;
                                        int _17697;
                                        if (_6701)
                                        {
                                            bool _6707 = _6482.y > 0.0;
                                            float _17688;
                                            if (_6707)
                                            {
                                                _17688 = _6482.z;
                                            }
                                            else
                                            {
                                                _17688 = -_6482.z;
                                            }
                                            _17697 = _6707 ? 2 : 3;
                                            _17692 = _6658;
                                            _17687 = _17688;
                                            _17682 = _6482.x;
                                        }
                                        else
                                        {
                                            bool _6725 = _6482.z > 0.0;
                                            float _17684;
                                            if (_6725)
                                            {
                                                _17684 = _6482.x;
                                            }
                                            else
                                            {
                                                _17684 = -_6482.x;
                                            }
                                            _17697 = _6725 ? 4 : 5;
                                            _17692 = _6654.z;
                                            _17687 = -_6482.y;
                                            _17682 = _17684;
                                        }
                                        _17695 = _17697;
                                        _17690 = _17692;
                                        _17685 = _17687;
                                        _17680 = _17682;
                                    }
                                    float2 _6750 = (float2(_17680, _17685) / float2(2.0 * _17690)) + float2(0.5);
                                    _6750.y = 1.0 - _6750.y;
                                    float3 _6506 = float3(fast::clamp(fma(_6750, float2(0.03125), _6345), _6410, _6416), _6395);
                                    float _17700;
                                    do
                                    {
                                        if (_17695 == 0)
                                        {
                                            _17700 = spvDepthCast(_2043).sample_compare(_2043Smplr, _6506.xy, _6395);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17695 == 1)
                                            {
                                                _17700 = spvDepthCast(_2054).sample_compare(_2054Smplr, _6506.xy, _6395);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17695 == 2)
                                                {
                                                    _17700 = spvDepthCast(_2065).sample_compare(_2065Smplr, _6506.xy, _6395);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17695 == 3)
                                                    {
                                                        _17700 = spvDepthCast(_2076).sample_compare(_2076Smplr, _6506.xy, _6395);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17695 == 4)
                                                        {
                                                            _17700 = spvDepthCast(_2087).sample_compare(_2087Smplr, _6506.xy, _6395);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17700 = spvDepthCast(_2094).sample_compare(_2094Smplr, _6506.xy, _6395);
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
                                    _6510 = _17679 + _17700;
                                }
                                _17717 = _17679 / float(_6436);
                                break;
                            } while(false);
                            if (_17717 <= 0.0)
                            {
                                _17844 = _17418;
                                _17843 = _17415;
                                break;
                            }
                            bool _6203 = !_6166;
                            bool _6209;
                            if (_6203)
                            {
                                _6209 = _335._m19 != 0;
                            }
                            else
                            {
                                _6209 = _6203;
                            }
                            float _17830;
                            if (_6209)
                            {
                                float _17797;
                                do
                                {
                                    float3 _6844 = fast::normalize(float3(dot(_6155, _3566._m4), dot(_6155, _3566._m5), dot(_6155, _3566._m3)));
                                    float2 _6857 = ((_6844.xy / float2(fast::max(_6844.z, 0.100000001490116119384765625))) * _4199) * _4199;
                                    float _6863 = length(_6857) / exp2(_3583.y);
                                    float _6965 = fast::clamp((_6863 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6965 <= 0.0)
                                    {
                                        _17797 = 1.0;
                                        break;
                                    }
                                    float3 _6972 = float3(_16260, 1.0);
                                    float4 _6974 = _984.sample(_984Smplr, _6972.xy, uint(rint(_6972.z)), level(_3583.y));
                                    float _6975 = _6974.w;
                                    float _6876 = 1.0 - _6975;
                                    float _6879 = _6965 * _6876;
                                    float _6896 = fast::clamp(ceil(((_6863 * _6879) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                    float3 _6913 = float3((_6857 * _6879) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _6876) / float3(_6896);
                                    float _17792;
                                    float3 _17795;
                                    _17795 = float3(_16260, _6975);
                                    _17792 = 0.0;
                                    int _17791 = 0;
                                    for (;;)
                                    {
                                        bool _6925 = _17791 < int(_6896);
                                        bool _6931;
                                        if (_6925)
                                        {
                                            _6931 = (_17792 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6931 = _6925;
                                        }
                                        if (_6931)
                                        {
                                            float3 _6935 = _17795 + _6913;
                                            float3 _6982 = float3(_6935.xy, 1.0);
                                            _17795 = _6935;
                                            _17792 = fast::max(_17792, _984.sample(_984Smplr, _6982.xy, uint(rint(_6982.z)), level(_3583.y)).w - _6935.z);
                                            _17791++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _17797 = fast::clamp(fma(-_17792, 32.0, 1.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6216 = _17717 * _17797;
                                if (_6216 <= 0.0)
                                {
                                    _17844 = _17418;
                                    _17843 = _17415;
                                    break;
                                }
                                _17830 = _6216;
                            }
                            else
                            {
                                _17830 = _17717;
                            }
                            _17844 = _17418 + ((_6275 * _17659) * _17830);
                            _17843 = _17415 + (((_6275 * _17830) * _17392.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6155 + _3571), _17393)), _17392.w));
                            break;
                        } while(false);
                        _18191 = _17844;
                        _18190 = _17843;
                    }
                    else
                    {
                        _18191 = _17418;
                        _18190 = _17415;
                    }
                }
                float3 _17469;
                do
                {
                    float4 _7105 = _1368.sample(_1368Smplr, _3566._m7);
                    float3 _7113 = ((_7105.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _7031 = length(_7113);
                    if (_7031 == 0.0)
                    {
                        _17469 = _17418;
                        break;
                    }
                    float _7057 = _7031 * ((dot(_3566._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _7113)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7057 == 0.0)
                    {
                        _17469 = _17418;
                        break;
                    }
                    float3 _7073 = (_3566._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _7128 = floor(_7073);
                    float3 _7131 = _7073 - _7128;
                    float3 _7139 = (_7131 * _7131) * (float3(3.0) - (_7131 * 2.0));
                    float3 _7213 = fract(_7128 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7222 = _7213 + float3(dot(_7213, _7213.yxz + float3(19.1900005340576171875)));
                    float _7224 = _7222.x;
                    float _7226 = _7222.y;
                    float _7229 = _7222.z;
                    float3 _7256 = fract((_7128 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7265 = _7256 + float3(dot(_7256, _7256.yxz + float3(19.1900005340576171875)));
                    float _7267 = _7265.x;
                    float _7269 = _7265.y;
                    float _7272 = _7265.z;
                    float _7153 = _7139.x;
                    float3 _7299 = fract((_7128 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7308 = _7299 + float3(dot(_7299, _7299.yxz + float3(19.1900005340576171875)));
                    float _7310 = _7308.x;
                    float _7312 = _7308.y;
                    float _7315 = _7308.z;
                    float3 _7342 = fract((_7128 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7351 = _7342 + float3(dot(_7342, _7342.yxz + float3(19.1900005340576171875)));
                    float _7353 = _7351.x;
                    float _7355 = _7351.y;
                    float _7358 = _7351.z;
                    float _7171 = _7139.z;
                    float3 _7385 = fract((_7128 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7394 = _7385 + float3(dot(_7385, _7385.yxz + float3(19.1900005340576171875)));
                    float _7396 = _7394.x;
                    float _7398 = _7394.y;
                    float _7401 = _7394.z;
                    float3 _7428 = fract((_7128 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7437 = _7428 + float3(dot(_7428, _7428.yxz + float3(19.1900005340576171875)));
                    float _7439 = _7437.x;
                    float _7441 = _7437.y;
                    float _7444 = _7437.z;
                    float3 _7471 = fract((_7128 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7480 = _7471 + float3(dot(_7471, _7471.yxz + float3(19.1900005340576171875)));
                    float _7482 = _7480.x;
                    float _7484 = _7480.y;
                    float _7487 = _7480.z;
                    float3 _7514 = fract((_7128 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7523 = _7514 + float3(dot(_7514, _7514.yxz + float3(19.1900005340576171875)));
                    float _7525 = _7523.x;
                    float _7527 = _7523.y;
                    float _7530 = _7523.z;
                    float _7208 = mix(mix(mix(dot(_7131, float3(-1.0) + (fract(float3((_7224 + _7226) * _7229, (_7224 + _7229) * _7226, (_7226 + _7229) * _7224)) * 2.0)), dot(_7131 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7267 + _7269) * _7272, (_7267 + _7272) * _7269, (_7269 + _7272) * _7267)) * 2.0)), _7153), mix(dot(_7131 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7310 + _7312) * _7315, (_7310 + _7315) * _7312, (_7312 + _7315) * _7310)) * 2.0)), dot(_7131 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7353 + _7355) * _7358, (_7353 + _7358) * _7355, (_7355 + _7358) * _7353)) * 2.0)), _7153), _7171), mix(mix(dot(_7131 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7396 + _7398) * _7401, (_7396 + _7401) * _7398, (_7398 + _7401) * _7396)) * 2.0)), dot(_7131 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7439 + _7441) * _7444, (_7439 + _7444) * _7441, (_7441 + _7444) * _7439)) * 2.0)), _7153), mix(dot(_7131 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7482 + _7484) * _7487, (_7482 + _7487) * _7484, (_7484 + _7487) * _7482)) * 2.0)), dot(_7131 - float3(1.0), float3(-1.0) + (fract(float3((_7525 + _7527) * _7530, (_7525 + _7530) * _7527, (_7527 + _7530) * _7525)) * 2.0)), _7153), _7171), _7139.y);
                    _17469 = _17418 + fast::max(float3(0.0), ((_5033 + _17418) * _7057) * fast::clamp(powr(1.019999980926513671875 - abs(_7208), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _4611 = float3(_4577);
                _17475 = mix(_5033, _3566._m9, _4611);
                _17474 = mix(_17469, _3566._m10, _4611);
                _17473 = _17415 * (1.0 - _4577);
            }
            else
            {
                _17475 = _3566._m9;
                _17474 = _3566._m10;
                _17473 = float3(0.0);
            }
            bool _7580 = (_1007._m7 & 112) != int(0u);
            bool _7584 = (_1007._m7 & 8) != int(0u);
            bool _7587 = _1007._m14 != 0;
            float _7725 = 1.0 - fast::clamp(_4575 * 0.001953125, 0.0, 1.0);
            float3 _17488;
            float3 _17489;
            _17489 = _17474;
            _17488 = _17473;
            float3 _18204;
            float3 _18205;
            float _18269;
            float _17531;
            for (int _17487 = 0; _17487 < _335._m27; _17531 = _18269, _17489 = _18205, _17488 = _18204, _17487++)
            {
                float3 _7609 = fast::normalize(_335._m2 * float4(_335._m29[_17487]._m0.xyz, 0.0)).xyz;
                float _7613 = dot(_7609, _17393);
                float _17499;
                if ((_7580 || _7584) || _7587)
                {
                    _17499 = abs(_7613);
                }
                else
                {
                    _17499 = fast::max(0.0, _7613);
                }
                if (_17499 <= 0.0)
                {
                    _18269 = _17531;
                    _18205 = _17489;
                    _18204 = _17488;
                    continue;
                }
                float _17551;
                if (_335._m29[_17487]._m5 > 0.0)
                {
                    float _7769 = mix(1.0, _1561.sample(_1561Smplr, (((_3566._m0.xy + (_335._m41.xy * (_335._m41.z - _3566._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17487]._m5 * fast::clamp(fma(-(_3566._m0.z - _335._m41.z), _335._m41.w, 1.0), 0.0, 1.0));
                    if (_7769 <= 0.0)
                    {
                        _18269 = _17531;
                        _18205 = _17489;
                        _18204 = _17488;
                        continue;
                    }
                    _17551 = _7769;
                }
                else
                {
                    _17551 = 1.0;
                }
                float3 _7649 = fast::normalize(_3566._m1);
                float _17526;
                do
                {
                    if (_335._m29[_17487]._m3 == 0)
                    {
                        _17526 = 1.0;
                        break;
                    }
                    float2 _7821 = float2(1.0) / float2(int3(_1677.get_width(), _1677.get_height(), _1677.get_array_size()).xy);
                    bool _17518;
                    float _17527;
                    int _17502 = 0;
                    for (;;)
                    {
                        if (_17502 < _335._m29[_17487]._m3)
                        {
                            int _7904 = _17502 / 4;
                            int _7906 = spvSMod(_17502, 4);
                            float4 _7922 = _335._m29[_17487]._m7[_17502] * float4(_3566._m0 + (_7649 * _335._m29[_17487]._m2[_7904][_7906]), 1.0);
                            float _7926 = fma(_7922.x, 0.5, 0.5);
                            float _7930 = fma(-_7922.y, 0.5, 0.5);
                            float _7932 = _7922.z;
                            float3 _7933 = float3(_7926, _7930, _7932);
                            float _18325 = -_7821.x;
                            float _7950 = fma(_18325, 2.0, fast::min(fast::min(_7926, _7930), fast::min(1.0 - _7926, 1.0 - _7930)));
                            if (!(_7950 >= 0.0))
                            {
                                _17502++;
                                continue;
                            }
                            float _7998 = float(_335._m29[_17487]._m4 + _17502);
                            int _17503;
                            float _17504;
                            _17504 = 0.0;
                            _17503 = -1;
                            float _17525;
                            for (; _17503 <= 1; _17504 = _17525, _17503++)
                            {
                                _17525 = _17504;
                                for (int _17523 = -1; _17523 <= 1; )
                                {
                                    float4 _8025 = float4(fma(float2(float(_17503), float(_17523)), _7821, _7933.xy), _7998, _7932);
                                    _17525 += spvDepthCast(_1677).sample_compare(_1677Smplr, _8025.xy, uint(rint(_8025.z)), _7932);
                                    _17523++;
                                    continue;
                                }
                            }
                            float _8039 = _17504 * 0.111111111938953399658203125;
                            int _7970 = _17502 + 1;
                            bool _7976 = _335._m29[_17487]._m6 > 0.0;
                            float _17505;
                            if ((_7970 == _335._m29[_17487]._m3) && _7976)
                            {
                                _17505 = mix(1.0, _8039, fast::clamp(_7950 / _335._m29[_17487]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17505 = _8039;
                            }
                            float _7846 = _7950 * 10.0;
                            bool _7848 = _7846 < 1.0;
                            bool _7855;
                            if (_7848)
                            {
                                _7855 = _7970 < _335._m29[_17487]._m3;
                            }
                            else
                            {
                                _7855 = _7848;
                            }
                            float _17515;
                            if (_7855)
                            {
                                float4 _8064 = _335._m29[_17487]._m7[_7970] * float4(_3566._m0 + (_7649 * _335._m29[_17487]._m2[_7970 / 4][spvSMod(_7970, 4)]), 1.0);
                                float _8068 = fma(_8064.x, 0.5, 0.5);
                                float _8072 = fma(-_8064.y, 0.5, 0.5);
                                float _8074 = _8064.z;
                                float3 _8075 = float3(_8068, _8072, _8074);
                                float _8092 = fma(_18325, 2.0, fast::min(fast::min(_8068, _8072), fast::min(1.0 - _8068, 1.0 - _8072)));
                                float _17516;
                                if (_8092 >= 0.0)
                                {
                                    float _8140 = float(_335._m29[_17487]._m4 + _7970);
                                    int _17510;
                                    float _17511;
                                    _17511 = 0.0;
                                    _17510 = -1;
                                    float _17522;
                                    for (; _17510 <= 1; _17511 = _17522, _17510++)
                                    {
                                        _17522 = _17511;
                                        for (int _17520 = -1; _17520 <= 1; )
                                        {
                                            float4 _8167 = float4(fma(float2(float(_17510), float(_17520)), _7821, _8075.xy), _8140, _8074);
                                            _17522 += spvDepthCast(_1677).sample_compare(_1677Smplr, _8167.xy, uint(rint(_8167.z)), _8074);
                                            _17520++;
                                            continue;
                                        }
                                    }
                                    float _8181 = _17511 * 0.111111111938953399658203125;
                                    float _17512;
                                    if (((_17502 + 2) == _335._m29[_17487]._m3) && _7976)
                                    {
                                        _17512 = mix(1.0, _8181, fast::clamp(_8092 / _335._m29[_17487]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17512 = _8181;
                                    }
                                    _17516 = mix(_17512, _17505, _7846);
                                }
                                else
                                {
                                    float _17517;
                                    if (_7976)
                                    {
                                        _17517 = mix(1.0, _17505, _7846);
                                    }
                                    else
                                    {
                                        _17517 = _17505;
                                    }
                                    _17516 = _17517;
                                }
                                _17515 = _17516;
                            }
                            else
                            {
                                _17515 = _17505;
                            }
                            _17527 = _17515;
                            _17518 = true;
                            break;
                        }
                        else
                        {
                            _17527 = _17531;
                            _17518 = false;
                            break;
                        }
                    }
                    if (_17518)
                    {
                        _17526 = _17527;
                        break;
                    }
                    _17526 = 1.0;
                    break;
                } while(false);
                float _7655 = _17551 * _17526;
                if (_7655 <= 0.0)
                {
                    _18269 = _17526;
                    _18205 = _17489;
                    _18204 = _17488;
                    continue;
                }
                bool _7661 = !_7587;
                bool _7667;
                if (_7661)
                {
                    _7667 = _335._m19 != 0;
                }
                else
                {
                    _7667 = _7661;
                }
                bool _7673;
                if (_7667)
                {
                    _7673 = _4199 != 0.0;
                }
                else
                {
                    _7673 = _7667;
                }
                float _17649;
                if (_7673 && (_7725 > 0.0))
                {
                    float _17604;
                    do
                    {
                        float3 _8219 = fast::normalize(float3(dot(_7609, _3566._m4), dot(_7609, _3566._m5), dot(_7609, _3566._m3)));
                        float2 _8232 = ((_8219.xy / float2(fast::max(_8219.z, 0.100000001490116119384765625))) * _4199) * _4199;
                        float _8238 = length(_8232) / exp2(_3583.y);
                        float _8340 = fast::clamp((_8238 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                        if (_8340 <= 0.0)
                        {
                            _17604 = 1.0;
                            break;
                        }
                        float3 _8347 = float3(_16260, 1.0);
                        float4 _8349 = _984.sample(_984Smplr, _8347.xy, uint(rint(_8347.z)), level(_3583.y));
                        float _8350 = _8349.w;
                        float _8251 = 1.0 - _8350;
                        float _8254 = _8340 * _8251;
                        float _8271 = fast::clamp(ceil(((_8238 * _8254) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                        float3 _8288 = float3((_8232 * _8254) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _8251) / float3(_8271);
                        float _17599;
                        float3 _17602;
                        _17602 = float3(_16260, _8350);
                        _17599 = 0.0;
                        int _17598 = 0;
                        for (;;)
                        {
                            bool _8300 = _17598 < int(_8271);
                            bool _8306;
                            if (_8300)
                            {
                                _8306 = (_17599 * 32.0) < 1.0;
                            }
                            else
                            {
                                _8306 = _8300;
                            }
                            if (_8306)
                            {
                                float3 _8310 = _17602 + _8288;
                                float3 _8357 = float3(_8310.xy, 1.0);
                                _17602 = _8310;
                                _17599 = fast::max(_17599, _984.sample(_984Smplr, _8357.xy, uint(rint(_8357.z)), level(_3583.y)).w - _8310.z);
                                _17598++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        _17604 = fast::clamp(fma(-_17599, 32.0, 1.0), 0.0, 1.0);
                        break;
                    } while(false);
                    float _7685 = _7655 * mix(1.0, _17604, _7725);
                    if (_7685 <= 0.0)
                    {
                        _18269 = _17526;
                        _18205 = _17489;
                        _18204 = _17488;
                        continue;
                    }
                    _17649 = _7685;
                }
                else
                {
                    _17649 = _7655;
                }
                float3 _8380 = (_335._m29[_17487]._m1.xyz * _335._m29[_17487]._m1.w) * _335._m13;
                float3 _8393 = powr(fast::max(mix(float3(dot(_8380, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8380, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _18269 = _17526;
                _18205 = _17489 + ((_8393 * _17499) * _17649);
                _18204 = _17488 + (((_8393 * _17649) * _17392.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7609 + _3571), _17393)), _17392.w));
            }
            float4 _3656 = out.m_3500;
            float3 _8441 = powr(fast::max(fma(powr(fast::max(_3656.xyz, float3(0.0)), float3(2.2000000476837158203125)), _17475 + _17489, _17488), float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3500.x = _8441.x;
            out.m_3500.y = _8441.y;
            out.m_3500.z = _8441.z;
            float4 _3669 = out.m_3500;
            float _8449 = _335._m6.w * _335._m34;
            float3 _8524 = -(transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz);
            float _8476 = _8524.z;
            float _8480 = fast::min(_8476, _3566._m0.z);
            float _8484 = fast::max(_8476, _3566._m0.z);
            float _8487 = _8484 - _8480;
            float _17490;
            if (_8487 > 1.0)
            {
                _17490 = fma(_335._m37, exp((-fast::max(fast::max(_8480, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8484, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::min(_8484, _335._m35) - fast::min(_8480, _335._m35)) / _8487;
            }
            else
            {
                _17490 = exp((-fast::max(fma(0.5, _8480 + _8484, -_335._m35), 0.0)) / _335._m37);
            }
            float3 _3682 = mix(_3669.xyz, _335._m6.xyz, float3(_8449 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3576 * mix(_17490, 1.0, _335._m36))));
            out.m_3500.x = _3682.x;
            out.m_3500.y = _3682.y;
            out.m_3500.z = _3682.z;
            float _17495;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17495 = 0.0;
                    break;
                }
                float _17491;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17491 = 0.0;
                        break;
                    }
                    _17491 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8524, _3566._m0));
                    break;
                } while(false);
                float _17494;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17494 = 0.0;
                        break;
                    }
                    float _17493;
                    _17493 = 0.0;
                    for (int _17492 = 0; _17492 < 16; )
                    {
                        float2 _8691 = mix(_8524.xy, _3566._m0.xy, float2((float(_17492) + 0.5) * 0.0625));
                        float2 _8702 = fast::min(_8691 - _335._m8.xy, _335._m8.zw - _8691);
                        _17493 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8702.x, _8702.y)));
                        _17492++;
                        continue;
                    }
                    _17494 = 1.0 - exp(-(((_17493 * 0.375) * distance(_8524.xy, _3566._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17495 = _335._m6.w * fast::max(_17491, _17494);
                break;
            } while(false);
            if (_17495 > 0.0)
            {
                float4 _3698 = out.m_3500;
                float3 _8742 = fast::normalize(_3566._m0 - _8524);
                float4 _8776 = _907.sample(_907Smplr, float3(-_8742.x, _8742.yz));
                float _8799 = fast::max(dot(_8742, _335._m31.xyz), 0.0);
                float _8803 = 1.0 - abs(_8742.z);
                float _17497;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17497 = 0.0;
                        break;
                    }
                    float3 _8858 = fast::normalize(_8742);
                    float _8860 = _8858.z;
                    float _17496;
                    if (_8860 > 0.0)
                    {
                        _17496 = fast::clamp(fma(_335._m37, exp((-fast::max(fast::max(_8476, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::max(_335._m35 - _8476, 0.0)) / (_8860 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17496 = 1.0;
                    }
                    _17497 = (_8449 * (1.0 - smoothstep(0.0, _335._m7.z, _8860))) * mix(_17496, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3706 = mix(_3698.xyz, mix(fma(_8776.xyz, _335._m30.xyz, _335._m33.xyz * fma((((_8799 * _8799) * _8799) * _8799) * _8803, _8803, 0.5 * powr(_8799, 64.0))), _335._m6.xyz, float3(fast::max(_17497, _335._m6.w * _335._m30.w))), float3(_17495));
                out.m_3500.x = _3706.x;
                out.m_3500.y = _3706.y;
                out.m_3500.z = _3706.z;
            }
        }
        else
        {
            bool _3719 = (_1007._m14 & 6291456) != 0;
            bool _3725;
            if (_3719)
            {
                _3725 = _2902._m2 >= 0;
            }
            else
            {
                _3725 = _3719;
            }
            bool _3733;
            if (_3725)
            {
                _3733 = _2902._m3 != 0;
            }
            else
            {
                _3733 = _3725;
            }
            float2 _16263;
            if (_3725)
            {
                _16263 = gl_FragCoord.xy / float2(_335._m0.zw);
            }
            else
            {
                _16263 = _16260;
            }
            float2 _16270;
            if (_3733)
            {
                float2 _15902 = _16263;
                _15902.x = 1.0 - _16263.x;
                _16270 = _15902;
            }
            else
            {
                _16270 = _16263;
            }
            bool _3765;
            if (_3725)
            {
                _3765 = (_1007._m14 & 16384) == 16384;
            }
            else
            {
                _3765 = _3725;
            }
            float2 _16271;
            if (_3765)
            {
                float3 _3771 = fast::normalize(_3566._m3);
                float3 _8945 = float3(_16260, 1.0);
                float4 _8946 = _984.sample(_984Smplr, _8945.xy, uint(rint(_8945.z)));
                float2 _3803 = (fast::normalize(float3x3(_3566._m4, _3566._m5, _3771) * (((_8946.xyz * 2.0) - float3(1.0)) * float3(_1007._m9, _1007._m9, 1.0))) - _3771).xy * _1007._m23;
                float _3806 = -_3803.y;
                float2 _15905 = _3803;
                _15905.y = _3806;
                float2 _16267;
                if (_3733)
                {
                    _16267 = float2(-_3803.x, _3806);
                }
                else
                {
                    _16267 = _15905;
                }
                _16271 = _16270 + _16267;
            }
            else
            {
                _16271 = _16270;
            }
            float2 _16276;
            if ((_1007._m14 & 32768) == 32768)
            {
                float4 _3849 = _3836.sample(_3836Smplr, (select(_16271, _3566._m6, bool2(_3725)) + float2((float(_335._m11) * _1007._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _3855 = (_3849.xy - float2(0.5)) * _1007._m6.y;
                float2 _16277;
                if (_3725)
                {
                    float2 _3862 = dfdx(_3566._m6);
                    float2 _3866 = dfdy(_3566._m6);
                    float _3869 = _3862.x;
                    float _3871 = _3866.y;
                    float _3874 = _3866.x;
                    float _3876 = _3862.y;
                    float _3878 = fma(_3869, _3871, -(_3874 * _3876));
                    float2 _16278;
                    if (abs(_3878) > 9.9999999600419720025001879548654e-13)
                    {
                        float _3889 = _3855.x;
                        float _3894 = _3855.y;
                        float2 _3911 = float2(fma(_3871, _3889, -(_3874 * _3894)), fma(_3869, _3894, -(_3876 * _3889))) / float2(_3878);
                        float2 _16274;
                        if (_3733)
                        {
                            float2 _15923 = _3911;
                            _15923.x = -_3911.x;
                            _16274 = _15923;
                        }
                        else
                        {
                            _16274 = _3911;
                        }
                        _16278 = _16271 + (_16274 / float2(_335._m0.zw));
                    }
                    else
                    {
                        _16278 = _16271;
                    }
                    _16277 = _16278;
                }
                else
                {
                    _16277 = _16271 + _3855;
                }
                _16276 = _16277;
            }
            else
            {
                _16276 = _16271;
            }
            float4 _16282;
            if (_3725)
            {
                float3 _3941 = float3(_16276, float(_2902._m2));
                _16282 = float4(_3547.sample(_3547Smplr, _3941.xy, uint(rint(_3941.z))).xyz, 1.0);
            }
            else
            {
                float4 _16283;
                if ((_1007._m14 & 33554432) == 33554432)
                {
                    float3 _9017 = -(transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz);
                    float3 _8972 = fast::normalize(_3566._m0 - _9017);
                    float3 _8977 = faceforward(fast::normalize(_3566._m1), _8972, _3566._m1);
                    float _8982 = fast::clamp(1.0 + dot(_8977, _8972), 0.0, 1.0);
                    float3 _8985 = reflect(_8972, _8977);
                    float4 _9033 = _907.sample(_907Smplr, float3(-_8985.x, _8985.yz));
                    float _9056 = fast::max(dot(_8985, _335._m31.xyz), 0.0);
                    float _9060 = 1.0 - abs(_8985.z);
                    float _16281;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16281 = 0.0;
                            break;
                        }
                        float3 _9115 = fast::normalize(_8985);
                        float _9117 = _9115.z;
                        float _16280;
                        if (_9117 > 0.0)
                        {
                            float _9121 = _9017.z;
                            _16280 = fast::clamp(fma(_335._m37, exp((-fast::max(fast::max(_9121, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::max(_335._m35 - _9121, 0.0)) / (_9117 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16280 = 1.0;
                        }
                        _16281 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9117))) * mix(_16280, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16283 = float4(mix(fma(_9033.xyz, _335._m30.xyz, _335._m33.xyz * fma((((_9056 * _9056) * _9056) * _9056) * _9060, _9060, 0.5 * powr(_9056, 64.0))), _335._m6.xyz, float3(fast::max(_16281, _335._m6.w * _335._m30.w))), mix(0.07999999821186065673828125, 1.0, (((_8982 * _8982) * _8982) * _8982) * _8982));
                }
                else
                {
                    float4 _16279;
                    do
                    {
                        if ((_1007._m14 & 2048) == 2048)
                        {
                            _16279 = mix(_1140.sample(_1140Smplr, _16276), _1144.sample(_1144Smplr, _16276), float4(_1007._m21));
                            break;
                        }
                        _16279 = _1140.sample(_1140Smplr, _16276);
                        break;
                    } while(false);
                    _16283 = _16279;
                }
                _16282 = _16283;
            }
            float4 _3974 = _16282 * _3566._m8;
            float4 _16286;
            if (_335._m26 == 2)
            {
                float3 _16284;
                do
                {
                    int3 _9279 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9306 = (((((_9279.z * int(_335._m5._m3.y)) + _9279.y) * int(_335._m5._m3.x)) + _9279.x) * 2) + 1;
                    if (_1294._m0[_9306] < 3)
                    {
                        _16284 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1294._m0[_9306] < 6)
                        {
                            _16284 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1294._m0[_9306] < 9)
                            {
                                _16284 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16284 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9228 = _16284 * (0.5 + dot(_3974.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15935 = _3974;
                _15935.x = _9228.x;
                _15935.y = _9228.y;
                _15935.z = _9228.z;
                _16286 = _15935;
            }
            else
            {
                _16286 = _3974;
            }
            out.m_3500 = _16286;
            if ((_1007._m14 & 65536) == 65536)
            {
                float _9324 = _3576 - _335._m17;
                float _9326 = fast::clamp(_9324 * 0.0078125, 0.0, 1.0);
                bool _9331 = _9326 < 1.0;
                float4 _16599;
                float3 _16600;
                if ((_335._m27 > 0) || _9331)
                {
                    float4 _16593;
                    float3 _16594;
                    if ((_1007._m14 & 131072) == 131072)
                    {
                        _16594 = fast::normalize(_3566._m3);
                        _16593 = float4(_16286.xyz, powr(1.0 + _1007._m11, 4.0));
                    }
                    else
                    {
                        float3 _9463 = float3(_16260, 1.0);
                        float3 _9474 = float3(_1007._m9, _1007._m9, 1.0);
                        float3 _9498 = float3(_16260, 2.0);
                        float4 _9499 = _984.sample(_984Smplr, _9498.xy, uint(rint(_9498.z)));
                        float2 _9531;
                        _9531.x = _984.calculate_clamped_lod(_984Smplr, _16260);
                        _9531.y = _984.calculate_unclamped_lod(_984Smplr, _16260);
                        float _9553 = powr(fma(_1007._m11, _9499.w, 1.0), 4.0);
                        _16594 = fast::normalize(float3x3(_3566._m4, _3566._m5, _3566._m3) * (((_984.sample(_984Smplr, _9463.xy, uint(rint(_9463.z))).xyz * 2.0) - float3(1.0)) * _9474));
                        _16593 = float4(_9499.xyz * _1007._m10, _9553 * fast::min(1.0 / fma(_9553, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9463.xy, uint(rint(_9463.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9474), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_9553, (1.0 / fast::clamp(length(((_984.sample(_984Smplr, _9463.xy, uint(rint(_9463.z)), level(fast::max(1.0, _9531.x))).xyz * 2.0) - float3(1.0)) * _9474), 0.0, 1.0)) - 1.0, 1.0)));
                    }
                    float3 _9605 = powr(fast::max(_16593.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15950 = _16593;
                    _15950.x = _9605.x;
                    _15950.y = _9605.y;
                    _15950.z = _9605.z;
                    _16600 = _16594;
                    _16599 = _15950;
                }
                else
                {
                    _16600 = _16212;
                    _16599 = _16222;
                }
                float3 _16680;
                float3 _16681;
                float3 _16682;
                if (_9331)
                {
                    float _9613 = fract(sin(dot(_3566._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9346 = sin(_9613);
                    float _9348 = cos(_9613);
                    float3 _9728 = fast::normalize(_3566._m1);
                    float _9750 = fma(0.5, _9728.z, 0.5);
                    float4 _9787 = _1383.sample(_1383Smplr, _3566._m7);
                    float _9759 = fast::max(0.25, _9787.y) * fma(-_9787.x, _335._m16, 1.0);
                    float3 _16611;
                    _16611 = float3(0.0);
                    for (int _16610 = 0; _16610 < _335._m27; )
                    {
                        float3 _9847 = (_335._m29[_16610]._m1.xyz * _335._m29[_16610]._m1.w) * _335._m13;
                        _16611 += (powr(fast::max(mix(float3(dot(_9847, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9847, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16610]._m0.z, 0.0));
                        _16610++;
                        continue;
                    }
                    float3 _9782 = (powr(fast::max((powr(float3(2.0) + _907.sample(_907Smplr, _9728, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9759, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _9750)) + (((_16611 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9759), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _9750));
                    float3 _16623;
                    float3 _16626;
                    if (_335._m23 == 0)
                    {
                        int3 _9888 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9909 = ((((_9888.z * int(_335._m5._m3.y)) + _9888.y) * int(_335._m5._m3.x)) + _9888.x) * 2;
                        int _9915 = _9909 + 1;
                        float3 _16624;
                        float3 _16627;
                        _16627 = float3(0.0);
                        _16624 = float3(0.0);
                        float3 _17295;
                        float3 _17296;
                        for (int _16612 = 0; _16612 < _1294._m0[_9915]; _16627 = _17296, _16624 = _17295, _16612++)
                        {
                            int _9658 = _1294._m0[_9909] + _16612;
                            do
                            {
                                float3 _9955 = _2865._m1[_1311._m0[_9658]]._m0.xyz - _3566._m0;
                                float _9964 = fast::clamp(1.0 - (length(_9955) / _2865._m1[_1311._m0[_9658]]._m0.w), 0.0, 1.0);
                                if (_9964 <= 0.0)
                                {
                                    _17296 = _16627;
                                    _17295 = _16624;
                                    break;
                                }
                                float3 _9978 = fast::normalize(_335._m2 * float4(_9955, 0.0)).xyz;
                                bool _9989 = _1007._m14 != 0;
                                float _9993 = dot(_9978, _16600);
                                float _17111;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _9989)
                                {
                                    _17111 = abs(_9993);
                                }
                                else
                                {
                                    _17111 = fast::max(0.0, _9993);
                                }
                                if ((_9964 * _17111) <= 0.0)
                                {
                                    _17296 = _16627;
                                    _17295 = _16624;
                                    break;
                                }
                                float3 _10085 = (_2865._m1[_1311._m0[_9658]]._m1.xyz * _2865._m1[_1311._m0[_9658]]._m1.w) * _335._m13;
                                float3 _10098 = powr(fast::max(mix(float3(dot(_10085, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10085, float3(_335._m14)) * _9964, float3(0.0)), float3(2.2000000476837158203125));
                                float _17169;
                                do
                                {
                                    if (_2865._m1[_1311._m0[_9658]]._m2.x < 0.0)
                                    {
                                        _17169 = 1.0;
                                        break;
                                    }
                                    float2 _10161 = float2(int2(_2043.get_width(), _2043.get_height()));
                                    float2 _10168 = _2865._m1[_1311._m0[_9658]]._m2 / _10161;
                                    float3 _10178 = _3566._m0 - _2865._m1[_1311._m0[_9658]]._m0.xyz;
                                    float _10190 = ((_2865._m1[_1311._m0[_9658]]._m0.w * 3.0) * (length(_10178) / _2865._m1[_1311._m0[_9658]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10212 = (_3566._m0 + ((_3566._m1 * _10190) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_10178)), 0.0)))) - _2865._m1[_1311._m0[_9658]]._m0.xyz;
                                    float _10218 = length(_10212) / _2865._m1[_1311._m0[_9658]]._m0.w;
                                    float3 _10349 = abs(_10212);
                                    float _10351 = _10349.x;
                                    float _10353 = _10349.y;
                                    bool _10354 = _10351 >= _10353;
                                    bool _10362;
                                    if (_10354)
                                    {
                                        _10362 = _10351 >= _10349.z;
                                    }
                                    else
                                    {
                                        _10362 = _10354;
                                    }
                                    int _17114;
                                    if (_10362)
                                    {
                                        _17114 = (_10212.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10388 = _10353 >= _10351;
                                        bool _10396;
                                        if (_10388)
                                        {
                                            _10396 = _10353 >= _10349.z;
                                        }
                                        else
                                        {
                                            _10396 = _10388;
                                        }
                                        int _17116;
                                        if (_10396)
                                        {
                                            _17116 = (_10212.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17116 = (_10212.z > 0.0) ? 4 : 5;
                                        }
                                        _17114 = _17116;
                                    }
                                    float3 _17119;
                                    float3 _17124;
                                    if (_17114 == 0)
                                    {
                                        _17124 = float3(0.0, -1.0, 0.0);
                                        _17119 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17120;
                                        float3 _17125;
                                        if (_17114 == 1)
                                        {
                                            _17125 = float3(0.0, -1.0, 0.0);
                                            _17120 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17121;
                                            float3 _17126;
                                            if (_17114 == 2)
                                            {
                                                _17126 = float3(0.0, 0.0, 1.0);
                                                _17121 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10460 = _17114 == 3;
                                                float3 _17122;
                                                if (_10460)
                                                {
                                                    _17122 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17122 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17114 == 4));
                                                }
                                                _17126 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10460));
                                                _17121 = _17122;
                                            }
                                            _17125 = _17126;
                                            _17120 = _17121;
                                        }
                                        _17124 = _17125;
                                        _17119 = _17120;
                                    }
                                    float2 _10230 = float2(0.5) / _10161;
                                    float2 _10233 = _10168 + _10230;
                                    float2 _10239 = (_10168 + float2(0.03125)) - _10230;
                                    float _10246 = _9964 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _17129;
                                    if (_10246 > 0.300000011920928955078125)
                                    {
                                        _17129 = 1;
                                    }
                                    else
                                    {
                                        _17129 = (_10246 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10259 = max(1, (_335._m18 / _17129));
                                    float _17131;
                                    _17131 = 0.0;
                                    float _10333;
                                    for (int _17130 = 0; _17130 < _10259; _17131 = _10333, _17130++)
                                    {
                                        float3 _10305 = _10212 + (((_17119 * fma(_9348, _2310[_17130].x, -(_9346 * _2310[_17130].y))) - (_17124 * fma(_9346, _2310[_17130].x, _9348 * _2310[_17130].y))) * _10190);
                                        float3 _10477 = abs(_10305);
                                        float _10479 = _10477.x;
                                        float _10481 = _10477.y;
                                        bool _10482 = _10479 >= _10481;
                                        bool _10490;
                                        if (_10482)
                                        {
                                            _10490 = _10479 >= _10477.z;
                                        }
                                        else
                                        {
                                            _10490 = _10482;
                                        }
                                        float _17132;
                                        float _17137;
                                        float _17142;
                                        int _17147;
                                        if (_10490)
                                        {
                                            bool _10496 = _10305.x > 0.0;
                                            float _17133;
                                            if (_10496)
                                            {
                                                _17133 = -_10305.z;
                                            }
                                            else
                                            {
                                                _17133 = _10305.z;
                                            }
                                            _17147 = _10496 ? 0 : 1;
                                            _17142 = _10479;
                                            _17137 = -_10305.y;
                                            _17132 = _17133;
                                        }
                                        else
                                        {
                                            bool _10516 = _10481 >= _10479;
                                            bool _10524;
                                            if (_10516)
                                            {
                                                _10524 = _10481 >= _10477.z;
                                            }
                                            else
                                            {
                                                _10524 = _10516;
                                            }
                                            float _17134;
                                            float _17139;
                                            float _17144;
                                            int _17149;
                                            if (_10524)
                                            {
                                                bool _10530 = _10305.y > 0.0;
                                                float _17140;
                                                if (_10530)
                                                {
                                                    _17140 = _10305.z;
                                                }
                                                else
                                                {
                                                    _17140 = -_10305.z;
                                                }
                                                _17149 = _10530 ? 2 : 3;
                                                _17144 = _10481;
                                                _17139 = _17140;
                                                _17134 = _10305.x;
                                            }
                                            else
                                            {
                                                bool _10548 = _10305.z > 0.0;
                                                float _17136;
                                                if (_10548)
                                                {
                                                    _17136 = _10305.x;
                                                }
                                                else
                                                {
                                                    _17136 = -_10305.x;
                                                }
                                                _17149 = _10548 ? 4 : 5;
                                                _17144 = _10477.z;
                                                _17139 = -_10305.y;
                                                _17134 = _17136;
                                            }
                                            _17147 = _17149;
                                            _17142 = _17144;
                                            _17137 = _17139;
                                            _17132 = _17134;
                                        }
                                        float2 _10573 = (float2(_17132, _17137) / float2(2.0 * _17142)) + float2(0.5);
                                        _10573.y = 1.0 - _10573.y;
                                        float3 _10329 = float3(fast::clamp(fma(_10573, float2(0.03125), _10168), _10233, _10239), _10218);
                                        float _17152;
                                        do
                                        {
                                            if (_17147 == 0)
                                            {
                                                _17152 = spvDepthCast(_2043).sample_compare(_2043Smplr, _10329.xy, _10218);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17147 == 1)
                                                {
                                                    _17152 = spvDepthCast(_2054).sample_compare(_2054Smplr, _10329.xy, _10218);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17147 == 2)
                                                    {
                                                        _17152 = spvDepthCast(_2065).sample_compare(_2065Smplr, _10329.xy, _10218);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17147 == 3)
                                                        {
                                                            _17152 = spvDepthCast(_2076).sample_compare(_2076Smplr, _10329.xy, _10218);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17147 == 4)
                                                            {
                                                                _17152 = spvDepthCast(_2087).sample_compare(_2087Smplr, _10329.xy, _10218);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17152 = spvDepthCast(_2094).sample_compare(_2094Smplr, _10329.xy, _10218);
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
                                        _10333 = _17131 + _17152;
                                    }
                                    _17169 = _17131 / float(_10259);
                                    break;
                                } while(false);
                                if (_17169 <= 0.0)
                                {
                                    _17296 = _16627;
                                    _17295 = _16624;
                                    break;
                                }
                                bool _10026 = !_9989;
                                bool _10032;
                                if (_10026)
                                {
                                    _10032 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10032 = _10026;
                                }
                                float _17282;
                                if (_10032)
                                {
                                    float _17249;
                                    do
                                    {
                                        float3 _10667 = fast::normalize(float3(dot(_9978, _3566._m4), dot(_9978, _3566._m5), dot(_9978, _3566._m3)));
                                        float2 _10680 = ((_10667.xy / float2(fast::max(_10667.z, 0.100000001490116119384765625))) * _4199) * _4199;
                                        float _10686 = length(_10680) / exp2(_3583.y);
                                        float _10788 = fast::clamp((_10686 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_10788 <= 0.0)
                                        {
                                            _17249 = 1.0;
                                            break;
                                        }
                                        float3 _10795 = float3(_16260, 1.0);
                                        float4 _10797 = _984.sample(_984Smplr, _10795.xy, uint(rint(_10795.z)), level(_3583.y));
                                        float _10798 = _10797.w;
                                        float _10699 = 1.0 - _10798;
                                        float _10702 = _10788 * _10699;
                                        float _10719 = fast::clamp(ceil(((_10686 * _10702) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _10736 = float3((_10680 * _10702) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _10699) / float3(_10719);
                                        float _17244;
                                        float3 _17247;
                                        _17247 = float3(_16260, _10798);
                                        _17244 = 0.0;
                                        int _17243 = 0;
                                        for (;;)
                                        {
                                            bool _10748 = _17243 < int(_10719);
                                            bool _10754;
                                            if (_10748)
                                            {
                                                _10754 = (_17244 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _10754 = _10748;
                                            }
                                            if (_10754)
                                            {
                                                float3 _10758 = _17247 + _10736;
                                                float3 _10805 = float3(_10758.xy, 1.0);
                                                _17247 = _10758;
                                                _17244 = fast::max(_17244, _984.sample(_984Smplr, _10805.xy, uint(rint(_10805.z)), level(_3583.y)).w - _10758.z);
                                                _17243++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17249 = fast::clamp(fma(-_17244, 32.0, 1.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10039 = _17169 * _17249;
                                    if (_10039 <= 0.0)
                                    {
                                        _17296 = _16627;
                                        _17295 = _16624;
                                        break;
                                    }
                                    _17282 = _10039;
                                }
                                else
                                {
                                    _17282 = _17169;
                                }
                                _17296 = _16627 + ((_10098 * _17111) * _17282);
                                _17295 = _16624 + (((_10098 * _17282) * _16599.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9978 + _3571), _16600)), _16599.w));
                                break;
                            } while(false);
                        }
                        _16626 = _16627;
                        _16623 = _16624;
                    }
                    else
                    {
                        _16626 = float3(0.0);
                        _16623 = float3(0.0);
                    }
                    float3 _16622;
                    float3 _16625;
                    _16625 = _16626;
                    _16622 = _16623;
                    spvUnsafeArray<uint4, 4> _9626;
                    float3 _18101;
                    float3 _18102;
                    for (int _16613 = 0; _16613 < _2895._m0; _16625 = _18102, _16622 = _18101, _16613++)
                    {
                        _9626[0] = _2902._m1[0];
                        _9626[1] = _2902._m1[1];
                        _9626[2] = _2902._m1[2];
                        _9626[3] = _2902._m1[3];
                        if ((_9626[_16613 >> 7][(_16613 >> 5) & 3] & (1u << uint(_16613 & 31))) != 0u)
                        {
                            float3 _17078;
                            float3 _17079;
                            do
                            {
                                float3 _10881 = _2895._m1[_16613]._m0.xyz - _3566._m0;
                                float _10890 = fast::clamp(1.0 - (length(_10881) / _2895._m1[_16613]._m0.w), 0.0, 1.0);
                                if (_10890 <= 0.0)
                                {
                                    _17079 = _16625;
                                    _17078 = _16622;
                                    break;
                                }
                                float3 _10904 = fast::normalize(_335._m2 * float4(_10881, 0.0)).xyz;
                                bool _10915 = _1007._m14 != 0;
                                float _10919 = dot(_10904, _16600);
                                float _16894;
                                if ((((_1007._m7 & 112) != int(0u)) || ((_1007._m7 & 8) != int(0u))) || _10915)
                                {
                                    _16894 = abs(_10919);
                                }
                                else
                                {
                                    _16894 = fast::max(0.0, _10919);
                                }
                                if ((_10890 * _16894) <= 0.0)
                                {
                                    _17079 = _16625;
                                    _17078 = _16622;
                                    break;
                                }
                                float3 _11011 = (_2895._m1[_16613]._m1.xyz * _2895._m1[_16613]._m1.w) * _335._m13;
                                float3 _11024 = powr(fast::max(mix(float3(dot(_11011, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11011, float3(_335._m14)) * _10890, float3(0.0)), float3(2.2000000476837158203125));
                                float _16952;
                                do
                                {
                                    if (_2895._m1[_16613]._m2.x < 0.0)
                                    {
                                        _16952 = 1.0;
                                        break;
                                    }
                                    float2 _11087 = float2(int2(_2043.get_width(), _2043.get_height()));
                                    float2 _11094 = _2895._m1[_16613]._m2 / _11087;
                                    float3 _11104 = _3566._m0 - _2895._m1[_16613]._m0.xyz;
                                    float _11116 = ((_2895._m1[_16613]._m0.w * 3.0) * (length(_11104) / _2895._m1[_16613]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11138 = (_3566._m0 + ((_3566._m1 * _11116) * (1.0 - fast::max(dot(_3566._m1, fast::normalize(-_11104)), 0.0)))) - _2895._m1[_16613]._m0.xyz;
                                    float _11144 = length(_11138) / _2895._m1[_16613]._m0.w;
                                    float3 _11275 = abs(_11138);
                                    float _11277 = _11275.x;
                                    float _11279 = _11275.y;
                                    bool _11280 = _11277 >= _11279;
                                    bool _11288;
                                    if (_11280)
                                    {
                                        _11288 = _11277 >= _11275.z;
                                    }
                                    else
                                    {
                                        _11288 = _11280;
                                    }
                                    int _16897;
                                    if (_11288)
                                    {
                                        _16897 = (_11138.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11314 = _11279 >= _11277;
                                        bool _11322;
                                        if (_11314)
                                        {
                                            _11322 = _11279 >= _11275.z;
                                        }
                                        else
                                        {
                                            _11322 = _11314;
                                        }
                                        int _16899;
                                        if (_11322)
                                        {
                                            _16899 = (_11138.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16899 = (_11138.z > 0.0) ? 4 : 5;
                                        }
                                        _16897 = _16899;
                                    }
                                    float3 _16902;
                                    float3 _16907;
                                    if (_16897 == 0)
                                    {
                                        _16907 = float3(0.0, -1.0, 0.0);
                                        _16902 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16903;
                                        float3 _16908;
                                        if (_16897 == 1)
                                        {
                                            _16908 = float3(0.0, -1.0, 0.0);
                                            _16903 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16904;
                                            float3 _16909;
                                            if (_16897 == 2)
                                            {
                                                _16909 = float3(0.0, 0.0, 1.0);
                                                _16904 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11386 = _16897 == 3;
                                                float3 _16905;
                                                if (_11386)
                                                {
                                                    _16905 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16905 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16897 == 4));
                                                }
                                                _16909 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11386));
                                                _16904 = _16905;
                                            }
                                            _16908 = _16909;
                                            _16903 = _16904;
                                        }
                                        _16907 = _16908;
                                        _16902 = _16903;
                                    }
                                    float2 _11156 = float2(0.5) / _11087;
                                    float2 _11159 = _11094 + _11156;
                                    float2 _11165 = (_11094 + float2(0.03125)) - _11156;
                                    float _11172 = _10890 * fast::clamp(fma(-_3576, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _16912;
                                    if (_11172 > 0.300000011920928955078125)
                                    {
                                        _16912 = 1;
                                    }
                                    else
                                    {
                                        _16912 = (_11172 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11185 = max(1, (_335._m18 / _16912));
                                    float _16914;
                                    _16914 = 0.0;
                                    float _11259;
                                    for (int _16913 = 0; _16913 < _11185; _16914 = _11259, _16913++)
                                    {
                                        float3 _11231 = _11138 + (((_16902 * fma(_9348, _2310[_16913].x, -(_9346 * _2310[_16913].y))) - (_16907 * fma(_9346, _2310[_16913].x, _9348 * _2310[_16913].y))) * _11116);
                                        float3 _11403 = abs(_11231);
                                        float _11405 = _11403.x;
                                        float _11407 = _11403.y;
                                        bool _11408 = _11405 >= _11407;
                                        bool _11416;
                                        if (_11408)
                                        {
                                            _11416 = _11405 >= _11403.z;
                                        }
                                        else
                                        {
                                            _11416 = _11408;
                                        }
                                        float _16915;
                                        float _16920;
                                        float _16925;
                                        int _16930;
                                        if (_11416)
                                        {
                                            bool _11422 = _11231.x > 0.0;
                                            float _16916;
                                            if (_11422)
                                            {
                                                _16916 = -_11231.z;
                                            }
                                            else
                                            {
                                                _16916 = _11231.z;
                                            }
                                            _16930 = _11422 ? 0 : 1;
                                            _16925 = _11405;
                                            _16920 = -_11231.y;
                                            _16915 = _16916;
                                        }
                                        else
                                        {
                                            bool _11442 = _11407 >= _11405;
                                            bool _11450;
                                            if (_11442)
                                            {
                                                _11450 = _11407 >= _11403.z;
                                            }
                                            else
                                            {
                                                _11450 = _11442;
                                            }
                                            float _16917;
                                            float _16922;
                                            float _16927;
                                            int _16932;
                                            if (_11450)
                                            {
                                                bool _11456 = _11231.y > 0.0;
                                                float _16923;
                                                if (_11456)
                                                {
                                                    _16923 = _11231.z;
                                                }
                                                else
                                                {
                                                    _16923 = -_11231.z;
                                                }
                                                _16932 = _11456 ? 2 : 3;
                                                _16927 = _11407;
                                                _16922 = _16923;
                                                _16917 = _11231.x;
                                            }
                                            else
                                            {
                                                bool _11474 = _11231.z > 0.0;
                                                float _16919;
                                                if (_11474)
                                                {
                                                    _16919 = _11231.x;
                                                }
                                                else
                                                {
                                                    _16919 = -_11231.x;
                                                }
                                                _16932 = _11474 ? 4 : 5;
                                                _16927 = _11403.z;
                                                _16922 = -_11231.y;
                                                _16917 = _16919;
                                            }
                                            _16930 = _16932;
                                            _16925 = _16927;
                                            _16920 = _16922;
                                            _16915 = _16917;
                                        }
                                        float2 _11499 = (float2(_16915, _16920) / float2(2.0 * _16925)) + float2(0.5);
                                        _11499.y = 1.0 - _11499.y;
                                        float3 _11255 = float3(fast::clamp(fma(_11499, float2(0.03125), _11094), _11159, _11165), _11144);
                                        float _16935;
                                        do
                                        {
                                            if (_16930 == 0)
                                            {
                                                _16935 = spvDepthCast(_2043).sample_compare(_2043Smplr, _11255.xy, _11144);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16930 == 1)
                                                {
                                                    _16935 = spvDepthCast(_2054).sample_compare(_2054Smplr, _11255.xy, _11144);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16930 == 2)
                                                    {
                                                        _16935 = spvDepthCast(_2065).sample_compare(_2065Smplr, _11255.xy, _11144);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16930 == 3)
                                                        {
                                                            _16935 = spvDepthCast(_2076).sample_compare(_2076Smplr, _11255.xy, _11144);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16930 == 4)
                                                            {
                                                                _16935 = spvDepthCast(_2087).sample_compare(_2087Smplr, _11255.xy, _11144);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16935 = spvDepthCast(_2094).sample_compare(_2094Smplr, _11255.xy, _11144);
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
                                        _11259 = _16914 + _16935;
                                    }
                                    _16952 = _16914 / float(_11185);
                                    break;
                                } while(false);
                                if (_16952 <= 0.0)
                                {
                                    _17079 = _16625;
                                    _17078 = _16622;
                                    break;
                                }
                                bool _10952 = !_10915;
                                bool _10958;
                                if (_10952)
                                {
                                    _10958 = _335._m19 != 0;
                                }
                                else
                                {
                                    _10958 = _10952;
                                }
                                float _17065;
                                if (_10958)
                                {
                                    float _17032;
                                    do
                                    {
                                        float3 _11593 = fast::normalize(float3(dot(_10904, _3566._m4), dot(_10904, _3566._m5), dot(_10904, _3566._m3)));
                                        float2 _11606 = ((_11593.xy / float2(fast::max(_11593.z, 0.100000001490116119384765625))) * _4199) * _4199;
                                        float _11612 = length(_11606) / exp2(_3583.y);
                                        float _11714 = fast::clamp((_11612 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11714 <= 0.0)
                                        {
                                            _17032 = 1.0;
                                            break;
                                        }
                                        float3 _11721 = float3(_16260, 1.0);
                                        float4 _11723 = _984.sample(_984Smplr, _11721.xy, uint(rint(_11721.z)), level(_3583.y));
                                        float _11724 = _11723.w;
                                        float _11625 = 1.0 - _11724;
                                        float _11628 = _11714 * _11625;
                                        float _11645 = fast::clamp(ceil(((_11612 * _11628) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                                        float3 _11662 = float3((_11606 * _11628) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _11625) / float3(_11645);
                                        float _17027;
                                        float3 _17030;
                                        _17030 = float3(_16260, _11724);
                                        _17027 = 0.0;
                                        int _17026 = 0;
                                        for (;;)
                                        {
                                            bool _11674 = _17026 < int(_11645);
                                            bool _11680;
                                            if (_11674)
                                            {
                                                _11680 = (_17027 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11680 = _11674;
                                            }
                                            if (_11680)
                                            {
                                                float3 _11684 = _17030 + _11662;
                                                float3 _11731 = float3(_11684.xy, 1.0);
                                                _17030 = _11684;
                                                _17027 = fast::max(_17027, _984.sample(_984Smplr, _11731.xy, uint(rint(_11731.z)), level(_3583.y)).w - _11684.z);
                                                _17026++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _17032 = fast::clamp(fma(-_17027, 32.0, 1.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10965 = _16952 * _17032;
                                    if (_10965 <= 0.0)
                                    {
                                        _17079 = _16625;
                                        _17078 = _16622;
                                        break;
                                    }
                                    _17065 = _10965;
                                }
                                else
                                {
                                    _17065 = _16952;
                                }
                                _17079 = _16625 + ((_11024 * _16894) * _17065);
                                _17078 = _16622 + (((_11024 * _17065) * _16599.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10904 + _3571), _16600)), _16599.w));
                                break;
                            } while(false);
                            _18102 = _17079;
                            _18101 = _17078;
                        }
                        else
                        {
                            _18102 = _16625;
                            _18101 = _16622;
                        }
                    }
                    float3 _16676;
                    do
                    {
                        float4 _11854 = _1368.sample(_1368Smplr, _3566._m7);
                        float3 _11862 = ((_11854.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11780 = length(_11862);
                        if (_11780 == 0.0)
                        {
                            _16676 = _16625;
                            break;
                        }
                        float _11806 = _11780 * ((dot(_3566._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11862)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11806 == 0.0)
                        {
                            _16676 = _16625;
                            break;
                        }
                        float3 _11822 = (_3566._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11877 = floor(_11822);
                        float3 _11880 = _11822 - _11877;
                        float3 _11888 = (_11880 * _11880) * (float3(3.0) - (_11880 * 2.0));
                        float3 _11962 = fract(_11877 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11971 = _11962 + float3(dot(_11962, _11962.yxz + float3(19.1900005340576171875)));
                        float _11973 = _11971.x;
                        float _11975 = _11971.y;
                        float _11978 = _11971.z;
                        float3 _12005 = fract((_11877 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12014 = _12005 + float3(dot(_12005, _12005.yxz + float3(19.1900005340576171875)));
                        float _12016 = _12014.x;
                        float _12018 = _12014.y;
                        float _12021 = _12014.z;
                        float _11902 = _11888.x;
                        float3 _12048 = fract((_11877 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12057 = _12048 + float3(dot(_12048, _12048.yxz + float3(19.1900005340576171875)));
                        float _12059 = _12057.x;
                        float _12061 = _12057.y;
                        float _12064 = _12057.z;
                        float3 _12091 = fract((_11877 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12100 = _12091 + float3(dot(_12091, _12091.yxz + float3(19.1900005340576171875)));
                        float _12102 = _12100.x;
                        float _12104 = _12100.y;
                        float _12107 = _12100.z;
                        float _11920 = _11888.z;
                        float3 _12134 = fract((_11877 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12143 = _12134 + float3(dot(_12134, _12134.yxz + float3(19.1900005340576171875)));
                        float _12145 = _12143.x;
                        float _12147 = _12143.y;
                        float _12150 = _12143.z;
                        float3 _12177 = fract((_11877 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12186 = _12177 + float3(dot(_12177, _12177.yxz + float3(19.1900005340576171875)));
                        float _12188 = _12186.x;
                        float _12190 = _12186.y;
                        float _12193 = _12186.z;
                        float3 _12220 = fract((_11877 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12229 = _12220 + float3(dot(_12220, _12220.yxz + float3(19.1900005340576171875)));
                        float _12231 = _12229.x;
                        float _12233 = _12229.y;
                        float _12236 = _12229.z;
                        float3 _12263 = fract((_11877 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12272 = _12263 + float3(dot(_12263, _12263.yxz + float3(19.1900005340576171875)));
                        float _12274 = _12272.x;
                        float _12276 = _12272.y;
                        float _12279 = _12272.z;
                        float _11957 = mix(mix(mix(dot(_11880, float3(-1.0) + (fract(float3((_11973 + _11975) * _11978, (_11973 + _11978) * _11975, (_11975 + _11978) * _11973)) * 2.0)), dot(_11880 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12016 + _12018) * _12021, (_12016 + _12021) * _12018, (_12018 + _12021) * _12016)) * 2.0)), _11902), mix(dot(_11880 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12059 + _12061) * _12064, (_12059 + _12064) * _12061, (_12061 + _12064) * _12059)) * 2.0)), dot(_11880 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12102 + _12104) * _12107, (_12102 + _12107) * _12104, (_12104 + _12107) * _12102)) * 2.0)), _11902), _11920), mix(mix(dot(_11880 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12145 + _12147) * _12150, (_12145 + _12150) * _12147, (_12147 + _12150) * _12145)) * 2.0)), dot(_11880 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12188 + _12190) * _12193, (_12188 + _12193) * _12190, (_12190 + _12193) * _12188)) * 2.0)), _11902), mix(dot(_11880 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12231 + _12233) * _12236, (_12231 + _12236) * _12233, (_12233 + _12236) * _12231)) * 2.0)), dot(_11880 - float3(1.0), float3(-1.0) + (fract(float3((_12274 + _12276) * _12279, (_12274 + _12279) * _12276, (_12276 + _12279) * _12274)) * 2.0)), _11902), _11920), _11888.y);
                        _16676 = _16625 + fast::max(float3(0.0), ((_9782 + _16625) * _11806) * fast::clamp(powr(1.019999980926513671875 - abs(_11957), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _9360 = float3(_9326);
                    _16682 = mix(_9782, _3566._m9, _9360);
                    _16681 = mix(_16676, _3566._m10, _9360);
                    _16680 = _16622 * (1.0 - _9326);
                }
                else
                {
                    _16682 = _3566._m9;
                    _16681 = _3566._m10;
                    _16680 = float3(0.0);
                }
                bool _12329 = (_1007._m7 & 112) != int(0u);
                bool _12333 = (_1007._m7 & 8) != int(0u);
                bool _12336 = _1007._m14 != 0;
                float _12474 = 1.0 - fast::clamp(_9324 * 0.001953125, 0.0, 1.0);
                float3 _16695;
                float3 _16696;
                _16696 = _16681;
                _16695 = _16680;
                float3 _18115;
                float3 _18116;
                float _18180;
                float _16750;
                for (int _16694 = 0; _16694 < _335._m27; _16750 = _18180, _16696 = _18116, _16695 = _18115, _16694++)
                {
                    float3 _12358 = fast::normalize(_335._m2 * float4(_335._m29[_16694]._m0.xyz, 0.0)).xyz;
                    float _12362 = dot(_12358, _16600);
                    float _16718;
                    if ((_12329 || _12333) || _12336)
                    {
                        _16718 = abs(_12362);
                    }
                    else
                    {
                        _16718 = fast::max(0.0, _12362);
                    }
                    if (_16718 <= 0.0)
                    {
                        _18180 = _16750;
                        _18116 = _16696;
                        _18115 = _16695;
                        continue;
                    }
                    float _16786;
                    if (_335._m29[_16694]._m5 > 0.0)
                    {
                        float _12518 = mix(1.0, _1561.sample(_1561Smplr, (((_3566._m0.xy + (_335._m41.xy * (_335._m41.z - _3566._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16694]._m5 * fast::clamp(fma(-(_3566._m0.z - _335._m41.z), _335._m41.w, 1.0), 0.0, 1.0));
                        if (_12518 <= 0.0)
                        {
                            _18180 = _16750;
                            _18116 = _16696;
                            _18115 = _16695;
                            continue;
                        }
                        _16786 = _12518;
                    }
                    else
                    {
                        _16786 = 1.0;
                    }
                    float3 _12398 = fast::normalize(_3566._m1);
                    float _16745;
                    do
                    {
                        if (_335._m29[_16694]._m3 == 0)
                        {
                            _16745 = 1.0;
                            break;
                        }
                        float2 _12570 = float2(1.0) / float2(int3(_1677.get_width(), _1677.get_height(), _1677.get_array_size()).xy);
                        bool _16737;
                        float _16746;
                        int _16721 = 0;
                        for (;;)
                        {
                            if (_16721 < _335._m29[_16694]._m3)
                            {
                                int _12653 = _16721 / 4;
                                int _12655 = spvSMod(_16721, 4);
                                float4 _12671 = _335._m29[_16694]._m7[_16721] * float4(_3566._m0 + (_12398 * _335._m29[_16694]._m2[_12653][_12655]), 1.0);
                                float _12675 = fma(_12671.x, 0.5, 0.5);
                                float _12679 = fma(-_12671.y, 0.5, 0.5);
                                float _12681 = _12671.z;
                                float3 _12682 = float3(_12675, _12679, _12681);
                                float _18306 = -_12570.x;
                                float _12699 = fma(_18306, 2.0, fast::min(fast::min(_12675, _12679), fast::min(1.0 - _12675, 1.0 - _12679)));
                                if (!(_12699 >= 0.0))
                                {
                                    _16721++;
                                    continue;
                                }
                                float _12747 = float(_335._m29[_16694]._m4 + _16721);
                                int _16722;
                                float _16723;
                                _16723 = 0.0;
                                _16722 = -1;
                                float _16744;
                                for (; _16722 <= 1; _16723 = _16744, _16722++)
                                {
                                    _16744 = _16723;
                                    for (int _16742 = -1; _16742 <= 1; )
                                    {
                                        float4 _12774 = float4(fma(float2(float(_16722), float(_16742)), _12570, _12682.xy), _12747, _12681);
                                        _16744 += spvDepthCast(_1677).sample_compare(_1677Smplr, _12774.xy, uint(rint(_12774.z)), _12681);
                                        _16742++;
                                        continue;
                                    }
                                }
                                float _12788 = _16723 * 0.111111111938953399658203125;
                                int _12719 = _16721 + 1;
                                bool _12725 = _335._m29[_16694]._m6 > 0.0;
                                float _16724;
                                if ((_12719 == _335._m29[_16694]._m3) && _12725)
                                {
                                    _16724 = mix(1.0, _12788, fast::clamp(_12699 / _335._m29[_16694]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16724 = _12788;
                                }
                                float _12595 = _12699 * 10.0;
                                bool _12597 = _12595 < 1.0;
                                bool _12604;
                                if (_12597)
                                {
                                    _12604 = _12719 < _335._m29[_16694]._m3;
                                }
                                else
                                {
                                    _12604 = _12597;
                                }
                                float _16734;
                                if (_12604)
                                {
                                    float4 _12813 = _335._m29[_16694]._m7[_12719] * float4(_3566._m0 + (_12398 * _335._m29[_16694]._m2[_12719 / 4][spvSMod(_12719, 4)]), 1.0);
                                    float _12817 = fma(_12813.x, 0.5, 0.5);
                                    float _12821 = fma(-_12813.y, 0.5, 0.5);
                                    float _12823 = _12813.z;
                                    float3 _12824 = float3(_12817, _12821, _12823);
                                    float _12841 = fma(_18306, 2.0, fast::min(fast::min(_12817, _12821), fast::min(1.0 - _12817, 1.0 - _12821)));
                                    float _16735;
                                    if (_12841 >= 0.0)
                                    {
                                        float _12889 = float(_335._m29[_16694]._m4 + _12719);
                                        int _16729;
                                        float _16730;
                                        _16730 = 0.0;
                                        _16729 = -1;
                                        float _16741;
                                        for (; _16729 <= 1; _16730 = _16741, _16729++)
                                        {
                                            _16741 = _16730;
                                            for (int _16739 = -1; _16739 <= 1; )
                                            {
                                                float4 _12916 = float4(fma(float2(float(_16729), float(_16739)), _12570, _12824.xy), _12889, _12823);
                                                _16741 += spvDepthCast(_1677).sample_compare(_1677Smplr, _12916.xy, uint(rint(_12916.z)), _12823);
                                                _16739++;
                                                continue;
                                            }
                                        }
                                        float _12930 = _16730 * 0.111111111938953399658203125;
                                        float _16731;
                                        if (((_16721 + 2) == _335._m29[_16694]._m3) && _12725)
                                        {
                                            _16731 = mix(1.0, _12930, fast::clamp(_12841 / _335._m29[_16694]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16731 = _12930;
                                        }
                                        _16735 = mix(_16731, _16724, _12595);
                                    }
                                    else
                                    {
                                        float _16736;
                                        if (_12725)
                                        {
                                            _16736 = mix(1.0, _16724, _12595);
                                        }
                                        else
                                        {
                                            _16736 = _16724;
                                        }
                                        _16735 = _16736;
                                    }
                                    _16734 = _16735;
                                }
                                else
                                {
                                    _16734 = _16724;
                                }
                                _16746 = _16734;
                                _16737 = true;
                                break;
                            }
                            else
                            {
                                _16746 = _16750;
                                _16737 = false;
                                break;
                            }
                        }
                        if (_16737)
                        {
                            _16745 = _16746;
                            break;
                        }
                        _16745 = 1.0;
                        break;
                    } while(false);
                    float _12404 = _16786 * _16745;
                    if (_12404 <= 0.0)
                    {
                        _18180 = _16745;
                        _18116 = _16696;
                        _18115 = _16695;
                        continue;
                    }
                    bool _12410 = !_12336;
                    bool _12416;
                    if (_12410)
                    {
                        _12416 = _335._m19 != 0;
                    }
                    else
                    {
                        _12416 = _12410;
                    }
                    bool _12422;
                    if (_12416)
                    {
                        _12422 = _4199 != 0.0;
                    }
                    else
                    {
                        _12422 = _12416;
                    }
                    float _16884;
                    if (_12422 && (_12474 > 0.0))
                    {
                        float _16839;
                        do
                        {
                            float3 _12968 = fast::normalize(float3(dot(_12358, _3566._m4), dot(_12358, _3566._m5), dot(_12358, _3566._m3)));
                            float2 _12981 = ((_12968.xy / float2(fast::max(_12968.z, 0.100000001490116119384765625))) * _4199) * _4199;
                            float _12987 = length(_12981) / exp2(_3583.y);
                            float _13089 = fast::clamp((_12987 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_13089 <= 0.0)
                            {
                                _16839 = 1.0;
                                break;
                            }
                            float3 _13096 = float3(_16260, 1.0);
                            float4 _13098 = _984.sample(_984Smplr, _13096.xy, uint(rint(_13096.z)), level(_3583.y));
                            float _13099 = _13098.w;
                            float _13000 = 1.0 - _13099;
                            float _13003 = _13089 * _13000;
                            float _13020 = fast::clamp(ceil(((_12987 * _13003) * 2.0) * _335._m21), 1.0, 16.0 * _335._m21);
                            float3 _13037 = float3((_12981 * _13003) * (float2(1.0) / float2(int3(_984.get_width(), _984.get_height(), _984.get_array_size()).xy)), _13000) / float3(_13020);
                            float _16834;
                            float3 _16837;
                            _16837 = float3(_16260, _13099);
                            _16834 = 0.0;
                            int _16833 = 0;
                            for (;;)
                            {
                                bool _13049 = _16833 < int(_13020);
                                bool _13055;
                                if (_13049)
                                {
                                    _13055 = (_16834 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _13055 = _13049;
                                }
                                if (_13055)
                                {
                                    float3 _13059 = _16837 + _13037;
                                    float3 _13106 = float3(_13059.xy, 1.0);
                                    _16837 = _13059;
                                    _16834 = fast::max(_16834, _984.sample(_984Smplr, _13106.xy, uint(rint(_13106.z)), level(_3583.y)).w - _13059.z);
                                    _16833++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _16839 = fast::clamp(fma(-_16834, 32.0, 1.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _12434 = _12404 * mix(1.0, _16839, _12474);
                        if (_12434 <= 0.0)
                        {
                            _18180 = _16745;
                            _18116 = _16696;
                            _18115 = _16695;
                            continue;
                        }
                        _16884 = _12434;
                    }
                    else
                    {
                        _16884 = _12404;
                    }
                    float3 _13129 = (_335._m29[_16694]._m1.xyz * _335._m29[_16694]._m1.w) * _335._m13;
                    float3 _13142 = powr(fast::max(mix(float3(dot(_13129, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13129, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18180 = _16745;
                    _18116 = _16696 + ((_13142 * _16718) * _16884);
                    _18115 = _16695 + (((_13142 * _16884) * _16599.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12358 + _3571), _16600)), _16599.w));
                }
                float4 _4026 = out.m_3500;
                float3 _13190 = powr(fast::max(fma(powr(fast::max(_4026.xyz, float3(0.0)), float3(2.2000000476837158203125)), mix(float3(1.0), _16682 + _16696, float3(_1007._m19)), _16695 * _1007._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3500.x = _13190.x;
                out.m_3500.y = _13190.y;
                out.m_3500.z = _13190.z;
            }
            if ((_1007._m14 & 262144) == 262144)
            {
                float4 _4051 = out.m_3500;
                float3 _4053 = _4051.xyz + (_16286.xyz * _1007._m20);
                out.m_3500.x = _4053.x;
                out.m_3500.y = _4053.y;
                out.m_3500.z = _4053.z;
            }
            float4 _4061 = out.m_3500;
            float _13281 = _335._m6.w * _335._m34;
            float3 _13356 = -(transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz);
            float _13308 = _13356.z;
            float _13312 = fast::min(_13308, _3566._m0.z);
            float _13316 = fast::max(_13308, _3566._m0.z);
            float _13319 = _13316 - _13312;
            float _16700;
            if (_13319 > 1.0)
            {
                _16700 = fma(_335._m37, exp((-fast::max(fast::max(_13312, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13316, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::min(_13316, _335._m35) - fast::min(_13312, _335._m35)) / _13319;
            }
            else
            {
                _16700 = exp((-fast::max(fma(0.5, _13312 + _13316, -_335._m35), 0.0)) / _335._m37);
            }
            float _13294 = smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3576 * mix(_16700, 1.0, _335._m36));
            float _16705;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _16705 = 0.0;
                    break;
                }
                float _16701;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _16701 = 0.0;
                        break;
                    }
                    _16701 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13356, _3566._m0));
                    break;
                } while(false);
                float _16704;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _16704 = 0.0;
                        break;
                    }
                    float _16703;
                    _16703 = 0.0;
                    for (int _16702 = 0; _16702 < 16; )
                    {
                        float2 _13523 = mix(_13356.xy, _3566._m0.xy, float2((float(_16702) + 0.5) * 0.0625));
                        float2 _13534 = fast::min(_13523 - _335._m8.xy, _335._m8.zw - _13523);
                        _16703 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13534.x, _13534.y)));
                        _16702++;
                        continue;
                    }
                    _16704 = 1.0 - exp(-(((_16703 * 0.375) * distance(_13356.xy, _3566._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _16705 = _335._m6.w * fast::max(_16701, _16704);
                break;
            } while(false);
            float _16712;
            if ((_1007._m14 & 16777216) == 16777216)
            {
                _16712 = 1.0 - smoothstep(_1007._m24, _1007._m25, _3576);
            }
            else
            {
                _16712 = 1.0;
            }
            float4 _16717;
            if (_1007._m26 < 0.0)
            {
                if (_16712 < 0.5)
                {
                    discard_fragment();
                }
                float3 _13232 = mix(_4061.xyz, _335._m6.xyz, float3(_13281 * _13294));
                float4 _16180 = _4061;
                _16180.x = _13232.x;
                _16180.y = _13232.y;
                _16180.z = _13232.z;
                float3 _13574 = fast::normalize(_3566._m0 - _13356);
                float4 _13608 = _907.sample(_907Smplr, float3(-_13574.x, _13574.yz));
                float _13631 = fast::max(dot(_13574, _335._m31.xyz), 0.0);
                float _13635 = 1.0 - abs(_13574.z);
                float _16714;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16714 = 0.0;
                        break;
                    }
                    float3 _13690 = fast::normalize(_13574);
                    float _13692 = _13690.z;
                    float _16713;
                    if (_13692 > 0.0)
                    {
                        _16713 = fast::clamp(fma(_335._m37, exp((-fast::max(fast::max(_13308, _335._m35) - _335._m35, 0.0)) / _335._m37), fast::max(_335._m35 - _13308, 0.0)) / (_13692 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16713 = 1.0;
                    }
                    _16714 = (_13281 * (1.0 - smoothstep(0.0, _335._m7.z, _13692))) * mix(_16713, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _13245 = mix(_16180.xyz, mix(fma(_13608.xyz, _335._m30.xyz, _335._m33.xyz * fma((((_13631 * _13631) * _13631) * _13631) * _13635, _13635, 0.5 * powr(_13631, 64.0))), _335._m6.xyz, float3(fast::max(_16714, _335._m6.w * _335._m30.w))), float3(_16705));
                float4 _16193 = _16180;
                _16193.x = _13245.x;
                _16193.y = _13245.y;
                _16193.z = _13245.z;
                _16717 = _16193;
            }
            else
            {
                _16717 = mix(float4(_1007._m26, _1007._m26, _1007._m26, _1007._m27), _4061, float4((fma(-_13281, _13294, 1.0) * (1.0 - _16705)) * _16712));
            }
            out.m_3500 = _16717;
        }
        if (_335._m26 == 1)
        {
            float3 _17498;
            do
            {
                int3 _13819 = clamp(int3(floor(fma(_3566._m0 - _335._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13846 = (((((_13819.z * int(_335._m5._m3.y)) + _13819.y) * int(_335._m5._m3.x)) + _13819.x) * 2) + 1;
                if (_1294._m0[_13846] < 3)
                {
                    _17498 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1294._m0[_13846] < 6)
                    {
                        _17498 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1294._m0[_13846] < 9)
                        {
                            _17498 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17498 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3500.x = _17498.x;
            out.m_3500.y = _17498.y;
            out.m_3500.z = _17498.z;
        }
        break;
    } while(false);
    return out;
}


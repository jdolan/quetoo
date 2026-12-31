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

struct _139
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _144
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

struct _146
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _139 _m5;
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
    _144 _m29[2];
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

struct _477
{
    int _m0[1];
};

struct _495
{
    int _m0[1];
};

struct _924
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _926
{
    int _m0;
    _924 _m1[1];
};

struct _960
{
    int _m0;
    _924 _m1[1];
};

struct _967
{
    uint4 _m0[4];
};

struct _1019
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
};

struct _1021
{
    _1019 _m0[1];
};

constant float _2196 = {};

constant spvUnsafeArray<float2, 4> _1048 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _1082 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

struct main0_out
{
    float2 m_1073 [[user(locn0)]];
    float2 m_1088 [[user(locn1)]];
    float4 m_1101 [[user(locn2)]];
    float m_1105 [[user(locn3)]];
    float m_1108 [[user(locn4)]];
    float3 m_1115 [[user(locn5)]];
    float m_1135 [[user(locn6)]];
    float m_1111 [[user(locn7)]];
    float4 gl_Position [[position, invariant]];
};

vertex main0_out main0(constant _146& _148 [[buffer(0)]], constant _967& _969 [[buffer(1)]], const device _926& _928 [[buffer(2)]], const device _960& _962 [[buffer(3)]], const device _477& _479 [[buffer(4)]], const device _495& _497 [[buffer(5)]], const device _1021& _1023 [[buffer(6)]], texture3d<float> _506 [[texture(0)]], texturecube<float> _751 [[texture(1)]], texture2d_array<float> _828 [[texture(2)]], texture2d<float> _680 [[texture(3)]], sampler _506Smplr [[sampler(0)]], sampler _751Smplr [[sampler(1)]], sampler _828Smplr [[sampler(2)]], sampler _680Smplr [[sampler(3)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint _1014 = uint(int(gl_VertexIndex));
    uint _1015 = _1014 & 3u;
    uint _1026 = _1014 >> uint(2);
    float3 _1063 = _1023._m0[_1026]._m1.xyz * _1048[_1015].x;
    float3 _1064 = _1023._m0[_1026]._m0.xyz + _1063;
    float3 _1070 = _1023._m0[_1026]._m2.xyz * _1048[_1015].y;
    float3 _1071 = _1064 + _1070;
    out.m_1073 = mix(_1023._m0[_1026]._m3.xy, _1023._m0[_1026]._m3.zw, _1082[_1015]);
    out.m_1088 = mix(_1023._m0[_1026]._m4.xy, _1023._m0[_1026]._m4.zw, _1082[_1015]);
    out.m_1101 = _1023._m0[_1026]._m5;
    out.m_1105 = _1023._m0[_1026]._m0.w;
    out.m_1108 = _1023._m0[_1026]._m1.w;
    out.m_1111 = _1023._m0[_1026]._m2.w;
    float3 _1291 = _1071 - _148._m5._m0.xyz;
    float4 _1349 = _506.sample(_506Smplr, (_1291 / (_148._m5._m1.xyz - _148._m5._m0.xyz)), level(0.0));
    float _1321 = fast::max(0.25, _1349.y) * fma(-_1349.x, _148._m16, 1.0);
    float3 _2171;
    _2171 = float3(0.0);
    for (int _2170 = 0; _2170 < _148._m27; )
    {
        float3 _1409 = (_148._m29[_2170]._m1.xyz * _148._m29[_2170]._m1.w) * _148._m13;
        _2171 += (powr(fast::max(mix(float3(dot(_1409, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1409, float3(_148._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_148._m29[_2170]._m0.z, 0.0));
        _2170++;
        continue;
    }
    float3 _2173;
    _2173 = float3(0.0);
    float3 _2212;
    float _2215;
    float _2194;
    for (int _2172 = 0; _2172 < _148._m27; _2194 = _2215, _2173 = _2212, _2172++)
    {
        float _2200;
        if (_148._m29[_2172]._m5 > 0.0)
        {
            float _1493 = _1071.z;
            float _1523 = mix(1.0, _680.sample(_680Smplr, (((_1071.xy + (_148._m41.xy * (_148._m41.z - _1493))) - _148._m40.xy) * _148._m40.zw), level(0.0)).x, _148._m29[_2172]._m5 * fast::clamp(fma(-(_1493 - _148._m41.z), _148._m41.w, 1.0), 0.0, 1.0));
            if (_1523 <= 0.0)
            {
                _2215 = _2194;
                _2212 = _2173;
                continue;
            }
            _2200 = _1523;
        }
        else
        {
            _2200 = 1.0;
        }
        float _2190;
        do
        {
            bool _2188;
            float _2191;
            int _2186 = 0;
            for (;;)
            {
                if (_2186 < _148._m29[_2172]._m3)
                {
                    float4 _1550 = _148._m29[_2172]._m7[_2186] * float4(_1071, 1.0);
                    float _1554 = fma(_1550.x, 0.5, 0.5);
                    float _1558 = fma(-_1550.y, 0.5, 0.5);
                    float _1560 = _1550.z;
                    float2 _1563 = float3(_1554, _1558, _1560).xy;
                    bool _1565 = any(_1563 < float2(0.0));
                    bool _1573;
                    if (!_1565)
                    {
                        _1573 = any(_1563 > float2(1.0));
                    }
                    else
                    {
                        _1573 = _1565;
                    }
                    if (_1573)
                    {
                        _2186++;
                        continue;
                    }
                    float4 _1590 = float4(_1554, _1558, float(_148._m29[_2172]._m4 + _2186), _1560);
                    _2191 = spvDepthCast(_828).sample_compare(_828Smplr, _1590.xy, uint(rint(_1590.z)), _1560, level(0.0));
                    _2188 = true;
                    break;
                }
                else
                {
                    _2191 = _2194;
                    _2188 = false;
                    break;
                }
            }
            if (_2188)
            {
                _2190 = _2191;
                break;
            }
            _2190 = 1.0;
            break;
        } while(false);
        float _1464 = _2200 * _2190;
        if (_1464 <= 0.0)
        {
            _2215 = _2190;
            _2212 = _2173;
            continue;
        }
        float3 _1620 = (_148._m29[_2172]._m1.xyz * _148._m29[_2172]._m1.w) * _148._m13;
        _2215 = _2190;
        _2212 = _2173 + (powr(fast::max(mix(float3(dot(_1620, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1620, float3(_148._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _1464);
    }
    int3 _1656 = clamp(int3(floor(fma(_1291, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_148._m5._m3.xyz) - int3(1));
    int _1677 = ((((_1656.z * int(_148._m5._m3.y)) + _1656.y) * int(_148._m5._m3.x)) + _1656.x) * 2;
    int _1683 = _1677 + 1;
    float3 _2177;
    _2177 = ((powr(fast::max((powr(float3(2.0) + _751.sample(_751Smplr, float3(0.0, 0.0, 1.0), level(6.0)).xyz, float3(2.0)) * float3(_148._m12)) * _1321, float3(0.0)), float3(2.2000000476837158203125)) * 0.75) + (((_2171 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_1321), float3(0.0)), float3(2.2000000476837158203125))) * 0.5)) + _2173;
    for (int _2174 = 0; _2174 < _479._m0[_1683]; )
    {
        int _1215 = _479._m0[_1677] + _2174;
        float3 _1732 = (_928._m1[_497._m0[_1215]]._m1.xyz * _928._m1[_497._m0[_1215]]._m1.w) * _148._m13;
        _2177 += powr(fast::max(mix(float3(dot(_1732, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1732, float3(_148._m14)) * fast::clamp(1.0 - (distance(_928._m1[_497._m0[_1215]]._m0.xyz, _1071) / _928._m1[_497._m0[_1215]]._m0.w), 0.0, 1.0), float3(0.0)), float3(2.2000000476837158203125));
        _2174++;
        continue;
    }
    float3 _2176;
    _2176 = _2177;
    spvUnsafeArray<uint4, 4> _1190;
    float3 _2213;
    for (int _2175 = 0; _2175 < _962._m0; _2176 = _2213, _2175++)
    {
        _1190[0] = _969._m0[0];
        _1190[1] = _969._m0[1];
        _1190[2] = _969._m0[2];
        _1190[3] = _969._m0[3];
        if ((_1190[_2175 >> 7][(_2175 >> 5) & 3] & (1u << uint(_2175 & 31))) != 0u)
        {
            float3 _1800 = (_962._m1[_2175]._m1.xyz * _962._m1[_2175]._m1.w) * _148._m13;
            _2213 = _2176 + powr(fast::max(mix(float3(dot(_1800, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1800, float3(_148._m14)) * fast::clamp(1.0 - (distance(_962._m1[_2175]._m0.xyz, _1071) / _962._m1[_2175]._m0.w), 0.0, 1.0), float3(0.0)), float3(2.2000000476837158203125));
        }
        else
        {
            _2213 = _2176;
        }
    }
    out.m_1115 = powr(fast::max(_2176, float3(0.0)), float3(0.4545454680919647216796875));
    float4x4 _1127 = _148._m1 * _148._m2;
    float _1129 = _1071.x;
    float _1130 = _1071.y;
    float _1131 = _1071.z;
    float4 _1132 = float4(_1129, _1130, _1131, 1.0);
    float4 _1133 = _1127 * _1132;
    out.gl_Position = _1133;
    float3 _1901 = -(transpose(float3x3(_148._m2[0].xyz, _148._m2[1].xyz, _148._m2[2].xyz)) * _148._m2[3].xyz);
    float _1853 = _1901.z;
    float _1857 = fast::min(_1853, _1131);
    float _1861 = fast::max(_1853, _1131);
    float _1864 = _1861 - _1857;
    float _2178;
    if (_1864 > 1.0)
    {
        _2178 = fma(_148._m37, exp((-fast::max(fast::max(_1857, _148._m35) - _148._m35, 0.0)) / _148._m37) - exp((-fast::max(fast::max(_1861, _148._m35) - _148._m35, 0.0)) / _148._m37), fast::min(_1861, _148._m35) - fast::min(_1857, _148._m35)) / _1864;
    }
    else
    {
        _2178 = exp((-fast::max(fma(0.5, _1857 + _1861, -_148._m35), 0.0)) / _148._m37);
    }
    float _2183;
    do
    {
        if (_148._m6.w <= 0.0)
        {
            _2183 = 0.0;
            break;
        }
        float _2179;
        do
        {
            if (_148._m28.y <= 0.0)
            {
                _2179 = 0.0;
                break;
            }
            _2179 = smoothstep(_148._m28.x, fast::max(_148._m28.y, _148._m28.x + 1.0), distance(_1901, _1071));
            break;
        } while(false);
        float _2182;
        do
        {
            if (_148._m7.w <= 0.0)
            {
                _2182 = 0.0;
                break;
            }
            float _2181;
            _2181 = 0.0;
            for (int _2180 = 0; _2180 < 16; )
            {
                float2 _2068 = mix(_1901.xy, _1071.xy, float2((float(_2180) + 0.5) * 0.0625));
                float2 _2079 = fast::min(_2068 - _148._m8.xy, _148._m8.zw - _2068);
                _2181 += (1.0 - smoothstep(0.0, _148._m7.w, fast::min(_2079.x, _2079.y)));
                _2180++;
                continue;
            }
            _2182 = 1.0 - exp(-(((_2181 * 0.375) * distance(_1901.xy, _1071.xy)) / _148._m7.w));
            break;
        } while(false);
        _2183 = _148._m6.w * fast::max(_2179, _2182);
        break;
    } while(false);
    out.m_1135 = fast::max((_148._m6.w * _148._m34) * smoothstep(_148._m7.x, fast::max(_148._m7.y, _148._m7.x + 1.0), length((_148._m2 * _1132).xyz) * mix(_2178, 1.0, _148._m36)), _2183);
    return out;
}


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

struct _258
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

struct _325
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _330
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

struct _332
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _325 _m5;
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
    _330 _m29[2];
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

struct _1024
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
    float4 _m34[3];
};

struct _1369
{
    int _m0[1];
};

struct _1386
{
    int _m0[1];
};

struct _2985
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2987
{
    int _m0;
    _2985 _m1[1];
};

struct _3017
{
    int _m0;
    _2985 _m1[1];
};

struct _3024
{
    uint4 _m0[4];
    float _m1;
};

constant float _16356 = {};
constant float3 _16363 = {};
constant float4 _16382 = {};
constant float4 _18364 = {};

constant spvUnsafeArray<float2, 16> _2606 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3567 [[color(0)]];
    float m_3558 [[color(1)]];
};

struct main0_in
{
    float3 m_3573_m0 [[user(locn0)]];
    float3 m_3573_m1 [[user(locn1)]];
    float3 m_3573_m2 [[user(locn2)]];
    float3 m_3573_m3 [[user(locn3)]];
    float3 m_3573_m4 [[user(locn4)]];
    float3 m_3573_m5 [[user(locn5)]];
    float2 m_3573_m6 [[user(locn6)]];
    float3 m_3573_m7 [[user(locn7)]];
    float4 m_3573_m8 [[user(locn8)]];
    float3 m_3573_m9 [[user(locn9)]];
    float3 m_3573_m10 [[user(locn10)]];
    float m_3573_m11 [[user(locn11)]];
    float m_3436 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _332& _334 [[buffer(0)]], constant _3024& _3026 [[buffer(1)]], constant _1024& _1026 [[buffer(2)]], const device _2987& _2989 [[buffer(3)]], const device _3017& _3019 [[buffer(4)]], const device _1369& _1371 [[buffer(5)]], const device _1386& _1388 [[buffer(6)]], texture2d_array<float> _1001 [[texture(0)]], depth2d<float> _2339 [[texture(1)]], depth2d<float> _2350 [[texture(2)]], depth2d<float> _2361 [[texture(3)]], depth2d<float> _2372 [[texture(4)]], depth2d<float> _2383 [[texture(5)]], depth2d<float> _2390 [[texture(6)]], texture3d<float> _1445 [[texture(7)]], texture3d<float> _1460 [[texture(8)]], texturecube<float> _896 [[texture(9)]], texture2d<float> _1163 [[texture(10)]], texture2d<float> _1167 [[texture(11)]], depth2d_array<float> _1909 [[texture(12)]], texture2d<float> _1794 [[texture(13)]], texture2d<float> _1522 [[texture(14)]], sampler _1001Smplr [[sampler(0)]], sampler _2339Smplr [[sampler(1)]], sampler _2350Smplr [[sampler(2)]], sampler _2361Smplr [[sampler(3)]], sampler _2372Smplr [[sampler(4)]], sampler _2383Smplr [[sampler(5)]], sampler _2390Smplr [[sampler(6)]], sampler _1445Smplr [[sampler(7)]], sampler _1460Smplr [[sampler(8)]], sampler _896Smplr [[sampler(9)]], sampler _1163Smplr [[sampler(10)]], sampler _1167Smplr [[sampler(11)]], sampler _1909Smplr [[sampler(12)]], sampler _1794Smplr [[sampler(13)]], sampler _1522Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _258 _3573 = {};
    _3573._m0 = in.m_3573_m0;
    _3573._m1 = in.m_3573_m1;
    _3573._m2 = in.m_3573_m2;
    _3573._m3 = in.m_3573_m3;
    _3573._m4 = in.m_3573_m4;
    _3573._m5 = in.m_3573_m5;
    _3573._m6 = in.m_3573_m6;
    _3573._m7 = in.m_3573_m7;
    _3573._m8 = in.m_3573_m8;
    _3573._m9 = in.m_3573_m9;
    _3573._m10 = in.m_3573_m10;
    _3573._m11 = in.m_3573_m11;
    do
    {
        out.m_3558 = gl_FragCoord.z;
        if (_334._m25 != 0)
        {
            out.m_3567 = float4(1.0);
            break;
        }
        float3 _3578 = fast::normalize(-_3573._m2);
        float _3583 = length(_3573._m2);
        bool _3593 = _1026._m14 == 0;
        if (_3593)
        {
            float3 _4035 = float3(_3573._m6, 0.0);
            float4 _4036 = _1001.sample(_1001Smplr, _4035.xy, uint(rint(_4035.z)));
            float4 _17162;
            do
            {
                if (int3(_1001.get_width(), _1001.get_height(), _1001.get_array_size()).z < 4)
                {
                    _17162 = float4(0.0);
                    break;
                }
                float3 _4053 = float3(_3573._m6, 3.0);
                _17162 = _1001.sample(_1001Smplr, _4053.xy, uint(rint(_4053.z)));
                break;
            } while(false);
            float3 _3613 = _4036.xyz * (1.0 - _17162.w);
            _4036.x = _3613.x;
            _4036.y = _3613.y;
            _4036.z = _3613.z;
            float3 _3632 = _4036.xyz + ((_1026._m34[0] * _17162.x).xyz * _17162.w);
            float4 _15714 = _4036;
            _15714.x = _3632.x;
            _15714.y = _3632.y;
            _15714.z = _3632.z;
            float3 _3651 = _15714.xyz + ((_1026._m34[1] * _17162.y).xyz * _17162.w);
            float4 _15722 = _15714;
            _15722.x = _3651.x;
            _15722.y = _3651.y;
            _15722.z = _3651.z;
            float3 _3670 = _15722.xyz + ((_1026._m34[2] * _17162.z).xyz * _17162.w);
            float4 _15730 = _15722;
            _15730.x = _3670.x;
            _15730.y = _3670.y;
            _15730.z = _3670.z;
            float4 _17166;
            if (_334._m26 == 2)
            {
                float3 _17164;
                do
                {
                    int3 _4116 = clamp(int3(floor(((_3573._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                    int _4143 = (((((_4116.z * int(_334._m5._m3.y)) + _4116.y) * int(_334._m5._m3.x)) + _4116.x) * 2) + 1;
                    if (_1371._m0[_4143] < 3)
                    {
                        _17164 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_4143] < 6)
                        {
                            _17164 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1371._m0[_4143] < 9)
                            {
                                _17164 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17164 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4065 = _17164 * (0.5 + dot(_15730.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15739 = _15730;
                _15739.x = _4065.x;
                _15739.y = _4065.y;
                _15739.z = _4065.z;
                _17166 = _15739;
            }
            else
            {
                _17166 = _15730;
            }
            out.m_3567 = _17166 * _3573._m8;
            float _4185 = fast::clamp((_3583 - _334._m17) * 0.0078125, 0.0, 1.0);
            float3 _17287;
            float3 _17288;
            float3 _17293;
            float4 _17308;
            float3 _17312;
            if (_4185 < 1.0)
            {
                float4 _17215;
                float3 _17216;
                if ((_1026._m14 & 131072) == 131072)
                {
                    _17216 = fast::normalize(_3573._m3);
                    _17215 = float4(_17166.xyz, powr(1.0 + _1026._m11, 4.0));
                }
                else
                {
                    float3 _4317 = float3(_3573._m6, 1.0);
                    float3 _4328 = float3(_1026._m9, _1026._m9, 1.0);
                    float3 _4353 = float3(_3573._m6, 2.0);
                    float4 _4354 = _1001.sample(_1001Smplr, _4353.xy, uint(rint(_4353.z)));
                    float3 _4359 = _4354.xyz * _1026._m10;
                    float4 _15745;
                    _15745.x = _4359.x;
                    _15745.y = _4359.y;
                    _15745.z = _4359.z;
                    float2 _4386;
                    _4386.x = _1001.calculate_clamped_lod(_1001Smplr, _3573._m6);
                    _4386.y = _1001.calculate_unclamped_lod(_1001Smplr, _3573._m6);
                    float _4408 = powr(1.0 + (_1026._m11 * _4354.w), 4.0);
                    _17216 = fast::normalize(float3x3(_3573._m4, _3573._m5, _3573._m3) * (((_1001.sample(_1001Smplr, _4317.xy, uint(rint(_4317.z))).xyz * 2.0) - float3(1.0)) * _4328));
                    _17215 = float4(_15745.xyz * powr((_4408 + 8.0) / (powr(1.0 + _1026._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4408 * fast::min(1.0 / (1.0 + (_4408 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _4317.xy, uint(rint(_4317.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4328), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4408 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _4317.xy, uint(rint(_4317.z)), level(fast::max(1.0, _4386.x))).xyz * 2.0) - float3(1.0)) * _4328), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4479 = powr(fast::max(_17215.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15760 = _17215;
                _15760.x = _4479.x;
                _15760.y = _4479.y;
                _15760.z = _4479.z;
                float _4487 = fract(sin(dot(_3573._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4197 = sin(_4487);
                float _4199 = cos(_4487);
                float3 _4602 = fast::normalize(_3573._m1);
                float _4623 = 0.5 * _4602.z;
                float4 _4661 = _1460.sample(_1460Smplr, _3573._m7);
                float4 _4668 = _1460.sample(_1460Smplr, _3573._m7);
                float _4633 = fast::max(0.25, _4661.y) * (1.0 - (_4668.x * _334._m16));
                float3 _17218;
                _17218 = float3(0.0);
                for (int _17217 = 0; _17217 < _334._m27; )
                {
                    float3 _4721 = (_334._m29[_17217]._m1.xyz * _334._m29[_17217]._m1.w) * _334._m13;
                    _17218 += (powr(fast::max(mix(float3(dot(_4721, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4721, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_334._m29[_17217]._m0.z, 0.0));
                    _17217++;
                    continue;
                }
                float3 _4656 = (powr(fast::max((powr(float3(2.0) + _896.sample(_896Smplr, _4602, level(6.0)).xyz, float3(2.0)) * float3(_334._m12)) * _4633, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4623)) + (((_17218 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4633), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4623));
                float3 _17230;
                float3 _17233;
                if (_334._m23 == 0)
                {
                    int3 _4762 = clamp(int3(floor(((_3573._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                    int _4783 = ((((_4762.z * int(_334._m5._m3.y)) + _4762.y) * int(_334._m5._m3.x)) + _4762.x) * 2;
                    int _4789 = _4783 + 1;
                    float3 _17231;
                    float3 _17234;
                    _17234 = float3(0.0);
                    _17231 = float3(0.0);
                    float3 _17904;
                    float3 _17905;
                    for (int _17219 = 0; _17219 < _1371._m0[_4789]; _17234 = _17905, _17231 = _17904, _17219++)
                    {
                        int _4532 = _1371._m0[_4783] + _17219;
                        do
                        {
                            float3 _4826 = _2989._m1[_1388._m0[_4532]]._m0.xyz - _3573._m0;
                            float _4835 = fast::clamp(1.0 - (length(_4826) / _2989._m1[_1388._m0[_4532]]._m0.w), 0.0, 1.0);
                            if (_4835 <= 0.0)
                            {
                                _17905 = _17234;
                                _17904 = _17231;
                                break;
                            }
                            float3 _4849 = fast::normalize(_334._m2 * float4(_4826, 0.0)).xyz;
                            float _4864 = dot(_4849, _17216);
                            float _17752;
                            if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                            {
                                _17752 = abs(_4864);
                            }
                            else
                            {
                                _17752 = fast::max(0.0, _4864);
                            }
                            if ((_4835 * _17752) <= 0.0)
                            {
                                _17905 = _17234;
                                _17904 = _17231;
                                break;
                            }
                            float3 _4936 = (_2989._m1[_1388._m0[_4532]]._m1.xyz * _2989._m1[_1388._m0[_4532]]._m1.w) * _334._m13;
                            float3 _4949 = powr(fast::max(mix(float3(dot(_4936, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4936, float3(_334._m14)) * _4835, float3(0.0)), float3(2.2000000476837158203125));
                            float _17810;
                            do
                            {
                                if (_2989._m1[_1388._m0[_4532]]._m2.x < 0.0)
                                {
                                    _17810 = 1.0;
                                    break;
                                }
                                float2 _5012 = float2(int2(_2339.get_width(), _2339.get_height()));
                                float2 _5019 = _2989._m1[_1388._m0[_4532]]._m2 / _5012;
                                float3 _5029 = _3573._m0 - _2989._m1[_1388._m0[_4532]]._m0.xyz;
                                float _5041 = ((_2989._m1[_1388._m0[_4532]]._m0.w * 3.0) * (length(_5029) / _2989._m1[_1388._m0[_4532]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5063 = (_3573._m0 + ((_3573._m1 * _5041) * (1.0 - fast::max(dot(_3573._m1, fast::normalize(-_5029)), 0.0)))) - _2989._m1[_1388._m0[_4532]]._m0.xyz;
                                float _5069 = length(_5063) / _2989._m1[_1388._m0[_4532]]._m0.w;
                                float3 _5200 = abs(_5063);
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
                                int _17755;
                                if (_5213)
                                {
                                    _17755 = (_5063.x > 0.0) ? 0 : 1;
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
                                    int _17757;
                                    if (_5247)
                                    {
                                        _17757 = (_5063.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17757 = (_5063.z > 0.0) ? 4 : 5;
                                    }
                                    _17755 = _17757;
                                }
                                float3 _17760;
                                float3 _17765;
                                if (_17755 == 0)
                                {
                                    _17765 = float3(0.0, -1.0, 0.0);
                                    _17760 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17761;
                                    float3 _17766;
                                    if (_17755 == 1)
                                    {
                                        _17766 = float3(0.0, -1.0, 0.0);
                                        _17761 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17762;
                                        float3 _17767;
                                        if (_17755 == 2)
                                        {
                                            _17767 = float3(0.0, 0.0, 1.0);
                                            _17762 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5311 = _17755 == 3;
                                            float3 _17763;
                                            if (_5311)
                                            {
                                                _17763 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17763 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17755 == 4));
                                            }
                                            _17767 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5311));
                                            _17762 = _17763;
                                        }
                                        _17766 = _17767;
                                        _17761 = _17762;
                                    }
                                    _17765 = _17766;
                                    _17760 = _17761;
                                }
                                float2 _5081 = float2(0.5) / _5012;
                                float2 _5084 = _5019 + _5081;
                                float2 _5090 = (_5019 + float2(0.03125)) - _5081;
                                float _5097 = _4835 * fast::clamp(1.0 - (_3583 * 0.00048828125), 0.0, 1.0);
                                int _17770;
                                if (_5097 > 0.300000011920928955078125)
                                {
                                    _17770 = 1;
                                }
                                else
                                {
                                    _17770 = (_5097 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5110 = max(1, (_334._m18 / _17770));
                                float _17772;
                                _17772 = 0.0;
                                float _5184;
                                for (int _17771 = 0; _17771 < _5110; _17772 = _5184, _17771++)
                                {
                                    float3 _5156 = _5063 + (((_17760 * ((_4199 * _2606[_17771].x) - (_4197 * _2606[_17771].y))) - (_17765 * ((_4197 * _2606[_17771].x) + (_4199 * _2606[_17771].y)))) * _5041);
                                    float3 _5328 = abs(_5156);
                                    float _5330 = _5328.x;
                                    float _5332 = _5328.y;
                                    bool _5333 = _5330 >= _5332;
                                    bool _5341;
                                    if (_5333)
                                    {
                                        _5341 = _5330 >= _5328.z;
                                    }
                                    else
                                    {
                                        _5341 = _5333;
                                    }
                                    float _17773;
                                    float _17778;
                                    float _17783;
                                    int _17788;
                                    if (_5341)
                                    {
                                        bool _5347 = _5156.x > 0.0;
                                        float _17774;
                                        if (_5347)
                                        {
                                            _17774 = -_5156.z;
                                        }
                                        else
                                        {
                                            _17774 = _5156.z;
                                        }
                                        _17788 = _5347 ? 0 : 1;
                                        _17783 = _5330;
                                        _17778 = -_5156.y;
                                        _17773 = _17774;
                                    }
                                    else
                                    {
                                        bool _5367 = _5332 >= _5330;
                                        bool _5375;
                                        if (_5367)
                                        {
                                            _5375 = _5332 >= _5328.z;
                                        }
                                        else
                                        {
                                            _5375 = _5367;
                                        }
                                        float _17775;
                                        float _17780;
                                        float _17785;
                                        int _17790;
                                        if (_5375)
                                        {
                                            bool _5381 = _5156.y > 0.0;
                                            float _17781;
                                            if (_5381)
                                            {
                                                _17781 = _5156.z;
                                            }
                                            else
                                            {
                                                _17781 = -_5156.z;
                                            }
                                            _17790 = _5381 ? 2 : 3;
                                            _17785 = _5332;
                                            _17780 = _17781;
                                            _17775 = _5156.x;
                                        }
                                        else
                                        {
                                            bool _5399 = _5156.z > 0.0;
                                            float _17777;
                                            if (_5399)
                                            {
                                                _17777 = _5156.x;
                                            }
                                            else
                                            {
                                                _17777 = -_5156.x;
                                            }
                                            _17790 = _5399 ? 4 : 5;
                                            _17785 = _5328.z;
                                            _17780 = -_5156.y;
                                            _17775 = _17777;
                                        }
                                        _17788 = _17790;
                                        _17783 = _17785;
                                        _17778 = _17780;
                                        _17773 = _17775;
                                    }
                                    float2 _5424 = (float2(_17773, _17778) / float2(2.0 * _17783)) + float2(0.5);
                                    _5424.y = 1.0 - _5424.y;
                                    float3 _5180 = float3(fast::clamp(_5019 + (_5424 * float2(0.03125)), _5084, _5090), _5069);
                                    float _17793;
                                    do
                                    {
                                        if (_17788 == 0)
                                        {
                                            _17793 = _2339.sample_compare(_2339Smplr, _5180.xy, _5069);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17788 == 1)
                                            {
                                                _17793 = _2350.sample_compare(_2350Smplr, _5180.xy, _5069);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17788 == 2)
                                                {
                                                    _17793 = _2361.sample_compare(_2361Smplr, _5180.xy, _5069);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17788 == 3)
                                                    {
                                                        _17793 = _2372.sample_compare(_2372Smplr, _5180.xy, _5069);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17788 == 4)
                                                        {
                                                            _17793 = _2383.sample_compare(_2383Smplr, _5180.xy, _5069);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17793 = _2390.sample_compare(_2390Smplr, _5180.xy, _5069);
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
                                    _5184 = _17772 + _17793;
                                }
                                _17810 = _17772 / float(_5110);
                                break;
                            } while(false);
                            if (_17810 <= 0.0)
                            {
                                _17905 = _17234;
                                _17904 = _17231;
                                break;
                            }
                            _17905 = _17234 + ((_4949 * _17752) * _17810);
                            _17904 = _17231 + (((_4949 * _17810) * _15760.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4849 + _3578), _17216)), _17215.w));
                            break;
                        } while(false);
                    }
                    _17233 = _17234;
                    _17230 = _17231;
                }
                else
                {
                    _17233 = float3(0.0);
                    _17230 = float3(0.0);
                }
                float3 _17229;
                float3 _17232;
                _17232 = _17233;
                _17229 = _17230;
                spvUnsafeArray<uint4, 4> _4500;
                float3 _18097;
                float3 _18098;
                for (int _17220 = 0; _17220 < _3019._m0; _17232 = _18098, _17229 = _18097, _17220++)
                {
                    _4500[0] = _3026._m0[0u];
                    _4500[1] = _3026._m0[1u];
                    _4500[2] = _3026._m0[2u];
                    _4500[3] = _3026._m0[3u];
                    if ((_4500[_17220 >> 7][(_17220 >> 5) & 3] & (1u << uint(_17220 & 31))) != 0u)
                    {
                        float3 _17724;
                        float3 _17725;
                        do
                        {
                            float3 _5550 = _3019._m1[_17220]._m0.xyz - _3573._m0;
                            float _5559 = fast::clamp(1.0 - (length(_5550) / _3019._m1[_17220]._m0.w), 0.0, 1.0);
                            if (_5559 <= 0.0)
                            {
                                _17725 = _17232;
                                _17724 = _17229;
                                break;
                            }
                            float3 _5573 = fast::normalize(_334._m2 * float4(_5550, 0.0)).xyz;
                            float _5588 = dot(_5573, _17216);
                            float _17572;
                            if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                            {
                                _17572 = abs(_5588);
                            }
                            else
                            {
                                _17572 = fast::max(0.0, _5588);
                            }
                            if ((_5559 * _17572) <= 0.0)
                            {
                                _17725 = _17232;
                                _17724 = _17229;
                                break;
                            }
                            float3 _5660 = (_3019._m1[_17220]._m1.xyz * _3019._m1[_17220]._m1.w) * _334._m13;
                            float3 _5673 = powr(fast::max(mix(float3(dot(_5660, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5660, float3(_334._m14)) * _5559, float3(0.0)), float3(2.2000000476837158203125));
                            float _17630;
                            do
                            {
                                if (_3019._m1[_17220]._m2.x < 0.0)
                                {
                                    _17630 = 1.0;
                                    break;
                                }
                                float2 _5736 = float2(int2(_2339.get_width(), _2339.get_height()));
                                float2 _5743 = _3019._m1[_17220]._m2 / _5736;
                                float3 _5753 = _3573._m0 - _3019._m1[_17220]._m0.xyz;
                                float _5765 = ((_3019._m1[_17220]._m0.w * 3.0) * (length(_5753) / _3019._m1[_17220]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5787 = (_3573._m0 + ((_3573._m1 * _5765) * (1.0 - fast::max(dot(_3573._m1, fast::normalize(-_5753)), 0.0)))) - _3019._m1[_17220]._m0.xyz;
                                float _5793 = length(_5787) / _3019._m1[_17220]._m0.w;
                                float3 _5924 = abs(_5787);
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
                                int _17575;
                                if (_5937)
                                {
                                    _17575 = (_5787.x > 0.0) ? 0 : 1;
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
                                    int _17577;
                                    if (_5971)
                                    {
                                        _17577 = (_5787.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17577 = (_5787.z > 0.0) ? 4 : 5;
                                    }
                                    _17575 = _17577;
                                }
                                float3 _17580;
                                float3 _17585;
                                if (_17575 == 0)
                                {
                                    _17585 = float3(0.0, -1.0, 0.0);
                                    _17580 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17581;
                                    float3 _17586;
                                    if (_17575 == 1)
                                    {
                                        _17586 = float3(0.0, -1.0, 0.0);
                                        _17581 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17582;
                                        float3 _17587;
                                        if (_17575 == 2)
                                        {
                                            _17587 = float3(0.0, 0.0, 1.0);
                                            _17582 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6035 = _17575 == 3;
                                            float3 _17583;
                                            if (_6035)
                                            {
                                                _17583 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17583 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17575 == 4));
                                            }
                                            _17587 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6035));
                                            _17582 = _17583;
                                        }
                                        _17586 = _17587;
                                        _17581 = _17582;
                                    }
                                    _17585 = _17586;
                                    _17580 = _17581;
                                }
                                float2 _5805 = float2(0.5) / _5736;
                                float2 _5808 = _5743 + _5805;
                                float2 _5814 = (_5743 + float2(0.03125)) - _5805;
                                float _5821 = _5559 * fast::clamp(1.0 - (_3583 * 0.00048828125), 0.0, 1.0);
                                int _17590;
                                if (_5821 > 0.300000011920928955078125)
                                {
                                    _17590 = 1;
                                }
                                else
                                {
                                    _17590 = (_5821 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5834 = max(1, (_334._m18 / _17590));
                                float _17592;
                                _17592 = 0.0;
                                float _5908;
                                for (int _17591 = 0; _17591 < _5834; _17592 = _5908, _17591++)
                                {
                                    float3 _5880 = _5787 + (((_17580 * ((_4199 * _2606[_17591].x) - (_4197 * _2606[_17591].y))) - (_17585 * ((_4197 * _2606[_17591].x) + (_4199 * _2606[_17591].y)))) * _5765);
                                    float3 _6052 = abs(_5880);
                                    float _6054 = _6052.x;
                                    float _6056 = _6052.y;
                                    bool _6057 = _6054 >= _6056;
                                    bool _6065;
                                    if (_6057)
                                    {
                                        _6065 = _6054 >= _6052.z;
                                    }
                                    else
                                    {
                                        _6065 = _6057;
                                    }
                                    float _17593;
                                    float _17598;
                                    float _17603;
                                    int _17608;
                                    if (_6065)
                                    {
                                        bool _6071 = _5880.x > 0.0;
                                        float _17594;
                                        if (_6071)
                                        {
                                            _17594 = -_5880.z;
                                        }
                                        else
                                        {
                                            _17594 = _5880.z;
                                        }
                                        _17608 = _6071 ? 0 : 1;
                                        _17603 = _6054;
                                        _17598 = -_5880.y;
                                        _17593 = _17594;
                                    }
                                    else
                                    {
                                        bool _6091 = _6056 >= _6054;
                                        bool _6099;
                                        if (_6091)
                                        {
                                            _6099 = _6056 >= _6052.z;
                                        }
                                        else
                                        {
                                            _6099 = _6091;
                                        }
                                        float _17595;
                                        float _17600;
                                        float _17605;
                                        int _17610;
                                        if (_6099)
                                        {
                                            bool _6105 = _5880.y > 0.0;
                                            float _17601;
                                            if (_6105)
                                            {
                                                _17601 = _5880.z;
                                            }
                                            else
                                            {
                                                _17601 = -_5880.z;
                                            }
                                            _17610 = _6105 ? 2 : 3;
                                            _17605 = _6056;
                                            _17600 = _17601;
                                            _17595 = _5880.x;
                                        }
                                        else
                                        {
                                            bool _6123 = _5880.z > 0.0;
                                            float _17597;
                                            if (_6123)
                                            {
                                                _17597 = _5880.x;
                                            }
                                            else
                                            {
                                                _17597 = -_5880.x;
                                            }
                                            _17610 = _6123 ? 4 : 5;
                                            _17605 = _6052.z;
                                            _17600 = -_5880.y;
                                            _17595 = _17597;
                                        }
                                        _17608 = _17610;
                                        _17603 = _17605;
                                        _17598 = _17600;
                                        _17593 = _17595;
                                    }
                                    float2 _6148 = (float2(_17593, _17598) / float2(2.0 * _17603)) + float2(0.5);
                                    _6148.y = 1.0 - _6148.y;
                                    float3 _5904 = float3(fast::clamp(_5743 + (_6148 * float2(0.03125)), _5808, _5814), _5793);
                                    float _17613;
                                    do
                                    {
                                        if (_17608 == 0)
                                        {
                                            _17613 = _2339.sample_compare(_2339Smplr, _5904.xy, _5793);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17608 == 1)
                                            {
                                                _17613 = _2350.sample_compare(_2350Smplr, _5904.xy, _5793);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17608 == 2)
                                                {
                                                    _17613 = _2361.sample_compare(_2361Smplr, _5904.xy, _5793);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17608 == 3)
                                                    {
                                                        _17613 = _2372.sample_compare(_2372Smplr, _5904.xy, _5793);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17608 == 4)
                                                        {
                                                            _17613 = _2383.sample_compare(_2383Smplr, _5904.xy, _5793);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17613 = _2390.sample_compare(_2390Smplr, _5904.xy, _5793);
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
                                    _5908 = _17592 + _17613;
                                }
                                _17630 = _17592 / float(_5834);
                                break;
                            } while(false);
                            if (_17630 <= 0.0)
                            {
                                _17725 = _17232;
                                _17724 = _17229;
                                break;
                            }
                            _17725 = _17232 + ((_5673 * _17572) * _17630);
                            _17724 = _17229 + (((_5673 * _17630) * _15760.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5573 + _3578), _17216)), _17215.w));
                            break;
                        } while(false);
                        _18098 = _17725;
                        _18097 = _17724;
                    }
                    else
                    {
                        _18098 = _17232;
                        _18097 = _17229;
                    }
                }
                float3 _17283;
                do
                {
                    float4 _6324 = _1445.sample(_1445Smplr, _3573._m7);
                    float3 _6332 = ((_6324.xyz * 2.0) - float3(1.0)) * _334._m15;
                    float _6250 = length(_6332);
                    if (_6250 == 0.0)
                    {
                        _17283 = _17232;
                        break;
                    }
                    float _6276 = _6250 * ((dot(_3573._m3, fast::normalize(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz) * _6332)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6276 == 0.0)
                    {
                        _17283 = _17232;
                        break;
                    }
                    float3 _6292 = (_3573._m0 * 0.0500000007450580596923828125) + float3(float(_334._m11) * 0.0005000000237487256526947021484375);
                    float3 _6347 = floor(_6292);
                    float3 _6350 = _6292 - _6347;
                    float3 _6358 = (_6350 * _6350) * (float3(3.0) - (_6350 * 2.0));
                    float3 _6432 = fract(_6347 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6441 = _6432 + float3(dot(_6432, _6432.yxz + float3(19.1900005340576171875)));
                    float _6443 = _6441.x;
                    float _6445 = _6441.y;
                    float _6448 = _6441.z;
                    float3 _6475 = fract((_6347 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6484 = _6475 + float3(dot(_6475, _6475.yxz + float3(19.1900005340576171875)));
                    float _6486 = _6484.x;
                    float _6488 = _6484.y;
                    float _6491 = _6484.z;
                    float _6372 = _6358.x;
                    float3 _6518 = fract((_6347 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6527 = _6518 + float3(dot(_6518, _6518.yxz + float3(19.1900005340576171875)));
                    float _6529 = _6527.x;
                    float _6531 = _6527.y;
                    float _6534 = _6527.z;
                    float3 _6561 = fract((_6347 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6570 = _6561 + float3(dot(_6561, _6561.yxz + float3(19.1900005340576171875)));
                    float _6572 = _6570.x;
                    float _6574 = _6570.y;
                    float _6577 = _6570.z;
                    float _6390 = _6358.z;
                    float3 _6604 = fract((_6347 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6613 = _6604 + float3(dot(_6604, _6604.yxz + float3(19.1900005340576171875)));
                    float _6615 = _6613.x;
                    float _6617 = _6613.y;
                    float _6620 = _6613.z;
                    float3 _6647 = fract((_6347 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6656 = _6647 + float3(dot(_6647, _6647.yxz + float3(19.1900005340576171875)));
                    float _6658 = _6656.x;
                    float _6660 = _6656.y;
                    float _6663 = _6656.z;
                    float3 _6690 = fract((_6347 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6699 = _6690 + float3(dot(_6690, _6690.yxz + float3(19.1900005340576171875)));
                    float _6701 = _6699.x;
                    float _6703 = _6699.y;
                    float _6706 = _6699.z;
                    float3 _6733 = fract((_6347 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6742 = _6733 + float3(dot(_6733, _6733.yxz + float3(19.1900005340576171875)));
                    float _6744 = _6742.x;
                    float _6746 = _6742.y;
                    float _6749 = _6742.z;
                    float _6427 = mix(mix(mix(dot(_6350, float3(-1.0) + (fract(float3((_6443 + _6445) * _6448, (_6443 + _6448) * _6445, (_6445 + _6448) * _6443)) * 2.0)), dot(_6350 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6486 + _6488) * _6491, (_6486 + _6491) * _6488, (_6488 + _6491) * _6486)) * 2.0)), _6372), mix(dot(_6350 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6529 + _6531) * _6534, (_6529 + _6534) * _6531, (_6531 + _6534) * _6529)) * 2.0)), dot(_6350 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6572 + _6574) * _6577, (_6572 + _6577) * _6574, (_6574 + _6577) * _6572)) * 2.0)), _6372), _6390), mix(mix(dot(_6350 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6615 + _6617) * _6620, (_6615 + _6620) * _6617, (_6617 + _6620) * _6615)) * 2.0)), dot(_6350 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6658 + _6660) * _6663, (_6658 + _6663) * _6660, (_6660 + _6663) * _6658)) * 2.0)), _6372), mix(dot(_6350 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6701 + _6703) * _6706, (_6701 + _6706) * _6703, (_6703 + _6706) * _6701)) * 2.0)), dot(_6350 - float3(1.0), float3(-1.0) + (fract(float3((_6744 + _6746) * _6749, (_6744 + _6749) * _6746, (_6746 + _6749) * _6744)) * 2.0)), _6372), _6390), _6358.y);
                    _17283 = _17232 + fast::max(float3(0.0), ((_4656 + _17232) * _6276) * fast::clamp(powr(1.019999980926513671875 - abs(_6427), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6794 = (_1026._m7 & 112) != int(0u);
                bool _6798 = (_1026._m7 & 8) != int(0u);
                bool _6801 = _1026._m14 != 0;
                float3 _17285;
                float3 _17286;
                _17286 = _17283;
                _17285 = _17229;
                float3 _18111;
                float3 _18112;
                float _18257;
                float _17490;
                for (int _17284 = 0; _17284 < _334._m27; _17490 = _18257, _17286 = _18112, _17285 = _18111, _17284++)
                {
                    float3 _6821 = fast::normalize(_334._m2 * float4(_334._m29[_17284]._m0.xyz, 0.0)).xyz;
                    float _6825 = dot(_6821, _17216);
                    float _17458;
                    if ((_6794 || _6798) || _6801)
                    {
                        _17458 = abs(_6825);
                    }
                    else
                    {
                        _17458 = fast::max(0.0, _6825);
                    }
                    if (_17458 <= 0.0)
                    {
                        _18257 = _17490;
                        _18112 = _17286;
                        _18111 = _17285;
                        continue;
                    }
                    float _17501;
                    if (_334._m29[_17284]._m5 > 0.0)
                    {
                        float _6940 = mix(1.0, _1794.sample(_1794Smplr, (((_3573._m0.xy + (_334._m41.xy * (_334._m41.z - _3573._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_17284]._m5 * fast::clamp(1.0 - ((_3573._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                        if (_6940 <= 0.0)
                        {
                            _18257 = _17490;
                            _18112 = _17286;
                            _18111 = _17285;
                            continue;
                        }
                        _17501 = _6940;
                    }
                    else
                    {
                        _17501 = 1.0;
                    }
                    float _17485;
                    do
                    {
                        if (_334._m29[_17284]._m3 == 0)
                        {
                            _17485 = 1.0;
                            break;
                        }
                        float2 _6992 = float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy);
                        bool _17477;
                        float _17486;
                        int _17461 = 0;
                        for (;;)
                        {
                            if (_17461 < _334._m29[_17284]._m3)
                            {
                                int _7075 = _17461 / 4;
                                int _7077 = spvSMod(_17461, 4);
                                float4 _7093 = _334._m29[_17284]._m7[_17461] * float4(_3573._m0 + (_4602 * _334._m29[_17284]._m2[_7075][_7077]), 1.0);
                                float _7096 = _7093.x * 0.5;
                                float _7097 = _7096 + 0.5;
                                float _7100 = _7093.y * 0.5;
                                float _7101 = 0.5 - _7100;
                                float _7103 = _7093.z;
                                float3 _7104 = float3(_7097, _7101, _7103);
                                float _7120 = _6992.x * 2.0;
                                float _7121 = fast::min(fast::min(_7097, _7101), fast::min(0.5 - _7096, _7100 + 0.5)) - _7120;
                                if ((isunordered(_7121, 0.0) || _7121 < 0.0))
                                {
                                    _17461++;
                                    continue;
                                }
                                float _7169 = float(_334._m29[_17284]._m4 + _17461);
                                int _17462;
                                float _17463;
                                _17463 = 0.0;
                                _17462 = -1;
                                float _17484;
                                for (; _17462 <= 1; _17463 = _17484, _17462++)
                                {
                                    _17484 = _17463;
                                    for (int _17482 = -1; _17482 <= 1; )
                                    {
                                        float4 _7196 = float4(_7104.xy + (float2(float(_17462), float(_17482)) * _6992), _7169, _7103);
                                        _17484 += _1909.sample_compare(_1909Smplr, _7196.xy, uint(rint(_7196.z)), _7103);
                                        _17482++;
                                        continue;
                                    }
                                }
                                float _7210 = _17463 * 0.111111111938953399658203125;
                                int _7141 = _17461 + 1;
                                bool _7147 = _334._m29[_17284]._m6 > 0.0;
                                float _17464;
                                if ((_7141 == _334._m29[_17284]._m3) && _7147)
                                {
                                    _17464 = mix(1.0, _7210, fast::clamp(_7121 / _334._m29[_17284]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17464 = _7210;
                                }
                                float _7017 = _7121 * 10.0;
                                bool _7019 = _7017 < 1.0;
                                bool _7026;
                                if (_7019)
                                {
                                    _7026 = _7141 < _334._m29[_17284]._m3;
                                }
                                else
                                {
                                    _7026 = _7019;
                                }
                                float _17474;
                                if (_7026)
                                {
                                    float4 _7235 = _334._m29[_17284]._m7[_7141] * float4(_3573._m0 + (_4602 * _334._m29[_17284]._m2[_7141 / 4][spvSMod(_7141, 4)]), 1.0);
                                    float _7238 = _7235.x * 0.5;
                                    float _7239 = _7238 + 0.5;
                                    float _7242 = _7235.y * 0.5;
                                    float _7243 = 0.5 - _7242;
                                    float _7245 = _7235.z;
                                    float3 _7246 = float3(_7239, _7243, _7245);
                                    float _7263 = fast::min(fast::min(_7239, _7243), fast::min(0.5 - _7238, _7242 + 0.5)) - _7120;
                                    float _17475;
                                    if (_7263 >= 0.0)
                                    {
                                        float _7311 = float(_334._m29[_17284]._m4 + _7141);
                                        int _17469;
                                        float _17470;
                                        _17470 = 0.0;
                                        _17469 = -1;
                                        float _17481;
                                        for (; _17469 <= 1; _17470 = _17481, _17469++)
                                        {
                                            _17481 = _17470;
                                            for (int _17479 = -1; _17479 <= 1; )
                                            {
                                                float4 _7338 = float4(_7246.xy + (float2(float(_17469), float(_17479)) * _6992), _7311, _7245);
                                                _17481 += _1909.sample_compare(_1909Smplr, _7338.xy, uint(rint(_7338.z)), _7245);
                                                _17479++;
                                                continue;
                                            }
                                        }
                                        float _7352 = _17470 * 0.111111111938953399658203125;
                                        float _17471;
                                        if (((_17461 + 2) == _334._m29[_17284]._m3) && _7147)
                                        {
                                            _17471 = mix(1.0, _7352, fast::clamp(_7263 / _334._m29[_17284]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17471 = _7352;
                                        }
                                        _17475 = mix(_17471, _17464, _7017);
                                    }
                                    else
                                    {
                                        float _17476;
                                        if (_7147)
                                        {
                                            _17476 = mix(1.0, _17464, _7017);
                                        }
                                        else
                                        {
                                            _17476 = _17464;
                                        }
                                        _17475 = _17476;
                                    }
                                    _17474 = _17475;
                                }
                                else
                                {
                                    _17474 = _17464;
                                }
                                _17486 = _17474;
                                _17477 = true;
                                break;
                            }
                            else
                            {
                                _17486 = _17490;
                                _17477 = false;
                                break;
                            }
                        }
                        if (_17477)
                        {
                            _17485 = _17486;
                            break;
                        }
                        _17485 = 1.0;
                        break;
                    } while(false);
                    float _6867 = _17501 * _17485;
                    if (_6867 <= 0.0)
                    {
                        _18257 = _17485;
                        _18112 = _17286;
                        _18111 = _17285;
                        continue;
                    }
                    float3 _7372 = (_334._m29[_17284]._m1.xyz * _334._m29[_17284]._m1.w) * _334._m13;
                    float3 _7385 = powr(fast::max(mix(float3(dot(_7372, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7372, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18257 = _17485;
                    _18112 = _17286 + ((_7385 * _17458) * _6867);
                    _18111 = _17285 + (((_7385 * _6867) * _15760.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6821 + _3578), _17216)), _17215.w));
                }
                _17312 = _17216;
                _17308 = _15760;
                _17293 = _17285;
                _17288 = _17286;
                _17287 = _4656;
            }
            else
            {
                _17312 = _16363;
                _17308 = _16382;
                _17293 = float3(0.0);
                _17288 = float3(0.0);
                _17287 = float3(0.0);
            }
            float3 _17302;
            float3 _17303;
            float3 _17304;
            if (_4185 > 0.0)
            {
                float3 _4223 = float3(_4185);
                bool _7437;
                if (_3593)
                {
                    _7437 = (_1026._m7 & 120) == 0;
                }
                else
                {
                    _7437 = _3593;
                }
                float3 _7440 = fast::normalize(_3573._m1);
                float3 _17290;
                _17290 = float3(0.0);
                float3 _18113;
                for (int _17289 = 0; _17289 < _334._m27; _17290 = _18113, _17289++)
                {
                    float _7453 = dot(_334._m29[_17289]._m0.xyz, _7440);
                    float _17436;
                    if (_7437)
                    {
                        _17436 = fast::max(0.0, _7453);
                    }
                    else
                    {
                        _17436 = abs(_7453);
                    }
                    if (_17436 <= 0.0)
                    {
                        _18113 = _17290;
                        continue;
                    }
                    float _17438;
                    if (_334._m29[_17289]._m5 > 0.0)
                    {
                        _17438 = mix(1.0, _1794.sample(_1794Smplr, (((_3573._m0.xy + (_334._m41.xy * (_334._m41.z - _3573._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_17289]._m5 * fast::clamp(1.0 - ((_3573._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17438 = 1.0;
                    }
                    float _17451;
                    if (_17438 > 0.0)
                    {
                        float _17441;
                        do
                        {
                            int _7569 = _334._m29[_17289]._m3 - 1;
                            if (_7569 < 0)
                            {
                                _17441 = 1.0;
                                break;
                            }
                            float4 _7650 = _334._m29[_17289]._m7[_7569] * float4(_3573._m0 + (_7440 * _334._m29[_17289]._m2[_7569 / 4][spvSMod(_7569, 4)]), 1.0);
                            float _7653 = _7650.x * 0.5;
                            float _7654 = _7653 + 0.5;
                            float _7657 = _7650.y * 0.5;
                            float _7658 = 0.5 - _7657;
                            float _7660 = _7650.z;
                            float _7678 = fast::min(fast::min(_7654, _7658), fast::min(0.5 - _7653, _7657 + 0.5)) - ((float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7678, 0.0) || _7678 < 0.0))
                            {
                                _17441 = 1.0;
                                break;
                            }
                            float4 _7605 = float4(_7654, _7658, float(_334._m29[_17289]._m4 + _7569), _7660);
                            float _7607 = _1909.sample_compare(_1909Smplr, _7605.xy, uint(rint(_7605.z)), _7660);
                            float _17440;
                            if (_334._m29[_17289]._m6 > 0.0)
                            {
                                _17440 = mix(1.0, _7607, fast::clamp(_7678 / _334._m29[_17289]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17440 = _7607;
                            }
                            _17441 = _17440;
                            break;
                        } while(false);
                        _17451 = _17438 * _17441;
                    }
                    else
                    {
                        _17451 = _17438;
                    }
                    float3 _7700 = (_334._m29[_17289]._m1.xyz * _334._m29[_17289]._m1.w) * _334._m13;
                    _18113 = _17290 + ((powr(fast::max(mix(float3(dot(_7700, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7700, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17436) * _17451);
                }
                _17304 = mix(_17287, _3573._m9, _4223);
                _17303 = mix(_17288, _3573._m10 + _17290, _4223);
                _17302 = _17293 * (1.0 - _4185);
            }
            else
            {
                _17304 = _17287;
                _17303 = _17288;
                _17302 = _17293;
            }
            bool _7739;
            float _17355;
            do
            {
                _7739 = _334._m42.x <= 0.0;
                if (_7739)
                {
                    _17355 = 1.0;
                    break;
                }
                float _17351;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17351 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17351 = gl_FragCoord.z;
                }
                float _7769 = (_334._m9.x * _334._m9.y) / ((_17351 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                int2 _7772 = int2(_1522.get_width(), _1522.get_height());
                float2 _7784 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_7772)) - float2(0.5);
                int2 _7787 = int2(floor(_7784));
                float2 _7791 = _7784 - float2(_7787);
                float _7794 = (0.02999999932944774627685546875 * _7769) + 0.0500000007450580596923828125;
                float _17353;
                float _17354;
                _17354 = 0.0;
                _17353 = 0.0;
                for (int _17352 = 0; _17352 < 4; )
                {
                    int2 _7804 = int2(_17352 & 1, _17352 >> 1);
                    float4 _7814 = _1522.read(uint2(clamp(_7787 + _7804, int2(0), _7772 - int2(1))), 0);
                    float2 _7821 = mix(float2(1.0) - _7791, _7791, float2(_7804));
                    float _7827 = (_7814.y - _7769) / _7794;
                    float _7837 = 1.0 + (_7827 * _7827);
                    float _7843 = ((_7821.x * _7821.y) + 0.001000000047497451305389404296875) / (_7837 * _7837);
                    _17354 += _7843;
                    _17353 += (_7814.x * _7843);
                    _17352++;
                    continue;
                }
                _17355 = _17353 / _17354;
                break;
            } while(false);
            float4 _3713 = out.m_3567;
            float3 _7882 = powr(fast::max((powr(fast::max(_3713.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17304 * (1.0 - (in.m_3436 * _334._m16))) * _17355) + _17303)) + _17302, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3567.x = _7882.x;
            out.m_3567.y = _7882.y;
            out.m_3567.z = _7882.z;
            if (_1026._m31 > 0.0)
            {
                float3 _17413;
                do
                {
                    float _7910 = 1.0 - _4185;
                    if (_7910 <= 0.0)
                    {
                        _17413 = out.m_3567.xyz;
                        break;
                    }
                    float3x3 _7925 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz));
                    float3 _7932 = _7925 * reflect(-_3578, _17312);
                    float _8004 = _7932.z;
                    float _8030 = fast::max(dot(_7932, _334._m31.xyz), 0.0);
                    float _8034 = 1.0 - abs(_8004);
                    float _17405;
                    do
                    {
                        if (_334._m7.z <= 0.0)
                        {
                            _17405 = 0.0;
                            break;
                        }
                        float3 _8089 = fast::normalize(_7932);
                        float _8091 = _8089.z;
                        float _17404;
                        if (_8091 > 0.0)
                        {
                            float3 _8155 = -(_7925 * _334._m2[3].xyz);
                            float _8095 = _8155.z;
                            _17404 = fast::clamp((fast::max(_334._m35 - _8095, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_8095, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_8091 * _334._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17404 = 1.0;
                        }
                        _17405 = ((_334._m6.w * _334._m34) * (1.0 - smoothstep(0.0, _334._m7.z, _8091))) * mix(_17404, 1.0, _334._m36);
                        break;
                    } while(false);
                    float3 _17407;
                    _17407 = float3(0.0);
                    for (int _17406 = 0; _17406 < _334._m27; )
                    {
                        float3 _8219 = (_334._m29[_17406]._m1.xyz * _334._m29[_17406]._m1.w) * _334._m13;
                        _17407 += (powr(fast::max(mix(float3(dot(_8219, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8219, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_334._m29[_17406]._m0.z, 0.0));
                        _17406++;
                        continue;
                    }
                    float _7956 = 1.0 - fast::clamp(dot(_17312, _3578), 0.0, 1.0);
                    float _7959 = _7956 * _7956;
                    float3 _7963 = fast::min(_17308.xyz, float3(1.0));
                    float _17412;
                    do
                    {
                        if (_7739)
                        {
                            _17412 = 1.0;
                            break;
                        }
                        float _17408;
                        if (gl_FragCoord.z >= 0.89999997615814208984375)
                        {
                            _17408 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                        }
                        else
                        {
                            _17408 = gl_FragCoord.z;
                        }
                        float _8288 = (_334._m9.x * _334._m9.y) / ((_17408 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                        int2 _8291 = int2(_1522.get_width(), _1522.get_height());
                        float2 _8303 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_8291)) - float2(0.5);
                        int2 _8306 = int2(floor(_8303));
                        float2 _8310 = _8303 - float2(_8306);
                        float _8313 = (0.02999999932944774627685546875 * _8288) + 0.0500000007450580596923828125;
                        float _17410;
                        float _17411;
                        _17411 = 0.0;
                        _17410 = 0.0;
                        for (int _17409 = 0; _17409 < 4; )
                        {
                            int2 _8323 = int2(_17409 & 1, _17409 >> 1);
                            float4 _8333 = _1522.read(uint2(clamp(_8306 + _8323, int2(0), _8291 - int2(1))), 0);
                            float2 _8340 = mix(float2(1.0) - _8310, _8310, float2(_8323));
                            float _8346 = (_8333.y - _8288) / _8313;
                            float _8356 = 1.0 + (_8346 * _8346);
                            float _8362 = ((_8340.x * _8340.y) + 0.001000000047497451305389404296875) / (_8356 * _8356);
                            _17411 += _8362;
                            _17410 += (_8333.x * _8362);
                            _17409++;
                            continue;
                        }
                        _17412 = _17410 / _17411;
                        break;
                    } while(false);
                    float3 _8389 = fast::max(powr(fast::max(out.m_3567.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7963 + ((float3(1.0) - _7963) * ((_7959 * _7959) * _7956))) * mix(_17407 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_896.sample(_896Smplr, float3(-_7932.x, _7932.y, _8004), level(fast::clamp(7.0 - log2(_17308.w + 1.0), 0.0, 6.0))).xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_8030 * _8030) * _8030) * _8030) * _8034) * _8034) + (0.5 * powr(_8030, 64.0)))), _334._m6.xyz, float3(fast::max(_17405, _334._m6.w * _334._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8004)))) * _17412) * _1026._m31) * _7910), float3(0.0));
                    _17413 = powr(_8389, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3567.x = _17413.x;
                out.m_3567.y = _17413.y;
                out.m_3567.z = _17413.z;
            }
            float4 _3743 = out.m_3567;
            float _8398 = _334._m6.w * _334._m34;
            float3 _8472 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz)) * _334._m2[3].xyz;
            float3 _8473 = -_8472;
            float _8425 = _8473.z;
            float _8429 = fast::min(_8425, _3573._m0.z);
            float _8433 = fast::max(_8425, _3573._m0.z);
            float _8436 = _8433 - _8429;
            float _17422;
            if (_8436 > 1.0)
            {
                _17422 = ((fast::min(_8433, _334._m35) - fast::min(_8429, _334._m35)) + (_334._m37 * (exp((-fast::max(fast::max(_8429, _334._m35) - _334._m35, 0.0)) / _334._m37) - exp((-fast::max(fast::max(_8433, _334._m35) - _334._m35, 0.0)) / _334._m37)))) / _8436;
            }
            else
            {
                _17422 = exp((-fast::max((0.5 * (_8429 + _8433)) - _334._m35, 0.0)) / _334._m37);
            }
            float3 _3756 = mix(_3743.xyz, _334._m6.xyz, float3(_8398 * smoothstep(_334._m7.x, fast::max(_334._m7.y, _334._m7.x + 1.0), _3583 * mix(_17422, 1.0, _334._m36))));
            out.m_3567.x = _3756.x;
            out.m_3567.y = _3756.y;
            out.m_3567.z = _3756.z;
            if (_334._m42.z > 0.0)
            {
                float _17427;
                do
                {
                    if (_7739)
                    {
                        _17427 = 1.0;
                        break;
                    }
                    float _17423;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17423 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17423 = gl_FragCoord.z;
                    }
                    float _8597 = (_334._m9.x * _334._m9.y) / ((_17423 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                    int2 _8600 = int2(_1522.get_width(), _1522.get_height());
                    float2 _8612 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_8600)) - float2(0.5);
                    int2 _8615 = int2(floor(_8612));
                    float2 _8619 = _8612 - float2(_8615);
                    float _8622 = (0.02999999932944774627685546875 * _8597) + 0.0500000007450580596923828125;
                    float _17425;
                    float _17426;
                    _17426 = 0.0;
                    _17425 = 0.0;
                    for (int _17424 = 0; _17424 < 4; )
                    {
                        int2 _8632 = int2(_17424 & 1, _17424 >> 1);
                        float4 _8642 = _1522.read(uint2(clamp(_8615 + _8632, int2(0), _8600 - int2(1))), 0);
                        float2 _8649 = mix(float2(1.0) - _8619, _8619, float2(_8632));
                        float _8655 = (_8642.y - _8597) / _8622;
                        float _8665 = 1.0 + (_8655 * _8655);
                        float _8671 = ((_8649.x * _8649.y) + 0.001000000047497451305389404296875) / (_8665 * _8665);
                        _17426 += _8671;
                        _17425 += (_8642.x * _8671);
                        _17424++;
                        continue;
                    }
                    _17427 = _17425 / _17426;
                    break;
                } while(false);
                out.m_3567.x = _17427;
                out.m_3567.y = _17427;
                out.m_3567.z = _17427;
            }
            float _17432;
            do
            {
                if (_334._m6.w <= 0.0)
                {
                    _17432 = 0.0;
                    break;
                }
                float _17428;
                do
                {
                    if (_334._m28.y <= 0.0)
                    {
                        _17428 = 0.0;
                        break;
                    }
                    _17428 = smoothstep(_334._m28.x, fast::max(_334._m28.y, _334._m28.x + 1.0), distance(_8473, _3573._m0));
                    break;
                } while(false);
                float _17431;
                do
                {
                    if (_334._m7.w <= 0.0)
                    {
                        _17431 = 0.0;
                        break;
                    }
                    float _17430;
                    _17430 = 0.0;
                    for (int _17429 = 0; _17429 < 16; )
                    {
                        float2 _8788 = mix(_8473.xy, _3573._m0.xy, float2((float(_17429) + 0.5) * 0.0625));
                        float2 _8799 = fast::min(_8788 - _334._m8.xy, _334._m8.zw - _8788);
                        _17430 += (1.0 - smoothstep(0.0, _334._m7.w, fast::min(_8799.x, _8799.y)));
                        _17429++;
                        continue;
                    }
                    _17431 = 1.0 - exp(-(((_17430 * 0.375) * distance(_8473.xy, _3573._m0.xy)) / _334._m7.w));
                    break;
                } while(false);
                _17432 = _334._m6.w * fast::max(_17428, _17431);
                break;
            } while(false);
            if (_17432 > 0.0)
            {
                float4 _3785 = out.m_3567;
                float3 _8839 = fast::normalize(_3573._m0 + _8472);
                float4 _8873 = _896.sample(_896Smplr, float3(-_8839.x, _8839.yz));
                float _8896 = fast::max(dot(_8839, _334._m31.xyz), 0.0);
                float _8900 = 1.0 - abs(_8839.z);
                float _17434;
                do
                {
                    if (_334._m7.z <= 0.0)
                    {
                        _17434 = 0.0;
                        break;
                    }
                    float3 _8955 = fast::normalize(_8839);
                    float _8957 = _8955.z;
                    float _17433;
                    if (_8957 > 0.0)
                    {
                        _17433 = fast::clamp((fast::max(_334._m35 - _8425, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_8425, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_8957 * _334._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17433 = 1.0;
                    }
                    _17434 = (_8398 * (1.0 - smoothstep(0.0, _334._m7.z, _8957))) * mix(_17433, 1.0, _334._m36);
                    break;
                } while(false);
                float3 _3793 = mix(_3785.xyz, mix((_8873.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_8896 * _8896) * _8896) * _8896) * _8900) * _8900) + (0.5 * powr(_8896, 64.0)))), _334._m6.xyz, float3(fast::max(_17434, _334._m6.w * _334._m30.w))), float3(_17432));
                out.m_3567.x = _3793.x;
                out.m_3567.y = _3793.y;
                out.m_3567.z = _3793.z;
            }
        }
        else
        {
            float4 _16342;
            if ((_1026._m14 & 33554432) == 33554432)
            {
                float3 _9087 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz)) * _334._m2[3].xyz;
                float3 _9088 = -_9087;
                float3 _9043 = fast::normalize(_3573._m0 + _9087);
                float3 _9048 = faceforward(fast::normalize(_3573._m1), _9043, _3573._m1);
                float _9053 = fast::clamp(1.0 + dot(_9048, _9043), 0.0, 1.0);
                float3 _9056 = reflect(_9043, _9048);
                float4 _9104 = _896.sample(_896Smplr, float3(-_9056.x, _9056.yz));
                float _9127 = fast::max(dot(_9056, _334._m31.xyz), 0.0);
                float _9131 = 1.0 - abs(_9056.z);
                float _16341;
                do
                {
                    if (_334._m7.z <= 0.0)
                    {
                        _16341 = 0.0;
                        break;
                    }
                    float3 _9186 = fast::normalize(_9056);
                    float _9188 = _9186.z;
                    float _16340;
                    if (_9188 > 0.0)
                    {
                        float _9192 = _9088.z;
                        _16340 = fast::clamp((fast::max(_334._m35 - _9192, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_9192, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_9188 * _334._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16340 = 1.0;
                    }
                    _16341 = ((_334._m6.w * _334._m34) * (1.0 - smoothstep(0.0, _334._m7.z, _9188))) * mix(_16340, 1.0, _334._m36);
                    break;
                } while(false);
                float3 _9115 = mix((_9104.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_9127 * _9127) * _9127) * _9127) * _9131) * _9131) + (0.5 * powr(_9127, 64.0)))), _334._m6.xyz, float3(fast::max(_16341, _334._m6.w * _334._m30.w)));
                _16342 = float4(_9115, mix(0.07999999821186065673828125, 1.0, (((_9053 * _9053) * _9053) * _9053) * _9053)) * _3573._m8;
            }
            else
            {
                float4 _16339;
                do
                {
                    if ((_1026._m14 & 2048) == 2048)
                    {
                        _16339 = mix(_1163.sample(_1163Smplr, _3573._m6), _1167.sample(_1167Smplr, _3573._m6), float4(_1026._m21));
                        break;
                    }
                    _16339 = _1163.sample(_1163Smplr, _3573._m6);
                    break;
                } while(false);
                _16342 = _16339 * _3573._m8;
            }
            float4 _16345;
            if (_334._m26 == 2)
            {
                float3 _16343;
                do
                {
                    int3 _9350 = clamp(int3(floor(((_3573._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                    int _9377 = (((((_9350.z * int(_334._m5._m3.y)) + _9350.y) * int(_334._m5._m3.x)) + _9350.x) * 2) + 1;
                    if (_1371._m0[_9377] < 3)
                    {
                        _16343 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_9377] < 6)
                        {
                            _16343 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1371._m0[_9377] < 9)
                            {
                                _16343 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16343 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9299 = _16343 * (0.5 + dot(_16342.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16035 = _16342;
                _16035.x = _9299.x;
                _16035.y = _9299.y;
                _16035.z = _9299.z;
                _16345 = _16035;
            }
            else
            {
                _16345 = _16342;
            }
            out.m_3567 = _16345;
            if ((_1026._m14 & 65536) == 65536)
            {
                float _9419 = fast::clamp((_3583 - _334._m17) * 0.0078125, 0.0, 1.0);
                float3 _16519;
                float3 _16520;
                float3 _16525;
                if (_9419 < 1.0)
                {
                    float4 _16447;
                    float3 _16448;
                    if ((_1026._m14 & 131072) == 131072)
                    {
                        _16448 = fast::normalize(_3573._m3);
                        _16447 = float4(_16345.xyz, powr(1.0 + _1026._m11, 4.0));
                    }
                    else
                    {
                        float3 _9551 = float3(_3573._m6, 1.0);
                        float3 _9562 = float3(_1026._m9, _1026._m9, 1.0);
                        float3 _9587 = float3(_3573._m6, 2.0);
                        float4 _9588 = _1001.sample(_1001Smplr, _9587.xy, uint(rint(_9587.z)));
                        float3 _9593 = _9588.xyz * _1026._m10;
                        float4 _16041;
                        _16041.x = _9593.x;
                        _16041.y = _9593.y;
                        _16041.z = _9593.z;
                        float2 _9620;
                        _9620.x = _1001.calculate_clamped_lod(_1001Smplr, _3573._m6);
                        _9620.y = _1001.calculate_unclamped_lod(_1001Smplr, _3573._m6);
                        float _9642 = powr(1.0 + (_1026._m11 * _9588.w), 4.0);
                        _16448 = fast::normalize(float3x3(_3573._m4, _3573._m5, _3573._m3) * (((_1001.sample(_1001Smplr, _9551.xy, uint(rint(_9551.z))).xyz * 2.0) - float3(1.0)) * _9562));
                        _16447 = float4(_16041.xyz * powr((_9642 + 8.0) / (powr(1.0 + _1026._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9642 * fast::min(1.0 / (1.0 + (_9642 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _9551.xy, uint(rint(_9551.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9562), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9642 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _9551.xy, uint(rint(_9551.z)), level(fast::max(1.0, _9620.x))).xyz * 2.0) - float3(1.0)) * _9562), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9713 = powr(fast::max(_16447.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _16056;
                    _16056.x = _9713.x;
                    _16056.y = _9713.y;
                    _16056.z = _9713.z;
                    float _9721 = fract(sin(dot(_3573._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9431 = sin(_9721);
                    float _9433 = cos(_9721);
                    float3 _9836 = fast::normalize(_3573._m1);
                    float _9857 = 0.5 * _9836.z;
                    float4 _9895 = _1460.sample(_1460Smplr, _3573._m7);
                    float4 _9902 = _1460.sample(_1460Smplr, _3573._m7);
                    float _9867 = fast::max(0.25, _9895.y) * (1.0 - (_9902.x * _334._m16));
                    float3 _16450;
                    _16450 = float3(0.0);
                    for (int _16449 = 0; _16449 < _334._m27; )
                    {
                        float3 _9955 = (_334._m29[_16449]._m1.xyz * _334._m29[_16449]._m1.w) * _334._m13;
                        _16450 += (powr(fast::max(mix(float3(dot(_9955, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9955, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_334._m29[_16449]._m0.z, 0.0));
                        _16449++;
                        continue;
                    }
                    float3 _9890 = (powr(fast::max((powr(float3(2.0) + _896.sample(_896Smplr, _9836, level(6.0)).xyz, float3(2.0)) * float3(_334._m12)) * _9867, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9857)) + (((_16450 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9867), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9857));
                    float3 _16462;
                    float3 _16465;
                    if (_334._m23 == 0)
                    {
                        int3 _9996 = clamp(int3(floor(((_3573._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                        int _10017 = ((((_9996.z * int(_334._m5._m3.y)) + _9996.y) * int(_334._m5._m3.x)) + _9996.x) * 2;
                        int _10023 = _10017 + 1;
                        float3 _16463;
                        float3 _16466;
                        _16466 = float3(0.0);
                        _16463 = float3(0.0);
                        float3 _17135;
                        float3 _17136;
                        for (int _16451 = 0; _16451 < _1371._m0[_10023]; _16466 = _17136, _16463 = _17135, _16451++)
                        {
                            int _9766 = _1371._m0[_10017] + _16451;
                            do
                            {
                                float3 _10060 = _2989._m1[_1388._m0[_9766]]._m0.xyz - _3573._m0;
                                float _10069 = fast::clamp(1.0 - (length(_10060) / _2989._m1[_1388._m0[_9766]]._m0.w), 0.0, 1.0);
                                if (_10069 <= 0.0)
                                {
                                    _17136 = _16466;
                                    _17135 = _16463;
                                    break;
                                }
                                float3 _10083 = fast::normalize(_334._m2 * float4(_10060, 0.0)).xyz;
                                float _10098 = dot(_10083, _16448);
                                float _16983;
                                if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                                {
                                    _16983 = abs(_10098);
                                }
                                else
                                {
                                    _16983 = fast::max(0.0, _10098);
                                }
                                if ((_10069 * _16983) <= 0.0)
                                {
                                    _17136 = _16466;
                                    _17135 = _16463;
                                    break;
                                }
                                float3 _10170 = (_2989._m1[_1388._m0[_9766]]._m1.xyz * _2989._m1[_1388._m0[_9766]]._m1.w) * _334._m13;
                                float3 _10183 = powr(fast::max(mix(float3(dot(_10170, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10170, float3(_334._m14)) * _10069, float3(0.0)), float3(2.2000000476837158203125));
                                float _17041;
                                do
                                {
                                    if (_2989._m1[_1388._m0[_9766]]._m2.x < 0.0)
                                    {
                                        _17041 = 1.0;
                                        break;
                                    }
                                    float2 _10246 = float2(int2(_2339.get_width(), _2339.get_height()));
                                    float2 _10253 = _2989._m1[_1388._m0[_9766]]._m2 / _10246;
                                    float3 _10263 = _3573._m0 - _2989._m1[_1388._m0[_9766]]._m0.xyz;
                                    float _10275 = ((_2989._m1[_1388._m0[_9766]]._m0.w * 3.0) * (length(_10263) / _2989._m1[_1388._m0[_9766]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10297 = (_3573._m0 + ((_3573._m1 * _10275) * (1.0 - fast::max(dot(_3573._m1, fast::normalize(-_10263)), 0.0)))) - _2989._m1[_1388._m0[_9766]]._m0.xyz;
                                    float _10303 = length(_10297) / _2989._m1[_1388._m0[_9766]]._m0.w;
                                    float3 _10434 = abs(_10297);
                                    float _10436 = _10434.x;
                                    float _10438 = _10434.y;
                                    bool _10439 = _10436 >= _10438;
                                    bool _10447;
                                    if (_10439)
                                    {
                                        _10447 = _10436 >= _10434.z;
                                    }
                                    else
                                    {
                                        _10447 = _10439;
                                    }
                                    int _16986;
                                    if (_10447)
                                    {
                                        _16986 = (_10297.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10473 = _10438 >= _10436;
                                        bool _10481;
                                        if (_10473)
                                        {
                                            _10481 = _10438 >= _10434.z;
                                        }
                                        else
                                        {
                                            _10481 = _10473;
                                        }
                                        int _16988;
                                        if (_10481)
                                        {
                                            _16988 = (_10297.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16988 = (_10297.z > 0.0) ? 4 : 5;
                                        }
                                        _16986 = _16988;
                                    }
                                    float3 _16991;
                                    float3 _16996;
                                    if (_16986 == 0)
                                    {
                                        _16996 = float3(0.0, -1.0, 0.0);
                                        _16991 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16992;
                                        float3 _16997;
                                        if (_16986 == 1)
                                        {
                                            _16997 = float3(0.0, -1.0, 0.0);
                                            _16992 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16993;
                                            float3 _16998;
                                            if (_16986 == 2)
                                            {
                                                _16998 = float3(0.0, 0.0, 1.0);
                                                _16993 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10545 = _16986 == 3;
                                                float3 _16994;
                                                if (_10545)
                                                {
                                                    _16994 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16994 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16986 == 4));
                                                }
                                                _16998 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10545));
                                                _16993 = _16994;
                                            }
                                            _16997 = _16998;
                                            _16992 = _16993;
                                        }
                                        _16996 = _16997;
                                        _16991 = _16992;
                                    }
                                    float2 _10315 = float2(0.5) / _10246;
                                    float2 _10318 = _10253 + _10315;
                                    float2 _10324 = (_10253 + float2(0.03125)) - _10315;
                                    float _10331 = _10069 * fast::clamp(1.0 - (_3583 * 0.00048828125), 0.0, 1.0);
                                    int _17001;
                                    if (_10331 > 0.300000011920928955078125)
                                    {
                                        _17001 = 1;
                                    }
                                    else
                                    {
                                        _17001 = (_10331 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10344 = max(1, (_334._m18 / _17001));
                                    float _17003;
                                    _17003 = 0.0;
                                    float _10418;
                                    for (int _17002 = 0; _17002 < _10344; _17003 = _10418, _17002++)
                                    {
                                        float3 _10390 = _10297 + (((_16991 * ((_9433 * _2606[_17002].x) - (_9431 * _2606[_17002].y))) - (_16996 * ((_9431 * _2606[_17002].x) + (_9433 * _2606[_17002].y)))) * _10275);
                                        float3 _10562 = abs(_10390);
                                        float _10564 = _10562.x;
                                        float _10566 = _10562.y;
                                        bool _10567 = _10564 >= _10566;
                                        bool _10575;
                                        if (_10567)
                                        {
                                            _10575 = _10564 >= _10562.z;
                                        }
                                        else
                                        {
                                            _10575 = _10567;
                                        }
                                        float _17004;
                                        float _17009;
                                        float _17014;
                                        int _17019;
                                        if (_10575)
                                        {
                                            bool _10581 = _10390.x > 0.0;
                                            float _17005;
                                            if (_10581)
                                            {
                                                _17005 = -_10390.z;
                                            }
                                            else
                                            {
                                                _17005 = _10390.z;
                                            }
                                            _17019 = _10581 ? 0 : 1;
                                            _17014 = _10564;
                                            _17009 = -_10390.y;
                                            _17004 = _17005;
                                        }
                                        else
                                        {
                                            bool _10601 = _10566 >= _10564;
                                            bool _10609;
                                            if (_10601)
                                            {
                                                _10609 = _10566 >= _10562.z;
                                            }
                                            else
                                            {
                                                _10609 = _10601;
                                            }
                                            float _17006;
                                            float _17011;
                                            float _17016;
                                            int _17021;
                                            if (_10609)
                                            {
                                                bool _10615 = _10390.y > 0.0;
                                                float _17012;
                                                if (_10615)
                                                {
                                                    _17012 = _10390.z;
                                                }
                                                else
                                                {
                                                    _17012 = -_10390.z;
                                                }
                                                _17021 = _10615 ? 2 : 3;
                                                _17016 = _10566;
                                                _17011 = _17012;
                                                _17006 = _10390.x;
                                            }
                                            else
                                            {
                                                bool _10633 = _10390.z > 0.0;
                                                float _17008;
                                                if (_10633)
                                                {
                                                    _17008 = _10390.x;
                                                }
                                                else
                                                {
                                                    _17008 = -_10390.x;
                                                }
                                                _17021 = _10633 ? 4 : 5;
                                                _17016 = _10562.z;
                                                _17011 = -_10390.y;
                                                _17006 = _17008;
                                            }
                                            _17019 = _17021;
                                            _17014 = _17016;
                                            _17009 = _17011;
                                            _17004 = _17006;
                                        }
                                        float2 _10658 = (float2(_17004, _17009) / float2(2.0 * _17014)) + float2(0.5);
                                        _10658.y = 1.0 - _10658.y;
                                        float3 _10414 = float3(fast::clamp(_10253 + (_10658 * float2(0.03125)), _10318, _10324), _10303);
                                        float _17024;
                                        do
                                        {
                                            if (_17019 == 0)
                                            {
                                                _17024 = _2339.sample_compare(_2339Smplr, _10414.xy, _10303);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17019 == 1)
                                                {
                                                    _17024 = _2350.sample_compare(_2350Smplr, _10414.xy, _10303);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17019 == 2)
                                                    {
                                                        _17024 = _2361.sample_compare(_2361Smplr, _10414.xy, _10303);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17019 == 3)
                                                        {
                                                            _17024 = _2372.sample_compare(_2372Smplr, _10414.xy, _10303);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17019 == 4)
                                                            {
                                                                _17024 = _2383.sample_compare(_2383Smplr, _10414.xy, _10303);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17024 = _2390.sample_compare(_2390Smplr, _10414.xy, _10303);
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
                                        _10418 = _17003 + _17024;
                                    }
                                    _17041 = _17003 / float(_10344);
                                    break;
                                } while(false);
                                if (_17041 <= 0.0)
                                {
                                    _17136 = _16466;
                                    _17135 = _16463;
                                    break;
                                }
                                _17136 = _16466 + ((_10183 * _16983) * _17041);
                                _17135 = _16463 + (((_10183 * _17041) * _16056.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10083 + _3578), _16448)), _16447.w));
                                break;
                            } while(false);
                        }
                        _16465 = _16466;
                        _16462 = _16463;
                    }
                    else
                    {
                        _16465 = float3(0.0);
                        _16462 = float3(0.0);
                    }
                    float3 _16461;
                    float3 _16464;
                    _16464 = _16465;
                    _16461 = _16462;
                    spvUnsafeArray<uint4, 4> _9734;
                    float3 _17933;
                    float3 _17934;
                    for (int _16452 = 0; _16452 < _3019._m0; _16464 = _17934, _16461 = _17933, _16452++)
                    {
                        _9734[0] = _3026._m0[0u];
                        _9734[1] = _3026._m0[1u];
                        _9734[2] = _3026._m0[2u];
                        _9734[3] = _3026._m0[3u];
                        if ((_9734[_16452 >> 7][(_16452 >> 5) & 3] & (1u << uint(_16452 & 31))) != 0u)
                        {
                            float3 _16955;
                            float3 _16956;
                            do
                            {
                                float3 _10784 = _3019._m1[_16452]._m0.xyz - _3573._m0;
                                float _10793 = fast::clamp(1.0 - (length(_10784) / _3019._m1[_16452]._m0.w), 0.0, 1.0);
                                if (_10793 <= 0.0)
                                {
                                    _16956 = _16464;
                                    _16955 = _16461;
                                    break;
                                }
                                float3 _10807 = fast::normalize(_334._m2 * float4(_10784, 0.0)).xyz;
                                float _10822 = dot(_10807, _16448);
                                float _16803;
                                if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                                {
                                    _16803 = abs(_10822);
                                }
                                else
                                {
                                    _16803 = fast::max(0.0, _10822);
                                }
                                if ((_10793 * _16803) <= 0.0)
                                {
                                    _16956 = _16464;
                                    _16955 = _16461;
                                    break;
                                }
                                float3 _10894 = (_3019._m1[_16452]._m1.xyz * _3019._m1[_16452]._m1.w) * _334._m13;
                                float3 _10907 = powr(fast::max(mix(float3(dot(_10894, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10894, float3(_334._m14)) * _10793, float3(0.0)), float3(2.2000000476837158203125));
                                float _16861;
                                do
                                {
                                    if (_3019._m1[_16452]._m2.x < 0.0)
                                    {
                                        _16861 = 1.0;
                                        break;
                                    }
                                    float2 _10970 = float2(int2(_2339.get_width(), _2339.get_height()));
                                    float2 _10977 = _3019._m1[_16452]._m2 / _10970;
                                    float3 _10987 = _3573._m0 - _3019._m1[_16452]._m0.xyz;
                                    float _10999 = ((_3019._m1[_16452]._m0.w * 3.0) * (length(_10987) / _3019._m1[_16452]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11021 = (_3573._m0 + ((_3573._m1 * _10999) * (1.0 - fast::max(dot(_3573._m1, fast::normalize(-_10987)), 0.0)))) - _3019._m1[_16452]._m0.xyz;
                                    float _11027 = length(_11021) / _3019._m1[_16452]._m0.w;
                                    float3 _11158 = abs(_11021);
                                    float _11160 = _11158.x;
                                    float _11162 = _11158.y;
                                    bool _11163 = _11160 >= _11162;
                                    bool _11171;
                                    if (_11163)
                                    {
                                        _11171 = _11160 >= _11158.z;
                                    }
                                    else
                                    {
                                        _11171 = _11163;
                                    }
                                    int _16806;
                                    if (_11171)
                                    {
                                        _16806 = (_11021.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11197 = _11162 >= _11160;
                                        bool _11205;
                                        if (_11197)
                                        {
                                            _11205 = _11162 >= _11158.z;
                                        }
                                        else
                                        {
                                            _11205 = _11197;
                                        }
                                        int _16808;
                                        if (_11205)
                                        {
                                            _16808 = (_11021.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16808 = (_11021.z > 0.0) ? 4 : 5;
                                        }
                                        _16806 = _16808;
                                    }
                                    float3 _16811;
                                    float3 _16816;
                                    if (_16806 == 0)
                                    {
                                        _16816 = float3(0.0, -1.0, 0.0);
                                        _16811 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16812;
                                        float3 _16817;
                                        if (_16806 == 1)
                                        {
                                            _16817 = float3(0.0, -1.0, 0.0);
                                            _16812 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16813;
                                            float3 _16818;
                                            if (_16806 == 2)
                                            {
                                                _16818 = float3(0.0, 0.0, 1.0);
                                                _16813 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11269 = _16806 == 3;
                                                float3 _16814;
                                                if (_11269)
                                                {
                                                    _16814 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16814 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16806 == 4));
                                                }
                                                _16818 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11269));
                                                _16813 = _16814;
                                            }
                                            _16817 = _16818;
                                            _16812 = _16813;
                                        }
                                        _16816 = _16817;
                                        _16811 = _16812;
                                    }
                                    float2 _11039 = float2(0.5) / _10970;
                                    float2 _11042 = _10977 + _11039;
                                    float2 _11048 = (_10977 + float2(0.03125)) - _11039;
                                    float _11055 = _10793 * fast::clamp(1.0 - (_3583 * 0.00048828125), 0.0, 1.0);
                                    int _16821;
                                    if (_11055 > 0.300000011920928955078125)
                                    {
                                        _16821 = 1;
                                    }
                                    else
                                    {
                                        _16821 = (_11055 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11068 = max(1, (_334._m18 / _16821));
                                    float _16823;
                                    _16823 = 0.0;
                                    float _11142;
                                    for (int _16822 = 0; _16822 < _11068; _16823 = _11142, _16822++)
                                    {
                                        float3 _11114 = _11021 + (((_16811 * ((_9433 * _2606[_16822].x) - (_9431 * _2606[_16822].y))) - (_16816 * ((_9431 * _2606[_16822].x) + (_9433 * _2606[_16822].y)))) * _10999);
                                        float3 _11286 = abs(_11114);
                                        float _11288 = _11286.x;
                                        float _11290 = _11286.y;
                                        bool _11291 = _11288 >= _11290;
                                        bool _11299;
                                        if (_11291)
                                        {
                                            _11299 = _11288 >= _11286.z;
                                        }
                                        else
                                        {
                                            _11299 = _11291;
                                        }
                                        float _16824;
                                        float _16829;
                                        float _16834;
                                        int _16839;
                                        if (_11299)
                                        {
                                            bool _11305 = _11114.x > 0.0;
                                            float _16825;
                                            if (_11305)
                                            {
                                                _16825 = -_11114.z;
                                            }
                                            else
                                            {
                                                _16825 = _11114.z;
                                            }
                                            _16839 = _11305 ? 0 : 1;
                                            _16834 = _11288;
                                            _16829 = -_11114.y;
                                            _16824 = _16825;
                                        }
                                        else
                                        {
                                            bool _11325 = _11290 >= _11288;
                                            bool _11333;
                                            if (_11325)
                                            {
                                                _11333 = _11290 >= _11286.z;
                                            }
                                            else
                                            {
                                                _11333 = _11325;
                                            }
                                            float _16826;
                                            float _16831;
                                            float _16836;
                                            int _16841;
                                            if (_11333)
                                            {
                                                bool _11339 = _11114.y > 0.0;
                                                float _16832;
                                                if (_11339)
                                                {
                                                    _16832 = _11114.z;
                                                }
                                                else
                                                {
                                                    _16832 = -_11114.z;
                                                }
                                                _16841 = _11339 ? 2 : 3;
                                                _16836 = _11290;
                                                _16831 = _16832;
                                                _16826 = _11114.x;
                                            }
                                            else
                                            {
                                                bool _11357 = _11114.z > 0.0;
                                                float _16828;
                                                if (_11357)
                                                {
                                                    _16828 = _11114.x;
                                                }
                                                else
                                                {
                                                    _16828 = -_11114.x;
                                                }
                                                _16841 = _11357 ? 4 : 5;
                                                _16836 = _11286.z;
                                                _16831 = -_11114.y;
                                                _16826 = _16828;
                                            }
                                            _16839 = _16841;
                                            _16834 = _16836;
                                            _16829 = _16831;
                                            _16824 = _16826;
                                        }
                                        float2 _11382 = (float2(_16824, _16829) / float2(2.0 * _16834)) + float2(0.5);
                                        _11382.y = 1.0 - _11382.y;
                                        float3 _11138 = float3(fast::clamp(_10977 + (_11382 * float2(0.03125)), _11042, _11048), _11027);
                                        float _16844;
                                        do
                                        {
                                            if (_16839 == 0)
                                            {
                                                _16844 = _2339.sample_compare(_2339Smplr, _11138.xy, _11027);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16839 == 1)
                                                {
                                                    _16844 = _2350.sample_compare(_2350Smplr, _11138.xy, _11027);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16839 == 2)
                                                    {
                                                        _16844 = _2361.sample_compare(_2361Smplr, _11138.xy, _11027);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16839 == 3)
                                                        {
                                                            _16844 = _2372.sample_compare(_2372Smplr, _11138.xy, _11027);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16839 == 4)
                                                            {
                                                                _16844 = _2383.sample_compare(_2383Smplr, _11138.xy, _11027);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16844 = _2390.sample_compare(_2390Smplr, _11138.xy, _11027);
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
                                        _11142 = _16823 + _16844;
                                    }
                                    _16861 = _16823 / float(_11068);
                                    break;
                                } while(false);
                                if (_16861 <= 0.0)
                                {
                                    _16956 = _16464;
                                    _16955 = _16461;
                                    break;
                                }
                                _16956 = _16464 + ((_10907 * _16803) * _16861);
                                _16955 = _16461 + (((_10907 * _16861) * _16056.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10807 + _3578), _16448)), _16447.w));
                                break;
                            } while(false);
                            _17934 = _16956;
                            _17933 = _16955;
                        }
                        else
                        {
                            _17934 = _16464;
                            _17933 = _16461;
                        }
                    }
                    float3 _16515;
                    do
                    {
                        float4 _11558 = _1445.sample(_1445Smplr, _3573._m7);
                        float3 _11566 = ((_11558.xyz * 2.0) - float3(1.0)) * _334._m15;
                        float _11484 = length(_11566);
                        if (_11484 == 0.0)
                        {
                            _16515 = _16464;
                            break;
                        }
                        float _11510 = _11484 * ((dot(_3573._m3, fast::normalize(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz) * _11566)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11510 == 0.0)
                        {
                            _16515 = _16464;
                            break;
                        }
                        float3 _11526 = (_3573._m0 * 0.0500000007450580596923828125) + float3(float(_334._m11) * 0.0005000000237487256526947021484375);
                        float3 _11581 = floor(_11526);
                        float3 _11584 = _11526 - _11581;
                        float3 _11592 = (_11584 * _11584) * (float3(3.0) - (_11584 * 2.0));
                        float3 _11666 = fract(_11581 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11675 = _11666 + float3(dot(_11666, _11666.yxz + float3(19.1900005340576171875)));
                        float _11677 = _11675.x;
                        float _11679 = _11675.y;
                        float _11682 = _11675.z;
                        float3 _11709 = fract((_11581 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11718 = _11709 + float3(dot(_11709, _11709.yxz + float3(19.1900005340576171875)));
                        float _11720 = _11718.x;
                        float _11722 = _11718.y;
                        float _11725 = _11718.z;
                        float _11606 = _11592.x;
                        float3 _11752 = fract((_11581 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11761 = _11752 + float3(dot(_11752, _11752.yxz + float3(19.1900005340576171875)));
                        float _11763 = _11761.x;
                        float _11765 = _11761.y;
                        float _11768 = _11761.z;
                        float3 _11795 = fract((_11581 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11804 = _11795 + float3(dot(_11795, _11795.yxz + float3(19.1900005340576171875)));
                        float _11806 = _11804.x;
                        float _11808 = _11804.y;
                        float _11811 = _11804.z;
                        float _11624 = _11592.z;
                        float3 _11838 = fract((_11581 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11847 = _11838 + float3(dot(_11838, _11838.yxz + float3(19.1900005340576171875)));
                        float _11849 = _11847.x;
                        float _11851 = _11847.y;
                        float _11854 = _11847.z;
                        float3 _11881 = fract((_11581 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11890 = _11881 + float3(dot(_11881, _11881.yxz + float3(19.1900005340576171875)));
                        float _11892 = _11890.x;
                        float _11894 = _11890.y;
                        float _11897 = _11890.z;
                        float3 _11924 = fract((_11581 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11933 = _11924 + float3(dot(_11924, _11924.yxz + float3(19.1900005340576171875)));
                        float _11935 = _11933.x;
                        float _11937 = _11933.y;
                        float _11940 = _11933.z;
                        float3 _11967 = fract((_11581 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11976 = _11967 + float3(dot(_11967, _11967.yxz + float3(19.1900005340576171875)));
                        float _11978 = _11976.x;
                        float _11980 = _11976.y;
                        float _11983 = _11976.z;
                        float _11661 = mix(mix(mix(dot(_11584, float3(-1.0) + (fract(float3((_11677 + _11679) * _11682, (_11677 + _11682) * _11679, (_11679 + _11682) * _11677)) * 2.0)), dot(_11584 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11720 + _11722) * _11725, (_11720 + _11725) * _11722, (_11722 + _11725) * _11720)) * 2.0)), _11606), mix(dot(_11584 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11763 + _11765) * _11768, (_11763 + _11768) * _11765, (_11765 + _11768) * _11763)) * 2.0)), dot(_11584 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11806 + _11808) * _11811, (_11806 + _11811) * _11808, (_11808 + _11811) * _11806)) * 2.0)), _11606), _11624), mix(mix(dot(_11584 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11849 + _11851) * _11854, (_11849 + _11854) * _11851, (_11851 + _11854) * _11849)) * 2.0)), dot(_11584 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11892 + _11894) * _11897, (_11892 + _11897) * _11894, (_11894 + _11897) * _11892)) * 2.0)), _11606), mix(dot(_11584 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11935 + _11937) * _11940, (_11935 + _11940) * _11937, (_11937 + _11940) * _11935)) * 2.0)), dot(_11584 - float3(1.0), float3(-1.0) + (fract(float3((_11978 + _11980) * _11983, (_11978 + _11983) * _11980, (_11980 + _11983) * _11978)) * 2.0)), _11606), _11624), _11592.y);
                        _16515 = _16464 + fast::max(float3(0.0), ((_9890 + _16464) * _11510) * fast::clamp(powr(1.019999980926513671875 - abs(_11661), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12028 = (_1026._m7 & 112) != int(0u);
                    bool _12032 = (_1026._m7 & 8) != int(0u);
                    bool _12035 = _1026._m14 != 0;
                    float3 _16517;
                    float3 _16518;
                    _16518 = _16515;
                    _16517 = _16461;
                    float3 _17947;
                    float3 _17948;
                    float _18093;
                    float _16718;
                    for (int _16516 = 0; _16516 < _334._m27; _16718 = _18093, _16518 = _17948, _16517 = _17947, _16516++)
                    {
                        float3 _12055 = fast::normalize(_334._m2 * float4(_334._m29[_16516]._m0.xyz, 0.0)).xyz;
                        float _12059 = dot(_12055, _16448);
                        float _16686;
                        if ((_12028 || _12032) || _12035)
                        {
                            _16686 = abs(_12059);
                        }
                        else
                        {
                            _16686 = fast::max(0.0, _12059);
                        }
                        if (_16686 <= 0.0)
                        {
                            _18093 = _16718;
                            _17948 = _16518;
                            _17947 = _16517;
                            continue;
                        }
                        float _16732;
                        if (_334._m29[_16516]._m5 > 0.0)
                        {
                            float _12174 = mix(1.0, _1794.sample(_1794Smplr, (((_3573._m0.xy + (_334._m41.xy * (_334._m41.z - _3573._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_16516]._m5 * fast::clamp(1.0 - ((_3573._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                            if (_12174 <= 0.0)
                            {
                                _18093 = _16718;
                                _17948 = _16518;
                                _17947 = _16517;
                                continue;
                            }
                            _16732 = _12174;
                        }
                        else
                        {
                            _16732 = 1.0;
                        }
                        float _16713;
                        do
                        {
                            if (_334._m29[_16516]._m3 == 0)
                            {
                                _16713 = 1.0;
                                break;
                            }
                            float2 _12226 = float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy);
                            bool _16705;
                            float _16714;
                            int _16689 = 0;
                            for (;;)
                            {
                                if (_16689 < _334._m29[_16516]._m3)
                                {
                                    int _12309 = _16689 / 4;
                                    int _12311 = spvSMod(_16689, 4);
                                    float4 _12327 = _334._m29[_16516]._m7[_16689] * float4(_3573._m0 + (_9836 * _334._m29[_16516]._m2[_12309][_12311]), 1.0);
                                    float _12330 = _12327.x * 0.5;
                                    float _12331 = _12330 + 0.5;
                                    float _12334 = _12327.y * 0.5;
                                    float _12335 = 0.5 - _12334;
                                    float _12337 = _12327.z;
                                    float3 _12338 = float3(_12331, _12335, _12337);
                                    float _12354 = _12226.x * 2.0;
                                    float _12355 = fast::min(fast::min(_12331, _12335), fast::min(0.5 - _12330, _12334 + 0.5)) - _12354;
                                    if ((isunordered(_12355, 0.0) || _12355 < 0.0))
                                    {
                                        _16689++;
                                        continue;
                                    }
                                    float _12403 = float(_334._m29[_16516]._m4 + _16689);
                                    int _16690;
                                    float _16691;
                                    _16691 = 0.0;
                                    _16690 = -1;
                                    float _16712;
                                    for (; _16690 <= 1; _16691 = _16712, _16690++)
                                    {
                                        _16712 = _16691;
                                        for (int _16710 = -1; _16710 <= 1; )
                                        {
                                            float4 _12430 = float4(_12338.xy + (float2(float(_16690), float(_16710)) * _12226), _12403, _12337);
                                            _16712 += _1909.sample_compare(_1909Smplr, _12430.xy, uint(rint(_12430.z)), _12337);
                                            _16710++;
                                            continue;
                                        }
                                    }
                                    float _12444 = _16691 * 0.111111111938953399658203125;
                                    int _12375 = _16689 + 1;
                                    bool _12381 = _334._m29[_16516]._m6 > 0.0;
                                    float _16692;
                                    if ((_12375 == _334._m29[_16516]._m3) && _12381)
                                    {
                                        _16692 = mix(1.0, _12444, fast::clamp(_12355 / _334._m29[_16516]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16692 = _12444;
                                    }
                                    float _12251 = _12355 * 10.0;
                                    bool _12253 = _12251 < 1.0;
                                    bool _12260;
                                    if (_12253)
                                    {
                                        _12260 = _12375 < _334._m29[_16516]._m3;
                                    }
                                    else
                                    {
                                        _12260 = _12253;
                                    }
                                    float _16702;
                                    if (_12260)
                                    {
                                        float4 _12469 = _334._m29[_16516]._m7[_12375] * float4(_3573._m0 + (_9836 * _334._m29[_16516]._m2[_12375 / 4][spvSMod(_12375, 4)]), 1.0);
                                        float _12472 = _12469.x * 0.5;
                                        float _12473 = _12472 + 0.5;
                                        float _12476 = _12469.y * 0.5;
                                        float _12477 = 0.5 - _12476;
                                        float _12479 = _12469.z;
                                        float3 _12480 = float3(_12473, _12477, _12479);
                                        float _12497 = fast::min(fast::min(_12473, _12477), fast::min(0.5 - _12472, _12476 + 0.5)) - _12354;
                                        float _16703;
                                        if (_12497 >= 0.0)
                                        {
                                            float _12545 = float(_334._m29[_16516]._m4 + _12375);
                                            int _16697;
                                            float _16698;
                                            _16698 = 0.0;
                                            _16697 = -1;
                                            float _16709;
                                            for (; _16697 <= 1; _16698 = _16709, _16697++)
                                            {
                                                _16709 = _16698;
                                                for (int _16707 = -1; _16707 <= 1; )
                                                {
                                                    float4 _12572 = float4(_12480.xy + (float2(float(_16697), float(_16707)) * _12226), _12545, _12479);
                                                    _16709 += _1909.sample_compare(_1909Smplr, _12572.xy, uint(rint(_12572.z)), _12479);
                                                    _16707++;
                                                    continue;
                                                }
                                            }
                                            float _12586 = _16698 * 0.111111111938953399658203125;
                                            float _16699;
                                            if (((_16689 + 2) == _334._m29[_16516]._m3) && _12381)
                                            {
                                                _16699 = mix(1.0, _12586, fast::clamp(_12497 / _334._m29[_16516]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16699 = _12586;
                                            }
                                            _16703 = mix(_16699, _16692, _12251);
                                        }
                                        else
                                        {
                                            float _16704;
                                            if (_12381)
                                            {
                                                _16704 = mix(1.0, _16692, _12251);
                                            }
                                            else
                                            {
                                                _16704 = _16692;
                                            }
                                            _16703 = _16704;
                                        }
                                        _16702 = _16703;
                                    }
                                    else
                                    {
                                        _16702 = _16692;
                                    }
                                    _16714 = _16702;
                                    _16705 = true;
                                    break;
                                }
                                else
                                {
                                    _16714 = _16718;
                                    _16705 = false;
                                    break;
                                }
                            }
                            if (_16705)
                            {
                                _16713 = _16714;
                                break;
                            }
                            _16713 = 1.0;
                            break;
                        } while(false);
                        float _12101 = _16732 * _16713;
                        if (_12101 <= 0.0)
                        {
                            _18093 = _16713;
                            _17948 = _16518;
                            _17947 = _16517;
                            continue;
                        }
                        float3 _12606 = (_334._m29[_16516]._m1.xyz * _334._m29[_16516]._m1.w) * _334._m13;
                        float3 _12619 = powr(fast::max(mix(float3(dot(_12606, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12606, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18093 = _16713;
                        _17948 = _16518 + ((_12619 * _16686) * _12101);
                        _17947 = _16517 + (((_12619 * _12101) * _16056.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12055 + _3578), _16448)), _16447.w));
                    }
                    _16525 = _16517;
                    _16520 = _16518;
                    _16519 = _9890;
                }
                else
                {
                    _16525 = float3(0.0);
                    _16520 = float3(0.0);
                    _16519 = float3(0.0);
                }
                float3 _16534;
                float3 _16535;
                float3 _16536;
                if (_9419 > 0.0)
                {
                    float3 _9457 = float3(_9419);
                    bool _12671;
                    if (_3593)
                    {
                        _12671 = (_1026._m7 & 120) == 0;
                    }
                    else
                    {
                        _12671 = _3593;
                    }
                    float3 _12674 = fast::normalize(_3573._m1);
                    float3 _16522;
                    _16522 = float3(0.0);
                    float3 _17949;
                    for (int _16521 = 0; _16521 < _334._m27; _16522 = _17949, _16521++)
                    {
                        float _12687 = dot(_334._m29[_16521]._m0.xyz, _12674);
                        float _16664;
                        if (_12671)
                        {
                            _16664 = fast::max(0.0, _12687);
                        }
                        else
                        {
                            _16664 = abs(_12687);
                        }
                        if (_16664 <= 0.0)
                        {
                            _17949 = _16522;
                            continue;
                        }
                        float _16666;
                        if (_334._m29[_16521]._m5 > 0.0)
                        {
                            _16666 = mix(1.0, _1794.sample(_1794Smplr, (((_3573._m0.xy + (_334._m41.xy * (_334._m41.z - _3573._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_16521]._m5 * fast::clamp(1.0 - ((_3573._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16666 = 1.0;
                        }
                        float _16679;
                        if (_16666 > 0.0)
                        {
                            float _16669;
                            do
                            {
                                int _12803 = _334._m29[_16521]._m3 - 1;
                                if (_12803 < 0)
                                {
                                    _16669 = 1.0;
                                    break;
                                }
                                float4 _12884 = _334._m29[_16521]._m7[_12803] * float4(_3573._m0 + (_12674 * _334._m29[_16521]._m2[_12803 / 4][spvSMod(_12803, 4)]), 1.0);
                                float _12887 = _12884.x * 0.5;
                                float _12888 = _12887 + 0.5;
                                float _12891 = _12884.y * 0.5;
                                float _12892 = 0.5 - _12891;
                                float _12894 = _12884.z;
                                float _12912 = fast::min(fast::min(_12888, _12892), fast::min(0.5 - _12887, _12891 + 0.5)) - ((float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12912, 0.0) || _12912 < 0.0))
                                {
                                    _16669 = 1.0;
                                    break;
                                }
                                float4 _12839 = float4(_12888, _12892, float(_334._m29[_16521]._m4 + _12803), _12894);
                                float _12841 = _1909.sample_compare(_1909Smplr, _12839.xy, uint(rint(_12839.z)), _12894);
                                float _16668;
                                if (_334._m29[_16521]._m6 > 0.0)
                                {
                                    _16668 = mix(1.0, _12841, fast::clamp(_12912 / _334._m29[_16521]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16668 = _12841;
                                }
                                _16669 = _16668;
                                break;
                            } while(false);
                            _16679 = _16666 * _16669;
                        }
                        else
                        {
                            _16679 = _16666;
                        }
                        float3 _12934 = (_334._m29[_16521]._m1.xyz * _334._m29[_16521]._m1.w) * _334._m13;
                        _17949 = _16522 + ((powr(fast::max(mix(float3(dot(_12934, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12934, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16664) * _16679);
                    }
                    _16536 = mix(_16519, _3573._m9, _9457);
                    _16535 = mix(_16520, _3573._m10 + _16522, _9457);
                    _16534 = _16525 * (1.0 - _9419);
                }
                else
                {
                    _16536 = _16519;
                    _16535 = _16520;
                    _16534 = _16525;
                }
                float _16587;
                do
                {
                    if (_334._m42.x <= 0.0)
                    {
                        _16587 = 1.0;
                        break;
                    }
                    float _16583;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16583 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16583 = gl_FragCoord.z;
                    }
                    float _13003 = (_334._m9.x * _334._m9.y) / ((_16583 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                    int2 _13006 = int2(_1522.get_width(), _1522.get_height());
                    float2 _13018 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_13006)) - float2(0.5);
                    int2 _13021 = int2(floor(_13018));
                    float2 _13025 = _13018 - float2(_13021);
                    float _13028 = (0.02999999932944774627685546875 * _13003) + 0.0500000007450580596923828125;
                    float _16585;
                    float _16586;
                    _16586 = 0.0;
                    _16585 = 0.0;
                    for (int _16584 = 0; _16584 < 4; )
                    {
                        int2 _13038 = int2(_16584 & 1, _16584 >> 1);
                        float4 _13048 = _1522.read(uint2(clamp(_13021 + _13038, int2(0), _13006 - int2(1))), 0);
                        float2 _13055 = mix(float2(1.0) - _13025, _13025, float2(_13038));
                        float _13061 = (_13048.y - _13003) / _13028;
                        float _13071 = 1.0 + (_13061 * _13061);
                        float _13077 = ((_13055.x * _13055.y) + 0.001000000047497451305389404296875) / (_13071 * _13071);
                        _16586 += _13077;
                        _16585 += (_13048.x * _13077);
                        _16584++;
                        continue;
                    }
                    _16587 = _16585 / _16586;
                    break;
                } while(false);
                float4 _3879 = out.m_3567;
                float3 _13116 = powr(fast::max((powr(fast::max(_3879.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16536 * (1.0 - (in.m_3436 * _334._m16))) * _16587) + _16535, float3(_1026._m19))) + (_16534 * _1026._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3567.x = _13116.x;
                out.m_3567.y = _13116.y;
                out.m_3567.z = _13116.z;
            }
            if ((_1026._m14 & 262144) == 262144)
            {
                float4 _3905 = out.m_3567;
                float3 _3907 = _3905.xyz + (_16345.xyz * _1026._m20);
                out.m_3567.x = _3907.x;
                out.m_3567.y = _3907.y;
                out.m_3567.z = _3907.z;
            }
            float4 _3915 = out.m_3567;
            float4 _16662;
            do
            {
                float _13244 = _334._m6.w * _334._m34;
                float3 _13318 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz)) * _334._m2[3].xyz;
                float3 _13319 = -_13318;
                float _13271 = _13319.z;
                float _13275 = fast::min(_13271, _3573._m0.z);
                float _13279 = fast::max(_13271, _3573._m0.z);
                float _13282 = _13279 - _13275;
                float _16639;
                if (_13282 > 1.0)
                {
                    _16639 = ((fast::min(_13279, _334._m35) - fast::min(_13275, _334._m35)) + (_334._m37 * (exp((-fast::max(fast::max(_13275, _334._m35) - _334._m35, 0.0)) / _334._m37) - exp((-fast::max(fast::max(_13279, _334._m35) - _334._m35, 0.0)) / _334._m37)))) / _13282;
                }
                else
                {
                    _16639 = exp((-fast::max((0.5 * (_13275 + _13279)) - _334._m35, 0.0)) / _334._m37);
                }
                float _13258 = _13244 * smoothstep(_334._m7.x, fast::max(_334._m7.y, _334._m7.x + 1.0), _3583 * mix(_16639, 1.0, _334._m36));
                float _16644;
                do
                {
                    if (_334._m6.w <= 0.0)
                    {
                        _16644 = 0.0;
                        break;
                    }
                    float _16640;
                    do
                    {
                        if (_334._m28.y <= 0.0)
                        {
                            _16640 = 0.0;
                            break;
                        }
                        _16640 = smoothstep(_334._m28.x, fast::max(_334._m28.y, _334._m28.x + 1.0), distance(_13319, _3573._m0));
                        break;
                    } while(false);
                    float _16643;
                    do
                    {
                        if (_334._m7.w <= 0.0)
                        {
                            _16643 = 0.0;
                            break;
                        }
                        float _16642;
                        _16642 = 0.0;
                        for (int _16641 = 0; _16641 < 16; )
                        {
                            float2 _13486 = mix(_13319.xy, _3573._m0.xy, float2((float(_16641) + 0.5) * 0.0625));
                            float2 _13497 = fast::min(_13486 - _334._m8.xy, _334._m8.zw - _13486);
                            _16642 += (1.0 - smoothstep(0.0, _334._m7.w, fast::min(_13497.x, _13497.y)));
                            _16641++;
                            continue;
                        }
                        _16643 = 1.0 - exp(-(((_16642 * 0.375) * distance(_13319.xy, _3573._m0.xy)) / _334._m7.w));
                        break;
                    } while(false);
                    _16644 = _334._m6.w * fast::max(_16640, _16643);
                    break;
                } while(false);
                float _16651;
                if ((_1026._m14 & 16777216) == 16777216)
                {
                    _16651 = 1.0 - smoothstep(_1026._m24, _1026._m25, _3583);
                }
                else
                {
                    _16651 = 1.0;
                }
                if ((_1026._m14 & 67108864) == 67108864)
                {
                    float3 _13158 = mix(_3915.xyz, _334._m6.xyz, float3(_13258));
                    float4 _16296;
                    _16296.x = _13158.x;
                    _16296.y = _13158.y;
                    _16296.z = _13158.z;
                    float3 _13537 = fast::normalize(_3573._m0 + _13318);
                    float4 _13571 = _896.sample(_896Smplr, float3(-_13537.x, _13537.yz));
                    float _13594 = fast::max(dot(_13537, _334._m31.xyz), 0.0);
                    float _13598 = 1.0 - abs(_13537.z);
                    float _16657;
                    do
                    {
                        if (_334._m7.z <= 0.0)
                        {
                            _16657 = 0.0;
                            break;
                        }
                        float3 _13653 = fast::normalize(_13537);
                        float _13655 = _13653.z;
                        float _16656;
                        if (_13655 > 0.0)
                        {
                            _16656 = fast::clamp((fast::max(_334._m35 - _13271, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_13271, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_13655 * _334._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16656 = 1.0;
                        }
                        _16657 = (_13244 * (1.0 - smoothstep(0.0, _334._m7.z, _13655))) * mix(_16656, 1.0, _334._m36);
                        break;
                    } while(false);
                    _16662 = float4(mix(_16296.xyz, mix((_13571.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_13594 * _13594) * _13594) * _13594) * _13598) * _13598) + (0.5 * powr(_13594, 64.0)))), _334._m6.xyz, float3(fast::max(_16657, _334._m6.w * _334._m30.w))), float3(_16644)), _3915.w * _16651);
                    break;
                }
                float4 _16663;
                if (_1026._m26 < 0.0)
                {
                    float3 _13195 = mix(_3915.xyz, _334._m6.xyz, float3(_13258));
                    float4 _16318 = _3915;
                    _16318.x = _13195.x;
                    _16318.y = _13195.y;
                    _16318.z = _13195.z;
                    float3 _13738 = fast::normalize(_3573._m0 + _13318);
                    float4 _13772 = _896.sample(_896Smplr, float3(-_13738.x, _13738.yz));
                    float _13795 = fast::max(dot(_13738, _334._m31.xyz), 0.0);
                    float _13799 = 1.0 - abs(_13738.z);
                    float _16653;
                    do
                    {
                        if (_334._m7.z <= 0.0)
                        {
                            _16653 = 0.0;
                            break;
                        }
                        float3 _13854 = fast::normalize(_13738);
                        float _13856 = _13854.z;
                        float _16652;
                        if (_13856 > 0.0)
                        {
                            _16652 = fast::clamp((fast::max(_334._m35 - _13271, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_13271, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_13856 * _334._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16652 = 1.0;
                        }
                        _16653 = (_13244 * (1.0 - smoothstep(0.0, _334._m7.z, _13856))) * mix(_16652, 1.0, _334._m36);
                        break;
                    } while(false);
                    float3 _13208 = mix(_16318.xyz, mix((_13772.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_13795 * _13795) * _13795) * _13795) * _13799) * _13799) + (0.5 * powr(_13795, 64.0)))), _334._m6.xyz, float3(fast::max(_16653, _334._m6.w * _334._m30.w))), float3(_16644));
                    float4 _16331 = _16318;
                    _16331.x = _13208.x;
                    _16331.y = _13208.y;
                    _16331.z = _13208.z;
                    _16663 = _16331;
                }
                else
                {
                    _16663 = mix(float4(_1026._m26, _1026._m26, _1026._m26, _1026._m27), _3915, float4(((1.0 - _13258) * (1.0 - _16644)) * _16651));
                }
                _16662 = _16663;
                break;
            } while(false);
            out.m_3567 = _16662;
        }
        if (_334._m26 == 1)
        {
            float3 _17435;
            do
            {
                int3 _13983 = clamp(int3(floor(((_3573._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                int _14010 = (((((_13983.z * int(_334._m5._m3.y)) + _13983.y) * int(_334._m5._m3.x)) + _13983.x) * 2) + 1;
                if (_1371._m0[_14010] < 3)
                {
                    _17435 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1371._m0[_14010] < 6)
                    {
                        _17435 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_14010] < 9)
                        {
                            _17435 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17435 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3567.x = _17435.x;
            out.m_3567.y = _17435.y;
            out.m_3567.z = _17435.z;
        }
        break;
    } while(false);
    return out;
}


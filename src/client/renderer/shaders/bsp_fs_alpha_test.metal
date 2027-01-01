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

struct _273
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

struct _341
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _346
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

struct _348
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _341 _m5;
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
    _346 _m29[2];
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

struct _1049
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
    int _m13;
    float _m14;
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
    int _m30;
    float4 _m31[2];
};

struct _1368
{
    int _m0[1];
};

struct _1385
{
    int _m0[1];
};

struct _3062
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3064
{
    int _m0;
    _3062 _m1[1];
};

struct _3094
{
    int _m0;
    _3062 _m1[1];
};

struct _3101
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18217 = {};
constant float3 _18221 = {};
constant float4 _18231 = {};
constant float4 _20659 = {};

constant spvUnsafeArray<float2, 16> _2463 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3914 [[color(0)]];
    float m_3902 [[color(1)]];
};

struct main0_in
{
    float3 m_3980_m0 [[user(locn0)]];
    float3 m_3980_m1 [[user(locn1)]];
    float3 m_3980_m2 [[user(locn2)]];
    float3 m_3980_m3 [[user(locn3)]];
    float3 m_3980_m4 [[user(locn4)]];
    float3 m_3980_m5 [[user(locn5)]];
    float2 m_3980_m6 [[user(locn6)]];
    float3 m_3980_m7 [[user(locn7)]];
    float4 m_3980_m8 [[user(locn8)]];
    float3 m_3980_m9 [[user(locn9)]];
    float3 m_3980_m10 [[user(locn10)]];
    float m_3980_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _348& _350 [[buffer(0)]], constant _3101& _3103 [[buffer(1)]], constant _1049& _1051 [[buffer(2)]], const device _3064& _3066 [[buffer(3)]], const device _3094& _3096 [[buffer(4)]], const device _1368& _1370 [[buffer(5)]], const device _1385& _1387 [[buffer(6)]], texture2d_array<float> _1027 [[texture(0)]], depth2d<float> _2196 [[texture(1)]], depth2d<float> _2207 [[texture(2)]], depth2d<float> _2218 [[texture(3)]], depth2d<float> _2229 [[texture(4)]], depth2d<float> _2240 [[texture(5)]], depth2d<float> _2247 [[texture(6)]], texture3d<float> _1444 [[texture(7)]], texture3d<float> _1459 [[texture(8)]], texturecube<float> _922 [[texture(9)]], texture2d<float> _1175 [[texture(10)]], texture2d<float> _1179 [[texture(11)]], texture2d<float> _4276 [[texture(12)]], texture2d_array<float> _3961 [[texture(13)]], depth2d_array<float> _1754 [[texture(14)]], texture2d<float> _1638 [[texture(15)]], sampler _1027Smplr [[sampler(0)]], sampler _2196Smplr [[sampler(1)]], sampler _2207Smplr [[sampler(2)]], sampler _2218Smplr [[sampler(3)]], sampler _2229Smplr [[sampler(4)]], sampler _2240Smplr [[sampler(5)]], sampler _2247Smplr [[sampler(6)]], sampler _1444Smplr [[sampler(7)]], sampler _1459Smplr [[sampler(8)]], sampler _922Smplr [[sampler(9)]], sampler _1175Smplr [[sampler(10)]], sampler _1179Smplr [[sampler(11)]], sampler _4276Smplr [[sampler(12)]], sampler _3961Smplr [[sampler(13)]], sampler _1754Smplr [[sampler(14)]], sampler _1638Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3980 = {};
    _3980._m0 = in.m_3980_m0;
    _3980._m1 = in.m_3980_m1;
    _3980._m2 = in.m_3980_m2;
    _3980._m3 = in.m_3980_m3;
    _3980._m4 = in.m_3980_m4;
    _3980._m5 = in.m_3980_m5;
    _3980._m6 = in.m_3980_m6;
    _3980._m7 = in.m_3980_m7;
    _3980._m8 = in.m_3980_m8;
    _3980._m9 = in.m_3980_m9;
    _3980._m10 = in.m_3980_m10;
    _3980._m11 = in.m_3980_m11;
    do
    {
        out.m_3902 = gl_FragCoord.z;
        if (_350._m25 != 0)
        {
            out.m_3914 = float4(1.0);
            break;
        }
        bool _3919 = _1051._m13 == 0;
        bool _3927;
        if (_3919)
        {
            _3927 = (_1051._m7 & 24576) != 0;
        }
        else
        {
            _3927 = _3919;
        }
        bool _3934;
        if (_3927)
        {
            _3934 = (_1051._m7 & 112) == 0;
        }
        else
        {
            _3934 = _3927;
        }
        bool _3940;
        if (_3934)
        {
            _3940 = _3103._m2 >= 0;
        }
        else
        {
            _3940 = _3934;
        }
        if (_3940)
        {
            float2 _3951 = gl_FragCoord.xy / float2(_350._m0.zw);
            float2 _20186;
            if (_3103._m3 != 0)
            {
                float2 _17593 = _3951;
                _17593.x = 1.0 - _3951.x;
                _20186 = _17593;
            }
            else
            {
                _20186 = _3951;
            }
            float3 _3969 = float3(_20186, float(_3103._m2));
            out.m_3914 = float4(_3961.sample(_3961Smplr, _3969.xy, uint(rint(_3969.z))).xyz, 1.0);
            break;
        }
        float _4651;
        float3 _3985 = fast::normalize(-_3980._m2);
        float _3990 = length(_3980._m2);
        float2 _3997;
        _3997.x = _1027.calculate_clamped_lod(_1027Smplr, _3980._m6);
        _3997.y = _1027.calculate_unclamped_lod(_1027Smplr, _3980._m6);
        float2 _18269;
        do
        {
            _4651 = _1051._m11;
            if (_4651 == 0.0)
            {
                _18269 = _3980._m6;
                break;
            }
            float _4850 = 1.0 - fast::clamp((_3990 - _350._m17) * 0.001953125, 0.0, 1.0);
            if (_4850 <= 0.0)
            {
                _18269 = _3980._m6;
                break;
            }
            float3 _4683 = fast::normalize(_3985 * float3x3(_3980._m4, _3980._m5, _3980._m3));
            float2 _4696 = ((_4683.xy / float2(fast::max(_4683.z, 0.100000001490116119384765625))) * _4651) * _4651;
            float _4702 = length(_4696) / exp2(_3997.y);
            float _4706 = fast::clamp((_4702 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4850;
            if (_4706 <= 0.0)
            {
                _18269 = _3980._m6;
                break;
            }
            float _4726 = fast::clamp(ceil(((_4702 * _4706) * 2.0) * _350._m20), 1.0, 64.0 * _350._m20);
            float2 _4736 = (_4696 * _4706) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy));
            float2 _4739 = _4736 / float2(_4726);
            float _4741 = 1.0 / _4726;
            float2 _4751 = _3980._m6 + (_4736 * (1.0 - _1051._m12));
            float3 _4875 = float3(_4751, 1.0);
            float _4868 = 1.0 - _1027.sample(_1027Smplr, _4875.xy, uint(rint(_4875.z)), level(_3997.y)).w;
            float _18255;
            float _18256;
            float _18259;
            float _18261;
            float2 _18265;
            float2 _18267;
            float2 _18267_copy;
            _18267 = _4751;
            _18265 = _4751;
            _18261 = 0.0;
            _18259 = _4868;
            _18256 = _4868;
            _18255 = 0.0;
            for (int _18254 = 0; (_18254 < int(_4726)) && (_18255 < _18256); )
            {
                float2 _4775 = _18267 - _4739;
                float3 _4893 = float3(_4775, 1.0);
                _18267_copy = _18267;
                _18267 = _4775;
                _18265 = _18267_copy;
                _18261 = _18255;
                _18259 = _18256;
                _18256 = 1.0 - _1027.sample(_1027Smplr, _4893.xy, uint(rint(_4893.z)), level(_3997.y)).w;
                _18255 += _4741;
                _18254++;
                continue;
            }
            float _18258;
            float _18260;
            float _18262;
            float _18263;
            float2 _18264;
            float2 _18266;
            _18266 = _18267;
            _18264 = _18265;
            _18263 = _18255;
            _18262 = _18256;
            _18260 = _18261;
            _18258 = _18259;
            for (int _18257 = 0; _18257 < _350._m22; )
            {
                float2 _4796 = _18264 + _18266;
                float2 _4797 = _4796 * 0.5;
                float _4800 = _18260 + _18263;
                float _4801 = _4800 * 0.5;
                float3 _4911 = float3(_4797, 1.0);
                float _4904 = 1.0 - _1027.sample(_1027Smplr, _4911.xy, uint(rint(_4911.z)), level(_3997.y)).w;
                bool _4808 = _4801 < _4904;
                bool2 _20661 = bool2(_4808);
                _18266 = select(_4797, _18266, _20661);
                _18264 = select(_18264, _4797, _20661);
                _18263 = _4808 ? _18263 : _4801;
                _18262 = _4808 ? _18262 : _4904;
                _18260 = _4808 ? _4801 : _18260;
                _18258 = _4808 ? _4904 : _18258;
                _18257++;
                continue;
            }
            float _4824 = _18258 - _18260;
            _18269 = mix(_18264, _18266, float2(fast::clamp(_4824 / fast::max(_4824 - (_18262 - _18263), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3919)
        {
            float3 _4921 = float3(_18269, 0.0);
            float4 _4922 = _1027.sample(_1027Smplr, _4921.xy, uint(rint(_4921.z)));
            if ((_1051._m7 & 1024) == 1024)
            {
                if (_4922.w < _1051._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19372;
            if (_350._m26 == 2)
            {
                float3 _19370;
                do
                {
                    int3 _4982 = clamp(int3(floor(((_3980._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                    int _5009 = (((((_4982.z * int(_350._m5._m3.y)) + _4982.y) * int(_350._m5._m3.x)) + _4982.x) * 2) + 1;
                    if (_1370._m0[_5009] < 3)
                    {
                        _19370 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1370._m0[_5009] < 6)
                        {
                            _19370 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1370._m0[_5009] < 9)
                            {
                                _19370 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19370 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4931 = _19370 * (0.5 + dot(_4922.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17600 = _4922;
                _17600.x = _4931.x;
                _17600.y = _4931.y;
                _17600.z = _4931.z;
                _19372 = _17600;
            }
            else
            {
                _19372 = _4922;
            }
            out.m_3914 = _19372;
            out.m_3914 *= _3980._m8;
            float _5028 = _3990 - _350._m17;
            float _5030 = fast::clamp(_5028 * 0.0078125, 0.0, 1.0);
            float3 _19490;
            float3 _19491;
            float3 _19496;
            float4 _19511;
            float3 _19515;
            if (_5030 < 1.0)
            {
                float4 _19418;
                float3 _19419;
                if ((_1051._m13 & 131072) == 131072)
                {
                    _19419 = fast::normalize(_3980._m3);
                    _19418 = float4(_19372.xyz, powr(1.0 + _1051._m10, 4.0));
                }
                else
                {
                    float3 _5162 = float3(_18269, 1.0);
                    float3 _5173 = float3(_1051._m9, _1051._m9, 1.0);
                    float3 _5196 = float3(_18269, 2.0);
                    float4 _5197 = _1027.sample(_1027Smplr, _5196.xy, uint(rint(_5196.z)));
                    float2 _5218;
                    _5218.x = _1027.calculate_clamped_lod(_1027Smplr, _18269);
                    _5218.y = _1027.calculate_unclamped_lod(_1027Smplr, _18269);
                    float _5240 = powr(1.0 + (_1051._m10 * _5197.w), 4.0);
                    _19419 = fast::normalize(float3x3(_3980._m4, _3980._m5, _3980._m3) * (((_1027.sample(_1027Smplr, _5162.xy, uint(rint(_5162.z))).xyz * 2.0) - float3(1.0)) * _5173));
                    _19418 = float4(_5197.xyz, _5240 * fast::min(1.0 / (1.0 + (_5240 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _5162.xy, uint(rint(_5162.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5173), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5240 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _5162.xy, uint(rint(_5162.z)), level(fast::max(1.0, _5218.x))).xyz * 2.0) - float3(1.0)) * _5173), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5296 = powr(fast::max(_19418.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5149 = _5296.x;
                float4 _17607 = _19418;
                _17607.x = _5149;
                float _5151 = _5296.y;
                _17607.y = _5151;
                float _5153 = _5296.z;
                _17607.z = _5153;
                float _5304 = fract(sin(dot(_3980._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5042 = sin(_5304);
                float _5044 = cos(_5304);
                float3 _5419 = fast::normalize(_3980._m1);
                float _5440 = 0.5 * _5419.z;
                float4 _5478 = _1459.sample(_1459Smplr, _3980._m7);
                float4 _5485 = _1459.sample(_1459Smplr, _3980._m7);
                float _5450 = fast::max(0.25, _5478.y) * (1.0 - (_5485.x * _350._m16));
                float3 _19421;
                _19421 = float3(0.0);
                for (int _19420 = 0; _19420 < _350._m27; )
                {
                    float3 _5538 = (_350._m29[_19420]._m1.xyz * _350._m29[_19420]._m1.w) * _350._m13;
                    _19421 += (powr(fast::max(mix(float3(dot(_5538, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5538, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_350._m29[_19420]._m0.z, 0.0));
                    _19420++;
                    continue;
                }
                float3 _5473 = (powr(fast::max((powr(float3(2.0) + _922.sample(_922Smplr, _5419, level(6.0)).xyz, float3(2.0)) * float3(_350._m12)) * _5450, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5440)) + (((_19421 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5450), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5440));
                float3 _19433;
                float3 _19436;
                if (_350._m23 == 0)
                {
                    int3 _5579 = clamp(int3(floor(((_3980._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                    int _5600 = ((((_5579.z * int(_350._m5._m3.y)) + _5579.y) * int(_350._m5._m3.x)) + _5579.x) * 2;
                    int _5606 = _5600 + 1;
                    float3 _19434;
                    float3 _19437;
                    _19437 = float3(0.0);
                    _19434 = float3(0.0);
                    float3 _20154;
                    float3 _20155;
                    for (int _19422 = 0; _19422 < _1370._m0[_5606]; _19437 = _20155, _19434 = _20154, _19422++)
                    {
                        int _5349 = _1370._m0[_5600] + _19422;
                        do
                        {
                            float3 _5647 = _3066._m1[_1387._m0[_5349]]._m0.xyz - _3980._m0;
                            float _5656 = fast::clamp(1.0 - (length(_5647) / _3066._m1[_1387._m0[_5349]]._m0.w), 0.0, 1.0);
                            if (_5656 <= 0.0)
                            {
                                _20155 = _19437;
                                _20154 = _19434;
                                break;
                            }
                            float3 _5670 = fast::normalize(_350._m2 * float4(_5647, 0.0)).xyz;
                            bool _5681 = _1051._m13 != 0;
                            float _5685 = dot(_5670, _19419);
                            float _19970;
                            if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _5681)
                            {
                                _19970 = abs(_5685);
                            }
                            else
                            {
                                _19970 = fast::max(0.0, _5685);
                            }
                            if ((_5656 * _19970) <= 0.0)
                            {
                                _20155 = _19437;
                                _20154 = _19434;
                                break;
                            }
                            float3 _5778 = (_3066._m1[_1387._m0[_5349]]._m1.xyz * _3066._m1[_1387._m0[_5349]]._m1.w) * _350._m13;
                            float3 _5791 = powr(fast::max(mix(float3(dot(_5778, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5778, float3(_350._m14)) * _5656, float3(0.0)), float3(2.2000000476837158203125));
                            float _20028;
                            do
                            {
                                if (_3066._m1[_1387._m0[_5349]]._m2.x < 0.0)
                                {
                                    _20028 = 1.0;
                                    break;
                                }
                                float2 _5854 = float2(int2(_2196.get_width(), _2196.get_height()));
                                float2 _5861 = _3066._m1[_1387._m0[_5349]]._m2 / _5854;
                                float3 _5871 = _3980._m0 - _3066._m1[_1387._m0[_5349]]._m0.xyz;
                                float _5883 = ((_3066._m1[_1387._m0[_5349]]._m0.w * 3.0) * (length(_5871) / _3066._m1[_1387._m0[_5349]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5905 = (_3980._m0 + ((_3980._m1 * _5883) * (1.0 - fast::max(dot(_3980._m1, fast::normalize(-_5871)), 0.0)))) - _3066._m1[_1387._m0[_5349]]._m0.xyz;
                                float _5911 = length(_5905) / _3066._m1[_1387._m0[_5349]]._m0.w;
                                float3 _6042 = abs(_5905);
                                float _6044 = _6042.x;
                                float _6046 = _6042.y;
                                bool _6047 = _6044 >= _6046;
                                bool _6055;
                                if (_6047)
                                {
                                    _6055 = _6044 >= _6042.z;
                                }
                                else
                                {
                                    _6055 = _6047;
                                }
                                int _19973;
                                if (_6055)
                                {
                                    _19973 = (_5905.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6081 = _6046 >= _6044;
                                    bool _6089;
                                    if (_6081)
                                    {
                                        _6089 = _6046 >= _6042.z;
                                    }
                                    else
                                    {
                                        _6089 = _6081;
                                    }
                                    int _19975;
                                    if (_6089)
                                    {
                                        _19975 = (_5905.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19975 = (_5905.z > 0.0) ? 4 : 5;
                                    }
                                    _19973 = _19975;
                                }
                                float3 _19978;
                                float3 _19983;
                                if (_19973 == 0)
                                {
                                    _19983 = float3(0.0, -1.0, 0.0);
                                    _19978 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19979;
                                    float3 _19984;
                                    if (_19973 == 1)
                                    {
                                        _19984 = float3(0.0, -1.0, 0.0);
                                        _19979 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19980;
                                        float3 _19985;
                                        if (_19973 == 2)
                                        {
                                            _19985 = float3(0.0, 0.0, 1.0);
                                            _19980 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6153 = _19973 == 3;
                                            float3 _19981;
                                            if (_6153)
                                            {
                                                _19981 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19981 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19973 == 4));
                                            }
                                            _19985 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6153));
                                            _19980 = _19981;
                                        }
                                        _19984 = _19985;
                                        _19979 = _19980;
                                    }
                                    _19983 = _19984;
                                    _19978 = _19979;
                                }
                                float2 _5923 = float2(0.5) / _5854;
                                float2 _5926 = _5861 + _5923;
                                float2 _5932 = (_5861 + float2(0.03125)) - _5923;
                                float _5939 = _5656 * fast::clamp(1.0 - (_3990 * 0.00048828125), 0.0, 1.0);
                                int _19988;
                                if (_5939 > 0.300000011920928955078125)
                                {
                                    _19988 = 1;
                                }
                                else
                                {
                                    _19988 = (_5939 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5952 = max(1, (_350._m18 / _19988));
                                float _19990;
                                _19990 = 0.0;
                                float _6026;
                                for (int _19989 = 0; _19989 < _5952; _19990 = _6026, _19989++)
                                {
                                    float3 _5998 = _5905 + (((_19978 * ((_5044 * _2463[_19989].x) - (_5042 * _2463[_19989].y))) - (_19983 * ((_5042 * _2463[_19989].x) + (_5044 * _2463[_19989].y)))) * _5883);
                                    float3 _6170 = abs(_5998);
                                    float _6172 = _6170.x;
                                    float _6174 = _6170.y;
                                    bool _6175 = _6172 >= _6174;
                                    bool _6183;
                                    if (_6175)
                                    {
                                        _6183 = _6172 >= _6170.z;
                                    }
                                    else
                                    {
                                        _6183 = _6175;
                                    }
                                    float _19991;
                                    float _19996;
                                    float _20001;
                                    int _20006;
                                    if (_6183)
                                    {
                                        bool _6189 = _5998.x > 0.0;
                                        float _19992;
                                        if (_6189)
                                        {
                                            _19992 = -_5998.z;
                                        }
                                        else
                                        {
                                            _19992 = _5998.z;
                                        }
                                        _20006 = _6189 ? 0 : 1;
                                        _20001 = _6172;
                                        _19996 = -_5998.y;
                                        _19991 = _19992;
                                    }
                                    else
                                    {
                                        bool _6209 = _6174 >= _6172;
                                        bool _6217;
                                        if (_6209)
                                        {
                                            _6217 = _6174 >= _6170.z;
                                        }
                                        else
                                        {
                                            _6217 = _6209;
                                        }
                                        float _19993;
                                        float _19998;
                                        float _20003;
                                        int _20008;
                                        if (_6217)
                                        {
                                            bool _6223 = _5998.y > 0.0;
                                            float _19999;
                                            if (_6223)
                                            {
                                                _19999 = _5998.z;
                                            }
                                            else
                                            {
                                                _19999 = -_5998.z;
                                            }
                                            _20008 = _6223 ? 2 : 3;
                                            _20003 = _6174;
                                            _19998 = _19999;
                                            _19993 = _5998.x;
                                        }
                                        else
                                        {
                                            bool _6241 = _5998.z > 0.0;
                                            float _19995;
                                            if (_6241)
                                            {
                                                _19995 = _5998.x;
                                            }
                                            else
                                            {
                                                _19995 = -_5998.x;
                                            }
                                            _20008 = _6241 ? 4 : 5;
                                            _20003 = _6170.z;
                                            _19998 = -_5998.y;
                                            _19993 = _19995;
                                        }
                                        _20006 = _20008;
                                        _20001 = _20003;
                                        _19996 = _19998;
                                        _19991 = _19993;
                                    }
                                    float2 _6266 = (float2(_19991, _19996) / float2(2.0 * _20001)) + float2(0.5);
                                    _6266.y = 1.0 - _6266.y;
                                    float3 _6022 = float3(fast::clamp(_5861 + (_6266 * float2(0.03125)), _5926, _5932), _5911);
                                    float _20011;
                                    do
                                    {
                                        if (_20006 == 0)
                                        {
                                            _20011 = _2196.sample_compare(_2196Smplr, _6022.xy, _5911);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20006 == 1)
                                            {
                                                _20011 = _2207.sample_compare(_2207Smplr, _6022.xy, _5911);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20006 == 2)
                                                {
                                                    _20011 = _2218.sample_compare(_2218Smplr, _6022.xy, _5911);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20006 == 3)
                                                    {
                                                        _20011 = _2229.sample_compare(_2229Smplr, _6022.xy, _5911);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20006 == 4)
                                                        {
                                                            _20011 = _2240.sample_compare(_2240Smplr, _6022.xy, _5911);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20011 = _2247.sample_compare(_2247Smplr, _6022.xy, _5911);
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
                                    _6026 = _19990 + _20011;
                                }
                                _20028 = _19990 / float(_5952);
                                break;
                            } while(false);
                            if (_20028 <= 0.0)
                            {
                                _20155 = _19437;
                                _20154 = _19434;
                                break;
                            }
                            bool _5718 = !_5681;
                            bool _5724;
                            if (_5718)
                            {
                                _5724 = _350._m19 != 0;
                            }
                            else
                            {
                                _5724 = _5718;
                            }
                            float _20141;
                            if (_5724)
                            {
                                float _20108;
                                do
                                {
                                    float3 _6360 = fast::normalize(float3(dot(_5670, _3980._m4), dot(_5670, _3980._m5), dot(_5670, _3980._m3)));
                                    float2 _6373 = ((_6360.xy / float2(fast::max(_6360.z, 0.100000001490116119384765625))) * _4651) * _4651;
                                    float _6379 = length(_6373) / exp2(_3997.y);
                                    float _6481 = fast::clamp((_6379 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6481 <= 0.0)
                                    {
                                        _20108 = 1.0;
                                        break;
                                    }
                                    float3 _6488 = float3(_18269, 1.0);
                                    float4 _6490 = _1027.sample(_1027Smplr, _6488.xy, uint(rint(_6488.z)), level(_3997.y));
                                    float _6491 = _6490.w;
                                    float _6392 = 1.0 - _6491;
                                    float _6395 = _6481 * _6392;
                                    float _6412 = fast::clamp(ceil(((_6379 * _6395) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                    float3 _6429 = float3((_6373 * _6395) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _6392) / float3(_6412);
                                    float _20103;
                                    float3 _20106;
                                    _20106 = float3(_18269, _6491);
                                    _20103 = 0.0;
                                    int _20102 = 0;
                                    for (;;)
                                    {
                                        bool _6441 = _20102 < int(_6412);
                                        bool _6447;
                                        if (_6441)
                                        {
                                            _6447 = (_20103 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6447 = _6441;
                                        }
                                        if (_6447)
                                        {
                                            float3 _6451 = _20106 + _6429;
                                            float3 _6498 = float3(_6451.xy, 1.0);
                                            _20106 = _6451;
                                            _20103 = fast::max(_20103, _1027.sample(_1027Smplr, _6498.xy, uint(rint(_6498.z)), level(_3997.y)).w - _6451.z);
                                            _20102++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20108 = fast::clamp(1.0 - (_20103 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5731 = _20028 * _20108;
                                if (_5731 <= 0.0)
                                {
                                    _20155 = _19437;
                                    _20154 = _19434;
                                    break;
                                }
                                _20141 = _5731;
                            }
                            else
                            {
                                _20141 = _20028;
                            }
                            float3 _6516 = fast::normalize(_5670 + _3985);
                            float _6527 = 1.0 - fast::clamp(dot(_6516, _3985), 0.0, 1.0);
                            float _6530 = _6527 * _6527;
                            _20155 = _19437 + ((_5791 * _19970) * _20141);
                            _20154 = _19434 + (((_5791 * _20141) * (_17607.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5149, fast::max(_5151, _5153)), 0.0, 1.0)) - _17607.xyz) * ((_6530 * _6530) * _6527)))) * ((((_19418.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_6516, _19419)), _19418.w)) * _19970));
                            break;
                        } while(false);
                    }
                    _19436 = _19437;
                    _19433 = _19434;
                }
                else
                {
                    _19436 = float3(0.0);
                    _19433 = float3(0.0);
                }
                float3 _19432;
                float3 _19435;
                _19435 = _19436;
                _19432 = _19433;
                spvUnsafeArray<uint4, 4> _5317;
                float3 _20375;
                float3 _20376;
                for (int _19423 = 0; _19423 < _3096._m0; _19435 = _20376, _19432 = _20375, _19423++)
                {
                    _5317[0] = _3103._m1[0u];
                    _5317[1] = _3103._m1[1u];
                    _5317[2] = _3103._m1[2u];
                    _5317[3] = _3103._m1[3u];
                    if ((_5317[_19423 >> 7][(_19423 >> 5) & 3] & (1u << uint(_19423 & 31))) != 0u)
                    {
                        float3 _19937;
                        float3 _19938;
                        do
                        {
                            float3 _6618 = _3096._m1[_19423]._m0.xyz - _3980._m0;
                            float _6627 = fast::clamp(1.0 - (length(_6618) / _3096._m1[_19423]._m0.w), 0.0, 1.0);
                            if (_6627 <= 0.0)
                            {
                                _19938 = _19435;
                                _19937 = _19432;
                                break;
                            }
                            float3 _6641 = fast::normalize(_350._m2 * float4(_6618, 0.0)).xyz;
                            bool _6652 = _1051._m13 != 0;
                            float _6656 = dot(_6641, _19419);
                            float _19753;
                            if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _6652)
                            {
                                _19753 = abs(_6656);
                            }
                            else
                            {
                                _19753 = fast::max(0.0, _6656);
                            }
                            if ((_6627 * _19753) <= 0.0)
                            {
                                _19938 = _19435;
                                _19937 = _19432;
                                break;
                            }
                            float3 _6749 = (_3096._m1[_19423]._m1.xyz * _3096._m1[_19423]._m1.w) * _350._m13;
                            float3 _6762 = powr(fast::max(mix(float3(dot(_6749, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6749, float3(_350._m14)) * _6627, float3(0.0)), float3(2.2000000476837158203125));
                            float _19811;
                            do
                            {
                                if (_3096._m1[_19423]._m2.x < 0.0)
                                {
                                    _19811 = 1.0;
                                    break;
                                }
                                float2 _6825 = float2(int2(_2196.get_width(), _2196.get_height()));
                                float2 _6832 = _3096._m1[_19423]._m2 / _6825;
                                float3 _6842 = _3980._m0 - _3096._m1[_19423]._m0.xyz;
                                float _6854 = ((_3096._m1[_19423]._m0.w * 3.0) * (length(_6842) / _3096._m1[_19423]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6876 = (_3980._m0 + ((_3980._m1 * _6854) * (1.0 - fast::max(dot(_3980._m1, fast::normalize(-_6842)), 0.0)))) - _3096._m1[_19423]._m0.xyz;
                                float _6882 = length(_6876) / _3096._m1[_19423]._m0.w;
                                float3 _7013 = abs(_6876);
                                float _7015 = _7013.x;
                                float _7017 = _7013.y;
                                bool _7018 = _7015 >= _7017;
                                bool _7026;
                                if (_7018)
                                {
                                    _7026 = _7015 >= _7013.z;
                                }
                                else
                                {
                                    _7026 = _7018;
                                }
                                int _19756;
                                if (_7026)
                                {
                                    _19756 = (_6876.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7052 = _7017 >= _7015;
                                    bool _7060;
                                    if (_7052)
                                    {
                                        _7060 = _7017 >= _7013.z;
                                    }
                                    else
                                    {
                                        _7060 = _7052;
                                    }
                                    int _19758;
                                    if (_7060)
                                    {
                                        _19758 = (_6876.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19758 = (_6876.z > 0.0) ? 4 : 5;
                                    }
                                    _19756 = _19758;
                                }
                                float3 _19761;
                                float3 _19766;
                                if (_19756 == 0)
                                {
                                    _19766 = float3(0.0, -1.0, 0.0);
                                    _19761 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19762;
                                    float3 _19767;
                                    if (_19756 == 1)
                                    {
                                        _19767 = float3(0.0, -1.0, 0.0);
                                        _19762 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19763;
                                        float3 _19768;
                                        if (_19756 == 2)
                                        {
                                            _19768 = float3(0.0, 0.0, 1.0);
                                            _19763 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7124 = _19756 == 3;
                                            float3 _19764;
                                            if (_7124)
                                            {
                                                _19764 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19764 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19756 == 4));
                                            }
                                            _19768 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7124));
                                            _19763 = _19764;
                                        }
                                        _19767 = _19768;
                                        _19762 = _19763;
                                    }
                                    _19766 = _19767;
                                    _19761 = _19762;
                                }
                                float2 _6894 = float2(0.5) / _6825;
                                float2 _6897 = _6832 + _6894;
                                float2 _6903 = (_6832 + float2(0.03125)) - _6894;
                                float _6910 = _6627 * fast::clamp(1.0 - (_3990 * 0.00048828125), 0.0, 1.0);
                                int _19771;
                                if (_6910 > 0.300000011920928955078125)
                                {
                                    _19771 = 1;
                                }
                                else
                                {
                                    _19771 = (_6910 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6923 = max(1, (_350._m18 / _19771));
                                float _19773;
                                _19773 = 0.0;
                                float _6997;
                                for (int _19772 = 0; _19772 < _6923; _19773 = _6997, _19772++)
                                {
                                    float3 _6969 = _6876 + (((_19761 * ((_5044 * _2463[_19772].x) - (_5042 * _2463[_19772].y))) - (_19766 * ((_5042 * _2463[_19772].x) + (_5044 * _2463[_19772].y)))) * _6854);
                                    float3 _7141 = abs(_6969);
                                    float _7143 = _7141.x;
                                    float _7145 = _7141.y;
                                    bool _7146 = _7143 >= _7145;
                                    bool _7154;
                                    if (_7146)
                                    {
                                        _7154 = _7143 >= _7141.z;
                                    }
                                    else
                                    {
                                        _7154 = _7146;
                                    }
                                    float _19774;
                                    float _19779;
                                    float _19784;
                                    int _19789;
                                    if (_7154)
                                    {
                                        bool _7160 = _6969.x > 0.0;
                                        float _19775;
                                        if (_7160)
                                        {
                                            _19775 = -_6969.z;
                                        }
                                        else
                                        {
                                            _19775 = _6969.z;
                                        }
                                        _19789 = _7160 ? 0 : 1;
                                        _19784 = _7143;
                                        _19779 = -_6969.y;
                                        _19774 = _19775;
                                    }
                                    else
                                    {
                                        bool _7180 = _7145 >= _7143;
                                        bool _7188;
                                        if (_7180)
                                        {
                                            _7188 = _7145 >= _7141.z;
                                        }
                                        else
                                        {
                                            _7188 = _7180;
                                        }
                                        float _19776;
                                        float _19781;
                                        float _19786;
                                        int _19791;
                                        if (_7188)
                                        {
                                            bool _7194 = _6969.y > 0.0;
                                            float _19782;
                                            if (_7194)
                                            {
                                                _19782 = _6969.z;
                                            }
                                            else
                                            {
                                                _19782 = -_6969.z;
                                            }
                                            _19791 = _7194 ? 2 : 3;
                                            _19786 = _7145;
                                            _19781 = _19782;
                                            _19776 = _6969.x;
                                        }
                                        else
                                        {
                                            bool _7212 = _6969.z > 0.0;
                                            float _19778;
                                            if (_7212)
                                            {
                                                _19778 = _6969.x;
                                            }
                                            else
                                            {
                                                _19778 = -_6969.x;
                                            }
                                            _19791 = _7212 ? 4 : 5;
                                            _19786 = _7141.z;
                                            _19781 = -_6969.y;
                                            _19776 = _19778;
                                        }
                                        _19789 = _19791;
                                        _19784 = _19786;
                                        _19779 = _19781;
                                        _19774 = _19776;
                                    }
                                    float2 _7237 = (float2(_19774, _19779) / float2(2.0 * _19784)) + float2(0.5);
                                    _7237.y = 1.0 - _7237.y;
                                    float3 _6993 = float3(fast::clamp(_6832 + (_7237 * float2(0.03125)), _6897, _6903), _6882);
                                    float _19794;
                                    do
                                    {
                                        if (_19789 == 0)
                                        {
                                            _19794 = _2196.sample_compare(_2196Smplr, _6993.xy, _6882);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19789 == 1)
                                            {
                                                _19794 = _2207.sample_compare(_2207Smplr, _6993.xy, _6882);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19789 == 2)
                                                {
                                                    _19794 = _2218.sample_compare(_2218Smplr, _6993.xy, _6882);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19789 == 3)
                                                    {
                                                        _19794 = _2229.sample_compare(_2229Smplr, _6993.xy, _6882);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19789 == 4)
                                                        {
                                                            _19794 = _2240.sample_compare(_2240Smplr, _6993.xy, _6882);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19794 = _2247.sample_compare(_2247Smplr, _6993.xy, _6882);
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
                                    _6997 = _19773 + _19794;
                                }
                                _19811 = _19773 / float(_6923);
                                break;
                            } while(false);
                            if (_19811 <= 0.0)
                            {
                                _19938 = _19435;
                                _19937 = _19432;
                                break;
                            }
                            bool _6689 = !_6652;
                            bool _6695;
                            if (_6689)
                            {
                                _6695 = _350._m19 != 0;
                            }
                            else
                            {
                                _6695 = _6689;
                            }
                            float _19924;
                            if (_6695)
                            {
                                float _19891;
                                do
                                {
                                    float3 _7331 = fast::normalize(float3(dot(_6641, _3980._m4), dot(_6641, _3980._m5), dot(_6641, _3980._m3)));
                                    float2 _7344 = ((_7331.xy / float2(fast::max(_7331.z, 0.100000001490116119384765625))) * _4651) * _4651;
                                    float _7350 = length(_7344) / exp2(_3997.y);
                                    float _7452 = fast::clamp((_7350 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7452 <= 0.0)
                                    {
                                        _19891 = 1.0;
                                        break;
                                    }
                                    float3 _7459 = float3(_18269, 1.0);
                                    float4 _7461 = _1027.sample(_1027Smplr, _7459.xy, uint(rint(_7459.z)), level(_3997.y));
                                    float _7462 = _7461.w;
                                    float _7363 = 1.0 - _7462;
                                    float _7366 = _7452 * _7363;
                                    float _7383 = fast::clamp(ceil(((_7350 * _7366) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                    float3 _7400 = float3((_7344 * _7366) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _7363) / float3(_7383);
                                    float _19886;
                                    float3 _19889;
                                    _19889 = float3(_18269, _7462);
                                    _19886 = 0.0;
                                    int _19885 = 0;
                                    for (;;)
                                    {
                                        bool _7412 = _19885 < int(_7383);
                                        bool _7418;
                                        if (_7412)
                                        {
                                            _7418 = (_19886 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7418 = _7412;
                                        }
                                        if (_7418)
                                        {
                                            float3 _7422 = _19889 + _7400;
                                            float3 _7469 = float3(_7422.xy, 1.0);
                                            _19889 = _7422;
                                            _19886 = fast::max(_19886, _1027.sample(_1027Smplr, _7469.xy, uint(rint(_7469.z)), level(_3997.y)).w - _7422.z);
                                            _19885++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19891 = fast::clamp(1.0 - (_19886 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6702 = _19811 * _19891;
                                if (_6702 <= 0.0)
                                {
                                    _19938 = _19435;
                                    _19937 = _19432;
                                    break;
                                }
                                _19924 = _6702;
                            }
                            else
                            {
                                _19924 = _19811;
                            }
                            float3 _7487 = fast::normalize(_6641 + _3985);
                            float _7498 = 1.0 - fast::clamp(dot(_7487, _3985), 0.0, 1.0);
                            float _7501 = _7498 * _7498;
                            _19938 = _19435 + ((_6762 * _19753) * _19924);
                            _19937 = _19432 + (((_6762 * _19924) * (_17607.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5149, fast::max(_5151, _5153)), 0.0, 1.0)) - _17607.xyz) * ((_7501 * _7501) * _7498)))) * ((((_19418.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7487, _19419)), _19418.w)) * _19753));
                            break;
                        } while(false);
                        _20376 = _19938;
                        _20375 = _19937;
                    }
                    else
                    {
                        _20376 = _19435;
                        _20375 = _19432;
                    }
                }
                float3 _19486;
                do
                {
                    float4 _7635 = _1444.sample(_1444Smplr, _3980._m7);
                    float3 _7643 = ((_7635.xyz * 2.0) - float3(1.0)) * _350._m15;
                    float _7561 = length(_7643);
                    if (_7561 == 0.0)
                    {
                        _19486 = _19435;
                        break;
                    }
                    float _7587 = _7561 * ((dot(_3980._m3, fast::normalize(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz) * _7643)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7587 == 0.0)
                    {
                        _19486 = _19435;
                        break;
                    }
                    float3 _7603 = (_3980._m0 * 0.0500000007450580596923828125) + float3(float(_350._m11) * 0.0005000000237487256526947021484375);
                    float3 _7658 = floor(_7603);
                    float3 _7661 = _7603 - _7658;
                    float3 _7669 = (_7661 * _7661) * (float3(3.0) - (_7661 * 2.0));
                    float3 _7743 = fract(_7658 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7752 = _7743 + float3(dot(_7743, _7743.yxz + float3(19.1900005340576171875)));
                    float _7754 = _7752.x;
                    float _7756 = _7752.y;
                    float _7759 = _7752.z;
                    float3 _7786 = fract((_7658 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7795 = _7786 + float3(dot(_7786, _7786.yxz + float3(19.1900005340576171875)));
                    float _7797 = _7795.x;
                    float _7799 = _7795.y;
                    float _7802 = _7795.z;
                    float _7683 = _7669.x;
                    float3 _7829 = fract((_7658 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7838 = _7829 + float3(dot(_7829, _7829.yxz + float3(19.1900005340576171875)));
                    float _7840 = _7838.x;
                    float _7842 = _7838.y;
                    float _7845 = _7838.z;
                    float3 _7872 = fract((_7658 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7881 = _7872 + float3(dot(_7872, _7872.yxz + float3(19.1900005340576171875)));
                    float _7883 = _7881.x;
                    float _7885 = _7881.y;
                    float _7888 = _7881.z;
                    float _7701 = _7669.z;
                    float3 _7915 = fract((_7658 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7924 = _7915 + float3(dot(_7915, _7915.yxz + float3(19.1900005340576171875)));
                    float _7926 = _7924.x;
                    float _7928 = _7924.y;
                    float _7931 = _7924.z;
                    float3 _7958 = fract((_7658 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7967 = _7958 + float3(dot(_7958, _7958.yxz + float3(19.1900005340576171875)));
                    float _7969 = _7967.x;
                    float _7971 = _7967.y;
                    float _7974 = _7967.z;
                    float3 _8001 = fract((_7658 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8010 = _8001 + float3(dot(_8001, _8001.yxz + float3(19.1900005340576171875)));
                    float _8012 = _8010.x;
                    float _8014 = _8010.y;
                    float _8017 = _8010.z;
                    float3 _8044 = fract((_7658 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8053 = _8044 + float3(dot(_8044, _8044.yxz + float3(19.1900005340576171875)));
                    float _8055 = _8053.x;
                    float _8057 = _8053.y;
                    float _8060 = _8053.z;
                    float _7738 = mix(mix(mix(dot(_7661, float3(-1.0) + (fract(float3((_7754 + _7756) * _7759, (_7754 + _7759) * _7756, (_7756 + _7759) * _7754)) * 2.0)), dot(_7661 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7797 + _7799) * _7802, (_7797 + _7802) * _7799, (_7799 + _7802) * _7797)) * 2.0)), _7683), mix(dot(_7661 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7840 + _7842) * _7845, (_7840 + _7845) * _7842, (_7842 + _7845) * _7840)) * 2.0)), dot(_7661 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7883 + _7885) * _7888, (_7883 + _7888) * _7885, (_7885 + _7888) * _7883)) * 2.0)), _7683), _7701), mix(mix(dot(_7661 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7926 + _7928) * _7931, (_7926 + _7931) * _7928, (_7928 + _7931) * _7926)) * 2.0)), dot(_7661 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7969 + _7971) * _7974, (_7969 + _7974) * _7971, (_7971 + _7974) * _7969)) * 2.0)), _7683), mix(dot(_7661 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8012 + _8014) * _8017, (_8012 + _8017) * _8014, (_8014 + _8017) * _8012)) * 2.0)), dot(_7661 - float3(1.0), float3(-1.0) + (fract(float3((_8055 + _8057) * _8060, (_8055 + _8060) * _8057, (_8057 + _8060) * _8055)) * 2.0)), _7683), _7701), _7669.y);
                    _19486 = _19435 + fast::max(float3(0.0), ((_5473 + _19435) * _7587) * fast::clamp(powr(1.019999980926513671875 - abs(_7738), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8111 = (_1051._m7 & 112) != int(0u);
                bool _8115 = (_1051._m7 & 8) != int(0u);
                bool _8118 = _1051._m13 != 0;
                float _8257 = 1.0 - fast::clamp(_5028 * 0.001953125, 0.0, 1.0);
                float3 _19488;
                float3 _19489;
                _19489 = _19486;
                _19488 = _19432;
                float3 _20389;
                float3 _20390;
                float _20545;
                float _19627;
                for (int _19487 = 0; _19487 < _350._m27; _19627 = _20545, _19489 = _20390, _19488 = _20389, _19487++)
                {
                    float3 _8140 = fast::normalize(_350._m2 * float4(_350._m29[_19487]._m0.xyz, 0.0)).xyz;
                    float _8144 = dot(_8140, _19419);
                    float _19595;
                    if ((_8111 || _8115) || _8118)
                    {
                        _19595 = abs(_8144);
                    }
                    else
                    {
                        _19595 = fast::max(0.0, _8144);
                    }
                    if (_19595 <= 0.0)
                    {
                        _20545 = _19627;
                        _20390 = _19489;
                        _20389 = _19488;
                        continue;
                    }
                    float _19645;
                    if (_350._m29[_19487]._m5 > 0.0)
                    {
                        float _8301 = mix(1.0, _1638.sample(_1638Smplr, (((_3980._m0.xy + (_350._m41.xy * (_350._m41.z - _3980._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_19487]._m5 * fast::clamp(1.0 - ((_3980._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                        if (_8301 <= 0.0)
                        {
                            _20545 = _19627;
                            _20390 = _19489;
                            _20389 = _19488;
                            continue;
                        }
                        _19645 = _8301;
                    }
                    else
                    {
                        _19645 = 1.0;
                    }
                    float _19622;
                    do
                    {
                        if (_350._m29[_19487]._m3 == 0)
                        {
                            _19622 = 1.0;
                            break;
                        }
                        float2 _8353 = float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy);
                        bool _19614;
                        float _19623;
                        int _19598 = 0;
                        for (;;)
                        {
                            if (_19598 < _350._m29[_19487]._m3)
                            {
                                int _8436 = _19598 / 4;
                                int _8438 = spvSMod(_19598, 4);
                                float4 _8454 = _350._m29[_19487]._m7[_19598] * float4(_3980._m0 + (_5419 * _350._m29[_19487]._m2[_8436][_8438]), 1.0);
                                float _8457 = _8454.x * 0.5;
                                float _8458 = _8457 + 0.5;
                                float _8461 = _8454.y * 0.5;
                                float _8462 = 0.5 - _8461;
                                float _8464 = _8454.z;
                                float3 _8465 = float3(_8458, _8462, _8464);
                                float _8481 = _8353.x * 2.0;
                                float _8482 = fast::min(fast::min(_8458, _8462), fast::min(0.5 - _8457, _8461 + 0.5)) - _8481;
                                if ((isunordered(_8482, 0.0) || _8482 < 0.0))
                                {
                                    _19598++;
                                    continue;
                                }
                                float _8530 = float(_350._m29[_19487]._m4 + _19598);
                                int _19599;
                                float _19600;
                                _19600 = 0.0;
                                _19599 = -1;
                                float _19621;
                                for (; _19599 <= 1; _19600 = _19621, _19599++)
                                {
                                    _19621 = _19600;
                                    for (int _19619 = -1; _19619 <= 1; )
                                    {
                                        float4 _8557 = float4(_8465.xy + (float2(float(_19599), float(_19619)) * _8353), _8530, _8464);
                                        _19621 += _1754.sample_compare(_1754Smplr, _8557.xy, uint(rint(_8557.z)), _8464);
                                        _19619++;
                                        continue;
                                    }
                                }
                                float _8571 = _19600 * 0.111111111938953399658203125;
                                int _8502 = _19598 + 1;
                                bool _8508 = _350._m29[_19487]._m6 > 0.0;
                                float _19601;
                                if ((_8502 == _350._m29[_19487]._m3) && _8508)
                                {
                                    _19601 = mix(1.0, _8571, fast::clamp(_8482 / _350._m29[_19487]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19601 = _8571;
                                }
                                float _8378 = _8482 * 10.0;
                                bool _8380 = _8378 < 1.0;
                                bool _8387;
                                if (_8380)
                                {
                                    _8387 = _8502 < _350._m29[_19487]._m3;
                                }
                                else
                                {
                                    _8387 = _8380;
                                }
                                float _19611;
                                if (_8387)
                                {
                                    float4 _8596 = _350._m29[_19487]._m7[_8502] * float4(_3980._m0 + (_5419 * _350._m29[_19487]._m2[_8502 / 4][spvSMod(_8502, 4)]), 1.0);
                                    float _8599 = _8596.x * 0.5;
                                    float _8600 = _8599 + 0.5;
                                    float _8603 = _8596.y * 0.5;
                                    float _8604 = 0.5 - _8603;
                                    float _8606 = _8596.z;
                                    float3 _8607 = float3(_8600, _8604, _8606);
                                    float _8624 = fast::min(fast::min(_8600, _8604), fast::min(0.5 - _8599, _8603 + 0.5)) - _8481;
                                    float _19612;
                                    if (_8624 >= 0.0)
                                    {
                                        float _8672 = float(_350._m29[_19487]._m4 + _8502);
                                        int _19606;
                                        float _19607;
                                        _19607 = 0.0;
                                        _19606 = -1;
                                        float _19618;
                                        for (; _19606 <= 1; _19607 = _19618, _19606++)
                                        {
                                            _19618 = _19607;
                                            for (int _19616 = -1; _19616 <= 1; )
                                            {
                                                float4 _8699 = float4(_8607.xy + (float2(float(_19606), float(_19616)) * _8353), _8672, _8606);
                                                _19618 += _1754.sample_compare(_1754Smplr, _8699.xy, uint(rint(_8699.z)), _8606);
                                                _19616++;
                                                continue;
                                            }
                                        }
                                        float _8713 = _19607 * 0.111111111938953399658203125;
                                        float _19608;
                                        if (((_19598 + 2) == _350._m29[_19487]._m3) && _8508)
                                        {
                                            _19608 = mix(1.0, _8713, fast::clamp(_8624 / _350._m29[_19487]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19608 = _8713;
                                        }
                                        _19612 = mix(_19608, _19601, _8378);
                                    }
                                    else
                                    {
                                        float _19613;
                                        if (_8508)
                                        {
                                            _19613 = mix(1.0, _19601, _8378);
                                        }
                                        else
                                        {
                                            _19613 = _19601;
                                        }
                                        _19612 = _19613;
                                    }
                                    _19611 = _19612;
                                }
                                else
                                {
                                    _19611 = _19601;
                                }
                                _19623 = _19611;
                                _19614 = true;
                                break;
                            }
                            else
                            {
                                _19623 = _19627;
                                _19614 = false;
                                break;
                            }
                        }
                        if (_19614)
                        {
                            _19622 = _19623;
                            break;
                        }
                        _19622 = 1.0;
                        break;
                    } while(false);
                    float _8186 = _19645 * _19622;
                    if (_8186 <= 0.0)
                    {
                        _20545 = _19622;
                        _20390 = _19489;
                        _20389 = _19488;
                        continue;
                    }
                    bool _8192 = !_8118;
                    bool _8198;
                    if (_8192)
                    {
                        _8198 = _350._m19 != 0;
                    }
                    else
                    {
                        _8198 = _8192;
                    }
                    bool _8204;
                    if (_8198)
                    {
                        _8204 = _4651 != 0.0;
                    }
                    else
                    {
                        _8204 = _8198;
                    }
                    float _19743;
                    if (_8204 && (_8257 > 0.0))
                    {
                        float _19698;
                        do
                        {
                            float3 _8751 = fast::normalize(float3(dot(_8140, _3980._m4), dot(_8140, _3980._m5), dot(_8140, _3980._m3)));
                            float2 _8764 = ((_8751.xy / float2(fast::max(_8751.z, 0.100000001490116119384765625))) * _4651) * _4651;
                            float _8770 = length(_8764) / exp2(_3997.y);
                            float _8872 = fast::clamp((_8770 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8872 <= 0.0)
                            {
                                _19698 = 1.0;
                                break;
                            }
                            float3 _8879 = float3(_18269, 1.0);
                            float4 _8881 = _1027.sample(_1027Smplr, _8879.xy, uint(rint(_8879.z)), level(_3997.y));
                            float _8882 = _8881.w;
                            float _8783 = 1.0 - _8882;
                            float _8786 = _8872 * _8783;
                            float _8803 = fast::clamp(ceil(((_8770 * _8786) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                            float3 _8820 = float3((_8764 * _8786) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _8783) / float3(_8803);
                            float _19693;
                            float3 _19696;
                            _19696 = float3(_18269, _8882);
                            _19693 = 0.0;
                            int _19692 = 0;
                            for (;;)
                            {
                                bool _8832 = _19692 < int(_8803);
                                bool _8838;
                                if (_8832)
                                {
                                    _8838 = (_19693 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8838 = _8832;
                                }
                                if (_8838)
                                {
                                    float3 _8842 = _19696 + _8820;
                                    float3 _8889 = float3(_8842.xy, 1.0);
                                    _19696 = _8842;
                                    _19693 = fast::max(_19693, _1027.sample(_1027Smplr, _8889.xy, uint(rint(_8889.z)), level(_3997.y)).w - _8842.z);
                                    _19692++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19698 = fast::clamp(1.0 - (_19693 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8216 = _8186 * mix(1.0, _19698, _8257);
                        if (_8216 <= 0.0)
                        {
                            _20545 = _19622;
                            _20390 = _19489;
                            _20389 = _19488;
                            continue;
                        }
                        _19743 = _8216;
                    }
                    else
                    {
                        _19743 = _8186;
                    }
                    float3 _8912 = (_350._m29[_19487]._m1.xyz * _350._m29[_19487]._m1.w) * _350._m13;
                    float3 _8925 = powr(fast::max(mix(float3(dot(_8912, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8912, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _8940 = fast::normalize(_8140 + _3985);
                    float _8951 = 1.0 - fast::clamp(dot(_8940, _3985), 0.0, 1.0);
                    float _8954 = _8951 * _8951;
                    _20545 = _19622;
                    _20390 = _19489 + ((_8925 * _19595) * _19743);
                    _20389 = _19488 + (((_8925 * _19743) * (_17607.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5149, fast::max(_5151, _5153)), 0.0, 1.0)) - _17607.xyz) * ((_8954 * _8954) * _8951)))) * ((((_19418.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_8940, _19419)), _19418.w)) * _19595));
                }
                _19515 = _19419;
                _19511 = _17607;
                _19496 = _19488;
                _19491 = _19489;
                _19490 = _5473;
            }
            else
            {
                _19515 = _18221;
                _19511 = _18231;
                _19496 = float3(0.0);
                _19491 = float3(0.0);
                _19490 = float3(0.0);
            }
            float3 _19505;
            float3 _19506;
            float3 _19507;
            if (_5030 > 0.0)
            {
                float3 _5068 = float3(_5030);
                bool _9020;
                if (_3919)
                {
                    _9020 = (_1051._m7 & 120) == 0;
                }
                else
                {
                    _9020 = _3919;
                }
                float3 _9023 = fast::normalize(_3980._m1);
                float3 _19493;
                _19493 = float3(0.0);
                float3 _20391;
                for (int _19492 = 0; _19492 < _350._m27; _19493 = _20391, _19492++)
                {
                    float _9036 = dot(_350._m29[_19492]._m0.xyz, _9023);
                    float _19573;
                    if (_9020)
                    {
                        _19573 = fast::max(0.0, _9036);
                    }
                    else
                    {
                        _19573 = abs(_9036);
                    }
                    if (_19573 <= 0.0)
                    {
                        _20391 = _19493;
                        continue;
                    }
                    float _19575;
                    if (_350._m29[_19492]._m5 > 0.0)
                    {
                        _19575 = mix(1.0, _1638.sample(_1638Smplr, (((_3980._m0.xy + (_350._m41.xy * (_350._m41.z - _3980._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_19492]._m5 * fast::clamp(1.0 - ((_3980._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19575 = 1.0;
                    }
                    float _19588;
                    if (_19575 > 0.0)
                    {
                        float _19578;
                        do
                        {
                            int _9152 = _350._m29[_19492]._m3 - 1;
                            if (_9152 < 0)
                            {
                                _19578 = 1.0;
                                break;
                            }
                            float4 _9233 = _350._m29[_19492]._m7[_9152] * float4(_3980._m0 + (_9023 * _350._m29[_19492]._m2[_9152 / 4][spvSMod(_9152, 4)]), 1.0);
                            float _9236 = _9233.x * 0.5;
                            float _9237 = _9236 + 0.5;
                            float _9240 = _9233.y * 0.5;
                            float _9241 = 0.5 - _9240;
                            float _9243 = _9233.z;
                            float _9261 = fast::min(fast::min(_9237, _9241), fast::min(0.5 - _9236, _9240 + 0.5)) - ((float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9261, 0.0) || _9261 < 0.0))
                            {
                                _19578 = 1.0;
                                break;
                            }
                            float4 _9188 = float4(_9237, _9241, float(_350._m29[_19492]._m4 + _9152), _9243);
                            float _9190 = _1754.sample_compare(_1754Smplr, _9188.xy, uint(rint(_9188.z)), _9243);
                            float _19577;
                            if (_350._m29[_19492]._m6 > 0.0)
                            {
                                _19577 = mix(1.0, _9190, fast::clamp(_9261 / _350._m29[_19492]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19577 = _9190;
                            }
                            _19578 = _19577;
                            break;
                        } while(false);
                        _19588 = _19575 * _19578;
                    }
                    else
                    {
                        _19588 = _19575;
                    }
                    float3 _9283 = (_350._m29[_19492]._m1.xyz * _350._m29[_19492]._m1.w) * _350._m13;
                    _20391 = _19493 + ((powr(fast::max(mix(float3(dot(_9283, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9283, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19573) * _19588);
                }
                _19507 = mix(_19490, _3980._m9, _5068);
                _19506 = mix(_19491, _3980._m10 + _19493, _5068);
                _19505 = _19496 * (1.0 - _5030);
            }
            else
            {
                _19507 = _19490;
                _19506 = _19491;
                _19505 = _19496;
            }
            float4 _4070 = out.m_3914;
            float3 _9317 = powr(fast::max((powr(fast::max(_4070.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19507 + _19506)) + _19505, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3914.x = _9317.x;
            out.m_3914.y = _9317.y;
            out.m_3914.z = _9317.z;
            if ((_1051._m7 & 65536) != int(0u))
            {
                float4 _9322 = _1459.sample(_1459Smplr, _3980._m7);
                float3 _19558;
                do
                {
                    float _9352 = 1.0 - _5030;
                    if (_9352 <= 0.0)
                    {
                        _19558 = out.m_3914.xyz;
                        break;
                    }
                    float3 _9363 = float3(_18269, 2.0);
                    float4 _9364 = _1027.sample(_1027Smplr, _9363.xy, uint(rint(_9363.z)));
                    float3x3 _9376 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz));
                    float3 _9383 = _9376 * reflect(-_3985, _19515);
                    float _9463 = _9383.z;
                    float _9489 = fast::max(dot(_9383, _350._m31.xyz), 0.0);
                    float _9493 = 1.0 - abs(_9463);
                    float _19555;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _19555 = 0.0;
                            break;
                        }
                        float3 _9548 = fast::normalize(_9383);
                        float _9550 = _9548.z;
                        float _19554;
                        if (_9550 > 0.0)
                        {
                            float3 _9614 = -(_9376 * _350._m2[3].xyz);
                            float _9554 = _9614.z;
                            _19554 = fast::clamp((fast::max(_350._m35 - _9554, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_9554, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_9550 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19554 = 1.0;
                        }
                        _19555 = ((_350._m6.w * _350._m34) * (1.0 - smoothstep(0.0, _350._m7.z, _9550))) * mix(_19554, 1.0, _350._m36);
                        break;
                    } while(false);
                    float3 _19557;
                    _19557 = float3(0.0);
                    for (int _19556 = 0; _19556 < _350._m27; )
                    {
                        float3 _9678 = (_350._m29[_19556]._m1.xyz * _350._m29[_19556]._m1.w) * _350._m13;
                        _19557 += (powr(fast::max(mix(float3(dot(_9678, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9678, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_350._m29[_19556]._m0.z, 0.0));
                        _19556++;
                        continue;
                    }
                    float3 _9400 = mix(_19557 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_922.sample(_922Smplr, float3(-_9383.x, _9383.y, _9463), level(fast::clamp(7.0 - log2(_19511.w + 1.0), 0.0, 6.0))).xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_9489 * _9489) * _9489) * _9489) * _9493) * _9493) + (0.5 * powr(_9489, 64.0)))), _350._m6.xyz, float3(fast::max(_19555, _350._m6.w * _350._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9463)));
                    float _9413 = 1.0 - fast::clamp(dot(_19515, _3985), 0.0, 1.0);
                    float _9416 = _9413 * _9413;
                    _19558 = powr(fast::max(powr(fast::max(out.m_3914.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_19511.xyz + ((float3(1.0) - _19511.xyz) * ((_9416 * _9416) * _9413))) * mix(float3(dot(_9400, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9400, float3(0.1500000059604644775390625))) * powr(_9364.w, 4.0)) * (1.0 - (_9322.x * _350._m16))) * _9352), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3914.x = _19558.x;
                out.m_3914.y = _19558.y;
                out.m_3914.z = _19558.z;
            }
            float _9709 = _350._m6.w * _350._m34;
            float3 _9783 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz)) * _350._m2[3].xyz;
            float3 _9784 = -_9783;
            float _9736 = _9784.z;
            float _9740 = fast::min(_9736, _3980._m0.z);
            float _9744 = fast::max(_9736, _3980._m0.z);
            float _9747 = _9744 - _9740;
            float _19564;
            if (_9747 > 1.0)
            {
                _19564 = ((fast::min(_9744, _350._m35) - fast::min(_9740, _350._m35)) + (_350._m37 * (exp((-fast::max(fast::max(_9740, _350._m35) - _350._m35, 0.0)) / _350._m37) - exp((-fast::max(fast::max(_9744, _350._m35) - _350._m35, 0.0)) / _350._m37)))) / _9747;
            }
            else
            {
                _19564 = exp((-fast::max((0.5 * (_9740 + _9744)) - _350._m35, 0.0)) / _350._m37);
            }
            float4 _4115 = out.m_3914;
            float3 _4122 = mix(_4115.xyz, _350._m6.xyz, float3(_9709 * smoothstep(_350._m7.x, fast::max(_350._m7.y, _350._m7.x + 1.0), _3990 * mix(_19564, 1.0, _350._m36))));
            out.m_3914.x = _4122.x;
            out.m_3914.y = _4122.y;
            out.m_3914.z = _4122.z;
            float _19569;
            do
            {
                if (_350._m6.w <= 0.0)
                {
                    _19569 = 0.0;
                    break;
                }
                float _19565;
                do
                {
                    if (_350._m28.y <= 0.0)
                    {
                        _19565 = 0.0;
                        break;
                    }
                    _19565 = smoothstep(_350._m28.x, fast::max(_350._m28.y, _350._m28.x + 1.0), distance(_9784, _3980._m0));
                    break;
                } while(false);
                float _19568;
                do
                {
                    if (_350._m7.w <= 0.0)
                    {
                        _19568 = 0.0;
                        break;
                    }
                    float _19567;
                    _19567 = 0.0;
                    for (int _19566 = 0; _19566 < 16; )
                    {
                        float2 _9951 = mix(_9784.xy, _3980._m0.xy, float2((float(_19566) + 0.5) * 0.0625));
                        float2 _9962 = fast::min(_9951 - _350._m8.xy, _350._m8.zw - _9951);
                        _19567 += (1.0 - smoothstep(0.0, _350._m7.w, fast::min(_9962.x, _9962.y)));
                        _19566++;
                        continue;
                    }
                    _19568 = 1.0 - exp(-(((_19567 * 0.375) * distance(_9784.xy, _3980._m0.xy)) / _350._m7.w));
                    break;
                } while(false);
                _19569 = _350._m6.w * fast::max(_19565, _19568);
                break;
            } while(false);
            if (_19569 > 0.0)
            {
                float4 _4138 = out.m_3914;
                float3 _10002 = fast::normalize(_3980._m0 + _9783);
                float4 _10036 = _922.sample(_922Smplr, float3(-_10002.x, _10002.yz));
                float _10059 = fast::max(dot(_10002, _350._m31.xyz), 0.0);
                float _10063 = 1.0 - abs(_10002.z);
                float _19571;
                do
                {
                    if (_350._m7.z <= 0.0)
                    {
                        _19571 = 0.0;
                        break;
                    }
                    float3 _10118 = fast::normalize(_10002);
                    float _10120 = _10118.z;
                    float _19570;
                    if (_10120 > 0.0)
                    {
                        _19570 = fast::clamp((fast::max(_350._m35 - _9736, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_9736, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_10120 * _350._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19570 = 1.0;
                    }
                    _19571 = (_9709 * (1.0 - smoothstep(0.0, _350._m7.z, _10120))) * mix(_19570, 1.0, _350._m36);
                    break;
                } while(false);
                float3 _4146 = mix(_4138.xyz, mix((_10036.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_10059 * _10059) * _10059) * _10059) * _10063) * _10063) + (0.5 * powr(_10059, 64.0)))), _350._m6.xyz, float3(fast::max(_19571, _350._m6.w * _350._m30.w))), float3(_19569));
                out.m_3914.x = _4146.x;
                out.m_3914.y = _4146.y;
                out.m_3914.z = _4146.z;
            }
        }
        else
        {
            bool _4159 = (_1051._m13 & 6291456) != 0;
            bool _4165;
            if (_4159)
            {
                _4165 = _3103._m2 >= 0;
            }
            else
            {
                _4165 = _4159;
            }
            bool _4173;
            if (_4165)
            {
                _4173 = _3103._m3 != 0;
            }
            else
            {
                _4173 = _4165;
            }
            float2 _18272;
            if (_4165)
            {
                _18272 = gl_FragCoord.xy / float2(_350._m0.zw);
            }
            else
            {
                _18272 = _18269;
            }
            float2 _18279;
            if (_4173)
            {
                float2 _17876 = _18272;
                _17876.x = 1.0 - _18272.x;
                _18279 = _17876;
            }
            else
            {
                _18279 = _18272;
            }
            bool _4205;
            if (_4165)
            {
                _4205 = (_1051._m13 & 16384) == 16384;
            }
            else
            {
                _4205 = _4165;
            }
            float2 _18280;
            if (_4205)
            {
                float3 _4211 = fast::normalize(_3980._m3);
                float3 _10205 = float3(_18269, 1.0);
                float4 _10206 = _1027.sample(_1027Smplr, _10205.xy, uint(rint(_10205.z)));
                float2 _4243 = (fast::normalize(float3x3(_3980._m4, _3980._m5, _4211) * (((_10206.xyz * 2.0) - float3(1.0)) * float3(_1051._m9, _1051._m9, 1.0))) - _4211).xy * _1051._m22;
                float _4246 = -_4243.y;
                float2 _17879 = _4243;
                _17879.y = _4246;
                float2 _18276;
                if (_4173)
                {
                    _18276 = float2(-_4243.x, _4246);
                }
                else
                {
                    _18276 = _17879;
                }
                _18280 = _18279 + _18276;
            }
            else
            {
                _18280 = _18279;
            }
            float2 _18285;
            if ((_1051._m13 & 32768) == 32768)
            {
                float4 _4289 = _4276.sample(_4276Smplr, (select(_18280, _3980._m6, bool2(_4165)) + float2((float(_350._m11) * _1051._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4295 = (_4289.xy - float2(0.5)) * _1051._m6.y;
                float2 _18286;
                if (_4165)
                {
                    float2 _4302 = dfdx(_3980._m6);
                    float2 _4306 = dfdy(_3980._m6);
                    float _4309 = _4302.x;
                    float _4311 = _4306.y;
                    float _4314 = _4306.x;
                    float _4316 = _4302.y;
                    float _4318 = (_4309 * _4311) - (_4314 * _4316);
                    float2 _18287;
                    if (abs(_4318) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4329 = _4295.x;
                        float _4334 = _4295.y;
                        float2 _4351 = float2((_4311 * _4329) - (_4314 * _4334), (_4309 * _4334) - (_4316 * _4329)) / float2(_4318);
                        float2 _18283;
                        if (_4173)
                        {
                            float2 _17897 = _4351;
                            _17897.x = -_4351.x;
                            _18283 = _17897;
                        }
                        else
                        {
                            _18283 = _4351;
                        }
                        _18287 = _18280 + (_18283 / float2(_350._m0.zw));
                    }
                    else
                    {
                        _18287 = _18280;
                    }
                    _18286 = _18287;
                }
                else
                {
                    _18286 = _18280 + _4295;
                }
                _18285 = _18286;
            }
            else
            {
                _18285 = _18280;
            }
            float4 _18291;
            if (_4165)
            {
                float3 _4381 = float3(_18285, float(_3103._m2));
                _18291 = float4(_3961.sample(_3961Smplr, _4381.xy, uint(rint(_4381.z))).xyz, 1.0);
            }
            else
            {
                float4 _18292;
                if ((_1051._m13 & 33554432) == 33554432)
                {
                    float3 _10276 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz)) * _350._m2[3].xyz;
                    float3 _10277 = -_10276;
                    float3 _10232 = fast::normalize(_3980._m0 + _10276);
                    float3 _10237 = faceforward(fast::normalize(_3980._m1), _10232, _3980._m1);
                    float _10242 = fast::clamp(1.0 + dot(_10237, _10232), 0.0, 1.0);
                    float3 _10245 = reflect(_10232, _10237);
                    float4 _10293 = _922.sample(_922Smplr, float3(-_10245.x, _10245.yz));
                    float _10316 = fast::max(dot(_10245, _350._m31.xyz), 0.0);
                    float _10320 = 1.0 - abs(_10245.z);
                    float _18290;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _18290 = 0.0;
                            break;
                        }
                        float3 _10375 = fast::normalize(_10245);
                        float _10377 = _10375.z;
                        float _18289;
                        if (_10377 > 0.0)
                        {
                            float _10381 = _10277.z;
                            _18289 = fast::clamp((fast::max(_350._m35 - _10381, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_10381, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_10377 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18289 = 1.0;
                        }
                        _18290 = ((_350._m6.w * _350._m34) * (1.0 - smoothstep(0.0, _350._m7.z, _10377))) * mix(_18289, 1.0, _350._m36);
                        break;
                    } while(false);
                    float3 _10304 = mix((_10293.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_10316 * _10316) * _10316) * _10316) * _10320) * _10320) + (0.5 * powr(_10316, 64.0)))), _350._m6.xyz, float3(fast::max(_18290, _350._m6.w * _350._m30.w)));
                    _18292 = float4(_10304, mix(0.07999999821186065673828125, 1.0, (((_10242 * _10242) * _10242) * _10242) * _10242));
                }
                else
                {
                    float4 _18288;
                    do
                    {
                        if ((_1051._m13 & 2048) == 2048)
                        {
                            _18288 = mix(_1175.sample(_1175Smplr, _18285), _1179.sample(_1179Smplr, _18285), float4(_1051._m20));
                            break;
                        }
                        _18288 = _1175.sample(_1175Smplr, _18285);
                        break;
                    } while(false);
                    _18292 = _18288;
                }
                _18291 = _18292;
            }
            float4 _4414 = _18291 * _3980._m8;
            float4 _18295;
            if (_350._m26 == 2)
            {
                float3 _18293;
                do
                {
                    int3 _10539 = clamp(int3(floor(((_3980._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                    int _10566 = (((((_10539.z * int(_350._m5._m3.y)) + _10539.y) * int(_350._m5._m3.x)) + _10539.x) * 2) + 1;
                    if (_1370._m0[_10566] < 3)
                    {
                        _18293 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1370._m0[_10566] < 6)
                        {
                            _18293 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1370._m0[_10566] < 9)
                            {
                                _18293 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18293 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10488 = _18293 * (0.5 + dot(_4414.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17909 = _4414;
                _17909.x = _10488.x;
                _17909.y = _10488.y;
                _17909.z = _10488.z;
                _18295 = _17909;
            }
            else
            {
                _18295 = _4414;
            }
            out.m_3914 = _18295;
            if ((_1051._m13 & 65536) == 65536)
            {
                float _10585 = _3990 - _350._m17;
                float _10587 = fast::clamp(_10585 * 0.0078125, 0.0, 1.0);
                float3 _18648;
                float3 _18649;
                float3 _18654;
                if (_10587 < 1.0)
                {
                    float4 _18576;
                    float3 _18577;
                    if ((_1051._m13 & 131072) == 131072)
                    {
                        _18577 = fast::normalize(_3980._m3);
                        _18576 = float4(_18295.xyz, powr(1.0 + _1051._m10, 4.0));
                    }
                    else
                    {
                        float3 _10719 = float3(_18269, 1.0);
                        float3 _10730 = float3(_1051._m9, _1051._m9, 1.0);
                        float3 _10753 = float3(_18269, 2.0);
                        float4 _10754 = _1027.sample(_1027Smplr, _10753.xy, uint(rint(_10753.z)));
                        float2 _10775;
                        _10775.x = _1027.calculate_clamped_lod(_1027Smplr, _18269);
                        _10775.y = _1027.calculate_unclamped_lod(_1027Smplr, _18269);
                        float _10797 = powr(1.0 + (_1051._m10 * _10754.w), 4.0);
                        _18577 = fast::normalize(float3x3(_3980._m4, _3980._m5, _3980._m3) * (((_1027.sample(_1027Smplr, _10719.xy, uint(rint(_10719.z))).xyz * 2.0) - float3(1.0)) * _10730));
                        _18576 = float4(_10754.xyz, _10797 * fast::min(1.0 / (1.0 + (_10797 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _10719.xy, uint(rint(_10719.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10730), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10797 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _10719.xy, uint(rint(_10719.z)), level(fast::max(1.0, _10775.x))).xyz * 2.0) - float3(1.0)) * _10730), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10853 = powr(fast::max(_18576.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _10706 = _10853.x;
                    float4 _17916;
                    _17916.x = _10706;
                    float _10708 = _10853.y;
                    _17916.y = _10708;
                    float _10710 = _10853.z;
                    _17916.z = _10710;
                    float _10861 = fract(sin(dot(_3980._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10599 = sin(_10861);
                    float _10601 = cos(_10861);
                    float3 _10976 = fast::normalize(_3980._m1);
                    float _10997 = 0.5 * _10976.z;
                    float4 _11035 = _1459.sample(_1459Smplr, _3980._m7);
                    float4 _11042 = _1459.sample(_1459Smplr, _3980._m7);
                    float _11007 = fast::max(0.25, _11035.y) * (1.0 - (_11042.x * _350._m16));
                    float3 _18579;
                    _18579 = float3(0.0);
                    for (int _18578 = 0; _18578 < _350._m27; )
                    {
                        float3 _11095 = (_350._m29[_18578]._m1.xyz * _350._m29[_18578]._m1.w) * _350._m13;
                        _18579 += (powr(fast::max(mix(float3(dot(_11095, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11095, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_350._m29[_18578]._m0.z, 0.0));
                        _18578++;
                        continue;
                    }
                    float3 _11030 = (powr(fast::max((powr(float3(2.0) + _922.sample(_922Smplr, _10976, level(6.0)).xyz, float3(2.0)) * float3(_350._m12)) * _11007, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10997)) + (((_18579 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11007), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10997));
                    float3 _18591;
                    float3 _18594;
                    if (_350._m23 == 0)
                    {
                        int3 _11136 = clamp(int3(floor(((_3980._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                        int _11157 = ((((_11136.z * int(_350._m5._m3.y)) + _11136.y) * int(_350._m5._m3.x)) + _11136.x) * 2;
                        int _11163 = _11157 + 1;
                        float3 _18592;
                        float3 _18595;
                        _18595 = float3(0.0);
                        _18592 = float3(0.0);
                        float3 _19337;
                        float3 _19338;
                        for (int _18580 = 0; _18580 < _1370._m0[_11163]; _18595 = _19338, _18592 = _19337, _18580++)
                        {
                            int _10906 = _1370._m0[_11157] + _18580;
                            do
                            {
                                float3 _11204 = _3066._m1[_1387._m0[_10906]]._m0.xyz - _3980._m0;
                                float _11213 = fast::clamp(1.0 - (length(_11204) / _3066._m1[_1387._m0[_10906]]._m0.w), 0.0, 1.0);
                                if (_11213 <= 0.0)
                                {
                                    _19338 = _18595;
                                    _19337 = _18592;
                                    break;
                                }
                                float3 _11227 = fast::normalize(_350._m2 * float4(_11204, 0.0)).xyz;
                                bool _11238 = _1051._m13 != 0;
                                float _11242 = dot(_11227, _18577);
                                float _19153;
                                if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _11238)
                                {
                                    _19153 = abs(_11242);
                                }
                                else
                                {
                                    _19153 = fast::max(0.0, _11242);
                                }
                                if ((_11213 * _19153) <= 0.0)
                                {
                                    _19338 = _18595;
                                    _19337 = _18592;
                                    break;
                                }
                                float3 _11335 = (_3066._m1[_1387._m0[_10906]]._m1.xyz * _3066._m1[_1387._m0[_10906]]._m1.w) * _350._m13;
                                float3 _11348 = powr(fast::max(mix(float3(dot(_11335, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11335, float3(_350._m14)) * _11213, float3(0.0)), float3(2.2000000476837158203125));
                                float _19211;
                                do
                                {
                                    if (_3066._m1[_1387._m0[_10906]]._m2.x < 0.0)
                                    {
                                        _19211 = 1.0;
                                        break;
                                    }
                                    float2 _11411 = float2(int2(_2196.get_width(), _2196.get_height()));
                                    float2 _11418 = _3066._m1[_1387._m0[_10906]]._m2 / _11411;
                                    float3 _11428 = _3980._m0 - _3066._m1[_1387._m0[_10906]]._m0.xyz;
                                    float _11440 = ((_3066._m1[_1387._m0[_10906]]._m0.w * 3.0) * (length(_11428) / _3066._m1[_1387._m0[_10906]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11462 = (_3980._m0 + ((_3980._m1 * _11440) * (1.0 - fast::max(dot(_3980._m1, fast::normalize(-_11428)), 0.0)))) - _3066._m1[_1387._m0[_10906]]._m0.xyz;
                                    float _11468 = length(_11462) / _3066._m1[_1387._m0[_10906]]._m0.w;
                                    float3 _11599 = abs(_11462);
                                    float _11601 = _11599.x;
                                    float _11603 = _11599.y;
                                    bool _11604 = _11601 >= _11603;
                                    bool _11612;
                                    if (_11604)
                                    {
                                        _11612 = _11601 >= _11599.z;
                                    }
                                    else
                                    {
                                        _11612 = _11604;
                                    }
                                    int _19156;
                                    if (_11612)
                                    {
                                        _19156 = (_11462.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11638 = _11603 >= _11601;
                                        bool _11646;
                                        if (_11638)
                                        {
                                            _11646 = _11603 >= _11599.z;
                                        }
                                        else
                                        {
                                            _11646 = _11638;
                                        }
                                        int _19158;
                                        if (_11646)
                                        {
                                            _19158 = (_11462.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19158 = (_11462.z > 0.0) ? 4 : 5;
                                        }
                                        _19156 = _19158;
                                    }
                                    float3 _19161;
                                    float3 _19166;
                                    if (_19156 == 0)
                                    {
                                        _19166 = float3(0.0, -1.0, 0.0);
                                        _19161 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19162;
                                        float3 _19167;
                                        if (_19156 == 1)
                                        {
                                            _19167 = float3(0.0, -1.0, 0.0);
                                            _19162 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19163;
                                            float3 _19168;
                                            if (_19156 == 2)
                                            {
                                                _19168 = float3(0.0, 0.0, 1.0);
                                                _19163 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11710 = _19156 == 3;
                                                float3 _19164;
                                                if (_11710)
                                                {
                                                    _19164 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19164 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19156 == 4));
                                                }
                                                _19168 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11710));
                                                _19163 = _19164;
                                            }
                                            _19167 = _19168;
                                            _19162 = _19163;
                                        }
                                        _19166 = _19167;
                                        _19161 = _19162;
                                    }
                                    float2 _11480 = float2(0.5) / _11411;
                                    float2 _11483 = _11418 + _11480;
                                    float2 _11489 = (_11418 + float2(0.03125)) - _11480;
                                    float _11496 = _11213 * fast::clamp(1.0 - (_3990 * 0.00048828125), 0.0, 1.0);
                                    int _19171;
                                    if (_11496 > 0.300000011920928955078125)
                                    {
                                        _19171 = 1;
                                    }
                                    else
                                    {
                                        _19171 = (_11496 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11509 = max(1, (_350._m18 / _19171));
                                    float _19173;
                                    _19173 = 0.0;
                                    float _11583;
                                    for (int _19172 = 0; _19172 < _11509; _19173 = _11583, _19172++)
                                    {
                                        float3 _11555 = _11462 + (((_19161 * ((_10601 * _2463[_19172].x) - (_10599 * _2463[_19172].y))) - (_19166 * ((_10599 * _2463[_19172].x) + (_10601 * _2463[_19172].y)))) * _11440);
                                        float3 _11727 = abs(_11555);
                                        float _11729 = _11727.x;
                                        float _11731 = _11727.y;
                                        bool _11732 = _11729 >= _11731;
                                        bool _11740;
                                        if (_11732)
                                        {
                                            _11740 = _11729 >= _11727.z;
                                        }
                                        else
                                        {
                                            _11740 = _11732;
                                        }
                                        float _19174;
                                        float _19179;
                                        float _19184;
                                        int _19189;
                                        if (_11740)
                                        {
                                            bool _11746 = _11555.x > 0.0;
                                            float _19175;
                                            if (_11746)
                                            {
                                                _19175 = -_11555.z;
                                            }
                                            else
                                            {
                                                _19175 = _11555.z;
                                            }
                                            _19189 = _11746 ? 0 : 1;
                                            _19184 = _11729;
                                            _19179 = -_11555.y;
                                            _19174 = _19175;
                                        }
                                        else
                                        {
                                            bool _11766 = _11731 >= _11729;
                                            bool _11774;
                                            if (_11766)
                                            {
                                                _11774 = _11731 >= _11727.z;
                                            }
                                            else
                                            {
                                                _11774 = _11766;
                                            }
                                            float _19176;
                                            float _19181;
                                            float _19186;
                                            int _19191;
                                            if (_11774)
                                            {
                                                bool _11780 = _11555.y > 0.0;
                                                float _19182;
                                                if (_11780)
                                                {
                                                    _19182 = _11555.z;
                                                }
                                                else
                                                {
                                                    _19182 = -_11555.z;
                                                }
                                                _19191 = _11780 ? 2 : 3;
                                                _19186 = _11731;
                                                _19181 = _19182;
                                                _19176 = _11555.x;
                                            }
                                            else
                                            {
                                                bool _11798 = _11555.z > 0.0;
                                                float _19178;
                                                if (_11798)
                                                {
                                                    _19178 = _11555.x;
                                                }
                                                else
                                                {
                                                    _19178 = -_11555.x;
                                                }
                                                _19191 = _11798 ? 4 : 5;
                                                _19186 = _11727.z;
                                                _19181 = -_11555.y;
                                                _19176 = _19178;
                                            }
                                            _19189 = _19191;
                                            _19184 = _19186;
                                            _19179 = _19181;
                                            _19174 = _19176;
                                        }
                                        float2 _11823 = (float2(_19174, _19179) / float2(2.0 * _19184)) + float2(0.5);
                                        _11823.y = 1.0 - _11823.y;
                                        float3 _11579 = float3(fast::clamp(_11418 + (_11823 * float2(0.03125)), _11483, _11489), _11468);
                                        float _19194;
                                        do
                                        {
                                            if (_19189 == 0)
                                            {
                                                _19194 = _2196.sample_compare(_2196Smplr, _11579.xy, _11468);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19189 == 1)
                                                {
                                                    _19194 = _2207.sample_compare(_2207Smplr, _11579.xy, _11468);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19189 == 2)
                                                    {
                                                        _19194 = _2218.sample_compare(_2218Smplr, _11579.xy, _11468);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19189 == 3)
                                                        {
                                                            _19194 = _2229.sample_compare(_2229Smplr, _11579.xy, _11468);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19189 == 4)
                                                            {
                                                                _19194 = _2240.sample_compare(_2240Smplr, _11579.xy, _11468);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19194 = _2247.sample_compare(_2247Smplr, _11579.xy, _11468);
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
                                        _11583 = _19173 + _19194;
                                    }
                                    _19211 = _19173 / float(_11509);
                                    break;
                                } while(false);
                                if (_19211 <= 0.0)
                                {
                                    _19338 = _18595;
                                    _19337 = _18592;
                                    break;
                                }
                                bool _11275 = !_11238;
                                bool _11281;
                                if (_11275)
                                {
                                    _11281 = _350._m19 != 0;
                                }
                                else
                                {
                                    _11281 = _11275;
                                }
                                float _19324;
                                if (_11281)
                                {
                                    float _19291;
                                    do
                                    {
                                        float3 _11917 = fast::normalize(float3(dot(_11227, _3980._m4), dot(_11227, _3980._m5), dot(_11227, _3980._m3)));
                                        float2 _11930 = ((_11917.xy / float2(fast::max(_11917.z, 0.100000001490116119384765625))) * _4651) * _4651;
                                        float _11936 = length(_11930) / exp2(_3997.y);
                                        float _12038 = fast::clamp((_11936 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12038 <= 0.0)
                                        {
                                            _19291 = 1.0;
                                            break;
                                        }
                                        float3 _12045 = float3(_18269, 1.0);
                                        float4 _12047 = _1027.sample(_1027Smplr, _12045.xy, uint(rint(_12045.z)), level(_3997.y));
                                        float _12048 = _12047.w;
                                        float _11949 = 1.0 - _12048;
                                        float _11952 = _12038 * _11949;
                                        float _11969 = fast::clamp(ceil(((_11936 * _11952) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                        float3 _11986 = float3((_11930 * _11952) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _11949) / float3(_11969);
                                        float _19286;
                                        float3 _19289;
                                        _19289 = float3(_18269, _12048);
                                        _19286 = 0.0;
                                        int _19285 = 0;
                                        for (;;)
                                        {
                                            bool _11998 = _19285 < int(_11969);
                                            bool _12004;
                                            if (_11998)
                                            {
                                                _12004 = (_19286 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12004 = _11998;
                                            }
                                            if (_12004)
                                            {
                                                float3 _12008 = _19289 + _11986;
                                                float3 _12055 = float3(_12008.xy, 1.0);
                                                _19289 = _12008;
                                                _19286 = fast::max(_19286, _1027.sample(_1027Smplr, _12055.xy, uint(rint(_12055.z)), level(_3997.y)).w - _12008.z);
                                                _19285++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19291 = fast::clamp(1.0 - (_19286 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11288 = _19211 * _19291;
                                    if (_11288 <= 0.0)
                                    {
                                        _19338 = _18595;
                                        _19337 = _18592;
                                        break;
                                    }
                                    _19324 = _11288;
                                }
                                else
                                {
                                    _19324 = _19211;
                                }
                                float3 _12073 = fast::normalize(_11227 + _3985);
                                float _12084 = 1.0 - fast::clamp(dot(_12073, _3985), 0.0, 1.0);
                                float _12087 = _12084 * _12084;
                                _19338 = _18595 + ((_11348 * _19153) * _19324);
                                _19337 = _18592 + (((_11348 * _19324) * (_17916.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10706, fast::max(_10708, _10710)), 0.0, 1.0)) - _17916.xyz) * ((_12087 * _12087) * _12084)))) * ((((_18576.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_12073, _18577)), _18576.w)) * _19153));
                                break;
                            } while(false);
                        }
                        _18594 = _18595;
                        _18591 = _18592;
                    }
                    else
                    {
                        _18594 = float3(0.0);
                        _18591 = float3(0.0);
                    }
                    float3 _18590;
                    float3 _18593;
                    _18593 = _18594;
                    _18590 = _18591;
                    spvUnsafeArray<uint4, 4> _10874;
                    float3 _20195;
                    float3 _20196;
                    for (int _18581 = 0; _18581 < _3096._m0; _18593 = _20196, _18590 = _20195, _18581++)
                    {
                        _10874[0] = _3103._m1[0u];
                        _10874[1] = _3103._m1[1u];
                        _10874[2] = _3103._m1[2u];
                        _10874[3] = _3103._m1[3u];
                        if ((_10874[_18581 >> 7][(_18581 >> 5) & 3] & (1u << uint(_18581 & 31))) != 0u)
                        {
                            float3 _19120;
                            float3 _19121;
                            do
                            {
                                float3 _12175 = _3096._m1[_18581]._m0.xyz - _3980._m0;
                                float _12184 = fast::clamp(1.0 - (length(_12175) / _3096._m1[_18581]._m0.w), 0.0, 1.0);
                                if (_12184 <= 0.0)
                                {
                                    _19121 = _18593;
                                    _19120 = _18590;
                                    break;
                                }
                                float3 _12198 = fast::normalize(_350._m2 * float4(_12175, 0.0)).xyz;
                                bool _12209 = _1051._m13 != 0;
                                float _12213 = dot(_12198, _18577);
                                float _18936;
                                if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _12209)
                                {
                                    _18936 = abs(_12213);
                                }
                                else
                                {
                                    _18936 = fast::max(0.0, _12213);
                                }
                                if ((_12184 * _18936) <= 0.0)
                                {
                                    _19121 = _18593;
                                    _19120 = _18590;
                                    break;
                                }
                                float3 _12306 = (_3096._m1[_18581]._m1.xyz * _3096._m1[_18581]._m1.w) * _350._m13;
                                float3 _12319 = powr(fast::max(mix(float3(dot(_12306, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12306, float3(_350._m14)) * _12184, float3(0.0)), float3(2.2000000476837158203125));
                                float _18994;
                                do
                                {
                                    if (_3096._m1[_18581]._m2.x < 0.0)
                                    {
                                        _18994 = 1.0;
                                        break;
                                    }
                                    float2 _12382 = float2(int2(_2196.get_width(), _2196.get_height()));
                                    float2 _12389 = _3096._m1[_18581]._m2 / _12382;
                                    float3 _12399 = _3980._m0 - _3096._m1[_18581]._m0.xyz;
                                    float _12411 = ((_3096._m1[_18581]._m0.w * 3.0) * (length(_12399) / _3096._m1[_18581]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12433 = (_3980._m0 + ((_3980._m1 * _12411) * (1.0 - fast::max(dot(_3980._m1, fast::normalize(-_12399)), 0.0)))) - _3096._m1[_18581]._m0.xyz;
                                    float _12439 = length(_12433) / _3096._m1[_18581]._m0.w;
                                    float3 _12570 = abs(_12433);
                                    float _12572 = _12570.x;
                                    float _12574 = _12570.y;
                                    bool _12575 = _12572 >= _12574;
                                    bool _12583;
                                    if (_12575)
                                    {
                                        _12583 = _12572 >= _12570.z;
                                    }
                                    else
                                    {
                                        _12583 = _12575;
                                    }
                                    int _18939;
                                    if (_12583)
                                    {
                                        _18939 = (_12433.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12609 = _12574 >= _12572;
                                        bool _12617;
                                        if (_12609)
                                        {
                                            _12617 = _12574 >= _12570.z;
                                        }
                                        else
                                        {
                                            _12617 = _12609;
                                        }
                                        int _18941;
                                        if (_12617)
                                        {
                                            _18941 = (_12433.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18941 = (_12433.z > 0.0) ? 4 : 5;
                                        }
                                        _18939 = _18941;
                                    }
                                    float3 _18944;
                                    float3 _18949;
                                    if (_18939 == 0)
                                    {
                                        _18949 = float3(0.0, -1.0, 0.0);
                                        _18944 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18945;
                                        float3 _18950;
                                        if (_18939 == 1)
                                        {
                                            _18950 = float3(0.0, -1.0, 0.0);
                                            _18945 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18946;
                                            float3 _18951;
                                            if (_18939 == 2)
                                            {
                                                _18951 = float3(0.0, 0.0, 1.0);
                                                _18946 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12681 = _18939 == 3;
                                                float3 _18947;
                                                if (_12681)
                                                {
                                                    _18947 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18947 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18939 == 4));
                                                }
                                                _18951 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12681));
                                                _18946 = _18947;
                                            }
                                            _18950 = _18951;
                                            _18945 = _18946;
                                        }
                                        _18949 = _18950;
                                        _18944 = _18945;
                                    }
                                    float2 _12451 = float2(0.5) / _12382;
                                    float2 _12454 = _12389 + _12451;
                                    float2 _12460 = (_12389 + float2(0.03125)) - _12451;
                                    float _12467 = _12184 * fast::clamp(1.0 - (_3990 * 0.00048828125), 0.0, 1.0);
                                    int _18954;
                                    if (_12467 > 0.300000011920928955078125)
                                    {
                                        _18954 = 1;
                                    }
                                    else
                                    {
                                        _18954 = (_12467 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12480 = max(1, (_350._m18 / _18954));
                                    float _18956;
                                    _18956 = 0.0;
                                    float _12554;
                                    for (int _18955 = 0; _18955 < _12480; _18956 = _12554, _18955++)
                                    {
                                        float3 _12526 = _12433 + (((_18944 * ((_10601 * _2463[_18955].x) - (_10599 * _2463[_18955].y))) - (_18949 * ((_10599 * _2463[_18955].x) + (_10601 * _2463[_18955].y)))) * _12411);
                                        float3 _12698 = abs(_12526);
                                        float _12700 = _12698.x;
                                        float _12702 = _12698.y;
                                        bool _12703 = _12700 >= _12702;
                                        bool _12711;
                                        if (_12703)
                                        {
                                            _12711 = _12700 >= _12698.z;
                                        }
                                        else
                                        {
                                            _12711 = _12703;
                                        }
                                        float _18957;
                                        float _18962;
                                        float _18967;
                                        int _18972;
                                        if (_12711)
                                        {
                                            bool _12717 = _12526.x > 0.0;
                                            float _18958;
                                            if (_12717)
                                            {
                                                _18958 = -_12526.z;
                                            }
                                            else
                                            {
                                                _18958 = _12526.z;
                                            }
                                            _18972 = _12717 ? 0 : 1;
                                            _18967 = _12700;
                                            _18962 = -_12526.y;
                                            _18957 = _18958;
                                        }
                                        else
                                        {
                                            bool _12737 = _12702 >= _12700;
                                            bool _12745;
                                            if (_12737)
                                            {
                                                _12745 = _12702 >= _12698.z;
                                            }
                                            else
                                            {
                                                _12745 = _12737;
                                            }
                                            float _18959;
                                            float _18964;
                                            float _18969;
                                            int _18974;
                                            if (_12745)
                                            {
                                                bool _12751 = _12526.y > 0.0;
                                                float _18965;
                                                if (_12751)
                                                {
                                                    _18965 = _12526.z;
                                                }
                                                else
                                                {
                                                    _18965 = -_12526.z;
                                                }
                                                _18974 = _12751 ? 2 : 3;
                                                _18969 = _12702;
                                                _18964 = _18965;
                                                _18959 = _12526.x;
                                            }
                                            else
                                            {
                                                bool _12769 = _12526.z > 0.0;
                                                float _18961;
                                                if (_12769)
                                                {
                                                    _18961 = _12526.x;
                                                }
                                                else
                                                {
                                                    _18961 = -_12526.x;
                                                }
                                                _18974 = _12769 ? 4 : 5;
                                                _18969 = _12698.z;
                                                _18964 = -_12526.y;
                                                _18959 = _18961;
                                            }
                                            _18972 = _18974;
                                            _18967 = _18969;
                                            _18962 = _18964;
                                            _18957 = _18959;
                                        }
                                        float2 _12794 = (float2(_18957, _18962) / float2(2.0 * _18967)) + float2(0.5);
                                        _12794.y = 1.0 - _12794.y;
                                        float3 _12550 = float3(fast::clamp(_12389 + (_12794 * float2(0.03125)), _12454, _12460), _12439);
                                        float _18977;
                                        do
                                        {
                                            if (_18972 == 0)
                                            {
                                                _18977 = _2196.sample_compare(_2196Smplr, _12550.xy, _12439);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18972 == 1)
                                                {
                                                    _18977 = _2207.sample_compare(_2207Smplr, _12550.xy, _12439);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18972 == 2)
                                                    {
                                                        _18977 = _2218.sample_compare(_2218Smplr, _12550.xy, _12439);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18972 == 3)
                                                        {
                                                            _18977 = _2229.sample_compare(_2229Smplr, _12550.xy, _12439);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18972 == 4)
                                                            {
                                                                _18977 = _2240.sample_compare(_2240Smplr, _12550.xy, _12439);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18977 = _2247.sample_compare(_2247Smplr, _12550.xy, _12439);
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
                                        _12554 = _18956 + _18977;
                                    }
                                    _18994 = _18956 / float(_12480);
                                    break;
                                } while(false);
                                if (_18994 <= 0.0)
                                {
                                    _19121 = _18593;
                                    _19120 = _18590;
                                    break;
                                }
                                bool _12246 = !_12209;
                                bool _12252;
                                if (_12246)
                                {
                                    _12252 = _350._m19 != 0;
                                }
                                else
                                {
                                    _12252 = _12246;
                                }
                                float _19107;
                                if (_12252)
                                {
                                    float _19074;
                                    do
                                    {
                                        float3 _12888 = fast::normalize(float3(dot(_12198, _3980._m4), dot(_12198, _3980._m5), dot(_12198, _3980._m3)));
                                        float2 _12901 = ((_12888.xy / float2(fast::max(_12888.z, 0.100000001490116119384765625))) * _4651) * _4651;
                                        float _12907 = length(_12901) / exp2(_3997.y);
                                        float _13009 = fast::clamp((_12907 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13009 <= 0.0)
                                        {
                                            _19074 = 1.0;
                                            break;
                                        }
                                        float3 _13016 = float3(_18269, 1.0);
                                        float4 _13018 = _1027.sample(_1027Smplr, _13016.xy, uint(rint(_13016.z)), level(_3997.y));
                                        float _13019 = _13018.w;
                                        float _12920 = 1.0 - _13019;
                                        float _12923 = _13009 * _12920;
                                        float _12940 = fast::clamp(ceil(((_12907 * _12923) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                        float3 _12957 = float3((_12901 * _12923) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _12920) / float3(_12940);
                                        float _19069;
                                        float3 _19072;
                                        _19072 = float3(_18269, _13019);
                                        _19069 = 0.0;
                                        int _19068 = 0;
                                        for (;;)
                                        {
                                            bool _12969 = _19068 < int(_12940);
                                            bool _12975;
                                            if (_12969)
                                            {
                                                _12975 = (_19069 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12975 = _12969;
                                            }
                                            if (_12975)
                                            {
                                                float3 _12979 = _19072 + _12957;
                                                float3 _13026 = float3(_12979.xy, 1.0);
                                                _19072 = _12979;
                                                _19069 = fast::max(_19069, _1027.sample(_1027Smplr, _13026.xy, uint(rint(_13026.z)), level(_3997.y)).w - _12979.z);
                                                _19068++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19074 = fast::clamp(1.0 - (_19069 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12259 = _18994 * _19074;
                                    if (_12259 <= 0.0)
                                    {
                                        _19121 = _18593;
                                        _19120 = _18590;
                                        break;
                                    }
                                    _19107 = _12259;
                                }
                                else
                                {
                                    _19107 = _18994;
                                }
                                float3 _13044 = fast::normalize(_12198 + _3985);
                                float _13055 = 1.0 - fast::clamp(dot(_13044, _3985), 0.0, 1.0);
                                float _13058 = _13055 * _13055;
                                _19121 = _18593 + ((_12319 * _18936) * _19107);
                                _19120 = _18590 + (((_12319 * _19107) * (_17916.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10706, fast::max(_10708, _10710)), 0.0, 1.0)) - _17916.xyz) * ((_13058 * _13058) * _13055)))) * ((((_18576.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_13044, _18577)), _18576.w)) * _18936));
                                break;
                            } while(false);
                            _20196 = _19121;
                            _20195 = _19120;
                        }
                        else
                        {
                            _20196 = _18593;
                            _20195 = _18590;
                        }
                    }
                    float3 _18644;
                    do
                    {
                        float4 _13192 = _1444.sample(_1444Smplr, _3980._m7);
                        float3 _13200 = ((_13192.xyz * 2.0) - float3(1.0)) * _350._m15;
                        float _13118 = length(_13200);
                        if (_13118 == 0.0)
                        {
                            _18644 = _18593;
                            break;
                        }
                        float _13144 = _13118 * ((dot(_3980._m3, fast::normalize(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz) * _13200)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13144 == 0.0)
                        {
                            _18644 = _18593;
                            break;
                        }
                        float3 _13160 = (_3980._m0 * 0.0500000007450580596923828125) + float3(float(_350._m11) * 0.0005000000237487256526947021484375);
                        float3 _13215 = floor(_13160);
                        float3 _13218 = _13160 - _13215;
                        float3 _13226 = (_13218 * _13218) * (float3(3.0) - (_13218 * 2.0));
                        float3 _13300 = fract(_13215 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13309 = _13300 + float3(dot(_13300, _13300.yxz + float3(19.1900005340576171875)));
                        float _13311 = _13309.x;
                        float _13313 = _13309.y;
                        float _13316 = _13309.z;
                        float3 _13343 = fract((_13215 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13352 = _13343 + float3(dot(_13343, _13343.yxz + float3(19.1900005340576171875)));
                        float _13354 = _13352.x;
                        float _13356 = _13352.y;
                        float _13359 = _13352.z;
                        float _13240 = _13226.x;
                        float3 _13386 = fract((_13215 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13395 = _13386 + float3(dot(_13386, _13386.yxz + float3(19.1900005340576171875)));
                        float _13397 = _13395.x;
                        float _13399 = _13395.y;
                        float _13402 = _13395.z;
                        float3 _13429 = fract((_13215 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13438 = _13429 + float3(dot(_13429, _13429.yxz + float3(19.1900005340576171875)));
                        float _13440 = _13438.x;
                        float _13442 = _13438.y;
                        float _13445 = _13438.z;
                        float _13258 = _13226.z;
                        float3 _13472 = fract((_13215 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13481 = _13472 + float3(dot(_13472, _13472.yxz + float3(19.1900005340576171875)));
                        float _13483 = _13481.x;
                        float _13485 = _13481.y;
                        float _13488 = _13481.z;
                        float3 _13515 = fract((_13215 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13524 = _13515 + float3(dot(_13515, _13515.yxz + float3(19.1900005340576171875)));
                        float _13526 = _13524.x;
                        float _13528 = _13524.y;
                        float _13531 = _13524.z;
                        float3 _13558 = fract((_13215 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13567 = _13558 + float3(dot(_13558, _13558.yxz + float3(19.1900005340576171875)));
                        float _13569 = _13567.x;
                        float _13571 = _13567.y;
                        float _13574 = _13567.z;
                        float3 _13601 = fract((_13215 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13610 = _13601 + float3(dot(_13601, _13601.yxz + float3(19.1900005340576171875)));
                        float _13612 = _13610.x;
                        float _13614 = _13610.y;
                        float _13617 = _13610.z;
                        float _13295 = mix(mix(mix(dot(_13218, float3(-1.0) + (fract(float3((_13311 + _13313) * _13316, (_13311 + _13316) * _13313, (_13313 + _13316) * _13311)) * 2.0)), dot(_13218 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13354 + _13356) * _13359, (_13354 + _13359) * _13356, (_13356 + _13359) * _13354)) * 2.0)), _13240), mix(dot(_13218 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13397 + _13399) * _13402, (_13397 + _13402) * _13399, (_13399 + _13402) * _13397)) * 2.0)), dot(_13218 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13440 + _13442) * _13445, (_13440 + _13445) * _13442, (_13442 + _13445) * _13440)) * 2.0)), _13240), _13258), mix(mix(dot(_13218 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13483 + _13485) * _13488, (_13483 + _13488) * _13485, (_13485 + _13488) * _13483)) * 2.0)), dot(_13218 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13526 + _13528) * _13531, (_13526 + _13531) * _13528, (_13528 + _13531) * _13526)) * 2.0)), _13240), mix(dot(_13218 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13569 + _13571) * _13574, (_13569 + _13574) * _13571, (_13571 + _13574) * _13569)) * 2.0)), dot(_13218 - float3(1.0), float3(-1.0) + (fract(float3((_13612 + _13614) * _13617, (_13612 + _13617) * _13614, (_13614 + _13617) * _13612)) * 2.0)), _13240), _13258), _13226.y);
                        _18644 = _18593 + fast::max(float3(0.0), ((_11030 + _18593) * _13144) * fast::clamp(powr(1.019999980926513671875 - abs(_13295), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13668 = (_1051._m7 & 112) != int(0u);
                    bool _13672 = (_1051._m7 & 8) != int(0u);
                    bool _13675 = _1051._m13 != 0;
                    float _13814 = 1.0 - fast::clamp(_10585 * 0.001953125, 0.0, 1.0);
                    float3 _18646;
                    float3 _18647;
                    _18647 = _18644;
                    _18646 = _18590;
                    float3 _20209;
                    float3 _20210;
                    float _20365;
                    float _18794;
                    for (int _18645 = 0; _18645 < _350._m27; _18794 = _20365, _18647 = _20210, _18646 = _20209, _18645++)
                    {
                        float3 _13697 = fast::normalize(_350._m2 * float4(_350._m29[_18645]._m0.xyz, 0.0)).xyz;
                        float _13701 = dot(_13697, _18577);
                        float _18762;
                        if ((_13668 || _13672) || _13675)
                        {
                            _18762 = abs(_13701);
                        }
                        else
                        {
                            _18762 = fast::max(0.0, _13701);
                        }
                        if (_18762 <= 0.0)
                        {
                            _20365 = _18794;
                            _20210 = _18647;
                            _20209 = _18646;
                            continue;
                        }
                        float _18828;
                        if (_350._m29[_18645]._m5 > 0.0)
                        {
                            float _13858 = mix(1.0, _1638.sample(_1638Smplr, (((_3980._m0.xy + (_350._m41.xy * (_350._m41.z - _3980._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_18645]._m5 * fast::clamp(1.0 - ((_3980._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                            if (_13858 <= 0.0)
                            {
                                _20365 = _18794;
                                _20210 = _18647;
                                _20209 = _18646;
                                continue;
                            }
                            _18828 = _13858;
                        }
                        else
                        {
                            _18828 = 1.0;
                        }
                        float _18789;
                        do
                        {
                            if (_350._m29[_18645]._m3 == 0)
                            {
                                _18789 = 1.0;
                                break;
                            }
                            float2 _13910 = float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy);
                            bool _18781;
                            float _18790;
                            int _18765 = 0;
                            for (;;)
                            {
                                if (_18765 < _350._m29[_18645]._m3)
                                {
                                    int _13993 = _18765 / 4;
                                    int _13995 = spvSMod(_18765, 4);
                                    float4 _14011 = _350._m29[_18645]._m7[_18765] * float4(_3980._m0 + (_10976 * _350._m29[_18645]._m2[_13993][_13995]), 1.0);
                                    float _14014 = _14011.x * 0.5;
                                    float _14015 = _14014 + 0.5;
                                    float _14018 = _14011.y * 0.5;
                                    float _14019 = 0.5 - _14018;
                                    float _14021 = _14011.z;
                                    float3 _14022 = float3(_14015, _14019, _14021);
                                    float _14038 = _13910.x * 2.0;
                                    float _14039 = fast::min(fast::min(_14015, _14019), fast::min(0.5 - _14014, _14018 + 0.5)) - _14038;
                                    if ((isunordered(_14039, 0.0) || _14039 < 0.0))
                                    {
                                        _18765++;
                                        continue;
                                    }
                                    float _14087 = float(_350._m29[_18645]._m4 + _18765);
                                    int _18766;
                                    float _18767;
                                    _18767 = 0.0;
                                    _18766 = -1;
                                    float _18788;
                                    for (; _18766 <= 1; _18767 = _18788, _18766++)
                                    {
                                        _18788 = _18767;
                                        for (int _18786 = -1; _18786 <= 1; )
                                        {
                                            float4 _14114 = float4(_14022.xy + (float2(float(_18766), float(_18786)) * _13910), _14087, _14021);
                                            _18788 += _1754.sample_compare(_1754Smplr, _14114.xy, uint(rint(_14114.z)), _14021);
                                            _18786++;
                                            continue;
                                        }
                                    }
                                    float _14128 = _18767 * 0.111111111938953399658203125;
                                    int _14059 = _18765 + 1;
                                    bool _14065 = _350._m29[_18645]._m6 > 0.0;
                                    float _18768;
                                    if ((_14059 == _350._m29[_18645]._m3) && _14065)
                                    {
                                        _18768 = mix(1.0, _14128, fast::clamp(_14039 / _350._m29[_18645]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18768 = _14128;
                                    }
                                    float _13935 = _14039 * 10.0;
                                    bool _13937 = _13935 < 1.0;
                                    bool _13944;
                                    if (_13937)
                                    {
                                        _13944 = _14059 < _350._m29[_18645]._m3;
                                    }
                                    else
                                    {
                                        _13944 = _13937;
                                    }
                                    float _18778;
                                    if (_13944)
                                    {
                                        float4 _14153 = _350._m29[_18645]._m7[_14059] * float4(_3980._m0 + (_10976 * _350._m29[_18645]._m2[_14059 / 4][spvSMod(_14059, 4)]), 1.0);
                                        float _14156 = _14153.x * 0.5;
                                        float _14157 = _14156 + 0.5;
                                        float _14160 = _14153.y * 0.5;
                                        float _14161 = 0.5 - _14160;
                                        float _14163 = _14153.z;
                                        float3 _14164 = float3(_14157, _14161, _14163);
                                        float _14181 = fast::min(fast::min(_14157, _14161), fast::min(0.5 - _14156, _14160 + 0.5)) - _14038;
                                        float _18779;
                                        if (_14181 >= 0.0)
                                        {
                                            float _14229 = float(_350._m29[_18645]._m4 + _14059);
                                            int _18773;
                                            float _18774;
                                            _18774 = 0.0;
                                            _18773 = -1;
                                            float _18785;
                                            for (; _18773 <= 1; _18774 = _18785, _18773++)
                                            {
                                                _18785 = _18774;
                                                for (int _18783 = -1; _18783 <= 1; )
                                                {
                                                    float4 _14256 = float4(_14164.xy + (float2(float(_18773), float(_18783)) * _13910), _14229, _14163);
                                                    _18785 += _1754.sample_compare(_1754Smplr, _14256.xy, uint(rint(_14256.z)), _14163);
                                                    _18783++;
                                                    continue;
                                                }
                                            }
                                            float _14270 = _18774 * 0.111111111938953399658203125;
                                            float _18775;
                                            if (((_18765 + 2) == _350._m29[_18645]._m3) && _14065)
                                            {
                                                _18775 = mix(1.0, _14270, fast::clamp(_14181 / _350._m29[_18645]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18775 = _14270;
                                            }
                                            _18779 = mix(_18775, _18768, _13935);
                                        }
                                        else
                                        {
                                            float _18780;
                                            if (_14065)
                                            {
                                                _18780 = mix(1.0, _18768, _13935);
                                            }
                                            else
                                            {
                                                _18780 = _18768;
                                            }
                                            _18779 = _18780;
                                        }
                                        _18778 = _18779;
                                    }
                                    else
                                    {
                                        _18778 = _18768;
                                    }
                                    _18790 = _18778;
                                    _18781 = true;
                                    break;
                                }
                                else
                                {
                                    _18790 = _18794;
                                    _18781 = false;
                                    break;
                                }
                            }
                            if (_18781)
                            {
                                _18789 = _18790;
                                break;
                            }
                            _18789 = 1.0;
                            break;
                        } while(false);
                        float _13743 = _18828 * _18789;
                        if (_13743 <= 0.0)
                        {
                            _20365 = _18789;
                            _20210 = _18647;
                            _20209 = _18646;
                            continue;
                        }
                        bool _13749 = !_13675;
                        bool _13755;
                        if (_13749)
                        {
                            _13755 = _350._m19 != 0;
                        }
                        else
                        {
                            _13755 = _13749;
                        }
                        bool _13761;
                        if (_13755)
                        {
                            _13761 = _4651 != 0.0;
                        }
                        else
                        {
                            _13761 = _13755;
                        }
                        float _18926;
                        if (_13761 && (_13814 > 0.0))
                        {
                            float _18881;
                            do
                            {
                                float3 _14308 = fast::normalize(float3(dot(_13697, _3980._m4), dot(_13697, _3980._m5), dot(_13697, _3980._m3)));
                                float2 _14321 = ((_14308.xy / float2(fast::max(_14308.z, 0.100000001490116119384765625))) * _4651) * _4651;
                                float _14327 = length(_14321) / exp2(_3997.y);
                                float _14429 = fast::clamp((_14327 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14429 <= 0.0)
                                {
                                    _18881 = 1.0;
                                    break;
                                }
                                float3 _14436 = float3(_18269, 1.0);
                                float4 _14438 = _1027.sample(_1027Smplr, _14436.xy, uint(rint(_14436.z)), level(_3997.y));
                                float _14439 = _14438.w;
                                float _14340 = 1.0 - _14439;
                                float _14343 = _14429 * _14340;
                                float _14360 = fast::clamp(ceil(((_14327 * _14343) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                float3 _14377 = float3((_14321 * _14343) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _14340) / float3(_14360);
                                float _18876;
                                float3 _18879;
                                _18879 = float3(_18269, _14439);
                                _18876 = 0.0;
                                int _18875 = 0;
                                for (;;)
                                {
                                    bool _14389 = _18875 < int(_14360);
                                    bool _14395;
                                    if (_14389)
                                    {
                                        _14395 = (_18876 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14395 = _14389;
                                    }
                                    if (_14395)
                                    {
                                        float3 _14399 = _18879 + _14377;
                                        float3 _14446 = float3(_14399.xy, 1.0);
                                        _18879 = _14399;
                                        _18876 = fast::max(_18876, _1027.sample(_1027Smplr, _14446.xy, uint(rint(_14446.z)), level(_3997.y)).w - _14399.z);
                                        _18875++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18881 = fast::clamp(1.0 - (_18876 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13773 = _13743 * mix(1.0, _18881, _13814);
                            if (_13773 <= 0.0)
                            {
                                _20365 = _18789;
                                _20210 = _18647;
                                _20209 = _18646;
                                continue;
                            }
                            _18926 = _13773;
                        }
                        else
                        {
                            _18926 = _13743;
                        }
                        float3 _14469 = (_350._m29[_18645]._m1.xyz * _350._m29[_18645]._m1.w) * _350._m13;
                        float3 _14482 = powr(fast::max(mix(float3(dot(_14469, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14469, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _14497 = fast::normalize(_13697 + _3985);
                        float _14508 = 1.0 - fast::clamp(dot(_14497, _3985), 0.0, 1.0);
                        float _14511 = _14508 * _14508;
                        _20365 = _18789;
                        _20210 = _18647 + ((_14482 * _18762) * _18926);
                        _20209 = _18646 + (((_14482 * _18926) * (_17916.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10706, fast::max(_10708, _10710)), 0.0, 1.0)) - _17916.xyz) * ((_14511 * _14511) * _14508)))) * ((((_18576.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_14497, _18577)), _18576.w)) * _18762));
                    }
                    _18654 = _18646;
                    _18649 = _18647;
                    _18648 = _11030;
                }
                else
                {
                    _18654 = float3(0.0);
                    _18649 = float3(0.0);
                    _18648 = float3(0.0);
                }
                float3 _18663;
                float3 _18664;
                float3 _18665;
                if (_10587 > 0.0)
                {
                    float3 _10625 = float3(_10587);
                    bool _14577;
                    if (_3919)
                    {
                        _14577 = (_1051._m7 & 120) == 0;
                    }
                    else
                    {
                        _14577 = _3919;
                    }
                    float3 _14580 = fast::normalize(_3980._m1);
                    float3 _18651;
                    _18651 = float3(0.0);
                    float3 _20211;
                    for (int _18650 = 0; _18650 < _350._m27; _18651 = _20211, _18650++)
                    {
                        float _14593 = dot(_350._m29[_18650]._m0.xyz, _14580);
                        float _18740;
                        if (_14577)
                        {
                            _18740 = fast::max(0.0, _14593);
                        }
                        else
                        {
                            _18740 = abs(_14593);
                        }
                        if (_18740 <= 0.0)
                        {
                            _20211 = _18651;
                            continue;
                        }
                        float _18742;
                        if (_350._m29[_18650]._m5 > 0.0)
                        {
                            _18742 = mix(1.0, _1638.sample(_1638Smplr, (((_3980._m0.xy + (_350._m41.xy * (_350._m41.z - _3980._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_18650]._m5 * fast::clamp(1.0 - ((_3980._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18742 = 1.0;
                        }
                        float _18755;
                        if (_18742 > 0.0)
                        {
                            float _18745;
                            do
                            {
                                int _14709 = _350._m29[_18650]._m3 - 1;
                                if (_14709 < 0)
                                {
                                    _18745 = 1.0;
                                    break;
                                }
                                float4 _14790 = _350._m29[_18650]._m7[_14709] * float4(_3980._m0 + (_14580 * _350._m29[_18650]._m2[_14709 / 4][spvSMod(_14709, 4)]), 1.0);
                                float _14793 = _14790.x * 0.5;
                                float _14794 = _14793 + 0.5;
                                float _14797 = _14790.y * 0.5;
                                float _14798 = 0.5 - _14797;
                                float _14800 = _14790.z;
                                float _14818 = fast::min(fast::min(_14794, _14798), fast::min(0.5 - _14793, _14797 + 0.5)) - ((float2(1.0) / float2(int3(_1754.get_width(), _1754.get_height(), _1754.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14818, 0.0) || _14818 < 0.0))
                                {
                                    _18745 = 1.0;
                                    break;
                                }
                                float4 _14745 = float4(_14794, _14798, float(_350._m29[_18650]._m4 + _14709), _14800);
                                float _14747 = _1754.sample_compare(_1754Smplr, _14745.xy, uint(rint(_14745.z)), _14800);
                                float _18744;
                                if (_350._m29[_18650]._m6 > 0.0)
                                {
                                    _18744 = mix(1.0, _14747, fast::clamp(_14818 / _350._m29[_18650]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18744 = _14747;
                                }
                                _18745 = _18744;
                                break;
                            } while(false);
                            _18755 = _18742 * _18745;
                        }
                        else
                        {
                            _18755 = _18742;
                        }
                        float3 _14840 = (_350._m29[_18650]._m1.xyz * _350._m29[_18650]._m1.w) * _350._m13;
                        _20211 = _18651 + ((powr(fast::max(mix(float3(dot(_14840, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14840, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18740) * _18755);
                    }
                    _18665 = mix(_18648, _3980._m9, _10625);
                    _18664 = mix(_18649, _3980._m10 + _18651, _10625);
                    _18663 = _18654 * (1.0 - _10587);
                }
                else
                {
                    _18665 = _18648;
                    _18664 = _18649;
                    _18663 = _18654;
                }
                float4 _4465 = out.m_3914;
                float3 _14874 = powr(fast::max((powr(fast::max(_4465.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18665 + _18664, float3(_1051._m18))) + (_18663 * _1051._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3914.x = _14874.x;
                out.m_3914.y = _14874.y;
                out.m_3914.z = _14874.z;
            }
            if ((_1051._m13 & 262144) == 262144)
            {
                float4 _4490 = out.m_3914;
                float3 _4492 = _4490.xyz + (_18295.xyz * _1051._m19);
                out.m_3914.x = _4492.x;
                out.m_3914.y = _4492.y;
                out.m_3914.z = _4492.z;
            }
            float4 _4500 = out.m_3914;
            float4 _18738;
            do
            {
                float _15007 = _350._m6.w * _350._m34;
                float3 _15081 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz)) * _350._m2[3].xyz;
                float3 _15082 = -_15081;
                float _15034 = _15082.z;
                float _15038 = fast::min(_15034, _3980._m0.z);
                float _15042 = fast::max(_15034, _3980._m0.z);
                float _15045 = _15042 - _15038;
                float _18715;
                if (_15045 > 1.0)
                {
                    _18715 = ((fast::min(_15042, _350._m35) - fast::min(_15038, _350._m35)) + (_350._m37 * (exp((-fast::max(fast::max(_15038, _350._m35) - _350._m35, 0.0)) / _350._m37) - exp((-fast::max(fast::max(_15042, _350._m35) - _350._m35, 0.0)) / _350._m37)))) / _15045;
                }
                else
                {
                    _18715 = exp((-fast::max((0.5 * (_15038 + _15042)) - _350._m35, 0.0)) / _350._m37);
                }
                float _15021 = _15007 * smoothstep(_350._m7.x, fast::max(_350._m7.y, _350._m7.x + 1.0), _3990 * mix(_18715, 1.0, _350._m36));
                float _18720;
                do
                {
                    if (_350._m6.w <= 0.0)
                    {
                        _18720 = 0.0;
                        break;
                    }
                    float _18716;
                    do
                    {
                        if (_350._m28.y <= 0.0)
                        {
                            _18716 = 0.0;
                            break;
                        }
                        _18716 = smoothstep(_350._m28.x, fast::max(_350._m28.y, _350._m28.x + 1.0), distance(_15082, _3980._m0));
                        break;
                    } while(false);
                    float _18719;
                    do
                    {
                        if (_350._m7.w <= 0.0)
                        {
                            _18719 = 0.0;
                            break;
                        }
                        float _18718;
                        _18718 = 0.0;
                        for (int _18717 = 0; _18717 < 16; )
                        {
                            float2 _15249 = mix(_15082.xy, _3980._m0.xy, float2((float(_18717) + 0.5) * 0.0625));
                            float2 _15260 = fast::min(_15249 - _350._m8.xy, _350._m8.zw - _15249);
                            _18718 += (1.0 - smoothstep(0.0, _350._m7.w, fast::min(_15260.x, _15260.y)));
                            _18717++;
                            continue;
                        }
                        _18719 = 1.0 - exp(-(((_18718 * 0.375) * distance(_15082.xy, _3980._m0.xy)) / _350._m7.w));
                        break;
                    } while(false);
                    _18720 = _350._m6.w * fast::max(_18716, _18719);
                    break;
                } while(false);
                float _18727;
                if ((_1051._m13 & 16777216) == 16777216)
                {
                    _18727 = 1.0 - smoothstep(_1051._m23, _1051._m24, _3990);
                }
                else
                {
                    _18727 = 1.0;
                }
                if ((_1051._m13 & 67108864) == 67108864)
                {
                    float3 _14916 = mix(_4500.xyz, _350._m6.xyz, float3(_15021));
                    float4 _18167;
                    _18167.x = _14916.x;
                    _18167.y = _14916.y;
                    _18167.z = _14916.z;
                    float3 _15300 = fast::normalize(_3980._m0 + _15081);
                    float4 _15334 = _922.sample(_922Smplr, float3(-_15300.x, _15300.yz));
                    float _15357 = fast::max(dot(_15300, _350._m31.xyz), 0.0);
                    float _15361 = 1.0 - abs(_15300.z);
                    float _18733;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _18733 = 0.0;
                            break;
                        }
                        float3 _15416 = fast::normalize(_15300);
                        float _15418 = _15416.z;
                        float _18732;
                        if (_15418 > 0.0)
                        {
                            _18732 = fast::clamp((fast::max(_350._m35 - _15034, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_15034, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_15418 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18732 = 1.0;
                        }
                        _18733 = (_15007 * (1.0 - smoothstep(0.0, _350._m7.z, _15418))) * mix(_18732, 1.0, _350._m36);
                        break;
                    } while(false);
                    _18738 = float4(mix(_18167.xyz, mix((_15334.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_15357 * _15357) * _15357) * _15357) * _15361) * _15361) + (0.5 * powr(_15357, 64.0)))), _350._m6.xyz, float3(fast::max(_18733, _350._m6.w * _350._m30.w))), float3(_18720)), _4500.w * _18727);
                    break;
                }
                float4 _18739;
                if (_1051._m25 < 0.0)
                {
                    if (_18727 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14957 = mix(_4500.xyz, _350._m6.xyz, float3(_15021));
                    float4 _18189 = _4500;
                    _18189.x = _14957.x;
                    _18189.y = _14957.y;
                    _18189.z = _14957.z;
                    float3 _15501 = fast::normalize(_3980._m0 + _15081);
                    float4 _15535 = _922.sample(_922Smplr, float3(-_15501.x, _15501.yz));
                    float _15558 = fast::max(dot(_15501, _350._m31.xyz), 0.0);
                    float _15562 = 1.0 - abs(_15501.z);
                    float _18729;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _18729 = 0.0;
                            break;
                        }
                        float3 _15617 = fast::normalize(_15501);
                        float _15619 = _15617.z;
                        float _18728;
                        if (_15619 > 0.0)
                        {
                            _18728 = fast::clamp((fast::max(_350._m35 - _15034, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_15034, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_15619 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18728 = 1.0;
                        }
                        _18729 = (_15007 * (1.0 - smoothstep(0.0, _350._m7.z, _15619))) * mix(_18728, 1.0, _350._m36);
                        break;
                    } while(false);
                    float3 _14970 = mix(_18189.xyz, mix((_15535.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_15558 * _15558) * _15558) * _15558) * _15562) * _15562) + (0.5 * powr(_15558, 64.0)))), _350._m6.xyz, float3(fast::max(_18729, _350._m6.w * _350._m30.w))), float3(_18720));
                    float4 _18202 = _18189;
                    _18202.x = _14970.x;
                    _18202.y = _14970.y;
                    _18202.z = _14970.z;
                    _18739 = _18202;
                }
                else
                {
                    _18739 = mix(float4(_1051._m25, _1051._m25, _1051._m25, _1051._m26), _4500, float4(((1.0 - _15021) * (1.0 - _18720)) * _18727));
                }
                _18738 = _18739;
                break;
            } while(false);
            out.m_3914 = _18738;
        }
        if (_350._m26 == 1)
        {
            float3 _19572;
            do
            {
                int3 _15746 = clamp(int3(floor(((_3980._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                int _15773 = (((((_15746.z * int(_350._m5._m3.y)) + _15746.y) * int(_350._m5._m3.x)) + _15746.x) * 2) + 1;
                if (_1370._m0[_15773] < 3)
                {
                    _19572 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1370._m0[_15773] < 6)
                    {
                        _19572 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1370._m0[_15773] < 9)
                        {
                            _19572 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19572 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3914.x = _19572.x;
            out.m_3914.y = _19572.y;
            out.m_3914.z = _19572.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _262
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

struct _329
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _334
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

struct _336
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _329 _m5;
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
    _334 _m29[2];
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

struct _1039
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

struct _1389
{
    int _m0[1];
};

struct _1406
{
    int _m0[1];
};

struct _3005
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3007
{
    int _m0;
    _3005 _m1[1];
};

struct _3037
{
    int _m0;
    _3005 _m1[1];
};

struct _3044
{
    uint4 _m0[4];
    float _m1;
};

constant float _16290 = {};
constant float3 _16299 = {};
constant float4 _16324 = {};
constant float4 _18336 = {};

constant spvUnsafeArray<float2, 16> _2626 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3615 [[color(0)]];
    float m_3576 [[color(1)]];
};

struct main0_in
{
    float3 m_3621_m0 [[user(locn0)]];
    float3 m_3621_m1 [[user(locn1)]];
    float3 m_3621_m2 [[user(locn2)]];
    float3 m_3621_m3 [[user(locn3)]];
    float3 m_3621_m4 [[user(locn4)]];
    float3 m_3621_m5 [[user(locn5)]];
    float2 m_3621_m6 [[user(locn6)]];
    float3 m_3621_m7 [[user(locn7)]];
    float4 m_3621_m8 [[user(locn8)]];
    float3 m_3621_m9 [[user(locn9)]];
    float3 m_3621_m10 [[user(locn10)]];
    float m_3621_m11 [[user(locn11)]];
    float m_3579 [[user(locn12), flat]];
    float m_3456 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _336& _338 [[buffer(0)]], constant _3044& _3046 [[buffer(1)]], constant _1039& _1041 [[buffer(2)]], const device _3007& _3009 [[buffer(3)]], const device _3037& _3039 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1016 [[texture(0)]], depth2d<float> _2359 [[texture(1)]], depth2d<float> _2370 [[texture(2)]], depth2d<float> _2381 [[texture(3)]], depth2d<float> _2392 [[texture(4)]], depth2d<float> _2403 [[texture(5)]], depth2d<float> _2410 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _911 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1929 [[texture(12)]], texture2d<float> _1814 [[texture(13)]], texture2d<float> _1542 [[texture(14)]], sampler _1016Smplr [[sampler(0)]], sampler _2359Smplr [[sampler(1)]], sampler _2370Smplr [[sampler(2)]], sampler _2381Smplr [[sampler(3)]], sampler _2392Smplr [[sampler(4)]], sampler _2403Smplr [[sampler(5)]], sampler _2410Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _911Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1929Smplr [[sampler(12)]], sampler _1814Smplr [[sampler(13)]], sampler _1542Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _262 _3621 = {};
    _3621._m0 = in.m_3621_m0;
    _3621._m1 = in.m_3621_m1;
    _3621._m2 = in.m_3621_m2;
    _3621._m3 = in.m_3621_m3;
    _3621._m4 = in.m_3621_m4;
    _3621._m5 = in.m_3621_m5;
    _3621._m6 = in.m_3621_m6;
    _3621._m7 = in.m_3621_m7;
    _3621._m8 = in.m_3621_m8;
    _3621._m9 = in.m_3621_m9;
    _3621._m10 = in.m_3621_m10;
    _3621._m11 = in.m_3621_m11;
    do
    {
        out.m_3576 = gl_FragCoord.z;
        bool _3581 = in.m_3579 > 0.0;
        bool _3590;
        if (_3581)
        {
            _3590 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3579;
        }
        else
        {
            _3590 = _3581;
        }
        if (_3590)
        {
            discard_fragment();
        }
        bool _3595 = in.m_3579 < 0.0;
        bool _3605;
        if (_3595)
        {
            _3605 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3579);
        }
        else
        {
            _3605 = _3595;
        }
        if (_3605)
        {
            discard_fragment();
        }
        if (_338._m25 != 0)
        {
            out.m_3615 = float4(1.0);
            break;
        }
        float3 _3626 = fast::normalize(-_3621._m2);
        float _3631 = length(_3621._m2);
        bool _3641 = _1041._m14 == 0;
        if (_3641)
        {
            float3 _4112 = float3(_3621._m6, 0.0);
            float4 _4113 = _1016.sample(_1016Smplr, _4112.xy, uint(rint(_4112.z)));
            if ((_1041._m7 & 1024) == 1024)
            {
                if (_4113.w < _1041._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17121;
            do
            {
                if (int3(_1016.get_width(), _1016.get_height(), _1016.get_array_size()).z < 4)
                {
                    _17121 = float4(0.0);
                    break;
                }
                float3 _4130 = float3(_3621._m6, 3.0);
                _17121 = _1016.sample(_1016Smplr, _4130.xy, uint(rint(_4130.z)));
                break;
            } while(false);
            float3 _3676 = _4113.xyz * (1.0 - _17121.w);
            _4113.x = _3676.x;
            _4113.y = _3676.y;
            _4113.z = _3676.z;
            float3 _3695 = _4113.xyz + ((_1041._m34[0] * _17121.x).xyz * _17121.w);
            float4 _15648 = _4113;
            _15648.x = _3695.x;
            _15648.y = _3695.y;
            _15648.z = _3695.z;
            float3 _3714 = _15648.xyz + ((_1041._m34[1] * _17121.y).xyz * _17121.w);
            float4 _15656 = _15648;
            _15656.x = _3714.x;
            _15656.y = _3714.y;
            _15656.z = _3714.z;
            float3 _3733 = _15656.xyz + ((_1041._m34[2] * _17121.z).xyz * _17121.w);
            float4 _15664 = _15656;
            _15664.x = _3733.x;
            _15664.y = _3733.y;
            _15664.z = _3733.z;
            float4 _17126;
            if (_338._m26 == 2)
            {
                float3 _17124;
                do
                {
                    int3 _4193 = clamp(int3(floor(((_3621._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4220 = (((((_4193.z * int(_338._m5._m3.y)) + _4193.y) * int(_338._m5._m3.x)) + _4193.x) * 2) + 1;
                    if (_1391._m0[_4220] < 3)
                    {
                        _17124 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4220] < 6)
                        {
                            _17124 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4220] < 9)
                            {
                                _17124 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17124 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4142 = _17124 * (0.5 + dot(_15664.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15673 = _15664;
                _15673.x = _4142.x;
                _15673.y = _4142.y;
                _15673.z = _4142.z;
                _17126 = _15673;
            }
            else
            {
                _17126 = _15664;
            }
            out.m_3615 = _17126 * _3621._m8;
            float _4262 = fast::clamp((_3631 - _338._m17) * 0.0078125, 0.0, 1.0);
            float3 _17264;
            float3 _17265;
            float3 _17270;
            float4 _17285;
            float3 _17289;
            if (_4262 < 1.0)
            {
                float4 _17192;
                float3 _17193;
                if ((_1041._m14 & 131072) == 131072)
                {
                    _17193 = fast::normalize(_3621._m3);
                    _17192 = float4(_17126.xyz, powr(1.0 + _1041._m11, 4.0));
                }
                else
                {
                    float3 _4394 = float3(_3621._m6, 1.0);
                    float3 _4405 = float3(_1041._m9, _1041._m9, 1.0);
                    float3 _4430 = float3(_3621._m6, 2.0);
                    float4 _4431 = _1016.sample(_1016Smplr, _4430.xy, uint(rint(_4430.z)));
                    float3 _4436 = _4431.xyz * _1041._m10;
                    float4 _15679;
                    _15679.x = _4436.x;
                    _15679.y = _4436.y;
                    _15679.z = _4436.z;
                    float2 _4463;
                    _4463.x = _1016.calculate_clamped_lod(_1016Smplr, _3621._m6);
                    _4463.y = _1016.calculate_unclamped_lod(_1016Smplr, _3621._m6);
                    float _4485 = powr(1.0 + (_1041._m11 * _4431.w), 4.0);
                    _17193 = fast::normalize(float3x3(_3621._m4, _3621._m5, _3621._m3) * (((_1016.sample(_1016Smplr, _4394.xy, uint(rint(_4394.z))).xyz * 2.0) - float3(1.0)) * _4405));
                    _17192 = float4(_15679.xyz * powr((_4485 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4485 * fast::min(1.0 / (1.0 + (_4485 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4394.xy, uint(rint(_4394.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4405), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4485 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4394.xy, uint(rint(_4394.z)), level(fast::max(1.0, _4463.x))).xyz * 2.0) - float3(1.0)) * _4405), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4556 = powr(fast::max(_17192.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15694 = _17192;
                _15694.x = _4556.x;
                _15694.y = _4556.y;
                _15694.z = _4556.z;
                float _4564 = fract(sin(dot(_3621._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4274 = sin(_4564);
                float _4276 = cos(_4564);
                float3 _4679 = fast::normalize(_3621._m1);
                float _4700 = 0.5 * _4679.z;
                float4 _4738 = _1480.sample(_1480Smplr, _3621._m7);
                float4 _4745 = _1480.sample(_1480Smplr, _3621._m7);
                float _4710 = fast::max(0.25, _4738.y) * (1.0 - (_4745.x * _338._m16));
                float3 _17195;
                _17195 = float3(0.0);
                for (int _17194 = 0; _17194 < _338._m27; )
                {
                    float3 _4798 = (_338._m29[_17194]._m1.xyz * _338._m29[_17194]._m1.w) * _338._m13;
                    _17195 += (powr(fast::max(mix(float3(dot(_4798, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4798, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17194]._m0.z, 0.0));
                    _17194++;
                    continue;
                }
                float3 _4733 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _4679, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _4710, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4700)) + (((_17195 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4710), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4700));
                float3 _17207;
                float3 _17210;
                if (_338._m23 == 0)
                {
                    int3 _4839 = clamp(int3(floor(((_3621._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4860 = ((((_4839.z * int(_338._m5._m3.y)) + _4839.y) * int(_338._m5._m3.x)) + _4839.x) * 2;
                    int _4866 = _4860 + 1;
                    float3 _17208;
                    float3 _17211;
                    _17211 = float3(0.0);
                    _17208 = float3(0.0);
                    float3 _17876;
                    float3 _17877;
                    for (int _17196 = 0; _17196 < _1391._m0[_4866]; _17211 = _17877, _17208 = _17876, _17196++)
                    {
                        int _4609 = _1391._m0[_4860] + _17196;
                        do
                        {
                            float3 _4903 = _3009._m1[_1408._m0[_4609]]._m0.xyz - _3621._m0;
                            float _4912 = fast::clamp(1.0 - (length(_4903) / _3009._m1[_1408._m0[_4609]]._m0.w), 0.0, 1.0);
                            if (_4912 <= 0.0)
                            {
                                _17877 = _17211;
                                _17876 = _17208;
                                break;
                            }
                            float3 _4926 = fast::normalize(_338._m2 * float4(_4903, 0.0)).xyz;
                            float _4941 = dot(_4926, _17193);
                            float _17724;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17724 = abs(_4941);
                            }
                            else
                            {
                                _17724 = fast::max(0.0, _4941);
                            }
                            if ((_4912 * _17724) <= 0.0)
                            {
                                _17877 = _17211;
                                _17876 = _17208;
                                break;
                            }
                            float3 _5013 = (_3009._m1[_1408._m0[_4609]]._m1.xyz * _3009._m1[_1408._m0[_4609]]._m1.w) * _338._m13;
                            float3 _5026 = powr(fast::max(mix(float3(dot(_5013, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5013, float3(_338._m14)) * _4912, float3(0.0)), float3(2.2000000476837158203125));
                            float _17782;
                            do
                            {
                                if (_3009._m1[_1408._m0[_4609]]._m2.x < 0.0)
                                {
                                    _17782 = 1.0;
                                    break;
                                }
                                float2 _5089 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5096 = _3009._m1[_1408._m0[_4609]]._m2 / _5089;
                                float3 _5106 = _3621._m0 - _3009._m1[_1408._m0[_4609]]._m0.xyz;
                                float _5118 = ((_3009._m1[_1408._m0[_4609]]._m0.w * 3.0) * (length(_5106) / _3009._m1[_1408._m0[_4609]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5140 = (_3621._m0 + ((_3621._m1 * _5118) * (1.0 - fast::max(dot(_3621._m1, fast::normalize(-_5106)), 0.0)))) - _3009._m1[_1408._m0[_4609]]._m0.xyz;
                                float _5146 = length(_5140) / _3009._m1[_1408._m0[_4609]]._m0.w;
                                float3 _5277 = abs(_5140);
                                float _5279 = _5277.x;
                                float _5281 = _5277.y;
                                bool _5282 = _5279 >= _5281;
                                bool _5290;
                                if (_5282)
                                {
                                    _5290 = _5279 >= _5277.z;
                                }
                                else
                                {
                                    _5290 = _5282;
                                }
                                int _17727;
                                if (_5290)
                                {
                                    _17727 = (_5140.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5316 = _5281 >= _5279;
                                    bool _5324;
                                    if (_5316)
                                    {
                                        _5324 = _5281 >= _5277.z;
                                    }
                                    else
                                    {
                                        _5324 = _5316;
                                    }
                                    int _17729;
                                    if (_5324)
                                    {
                                        _17729 = (_5140.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17729 = (_5140.z > 0.0) ? 4 : 5;
                                    }
                                    _17727 = _17729;
                                }
                                float3 _17732;
                                float3 _17737;
                                if (_17727 == 0)
                                {
                                    _17737 = float3(0.0, -1.0, 0.0);
                                    _17732 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17733;
                                    float3 _17738;
                                    if (_17727 == 1)
                                    {
                                        _17738 = float3(0.0, -1.0, 0.0);
                                        _17733 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17734;
                                        float3 _17739;
                                        if (_17727 == 2)
                                        {
                                            _17739 = float3(0.0, 0.0, 1.0);
                                            _17734 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5388 = _17727 == 3;
                                            float3 _17735;
                                            if (_5388)
                                            {
                                                _17735 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17735 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17727 == 4));
                                            }
                                            _17739 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5388));
                                            _17734 = _17735;
                                        }
                                        _17738 = _17739;
                                        _17733 = _17734;
                                    }
                                    _17737 = _17738;
                                    _17732 = _17733;
                                }
                                float2 _5158 = float2(0.5) / _5089;
                                float2 _5161 = _5096 + _5158;
                                float2 _5167 = (_5096 + float2(0.03125)) - _5158;
                                float _5174 = _4912 * fast::clamp(1.0 - (_3631 * 0.00048828125), 0.0, 1.0);
                                int _17742;
                                if (_5174 > 0.300000011920928955078125)
                                {
                                    _17742 = 1;
                                }
                                else
                                {
                                    _17742 = (_5174 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5187 = max(1, (_338._m18 / _17742));
                                float _17744;
                                _17744 = 0.0;
                                float _5261;
                                for (int _17743 = 0; _17743 < _5187; _17744 = _5261, _17743++)
                                {
                                    float3 _5233 = _5140 + (((_17732 * ((_4276 * _2626[_17743].x) - (_4274 * _2626[_17743].y))) - (_17737 * ((_4274 * _2626[_17743].x) + (_4276 * _2626[_17743].y)))) * _5118);
                                    float3 _5405 = abs(_5233);
                                    float _5407 = _5405.x;
                                    float _5409 = _5405.y;
                                    bool _5410 = _5407 >= _5409;
                                    bool _5418;
                                    if (_5410)
                                    {
                                        _5418 = _5407 >= _5405.z;
                                    }
                                    else
                                    {
                                        _5418 = _5410;
                                    }
                                    float _17745;
                                    float _17750;
                                    float _17755;
                                    int _17760;
                                    if (_5418)
                                    {
                                        bool _5424 = _5233.x > 0.0;
                                        float _17746;
                                        if (_5424)
                                        {
                                            _17746 = -_5233.z;
                                        }
                                        else
                                        {
                                            _17746 = _5233.z;
                                        }
                                        _17760 = _5424 ? 0 : 1;
                                        _17755 = _5407;
                                        _17750 = -_5233.y;
                                        _17745 = _17746;
                                    }
                                    else
                                    {
                                        bool _5444 = _5409 >= _5407;
                                        bool _5452;
                                        if (_5444)
                                        {
                                            _5452 = _5409 >= _5405.z;
                                        }
                                        else
                                        {
                                            _5452 = _5444;
                                        }
                                        float _17747;
                                        float _17752;
                                        float _17757;
                                        int _17762;
                                        if (_5452)
                                        {
                                            bool _5458 = _5233.y > 0.0;
                                            float _17753;
                                            if (_5458)
                                            {
                                                _17753 = _5233.z;
                                            }
                                            else
                                            {
                                                _17753 = -_5233.z;
                                            }
                                            _17762 = _5458 ? 2 : 3;
                                            _17757 = _5409;
                                            _17752 = _17753;
                                            _17747 = _5233.x;
                                        }
                                        else
                                        {
                                            bool _5476 = _5233.z > 0.0;
                                            float _17749;
                                            if (_5476)
                                            {
                                                _17749 = _5233.x;
                                            }
                                            else
                                            {
                                                _17749 = -_5233.x;
                                            }
                                            _17762 = _5476 ? 4 : 5;
                                            _17757 = _5405.z;
                                            _17752 = -_5233.y;
                                            _17747 = _17749;
                                        }
                                        _17760 = _17762;
                                        _17755 = _17757;
                                        _17750 = _17752;
                                        _17745 = _17747;
                                    }
                                    float2 _5501 = (float2(_17745, _17750) / float2(2.0 * _17755)) + float2(0.5);
                                    _5501.y = 1.0 - _5501.y;
                                    float3 _5257 = float3(fast::clamp(_5096 + (_5501 * float2(0.03125)), _5161, _5167), _5146);
                                    float _17765;
                                    do
                                    {
                                        if (_17760 == 0)
                                        {
                                            _17765 = _2359.sample_compare(_2359Smplr, _5257.xy, _5146);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17760 == 1)
                                            {
                                                _17765 = _2370.sample_compare(_2370Smplr, _5257.xy, _5146);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17760 == 2)
                                                {
                                                    _17765 = _2381.sample_compare(_2381Smplr, _5257.xy, _5146);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17760 == 3)
                                                    {
                                                        _17765 = _2392.sample_compare(_2392Smplr, _5257.xy, _5146);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17760 == 4)
                                                        {
                                                            _17765 = _2403.sample_compare(_2403Smplr, _5257.xy, _5146);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17765 = _2410.sample_compare(_2410Smplr, _5257.xy, _5146);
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
                                    _5261 = _17744 + _17765;
                                }
                                _17782 = _17744 / float(_5187);
                                break;
                            } while(false);
                            if (_17782 <= 0.0)
                            {
                                _17877 = _17211;
                                _17876 = _17208;
                                break;
                            }
                            _17877 = _17211 + ((_5026 * _17724) * _17782);
                            _17876 = _17208 + (((_5026 * _17782) * _15694.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4926 + _3626), _17193)), _17192.w));
                            break;
                        } while(false);
                    }
                    _17210 = _17211;
                    _17207 = _17208;
                }
                else
                {
                    _17210 = float3(0.0);
                    _17207 = float3(0.0);
                }
                float3 _17206;
                float3 _17209;
                _17209 = _17210;
                _17206 = _17207;
                spvUnsafeArray<uint4, 4> _4577;
                float3 _18069;
                float3 _18070;
                for (int _17197 = 0; _17197 < _3039._m0; _17209 = _18070, _17206 = _18069, _17197++)
                {
                    _4577[0] = _3046._m0[0u];
                    _4577[1] = _3046._m0[1u];
                    _4577[2] = _3046._m0[2u];
                    _4577[3] = _3046._m0[3u];
                    if ((_4577[_17197 >> 7][(_17197 >> 5) & 3] & (1u << uint(_17197 & 31))) != 0u)
                    {
                        float3 _17696;
                        float3 _17697;
                        do
                        {
                            float3 _5627 = _3039._m1[_17197]._m0.xyz - _3621._m0;
                            float _5636 = fast::clamp(1.0 - (length(_5627) / _3039._m1[_17197]._m0.w), 0.0, 1.0);
                            if (_5636 <= 0.0)
                            {
                                _17697 = _17209;
                                _17696 = _17206;
                                break;
                            }
                            float3 _5650 = fast::normalize(_338._m2 * float4(_5627, 0.0)).xyz;
                            float _5665 = dot(_5650, _17193);
                            float _17544;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17544 = abs(_5665);
                            }
                            else
                            {
                                _17544 = fast::max(0.0, _5665);
                            }
                            if ((_5636 * _17544) <= 0.0)
                            {
                                _17697 = _17209;
                                _17696 = _17206;
                                break;
                            }
                            float3 _5737 = (_3039._m1[_17197]._m1.xyz * _3039._m1[_17197]._m1.w) * _338._m13;
                            float3 _5750 = powr(fast::max(mix(float3(dot(_5737, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5737, float3(_338._m14)) * _5636, float3(0.0)), float3(2.2000000476837158203125));
                            float _17602;
                            do
                            {
                                if (_3039._m1[_17197]._m2.x < 0.0)
                                {
                                    _17602 = 1.0;
                                    break;
                                }
                                float2 _5813 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5820 = _3039._m1[_17197]._m2 / _5813;
                                float3 _5830 = _3621._m0 - _3039._m1[_17197]._m0.xyz;
                                float _5842 = ((_3039._m1[_17197]._m0.w * 3.0) * (length(_5830) / _3039._m1[_17197]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5864 = (_3621._m0 + ((_3621._m1 * _5842) * (1.0 - fast::max(dot(_3621._m1, fast::normalize(-_5830)), 0.0)))) - _3039._m1[_17197]._m0.xyz;
                                float _5870 = length(_5864) / _3039._m1[_17197]._m0.w;
                                float3 _6001 = abs(_5864);
                                float _6003 = _6001.x;
                                float _6005 = _6001.y;
                                bool _6006 = _6003 >= _6005;
                                bool _6014;
                                if (_6006)
                                {
                                    _6014 = _6003 >= _6001.z;
                                }
                                else
                                {
                                    _6014 = _6006;
                                }
                                int _17547;
                                if (_6014)
                                {
                                    _17547 = (_5864.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6040 = _6005 >= _6003;
                                    bool _6048;
                                    if (_6040)
                                    {
                                        _6048 = _6005 >= _6001.z;
                                    }
                                    else
                                    {
                                        _6048 = _6040;
                                    }
                                    int _17549;
                                    if (_6048)
                                    {
                                        _17549 = (_5864.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17549 = (_5864.z > 0.0) ? 4 : 5;
                                    }
                                    _17547 = _17549;
                                }
                                float3 _17552;
                                float3 _17557;
                                if (_17547 == 0)
                                {
                                    _17557 = float3(0.0, -1.0, 0.0);
                                    _17552 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17553;
                                    float3 _17558;
                                    if (_17547 == 1)
                                    {
                                        _17558 = float3(0.0, -1.0, 0.0);
                                        _17553 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17554;
                                        float3 _17559;
                                        if (_17547 == 2)
                                        {
                                            _17559 = float3(0.0, 0.0, 1.0);
                                            _17554 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6112 = _17547 == 3;
                                            float3 _17555;
                                            if (_6112)
                                            {
                                                _17555 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17555 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17547 == 4));
                                            }
                                            _17559 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6112));
                                            _17554 = _17555;
                                        }
                                        _17558 = _17559;
                                        _17553 = _17554;
                                    }
                                    _17557 = _17558;
                                    _17552 = _17553;
                                }
                                float2 _5882 = float2(0.5) / _5813;
                                float2 _5885 = _5820 + _5882;
                                float2 _5891 = (_5820 + float2(0.03125)) - _5882;
                                float _5898 = _5636 * fast::clamp(1.0 - (_3631 * 0.00048828125), 0.0, 1.0);
                                int _17562;
                                if (_5898 > 0.300000011920928955078125)
                                {
                                    _17562 = 1;
                                }
                                else
                                {
                                    _17562 = (_5898 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5911 = max(1, (_338._m18 / _17562));
                                float _17564;
                                _17564 = 0.0;
                                float _5985;
                                for (int _17563 = 0; _17563 < _5911; _17564 = _5985, _17563++)
                                {
                                    float3 _5957 = _5864 + (((_17552 * ((_4276 * _2626[_17563].x) - (_4274 * _2626[_17563].y))) - (_17557 * ((_4274 * _2626[_17563].x) + (_4276 * _2626[_17563].y)))) * _5842);
                                    float3 _6129 = abs(_5957);
                                    float _6131 = _6129.x;
                                    float _6133 = _6129.y;
                                    bool _6134 = _6131 >= _6133;
                                    bool _6142;
                                    if (_6134)
                                    {
                                        _6142 = _6131 >= _6129.z;
                                    }
                                    else
                                    {
                                        _6142 = _6134;
                                    }
                                    float _17565;
                                    float _17570;
                                    float _17575;
                                    int _17580;
                                    if (_6142)
                                    {
                                        bool _6148 = _5957.x > 0.0;
                                        float _17566;
                                        if (_6148)
                                        {
                                            _17566 = -_5957.z;
                                        }
                                        else
                                        {
                                            _17566 = _5957.z;
                                        }
                                        _17580 = _6148 ? 0 : 1;
                                        _17575 = _6131;
                                        _17570 = -_5957.y;
                                        _17565 = _17566;
                                    }
                                    else
                                    {
                                        bool _6168 = _6133 >= _6131;
                                        bool _6176;
                                        if (_6168)
                                        {
                                            _6176 = _6133 >= _6129.z;
                                        }
                                        else
                                        {
                                            _6176 = _6168;
                                        }
                                        float _17567;
                                        float _17572;
                                        float _17577;
                                        int _17582;
                                        if (_6176)
                                        {
                                            bool _6182 = _5957.y > 0.0;
                                            float _17573;
                                            if (_6182)
                                            {
                                                _17573 = _5957.z;
                                            }
                                            else
                                            {
                                                _17573 = -_5957.z;
                                            }
                                            _17582 = _6182 ? 2 : 3;
                                            _17577 = _6133;
                                            _17572 = _17573;
                                            _17567 = _5957.x;
                                        }
                                        else
                                        {
                                            bool _6200 = _5957.z > 0.0;
                                            float _17569;
                                            if (_6200)
                                            {
                                                _17569 = _5957.x;
                                            }
                                            else
                                            {
                                                _17569 = -_5957.x;
                                            }
                                            _17582 = _6200 ? 4 : 5;
                                            _17577 = _6129.z;
                                            _17572 = -_5957.y;
                                            _17567 = _17569;
                                        }
                                        _17580 = _17582;
                                        _17575 = _17577;
                                        _17570 = _17572;
                                        _17565 = _17567;
                                    }
                                    float2 _6225 = (float2(_17565, _17570) / float2(2.0 * _17575)) + float2(0.5);
                                    _6225.y = 1.0 - _6225.y;
                                    float3 _5981 = float3(fast::clamp(_5820 + (_6225 * float2(0.03125)), _5885, _5891), _5870);
                                    float _17585;
                                    do
                                    {
                                        if (_17580 == 0)
                                        {
                                            _17585 = _2359.sample_compare(_2359Smplr, _5981.xy, _5870);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17580 == 1)
                                            {
                                                _17585 = _2370.sample_compare(_2370Smplr, _5981.xy, _5870);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17580 == 2)
                                                {
                                                    _17585 = _2381.sample_compare(_2381Smplr, _5981.xy, _5870);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17580 == 3)
                                                    {
                                                        _17585 = _2392.sample_compare(_2392Smplr, _5981.xy, _5870);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17580 == 4)
                                                        {
                                                            _17585 = _2403.sample_compare(_2403Smplr, _5981.xy, _5870);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17585 = _2410.sample_compare(_2410Smplr, _5981.xy, _5870);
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
                                    _5985 = _17564 + _17585;
                                }
                                _17602 = _17564 / float(_5911);
                                break;
                            } while(false);
                            if (_17602 <= 0.0)
                            {
                                _17697 = _17209;
                                _17696 = _17206;
                                break;
                            }
                            _17697 = _17209 + ((_5750 * _17544) * _17602);
                            _17696 = _17206 + (((_5750 * _17602) * _15694.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5650 + _3626), _17193)), _17192.w));
                            break;
                        } while(false);
                        _18070 = _17697;
                        _18069 = _17696;
                    }
                    else
                    {
                        _18070 = _17209;
                        _18069 = _17206;
                    }
                }
                float3 _17260;
                do
                {
                    float4 _6401 = _1465.sample(_1465Smplr, _3621._m7);
                    float3 _6409 = ((_6401.xyz * 2.0) - float3(1.0)) * _338._m15;
                    float _6327 = length(_6409);
                    if (_6327 == 0.0)
                    {
                        _17260 = _17209;
                        break;
                    }
                    float _6353 = _6327 * ((dot(_3621._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _6409)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6353 == 0.0)
                    {
                        _17260 = _17209;
                        break;
                    }
                    float3 _6369 = (_3621._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                    float3 _6424 = floor(_6369);
                    float3 _6427 = _6369 - _6424;
                    float3 _6435 = (_6427 * _6427) * (float3(3.0) - (_6427 * 2.0));
                    float3 _6509 = fract(_6424 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6518 = _6509 + float3(dot(_6509, _6509.yxz + float3(19.1900005340576171875)));
                    float _6520 = _6518.x;
                    float _6522 = _6518.y;
                    float _6525 = _6518.z;
                    float3 _6552 = fract((_6424 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6561 = _6552 + float3(dot(_6552, _6552.yxz + float3(19.1900005340576171875)));
                    float _6563 = _6561.x;
                    float _6565 = _6561.y;
                    float _6568 = _6561.z;
                    float _6449 = _6435.x;
                    float3 _6595 = fract((_6424 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6604 = _6595 + float3(dot(_6595, _6595.yxz + float3(19.1900005340576171875)));
                    float _6606 = _6604.x;
                    float _6608 = _6604.y;
                    float _6611 = _6604.z;
                    float3 _6638 = fract((_6424 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6647 = _6638 + float3(dot(_6638, _6638.yxz + float3(19.1900005340576171875)));
                    float _6649 = _6647.x;
                    float _6651 = _6647.y;
                    float _6654 = _6647.z;
                    float _6467 = _6435.z;
                    float3 _6681 = fract((_6424 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6690 = _6681 + float3(dot(_6681, _6681.yxz + float3(19.1900005340576171875)));
                    float _6692 = _6690.x;
                    float _6694 = _6690.y;
                    float _6697 = _6690.z;
                    float3 _6724 = fract((_6424 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6733 = _6724 + float3(dot(_6724, _6724.yxz + float3(19.1900005340576171875)));
                    float _6735 = _6733.x;
                    float _6737 = _6733.y;
                    float _6740 = _6733.z;
                    float3 _6767 = fract((_6424 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6776 = _6767 + float3(dot(_6767, _6767.yxz + float3(19.1900005340576171875)));
                    float _6778 = _6776.x;
                    float _6780 = _6776.y;
                    float _6783 = _6776.z;
                    float3 _6810 = fract((_6424 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6819 = _6810 + float3(dot(_6810, _6810.yxz + float3(19.1900005340576171875)));
                    float _6821 = _6819.x;
                    float _6823 = _6819.y;
                    float _6826 = _6819.z;
                    float _6504 = mix(mix(mix(dot(_6427, float3(-1.0) + (fract(float3((_6520 + _6522) * _6525, (_6520 + _6525) * _6522, (_6522 + _6525) * _6520)) * 2.0)), dot(_6427 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6563 + _6565) * _6568, (_6563 + _6568) * _6565, (_6565 + _6568) * _6563)) * 2.0)), _6449), mix(dot(_6427 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6606 + _6608) * _6611, (_6606 + _6611) * _6608, (_6608 + _6611) * _6606)) * 2.0)), dot(_6427 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6649 + _6651) * _6654, (_6649 + _6654) * _6651, (_6651 + _6654) * _6649)) * 2.0)), _6449), _6467), mix(mix(dot(_6427 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6692 + _6694) * _6697, (_6692 + _6697) * _6694, (_6694 + _6697) * _6692)) * 2.0)), dot(_6427 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6735 + _6737) * _6740, (_6735 + _6740) * _6737, (_6737 + _6740) * _6735)) * 2.0)), _6449), mix(dot(_6427 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6778 + _6780) * _6783, (_6778 + _6783) * _6780, (_6780 + _6783) * _6778)) * 2.0)), dot(_6427 - float3(1.0), float3(-1.0) + (fract(float3((_6821 + _6823) * _6826, (_6821 + _6826) * _6823, (_6823 + _6826) * _6821)) * 2.0)), _6449), _6467), _6435.y);
                    _17260 = _17209 + fast::max(float3(0.0), ((_4733 + _17209) * _6353) * fast::clamp(powr(1.019999980926513671875 - abs(_6504), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6871 = (_1041._m7 & 112) != int(0u);
                bool _6875 = (_1041._m7 & 8) != int(0u);
                bool _6878 = _1041._m14 != 0;
                float3 _17262;
                float3 _17263;
                _17263 = _17260;
                _17262 = _17206;
                float3 _18083;
                float3 _18084;
                float _18229;
                float _17459;
                for (int _17261 = 0; _17261 < _338._m27; _17459 = _18229, _17263 = _18084, _17262 = _18083, _17261++)
                {
                    float3 _6898 = fast::normalize(_338._m2 * float4(_338._m29[_17261]._m0.xyz, 0.0)).xyz;
                    float _6902 = dot(_6898, _17193);
                    float _17427;
                    if ((_6871 || _6875) || _6878)
                    {
                        _17427 = abs(_6902);
                    }
                    else
                    {
                        _17427 = fast::max(0.0, _6902);
                    }
                    if (_17427 <= 0.0)
                    {
                        _18229 = _17459;
                        _18084 = _17263;
                        _18083 = _17262;
                        continue;
                    }
                    float _17473;
                    if (_338._m29[_17261]._m5 > 0.0)
                    {
                        float _7017 = mix(1.0, _1814.sample(_1814Smplr, (((_3621._m0.xy + (_338._m41.xy * (_338._m41.z - _3621._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17261]._m5 * fast::clamp(1.0 - ((_3621._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        if (_7017 <= 0.0)
                        {
                            _18229 = _17459;
                            _18084 = _17263;
                            _18083 = _17262;
                            continue;
                        }
                        _17473 = _7017;
                    }
                    else
                    {
                        _17473 = 1.0;
                    }
                    float _17454;
                    do
                    {
                        if (_338._m29[_17261]._m3 == 0)
                        {
                            _17454 = 1.0;
                            break;
                        }
                        float2 _7069 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                        bool _17446;
                        float _17455;
                        int _17430 = 0;
                        for (;;)
                        {
                            if (_17430 < _338._m29[_17261]._m3)
                            {
                                int _7152 = _17430 / 4;
                                int _7154 = spvSMod(_17430, 4);
                                float4 _7170 = _338._m29[_17261]._m7[_17430] * float4(_3621._m0 + (_4679 * _338._m29[_17261]._m2[_7152][_7154]), 1.0);
                                float _7173 = _7170.x * 0.5;
                                float _7174 = _7173 + 0.5;
                                float _7177 = _7170.y * 0.5;
                                float _7178 = 0.5 - _7177;
                                float _7180 = _7170.z;
                                float3 _7181 = float3(_7174, _7178, _7180);
                                float _7197 = _7069.x * 2.0;
                                float _7198 = fast::min(fast::min(_7174, _7178), fast::min(0.5 - _7173, _7177 + 0.5)) - _7197;
                                if ((isunordered(_7198, 0.0) || _7198 < 0.0))
                                {
                                    _17430++;
                                    continue;
                                }
                                float _7246 = float(_338._m29[_17261]._m4 + _17430);
                                int _17431;
                                float _17432;
                                _17432 = 0.0;
                                _17431 = -1;
                                float _17453;
                                for (; _17431 <= 1; _17432 = _17453, _17431++)
                                {
                                    _17453 = _17432;
                                    for (int _17451 = -1; _17451 <= 1; )
                                    {
                                        float4 _7273 = float4(_7181.xy + (float2(float(_17431), float(_17451)) * _7069), _7246, _7180);
                                        _17453 += _1929.sample_compare(_1929Smplr, _7273.xy, uint(rint(_7273.z)), _7180);
                                        _17451++;
                                        continue;
                                    }
                                }
                                float _7287 = _17432 * 0.111111111938953399658203125;
                                int _7218 = _17430 + 1;
                                bool _7224 = _338._m29[_17261]._m6 > 0.0;
                                float _17433;
                                if ((_7218 == _338._m29[_17261]._m3) && _7224)
                                {
                                    _17433 = mix(1.0, _7287, fast::clamp(_7198 / _338._m29[_17261]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17433 = _7287;
                                }
                                float _7094 = _7198 * 10.0;
                                bool _7096 = _7094 < 1.0;
                                bool _7103;
                                if (_7096)
                                {
                                    _7103 = _7218 < _338._m29[_17261]._m3;
                                }
                                else
                                {
                                    _7103 = _7096;
                                }
                                float _17443;
                                if (_7103)
                                {
                                    float4 _7312 = _338._m29[_17261]._m7[_7218] * float4(_3621._m0 + (_4679 * _338._m29[_17261]._m2[_7218 / 4][spvSMod(_7218, 4)]), 1.0);
                                    float _7315 = _7312.x * 0.5;
                                    float _7316 = _7315 + 0.5;
                                    float _7319 = _7312.y * 0.5;
                                    float _7320 = 0.5 - _7319;
                                    float _7322 = _7312.z;
                                    float3 _7323 = float3(_7316, _7320, _7322);
                                    float _7340 = fast::min(fast::min(_7316, _7320), fast::min(0.5 - _7315, _7319 + 0.5)) - _7197;
                                    float _17444;
                                    if (_7340 >= 0.0)
                                    {
                                        float _7388 = float(_338._m29[_17261]._m4 + _7218);
                                        int _17438;
                                        float _17439;
                                        _17439 = 0.0;
                                        _17438 = -1;
                                        float _17450;
                                        for (; _17438 <= 1; _17439 = _17450, _17438++)
                                        {
                                            _17450 = _17439;
                                            for (int _17448 = -1; _17448 <= 1; )
                                            {
                                                float4 _7415 = float4(_7323.xy + (float2(float(_17438), float(_17448)) * _7069), _7388, _7322);
                                                _17450 += _1929.sample_compare(_1929Smplr, _7415.xy, uint(rint(_7415.z)), _7322);
                                                _17448++;
                                                continue;
                                            }
                                        }
                                        float _7429 = _17439 * 0.111111111938953399658203125;
                                        float _17440;
                                        if (((_17430 + 2) == _338._m29[_17261]._m3) && _7224)
                                        {
                                            _17440 = mix(1.0, _7429, fast::clamp(_7340 / _338._m29[_17261]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17440 = _7429;
                                        }
                                        _17444 = mix(_17440, _17433, _7094);
                                    }
                                    else
                                    {
                                        float _17445;
                                        if (_7224)
                                        {
                                            _17445 = mix(1.0, _17433, _7094);
                                        }
                                        else
                                        {
                                            _17445 = _17433;
                                        }
                                        _17444 = _17445;
                                    }
                                    _17443 = _17444;
                                }
                                else
                                {
                                    _17443 = _17433;
                                }
                                _17455 = _17443;
                                _17446 = true;
                                break;
                            }
                            else
                            {
                                _17455 = _17459;
                                _17446 = false;
                                break;
                            }
                        }
                        if (_17446)
                        {
                            _17454 = _17455;
                            break;
                        }
                        _17454 = 1.0;
                        break;
                    } while(false);
                    float _6944 = _17473 * _17454;
                    if (_6944 <= 0.0)
                    {
                        _18229 = _17454;
                        _18084 = _17263;
                        _18083 = _17262;
                        continue;
                    }
                    float3 _7449 = (_338._m29[_17261]._m1.xyz * _338._m29[_17261]._m1.w) * _338._m13;
                    float3 _7462 = powr(fast::max(mix(float3(dot(_7449, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7449, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18229 = _17454;
                    _18084 = _17263 + ((_7462 * _17427) * _6944);
                    _18083 = _17262 + (((_7462 * _6944) * _15694.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6898 + _3626), _17193)), _17192.w));
                }
                _17289 = _17193;
                _17285 = _15694;
                _17270 = _17262;
                _17265 = _17263;
                _17264 = _4733;
            }
            else
            {
                _17289 = _16299;
                _17285 = _16324;
                _17270 = float3(0.0);
                _17265 = float3(0.0);
                _17264 = float3(0.0);
            }
            float3 _17279;
            float3 _17280;
            float3 _17281;
            if (_4262 > 0.0)
            {
                float3 _4300 = float3(_4262);
                bool _7514;
                if (_3641)
                {
                    _7514 = (_1041._m7 & 120) == 0;
                }
                else
                {
                    _7514 = _3641;
                }
                float3 _7517 = fast::normalize(_3621._m1);
                float3 _17267;
                _17267 = float3(0.0);
                float3 _18085;
                for (int _17266 = 0; _17266 < _338._m27; _17267 = _18085, _17266++)
                {
                    float _7530 = dot(_338._m29[_17266]._m0.xyz, _7517);
                    float _17405;
                    if (_7514)
                    {
                        _17405 = fast::max(0.0, _7530);
                    }
                    else
                    {
                        _17405 = abs(_7530);
                    }
                    if (_17405 <= 0.0)
                    {
                        _18085 = _17267;
                        continue;
                    }
                    float _17407;
                    if (_338._m29[_17266]._m5 > 0.0)
                    {
                        _17407 = mix(1.0, _1814.sample(_1814Smplr, (((_3621._m0.xy + (_338._m41.xy * (_338._m41.z - _3621._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17266]._m5 * fast::clamp(1.0 - ((_3621._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17407 = 1.0;
                    }
                    float _17420;
                    if (_17407 > 0.0)
                    {
                        float _17410;
                        do
                        {
                            int _7646 = _338._m29[_17266]._m3 - 1;
                            if (_7646 < 0)
                            {
                                _17410 = 1.0;
                                break;
                            }
                            float4 _7727 = _338._m29[_17266]._m7[_7646] * float4(_3621._m0 + (_7517 * _338._m29[_17266]._m2[_7646 / 4][spvSMod(_7646, 4)]), 1.0);
                            float _7730 = _7727.x * 0.5;
                            float _7731 = _7730 + 0.5;
                            float _7734 = _7727.y * 0.5;
                            float _7735 = 0.5 - _7734;
                            float _7737 = _7727.z;
                            float _7755 = fast::min(fast::min(_7731, _7735), fast::min(0.5 - _7730, _7734 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7755, 0.0) || _7755 < 0.0))
                            {
                                _17410 = 1.0;
                                break;
                            }
                            float4 _7682 = float4(_7731, _7735, float(_338._m29[_17266]._m4 + _7646), _7737);
                            float _7684 = _1929.sample_compare(_1929Smplr, _7682.xy, uint(rint(_7682.z)), _7737);
                            float _17409;
                            if (_338._m29[_17266]._m6 > 0.0)
                            {
                                _17409 = mix(1.0, _7684, fast::clamp(_7755 / _338._m29[_17266]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17409 = _7684;
                            }
                            _17410 = _17409;
                            break;
                        } while(false);
                        _17420 = _17407 * _17410;
                    }
                    else
                    {
                        _17420 = _17407;
                    }
                    float3 _7777 = (_338._m29[_17266]._m1.xyz * _338._m29[_17266]._m1.w) * _338._m13;
                    _18085 = _17267 + ((powr(fast::max(mix(float3(dot(_7777, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7777, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17405) * _17420);
                }
                _17281 = mix(_17264, _3621._m9, _4300);
                _17280 = mix(_17265, _3621._m10 + _17267, _4300);
                _17279 = _17270 * (1.0 - _4262);
            }
            else
            {
                _17281 = _17264;
                _17280 = _17265;
                _17279 = _17270;
            }
            bool _7816;
            float _17332;
            do
            {
                _7816 = _338._m42.x <= 0.0;
                if (_7816)
                {
                    _17332 = 1.0;
                    break;
                }
                float _17328;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17328 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17328 = gl_FragCoord.z;
                }
                float _7846 = (_338._m9.x * _338._m9.y) / ((_17328 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                int2 _7849 = int2(_1542.get_width(), _1542.get_height());
                float2 _7861 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_7849)) - float2(0.5);
                int2 _7864 = int2(floor(_7861));
                float2 _7868 = _7861 - float2(_7864);
                float _7871 = (0.02999999932944774627685546875 * _7846) + 0.0500000007450580596923828125;
                float _17330;
                float _17331;
                _17331 = 0.0;
                _17330 = 0.0;
                for (int _17329 = 0; _17329 < 4; )
                {
                    int2 _7881 = int2(_17329 & 1, _17329 >> 1);
                    float4 _7891 = _1542.read(uint2(clamp(_7864 + _7881, int2(0), _7849 - int2(1))), 0);
                    float2 _7898 = mix(float2(1.0) - _7868, _7868, float2(_7881));
                    float _7904 = (_7891.y - _7846) / _7871;
                    float _7914 = 1.0 + (_7904 * _7904);
                    float _7920 = ((_7898.x * _7898.y) + 0.001000000047497451305389404296875) / (_7914 * _7914);
                    _17331 += _7920;
                    _17330 += (_7891.x * _7920);
                    _17329++;
                    continue;
                }
                _17332 = _17330 / _17331;
                break;
            } while(false);
            float4 _3776 = out.m_3615;
            float3 _7959 = powr(fast::max((powr(fast::max(_3776.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17281 * (1.0 - (in.m_3456 * _338._m16))) * _17332) + _17280)) + _17279, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3615.x = _7959.x;
            out.m_3615.y = _7959.y;
            out.m_3615.z = _7959.z;
            if (_1041._m31 > 0.0)
            {
                float3 _17385;
                do
                {
                    float _7987 = 1.0 - _4262;
                    if (_7987 <= 0.0)
                    {
                        _17385 = out.m_3615.xyz;
                        break;
                    }
                    float3x3 _8002 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz));
                    float3 _8009 = _8002 * reflect(-_3626, _17289);
                    float _8079 = _8009.z;
                    float _8105 = fast::max(dot(_8009, _338._m31.xyz), 0.0);
                    float _8109 = 1.0 - abs(_8079);
                    float _17382;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _17382 = 0.0;
                            break;
                        }
                        float3 _8164 = fast::normalize(_8009);
                        float _8166 = _8164.z;
                        float _17381;
                        if (_8166 > 0.0)
                        {
                            float3 _8230 = -(_8002 * _338._m2[3].xyz);
                            float _8170 = _8230.z;
                            _17381 = fast::clamp((fast::max(_338._m35 - _8170, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8170, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8166 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17381 = 1.0;
                        }
                        _17382 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _8166))) * mix(_17381, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _17384;
                    _17384 = float3(0.0);
                    for (int _17383 = 0; _17383 < _338._m27; )
                    {
                        float3 _8294 = (_338._m29[_17383]._m1.xyz * _338._m29[_17383]._m1.w) * _338._m13;
                        _17384 += (powr(fast::max(mix(float3(dot(_8294, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8294, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17383]._m0.z, 0.0));
                        _17383++;
                        continue;
                    }
                    float _8033 = 1.0 - fast::clamp(dot(_17289, _3626), 0.0, 1.0);
                    float _8036 = _8033 * _8033;
                    float3 _8040 = fast::min(_17285.xyz, float3(1.0));
                    float3 _8316 = fast::max(powr(fast::max(out.m_3615.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_8040 + ((float3(1.0) - _8040) * ((_8036 * _8036) * _8033))) * mix(_17384 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_911.sample(_911Smplr, float3(-_8009.x, _8009.y, _8079), level(fast::clamp(7.0 - log2(_17285.w + 1.0), 0.0, 6.0))).xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8105 * _8105) * _8105) * _8105) * _8109) * _8109) + (0.5 * powr(_8105, 64.0)))), _338._m6.xyz, float3(fast::max(_17382, _338._m6.w * _338._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8079)))) * _1041._m31) * _7987), float3(0.0));
                    _17385 = powr(_8316, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3615.x = _17385.x;
                out.m_3615.y = _17385.y;
                out.m_3615.z = _17385.z;
            }
            float4 _3806 = out.m_3615;
            float _8325 = _338._m6.w * _338._m34;
            float3 _8399 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
            float3 _8400 = -_8399;
            float _8352 = _8400.z;
            float _8356 = fast::min(_8352, _3621._m0.z);
            float _8360 = fast::max(_8352, _3621._m0.z);
            float _8363 = _8360 - _8356;
            float _17391;
            if (_8363 > 1.0)
            {
                _17391 = ((fast::min(_8360, _338._m35) - fast::min(_8356, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_8356, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_8360, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _8363;
            }
            else
            {
                _17391 = exp((-fast::max((0.5 * (_8356 + _8360)) - _338._m35, 0.0)) / _338._m37);
            }
            float3 _3819 = mix(_3806.xyz, _338._m6.xyz, float3(_8325 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3631 * mix(_17391, 1.0, _338._m36))));
            out.m_3615.x = _3819.x;
            out.m_3615.y = _3819.y;
            out.m_3615.z = _3819.z;
            if (_338._m42.z > 0.0)
            {
                float _17396;
                do
                {
                    if (_7816)
                    {
                        _17396 = 1.0;
                        break;
                    }
                    float _17392;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17392 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17392 = gl_FragCoord.z;
                    }
                    float _8524 = (_338._m9.x * _338._m9.y) / ((_17392 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _8527 = int2(_1542.get_width(), _1542.get_height());
                    float2 _8539 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8527)) - float2(0.5);
                    int2 _8542 = int2(floor(_8539));
                    float2 _8546 = _8539 - float2(_8542);
                    float _8549 = (0.02999999932944774627685546875 * _8524) + 0.0500000007450580596923828125;
                    float _17394;
                    float _17395;
                    _17395 = 0.0;
                    _17394 = 0.0;
                    for (int _17393 = 0; _17393 < 4; )
                    {
                        int2 _8559 = int2(_17393 & 1, _17393 >> 1);
                        float4 _8569 = _1542.read(uint2(clamp(_8542 + _8559, int2(0), _8527 - int2(1))), 0);
                        float2 _8576 = mix(float2(1.0) - _8546, _8546, float2(_8559));
                        float _8582 = (_8569.y - _8524) / _8549;
                        float _8592 = 1.0 + (_8582 * _8582);
                        float _8598 = ((_8576.x * _8576.y) + 0.001000000047497451305389404296875) / (_8592 * _8592);
                        _17395 += _8598;
                        _17394 += (_8569.x * _8598);
                        _17393++;
                        continue;
                    }
                    _17396 = _17394 / _17395;
                    break;
                } while(false);
                out.m_3615.x = _17396;
                out.m_3615.y = _17396;
                out.m_3615.z = _17396;
            }
            float _17401;
            do
            {
                if (_338._m6.w <= 0.0)
                {
                    _17401 = 0.0;
                    break;
                }
                float _17397;
                do
                {
                    if (_338._m28.y <= 0.0)
                    {
                        _17397 = 0.0;
                        break;
                    }
                    _17397 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_8400, _3621._m0));
                    break;
                } while(false);
                float _17400;
                do
                {
                    if (_338._m7.w <= 0.0)
                    {
                        _17400 = 0.0;
                        break;
                    }
                    float _17399;
                    _17399 = 0.0;
                    for (int _17398 = 0; _17398 < 16; )
                    {
                        float2 _8715 = mix(_8400.xy, _3621._m0.xy, float2((float(_17398) + 0.5) * 0.0625));
                        float2 _8726 = fast::min(_8715 - _338._m8.xy, _338._m8.zw - _8715);
                        _17399 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_8726.x, _8726.y)));
                        _17398++;
                        continue;
                    }
                    _17400 = 1.0 - exp(-(((_17399 * 0.375) * distance(_8400.xy, _3621._m0.xy)) / _338._m7.w));
                    break;
                } while(false);
                _17401 = _338._m6.w * fast::max(_17397, _17400);
                break;
            } while(false);
            if (_17401 > 0.0)
            {
                float4 _3848 = out.m_3615;
                float3 _8766 = fast::normalize(_3621._m0 + _8399);
                float4 _8800 = _911.sample(_911Smplr, float3(-_8766.x, _8766.yz));
                float _8823 = fast::max(dot(_8766, _338._m31.xyz), 0.0);
                float _8827 = 1.0 - abs(_8766.z);
                float _17403;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _17403 = 0.0;
                        break;
                    }
                    float3 _8882 = fast::normalize(_8766);
                    float _8884 = _8882.z;
                    float _17402;
                    if (_8884 > 0.0)
                    {
                        _17402 = fast::clamp((fast::max(_338._m35 - _8352, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8352, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8884 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17402 = 1.0;
                    }
                    _17403 = (_8325 * (1.0 - smoothstep(0.0, _338._m7.z, _8884))) * mix(_17402, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _3856 = mix(_3848.xyz, mix((_8800.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8823 * _8823) * _8823) * _8823) * _8827) * _8827) + (0.5 * powr(_8823, 64.0)))), _338._m6.xyz, float3(fast::max(_17403, _338._m6.w * _338._m30.w))), float3(_17401));
                out.m_3615.x = _3856.x;
                out.m_3615.y = _3856.y;
                out.m_3615.z = _3856.z;
            }
        }
        else
        {
            float4 _16272;
            if ((_1041._m14 & 33554432) == 33554432)
            {
                float3 _9014 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _9015 = -_9014;
                float3 _8970 = fast::normalize(_3621._m0 + _9014);
                float3 _8975 = faceforward(fast::normalize(_3621._m1), _8970, _3621._m1);
                float _8980 = fast::clamp(1.0 + dot(_8975, _8970), 0.0, 1.0);
                float3 _8983 = reflect(_8970, _8975);
                float4 _9031 = _911.sample(_911Smplr, float3(-_8983.x, _8983.yz));
                float _9054 = fast::max(dot(_8983, _338._m31.xyz), 0.0);
                float _9058 = 1.0 - abs(_8983.z);
                float _16271;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _16271 = 0.0;
                        break;
                    }
                    float3 _9113 = fast::normalize(_8983);
                    float _9115 = _9113.z;
                    float _16270;
                    if (_9115 > 0.0)
                    {
                        float _9119 = _9015.z;
                        _16270 = fast::clamp((fast::max(_338._m35 - _9119, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_9119, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9115 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16270 = 1.0;
                    }
                    _16271 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _9115))) * mix(_16270, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _9042 = mix((_9031.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_9054 * _9054) * _9054) * _9054) * _9058) * _9058) + (0.5 * powr(_9054, 64.0)))), _338._m6.xyz, float3(fast::max(_16271, _338._m6.w * _338._m30.w)));
                _16272 = float4(_9042, mix(0.07999999821186065673828125, 1.0, (((_8980 * _8980) * _8980) * _8980) * _8980)) * _3621._m8;
            }
            else
            {
                float4 _16269;
                do
                {
                    if ((_1041._m14 & 2048) == 2048)
                    {
                        _16269 = mix(_1178.sample(_1178Smplr, _3621._m6), _1182.sample(_1182Smplr, _3621._m6), float4(_1041._m21));
                        break;
                    }
                    _16269 = _1178.sample(_1178Smplr, _3621._m6);
                    break;
                } while(false);
                _16272 = _16269 * _3621._m8;
            }
            float4 _16275;
            if (_338._m26 == 2)
            {
                float3 _16273;
                do
                {
                    int3 _9277 = clamp(int3(floor(((_3621._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _9304 = (((((_9277.z * int(_338._m5._m3.y)) + _9277.y) * int(_338._m5._m3.x)) + _9277.x) * 2) + 1;
                    if (_1391._m0[_9304] < 3)
                    {
                        _16273 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_9304] < 6)
                        {
                            _16273 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_9304] < 9)
                            {
                                _16273 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16273 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9226 = _16273 * (0.5 + dot(_16272.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15965 = _16272;
                _15965.x = _9226.x;
                _15965.y = _9226.y;
                _15965.z = _9226.z;
                _16275 = _15965;
            }
            else
            {
                _16275 = _16272;
            }
            out.m_3615 = _16275;
            if ((_1041._m14 & 65536) == 65536)
            {
                float _9346 = fast::clamp((_3631 - _338._m17) * 0.0078125, 0.0, 1.0);
                float3 _16475;
                float3 _16476;
                float3 _16481;
                if (_9346 < 1.0)
                {
                    float4 _16403;
                    float3 _16404;
                    if ((_1041._m14 & 131072) == 131072)
                    {
                        _16404 = fast::normalize(_3621._m3);
                        _16403 = float4(_16275.xyz, powr(1.0 + _1041._m11, 4.0));
                    }
                    else
                    {
                        float3 _9478 = float3(_3621._m6, 1.0);
                        float3 _9489 = float3(_1041._m9, _1041._m9, 1.0);
                        float3 _9514 = float3(_3621._m6, 2.0);
                        float4 _9515 = _1016.sample(_1016Smplr, _9514.xy, uint(rint(_9514.z)));
                        float3 _9520 = _9515.xyz * _1041._m10;
                        float4 _15971;
                        _15971.x = _9520.x;
                        _15971.y = _9520.y;
                        _15971.z = _9520.z;
                        float2 _9547;
                        _9547.x = _1016.calculate_clamped_lod(_1016Smplr, _3621._m6);
                        _9547.y = _1016.calculate_unclamped_lod(_1016Smplr, _3621._m6);
                        float _9569 = powr(1.0 + (_1041._m11 * _9515.w), 4.0);
                        _16404 = fast::normalize(float3x3(_3621._m4, _3621._m5, _3621._m3) * (((_1016.sample(_1016Smplr, _9478.xy, uint(rint(_9478.z))).xyz * 2.0) - float3(1.0)) * _9489));
                        _16403 = float4(_15971.xyz * powr((_9569 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9569 * fast::min(1.0 / (1.0 + (_9569 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9478.xy, uint(rint(_9478.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9489), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9569 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9478.xy, uint(rint(_9478.z)), level(fast::max(1.0, _9547.x))).xyz * 2.0) - float3(1.0)) * _9489), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9640 = powr(fast::max(_16403.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15986;
                    _15986.x = _9640.x;
                    _15986.y = _9640.y;
                    _15986.z = _9640.z;
                    float _9648 = fract(sin(dot(_3621._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9358 = sin(_9648);
                    float _9360 = cos(_9648);
                    float3 _9763 = fast::normalize(_3621._m1);
                    float _9784 = 0.5 * _9763.z;
                    float4 _9822 = _1480.sample(_1480Smplr, _3621._m7);
                    float4 _9829 = _1480.sample(_1480Smplr, _3621._m7);
                    float _9794 = fast::max(0.25, _9822.y) * (1.0 - (_9829.x * _338._m16));
                    float3 _16406;
                    _16406 = float3(0.0);
                    for (int _16405 = 0; _16405 < _338._m27; )
                    {
                        float3 _9882 = (_338._m29[_16405]._m1.xyz * _338._m29[_16405]._m1.w) * _338._m13;
                        _16406 += (powr(fast::max(mix(float3(dot(_9882, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9882, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_16405]._m0.z, 0.0));
                        _16405++;
                        continue;
                    }
                    float3 _9817 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _9763, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _9794, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9784)) + (((_16406 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9794), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9784));
                    float3 _16418;
                    float3 _16421;
                    if (_338._m23 == 0)
                    {
                        int3 _9923 = clamp(int3(floor(((_3621._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                        int _9944 = ((((_9923.z * int(_338._m5._m3.y)) + _9923.y) * int(_338._m5._m3.x)) + _9923.x) * 2;
                        int _9950 = _9944 + 1;
                        float3 _16419;
                        float3 _16422;
                        _16422 = float3(0.0);
                        _16419 = float3(0.0);
                        float3 _17093;
                        float3 _17094;
                        for (int _16407 = 0; _16407 < _1391._m0[_9950]; _16422 = _17094, _16419 = _17093, _16407++)
                        {
                            int _9693 = _1391._m0[_9944] + _16407;
                            do
                            {
                                float3 _9987 = _3009._m1[_1408._m0[_9693]]._m0.xyz - _3621._m0;
                                float _9996 = fast::clamp(1.0 - (length(_9987) / _3009._m1[_1408._m0[_9693]]._m0.w), 0.0, 1.0);
                                if (_9996 <= 0.0)
                                {
                                    _17094 = _16422;
                                    _17093 = _16419;
                                    break;
                                }
                                float3 _10010 = fast::normalize(_338._m2 * float4(_9987, 0.0)).xyz;
                                float _10025 = dot(_10010, _16404);
                                float _16941;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16941 = abs(_10025);
                                }
                                else
                                {
                                    _16941 = fast::max(0.0, _10025);
                                }
                                if ((_9996 * _16941) <= 0.0)
                                {
                                    _17094 = _16422;
                                    _17093 = _16419;
                                    break;
                                }
                                float3 _10097 = (_3009._m1[_1408._m0[_9693]]._m1.xyz * _3009._m1[_1408._m0[_9693]]._m1.w) * _338._m13;
                                float3 _10110 = powr(fast::max(mix(float3(dot(_10097, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10097, float3(_338._m14)) * _9996, float3(0.0)), float3(2.2000000476837158203125));
                                float _16999;
                                do
                                {
                                    if (_3009._m1[_1408._m0[_9693]]._m2.x < 0.0)
                                    {
                                        _16999 = 1.0;
                                        break;
                                    }
                                    float2 _10173 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _10180 = _3009._m1[_1408._m0[_9693]]._m2 / _10173;
                                    float3 _10190 = _3621._m0 - _3009._m1[_1408._m0[_9693]]._m0.xyz;
                                    float _10202 = ((_3009._m1[_1408._m0[_9693]]._m0.w * 3.0) * (length(_10190) / _3009._m1[_1408._m0[_9693]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10224 = (_3621._m0 + ((_3621._m1 * _10202) * (1.0 - fast::max(dot(_3621._m1, fast::normalize(-_10190)), 0.0)))) - _3009._m1[_1408._m0[_9693]]._m0.xyz;
                                    float _10230 = length(_10224) / _3009._m1[_1408._m0[_9693]]._m0.w;
                                    float3 _10361 = abs(_10224);
                                    float _10363 = _10361.x;
                                    float _10365 = _10361.y;
                                    bool _10366 = _10363 >= _10365;
                                    bool _10374;
                                    if (_10366)
                                    {
                                        _10374 = _10363 >= _10361.z;
                                    }
                                    else
                                    {
                                        _10374 = _10366;
                                    }
                                    int _16944;
                                    if (_10374)
                                    {
                                        _16944 = (_10224.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10400 = _10365 >= _10363;
                                        bool _10408;
                                        if (_10400)
                                        {
                                            _10408 = _10365 >= _10361.z;
                                        }
                                        else
                                        {
                                            _10408 = _10400;
                                        }
                                        int _16946;
                                        if (_10408)
                                        {
                                            _16946 = (_10224.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16946 = (_10224.z > 0.0) ? 4 : 5;
                                        }
                                        _16944 = _16946;
                                    }
                                    float3 _16949;
                                    float3 _16954;
                                    if (_16944 == 0)
                                    {
                                        _16954 = float3(0.0, -1.0, 0.0);
                                        _16949 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16950;
                                        float3 _16955;
                                        if (_16944 == 1)
                                        {
                                            _16955 = float3(0.0, -1.0, 0.0);
                                            _16950 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16951;
                                            float3 _16956;
                                            if (_16944 == 2)
                                            {
                                                _16956 = float3(0.0, 0.0, 1.0);
                                                _16951 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10472 = _16944 == 3;
                                                float3 _16952;
                                                if (_10472)
                                                {
                                                    _16952 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16952 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16944 == 4));
                                                }
                                                _16956 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10472));
                                                _16951 = _16952;
                                            }
                                            _16955 = _16956;
                                            _16950 = _16951;
                                        }
                                        _16954 = _16955;
                                        _16949 = _16950;
                                    }
                                    float2 _10242 = float2(0.5) / _10173;
                                    float2 _10245 = _10180 + _10242;
                                    float2 _10251 = (_10180 + float2(0.03125)) - _10242;
                                    float _10258 = _9996 * fast::clamp(1.0 - (_3631 * 0.00048828125), 0.0, 1.0);
                                    int _16959;
                                    if (_10258 > 0.300000011920928955078125)
                                    {
                                        _16959 = 1;
                                    }
                                    else
                                    {
                                        _16959 = (_10258 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10271 = max(1, (_338._m18 / _16959));
                                    float _16961;
                                    _16961 = 0.0;
                                    float _10345;
                                    for (int _16960 = 0; _16960 < _10271; _16961 = _10345, _16960++)
                                    {
                                        float3 _10317 = _10224 + (((_16949 * ((_9360 * _2626[_16960].x) - (_9358 * _2626[_16960].y))) - (_16954 * ((_9358 * _2626[_16960].x) + (_9360 * _2626[_16960].y)))) * _10202);
                                        float3 _10489 = abs(_10317);
                                        float _10491 = _10489.x;
                                        float _10493 = _10489.y;
                                        bool _10494 = _10491 >= _10493;
                                        bool _10502;
                                        if (_10494)
                                        {
                                            _10502 = _10491 >= _10489.z;
                                        }
                                        else
                                        {
                                            _10502 = _10494;
                                        }
                                        float _16962;
                                        float _16967;
                                        float _16972;
                                        int _16977;
                                        if (_10502)
                                        {
                                            bool _10508 = _10317.x > 0.0;
                                            float _16963;
                                            if (_10508)
                                            {
                                                _16963 = -_10317.z;
                                            }
                                            else
                                            {
                                                _16963 = _10317.z;
                                            }
                                            _16977 = _10508 ? 0 : 1;
                                            _16972 = _10491;
                                            _16967 = -_10317.y;
                                            _16962 = _16963;
                                        }
                                        else
                                        {
                                            bool _10528 = _10493 >= _10491;
                                            bool _10536;
                                            if (_10528)
                                            {
                                                _10536 = _10493 >= _10489.z;
                                            }
                                            else
                                            {
                                                _10536 = _10528;
                                            }
                                            float _16964;
                                            float _16969;
                                            float _16974;
                                            int _16979;
                                            if (_10536)
                                            {
                                                bool _10542 = _10317.y > 0.0;
                                                float _16970;
                                                if (_10542)
                                                {
                                                    _16970 = _10317.z;
                                                }
                                                else
                                                {
                                                    _16970 = -_10317.z;
                                                }
                                                _16979 = _10542 ? 2 : 3;
                                                _16974 = _10493;
                                                _16969 = _16970;
                                                _16964 = _10317.x;
                                            }
                                            else
                                            {
                                                bool _10560 = _10317.z > 0.0;
                                                float _16966;
                                                if (_10560)
                                                {
                                                    _16966 = _10317.x;
                                                }
                                                else
                                                {
                                                    _16966 = -_10317.x;
                                                }
                                                _16979 = _10560 ? 4 : 5;
                                                _16974 = _10489.z;
                                                _16969 = -_10317.y;
                                                _16964 = _16966;
                                            }
                                            _16977 = _16979;
                                            _16972 = _16974;
                                            _16967 = _16969;
                                            _16962 = _16964;
                                        }
                                        float2 _10585 = (float2(_16962, _16967) / float2(2.0 * _16972)) + float2(0.5);
                                        _10585.y = 1.0 - _10585.y;
                                        float3 _10341 = float3(fast::clamp(_10180 + (_10585 * float2(0.03125)), _10245, _10251), _10230);
                                        float _16982;
                                        do
                                        {
                                            if (_16977 == 0)
                                            {
                                                _16982 = _2359.sample_compare(_2359Smplr, _10341.xy, _10230);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16977 == 1)
                                                {
                                                    _16982 = _2370.sample_compare(_2370Smplr, _10341.xy, _10230);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16977 == 2)
                                                    {
                                                        _16982 = _2381.sample_compare(_2381Smplr, _10341.xy, _10230);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16977 == 3)
                                                        {
                                                            _16982 = _2392.sample_compare(_2392Smplr, _10341.xy, _10230);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16977 == 4)
                                                            {
                                                                _16982 = _2403.sample_compare(_2403Smplr, _10341.xy, _10230);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16982 = _2410.sample_compare(_2410Smplr, _10341.xy, _10230);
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
                                        _10345 = _16961 + _16982;
                                    }
                                    _16999 = _16961 / float(_10271);
                                    break;
                                } while(false);
                                if (_16999 <= 0.0)
                                {
                                    _17094 = _16422;
                                    _17093 = _16419;
                                    break;
                                }
                                _17094 = _16422 + ((_10110 * _16941) * _16999);
                                _17093 = _16419 + (((_10110 * _16999) * _15986.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10010 + _3626), _16404)), _16403.w));
                                break;
                            } while(false);
                        }
                        _16421 = _16422;
                        _16418 = _16419;
                    }
                    else
                    {
                        _16421 = float3(0.0);
                        _16418 = float3(0.0);
                    }
                    float3 _16417;
                    float3 _16420;
                    _16420 = _16421;
                    _16417 = _16418;
                    spvUnsafeArray<uint4, 4> _9661;
                    float3 _17905;
                    float3 _17906;
                    for (int _16408 = 0; _16408 < _3039._m0; _16420 = _17906, _16417 = _17905, _16408++)
                    {
                        _9661[0] = _3046._m0[0u];
                        _9661[1] = _3046._m0[1u];
                        _9661[2] = _3046._m0[2u];
                        _9661[3] = _3046._m0[3u];
                        if ((_9661[_16408 >> 7][(_16408 >> 5) & 3] & (1u << uint(_16408 & 31))) != 0u)
                        {
                            float3 _16913;
                            float3 _16914;
                            do
                            {
                                float3 _10711 = _3039._m1[_16408]._m0.xyz - _3621._m0;
                                float _10720 = fast::clamp(1.0 - (length(_10711) / _3039._m1[_16408]._m0.w), 0.0, 1.0);
                                if (_10720 <= 0.0)
                                {
                                    _16914 = _16420;
                                    _16913 = _16417;
                                    break;
                                }
                                float3 _10734 = fast::normalize(_338._m2 * float4(_10711, 0.0)).xyz;
                                float _10749 = dot(_10734, _16404);
                                float _16761;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16761 = abs(_10749);
                                }
                                else
                                {
                                    _16761 = fast::max(0.0, _10749);
                                }
                                if ((_10720 * _16761) <= 0.0)
                                {
                                    _16914 = _16420;
                                    _16913 = _16417;
                                    break;
                                }
                                float3 _10821 = (_3039._m1[_16408]._m1.xyz * _3039._m1[_16408]._m1.w) * _338._m13;
                                float3 _10834 = powr(fast::max(mix(float3(dot(_10821, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10821, float3(_338._m14)) * _10720, float3(0.0)), float3(2.2000000476837158203125));
                                float _16819;
                                do
                                {
                                    if (_3039._m1[_16408]._m2.x < 0.0)
                                    {
                                        _16819 = 1.0;
                                        break;
                                    }
                                    float2 _10897 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _10904 = _3039._m1[_16408]._m2 / _10897;
                                    float3 _10914 = _3621._m0 - _3039._m1[_16408]._m0.xyz;
                                    float _10926 = ((_3039._m1[_16408]._m0.w * 3.0) * (length(_10914) / _3039._m1[_16408]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10948 = (_3621._m0 + ((_3621._m1 * _10926) * (1.0 - fast::max(dot(_3621._m1, fast::normalize(-_10914)), 0.0)))) - _3039._m1[_16408]._m0.xyz;
                                    float _10954 = length(_10948) / _3039._m1[_16408]._m0.w;
                                    float3 _11085 = abs(_10948);
                                    float _11087 = _11085.x;
                                    float _11089 = _11085.y;
                                    bool _11090 = _11087 >= _11089;
                                    bool _11098;
                                    if (_11090)
                                    {
                                        _11098 = _11087 >= _11085.z;
                                    }
                                    else
                                    {
                                        _11098 = _11090;
                                    }
                                    int _16764;
                                    if (_11098)
                                    {
                                        _16764 = (_10948.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11124 = _11089 >= _11087;
                                        bool _11132;
                                        if (_11124)
                                        {
                                            _11132 = _11089 >= _11085.z;
                                        }
                                        else
                                        {
                                            _11132 = _11124;
                                        }
                                        int _16766;
                                        if (_11132)
                                        {
                                            _16766 = (_10948.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16766 = (_10948.z > 0.0) ? 4 : 5;
                                        }
                                        _16764 = _16766;
                                    }
                                    float3 _16769;
                                    float3 _16774;
                                    if (_16764 == 0)
                                    {
                                        _16774 = float3(0.0, -1.0, 0.0);
                                        _16769 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16770;
                                        float3 _16775;
                                        if (_16764 == 1)
                                        {
                                            _16775 = float3(0.0, -1.0, 0.0);
                                            _16770 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16771;
                                            float3 _16776;
                                            if (_16764 == 2)
                                            {
                                                _16776 = float3(0.0, 0.0, 1.0);
                                                _16771 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11196 = _16764 == 3;
                                                float3 _16772;
                                                if (_11196)
                                                {
                                                    _16772 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16772 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16764 == 4));
                                                }
                                                _16776 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11196));
                                                _16771 = _16772;
                                            }
                                            _16775 = _16776;
                                            _16770 = _16771;
                                        }
                                        _16774 = _16775;
                                        _16769 = _16770;
                                    }
                                    float2 _10966 = float2(0.5) / _10897;
                                    float2 _10969 = _10904 + _10966;
                                    float2 _10975 = (_10904 + float2(0.03125)) - _10966;
                                    float _10982 = _10720 * fast::clamp(1.0 - (_3631 * 0.00048828125), 0.0, 1.0);
                                    int _16779;
                                    if (_10982 > 0.300000011920928955078125)
                                    {
                                        _16779 = 1;
                                    }
                                    else
                                    {
                                        _16779 = (_10982 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10995 = max(1, (_338._m18 / _16779));
                                    float _16781;
                                    _16781 = 0.0;
                                    float _11069;
                                    for (int _16780 = 0; _16780 < _10995; _16781 = _11069, _16780++)
                                    {
                                        float3 _11041 = _10948 + (((_16769 * ((_9360 * _2626[_16780].x) - (_9358 * _2626[_16780].y))) - (_16774 * ((_9358 * _2626[_16780].x) + (_9360 * _2626[_16780].y)))) * _10926);
                                        float3 _11213 = abs(_11041);
                                        float _11215 = _11213.x;
                                        float _11217 = _11213.y;
                                        bool _11218 = _11215 >= _11217;
                                        bool _11226;
                                        if (_11218)
                                        {
                                            _11226 = _11215 >= _11213.z;
                                        }
                                        else
                                        {
                                            _11226 = _11218;
                                        }
                                        float _16782;
                                        float _16787;
                                        float _16792;
                                        int _16797;
                                        if (_11226)
                                        {
                                            bool _11232 = _11041.x > 0.0;
                                            float _16783;
                                            if (_11232)
                                            {
                                                _16783 = -_11041.z;
                                            }
                                            else
                                            {
                                                _16783 = _11041.z;
                                            }
                                            _16797 = _11232 ? 0 : 1;
                                            _16792 = _11215;
                                            _16787 = -_11041.y;
                                            _16782 = _16783;
                                        }
                                        else
                                        {
                                            bool _11252 = _11217 >= _11215;
                                            bool _11260;
                                            if (_11252)
                                            {
                                                _11260 = _11217 >= _11213.z;
                                            }
                                            else
                                            {
                                                _11260 = _11252;
                                            }
                                            float _16784;
                                            float _16789;
                                            float _16794;
                                            int _16799;
                                            if (_11260)
                                            {
                                                bool _11266 = _11041.y > 0.0;
                                                float _16790;
                                                if (_11266)
                                                {
                                                    _16790 = _11041.z;
                                                }
                                                else
                                                {
                                                    _16790 = -_11041.z;
                                                }
                                                _16799 = _11266 ? 2 : 3;
                                                _16794 = _11217;
                                                _16789 = _16790;
                                                _16784 = _11041.x;
                                            }
                                            else
                                            {
                                                bool _11284 = _11041.z > 0.0;
                                                float _16786;
                                                if (_11284)
                                                {
                                                    _16786 = _11041.x;
                                                }
                                                else
                                                {
                                                    _16786 = -_11041.x;
                                                }
                                                _16799 = _11284 ? 4 : 5;
                                                _16794 = _11213.z;
                                                _16789 = -_11041.y;
                                                _16784 = _16786;
                                            }
                                            _16797 = _16799;
                                            _16792 = _16794;
                                            _16787 = _16789;
                                            _16782 = _16784;
                                        }
                                        float2 _11309 = (float2(_16782, _16787) / float2(2.0 * _16792)) + float2(0.5);
                                        _11309.y = 1.0 - _11309.y;
                                        float3 _11065 = float3(fast::clamp(_10904 + (_11309 * float2(0.03125)), _10969, _10975), _10954);
                                        float _16802;
                                        do
                                        {
                                            if (_16797 == 0)
                                            {
                                                _16802 = _2359.sample_compare(_2359Smplr, _11065.xy, _10954);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16797 == 1)
                                                {
                                                    _16802 = _2370.sample_compare(_2370Smplr, _11065.xy, _10954);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16797 == 2)
                                                    {
                                                        _16802 = _2381.sample_compare(_2381Smplr, _11065.xy, _10954);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16797 == 3)
                                                        {
                                                            _16802 = _2392.sample_compare(_2392Smplr, _11065.xy, _10954);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16797 == 4)
                                                            {
                                                                _16802 = _2403.sample_compare(_2403Smplr, _11065.xy, _10954);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16802 = _2410.sample_compare(_2410Smplr, _11065.xy, _10954);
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
                                        _11069 = _16781 + _16802;
                                    }
                                    _16819 = _16781 / float(_10995);
                                    break;
                                } while(false);
                                if (_16819 <= 0.0)
                                {
                                    _16914 = _16420;
                                    _16913 = _16417;
                                    break;
                                }
                                _16914 = _16420 + ((_10834 * _16761) * _16819);
                                _16913 = _16417 + (((_10834 * _16819) * _15986.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10734 + _3626), _16404)), _16403.w));
                                break;
                            } while(false);
                            _17906 = _16914;
                            _17905 = _16913;
                        }
                        else
                        {
                            _17906 = _16420;
                            _17905 = _16417;
                        }
                    }
                    float3 _16471;
                    do
                    {
                        float4 _11485 = _1465.sample(_1465Smplr, _3621._m7);
                        float3 _11493 = ((_11485.xyz * 2.0) - float3(1.0)) * _338._m15;
                        float _11411 = length(_11493);
                        if (_11411 == 0.0)
                        {
                            _16471 = _16420;
                            break;
                        }
                        float _11437 = _11411 * ((dot(_3621._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _11493)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11437 == 0.0)
                        {
                            _16471 = _16420;
                            break;
                        }
                        float3 _11453 = (_3621._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                        float3 _11508 = floor(_11453);
                        float3 _11511 = _11453 - _11508;
                        float3 _11519 = (_11511 * _11511) * (float3(3.0) - (_11511 * 2.0));
                        float3 _11593 = fract(_11508 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11602 = _11593 + float3(dot(_11593, _11593.yxz + float3(19.1900005340576171875)));
                        float _11604 = _11602.x;
                        float _11606 = _11602.y;
                        float _11609 = _11602.z;
                        float3 _11636 = fract((_11508 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11645 = _11636 + float3(dot(_11636, _11636.yxz + float3(19.1900005340576171875)));
                        float _11647 = _11645.x;
                        float _11649 = _11645.y;
                        float _11652 = _11645.z;
                        float _11533 = _11519.x;
                        float3 _11679 = fract((_11508 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11688 = _11679 + float3(dot(_11679, _11679.yxz + float3(19.1900005340576171875)));
                        float _11690 = _11688.x;
                        float _11692 = _11688.y;
                        float _11695 = _11688.z;
                        float3 _11722 = fract((_11508 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11731 = _11722 + float3(dot(_11722, _11722.yxz + float3(19.1900005340576171875)));
                        float _11733 = _11731.x;
                        float _11735 = _11731.y;
                        float _11738 = _11731.z;
                        float _11551 = _11519.z;
                        float3 _11765 = fract((_11508 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11774 = _11765 + float3(dot(_11765, _11765.yxz + float3(19.1900005340576171875)));
                        float _11776 = _11774.x;
                        float _11778 = _11774.y;
                        float _11781 = _11774.z;
                        float3 _11808 = fract((_11508 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11817 = _11808 + float3(dot(_11808, _11808.yxz + float3(19.1900005340576171875)));
                        float _11819 = _11817.x;
                        float _11821 = _11817.y;
                        float _11824 = _11817.z;
                        float3 _11851 = fract((_11508 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11860 = _11851 + float3(dot(_11851, _11851.yxz + float3(19.1900005340576171875)));
                        float _11862 = _11860.x;
                        float _11864 = _11860.y;
                        float _11867 = _11860.z;
                        float3 _11894 = fract((_11508 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11903 = _11894 + float3(dot(_11894, _11894.yxz + float3(19.1900005340576171875)));
                        float _11905 = _11903.x;
                        float _11907 = _11903.y;
                        float _11910 = _11903.z;
                        float _11588 = mix(mix(mix(dot(_11511, float3(-1.0) + (fract(float3((_11604 + _11606) * _11609, (_11604 + _11609) * _11606, (_11606 + _11609) * _11604)) * 2.0)), dot(_11511 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11647 + _11649) * _11652, (_11647 + _11652) * _11649, (_11649 + _11652) * _11647)) * 2.0)), _11533), mix(dot(_11511 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11690 + _11692) * _11695, (_11690 + _11695) * _11692, (_11692 + _11695) * _11690)) * 2.0)), dot(_11511 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11733 + _11735) * _11738, (_11733 + _11738) * _11735, (_11735 + _11738) * _11733)) * 2.0)), _11533), _11551), mix(mix(dot(_11511 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11776 + _11778) * _11781, (_11776 + _11781) * _11778, (_11778 + _11781) * _11776)) * 2.0)), dot(_11511 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11819 + _11821) * _11824, (_11819 + _11824) * _11821, (_11821 + _11824) * _11819)) * 2.0)), _11533), mix(dot(_11511 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11862 + _11864) * _11867, (_11862 + _11867) * _11864, (_11864 + _11867) * _11862)) * 2.0)), dot(_11511 - float3(1.0), float3(-1.0) + (fract(float3((_11905 + _11907) * _11910, (_11905 + _11910) * _11907, (_11907 + _11910) * _11905)) * 2.0)), _11533), _11551), _11519.y);
                        _16471 = _16420 + fast::max(float3(0.0), ((_9817 + _16420) * _11437) * fast::clamp(powr(1.019999980926513671875 - abs(_11588), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11955 = (_1041._m7 & 112) != int(0u);
                    bool _11959 = (_1041._m7 & 8) != int(0u);
                    bool _11962 = _1041._m14 != 0;
                    float3 _16473;
                    float3 _16474;
                    _16474 = _16471;
                    _16473 = _16417;
                    float3 _17919;
                    float3 _17920;
                    float _18065;
                    float _16674;
                    for (int _16472 = 0; _16472 < _338._m27; _16674 = _18065, _16474 = _17920, _16473 = _17919, _16472++)
                    {
                        float3 _11982 = fast::normalize(_338._m2 * float4(_338._m29[_16472]._m0.xyz, 0.0)).xyz;
                        float _11986 = dot(_11982, _16404);
                        float _16642;
                        if ((_11955 || _11959) || _11962)
                        {
                            _16642 = abs(_11986);
                        }
                        else
                        {
                            _16642 = fast::max(0.0, _11986);
                        }
                        if (_16642 <= 0.0)
                        {
                            _18065 = _16674;
                            _17920 = _16474;
                            _17919 = _16473;
                            continue;
                        }
                        float _16690;
                        if (_338._m29[_16472]._m5 > 0.0)
                        {
                            float _12101 = mix(1.0, _1814.sample(_1814Smplr, (((_3621._m0.xy + (_338._m41.xy * (_338._m41.z - _3621._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16472]._m5 * fast::clamp(1.0 - ((_3621._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                            if (_12101 <= 0.0)
                            {
                                _18065 = _16674;
                                _17920 = _16474;
                                _17919 = _16473;
                                continue;
                            }
                            _16690 = _12101;
                        }
                        else
                        {
                            _16690 = 1.0;
                        }
                        float _16669;
                        do
                        {
                            if (_338._m29[_16472]._m3 == 0)
                            {
                                _16669 = 1.0;
                                break;
                            }
                            float2 _12153 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                            bool _16661;
                            float _16670;
                            int _16645 = 0;
                            for (;;)
                            {
                                if (_16645 < _338._m29[_16472]._m3)
                                {
                                    int _12236 = _16645 / 4;
                                    int _12238 = spvSMod(_16645, 4);
                                    float4 _12254 = _338._m29[_16472]._m7[_16645] * float4(_3621._m0 + (_9763 * _338._m29[_16472]._m2[_12236][_12238]), 1.0);
                                    float _12257 = _12254.x * 0.5;
                                    float _12258 = _12257 + 0.5;
                                    float _12261 = _12254.y * 0.5;
                                    float _12262 = 0.5 - _12261;
                                    float _12264 = _12254.z;
                                    float3 _12265 = float3(_12258, _12262, _12264);
                                    float _12281 = _12153.x * 2.0;
                                    float _12282 = fast::min(fast::min(_12258, _12262), fast::min(0.5 - _12257, _12261 + 0.5)) - _12281;
                                    if ((isunordered(_12282, 0.0) || _12282 < 0.0))
                                    {
                                        _16645++;
                                        continue;
                                    }
                                    float _12330 = float(_338._m29[_16472]._m4 + _16645);
                                    int _16646;
                                    float _16647;
                                    _16647 = 0.0;
                                    _16646 = -1;
                                    float _16668;
                                    for (; _16646 <= 1; _16647 = _16668, _16646++)
                                    {
                                        _16668 = _16647;
                                        for (int _16666 = -1; _16666 <= 1; )
                                        {
                                            float4 _12357 = float4(_12265.xy + (float2(float(_16646), float(_16666)) * _12153), _12330, _12264);
                                            _16668 += _1929.sample_compare(_1929Smplr, _12357.xy, uint(rint(_12357.z)), _12264);
                                            _16666++;
                                            continue;
                                        }
                                    }
                                    float _12371 = _16647 * 0.111111111938953399658203125;
                                    int _12302 = _16645 + 1;
                                    bool _12308 = _338._m29[_16472]._m6 > 0.0;
                                    float _16648;
                                    if ((_12302 == _338._m29[_16472]._m3) && _12308)
                                    {
                                        _16648 = mix(1.0, _12371, fast::clamp(_12282 / _338._m29[_16472]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16648 = _12371;
                                    }
                                    float _12178 = _12282 * 10.0;
                                    bool _12180 = _12178 < 1.0;
                                    bool _12187;
                                    if (_12180)
                                    {
                                        _12187 = _12302 < _338._m29[_16472]._m3;
                                    }
                                    else
                                    {
                                        _12187 = _12180;
                                    }
                                    float _16658;
                                    if (_12187)
                                    {
                                        float4 _12396 = _338._m29[_16472]._m7[_12302] * float4(_3621._m0 + (_9763 * _338._m29[_16472]._m2[_12302 / 4][spvSMod(_12302, 4)]), 1.0);
                                        float _12399 = _12396.x * 0.5;
                                        float _12400 = _12399 + 0.5;
                                        float _12403 = _12396.y * 0.5;
                                        float _12404 = 0.5 - _12403;
                                        float _12406 = _12396.z;
                                        float3 _12407 = float3(_12400, _12404, _12406);
                                        float _12424 = fast::min(fast::min(_12400, _12404), fast::min(0.5 - _12399, _12403 + 0.5)) - _12281;
                                        float _16659;
                                        if (_12424 >= 0.0)
                                        {
                                            float _12472 = float(_338._m29[_16472]._m4 + _12302);
                                            int _16653;
                                            float _16654;
                                            _16654 = 0.0;
                                            _16653 = -1;
                                            float _16665;
                                            for (; _16653 <= 1; _16654 = _16665, _16653++)
                                            {
                                                _16665 = _16654;
                                                for (int _16663 = -1; _16663 <= 1; )
                                                {
                                                    float4 _12499 = float4(_12407.xy + (float2(float(_16653), float(_16663)) * _12153), _12472, _12406);
                                                    _16665 += _1929.sample_compare(_1929Smplr, _12499.xy, uint(rint(_12499.z)), _12406);
                                                    _16663++;
                                                    continue;
                                                }
                                            }
                                            float _12513 = _16654 * 0.111111111938953399658203125;
                                            float _16655;
                                            if (((_16645 + 2) == _338._m29[_16472]._m3) && _12308)
                                            {
                                                _16655 = mix(1.0, _12513, fast::clamp(_12424 / _338._m29[_16472]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16655 = _12513;
                                            }
                                            _16659 = mix(_16655, _16648, _12178);
                                        }
                                        else
                                        {
                                            float _16660;
                                            if (_12308)
                                            {
                                                _16660 = mix(1.0, _16648, _12178);
                                            }
                                            else
                                            {
                                                _16660 = _16648;
                                            }
                                            _16659 = _16660;
                                        }
                                        _16658 = _16659;
                                    }
                                    else
                                    {
                                        _16658 = _16648;
                                    }
                                    _16670 = _16658;
                                    _16661 = true;
                                    break;
                                }
                                else
                                {
                                    _16670 = _16674;
                                    _16661 = false;
                                    break;
                                }
                            }
                            if (_16661)
                            {
                                _16669 = _16670;
                                break;
                            }
                            _16669 = 1.0;
                            break;
                        } while(false);
                        float _12028 = _16690 * _16669;
                        if (_12028 <= 0.0)
                        {
                            _18065 = _16669;
                            _17920 = _16474;
                            _17919 = _16473;
                            continue;
                        }
                        float3 _12533 = (_338._m29[_16472]._m1.xyz * _338._m29[_16472]._m1.w) * _338._m13;
                        float3 _12546 = powr(fast::max(mix(float3(dot(_12533, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12533, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18065 = _16669;
                        _17920 = _16474 + ((_12546 * _16642) * _12028);
                        _17919 = _16473 + (((_12546 * _12028) * _15986.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11982 + _3626), _16404)), _16403.w));
                    }
                    _16481 = _16473;
                    _16476 = _16474;
                    _16475 = _9817;
                }
                else
                {
                    _16481 = float3(0.0);
                    _16476 = float3(0.0);
                    _16475 = float3(0.0);
                }
                float3 _16490;
                float3 _16491;
                float3 _16492;
                if (_9346 > 0.0)
                {
                    float3 _9384 = float3(_9346);
                    bool _12598;
                    if (_3641)
                    {
                        _12598 = (_1041._m7 & 120) == 0;
                    }
                    else
                    {
                        _12598 = _3641;
                    }
                    float3 _12601 = fast::normalize(_3621._m1);
                    float3 _16478;
                    _16478 = float3(0.0);
                    float3 _17921;
                    for (int _16477 = 0; _16477 < _338._m27; _16478 = _17921, _16477++)
                    {
                        float _12614 = dot(_338._m29[_16477]._m0.xyz, _12601);
                        float _16620;
                        if (_12598)
                        {
                            _16620 = fast::max(0.0, _12614);
                        }
                        else
                        {
                            _16620 = abs(_12614);
                        }
                        if (_16620 <= 0.0)
                        {
                            _17921 = _16478;
                            continue;
                        }
                        float _16622;
                        if (_338._m29[_16477]._m5 > 0.0)
                        {
                            _16622 = mix(1.0, _1814.sample(_1814Smplr, (((_3621._m0.xy + (_338._m41.xy * (_338._m41.z - _3621._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16477]._m5 * fast::clamp(1.0 - ((_3621._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16622 = 1.0;
                        }
                        float _16635;
                        if (_16622 > 0.0)
                        {
                            float _16625;
                            do
                            {
                                int _12730 = _338._m29[_16477]._m3 - 1;
                                if (_12730 < 0)
                                {
                                    _16625 = 1.0;
                                    break;
                                }
                                float4 _12811 = _338._m29[_16477]._m7[_12730] * float4(_3621._m0 + (_12601 * _338._m29[_16477]._m2[_12730 / 4][spvSMod(_12730, 4)]), 1.0);
                                float _12814 = _12811.x * 0.5;
                                float _12815 = _12814 + 0.5;
                                float _12818 = _12811.y * 0.5;
                                float _12819 = 0.5 - _12818;
                                float _12821 = _12811.z;
                                float _12839 = fast::min(fast::min(_12815, _12819), fast::min(0.5 - _12814, _12818 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12839, 0.0) || _12839 < 0.0))
                                {
                                    _16625 = 1.0;
                                    break;
                                }
                                float4 _12766 = float4(_12815, _12819, float(_338._m29[_16477]._m4 + _12730), _12821);
                                float _12768 = _1929.sample_compare(_1929Smplr, _12766.xy, uint(rint(_12766.z)), _12821);
                                float _16624;
                                if (_338._m29[_16477]._m6 > 0.0)
                                {
                                    _16624 = mix(1.0, _12768, fast::clamp(_12839 / _338._m29[_16477]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16624 = _12768;
                                }
                                _16625 = _16624;
                                break;
                            } while(false);
                            _16635 = _16622 * _16625;
                        }
                        else
                        {
                            _16635 = _16622;
                        }
                        float3 _12861 = (_338._m29[_16477]._m1.xyz * _338._m29[_16477]._m1.w) * _338._m13;
                        _17921 = _16478 + ((powr(fast::max(mix(float3(dot(_12861, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12861, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16620) * _16635);
                    }
                    _16492 = mix(_16475, _3621._m9, _9384);
                    _16491 = mix(_16476, _3621._m10 + _16478, _9384);
                    _16490 = _16481 * (1.0 - _9346);
                }
                else
                {
                    _16492 = _16475;
                    _16491 = _16476;
                    _16490 = _16481;
                }
                float _16543;
                do
                {
                    if (_338._m42.x <= 0.0)
                    {
                        _16543 = 1.0;
                        break;
                    }
                    float _16539;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16539 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16539 = gl_FragCoord.z;
                    }
                    float _12930 = (_338._m9.x * _338._m9.y) / ((_16539 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _12933 = int2(_1542.get_width(), _1542.get_height());
                    float2 _12945 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_12933)) - float2(0.5);
                    int2 _12948 = int2(floor(_12945));
                    float2 _12952 = _12945 - float2(_12948);
                    float _12955 = (0.02999999932944774627685546875 * _12930) + 0.0500000007450580596923828125;
                    float _16541;
                    float _16542;
                    _16542 = 0.0;
                    _16541 = 0.0;
                    for (int _16540 = 0; _16540 < 4; )
                    {
                        int2 _12965 = int2(_16540 & 1, _16540 >> 1);
                        float4 _12975 = _1542.read(uint2(clamp(_12948 + _12965, int2(0), _12933 - int2(1))), 0);
                        float2 _12982 = mix(float2(1.0) - _12952, _12952, float2(_12965));
                        float _12988 = (_12975.y - _12930) / _12955;
                        float _12998 = 1.0 + (_12988 * _12988);
                        float _13004 = ((_12982.x * _12982.y) + 0.001000000047497451305389404296875) / (_12998 * _12998);
                        _16542 += _13004;
                        _16541 += (_12975.x * _13004);
                        _16540++;
                        continue;
                    }
                    _16543 = _16541 / _16542;
                    break;
                } while(false);
                float4 _3942 = out.m_3615;
                float3 _13043 = powr(fast::max((powr(fast::max(_3942.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16492 * (1.0 - (in.m_3456 * _338._m16))) * _16543) + _16491, float3(_1041._m19))) + (_16490 * _1041._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3615.x = _13043.x;
                out.m_3615.y = _13043.y;
                out.m_3615.z = _13043.z;
            }
            if ((_1041._m14 & 262144) == 262144)
            {
                float4 _3968 = out.m_3615;
                float3 _3970 = _3968.xyz + (_16275.xyz * _1041._m20);
                out.m_3615.x = _3970.x;
                out.m_3615.y = _3970.y;
                out.m_3615.z = _3970.z;
            }
            float4 _3978 = out.m_3615;
            float4 _16618;
            do
            {
                float _13176 = _338._m6.w * _338._m34;
                float3 _13250 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _13251 = -_13250;
                float _13203 = _13251.z;
                float _13207 = fast::min(_13203, _3621._m0.z);
                float _13211 = fast::max(_13203, _3621._m0.z);
                float _13214 = _13211 - _13207;
                float _16595;
                if (_13214 > 1.0)
                {
                    _16595 = ((fast::min(_13211, _338._m35) - fast::min(_13207, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_13207, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_13211, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _13214;
                }
                else
                {
                    _16595 = exp((-fast::max((0.5 * (_13207 + _13211)) - _338._m35, 0.0)) / _338._m37);
                }
                float _13190 = _13176 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3631 * mix(_16595, 1.0, _338._m36));
                float _16600;
                do
                {
                    if (_338._m6.w <= 0.0)
                    {
                        _16600 = 0.0;
                        break;
                    }
                    float _16596;
                    do
                    {
                        if (_338._m28.y <= 0.0)
                        {
                            _16596 = 0.0;
                            break;
                        }
                        _16596 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_13251, _3621._m0));
                        break;
                    } while(false);
                    float _16599;
                    do
                    {
                        if (_338._m7.w <= 0.0)
                        {
                            _16599 = 0.0;
                            break;
                        }
                        float _16598;
                        _16598 = 0.0;
                        for (int _16597 = 0; _16597 < 16; )
                        {
                            float2 _13418 = mix(_13251.xy, _3621._m0.xy, float2((float(_16597) + 0.5) * 0.0625));
                            float2 _13429 = fast::min(_13418 - _338._m8.xy, _338._m8.zw - _13418);
                            _16598 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_13429.x, _13429.y)));
                            _16597++;
                            continue;
                        }
                        _16599 = 1.0 - exp(-(((_16598 * 0.375) * distance(_13251.xy, _3621._m0.xy)) / _338._m7.w));
                        break;
                    } while(false);
                    _16600 = _338._m6.w * fast::max(_16596, _16599);
                    break;
                } while(false);
                float _16607;
                if ((_1041._m14 & 16777216) == 16777216)
                {
                    _16607 = 1.0 - smoothstep(_1041._m24, _1041._m25, _3631);
                }
                else
                {
                    _16607 = 1.0;
                }
                if ((_1041._m14 & 67108864) == 67108864)
                {
                    float3 _13085 = mix(_3978.xyz, _338._m6.xyz, float3(_13190));
                    float4 _16226;
                    _16226.x = _13085.x;
                    _16226.y = _13085.y;
                    _16226.z = _13085.z;
                    float3 _13469 = fast::normalize(_3621._m0 + _13250);
                    float4 _13503 = _911.sample(_911Smplr, float3(-_13469.x, _13469.yz));
                    float _13526 = fast::max(dot(_13469, _338._m31.xyz), 0.0);
                    float _13530 = 1.0 - abs(_13469.z);
                    float _16613;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16613 = 0.0;
                            break;
                        }
                        float3 _13585 = fast::normalize(_13469);
                        float _13587 = _13585.z;
                        float _16612;
                        if (_13587 > 0.0)
                        {
                            _16612 = fast::clamp((fast::max(_338._m35 - _13203, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13203, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13587 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16612 = 1.0;
                        }
                        _16613 = (_13176 * (1.0 - smoothstep(0.0, _338._m7.z, _13587))) * mix(_16612, 1.0, _338._m36);
                        break;
                    } while(false);
                    _16618 = float4(mix(_16226.xyz, mix((_13503.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13526 * _13526) * _13526) * _13526) * _13530) * _13530) + (0.5 * powr(_13526, 64.0)))), _338._m6.xyz, float3(fast::max(_16613, _338._m6.w * _338._m30.w))), float3(_16600)), _3978.w * _16607);
                    break;
                }
                float4 _16619;
                if (_1041._m26 < 0.0)
                {
                    if (_16607 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13126 = mix(_3978.xyz, _338._m6.xyz, float3(_13190));
                    float4 _16248 = _3978;
                    _16248.x = _13126.x;
                    _16248.y = _13126.y;
                    _16248.z = _13126.z;
                    float3 _13670 = fast::normalize(_3621._m0 + _13250);
                    float4 _13704 = _911.sample(_911Smplr, float3(-_13670.x, _13670.yz));
                    float _13727 = fast::max(dot(_13670, _338._m31.xyz), 0.0);
                    float _13731 = 1.0 - abs(_13670.z);
                    float _16609;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16609 = 0.0;
                            break;
                        }
                        float3 _13786 = fast::normalize(_13670);
                        float _13788 = _13786.z;
                        float _16608;
                        if (_13788 > 0.0)
                        {
                            _16608 = fast::clamp((fast::max(_338._m35 - _13203, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13203, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13788 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16608 = 1.0;
                        }
                        _16609 = (_13176 * (1.0 - smoothstep(0.0, _338._m7.z, _13788))) * mix(_16608, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _13139 = mix(_16248.xyz, mix((_13704.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13727 * _13727) * _13727) * _13727) * _13731) * _13731) + (0.5 * powr(_13727, 64.0)))), _338._m6.xyz, float3(fast::max(_16609, _338._m6.w * _338._m30.w))), float3(_16600));
                    float4 _16261 = _16248;
                    _16261.x = _13139.x;
                    _16261.y = _13139.y;
                    _16261.z = _13139.z;
                    _16619 = _16261;
                }
                else
                {
                    _16619 = mix(float4(_1041._m26, _1041._m26, _1041._m26, _1041._m27), _3978, float4(((1.0 - _13190) * (1.0 - _16600)) * _16607));
                }
                _16618 = _16619;
                break;
            } while(false);
            out.m_3615 = _16618;
        }
        if (_338._m26 == 1)
        {
            float3 _17404;
            do
            {
                int3 _13915 = clamp(int3(floor(((_3621._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                int _13942 = (((((_13915.z * int(_338._m5._m3.y)) + _13915.y) * int(_338._m5._m3.x)) + _13915.x) * 2) + 1;
                if (_1391._m0[_13942] < 3)
                {
                    _17404 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_13942] < 6)
                    {
                        _17404 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_13942] < 9)
                        {
                            _17404 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17404 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3615.x = _17404.x;
            out.m_3615.y = _17404.y;
            out.m_3615.z = _17404.z;
        }
        break;
    } while(false);
    return out;
}


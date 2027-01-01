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

struct _1363
{
    int _m0[1];
};

struct _1380
{
    int _m0[1];
};

struct _3057
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3059
{
    int _m0;
    _3057 _m1[1];
};

struct _3089
{
    int _m0;
    _3057 _m1[1];
};

struct _3096
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18190 = {};
constant float3 _18194 = {};
constant float4 _18204 = {};
constant float4 _20615 = {};

constant spvUnsafeArray<float2, 16> _2458 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3909 [[color(0)]];
    float m_3897 [[color(1)]];
};

struct main0_in
{
    float3 m_3975_m0 [[user(locn0)]];
    float3 m_3975_m1 [[user(locn1)]];
    float3 m_3975_m2 [[user(locn2)]];
    float3 m_3975_m3 [[user(locn3)]];
    float3 m_3975_m4 [[user(locn4)]];
    float3 m_3975_m5 [[user(locn5)]];
    float2 m_3975_m6 [[user(locn6)]];
    float3 m_3975_m7 [[user(locn7)]];
    float4 m_3975_m8 [[user(locn8)]];
    float3 m_3975_m9 [[user(locn9)]];
    float3 m_3975_m10 [[user(locn10)]];
    float m_3975_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _348& _350 [[buffer(0)]], constant _3096& _3098 [[buffer(1)]], constant _1049& _1051 [[buffer(2)]], const device _3059& _3061 [[buffer(3)]], const device _3089& _3091 [[buffer(4)]], const device _1363& _1365 [[buffer(5)]], const device _1380& _1382 [[buffer(6)]], texture2d_array<float> _1027 [[texture(0)]], depth2d<float> _2191 [[texture(1)]], depth2d<float> _2202 [[texture(2)]], depth2d<float> _2213 [[texture(3)]], depth2d<float> _2224 [[texture(4)]], depth2d<float> _2235 [[texture(5)]], depth2d<float> _2242 [[texture(6)]], texture3d<float> _1439 [[texture(7)]], texture3d<float> _1454 [[texture(8)]], texturecube<float> _922 [[texture(9)]], texture2d<float> _1175 [[texture(10)]], texture2d<float> _1179 [[texture(11)]], texture2d<float> _4256 [[texture(12)]], texture2d_array<float> _3956 [[texture(13)]], depth2d_array<float> _1749 [[texture(14)]], texture2d<float> _1633 [[texture(15)]], sampler _1027Smplr [[sampler(0)]], sampler _2191Smplr [[sampler(1)]], sampler _2202Smplr [[sampler(2)]], sampler _2213Smplr [[sampler(3)]], sampler _2224Smplr [[sampler(4)]], sampler _2235Smplr [[sampler(5)]], sampler _2242Smplr [[sampler(6)]], sampler _1439Smplr [[sampler(7)]], sampler _1454Smplr [[sampler(8)]], sampler _922Smplr [[sampler(9)]], sampler _1175Smplr [[sampler(10)]], sampler _1179Smplr [[sampler(11)]], sampler _4256Smplr [[sampler(12)]], sampler _3956Smplr [[sampler(13)]], sampler _1749Smplr [[sampler(14)]], sampler _1633Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3975 = {};
    _3975._m0 = in.m_3975_m0;
    _3975._m1 = in.m_3975_m1;
    _3975._m2 = in.m_3975_m2;
    _3975._m3 = in.m_3975_m3;
    _3975._m4 = in.m_3975_m4;
    _3975._m5 = in.m_3975_m5;
    _3975._m6 = in.m_3975_m6;
    _3975._m7 = in.m_3975_m7;
    _3975._m8 = in.m_3975_m8;
    _3975._m9 = in.m_3975_m9;
    _3975._m10 = in.m_3975_m10;
    _3975._m11 = in.m_3975_m11;
    do
    {
        out.m_3897 = gl_FragCoord.z;
        if (_350._m25 != 0)
        {
            out.m_3909 = float4(1.0);
            break;
        }
        bool _3914 = _1051._m13 == 0;
        bool _3922;
        if (_3914)
        {
            _3922 = (_1051._m7 & 24576) != 0;
        }
        else
        {
            _3922 = _3914;
        }
        bool _3929;
        if (_3922)
        {
            _3929 = (_1051._m7 & 112) == 0;
        }
        else
        {
            _3929 = _3922;
        }
        bool _3935;
        if (_3929)
        {
            _3935 = _3098._m2 >= 0;
        }
        else
        {
            _3935 = _3929;
        }
        if (_3935)
        {
            float2 _3946 = gl_FragCoord.xy / float2(_350._m0.zw);
            float2 _20142;
            if (_3098._m3 != 0)
            {
                float2 _17567 = _3946;
                _17567.x = 1.0 - _3946.x;
                _20142 = _17567;
            }
            else
            {
                _20142 = _3946;
            }
            float3 _3964 = float3(_20142, float(_3098._m2));
            out.m_3909 = float4(_3956.sample(_3956Smplr, _3964.xy, uint(rint(_3964.z))).xyz, 1.0);
            break;
        }
        float _4631;
        float3 _3980 = fast::normalize(-_3975._m2);
        float _3985 = length(_3975._m2);
        float2 _3992;
        _3992.x = _1027.calculate_clamped_lod(_1027Smplr, _3975._m6);
        _3992.y = _1027.calculate_unclamped_lod(_1027Smplr, _3975._m6);
        float2 _18242;
        do
        {
            _4631 = _1051._m11;
            if (_4631 == 0.0)
            {
                _18242 = _3975._m6;
                break;
            }
            float _4830 = 1.0 - fast::clamp((_3985 - _350._m17) * 0.001953125, 0.0, 1.0);
            if (_4830 <= 0.0)
            {
                _18242 = _3975._m6;
                break;
            }
            float3 _4663 = fast::normalize(_3980 * float3x3(_3975._m4, _3975._m5, _3975._m3));
            float2 _4676 = ((_4663.xy / float2(fast::max(_4663.z, 0.100000001490116119384765625))) * _4631) * _4631;
            float _4682 = length(_4676) / exp2(_3992.y);
            float _4686 = fast::clamp((_4682 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4830;
            if (_4686 <= 0.0)
            {
                _18242 = _3975._m6;
                break;
            }
            float _4706 = fast::clamp(ceil(((_4682 * _4686) * 2.0) * _350._m20), 1.0, 64.0 * _350._m20);
            float2 _4716 = (_4676 * _4686) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy));
            float2 _4719 = _4716 / float2(_4706);
            float _4721 = 1.0 / _4706;
            float2 _4731 = _3975._m6 + (_4716 * (1.0 - _1051._m12));
            float3 _4855 = float3(_4731, 1.0);
            float _4848 = 1.0 - _1027.sample(_1027Smplr, _4855.xy, uint(rint(_4855.z)), level(_3992.y)).w;
            float _18228;
            float _18229;
            float _18232;
            float _18234;
            float2 _18238;
            float2 _18240;
            float2 _18240_copy;
            _18240 = _4731;
            _18238 = _4731;
            _18234 = 0.0;
            _18232 = _4848;
            _18229 = _4848;
            _18228 = 0.0;
            for (int _18227 = 0; (_18227 < int(_4706)) && (_18228 < _18229); )
            {
                float2 _4755 = _18240 - _4719;
                float3 _4873 = float3(_4755, 1.0);
                _18240_copy = _18240;
                _18240 = _4755;
                _18238 = _18240_copy;
                _18234 = _18228;
                _18232 = _18229;
                _18229 = 1.0 - _1027.sample(_1027Smplr, _4873.xy, uint(rint(_4873.z)), level(_3992.y)).w;
                _18228 += _4721;
                _18227++;
                continue;
            }
            float _18231;
            float _18233;
            float _18235;
            float _18236;
            float2 _18237;
            float2 _18239;
            _18239 = _18240;
            _18237 = _18238;
            _18236 = _18228;
            _18235 = _18229;
            _18233 = _18234;
            _18231 = _18232;
            for (int _18230 = 0; _18230 < _350._m22; )
            {
                float2 _4776 = _18237 + _18239;
                float2 _4777 = _4776 * 0.5;
                float _4780 = _18233 + _18236;
                float _4781 = _4780 * 0.5;
                float3 _4891 = float3(_4777, 1.0);
                float _4884 = 1.0 - _1027.sample(_1027Smplr, _4891.xy, uint(rint(_4891.z)), level(_3992.y)).w;
                bool _4788 = _4781 < _4884;
                bool2 _20617 = bool2(_4788);
                _18239 = select(_4777, _18239, _20617);
                _18237 = select(_18237, _4777, _20617);
                _18236 = _4788 ? _18236 : _4781;
                _18235 = _4788 ? _18235 : _4884;
                _18233 = _4788 ? _4781 : _18233;
                _18231 = _4788 ? _4884 : _18231;
                _18230++;
                continue;
            }
            float _4804 = _18231 - _18233;
            _18242 = mix(_18237, _18239, float2(fast::clamp(_4804 / fast::max(_4804 - (_18235 - _18236), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3914)
        {
            float3 _4901 = float3(_18242, 0.0);
            float4 _4902 = _1027.sample(_1027Smplr, _4901.xy, uint(rint(_4901.z)));
            float4 _19344;
            if (_350._m26 == 2)
            {
                float3 _19342;
                do
                {
                    int3 _4962 = clamp(int3(floor(((_3975._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                    int _4989 = (((((_4962.z * int(_350._m5._m3.y)) + _4962.y) * int(_350._m5._m3.x)) + _4962.x) * 2) + 1;
                    if (_1365._m0[_4989] < 3)
                    {
                        _19342 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1365._m0[_4989] < 6)
                        {
                            _19342 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1365._m0[_4989] < 9)
                            {
                                _19342 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19342 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4911 = _19342 * (0.5 + dot(_4902.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17573 = _4902;
                _17573.x = _4911.x;
                _17573.y = _4911.y;
                _17573.z = _4911.z;
                _19344 = _17573;
            }
            else
            {
                _19344 = _4902;
            }
            out.m_3909 = _19344;
            out.m_3909 *= _3975._m8;
            float _5008 = _3985 - _350._m17;
            float _5010 = fast::clamp(_5008 * 0.0078125, 0.0, 1.0);
            float3 _19447;
            float3 _19448;
            float3 _19453;
            float4 _19468;
            float3 _19472;
            if (_5010 < 1.0)
            {
                float4 _19375;
                float3 _19376;
                if ((_1051._m13 & 131072) == 131072)
                {
                    _19376 = fast::normalize(_3975._m3);
                    _19375 = float4(_19344.xyz, powr(1.0 + _1051._m10, 4.0));
                }
                else
                {
                    float3 _5142 = float3(_18242, 1.0);
                    float3 _5153 = float3(_1051._m9, _1051._m9, 1.0);
                    float3 _5176 = float3(_18242, 2.0);
                    float4 _5177 = _1027.sample(_1027Smplr, _5176.xy, uint(rint(_5176.z)));
                    float2 _5198;
                    _5198.x = _1027.calculate_clamped_lod(_1027Smplr, _18242);
                    _5198.y = _1027.calculate_unclamped_lod(_1027Smplr, _18242);
                    float _5220 = powr(1.0 + (_1051._m10 * _5177.w), 4.0);
                    _19376 = fast::normalize(float3x3(_3975._m4, _3975._m5, _3975._m3) * (((_1027.sample(_1027Smplr, _5142.xy, uint(rint(_5142.z))).xyz * 2.0) - float3(1.0)) * _5153));
                    _19375 = float4(_5177.xyz, _5220 * fast::min(1.0 / (1.0 + (_5220 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _5142.xy, uint(rint(_5142.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5153), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5220 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _5142.xy, uint(rint(_5142.z)), level(fast::max(1.0, _5198.x))).xyz * 2.0) - float3(1.0)) * _5153), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5276 = powr(fast::max(_19375.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5129 = _5276.x;
                float4 _17580 = _19375;
                _17580.x = _5129;
                float _5131 = _5276.y;
                _17580.y = _5131;
                float _5133 = _5276.z;
                _17580.z = _5133;
                float _5284 = fract(sin(dot(_3975._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5022 = sin(_5284);
                float _5024 = cos(_5284);
                float3 _5399 = fast::normalize(_3975._m1);
                float _5420 = 0.5 * _5399.z;
                float4 _5458 = _1454.sample(_1454Smplr, _3975._m7);
                float4 _5465 = _1454.sample(_1454Smplr, _3975._m7);
                float _5430 = fast::max(0.25, _5458.y) * (1.0 - (_5465.x * _350._m16));
                float3 _19378;
                _19378 = float3(0.0);
                for (int _19377 = 0; _19377 < _350._m27; )
                {
                    float3 _5518 = (_350._m29[_19377]._m1.xyz * _350._m29[_19377]._m1.w) * _350._m13;
                    _19378 += (powr(fast::max(mix(float3(dot(_5518, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5518, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_350._m29[_19377]._m0.z, 0.0));
                    _19377++;
                    continue;
                }
                float3 _5453 = (powr(fast::max((powr(float3(2.0) + _922.sample(_922Smplr, _5399, level(6.0)).xyz, float3(2.0)) * float3(_350._m12)) * _5430, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5420)) + (((_19378 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5430), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5420));
                float3 _19390;
                float3 _19393;
                if (_350._m23 == 0)
                {
                    int3 _5559 = clamp(int3(floor(((_3975._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                    int _5580 = ((((_5559.z * int(_350._m5._m3.y)) + _5559.y) * int(_350._m5._m3.x)) + _5559.x) * 2;
                    int _5586 = _5580 + 1;
                    float3 _19391;
                    float3 _19394;
                    _19394 = float3(0.0);
                    _19391 = float3(0.0);
                    float3 _20110;
                    float3 _20111;
                    for (int _19379 = 0; _19379 < _1365._m0[_5586]; _19394 = _20111, _19391 = _20110, _19379++)
                    {
                        int _5329 = _1365._m0[_5580] + _19379;
                        do
                        {
                            float3 _5627 = _3061._m1[_1382._m0[_5329]]._m0.xyz - _3975._m0;
                            float _5636 = fast::clamp(1.0 - (length(_5627) / _3061._m1[_1382._m0[_5329]]._m0.w), 0.0, 1.0);
                            if (_5636 <= 0.0)
                            {
                                _20111 = _19394;
                                _20110 = _19391;
                                break;
                            }
                            float3 _5650 = fast::normalize(_350._m2 * float4(_5627, 0.0)).xyz;
                            bool _5661 = _1051._m13 != 0;
                            float _5665 = dot(_5650, _19376);
                            float _19926;
                            if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _5661)
                            {
                                _19926 = abs(_5665);
                            }
                            else
                            {
                                _19926 = fast::max(0.0, _5665);
                            }
                            if ((_5636 * _19926) <= 0.0)
                            {
                                _20111 = _19394;
                                _20110 = _19391;
                                break;
                            }
                            float3 _5758 = (_3061._m1[_1382._m0[_5329]]._m1.xyz * _3061._m1[_1382._m0[_5329]]._m1.w) * _350._m13;
                            float3 _5771 = powr(fast::max(mix(float3(dot(_5758, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5758, float3(_350._m14)) * _5636, float3(0.0)), float3(2.2000000476837158203125));
                            float _19984;
                            do
                            {
                                if (_3061._m1[_1382._m0[_5329]]._m2.x < 0.0)
                                {
                                    _19984 = 1.0;
                                    break;
                                }
                                float2 _5834 = float2(int2(_2191.get_width(), _2191.get_height()));
                                float2 _5841 = _3061._m1[_1382._m0[_5329]]._m2 / _5834;
                                float3 _5851 = _3975._m0 - _3061._m1[_1382._m0[_5329]]._m0.xyz;
                                float _5863 = ((_3061._m1[_1382._m0[_5329]]._m0.w * 3.0) * (length(_5851) / _3061._m1[_1382._m0[_5329]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5885 = (_3975._m0 + ((_3975._m1 * _5863) * (1.0 - fast::max(dot(_3975._m1, fast::normalize(-_5851)), 0.0)))) - _3061._m1[_1382._m0[_5329]]._m0.xyz;
                                float _5891 = length(_5885) / _3061._m1[_1382._m0[_5329]]._m0.w;
                                float3 _6022 = abs(_5885);
                                float _6024 = _6022.x;
                                float _6026 = _6022.y;
                                bool _6027 = _6024 >= _6026;
                                bool _6035;
                                if (_6027)
                                {
                                    _6035 = _6024 >= _6022.z;
                                }
                                else
                                {
                                    _6035 = _6027;
                                }
                                int _19929;
                                if (_6035)
                                {
                                    _19929 = (_5885.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6061 = _6026 >= _6024;
                                    bool _6069;
                                    if (_6061)
                                    {
                                        _6069 = _6026 >= _6022.z;
                                    }
                                    else
                                    {
                                        _6069 = _6061;
                                    }
                                    int _19931;
                                    if (_6069)
                                    {
                                        _19931 = (_5885.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19931 = (_5885.z > 0.0) ? 4 : 5;
                                    }
                                    _19929 = _19931;
                                }
                                float3 _19934;
                                float3 _19939;
                                if (_19929 == 0)
                                {
                                    _19939 = float3(0.0, -1.0, 0.0);
                                    _19934 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19935;
                                    float3 _19940;
                                    if (_19929 == 1)
                                    {
                                        _19940 = float3(0.0, -1.0, 0.0);
                                        _19935 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19936;
                                        float3 _19941;
                                        if (_19929 == 2)
                                        {
                                            _19941 = float3(0.0, 0.0, 1.0);
                                            _19936 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6133 = _19929 == 3;
                                            float3 _19937;
                                            if (_6133)
                                            {
                                                _19937 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19937 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19929 == 4));
                                            }
                                            _19941 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6133));
                                            _19936 = _19937;
                                        }
                                        _19940 = _19941;
                                        _19935 = _19936;
                                    }
                                    _19939 = _19940;
                                    _19934 = _19935;
                                }
                                float2 _5903 = float2(0.5) / _5834;
                                float2 _5906 = _5841 + _5903;
                                float2 _5912 = (_5841 + float2(0.03125)) - _5903;
                                float _5919 = _5636 * fast::clamp(1.0 - (_3985 * 0.00048828125), 0.0, 1.0);
                                int _19944;
                                if (_5919 > 0.300000011920928955078125)
                                {
                                    _19944 = 1;
                                }
                                else
                                {
                                    _19944 = (_5919 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5932 = max(1, (_350._m18 / _19944));
                                float _19946;
                                _19946 = 0.0;
                                float _6006;
                                for (int _19945 = 0; _19945 < _5932; _19946 = _6006, _19945++)
                                {
                                    float3 _5978 = _5885 + (((_19934 * ((_5024 * _2458[_19945].x) - (_5022 * _2458[_19945].y))) - (_19939 * ((_5022 * _2458[_19945].x) + (_5024 * _2458[_19945].y)))) * _5863);
                                    float3 _6150 = abs(_5978);
                                    float _6152 = _6150.x;
                                    float _6154 = _6150.y;
                                    bool _6155 = _6152 >= _6154;
                                    bool _6163;
                                    if (_6155)
                                    {
                                        _6163 = _6152 >= _6150.z;
                                    }
                                    else
                                    {
                                        _6163 = _6155;
                                    }
                                    float _19947;
                                    float _19952;
                                    float _19957;
                                    int _19962;
                                    if (_6163)
                                    {
                                        bool _6169 = _5978.x > 0.0;
                                        float _19948;
                                        if (_6169)
                                        {
                                            _19948 = -_5978.z;
                                        }
                                        else
                                        {
                                            _19948 = _5978.z;
                                        }
                                        _19962 = _6169 ? 0 : 1;
                                        _19957 = _6152;
                                        _19952 = -_5978.y;
                                        _19947 = _19948;
                                    }
                                    else
                                    {
                                        bool _6189 = _6154 >= _6152;
                                        bool _6197;
                                        if (_6189)
                                        {
                                            _6197 = _6154 >= _6150.z;
                                        }
                                        else
                                        {
                                            _6197 = _6189;
                                        }
                                        float _19949;
                                        float _19954;
                                        float _19959;
                                        int _19964;
                                        if (_6197)
                                        {
                                            bool _6203 = _5978.y > 0.0;
                                            float _19955;
                                            if (_6203)
                                            {
                                                _19955 = _5978.z;
                                            }
                                            else
                                            {
                                                _19955 = -_5978.z;
                                            }
                                            _19964 = _6203 ? 2 : 3;
                                            _19959 = _6154;
                                            _19954 = _19955;
                                            _19949 = _5978.x;
                                        }
                                        else
                                        {
                                            bool _6221 = _5978.z > 0.0;
                                            float _19951;
                                            if (_6221)
                                            {
                                                _19951 = _5978.x;
                                            }
                                            else
                                            {
                                                _19951 = -_5978.x;
                                            }
                                            _19964 = _6221 ? 4 : 5;
                                            _19959 = _6150.z;
                                            _19954 = -_5978.y;
                                            _19949 = _19951;
                                        }
                                        _19962 = _19964;
                                        _19957 = _19959;
                                        _19952 = _19954;
                                        _19947 = _19949;
                                    }
                                    float2 _6246 = (float2(_19947, _19952) / float2(2.0 * _19957)) + float2(0.5);
                                    _6246.y = 1.0 - _6246.y;
                                    float3 _6002 = float3(fast::clamp(_5841 + (_6246 * float2(0.03125)), _5906, _5912), _5891);
                                    float _19967;
                                    do
                                    {
                                        if (_19962 == 0)
                                        {
                                            _19967 = _2191.sample_compare(_2191Smplr, _6002.xy, _5891);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19962 == 1)
                                            {
                                                _19967 = _2202.sample_compare(_2202Smplr, _6002.xy, _5891);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19962 == 2)
                                                {
                                                    _19967 = _2213.sample_compare(_2213Smplr, _6002.xy, _5891);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19962 == 3)
                                                    {
                                                        _19967 = _2224.sample_compare(_2224Smplr, _6002.xy, _5891);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19962 == 4)
                                                        {
                                                            _19967 = _2235.sample_compare(_2235Smplr, _6002.xy, _5891);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19967 = _2242.sample_compare(_2242Smplr, _6002.xy, _5891);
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
                                    _6006 = _19946 + _19967;
                                }
                                _19984 = _19946 / float(_5932);
                                break;
                            } while(false);
                            if (_19984 <= 0.0)
                            {
                                _20111 = _19394;
                                _20110 = _19391;
                                break;
                            }
                            bool _5698 = !_5661;
                            bool _5704;
                            if (_5698)
                            {
                                _5704 = _350._m19 != 0;
                            }
                            else
                            {
                                _5704 = _5698;
                            }
                            float _20097;
                            if (_5704)
                            {
                                float _20064;
                                do
                                {
                                    float3 _6340 = fast::normalize(float3(dot(_5650, _3975._m4), dot(_5650, _3975._m5), dot(_5650, _3975._m3)));
                                    float2 _6353 = ((_6340.xy / float2(fast::max(_6340.z, 0.100000001490116119384765625))) * _4631) * _4631;
                                    float _6359 = length(_6353) / exp2(_3992.y);
                                    float _6461 = fast::clamp((_6359 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6461 <= 0.0)
                                    {
                                        _20064 = 1.0;
                                        break;
                                    }
                                    float3 _6468 = float3(_18242, 1.0);
                                    float4 _6470 = _1027.sample(_1027Smplr, _6468.xy, uint(rint(_6468.z)), level(_3992.y));
                                    float _6471 = _6470.w;
                                    float _6372 = 1.0 - _6471;
                                    float _6375 = _6461 * _6372;
                                    float _6392 = fast::clamp(ceil(((_6359 * _6375) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                    float3 _6409 = float3((_6353 * _6375) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _6372) / float3(_6392);
                                    float _20059;
                                    float3 _20062;
                                    _20062 = float3(_18242, _6471);
                                    _20059 = 0.0;
                                    int _20058 = 0;
                                    for (;;)
                                    {
                                        bool _6421 = _20058 < int(_6392);
                                        bool _6427;
                                        if (_6421)
                                        {
                                            _6427 = (_20059 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6427 = _6421;
                                        }
                                        if (_6427)
                                        {
                                            float3 _6431 = _20062 + _6409;
                                            float3 _6478 = float3(_6431.xy, 1.0);
                                            _20062 = _6431;
                                            _20059 = fast::max(_20059, _1027.sample(_1027Smplr, _6478.xy, uint(rint(_6478.z)), level(_3992.y)).w - _6431.z);
                                            _20058++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20064 = fast::clamp(1.0 - (_20059 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5711 = _19984 * _20064;
                                if (_5711 <= 0.0)
                                {
                                    _20111 = _19394;
                                    _20110 = _19391;
                                    break;
                                }
                                _20097 = _5711;
                            }
                            else
                            {
                                _20097 = _19984;
                            }
                            float3 _6496 = fast::normalize(_5650 + _3980);
                            float _6507 = 1.0 - fast::clamp(dot(_6496, _3980), 0.0, 1.0);
                            float _6510 = _6507 * _6507;
                            _20111 = _19394 + ((_5771 * _19926) * _20097);
                            _20110 = _19391 + (((_5771 * _20097) * (_17580.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5129, fast::max(_5131, _5133)), 0.0, 1.0)) - _17580.xyz) * ((_6510 * _6510) * _6507)))) * ((((_19375.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_6496, _19376)), _19375.w)) * _19926));
                            break;
                        } while(false);
                    }
                    _19393 = _19394;
                    _19390 = _19391;
                }
                else
                {
                    _19393 = float3(0.0);
                    _19390 = float3(0.0);
                }
                float3 _19389;
                float3 _19392;
                _19392 = _19393;
                _19389 = _19390;
                spvUnsafeArray<uint4, 4> _5297;
                float3 _20331;
                float3 _20332;
                for (int _19380 = 0; _19380 < _3091._m0; _19392 = _20332, _19389 = _20331, _19380++)
                {
                    _5297[0] = _3098._m1[0u];
                    _5297[1] = _3098._m1[1u];
                    _5297[2] = _3098._m1[2u];
                    _5297[3] = _3098._m1[3u];
                    if ((_5297[_19380 >> 7][(_19380 >> 5) & 3] & (1u << uint(_19380 & 31))) != 0u)
                    {
                        float3 _19893;
                        float3 _19894;
                        do
                        {
                            float3 _6598 = _3091._m1[_19380]._m0.xyz - _3975._m0;
                            float _6607 = fast::clamp(1.0 - (length(_6598) / _3091._m1[_19380]._m0.w), 0.0, 1.0);
                            if (_6607 <= 0.0)
                            {
                                _19894 = _19392;
                                _19893 = _19389;
                                break;
                            }
                            float3 _6621 = fast::normalize(_350._m2 * float4(_6598, 0.0)).xyz;
                            bool _6632 = _1051._m13 != 0;
                            float _6636 = dot(_6621, _19376);
                            float _19709;
                            if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _6632)
                            {
                                _19709 = abs(_6636);
                            }
                            else
                            {
                                _19709 = fast::max(0.0, _6636);
                            }
                            if ((_6607 * _19709) <= 0.0)
                            {
                                _19894 = _19392;
                                _19893 = _19389;
                                break;
                            }
                            float3 _6729 = (_3091._m1[_19380]._m1.xyz * _3091._m1[_19380]._m1.w) * _350._m13;
                            float3 _6742 = powr(fast::max(mix(float3(dot(_6729, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6729, float3(_350._m14)) * _6607, float3(0.0)), float3(2.2000000476837158203125));
                            float _19767;
                            do
                            {
                                if (_3091._m1[_19380]._m2.x < 0.0)
                                {
                                    _19767 = 1.0;
                                    break;
                                }
                                float2 _6805 = float2(int2(_2191.get_width(), _2191.get_height()));
                                float2 _6812 = _3091._m1[_19380]._m2 / _6805;
                                float3 _6822 = _3975._m0 - _3091._m1[_19380]._m0.xyz;
                                float _6834 = ((_3091._m1[_19380]._m0.w * 3.0) * (length(_6822) / _3091._m1[_19380]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6856 = (_3975._m0 + ((_3975._m1 * _6834) * (1.0 - fast::max(dot(_3975._m1, fast::normalize(-_6822)), 0.0)))) - _3091._m1[_19380]._m0.xyz;
                                float _6862 = length(_6856) / _3091._m1[_19380]._m0.w;
                                float3 _6993 = abs(_6856);
                                float _6995 = _6993.x;
                                float _6997 = _6993.y;
                                bool _6998 = _6995 >= _6997;
                                bool _7006;
                                if (_6998)
                                {
                                    _7006 = _6995 >= _6993.z;
                                }
                                else
                                {
                                    _7006 = _6998;
                                }
                                int _19712;
                                if (_7006)
                                {
                                    _19712 = (_6856.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7032 = _6997 >= _6995;
                                    bool _7040;
                                    if (_7032)
                                    {
                                        _7040 = _6997 >= _6993.z;
                                    }
                                    else
                                    {
                                        _7040 = _7032;
                                    }
                                    int _19714;
                                    if (_7040)
                                    {
                                        _19714 = (_6856.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19714 = (_6856.z > 0.0) ? 4 : 5;
                                    }
                                    _19712 = _19714;
                                }
                                float3 _19717;
                                float3 _19722;
                                if (_19712 == 0)
                                {
                                    _19722 = float3(0.0, -1.0, 0.0);
                                    _19717 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19718;
                                    float3 _19723;
                                    if (_19712 == 1)
                                    {
                                        _19723 = float3(0.0, -1.0, 0.0);
                                        _19718 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19719;
                                        float3 _19724;
                                        if (_19712 == 2)
                                        {
                                            _19724 = float3(0.0, 0.0, 1.0);
                                            _19719 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7104 = _19712 == 3;
                                            float3 _19720;
                                            if (_7104)
                                            {
                                                _19720 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19720 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19712 == 4));
                                            }
                                            _19724 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7104));
                                            _19719 = _19720;
                                        }
                                        _19723 = _19724;
                                        _19718 = _19719;
                                    }
                                    _19722 = _19723;
                                    _19717 = _19718;
                                }
                                float2 _6874 = float2(0.5) / _6805;
                                float2 _6877 = _6812 + _6874;
                                float2 _6883 = (_6812 + float2(0.03125)) - _6874;
                                float _6890 = _6607 * fast::clamp(1.0 - (_3985 * 0.00048828125), 0.0, 1.0);
                                int _19727;
                                if (_6890 > 0.300000011920928955078125)
                                {
                                    _19727 = 1;
                                }
                                else
                                {
                                    _19727 = (_6890 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6903 = max(1, (_350._m18 / _19727));
                                float _19729;
                                _19729 = 0.0;
                                float _6977;
                                for (int _19728 = 0; _19728 < _6903; _19729 = _6977, _19728++)
                                {
                                    float3 _6949 = _6856 + (((_19717 * ((_5024 * _2458[_19728].x) - (_5022 * _2458[_19728].y))) - (_19722 * ((_5022 * _2458[_19728].x) + (_5024 * _2458[_19728].y)))) * _6834);
                                    float3 _7121 = abs(_6949);
                                    float _7123 = _7121.x;
                                    float _7125 = _7121.y;
                                    bool _7126 = _7123 >= _7125;
                                    bool _7134;
                                    if (_7126)
                                    {
                                        _7134 = _7123 >= _7121.z;
                                    }
                                    else
                                    {
                                        _7134 = _7126;
                                    }
                                    float _19730;
                                    float _19735;
                                    float _19740;
                                    int _19745;
                                    if (_7134)
                                    {
                                        bool _7140 = _6949.x > 0.0;
                                        float _19731;
                                        if (_7140)
                                        {
                                            _19731 = -_6949.z;
                                        }
                                        else
                                        {
                                            _19731 = _6949.z;
                                        }
                                        _19745 = _7140 ? 0 : 1;
                                        _19740 = _7123;
                                        _19735 = -_6949.y;
                                        _19730 = _19731;
                                    }
                                    else
                                    {
                                        bool _7160 = _7125 >= _7123;
                                        bool _7168;
                                        if (_7160)
                                        {
                                            _7168 = _7125 >= _7121.z;
                                        }
                                        else
                                        {
                                            _7168 = _7160;
                                        }
                                        float _19732;
                                        float _19737;
                                        float _19742;
                                        int _19747;
                                        if (_7168)
                                        {
                                            bool _7174 = _6949.y > 0.0;
                                            float _19738;
                                            if (_7174)
                                            {
                                                _19738 = _6949.z;
                                            }
                                            else
                                            {
                                                _19738 = -_6949.z;
                                            }
                                            _19747 = _7174 ? 2 : 3;
                                            _19742 = _7125;
                                            _19737 = _19738;
                                            _19732 = _6949.x;
                                        }
                                        else
                                        {
                                            bool _7192 = _6949.z > 0.0;
                                            float _19734;
                                            if (_7192)
                                            {
                                                _19734 = _6949.x;
                                            }
                                            else
                                            {
                                                _19734 = -_6949.x;
                                            }
                                            _19747 = _7192 ? 4 : 5;
                                            _19742 = _7121.z;
                                            _19737 = -_6949.y;
                                            _19732 = _19734;
                                        }
                                        _19745 = _19747;
                                        _19740 = _19742;
                                        _19735 = _19737;
                                        _19730 = _19732;
                                    }
                                    float2 _7217 = (float2(_19730, _19735) / float2(2.0 * _19740)) + float2(0.5);
                                    _7217.y = 1.0 - _7217.y;
                                    float3 _6973 = float3(fast::clamp(_6812 + (_7217 * float2(0.03125)), _6877, _6883), _6862);
                                    float _19750;
                                    do
                                    {
                                        if (_19745 == 0)
                                        {
                                            _19750 = _2191.sample_compare(_2191Smplr, _6973.xy, _6862);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19745 == 1)
                                            {
                                                _19750 = _2202.sample_compare(_2202Smplr, _6973.xy, _6862);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19745 == 2)
                                                {
                                                    _19750 = _2213.sample_compare(_2213Smplr, _6973.xy, _6862);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19745 == 3)
                                                    {
                                                        _19750 = _2224.sample_compare(_2224Smplr, _6973.xy, _6862);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19745 == 4)
                                                        {
                                                            _19750 = _2235.sample_compare(_2235Smplr, _6973.xy, _6862);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19750 = _2242.sample_compare(_2242Smplr, _6973.xy, _6862);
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
                                    _6977 = _19729 + _19750;
                                }
                                _19767 = _19729 / float(_6903);
                                break;
                            } while(false);
                            if (_19767 <= 0.0)
                            {
                                _19894 = _19392;
                                _19893 = _19389;
                                break;
                            }
                            bool _6669 = !_6632;
                            bool _6675;
                            if (_6669)
                            {
                                _6675 = _350._m19 != 0;
                            }
                            else
                            {
                                _6675 = _6669;
                            }
                            float _19880;
                            if (_6675)
                            {
                                float _19847;
                                do
                                {
                                    float3 _7311 = fast::normalize(float3(dot(_6621, _3975._m4), dot(_6621, _3975._m5), dot(_6621, _3975._m3)));
                                    float2 _7324 = ((_7311.xy / float2(fast::max(_7311.z, 0.100000001490116119384765625))) * _4631) * _4631;
                                    float _7330 = length(_7324) / exp2(_3992.y);
                                    float _7432 = fast::clamp((_7330 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7432 <= 0.0)
                                    {
                                        _19847 = 1.0;
                                        break;
                                    }
                                    float3 _7439 = float3(_18242, 1.0);
                                    float4 _7441 = _1027.sample(_1027Smplr, _7439.xy, uint(rint(_7439.z)), level(_3992.y));
                                    float _7442 = _7441.w;
                                    float _7343 = 1.0 - _7442;
                                    float _7346 = _7432 * _7343;
                                    float _7363 = fast::clamp(ceil(((_7330 * _7346) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                    float3 _7380 = float3((_7324 * _7346) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _7343) / float3(_7363);
                                    float _19842;
                                    float3 _19845;
                                    _19845 = float3(_18242, _7442);
                                    _19842 = 0.0;
                                    int _19841 = 0;
                                    for (;;)
                                    {
                                        bool _7392 = _19841 < int(_7363);
                                        bool _7398;
                                        if (_7392)
                                        {
                                            _7398 = (_19842 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7398 = _7392;
                                        }
                                        if (_7398)
                                        {
                                            float3 _7402 = _19845 + _7380;
                                            float3 _7449 = float3(_7402.xy, 1.0);
                                            _19845 = _7402;
                                            _19842 = fast::max(_19842, _1027.sample(_1027Smplr, _7449.xy, uint(rint(_7449.z)), level(_3992.y)).w - _7402.z);
                                            _19841++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19847 = fast::clamp(1.0 - (_19842 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6682 = _19767 * _19847;
                                if (_6682 <= 0.0)
                                {
                                    _19894 = _19392;
                                    _19893 = _19389;
                                    break;
                                }
                                _19880 = _6682;
                            }
                            else
                            {
                                _19880 = _19767;
                            }
                            float3 _7467 = fast::normalize(_6621 + _3980);
                            float _7478 = 1.0 - fast::clamp(dot(_7467, _3980), 0.0, 1.0);
                            float _7481 = _7478 * _7478;
                            _19894 = _19392 + ((_6742 * _19709) * _19880);
                            _19893 = _19389 + (((_6742 * _19880) * (_17580.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5129, fast::max(_5131, _5133)), 0.0, 1.0)) - _17580.xyz) * ((_7481 * _7481) * _7478)))) * ((((_19375.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7467, _19376)), _19375.w)) * _19709));
                            break;
                        } while(false);
                        _20332 = _19894;
                        _20331 = _19893;
                    }
                    else
                    {
                        _20332 = _19392;
                        _20331 = _19389;
                    }
                }
                float3 _19443;
                do
                {
                    float4 _7615 = _1439.sample(_1439Smplr, _3975._m7);
                    float3 _7623 = ((_7615.xyz * 2.0) - float3(1.0)) * _350._m15;
                    float _7541 = length(_7623);
                    if (_7541 == 0.0)
                    {
                        _19443 = _19392;
                        break;
                    }
                    float _7567 = _7541 * ((dot(_3975._m3, fast::normalize(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz) * _7623)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7567 == 0.0)
                    {
                        _19443 = _19392;
                        break;
                    }
                    float3 _7583 = (_3975._m0 * 0.0500000007450580596923828125) + float3(float(_350._m11) * 0.0005000000237487256526947021484375);
                    float3 _7638 = floor(_7583);
                    float3 _7641 = _7583 - _7638;
                    float3 _7649 = (_7641 * _7641) * (float3(3.0) - (_7641 * 2.0));
                    float3 _7723 = fract(_7638 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7732 = _7723 + float3(dot(_7723, _7723.yxz + float3(19.1900005340576171875)));
                    float _7734 = _7732.x;
                    float _7736 = _7732.y;
                    float _7739 = _7732.z;
                    float3 _7766 = fract((_7638 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7775 = _7766 + float3(dot(_7766, _7766.yxz + float3(19.1900005340576171875)));
                    float _7777 = _7775.x;
                    float _7779 = _7775.y;
                    float _7782 = _7775.z;
                    float _7663 = _7649.x;
                    float3 _7809 = fract((_7638 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7818 = _7809 + float3(dot(_7809, _7809.yxz + float3(19.1900005340576171875)));
                    float _7820 = _7818.x;
                    float _7822 = _7818.y;
                    float _7825 = _7818.z;
                    float3 _7852 = fract((_7638 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7861 = _7852 + float3(dot(_7852, _7852.yxz + float3(19.1900005340576171875)));
                    float _7863 = _7861.x;
                    float _7865 = _7861.y;
                    float _7868 = _7861.z;
                    float _7681 = _7649.z;
                    float3 _7895 = fract((_7638 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7904 = _7895 + float3(dot(_7895, _7895.yxz + float3(19.1900005340576171875)));
                    float _7906 = _7904.x;
                    float _7908 = _7904.y;
                    float _7911 = _7904.z;
                    float3 _7938 = fract((_7638 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7947 = _7938 + float3(dot(_7938, _7938.yxz + float3(19.1900005340576171875)));
                    float _7949 = _7947.x;
                    float _7951 = _7947.y;
                    float _7954 = _7947.z;
                    float3 _7981 = fract((_7638 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7990 = _7981 + float3(dot(_7981, _7981.yxz + float3(19.1900005340576171875)));
                    float _7992 = _7990.x;
                    float _7994 = _7990.y;
                    float _7997 = _7990.z;
                    float3 _8024 = fract((_7638 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8033 = _8024 + float3(dot(_8024, _8024.yxz + float3(19.1900005340576171875)));
                    float _8035 = _8033.x;
                    float _8037 = _8033.y;
                    float _8040 = _8033.z;
                    float _7718 = mix(mix(mix(dot(_7641, float3(-1.0) + (fract(float3((_7734 + _7736) * _7739, (_7734 + _7739) * _7736, (_7736 + _7739) * _7734)) * 2.0)), dot(_7641 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7777 + _7779) * _7782, (_7777 + _7782) * _7779, (_7779 + _7782) * _7777)) * 2.0)), _7663), mix(dot(_7641 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7820 + _7822) * _7825, (_7820 + _7825) * _7822, (_7822 + _7825) * _7820)) * 2.0)), dot(_7641 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7863 + _7865) * _7868, (_7863 + _7868) * _7865, (_7865 + _7868) * _7863)) * 2.0)), _7663), _7681), mix(mix(dot(_7641 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7906 + _7908) * _7911, (_7906 + _7911) * _7908, (_7908 + _7911) * _7906)) * 2.0)), dot(_7641 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7949 + _7951) * _7954, (_7949 + _7954) * _7951, (_7951 + _7954) * _7949)) * 2.0)), _7663), mix(dot(_7641 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7992 + _7994) * _7997, (_7992 + _7997) * _7994, (_7994 + _7997) * _7992)) * 2.0)), dot(_7641 - float3(1.0), float3(-1.0) + (fract(float3((_8035 + _8037) * _8040, (_8035 + _8040) * _8037, (_8037 + _8040) * _8035)) * 2.0)), _7663), _7681), _7649.y);
                    _19443 = _19392 + fast::max(float3(0.0), ((_5453 + _19392) * _7567) * fast::clamp(powr(1.019999980926513671875 - abs(_7718), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8091 = (_1051._m7 & 112) != int(0u);
                bool _8095 = (_1051._m7 & 8) != int(0u);
                bool _8098 = _1051._m13 != 0;
                float _8237 = 1.0 - fast::clamp(_5008 * 0.001953125, 0.0, 1.0);
                float3 _19445;
                float3 _19446;
                _19446 = _19443;
                _19445 = _19389;
                float3 _20345;
                float3 _20346;
                float _20501;
                float _19584;
                for (int _19444 = 0; _19444 < _350._m27; _19584 = _20501, _19446 = _20346, _19445 = _20345, _19444++)
                {
                    float3 _8120 = fast::normalize(_350._m2 * float4(_350._m29[_19444]._m0.xyz, 0.0)).xyz;
                    float _8124 = dot(_8120, _19376);
                    float _19552;
                    if ((_8091 || _8095) || _8098)
                    {
                        _19552 = abs(_8124);
                    }
                    else
                    {
                        _19552 = fast::max(0.0, _8124);
                    }
                    if (_19552 <= 0.0)
                    {
                        _20501 = _19584;
                        _20346 = _19446;
                        _20345 = _19445;
                        continue;
                    }
                    float _19601;
                    if (_350._m29[_19444]._m5 > 0.0)
                    {
                        float _8281 = mix(1.0, _1633.sample(_1633Smplr, (((_3975._m0.xy + (_350._m41.xy * (_350._m41.z - _3975._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_19444]._m5 * fast::clamp(1.0 - ((_3975._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                        if (_8281 <= 0.0)
                        {
                            _20501 = _19584;
                            _20346 = _19446;
                            _20345 = _19445;
                            continue;
                        }
                        _19601 = _8281;
                    }
                    else
                    {
                        _19601 = 1.0;
                    }
                    float _19579;
                    do
                    {
                        if (_350._m29[_19444]._m3 == 0)
                        {
                            _19579 = 1.0;
                            break;
                        }
                        float2 _8333 = float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy);
                        bool _19571;
                        float _19580;
                        int _19555 = 0;
                        for (;;)
                        {
                            if (_19555 < _350._m29[_19444]._m3)
                            {
                                int _8416 = _19555 / 4;
                                int _8418 = spvSMod(_19555, 4);
                                float4 _8434 = _350._m29[_19444]._m7[_19555] * float4(_3975._m0 + (_5399 * _350._m29[_19444]._m2[_8416][_8418]), 1.0);
                                float _8437 = _8434.x * 0.5;
                                float _8438 = _8437 + 0.5;
                                float _8441 = _8434.y * 0.5;
                                float _8442 = 0.5 - _8441;
                                float _8444 = _8434.z;
                                float3 _8445 = float3(_8438, _8442, _8444);
                                float _8461 = _8333.x * 2.0;
                                float _8462 = fast::min(fast::min(_8438, _8442), fast::min(0.5 - _8437, _8441 + 0.5)) - _8461;
                                if ((isunordered(_8462, 0.0) || _8462 < 0.0))
                                {
                                    _19555++;
                                    continue;
                                }
                                float _8510 = float(_350._m29[_19444]._m4 + _19555);
                                int _19556;
                                float _19557;
                                _19557 = 0.0;
                                _19556 = -1;
                                float _19578;
                                for (; _19556 <= 1; _19557 = _19578, _19556++)
                                {
                                    _19578 = _19557;
                                    for (int _19576 = -1; _19576 <= 1; )
                                    {
                                        float4 _8537 = float4(_8445.xy + (float2(float(_19556), float(_19576)) * _8333), _8510, _8444);
                                        _19578 += _1749.sample_compare(_1749Smplr, _8537.xy, uint(rint(_8537.z)), _8444);
                                        _19576++;
                                        continue;
                                    }
                                }
                                float _8551 = _19557 * 0.111111111938953399658203125;
                                int _8482 = _19555 + 1;
                                bool _8488 = _350._m29[_19444]._m6 > 0.0;
                                float _19558;
                                if ((_8482 == _350._m29[_19444]._m3) && _8488)
                                {
                                    _19558 = mix(1.0, _8551, fast::clamp(_8462 / _350._m29[_19444]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19558 = _8551;
                                }
                                float _8358 = _8462 * 10.0;
                                bool _8360 = _8358 < 1.0;
                                bool _8367;
                                if (_8360)
                                {
                                    _8367 = _8482 < _350._m29[_19444]._m3;
                                }
                                else
                                {
                                    _8367 = _8360;
                                }
                                float _19568;
                                if (_8367)
                                {
                                    float4 _8576 = _350._m29[_19444]._m7[_8482] * float4(_3975._m0 + (_5399 * _350._m29[_19444]._m2[_8482 / 4][spvSMod(_8482, 4)]), 1.0);
                                    float _8579 = _8576.x * 0.5;
                                    float _8580 = _8579 + 0.5;
                                    float _8583 = _8576.y * 0.5;
                                    float _8584 = 0.5 - _8583;
                                    float _8586 = _8576.z;
                                    float3 _8587 = float3(_8580, _8584, _8586);
                                    float _8604 = fast::min(fast::min(_8580, _8584), fast::min(0.5 - _8579, _8583 + 0.5)) - _8461;
                                    float _19569;
                                    if (_8604 >= 0.0)
                                    {
                                        float _8652 = float(_350._m29[_19444]._m4 + _8482);
                                        int _19563;
                                        float _19564;
                                        _19564 = 0.0;
                                        _19563 = -1;
                                        float _19575;
                                        for (; _19563 <= 1; _19564 = _19575, _19563++)
                                        {
                                            _19575 = _19564;
                                            for (int _19573 = -1; _19573 <= 1; )
                                            {
                                                float4 _8679 = float4(_8587.xy + (float2(float(_19563), float(_19573)) * _8333), _8652, _8586);
                                                _19575 += _1749.sample_compare(_1749Smplr, _8679.xy, uint(rint(_8679.z)), _8586);
                                                _19573++;
                                                continue;
                                            }
                                        }
                                        float _8693 = _19564 * 0.111111111938953399658203125;
                                        float _19565;
                                        if (((_19555 + 2) == _350._m29[_19444]._m3) && _8488)
                                        {
                                            _19565 = mix(1.0, _8693, fast::clamp(_8604 / _350._m29[_19444]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19565 = _8693;
                                        }
                                        _19569 = mix(_19565, _19558, _8358);
                                    }
                                    else
                                    {
                                        float _19570;
                                        if (_8488)
                                        {
                                            _19570 = mix(1.0, _19558, _8358);
                                        }
                                        else
                                        {
                                            _19570 = _19558;
                                        }
                                        _19569 = _19570;
                                    }
                                    _19568 = _19569;
                                }
                                else
                                {
                                    _19568 = _19558;
                                }
                                _19580 = _19568;
                                _19571 = true;
                                break;
                            }
                            else
                            {
                                _19580 = _19584;
                                _19571 = false;
                                break;
                            }
                        }
                        if (_19571)
                        {
                            _19579 = _19580;
                            break;
                        }
                        _19579 = 1.0;
                        break;
                    } while(false);
                    float _8166 = _19601 * _19579;
                    if (_8166 <= 0.0)
                    {
                        _20501 = _19579;
                        _20346 = _19446;
                        _20345 = _19445;
                        continue;
                    }
                    bool _8172 = !_8098;
                    bool _8178;
                    if (_8172)
                    {
                        _8178 = _350._m19 != 0;
                    }
                    else
                    {
                        _8178 = _8172;
                    }
                    bool _8184;
                    if (_8178)
                    {
                        _8184 = _4631 != 0.0;
                    }
                    else
                    {
                        _8184 = _8178;
                    }
                    float _19699;
                    if (_8184 && (_8237 > 0.0))
                    {
                        float _19654;
                        do
                        {
                            float3 _8731 = fast::normalize(float3(dot(_8120, _3975._m4), dot(_8120, _3975._m5), dot(_8120, _3975._m3)));
                            float2 _8744 = ((_8731.xy / float2(fast::max(_8731.z, 0.100000001490116119384765625))) * _4631) * _4631;
                            float _8750 = length(_8744) / exp2(_3992.y);
                            float _8852 = fast::clamp((_8750 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8852 <= 0.0)
                            {
                                _19654 = 1.0;
                                break;
                            }
                            float3 _8859 = float3(_18242, 1.0);
                            float4 _8861 = _1027.sample(_1027Smplr, _8859.xy, uint(rint(_8859.z)), level(_3992.y));
                            float _8862 = _8861.w;
                            float _8763 = 1.0 - _8862;
                            float _8766 = _8852 * _8763;
                            float _8783 = fast::clamp(ceil(((_8750 * _8766) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                            float3 _8800 = float3((_8744 * _8766) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _8763) / float3(_8783);
                            float _19649;
                            float3 _19652;
                            _19652 = float3(_18242, _8862);
                            _19649 = 0.0;
                            int _19648 = 0;
                            for (;;)
                            {
                                bool _8812 = _19648 < int(_8783);
                                bool _8818;
                                if (_8812)
                                {
                                    _8818 = (_19649 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8818 = _8812;
                                }
                                if (_8818)
                                {
                                    float3 _8822 = _19652 + _8800;
                                    float3 _8869 = float3(_8822.xy, 1.0);
                                    _19652 = _8822;
                                    _19649 = fast::max(_19649, _1027.sample(_1027Smplr, _8869.xy, uint(rint(_8869.z)), level(_3992.y)).w - _8822.z);
                                    _19648++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19654 = fast::clamp(1.0 - (_19649 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8196 = _8166 * mix(1.0, _19654, _8237);
                        if (_8196 <= 0.0)
                        {
                            _20501 = _19579;
                            _20346 = _19446;
                            _20345 = _19445;
                            continue;
                        }
                        _19699 = _8196;
                    }
                    else
                    {
                        _19699 = _8166;
                    }
                    float3 _8892 = (_350._m29[_19444]._m1.xyz * _350._m29[_19444]._m1.w) * _350._m13;
                    float3 _8905 = powr(fast::max(mix(float3(dot(_8892, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8892, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _8920 = fast::normalize(_8120 + _3980);
                    float _8931 = 1.0 - fast::clamp(dot(_8920, _3980), 0.0, 1.0);
                    float _8934 = _8931 * _8931;
                    _20501 = _19579;
                    _20346 = _19446 + ((_8905 * _19552) * _19699);
                    _20345 = _19445 + (((_8905 * _19699) * (_17580.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5129, fast::max(_5131, _5133)), 0.0, 1.0)) - _17580.xyz) * ((_8934 * _8934) * _8931)))) * ((((_19375.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_8920, _19376)), _19375.w)) * _19552));
                }
                _19472 = _19376;
                _19468 = _17580;
                _19453 = _19445;
                _19448 = _19446;
                _19447 = _5453;
            }
            else
            {
                _19472 = _18194;
                _19468 = _18204;
                _19453 = float3(0.0);
                _19448 = float3(0.0);
                _19447 = float3(0.0);
            }
            float3 _19462;
            float3 _19463;
            float3 _19464;
            if (_5010 > 0.0)
            {
                float3 _5048 = float3(_5010);
                bool _9000;
                if (_3914)
                {
                    _9000 = (_1051._m7 & 120) == 0;
                }
                else
                {
                    _9000 = _3914;
                }
                float3 _9003 = fast::normalize(_3975._m1);
                float3 _19450;
                _19450 = float3(0.0);
                float3 _20347;
                for (int _19449 = 0; _19449 < _350._m27; _19450 = _20347, _19449++)
                {
                    float _9016 = dot(_350._m29[_19449]._m0.xyz, _9003);
                    float _19530;
                    if (_9000)
                    {
                        _19530 = fast::max(0.0, _9016);
                    }
                    else
                    {
                        _19530 = abs(_9016);
                    }
                    if (_19530 <= 0.0)
                    {
                        _20347 = _19450;
                        continue;
                    }
                    float _19532;
                    if (_350._m29[_19449]._m5 > 0.0)
                    {
                        _19532 = mix(1.0, _1633.sample(_1633Smplr, (((_3975._m0.xy + (_350._m41.xy * (_350._m41.z - _3975._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_19449]._m5 * fast::clamp(1.0 - ((_3975._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19532 = 1.0;
                    }
                    float _19545;
                    if (_19532 > 0.0)
                    {
                        float _19535;
                        do
                        {
                            int _9132 = _350._m29[_19449]._m3 - 1;
                            if (_9132 < 0)
                            {
                                _19535 = 1.0;
                                break;
                            }
                            float4 _9213 = _350._m29[_19449]._m7[_9132] * float4(_3975._m0 + (_9003 * _350._m29[_19449]._m2[_9132 / 4][spvSMod(_9132, 4)]), 1.0);
                            float _9216 = _9213.x * 0.5;
                            float _9217 = _9216 + 0.5;
                            float _9220 = _9213.y * 0.5;
                            float _9221 = 0.5 - _9220;
                            float _9223 = _9213.z;
                            float _9241 = fast::min(fast::min(_9217, _9221), fast::min(0.5 - _9216, _9220 + 0.5)) - ((float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9241, 0.0) || _9241 < 0.0))
                            {
                                _19535 = 1.0;
                                break;
                            }
                            float4 _9168 = float4(_9217, _9221, float(_350._m29[_19449]._m4 + _9132), _9223);
                            float _9170 = _1749.sample_compare(_1749Smplr, _9168.xy, uint(rint(_9168.z)), _9223);
                            float _19534;
                            if (_350._m29[_19449]._m6 > 0.0)
                            {
                                _19534 = mix(1.0, _9170, fast::clamp(_9241 / _350._m29[_19449]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19534 = _9170;
                            }
                            _19535 = _19534;
                            break;
                        } while(false);
                        _19545 = _19532 * _19535;
                    }
                    else
                    {
                        _19545 = _19532;
                    }
                    float3 _9263 = (_350._m29[_19449]._m1.xyz * _350._m29[_19449]._m1.w) * _350._m13;
                    _20347 = _19450 + ((powr(fast::max(mix(float3(dot(_9263, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9263, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19530) * _19545);
                }
                _19464 = mix(_19447, _3975._m9, _5048);
                _19463 = mix(_19448, _3975._m10 + _19450, _5048);
                _19462 = _19453 * (1.0 - _5010);
            }
            else
            {
                _19464 = _19447;
                _19463 = _19448;
                _19462 = _19453;
            }
            float4 _4050 = out.m_3909;
            float3 _9297 = powr(fast::max((powr(fast::max(_4050.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19464 + _19463)) + _19462, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3909.x = _9297.x;
            out.m_3909.y = _9297.y;
            out.m_3909.z = _9297.z;
            if ((_1051._m7 & 65536) != int(0u))
            {
                float4 _9302 = _1454.sample(_1454Smplr, _3975._m7);
                float3 _19515;
                do
                {
                    float _9332 = 1.0 - _5010;
                    if (_9332 <= 0.0)
                    {
                        _19515 = out.m_3909.xyz;
                        break;
                    }
                    float3 _9343 = float3(_18242, 2.0);
                    float4 _9344 = _1027.sample(_1027Smplr, _9343.xy, uint(rint(_9343.z)));
                    float3x3 _9356 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz));
                    float3 _9363 = _9356 * reflect(-_3980, _19472);
                    float _9443 = _9363.z;
                    float _9469 = fast::max(dot(_9363, _350._m31.xyz), 0.0);
                    float _9473 = 1.0 - abs(_9443);
                    float _19512;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _19512 = 0.0;
                            break;
                        }
                        float3 _9528 = fast::normalize(_9363);
                        float _9530 = _9528.z;
                        float _19511;
                        if (_9530 > 0.0)
                        {
                            float3 _9594 = -(_9356 * _350._m2[3].xyz);
                            float _9534 = _9594.z;
                            _19511 = fast::clamp((fast::max(_350._m35 - _9534, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_9534, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_9530 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19511 = 1.0;
                        }
                        _19512 = ((_350._m6.w * _350._m34) * (1.0 - smoothstep(0.0, _350._m7.z, _9530))) * mix(_19511, 1.0, _350._m36);
                        break;
                    } while(false);
                    float3 _19514;
                    _19514 = float3(0.0);
                    for (int _19513 = 0; _19513 < _350._m27; )
                    {
                        float3 _9658 = (_350._m29[_19513]._m1.xyz * _350._m29[_19513]._m1.w) * _350._m13;
                        _19514 += (powr(fast::max(mix(float3(dot(_9658, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9658, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_350._m29[_19513]._m0.z, 0.0));
                        _19513++;
                        continue;
                    }
                    float3 _9380 = mix(_19514 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_922.sample(_922Smplr, float3(-_9363.x, _9363.y, _9443), level(fast::clamp(7.0 - log2(_19468.w + 1.0), 0.0, 6.0))).xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_9469 * _9469) * _9469) * _9469) * _9473) * _9473) + (0.5 * powr(_9469, 64.0)))), _350._m6.xyz, float3(fast::max(_19512, _350._m6.w * _350._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9443)));
                    float _9393 = 1.0 - fast::clamp(dot(_19472, _3980), 0.0, 1.0);
                    float _9396 = _9393 * _9393;
                    _19515 = powr(fast::max(powr(fast::max(out.m_3909.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_19468.xyz + ((float3(1.0) - _19468.xyz) * ((_9396 * _9396) * _9393))) * mix(float3(dot(_9380, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9380, float3(0.1500000059604644775390625))) * powr(_9344.w, 4.0)) * (1.0 - (_9302.x * _350._m16))) * _9332), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3909.x = _19515.x;
                out.m_3909.y = _19515.y;
                out.m_3909.z = _19515.z;
            }
            float _9689 = _350._m6.w * _350._m34;
            float3 _9763 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz)) * _350._m2[3].xyz;
            float3 _9764 = -_9763;
            float _9716 = _9764.z;
            float _9720 = fast::min(_9716, _3975._m0.z);
            float _9724 = fast::max(_9716, _3975._m0.z);
            float _9727 = _9724 - _9720;
            float _19521;
            if (_9727 > 1.0)
            {
                _19521 = ((fast::min(_9724, _350._m35) - fast::min(_9720, _350._m35)) + (_350._m37 * (exp((-fast::max(fast::max(_9720, _350._m35) - _350._m35, 0.0)) / _350._m37) - exp((-fast::max(fast::max(_9724, _350._m35) - _350._m35, 0.0)) / _350._m37)))) / _9727;
            }
            else
            {
                _19521 = exp((-fast::max((0.5 * (_9720 + _9724)) - _350._m35, 0.0)) / _350._m37);
            }
            float4 _4095 = out.m_3909;
            float3 _4102 = mix(_4095.xyz, _350._m6.xyz, float3(_9689 * smoothstep(_350._m7.x, fast::max(_350._m7.y, _350._m7.x + 1.0), _3985 * mix(_19521, 1.0, _350._m36))));
            out.m_3909.x = _4102.x;
            out.m_3909.y = _4102.y;
            out.m_3909.z = _4102.z;
            float _19526;
            do
            {
                if (_350._m6.w <= 0.0)
                {
                    _19526 = 0.0;
                    break;
                }
                float _19522;
                do
                {
                    if (_350._m28.y <= 0.0)
                    {
                        _19522 = 0.0;
                        break;
                    }
                    _19522 = smoothstep(_350._m28.x, fast::max(_350._m28.y, _350._m28.x + 1.0), distance(_9764, _3975._m0));
                    break;
                } while(false);
                float _19525;
                do
                {
                    if (_350._m7.w <= 0.0)
                    {
                        _19525 = 0.0;
                        break;
                    }
                    float _19524;
                    _19524 = 0.0;
                    for (int _19523 = 0; _19523 < 16; )
                    {
                        float2 _9931 = mix(_9764.xy, _3975._m0.xy, float2((float(_19523) + 0.5) * 0.0625));
                        float2 _9942 = fast::min(_9931 - _350._m8.xy, _350._m8.zw - _9931);
                        _19524 += (1.0 - smoothstep(0.0, _350._m7.w, fast::min(_9942.x, _9942.y)));
                        _19523++;
                        continue;
                    }
                    _19525 = 1.0 - exp(-(((_19524 * 0.375) * distance(_9764.xy, _3975._m0.xy)) / _350._m7.w));
                    break;
                } while(false);
                _19526 = _350._m6.w * fast::max(_19522, _19525);
                break;
            } while(false);
            if (_19526 > 0.0)
            {
                float4 _4118 = out.m_3909;
                float3 _9982 = fast::normalize(_3975._m0 + _9763);
                float4 _10016 = _922.sample(_922Smplr, float3(-_9982.x, _9982.yz));
                float _10039 = fast::max(dot(_9982, _350._m31.xyz), 0.0);
                float _10043 = 1.0 - abs(_9982.z);
                float _19528;
                do
                {
                    if (_350._m7.z <= 0.0)
                    {
                        _19528 = 0.0;
                        break;
                    }
                    float3 _10098 = fast::normalize(_9982);
                    float _10100 = _10098.z;
                    float _19527;
                    if (_10100 > 0.0)
                    {
                        _19527 = fast::clamp((fast::max(_350._m35 - _9716, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_9716, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_10100 * _350._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19527 = 1.0;
                    }
                    _19528 = (_9689 * (1.0 - smoothstep(0.0, _350._m7.z, _10100))) * mix(_19527, 1.0, _350._m36);
                    break;
                } while(false);
                float3 _4126 = mix(_4118.xyz, mix((_10016.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_10039 * _10039) * _10039) * _10039) * _10043) * _10043) + (0.5 * powr(_10039, 64.0)))), _350._m6.xyz, float3(fast::max(_19528, _350._m6.w * _350._m30.w))), float3(_19526));
                out.m_3909.x = _4126.x;
                out.m_3909.y = _4126.y;
                out.m_3909.z = _4126.z;
            }
        }
        else
        {
            bool _4139 = (_1051._m13 & 6291456) != 0;
            bool _4145;
            if (_4139)
            {
                _4145 = _3098._m2 >= 0;
            }
            else
            {
                _4145 = _4139;
            }
            bool _4153;
            if (_4145)
            {
                _4153 = _3098._m3 != 0;
            }
            else
            {
                _4153 = _4145;
            }
            float2 _18245;
            if (_4145)
            {
                _18245 = gl_FragCoord.xy / float2(_350._m0.zw);
            }
            else
            {
                _18245 = _18242;
            }
            float2 _18252;
            if (_4153)
            {
                float2 _17849 = _18245;
                _17849.x = 1.0 - _18245.x;
                _18252 = _17849;
            }
            else
            {
                _18252 = _18245;
            }
            bool _4185;
            if (_4145)
            {
                _4185 = (_1051._m13 & 16384) == 16384;
            }
            else
            {
                _4185 = _4145;
            }
            float2 _18253;
            if (_4185)
            {
                float3 _4191 = fast::normalize(_3975._m3);
                float3 _10185 = float3(_18242, 1.0);
                float4 _10186 = _1027.sample(_1027Smplr, _10185.xy, uint(rint(_10185.z)));
                float2 _4223 = (fast::normalize(float3x3(_3975._m4, _3975._m5, _4191) * (((_10186.xyz * 2.0) - float3(1.0)) * float3(_1051._m9, _1051._m9, 1.0))) - _4191).xy * _1051._m22;
                float _4226 = -_4223.y;
                float2 _17852 = _4223;
                _17852.y = _4226;
                float2 _18249;
                if (_4153)
                {
                    _18249 = float2(-_4223.x, _4226);
                }
                else
                {
                    _18249 = _17852;
                }
                _18253 = _18252 + _18249;
            }
            else
            {
                _18253 = _18252;
            }
            float2 _18258;
            if ((_1051._m13 & 32768) == 32768)
            {
                float4 _4269 = _4256.sample(_4256Smplr, (select(_18253, _3975._m6, bool2(_4145)) + float2((float(_350._m11) * _1051._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4275 = (_4269.xy - float2(0.5)) * _1051._m6.y;
                float2 _18259;
                if (_4145)
                {
                    float2 _4282 = dfdx(_3975._m6);
                    float2 _4286 = dfdy(_3975._m6);
                    float _4289 = _4282.x;
                    float _4291 = _4286.y;
                    float _4294 = _4286.x;
                    float _4296 = _4282.y;
                    float _4298 = (_4289 * _4291) - (_4294 * _4296);
                    float2 _18260;
                    if (abs(_4298) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4309 = _4275.x;
                        float _4314 = _4275.y;
                        float2 _4331 = float2((_4291 * _4309) - (_4294 * _4314), (_4289 * _4314) - (_4296 * _4309)) / float2(_4298);
                        float2 _18256;
                        if (_4153)
                        {
                            float2 _17870 = _4331;
                            _17870.x = -_4331.x;
                            _18256 = _17870;
                        }
                        else
                        {
                            _18256 = _4331;
                        }
                        _18260 = _18253 + (_18256 / float2(_350._m0.zw));
                    }
                    else
                    {
                        _18260 = _18253;
                    }
                    _18259 = _18260;
                }
                else
                {
                    _18259 = _18253 + _4275;
                }
                _18258 = _18259;
            }
            else
            {
                _18258 = _18253;
            }
            float4 _18264;
            if (_4145)
            {
                float3 _4361 = float3(_18258, float(_3098._m2));
                _18264 = float4(_3956.sample(_3956Smplr, _4361.xy, uint(rint(_4361.z))).xyz, 1.0);
            }
            else
            {
                float4 _18265;
                if ((_1051._m13 & 33554432) == 33554432)
                {
                    float3 _10256 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz)) * _350._m2[3].xyz;
                    float3 _10257 = -_10256;
                    float3 _10212 = fast::normalize(_3975._m0 + _10256);
                    float3 _10217 = faceforward(fast::normalize(_3975._m1), _10212, _3975._m1);
                    float _10222 = fast::clamp(1.0 + dot(_10217, _10212), 0.0, 1.0);
                    float3 _10225 = reflect(_10212, _10217);
                    float4 _10273 = _922.sample(_922Smplr, float3(-_10225.x, _10225.yz));
                    float _10296 = fast::max(dot(_10225, _350._m31.xyz), 0.0);
                    float _10300 = 1.0 - abs(_10225.z);
                    float _18263;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _18263 = 0.0;
                            break;
                        }
                        float3 _10355 = fast::normalize(_10225);
                        float _10357 = _10355.z;
                        float _18262;
                        if (_10357 > 0.0)
                        {
                            float _10361 = _10257.z;
                            _18262 = fast::clamp((fast::max(_350._m35 - _10361, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_10361, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_10357 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18262 = 1.0;
                        }
                        _18263 = ((_350._m6.w * _350._m34) * (1.0 - smoothstep(0.0, _350._m7.z, _10357))) * mix(_18262, 1.0, _350._m36);
                        break;
                    } while(false);
                    float3 _10284 = mix((_10273.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_10296 * _10296) * _10296) * _10296) * _10300) * _10300) + (0.5 * powr(_10296, 64.0)))), _350._m6.xyz, float3(fast::max(_18263, _350._m6.w * _350._m30.w)));
                    _18265 = float4(_10284, mix(0.07999999821186065673828125, 1.0, (((_10222 * _10222) * _10222) * _10222) * _10222));
                }
                else
                {
                    float4 _18261;
                    do
                    {
                        if ((_1051._m13 & 2048) == 2048)
                        {
                            _18261 = mix(_1175.sample(_1175Smplr, _18258), _1179.sample(_1179Smplr, _18258), float4(_1051._m20));
                            break;
                        }
                        _18261 = _1175.sample(_1175Smplr, _18258);
                        break;
                    } while(false);
                    _18265 = _18261;
                }
                _18264 = _18265;
            }
            float4 _4394 = _18264 * _3975._m8;
            float4 _18268;
            if (_350._m26 == 2)
            {
                float3 _18266;
                do
                {
                    int3 _10519 = clamp(int3(floor(((_3975._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                    int _10546 = (((((_10519.z * int(_350._m5._m3.y)) + _10519.y) * int(_350._m5._m3.x)) + _10519.x) * 2) + 1;
                    if (_1365._m0[_10546] < 3)
                    {
                        _18266 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1365._m0[_10546] < 6)
                        {
                            _18266 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1365._m0[_10546] < 9)
                            {
                                _18266 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18266 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10468 = _18266 * (0.5 + dot(_4394.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17882 = _4394;
                _17882.x = _10468.x;
                _17882.y = _10468.y;
                _17882.z = _10468.z;
                _18268 = _17882;
            }
            else
            {
                _18268 = _4394;
            }
            out.m_3909 = _18268;
            if ((_1051._m13 & 65536) == 65536)
            {
                float _10565 = _3985 - _350._m17;
                float _10567 = fast::clamp(_10565 * 0.0078125, 0.0, 1.0);
                float3 _18621;
                float3 _18622;
                float3 _18627;
                if (_10567 < 1.0)
                {
                    float4 _18549;
                    float3 _18550;
                    if ((_1051._m13 & 131072) == 131072)
                    {
                        _18550 = fast::normalize(_3975._m3);
                        _18549 = float4(_18268.xyz, powr(1.0 + _1051._m10, 4.0));
                    }
                    else
                    {
                        float3 _10699 = float3(_18242, 1.0);
                        float3 _10710 = float3(_1051._m9, _1051._m9, 1.0);
                        float3 _10733 = float3(_18242, 2.0);
                        float4 _10734 = _1027.sample(_1027Smplr, _10733.xy, uint(rint(_10733.z)));
                        float2 _10755;
                        _10755.x = _1027.calculate_clamped_lod(_1027Smplr, _18242);
                        _10755.y = _1027.calculate_unclamped_lod(_1027Smplr, _18242);
                        float _10777 = powr(1.0 + (_1051._m10 * _10734.w), 4.0);
                        _18550 = fast::normalize(float3x3(_3975._m4, _3975._m5, _3975._m3) * (((_1027.sample(_1027Smplr, _10699.xy, uint(rint(_10699.z))).xyz * 2.0) - float3(1.0)) * _10710));
                        _18549 = float4(_10734.xyz, _10777 * fast::min(1.0 / (1.0 + (_10777 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _10699.xy, uint(rint(_10699.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10710), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10777 * ((1.0 / fast::clamp(length(((_1027.sample(_1027Smplr, _10699.xy, uint(rint(_10699.z)), level(fast::max(1.0, _10755.x))).xyz * 2.0) - float3(1.0)) * _10710), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10833 = powr(fast::max(_18549.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _10686 = _10833.x;
                    float4 _17889;
                    _17889.x = _10686;
                    float _10688 = _10833.y;
                    _17889.y = _10688;
                    float _10690 = _10833.z;
                    _17889.z = _10690;
                    float _10841 = fract(sin(dot(_3975._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10579 = sin(_10841);
                    float _10581 = cos(_10841);
                    float3 _10956 = fast::normalize(_3975._m1);
                    float _10977 = 0.5 * _10956.z;
                    float4 _11015 = _1454.sample(_1454Smplr, _3975._m7);
                    float4 _11022 = _1454.sample(_1454Smplr, _3975._m7);
                    float _10987 = fast::max(0.25, _11015.y) * (1.0 - (_11022.x * _350._m16));
                    float3 _18552;
                    _18552 = float3(0.0);
                    for (int _18551 = 0; _18551 < _350._m27; )
                    {
                        float3 _11075 = (_350._m29[_18551]._m1.xyz * _350._m29[_18551]._m1.w) * _350._m13;
                        _18552 += (powr(fast::max(mix(float3(dot(_11075, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11075, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_350._m29[_18551]._m0.z, 0.0));
                        _18551++;
                        continue;
                    }
                    float3 _11010 = (powr(fast::max((powr(float3(2.0) + _922.sample(_922Smplr, _10956, level(6.0)).xyz, float3(2.0)) * float3(_350._m12)) * _10987, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10977)) + (((_18552 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10987), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10977));
                    float3 _18564;
                    float3 _18567;
                    if (_350._m23 == 0)
                    {
                        int3 _11116 = clamp(int3(floor(((_3975._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                        int _11137 = ((((_11116.z * int(_350._m5._m3.y)) + _11116.y) * int(_350._m5._m3.x)) + _11116.x) * 2;
                        int _11143 = _11137 + 1;
                        float3 _18565;
                        float3 _18568;
                        _18568 = float3(0.0);
                        _18565 = float3(0.0);
                        float3 _19310;
                        float3 _19311;
                        for (int _18553 = 0; _18553 < _1365._m0[_11143]; _18568 = _19311, _18565 = _19310, _18553++)
                        {
                            int _10886 = _1365._m0[_11137] + _18553;
                            do
                            {
                                float3 _11184 = _3061._m1[_1382._m0[_10886]]._m0.xyz - _3975._m0;
                                float _11193 = fast::clamp(1.0 - (length(_11184) / _3061._m1[_1382._m0[_10886]]._m0.w), 0.0, 1.0);
                                if (_11193 <= 0.0)
                                {
                                    _19311 = _18568;
                                    _19310 = _18565;
                                    break;
                                }
                                float3 _11207 = fast::normalize(_350._m2 * float4(_11184, 0.0)).xyz;
                                bool _11218 = _1051._m13 != 0;
                                float _11222 = dot(_11207, _18550);
                                float _19126;
                                if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _11218)
                                {
                                    _19126 = abs(_11222);
                                }
                                else
                                {
                                    _19126 = fast::max(0.0, _11222);
                                }
                                if ((_11193 * _19126) <= 0.0)
                                {
                                    _19311 = _18568;
                                    _19310 = _18565;
                                    break;
                                }
                                float3 _11315 = (_3061._m1[_1382._m0[_10886]]._m1.xyz * _3061._m1[_1382._m0[_10886]]._m1.w) * _350._m13;
                                float3 _11328 = powr(fast::max(mix(float3(dot(_11315, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11315, float3(_350._m14)) * _11193, float3(0.0)), float3(2.2000000476837158203125));
                                float _19184;
                                do
                                {
                                    if (_3061._m1[_1382._m0[_10886]]._m2.x < 0.0)
                                    {
                                        _19184 = 1.0;
                                        break;
                                    }
                                    float2 _11391 = float2(int2(_2191.get_width(), _2191.get_height()));
                                    float2 _11398 = _3061._m1[_1382._m0[_10886]]._m2 / _11391;
                                    float3 _11408 = _3975._m0 - _3061._m1[_1382._m0[_10886]]._m0.xyz;
                                    float _11420 = ((_3061._m1[_1382._m0[_10886]]._m0.w * 3.0) * (length(_11408) / _3061._m1[_1382._m0[_10886]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11442 = (_3975._m0 + ((_3975._m1 * _11420) * (1.0 - fast::max(dot(_3975._m1, fast::normalize(-_11408)), 0.0)))) - _3061._m1[_1382._m0[_10886]]._m0.xyz;
                                    float _11448 = length(_11442) / _3061._m1[_1382._m0[_10886]]._m0.w;
                                    float3 _11579 = abs(_11442);
                                    float _11581 = _11579.x;
                                    float _11583 = _11579.y;
                                    bool _11584 = _11581 >= _11583;
                                    bool _11592;
                                    if (_11584)
                                    {
                                        _11592 = _11581 >= _11579.z;
                                    }
                                    else
                                    {
                                        _11592 = _11584;
                                    }
                                    int _19129;
                                    if (_11592)
                                    {
                                        _19129 = (_11442.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11618 = _11583 >= _11581;
                                        bool _11626;
                                        if (_11618)
                                        {
                                            _11626 = _11583 >= _11579.z;
                                        }
                                        else
                                        {
                                            _11626 = _11618;
                                        }
                                        int _19131;
                                        if (_11626)
                                        {
                                            _19131 = (_11442.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19131 = (_11442.z > 0.0) ? 4 : 5;
                                        }
                                        _19129 = _19131;
                                    }
                                    float3 _19134;
                                    float3 _19139;
                                    if (_19129 == 0)
                                    {
                                        _19139 = float3(0.0, -1.0, 0.0);
                                        _19134 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19135;
                                        float3 _19140;
                                        if (_19129 == 1)
                                        {
                                            _19140 = float3(0.0, -1.0, 0.0);
                                            _19135 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19136;
                                            float3 _19141;
                                            if (_19129 == 2)
                                            {
                                                _19141 = float3(0.0, 0.0, 1.0);
                                                _19136 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11690 = _19129 == 3;
                                                float3 _19137;
                                                if (_11690)
                                                {
                                                    _19137 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19137 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19129 == 4));
                                                }
                                                _19141 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11690));
                                                _19136 = _19137;
                                            }
                                            _19140 = _19141;
                                            _19135 = _19136;
                                        }
                                        _19139 = _19140;
                                        _19134 = _19135;
                                    }
                                    float2 _11460 = float2(0.5) / _11391;
                                    float2 _11463 = _11398 + _11460;
                                    float2 _11469 = (_11398 + float2(0.03125)) - _11460;
                                    float _11476 = _11193 * fast::clamp(1.0 - (_3985 * 0.00048828125), 0.0, 1.0);
                                    int _19144;
                                    if (_11476 > 0.300000011920928955078125)
                                    {
                                        _19144 = 1;
                                    }
                                    else
                                    {
                                        _19144 = (_11476 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11489 = max(1, (_350._m18 / _19144));
                                    float _19146;
                                    _19146 = 0.0;
                                    float _11563;
                                    for (int _19145 = 0; _19145 < _11489; _19146 = _11563, _19145++)
                                    {
                                        float3 _11535 = _11442 + (((_19134 * ((_10581 * _2458[_19145].x) - (_10579 * _2458[_19145].y))) - (_19139 * ((_10579 * _2458[_19145].x) + (_10581 * _2458[_19145].y)))) * _11420);
                                        float3 _11707 = abs(_11535);
                                        float _11709 = _11707.x;
                                        float _11711 = _11707.y;
                                        bool _11712 = _11709 >= _11711;
                                        bool _11720;
                                        if (_11712)
                                        {
                                            _11720 = _11709 >= _11707.z;
                                        }
                                        else
                                        {
                                            _11720 = _11712;
                                        }
                                        float _19147;
                                        float _19152;
                                        float _19157;
                                        int _19162;
                                        if (_11720)
                                        {
                                            bool _11726 = _11535.x > 0.0;
                                            float _19148;
                                            if (_11726)
                                            {
                                                _19148 = -_11535.z;
                                            }
                                            else
                                            {
                                                _19148 = _11535.z;
                                            }
                                            _19162 = _11726 ? 0 : 1;
                                            _19157 = _11709;
                                            _19152 = -_11535.y;
                                            _19147 = _19148;
                                        }
                                        else
                                        {
                                            bool _11746 = _11711 >= _11709;
                                            bool _11754;
                                            if (_11746)
                                            {
                                                _11754 = _11711 >= _11707.z;
                                            }
                                            else
                                            {
                                                _11754 = _11746;
                                            }
                                            float _19149;
                                            float _19154;
                                            float _19159;
                                            int _19164;
                                            if (_11754)
                                            {
                                                bool _11760 = _11535.y > 0.0;
                                                float _19155;
                                                if (_11760)
                                                {
                                                    _19155 = _11535.z;
                                                }
                                                else
                                                {
                                                    _19155 = -_11535.z;
                                                }
                                                _19164 = _11760 ? 2 : 3;
                                                _19159 = _11711;
                                                _19154 = _19155;
                                                _19149 = _11535.x;
                                            }
                                            else
                                            {
                                                bool _11778 = _11535.z > 0.0;
                                                float _19151;
                                                if (_11778)
                                                {
                                                    _19151 = _11535.x;
                                                }
                                                else
                                                {
                                                    _19151 = -_11535.x;
                                                }
                                                _19164 = _11778 ? 4 : 5;
                                                _19159 = _11707.z;
                                                _19154 = -_11535.y;
                                                _19149 = _19151;
                                            }
                                            _19162 = _19164;
                                            _19157 = _19159;
                                            _19152 = _19154;
                                            _19147 = _19149;
                                        }
                                        float2 _11803 = (float2(_19147, _19152) / float2(2.0 * _19157)) + float2(0.5);
                                        _11803.y = 1.0 - _11803.y;
                                        float3 _11559 = float3(fast::clamp(_11398 + (_11803 * float2(0.03125)), _11463, _11469), _11448);
                                        float _19167;
                                        do
                                        {
                                            if (_19162 == 0)
                                            {
                                                _19167 = _2191.sample_compare(_2191Smplr, _11559.xy, _11448);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19162 == 1)
                                                {
                                                    _19167 = _2202.sample_compare(_2202Smplr, _11559.xy, _11448);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19162 == 2)
                                                    {
                                                        _19167 = _2213.sample_compare(_2213Smplr, _11559.xy, _11448);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19162 == 3)
                                                        {
                                                            _19167 = _2224.sample_compare(_2224Smplr, _11559.xy, _11448);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19162 == 4)
                                                            {
                                                                _19167 = _2235.sample_compare(_2235Smplr, _11559.xy, _11448);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19167 = _2242.sample_compare(_2242Smplr, _11559.xy, _11448);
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
                                        _11563 = _19146 + _19167;
                                    }
                                    _19184 = _19146 / float(_11489);
                                    break;
                                } while(false);
                                if (_19184 <= 0.0)
                                {
                                    _19311 = _18568;
                                    _19310 = _18565;
                                    break;
                                }
                                bool _11255 = !_11218;
                                bool _11261;
                                if (_11255)
                                {
                                    _11261 = _350._m19 != 0;
                                }
                                else
                                {
                                    _11261 = _11255;
                                }
                                float _19297;
                                if (_11261)
                                {
                                    float _19264;
                                    do
                                    {
                                        float3 _11897 = fast::normalize(float3(dot(_11207, _3975._m4), dot(_11207, _3975._m5), dot(_11207, _3975._m3)));
                                        float2 _11910 = ((_11897.xy / float2(fast::max(_11897.z, 0.100000001490116119384765625))) * _4631) * _4631;
                                        float _11916 = length(_11910) / exp2(_3992.y);
                                        float _12018 = fast::clamp((_11916 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12018 <= 0.0)
                                        {
                                            _19264 = 1.0;
                                            break;
                                        }
                                        float3 _12025 = float3(_18242, 1.0);
                                        float4 _12027 = _1027.sample(_1027Smplr, _12025.xy, uint(rint(_12025.z)), level(_3992.y));
                                        float _12028 = _12027.w;
                                        float _11929 = 1.0 - _12028;
                                        float _11932 = _12018 * _11929;
                                        float _11949 = fast::clamp(ceil(((_11916 * _11932) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                        float3 _11966 = float3((_11910 * _11932) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _11929) / float3(_11949);
                                        float _19259;
                                        float3 _19262;
                                        _19262 = float3(_18242, _12028);
                                        _19259 = 0.0;
                                        int _19258 = 0;
                                        for (;;)
                                        {
                                            bool _11978 = _19258 < int(_11949);
                                            bool _11984;
                                            if (_11978)
                                            {
                                                _11984 = (_19259 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11984 = _11978;
                                            }
                                            if (_11984)
                                            {
                                                float3 _11988 = _19262 + _11966;
                                                float3 _12035 = float3(_11988.xy, 1.0);
                                                _19262 = _11988;
                                                _19259 = fast::max(_19259, _1027.sample(_1027Smplr, _12035.xy, uint(rint(_12035.z)), level(_3992.y)).w - _11988.z);
                                                _19258++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19264 = fast::clamp(1.0 - (_19259 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11268 = _19184 * _19264;
                                    if (_11268 <= 0.0)
                                    {
                                        _19311 = _18568;
                                        _19310 = _18565;
                                        break;
                                    }
                                    _19297 = _11268;
                                }
                                else
                                {
                                    _19297 = _19184;
                                }
                                float3 _12053 = fast::normalize(_11207 + _3980);
                                float _12064 = 1.0 - fast::clamp(dot(_12053, _3980), 0.0, 1.0);
                                float _12067 = _12064 * _12064;
                                _19311 = _18568 + ((_11328 * _19126) * _19297);
                                _19310 = _18565 + (((_11328 * _19297) * (_17889.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10686, fast::max(_10688, _10690)), 0.0, 1.0)) - _17889.xyz) * ((_12067 * _12067) * _12064)))) * ((((_18549.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_12053, _18550)), _18549.w)) * _19126));
                                break;
                            } while(false);
                        }
                        _18567 = _18568;
                        _18564 = _18565;
                    }
                    else
                    {
                        _18567 = float3(0.0);
                        _18564 = float3(0.0);
                    }
                    float3 _18563;
                    float3 _18566;
                    _18566 = _18567;
                    _18563 = _18564;
                    spvUnsafeArray<uint4, 4> _10854;
                    float3 _20151;
                    float3 _20152;
                    for (int _18554 = 0; _18554 < _3091._m0; _18566 = _20152, _18563 = _20151, _18554++)
                    {
                        _10854[0] = _3098._m1[0u];
                        _10854[1] = _3098._m1[1u];
                        _10854[2] = _3098._m1[2u];
                        _10854[3] = _3098._m1[3u];
                        if ((_10854[_18554 >> 7][(_18554 >> 5) & 3] & (1u << uint(_18554 & 31))) != 0u)
                        {
                            float3 _19093;
                            float3 _19094;
                            do
                            {
                                float3 _12155 = _3091._m1[_18554]._m0.xyz - _3975._m0;
                                float _12164 = fast::clamp(1.0 - (length(_12155) / _3091._m1[_18554]._m0.w), 0.0, 1.0);
                                if (_12164 <= 0.0)
                                {
                                    _19094 = _18566;
                                    _19093 = _18563;
                                    break;
                                }
                                float3 _12178 = fast::normalize(_350._m2 * float4(_12155, 0.0)).xyz;
                                bool _12189 = _1051._m13 != 0;
                                float _12193 = dot(_12178, _18550);
                                float _18909;
                                if ((((_1051._m7 & 112) != int(0u)) || ((_1051._m7 & 8) != int(0u))) || _12189)
                                {
                                    _18909 = abs(_12193);
                                }
                                else
                                {
                                    _18909 = fast::max(0.0, _12193);
                                }
                                if ((_12164 * _18909) <= 0.0)
                                {
                                    _19094 = _18566;
                                    _19093 = _18563;
                                    break;
                                }
                                float3 _12286 = (_3091._m1[_18554]._m1.xyz * _3091._m1[_18554]._m1.w) * _350._m13;
                                float3 _12299 = powr(fast::max(mix(float3(dot(_12286, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12286, float3(_350._m14)) * _12164, float3(0.0)), float3(2.2000000476837158203125));
                                float _18967;
                                do
                                {
                                    if (_3091._m1[_18554]._m2.x < 0.0)
                                    {
                                        _18967 = 1.0;
                                        break;
                                    }
                                    float2 _12362 = float2(int2(_2191.get_width(), _2191.get_height()));
                                    float2 _12369 = _3091._m1[_18554]._m2 / _12362;
                                    float3 _12379 = _3975._m0 - _3091._m1[_18554]._m0.xyz;
                                    float _12391 = ((_3091._m1[_18554]._m0.w * 3.0) * (length(_12379) / _3091._m1[_18554]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12413 = (_3975._m0 + ((_3975._m1 * _12391) * (1.0 - fast::max(dot(_3975._m1, fast::normalize(-_12379)), 0.0)))) - _3091._m1[_18554]._m0.xyz;
                                    float _12419 = length(_12413) / _3091._m1[_18554]._m0.w;
                                    float3 _12550 = abs(_12413);
                                    float _12552 = _12550.x;
                                    float _12554 = _12550.y;
                                    bool _12555 = _12552 >= _12554;
                                    bool _12563;
                                    if (_12555)
                                    {
                                        _12563 = _12552 >= _12550.z;
                                    }
                                    else
                                    {
                                        _12563 = _12555;
                                    }
                                    int _18912;
                                    if (_12563)
                                    {
                                        _18912 = (_12413.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12589 = _12554 >= _12552;
                                        bool _12597;
                                        if (_12589)
                                        {
                                            _12597 = _12554 >= _12550.z;
                                        }
                                        else
                                        {
                                            _12597 = _12589;
                                        }
                                        int _18914;
                                        if (_12597)
                                        {
                                            _18914 = (_12413.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18914 = (_12413.z > 0.0) ? 4 : 5;
                                        }
                                        _18912 = _18914;
                                    }
                                    float3 _18917;
                                    float3 _18922;
                                    if (_18912 == 0)
                                    {
                                        _18922 = float3(0.0, -1.0, 0.0);
                                        _18917 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18918;
                                        float3 _18923;
                                        if (_18912 == 1)
                                        {
                                            _18923 = float3(0.0, -1.0, 0.0);
                                            _18918 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18919;
                                            float3 _18924;
                                            if (_18912 == 2)
                                            {
                                                _18924 = float3(0.0, 0.0, 1.0);
                                                _18919 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12661 = _18912 == 3;
                                                float3 _18920;
                                                if (_12661)
                                                {
                                                    _18920 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18920 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18912 == 4));
                                                }
                                                _18924 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12661));
                                                _18919 = _18920;
                                            }
                                            _18923 = _18924;
                                            _18918 = _18919;
                                        }
                                        _18922 = _18923;
                                        _18917 = _18918;
                                    }
                                    float2 _12431 = float2(0.5) / _12362;
                                    float2 _12434 = _12369 + _12431;
                                    float2 _12440 = (_12369 + float2(0.03125)) - _12431;
                                    float _12447 = _12164 * fast::clamp(1.0 - (_3985 * 0.00048828125), 0.0, 1.0);
                                    int _18927;
                                    if (_12447 > 0.300000011920928955078125)
                                    {
                                        _18927 = 1;
                                    }
                                    else
                                    {
                                        _18927 = (_12447 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12460 = max(1, (_350._m18 / _18927));
                                    float _18929;
                                    _18929 = 0.0;
                                    float _12534;
                                    for (int _18928 = 0; _18928 < _12460; _18929 = _12534, _18928++)
                                    {
                                        float3 _12506 = _12413 + (((_18917 * ((_10581 * _2458[_18928].x) - (_10579 * _2458[_18928].y))) - (_18922 * ((_10579 * _2458[_18928].x) + (_10581 * _2458[_18928].y)))) * _12391);
                                        float3 _12678 = abs(_12506);
                                        float _12680 = _12678.x;
                                        float _12682 = _12678.y;
                                        bool _12683 = _12680 >= _12682;
                                        bool _12691;
                                        if (_12683)
                                        {
                                            _12691 = _12680 >= _12678.z;
                                        }
                                        else
                                        {
                                            _12691 = _12683;
                                        }
                                        float _18930;
                                        float _18935;
                                        float _18940;
                                        int _18945;
                                        if (_12691)
                                        {
                                            bool _12697 = _12506.x > 0.0;
                                            float _18931;
                                            if (_12697)
                                            {
                                                _18931 = -_12506.z;
                                            }
                                            else
                                            {
                                                _18931 = _12506.z;
                                            }
                                            _18945 = _12697 ? 0 : 1;
                                            _18940 = _12680;
                                            _18935 = -_12506.y;
                                            _18930 = _18931;
                                        }
                                        else
                                        {
                                            bool _12717 = _12682 >= _12680;
                                            bool _12725;
                                            if (_12717)
                                            {
                                                _12725 = _12682 >= _12678.z;
                                            }
                                            else
                                            {
                                                _12725 = _12717;
                                            }
                                            float _18932;
                                            float _18937;
                                            float _18942;
                                            int _18947;
                                            if (_12725)
                                            {
                                                bool _12731 = _12506.y > 0.0;
                                                float _18938;
                                                if (_12731)
                                                {
                                                    _18938 = _12506.z;
                                                }
                                                else
                                                {
                                                    _18938 = -_12506.z;
                                                }
                                                _18947 = _12731 ? 2 : 3;
                                                _18942 = _12682;
                                                _18937 = _18938;
                                                _18932 = _12506.x;
                                            }
                                            else
                                            {
                                                bool _12749 = _12506.z > 0.0;
                                                float _18934;
                                                if (_12749)
                                                {
                                                    _18934 = _12506.x;
                                                }
                                                else
                                                {
                                                    _18934 = -_12506.x;
                                                }
                                                _18947 = _12749 ? 4 : 5;
                                                _18942 = _12678.z;
                                                _18937 = -_12506.y;
                                                _18932 = _18934;
                                            }
                                            _18945 = _18947;
                                            _18940 = _18942;
                                            _18935 = _18937;
                                            _18930 = _18932;
                                        }
                                        float2 _12774 = (float2(_18930, _18935) / float2(2.0 * _18940)) + float2(0.5);
                                        _12774.y = 1.0 - _12774.y;
                                        float3 _12530 = float3(fast::clamp(_12369 + (_12774 * float2(0.03125)), _12434, _12440), _12419);
                                        float _18950;
                                        do
                                        {
                                            if (_18945 == 0)
                                            {
                                                _18950 = _2191.sample_compare(_2191Smplr, _12530.xy, _12419);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18945 == 1)
                                                {
                                                    _18950 = _2202.sample_compare(_2202Smplr, _12530.xy, _12419);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18945 == 2)
                                                    {
                                                        _18950 = _2213.sample_compare(_2213Smplr, _12530.xy, _12419);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18945 == 3)
                                                        {
                                                            _18950 = _2224.sample_compare(_2224Smplr, _12530.xy, _12419);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18945 == 4)
                                                            {
                                                                _18950 = _2235.sample_compare(_2235Smplr, _12530.xy, _12419);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18950 = _2242.sample_compare(_2242Smplr, _12530.xy, _12419);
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
                                        _12534 = _18929 + _18950;
                                    }
                                    _18967 = _18929 / float(_12460);
                                    break;
                                } while(false);
                                if (_18967 <= 0.0)
                                {
                                    _19094 = _18566;
                                    _19093 = _18563;
                                    break;
                                }
                                bool _12226 = !_12189;
                                bool _12232;
                                if (_12226)
                                {
                                    _12232 = _350._m19 != 0;
                                }
                                else
                                {
                                    _12232 = _12226;
                                }
                                float _19080;
                                if (_12232)
                                {
                                    float _19047;
                                    do
                                    {
                                        float3 _12868 = fast::normalize(float3(dot(_12178, _3975._m4), dot(_12178, _3975._m5), dot(_12178, _3975._m3)));
                                        float2 _12881 = ((_12868.xy / float2(fast::max(_12868.z, 0.100000001490116119384765625))) * _4631) * _4631;
                                        float _12887 = length(_12881) / exp2(_3992.y);
                                        float _12989 = fast::clamp((_12887 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12989 <= 0.0)
                                        {
                                            _19047 = 1.0;
                                            break;
                                        }
                                        float3 _12996 = float3(_18242, 1.0);
                                        float4 _12998 = _1027.sample(_1027Smplr, _12996.xy, uint(rint(_12996.z)), level(_3992.y));
                                        float _12999 = _12998.w;
                                        float _12900 = 1.0 - _12999;
                                        float _12903 = _12989 * _12900;
                                        float _12920 = fast::clamp(ceil(((_12887 * _12903) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                        float3 _12937 = float3((_12881 * _12903) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _12900) / float3(_12920);
                                        float _19042;
                                        float3 _19045;
                                        _19045 = float3(_18242, _12999);
                                        _19042 = 0.0;
                                        int _19041 = 0;
                                        for (;;)
                                        {
                                            bool _12949 = _19041 < int(_12920);
                                            bool _12955;
                                            if (_12949)
                                            {
                                                _12955 = (_19042 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12955 = _12949;
                                            }
                                            if (_12955)
                                            {
                                                float3 _12959 = _19045 + _12937;
                                                float3 _13006 = float3(_12959.xy, 1.0);
                                                _19045 = _12959;
                                                _19042 = fast::max(_19042, _1027.sample(_1027Smplr, _13006.xy, uint(rint(_13006.z)), level(_3992.y)).w - _12959.z);
                                                _19041++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19047 = fast::clamp(1.0 - (_19042 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12239 = _18967 * _19047;
                                    if (_12239 <= 0.0)
                                    {
                                        _19094 = _18566;
                                        _19093 = _18563;
                                        break;
                                    }
                                    _19080 = _12239;
                                }
                                else
                                {
                                    _19080 = _18967;
                                }
                                float3 _13024 = fast::normalize(_12178 + _3980);
                                float _13035 = 1.0 - fast::clamp(dot(_13024, _3980), 0.0, 1.0);
                                float _13038 = _13035 * _13035;
                                _19094 = _18566 + ((_12299 * _18909) * _19080);
                                _19093 = _18563 + (((_12299 * _19080) * (_17889.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10686, fast::max(_10688, _10690)), 0.0, 1.0)) - _17889.xyz) * ((_13038 * _13038) * _13035)))) * ((((_18549.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_13024, _18550)), _18549.w)) * _18909));
                                break;
                            } while(false);
                            _20152 = _19094;
                            _20151 = _19093;
                        }
                        else
                        {
                            _20152 = _18566;
                            _20151 = _18563;
                        }
                    }
                    float3 _18617;
                    do
                    {
                        float4 _13172 = _1439.sample(_1439Smplr, _3975._m7);
                        float3 _13180 = ((_13172.xyz * 2.0) - float3(1.0)) * _350._m15;
                        float _13098 = length(_13180);
                        if (_13098 == 0.0)
                        {
                            _18617 = _18566;
                            break;
                        }
                        float _13124 = _13098 * ((dot(_3975._m3, fast::normalize(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz) * _13180)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13124 == 0.0)
                        {
                            _18617 = _18566;
                            break;
                        }
                        float3 _13140 = (_3975._m0 * 0.0500000007450580596923828125) + float3(float(_350._m11) * 0.0005000000237487256526947021484375);
                        float3 _13195 = floor(_13140);
                        float3 _13198 = _13140 - _13195;
                        float3 _13206 = (_13198 * _13198) * (float3(3.0) - (_13198 * 2.0));
                        float3 _13280 = fract(_13195 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13289 = _13280 + float3(dot(_13280, _13280.yxz + float3(19.1900005340576171875)));
                        float _13291 = _13289.x;
                        float _13293 = _13289.y;
                        float _13296 = _13289.z;
                        float3 _13323 = fract((_13195 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13332 = _13323 + float3(dot(_13323, _13323.yxz + float3(19.1900005340576171875)));
                        float _13334 = _13332.x;
                        float _13336 = _13332.y;
                        float _13339 = _13332.z;
                        float _13220 = _13206.x;
                        float3 _13366 = fract((_13195 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13375 = _13366 + float3(dot(_13366, _13366.yxz + float3(19.1900005340576171875)));
                        float _13377 = _13375.x;
                        float _13379 = _13375.y;
                        float _13382 = _13375.z;
                        float3 _13409 = fract((_13195 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13418 = _13409 + float3(dot(_13409, _13409.yxz + float3(19.1900005340576171875)));
                        float _13420 = _13418.x;
                        float _13422 = _13418.y;
                        float _13425 = _13418.z;
                        float _13238 = _13206.z;
                        float3 _13452 = fract((_13195 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13461 = _13452 + float3(dot(_13452, _13452.yxz + float3(19.1900005340576171875)));
                        float _13463 = _13461.x;
                        float _13465 = _13461.y;
                        float _13468 = _13461.z;
                        float3 _13495 = fract((_13195 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13504 = _13495 + float3(dot(_13495, _13495.yxz + float3(19.1900005340576171875)));
                        float _13506 = _13504.x;
                        float _13508 = _13504.y;
                        float _13511 = _13504.z;
                        float3 _13538 = fract((_13195 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13547 = _13538 + float3(dot(_13538, _13538.yxz + float3(19.1900005340576171875)));
                        float _13549 = _13547.x;
                        float _13551 = _13547.y;
                        float _13554 = _13547.z;
                        float3 _13581 = fract((_13195 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13590 = _13581 + float3(dot(_13581, _13581.yxz + float3(19.1900005340576171875)));
                        float _13592 = _13590.x;
                        float _13594 = _13590.y;
                        float _13597 = _13590.z;
                        float _13275 = mix(mix(mix(dot(_13198, float3(-1.0) + (fract(float3((_13291 + _13293) * _13296, (_13291 + _13296) * _13293, (_13293 + _13296) * _13291)) * 2.0)), dot(_13198 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13334 + _13336) * _13339, (_13334 + _13339) * _13336, (_13336 + _13339) * _13334)) * 2.0)), _13220), mix(dot(_13198 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13377 + _13379) * _13382, (_13377 + _13382) * _13379, (_13379 + _13382) * _13377)) * 2.0)), dot(_13198 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13420 + _13422) * _13425, (_13420 + _13425) * _13422, (_13422 + _13425) * _13420)) * 2.0)), _13220), _13238), mix(mix(dot(_13198 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13463 + _13465) * _13468, (_13463 + _13468) * _13465, (_13465 + _13468) * _13463)) * 2.0)), dot(_13198 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13506 + _13508) * _13511, (_13506 + _13511) * _13508, (_13508 + _13511) * _13506)) * 2.0)), _13220), mix(dot(_13198 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13549 + _13551) * _13554, (_13549 + _13554) * _13551, (_13551 + _13554) * _13549)) * 2.0)), dot(_13198 - float3(1.0), float3(-1.0) + (fract(float3((_13592 + _13594) * _13597, (_13592 + _13597) * _13594, (_13594 + _13597) * _13592)) * 2.0)), _13220), _13238), _13206.y);
                        _18617 = _18566 + fast::max(float3(0.0), ((_11010 + _18566) * _13124) * fast::clamp(powr(1.019999980926513671875 - abs(_13275), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13648 = (_1051._m7 & 112) != int(0u);
                    bool _13652 = (_1051._m7 & 8) != int(0u);
                    bool _13655 = _1051._m13 != 0;
                    float _13794 = 1.0 - fast::clamp(_10565 * 0.001953125, 0.0, 1.0);
                    float3 _18619;
                    float3 _18620;
                    _18620 = _18617;
                    _18619 = _18563;
                    float3 _20165;
                    float3 _20166;
                    float _20321;
                    float _18767;
                    for (int _18618 = 0; _18618 < _350._m27; _18767 = _20321, _18620 = _20166, _18619 = _20165, _18618++)
                    {
                        float3 _13677 = fast::normalize(_350._m2 * float4(_350._m29[_18618]._m0.xyz, 0.0)).xyz;
                        float _13681 = dot(_13677, _18550);
                        float _18735;
                        if ((_13648 || _13652) || _13655)
                        {
                            _18735 = abs(_13681);
                        }
                        else
                        {
                            _18735 = fast::max(0.0, _13681);
                        }
                        if (_18735 <= 0.0)
                        {
                            _20321 = _18767;
                            _20166 = _18620;
                            _20165 = _18619;
                            continue;
                        }
                        float _18801;
                        if (_350._m29[_18618]._m5 > 0.0)
                        {
                            float _13838 = mix(1.0, _1633.sample(_1633Smplr, (((_3975._m0.xy + (_350._m41.xy * (_350._m41.z - _3975._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_18618]._m5 * fast::clamp(1.0 - ((_3975._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                            if (_13838 <= 0.0)
                            {
                                _20321 = _18767;
                                _20166 = _18620;
                                _20165 = _18619;
                                continue;
                            }
                            _18801 = _13838;
                        }
                        else
                        {
                            _18801 = 1.0;
                        }
                        float _18762;
                        do
                        {
                            if (_350._m29[_18618]._m3 == 0)
                            {
                                _18762 = 1.0;
                                break;
                            }
                            float2 _13890 = float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy);
                            bool _18754;
                            float _18763;
                            int _18738 = 0;
                            for (;;)
                            {
                                if (_18738 < _350._m29[_18618]._m3)
                                {
                                    int _13973 = _18738 / 4;
                                    int _13975 = spvSMod(_18738, 4);
                                    float4 _13991 = _350._m29[_18618]._m7[_18738] * float4(_3975._m0 + (_10956 * _350._m29[_18618]._m2[_13973][_13975]), 1.0);
                                    float _13994 = _13991.x * 0.5;
                                    float _13995 = _13994 + 0.5;
                                    float _13998 = _13991.y * 0.5;
                                    float _13999 = 0.5 - _13998;
                                    float _14001 = _13991.z;
                                    float3 _14002 = float3(_13995, _13999, _14001);
                                    float _14018 = _13890.x * 2.0;
                                    float _14019 = fast::min(fast::min(_13995, _13999), fast::min(0.5 - _13994, _13998 + 0.5)) - _14018;
                                    if ((isunordered(_14019, 0.0) || _14019 < 0.0))
                                    {
                                        _18738++;
                                        continue;
                                    }
                                    float _14067 = float(_350._m29[_18618]._m4 + _18738);
                                    int _18739;
                                    float _18740;
                                    _18740 = 0.0;
                                    _18739 = -1;
                                    float _18761;
                                    for (; _18739 <= 1; _18740 = _18761, _18739++)
                                    {
                                        _18761 = _18740;
                                        for (int _18759 = -1; _18759 <= 1; )
                                        {
                                            float4 _14094 = float4(_14002.xy + (float2(float(_18739), float(_18759)) * _13890), _14067, _14001);
                                            _18761 += _1749.sample_compare(_1749Smplr, _14094.xy, uint(rint(_14094.z)), _14001);
                                            _18759++;
                                            continue;
                                        }
                                    }
                                    float _14108 = _18740 * 0.111111111938953399658203125;
                                    int _14039 = _18738 + 1;
                                    bool _14045 = _350._m29[_18618]._m6 > 0.0;
                                    float _18741;
                                    if ((_14039 == _350._m29[_18618]._m3) && _14045)
                                    {
                                        _18741 = mix(1.0, _14108, fast::clamp(_14019 / _350._m29[_18618]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18741 = _14108;
                                    }
                                    float _13915 = _14019 * 10.0;
                                    bool _13917 = _13915 < 1.0;
                                    bool _13924;
                                    if (_13917)
                                    {
                                        _13924 = _14039 < _350._m29[_18618]._m3;
                                    }
                                    else
                                    {
                                        _13924 = _13917;
                                    }
                                    float _18751;
                                    if (_13924)
                                    {
                                        float4 _14133 = _350._m29[_18618]._m7[_14039] * float4(_3975._m0 + (_10956 * _350._m29[_18618]._m2[_14039 / 4][spvSMod(_14039, 4)]), 1.0);
                                        float _14136 = _14133.x * 0.5;
                                        float _14137 = _14136 + 0.5;
                                        float _14140 = _14133.y * 0.5;
                                        float _14141 = 0.5 - _14140;
                                        float _14143 = _14133.z;
                                        float3 _14144 = float3(_14137, _14141, _14143);
                                        float _14161 = fast::min(fast::min(_14137, _14141), fast::min(0.5 - _14136, _14140 + 0.5)) - _14018;
                                        float _18752;
                                        if (_14161 >= 0.0)
                                        {
                                            float _14209 = float(_350._m29[_18618]._m4 + _14039);
                                            int _18746;
                                            float _18747;
                                            _18747 = 0.0;
                                            _18746 = -1;
                                            float _18758;
                                            for (; _18746 <= 1; _18747 = _18758, _18746++)
                                            {
                                                _18758 = _18747;
                                                for (int _18756 = -1; _18756 <= 1; )
                                                {
                                                    float4 _14236 = float4(_14144.xy + (float2(float(_18746), float(_18756)) * _13890), _14209, _14143);
                                                    _18758 += _1749.sample_compare(_1749Smplr, _14236.xy, uint(rint(_14236.z)), _14143);
                                                    _18756++;
                                                    continue;
                                                }
                                            }
                                            float _14250 = _18747 * 0.111111111938953399658203125;
                                            float _18748;
                                            if (((_18738 + 2) == _350._m29[_18618]._m3) && _14045)
                                            {
                                                _18748 = mix(1.0, _14250, fast::clamp(_14161 / _350._m29[_18618]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18748 = _14250;
                                            }
                                            _18752 = mix(_18748, _18741, _13915);
                                        }
                                        else
                                        {
                                            float _18753;
                                            if (_14045)
                                            {
                                                _18753 = mix(1.0, _18741, _13915);
                                            }
                                            else
                                            {
                                                _18753 = _18741;
                                            }
                                            _18752 = _18753;
                                        }
                                        _18751 = _18752;
                                    }
                                    else
                                    {
                                        _18751 = _18741;
                                    }
                                    _18763 = _18751;
                                    _18754 = true;
                                    break;
                                }
                                else
                                {
                                    _18763 = _18767;
                                    _18754 = false;
                                    break;
                                }
                            }
                            if (_18754)
                            {
                                _18762 = _18763;
                                break;
                            }
                            _18762 = 1.0;
                            break;
                        } while(false);
                        float _13723 = _18801 * _18762;
                        if (_13723 <= 0.0)
                        {
                            _20321 = _18762;
                            _20166 = _18620;
                            _20165 = _18619;
                            continue;
                        }
                        bool _13729 = !_13655;
                        bool _13735;
                        if (_13729)
                        {
                            _13735 = _350._m19 != 0;
                        }
                        else
                        {
                            _13735 = _13729;
                        }
                        bool _13741;
                        if (_13735)
                        {
                            _13741 = _4631 != 0.0;
                        }
                        else
                        {
                            _13741 = _13735;
                        }
                        float _18899;
                        if (_13741 && (_13794 > 0.0))
                        {
                            float _18854;
                            do
                            {
                                float3 _14288 = fast::normalize(float3(dot(_13677, _3975._m4), dot(_13677, _3975._m5), dot(_13677, _3975._m3)));
                                float2 _14301 = ((_14288.xy / float2(fast::max(_14288.z, 0.100000001490116119384765625))) * _4631) * _4631;
                                float _14307 = length(_14301) / exp2(_3992.y);
                                float _14409 = fast::clamp((_14307 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14409 <= 0.0)
                                {
                                    _18854 = 1.0;
                                    break;
                                }
                                float3 _14416 = float3(_18242, 1.0);
                                float4 _14418 = _1027.sample(_1027Smplr, _14416.xy, uint(rint(_14416.z)), level(_3992.y));
                                float _14419 = _14418.w;
                                float _14320 = 1.0 - _14419;
                                float _14323 = _14409 * _14320;
                                float _14340 = fast::clamp(ceil(((_14307 * _14323) * 2.0) * _350._m21), 1.0, 16.0 * _350._m21);
                                float3 _14357 = float3((_14301 * _14323) * (float2(1.0) / float2(int3(_1027.get_width(), _1027.get_height(), _1027.get_array_size()).xy)), _14320) / float3(_14340);
                                float _18849;
                                float3 _18852;
                                _18852 = float3(_18242, _14419);
                                _18849 = 0.0;
                                int _18848 = 0;
                                for (;;)
                                {
                                    bool _14369 = _18848 < int(_14340);
                                    bool _14375;
                                    if (_14369)
                                    {
                                        _14375 = (_18849 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14375 = _14369;
                                    }
                                    if (_14375)
                                    {
                                        float3 _14379 = _18852 + _14357;
                                        float3 _14426 = float3(_14379.xy, 1.0);
                                        _18852 = _14379;
                                        _18849 = fast::max(_18849, _1027.sample(_1027Smplr, _14426.xy, uint(rint(_14426.z)), level(_3992.y)).w - _14379.z);
                                        _18848++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18854 = fast::clamp(1.0 - (_18849 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13753 = _13723 * mix(1.0, _18854, _13794);
                            if (_13753 <= 0.0)
                            {
                                _20321 = _18762;
                                _20166 = _18620;
                                _20165 = _18619;
                                continue;
                            }
                            _18899 = _13753;
                        }
                        else
                        {
                            _18899 = _13723;
                        }
                        float3 _14449 = (_350._m29[_18618]._m1.xyz * _350._m29[_18618]._m1.w) * _350._m13;
                        float3 _14462 = powr(fast::max(mix(float3(dot(_14449, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14449, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _14477 = fast::normalize(_13677 + _3980);
                        float _14488 = 1.0 - fast::clamp(dot(_14477, _3980), 0.0, 1.0);
                        float _14491 = _14488 * _14488;
                        _20321 = _18762;
                        _20166 = _18620 + ((_14462 * _18735) * _18899);
                        _20165 = _18619 + (((_14462 * _18899) * (_17889.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10686, fast::max(_10688, _10690)), 0.0, 1.0)) - _17889.xyz) * ((_14491 * _14491) * _14488)))) * ((((_18549.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_14477, _18550)), _18549.w)) * _18735));
                    }
                    _18627 = _18619;
                    _18622 = _18620;
                    _18621 = _11010;
                }
                else
                {
                    _18627 = float3(0.0);
                    _18622 = float3(0.0);
                    _18621 = float3(0.0);
                }
                float3 _18636;
                float3 _18637;
                float3 _18638;
                if (_10567 > 0.0)
                {
                    float3 _10605 = float3(_10567);
                    bool _14557;
                    if (_3914)
                    {
                        _14557 = (_1051._m7 & 120) == 0;
                    }
                    else
                    {
                        _14557 = _3914;
                    }
                    float3 _14560 = fast::normalize(_3975._m1);
                    float3 _18624;
                    _18624 = float3(0.0);
                    float3 _20167;
                    for (int _18623 = 0; _18623 < _350._m27; _18624 = _20167, _18623++)
                    {
                        float _14573 = dot(_350._m29[_18623]._m0.xyz, _14560);
                        float _18713;
                        if (_14557)
                        {
                            _18713 = fast::max(0.0, _14573);
                        }
                        else
                        {
                            _18713 = abs(_14573);
                        }
                        if (_18713 <= 0.0)
                        {
                            _20167 = _18624;
                            continue;
                        }
                        float _18715;
                        if (_350._m29[_18623]._m5 > 0.0)
                        {
                            _18715 = mix(1.0, _1633.sample(_1633Smplr, (((_3975._m0.xy + (_350._m41.xy * (_350._m41.z - _3975._m0.z))) - _350._m40.xy) * _350._m40.zw), level(0.0)).x, _350._m29[_18623]._m5 * fast::clamp(1.0 - ((_3975._m0.z - _350._m41.z) * _350._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18715 = 1.0;
                        }
                        float _18728;
                        if (_18715 > 0.0)
                        {
                            float _18718;
                            do
                            {
                                int _14689 = _350._m29[_18623]._m3 - 1;
                                if (_14689 < 0)
                                {
                                    _18718 = 1.0;
                                    break;
                                }
                                float4 _14770 = _350._m29[_18623]._m7[_14689] * float4(_3975._m0 + (_14560 * _350._m29[_18623]._m2[_14689 / 4][spvSMod(_14689, 4)]), 1.0);
                                float _14773 = _14770.x * 0.5;
                                float _14774 = _14773 + 0.5;
                                float _14777 = _14770.y * 0.5;
                                float _14778 = 0.5 - _14777;
                                float _14780 = _14770.z;
                                float _14798 = fast::min(fast::min(_14774, _14778), fast::min(0.5 - _14773, _14777 + 0.5)) - ((float2(1.0) / float2(int3(_1749.get_width(), _1749.get_height(), _1749.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14798, 0.0) || _14798 < 0.0))
                                {
                                    _18718 = 1.0;
                                    break;
                                }
                                float4 _14725 = float4(_14774, _14778, float(_350._m29[_18623]._m4 + _14689), _14780);
                                float _14727 = _1749.sample_compare(_1749Smplr, _14725.xy, uint(rint(_14725.z)), _14780);
                                float _18717;
                                if (_350._m29[_18623]._m6 > 0.0)
                                {
                                    _18717 = mix(1.0, _14727, fast::clamp(_14798 / _350._m29[_18623]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18717 = _14727;
                                }
                                _18718 = _18717;
                                break;
                            } while(false);
                            _18728 = _18715 * _18718;
                        }
                        else
                        {
                            _18728 = _18715;
                        }
                        float3 _14820 = (_350._m29[_18623]._m1.xyz * _350._m29[_18623]._m1.w) * _350._m13;
                        _20167 = _18624 + ((powr(fast::max(mix(float3(dot(_14820, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14820, float3(_350._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18713) * _18728);
                    }
                    _18638 = mix(_18621, _3975._m9, _10605);
                    _18637 = mix(_18622, _3975._m10 + _18624, _10605);
                    _18636 = _18627 * (1.0 - _10567);
                }
                else
                {
                    _18638 = _18621;
                    _18637 = _18622;
                    _18636 = _18627;
                }
                float4 _4445 = out.m_3909;
                float3 _14854 = powr(fast::max((powr(fast::max(_4445.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18638 + _18637, float3(_1051._m18))) + (_18636 * _1051._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3909.x = _14854.x;
                out.m_3909.y = _14854.y;
                out.m_3909.z = _14854.z;
            }
            if ((_1051._m13 & 262144) == 262144)
            {
                float4 _4470 = out.m_3909;
                float3 _4472 = _4470.xyz + (_18268.xyz * _1051._m19);
                out.m_3909.x = _4472.x;
                out.m_3909.y = _4472.y;
                out.m_3909.z = _4472.z;
            }
            float4 _4480 = out.m_3909;
            float4 _18711;
            do
            {
                float _14982 = _350._m6.w * _350._m34;
                float3 _15056 = transpose(float3x3(_350._m2[0].xyz, _350._m2[1].xyz, _350._m2[2].xyz)) * _350._m2[3].xyz;
                float3 _15057 = -_15056;
                float _15009 = _15057.z;
                float _15013 = fast::min(_15009, _3975._m0.z);
                float _15017 = fast::max(_15009, _3975._m0.z);
                float _15020 = _15017 - _15013;
                float _18688;
                if (_15020 > 1.0)
                {
                    _18688 = ((fast::min(_15017, _350._m35) - fast::min(_15013, _350._m35)) + (_350._m37 * (exp((-fast::max(fast::max(_15013, _350._m35) - _350._m35, 0.0)) / _350._m37) - exp((-fast::max(fast::max(_15017, _350._m35) - _350._m35, 0.0)) / _350._m37)))) / _15020;
                }
                else
                {
                    _18688 = exp((-fast::max((0.5 * (_15013 + _15017)) - _350._m35, 0.0)) / _350._m37);
                }
                float _14996 = _14982 * smoothstep(_350._m7.x, fast::max(_350._m7.y, _350._m7.x + 1.0), _3985 * mix(_18688, 1.0, _350._m36));
                float _18693;
                do
                {
                    if (_350._m6.w <= 0.0)
                    {
                        _18693 = 0.0;
                        break;
                    }
                    float _18689;
                    do
                    {
                        if (_350._m28.y <= 0.0)
                        {
                            _18689 = 0.0;
                            break;
                        }
                        _18689 = smoothstep(_350._m28.x, fast::max(_350._m28.y, _350._m28.x + 1.0), distance(_15057, _3975._m0));
                        break;
                    } while(false);
                    float _18692;
                    do
                    {
                        if (_350._m7.w <= 0.0)
                        {
                            _18692 = 0.0;
                            break;
                        }
                        float _18691;
                        _18691 = 0.0;
                        for (int _18690 = 0; _18690 < 16; )
                        {
                            float2 _15224 = mix(_15057.xy, _3975._m0.xy, float2((float(_18690) + 0.5) * 0.0625));
                            float2 _15235 = fast::min(_15224 - _350._m8.xy, _350._m8.zw - _15224);
                            _18691 += (1.0 - smoothstep(0.0, _350._m7.w, fast::min(_15235.x, _15235.y)));
                            _18690++;
                            continue;
                        }
                        _18692 = 1.0 - exp(-(((_18691 * 0.375) * distance(_15057.xy, _3975._m0.xy)) / _350._m7.w));
                        break;
                    } while(false);
                    _18693 = _350._m6.w * fast::max(_18689, _18692);
                    break;
                } while(false);
                float _18700;
                if ((_1051._m13 & 16777216) == 16777216)
                {
                    _18700 = 1.0 - smoothstep(_1051._m23, _1051._m24, _3985);
                }
                else
                {
                    _18700 = 1.0;
                }
                if ((_1051._m13 & 67108864) == 67108864)
                {
                    float3 _14896 = mix(_4480.xyz, _350._m6.xyz, float3(_14996));
                    float4 _18140;
                    _18140.x = _14896.x;
                    _18140.y = _14896.y;
                    _18140.z = _14896.z;
                    float3 _15275 = fast::normalize(_3975._m0 + _15056);
                    float4 _15309 = _922.sample(_922Smplr, float3(-_15275.x, _15275.yz));
                    float _15332 = fast::max(dot(_15275, _350._m31.xyz), 0.0);
                    float _15336 = 1.0 - abs(_15275.z);
                    float _18706;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _18706 = 0.0;
                            break;
                        }
                        float3 _15391 = fast::normalize(_15275);
                        float _15393 = _15391.z;
                        float _18705;
                        if (_15393 > 0.0)
                        {
                            _18705 = fast::clamp((fast::max(_350._m35 - _15009, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_15009, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_15393 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18705 = 1.0;
                        }
                        _18706 = (_14982 * (1.0 - smoothstep(0.0, _350._m7.z, _15393))) * mix(_18705, 1.0, _350._m36);
                        break;
                    } while(false);
                    _18711 = float4(mix(_18140.xyz, mix((_15309.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_15332 * _15332) * _15332) * _15332) * _15336) * _15336) + (0.5 * powr(_15332, 64.0)))), _350._m6.xyz, float3(fast::max(_18706, _350._m6.w * _350._m30.w))), float3(_18693)), _4480.w * _18700);
                    break;
                }
                float4 _18712;
                if (_1051._m25 < 0.0)
                {
                    float3 _14933 = mix(_4480.xyz, _350._m6.xyz, float3(_14996));
                    float4 _18162 = _4480;
                    _18162.x = _14933.x;
                    _18162.y = _14933.y;
                    _18162.z = _14933.z;
                    float3 _15476 = fast::normalize(_3975._m0 + _15056);
                    float4 _15510 = _922.sample(_922Smplr, float3(-_15476.x, _15476.yz));
                    float _15533 = fast::max(dot(_15476, _350._m31.xyz), 0.0);
                    float _15537 = 1.0 - abs(_15476.z);
                    float _18702;
                    do
                    {
                        if (_350._m7.z <= 0.0)
                        {
                            _18702 = 0.0;
                            break;
                        }
                        float3 _15592 = fast::normalize(_15476);
                        float _15594 = _15592.z;
                        float _18701;
                        if (_15594 > 0.0)
                        {
                            _18701 = fast::clamp((fast::max(_350._m35 - _15009, 0.0) + (_350._m37 * exp((-fast::max(fast::max(_15009, _350._m35) - _350._m35, 0.0)) / _350._m37))) / (_15594 * _350._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18701 = 1.0;
                        }
                        _18702 = (_14982 * (1.0 - smoothstep(0.0, _350._m7.z, _15594))) * mix(_18701, 1.0, _350._m36);
                        break;
                    } while(false);
                    float3 _14946 = mix(_18162.xyz, mix((_15510.xyz * _350._m30.xyz) + (_350._m33.xyz * ((((((_15533 * _15533) * _15533) * _15533) * _15537) * _15537) + (0.5 * powr(_15533, 64.0)))), _350._m6.xyz, float3(fast::max(_18702, _350._m6.w * _350._m30.w))), float3(_18693));
                    float4 _18175 = _18162;
                    _18175.x = _14946.x;
                    _18175.y = _14946.y;
                    _18175.z = _14946.z;
                    _18712 = _18175;
                }
                else
                {
                    _18712 = mix(float4(_1051._m25, _1051._m25, _1051._m25, _1051._m26), _4480, float4(((1.0 - _14996) * (1.0 - _18693)) * _18700));
                }
                _18711 = _18712;
                break;
            } while(false);
            out.m_3909 = _18711;
        }
        if (_350._m26 == 1)
        {
            float3 _19529;
            do
            {
                int3 _15721 = clamp(int3(floor(((_3975._m0 - _350._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_350._m5._m3.xyz) - int3(1));
                int _15748 = (((((_15721.z * int(_350._m5._m3.y)) + _15721.y) * int(_350._m5._m3.x)) + _15721.x) * 2) + 1;
                if (_1365._m0[_15748] < 3)
                {
                    _19529 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1365._m0[_15748] < 6)
                    {
                        _19529 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1365._m0[_15748] < 9)
                        {
                            _19529 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19529 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3909.x = _19529.x;
            out.m_3909.y = _19529.y;
            out.m_3909.z = _19529.z;
        }
        break;
    } while(false);
    return out;
}


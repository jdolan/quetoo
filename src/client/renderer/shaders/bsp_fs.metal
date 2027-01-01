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

struct _277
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

struct _348
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _353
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

struct _355
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _348 _m5;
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
    _353 _m29[2];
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

struct _1076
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

struct _1400
{
    int _m0[1];
};

struct _1417
{
    int _m0[1];
};

struct _3147
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3149
{
    int _m0;
    _3147 _m1[1];
};

struct _3179
{
    int _m0;
    _3147 _m1[1];
};

struct _3186
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18737 = {};
constant float3 _18741 = {};
constant float4 _18751 = {};
constant float4 _21161 = {};

constant spvUnsafeArray<float2, 16> _2495 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3990 [[color(0)]];
    float m_3978 [[color(1)]];
};

struct main0_in
{
    float3 m_4056_m0 [[user(locn0)]];
    float3 m_4056_m1 [[user(locn1)]];
    float3 m_4056_m2 [[user(locn2)]];
    float3 m_4056_m3 [[user(locn3)]];
    float3 m_4056_m4 [[user(locn4)]];
    float3 m_4056_m5 [[user(locn5)]];
    float2 m_4056_m6 [[user(locn6)]];
    float3 m_4056_m7 [[user(locn7)]];
    float4 m_4056_m8 [[user(locn8)]];
    float3 m_4056_m9 [[user(locn9)]];
    float3 m_4056_m10 [[user(locn10)]];
    float m_4056_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _355& _357 [[buffer(0)]], constant _3186& _3188 [[buffer(1)]], constant _1076& _1078 [[buffer(2)]], const device _3149& _3151 [[buffer(3)]], const device _3179& _3181 [[buffer(4)]], const device _1400& _1402 [[buffer(5)]], const device _1417& _1419 [[buffer(6)]], texture2d_array<float> _1054 [[texture(0)]], depth2d<float> _2228 [[texture(1)]], depth2d<float> _2239 [[texture(2)]], depth2d<float> _2250 [[texture(3)]], depth2d<float> _2261 [[texture(4)]], depth2d<float> _2272 [[texture(5)]], depth2d<float> _2279 [[texture(6)]], texture3d<float> _1476 [[texture(7)]], texture3d<float> _1491 [[texture(8)]], texturecube<float> _949 [[texture(9)]], texture2d<float> _1212 [[texture(10)]], texture2d<float> _1216 [[texture(11)]], texture2d<float> _4337 [[texture(12)]], texture2d_array<float> _4037 [[texture(13)]], depth2d_array<float> _1786 [[texture(14)]], texture2d<float> _1670 [[texture(15)]], sampler _1054Smplr [[sampler(0)]], sampler _2228Smplr [[sampler(1)]], sampler _2239Smplr [[sampler(2)]], sampler _2250Smplr [[sampler(3)]], sampler _2261Smplr [[sampler(4)]], sampler _2272Smplr [[sampler(5)]], sampler _2279Smplr [[sampler(6)]], sampler _1476Smplr [[sampler(7)]], sampler _1491Smplr [[sampler(8)]], sampler _949Smplr [[sampler(9)]], sampler _1212Smplr [[sampler(10)]], sampler _1216Smplr [[sampler(11)]], sampler _4337Smplr [[sampler(12)]], sampler _4037Smplr [[sampler(13)]], sampler _1786Smplr [[sampler(14)]], sampler _1670Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _277 _4056 = {};
    _4056._m0 = in.m_4056_m0;
    _4056._m1 = in.m_4056_m1;
    _4056._m2 = in.m_4056_m2;
    _4056._m3 = in.m_4056_m3;
    _4056._m4 = in.m_4056_m4;
    _4056._m5 = in.m_4056_m5;
    _4056._m6 = in.m_4056_m6;
    _4056._m7 = in.m_4056_m7;
    _4056._m8 = in.m_4056_m8;
    _4056._m9 = in.m_4056_m9;
    _4056._m10 = in.m_4056_m10;
    _4056._m11 = in.m_4056_m11;
    do
    {
        out.m_3978 = gl_FragCoord.z;
        if (_357._m25 != 0)
        {
            out.m_3990 = float4(1.0);
            break;
        }
        bool _3995 = _1078._m13 == 0;
        bool _4003;
        if (_3995)
        {
            _4003 = (_1078._m7 & 24576) != 0;
        }
        else
        {
            _4003 = _3995;
        }
        bool _4010;
        if (_4003)
        {
            _4010 = (_1078._m7 & 112) == 0;
        }
        else
        {
            _4010 = _4003;
        }
        bool _4016;
        if (_4010)
        {
            _4016 = _3188._m2 >= 0;
        }
        else
        {
            _4016 = _4010;
        }
        if (_4016)
        {
            float2 _4027 = gl_FragCoord.xy / float2(_357._m0.zw);
            float2 _20689;
            if (_3188._m3 != 0)
            {
                float2 _18111 = _4027;
                _18111.x = 1.0 - _4027.x;
                _20689 = _18111;
            }
            else
            {
                _20689 = _4027;
            }
            float3 _4045 = float3(_20689, float(_3188._m2));
            out.m_3990 = float4(_4037.sample(_4037Smplr, _4045.xy, uint(rint(_4045.z))).xyz, 1.0);
            break;
        }
        float _4712;
        float3 _4061 = fast::normalize(-_4056._m2);
        float _4066 = length(_4056._m2);
        float2 _4073;
        _4073.x = _1054.calculate_clamped_lod(_1054Smplr, _4056._m6);
        _4073.y = _1054.calculate_unclamped_lod(_1054Smplr, _4056._m6);
        float2 _18789;
        do
        {
            _4712 = _1078._m11;
            if (_4712 == 0.0)
            {
                _18789 = _4056._m6;
                break;
            }
            float _4911 = 1.0 - fast::clamp((_4066 - _357._m17) * 0.001953125, 0.0, 1.0);
            if (_4911 <= 0.0)
            {
                _18789 = _4056._m6;
                break;
            }
            float3 _4744 = fast::normalize(_4061 * float3x3(_4056._m4, _4056._m5, _4056._m3));
            float2 _4757 = ((_4744.xy / float2(fast::max(_4744.z, 0.100000001490116119384765625))) * _4712) * _4712;
            float _4763 = length(_4757) / exp2(_4073.y);
            float _4767 = fast::clamp((_4763 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4911;
            if (_4767 <= 0.0)
            {
                _18789 = _4056._m6;
                break;
            }
            float _4787 = fast::clamp(ceil(((_4763 * _4767) * 2.0) * _357._m20), 1.0, 64.0 * _357._m20);
            float2 _4797 = (_4757 * _4767) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy));
            float2 _4800 = _4797 / float2(_4787);
            float _4802 = 1.0 / _4787;
            float2 _4812 = _4056._m6 + (_4797 * (1.0 - _1078._m12));
            float3 _4936 = float3(_4812, 1.0);
            float _4929 = 1.0 - _1054.sample(_1054Smplr, _4936.xy, uint(rint(_4936.z)), level(_4073.y)).w;
            float _18775;
            float _18776;
            float _18779;
            float _18781;
            float2 _18785;
            float2 _18787;
            float2 _18787_copy;
            _18787 = _4812;
            _18785 = _4812;
            _18781 = 0.0;
            _18779 = _4929;
            _18776 = _4929;
            _18775 = 0.0;
            for (int _18774 = 0; (_18774 < int(_4787)) && (_18775 < _18776); )
            {
                float2 _4836 = _18787 - _4800;
                float3 _4954 = float3(_4836, 1.0);
                _18787_copy = _18787;
                _18787 = _4836;
                _18785 = _18787_copy;
                _18781 = _18775;
                _18779 = _18776;
                _18776 = 1.0 - _1054.sample(_1054Smplr, _4954.xy, uint(rint(_4954.z)), level(_4073.y)).w;
                _18775 += _4802;
                _18774++;
                continue;
            }
            float _18778;
            float _18780;
            float _18782;
            float _18783;
            float2 _18784;
            float2 _18786;
            _18786 = _18787;
            _18784 = _18785;
            _18783 = _18775;
            _18782 = _18776;
            _18780 = _18781;
            _18778 = _18779;
            for (int _18777 = 0; _18777 < _357._m22; )
            {
                float2 _4857 = _18784 + _18786;
                float2 _4858 = _4857 * 0.5;
                float _4861 = _18780 + _18783;
                float _4862 = _4861 * 0.5;
                float3 _4972 = float3(_4858, 1.0);
                float _4965 = 1.0 - _1054.sample(_1054Smplr, _4972.xy, uint(rint(_4972.z)), level(_4073.y)).w;
                bool _4869 = _4862 < _4965;
                bool2 _21163 = bool2(_4869);
                _18786 = select(_4858, _18786, _21163);
                _18784 = select(_18784, _4858, _21163);
                _18783 = _4869 ? _18783 : _4862;
                _18782 = _4869 ? _18782 : _4965;
                _18780 = _4869 ? _4862 : _18780;
                _18778 = _4869 ? _4965 : _18778;
                _18777++;
                continue;
            }
            float _4885 = _18778 - _18780;
            _18789 = mix(_18784, _18786, float2(fast::clamp(_4885 / fast::max(_4885 - (_18782 - _18783), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3995)
        {
            float3 _4982 = float3(_18789, 0.0);
            float4 _4983 = _1054.sample(_1054Smplr, _4982.xy, uint(rint(_4982.z)));
            float4 _19891;
            if (_357._m26 == 2)
            {
                float3 _19889;
                do
                {
                    int3 _5043 = clamp(int3(floor(((_4056._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                    int _5070 = (((((_5043.z * int(_357._m5._m3.y)) + _5043.y) * int(_357._m5._m3.x)) + _5043.x) * 2) + 1;
                    if (_1402._m0[_5070] < 3)
                    {
                        _19889 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1402._m0[_5070] < 6)
                        {
                            _19889 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1402._m0[_5070] < 9)
                            {
                                _19889 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19889 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4992 = _19889 * (0.5 + dot(_4983.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18117 = _4983;
                _18117.x = _4992.x;
                _18117.y = _4992.y;
                _18117.z = _4992.z;
                _19891 = _18117;
            }
            else
            {
                _19891 = _4983;
            }
            out.m_3990 = _19891;
            out.m_3990 *= _4056._m8;
            float _5089 = _4066 - _357._m17;
            float _5091 = fast::clamp(_5089 * 0.0078125, 0.0, 1.0);
            float3 _19994;
            float3 _19995;
            float3 _20000;
            float4 _20015;
            float3 _20019;
            if (_5091 < 1.0)
            {
                float4 _19922;
                float3 _19923;
                if ((_1078._m13 & 131072) == 131072)
                {
                    float _5168 = powr(1.0 + _1078._m10, 4.0);
                    _19923 = fast::normalize(_4056._m3);
                    _19922 = float4(_19891.xyz * powr(8.0 / (_5168 + 2.0), 0.4545454680919647216796875), _5168);
                }
                else
                {
                    float3 _5230 = float3(_18789, 1.0);
                    float3 _5241 = float3(_1078._m9, _1078._m9, 1.0);
                    float3 _5268 = float3(_18789, 2.0);
                    float4 _5269 = _1054.sample(_1054Smplr, _5268.xy, uint(rint(_5268.z)));
                    float2 _5278;
                    _5278.x = _1054.calculate_clamped_lod(_1054Smplr, _18789);
                    _5278.y = _1054.calculate_unclamped_lod(_1054Smplr, _18789);
                    float3 _5289 = (_1054.sample(_1054Smplr, _5230.xy, uint(rint(_5230.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _5301 = (_1054.sample(_1054Smplr, _5230.xy, uint(rint(_5230.z)), level(fast::max(1.0, _5278.x))).xyz * 2.0) - float3(1.0);
                    float _5339 = length(_5289);
                    float _5345 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _5278.x, 0.0, 1.0);
                    float _5362 = length(_5301);
                    float _5318 = powr(1.0 + (_1078._m10 * _5269.w), 4.0);
                    _19923 = fast::normalize(float3x3(_4056._m4, _4056._m5, _4056._m3) * (((_1054.sample(_1054Smplr, _5230.xy, uint(rint(_5230.z))).xyz * 2.0) - float3(1.0)) * _5241));
                    _19922 = float4(_5269.xyz, _5318 * fast::min(1.0 / (1.0 + (_5318 * ((1.0 / fast::clamp(length((_5289 * (fast::min(_5339 + _5345, fast::max(_5339, 1.0)) / _5339)) * _5241), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5318 * ((1.0 / fast::clamp(length((_5301 * (fast::min(_5362 + _5345, fast::max(_5362, 1.0)) / _5362)) * _5241), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5420 = powr(fast::max(_19922.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5217 = _5420.x;
                float4 _18124 = _19922;
                _18124.x = _5217;
                float _5219 = _5420.y;
                _18124.y = _5219;
                float _5221 = _5420.z;
                _18124.z = _5221;
                float _5428 = fract(sin(dot(_4056._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5103 = sin(_5428);
                float _5105 = cos(_5428);
                float3 _5543 = fast::normalize(_4056._m1);
                float _5564 = 0.5 * _5543.z;
                float4 _5602 = _1491.sample(_1491Smplr, _4056._m7);
                float4 _5609 = _1491.sample(_1491Smplr, _4056._m7);
                float _5574 = fast::max(0.25, _5602.y) * (1.0 - (_5609.x * _357._m16));
                float3 _19925;
                _19925 = float3(0.0);
                for (int _19924 = 0; _19924 < _357._m27; )
                {
                    float3 _5662 = (_357._m29[_19924]._m1.xyz * _357._m29[_19924]._m1.w) * _357._m13;
                    _19925 += (powr(fast::max(mix(float3(dot(_5662, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5662, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_357._m29[_19924]._m0.z, 0.0));
                    _19924++;
                    continue;
                }
                float3 _5597 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _5543, level(6.0)).xyz, float3(2.0)) * float3(_357._m12)) * _5574, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5564)) + (((_19925 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5574), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5564));
                float3 _19937;
                float3 _19940;
                if (_357._m23 == 0)
                {
                    int3 _5703 = clamp(int3(floor(((_4056._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                    int _5724 = ((((_5703.z * int(_357._m5._m3.y)) + _5703.y) * int(_357._m5._m3.x)) + _5703.x) * 2;
                    int _5730 = _5724 + 1;
                    float3 _19938;
                    float3 _19941;
                    _19941 = float3(0.0);
                    _19938 = float3(0.0);
                    float3 _20657;
                    float3 _20658;
                    for (int _19926 = 0; _19926 < _1402._m0[_5730]; _19941 = _20658, _19938 = _20657, _19926++)
                    {
                        int _5473 = _1402._m0[_5724] + _19926;
                        do
                        {
                            float3 _5770 = _3151._m1[_1419._m0[_5473]]._m0.xyz - _4056._m0;
                            float _5779 = fast::clamp(1.0 - (length(_5770) / _3151._m1[_1419._m0[_5473]]._m0.w), 0.0, 1.0);
                            if (_5779 <= 0.0)
                            {
                                _20658 = _19941;
                                _20657 = _19938;
                                break;
                            }
                            float3 _5793 = fast::normalize(_357._m2 * float4(_5770, 0.0)).xyz;
                            bool _5804 = _1078._m13 != 0;
                            float _5808 = dot(_5793, _19923);
                            float _20473;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _5804)
                            {
                                _20473 = abs(_5808);
                            }
                            else
                            {
                                _20473 = fast::max(0.0, _5808);
                            }
                            if ((_5779 * _20473) <= 0.0)
                            {
                                _20658 = _19941;
                                _20657 = _19938;
                                break;
                            }
                            float3 _5900 = (_3151._m1[_1419._m0[_5473]]._m1.xyz * _3151._m1[_1419._m0[_5473]]._m1.w) * _357._m13;
                            float3 _5913 = powr(fast::max(mix(float3(dot(_5900, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5900, float3(_357._m14)) * _5779, float3(0.0)), float3(2.2000000476837158203125));
                            float _20531;
                            do
                            {
                                if (_3151._m1[_1419._m0[_5473]]._m2.x < 0.0)
                                {
                                    _20531 = 1.0;
                                    break;
                                }
                                float2 _5976 = float2(int2(_2228.get_width(), _2228.get_height()));
                                float2 _5983 = _3151._m1[_1419._m0[_5473]]._m2 / _5976;
                                float3 _5993 = _4056._m0 - _3151._m1[_1419._m0[_5473]]._m0.xyz;
                                float _6005 = ((_3151._m1[_1419._m0[_5473]]._m0.w * 3.0) * (length(_5993) / _3151._m1[_1419._m0[_5473]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6027 = (_4056._m0 + ((_4056._m1 * _6005) * (1.0 - fast::max(dot(_4056._m1, fast::normalize(-_5993)), 0.0)))) - _3151._m1[_1419._m0[_5473]]._m0.xyz;
                                float _6033 = length(_6027) / _3151._m1[_1419._m0[_5473]]._m0.w;
                                float3 _6164 = abs(_6027);
                                float _6166 = _6164.x;
                                float _6168 = _6164.y;
                                bool _6169 = _6166 >= _6168;
                                bool _6177;
                                if (_6169)
                                {
                                    _6177 = _6166 >= _6164.z;
                                }
                                else
                                {
                                    _6177 = _6169;
                                }
                                int _20476;
                                if (_6177)
                                {
                                    _20476 = (_6027.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6203 = _6168 >= _6166;
                                    bool _6211;
                                    if (_6203)
                                    {
                                        _6211 = _6168 >= _6164.z;
                                    }
                                    else
                                    {
                                        _6211 = _6203;
                                    }
                                    int _20478;
                                    if (_6211)
                                    {
                                        _20478 = (_6027.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20478 = (_6027.z > 0.0) ? 4 : 5;
                                    }
                                    _20476 = _20478;
                                }
                                float3 _20481;
                                float3 _20486;
                                if (_20476 == 0)
                                {
                                    _20486 = float3(0.0, -1.0, 0.0);
                                    _20481 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20482;
                                    float3 _20487;
                                    if (_20476 == 1)
                                    {
                                        _20487 = float3(0.0, -1.0, 0.0);
                                        _20482 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20483;
                                        float3 _20488;
                                        if (_20476 == 2)
                                        {
                                            _20488 = float3(0.0, 0.0, 1.0);
                                            _20483 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6275 = _20476 == 3;
                                            float3 _20484;
                                            if (_6275)
                                            {
                                                _20484 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20484 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20476 == 4));
                                            }
                                            _20488 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6275));
                                            _20483 = _20484;
                                        }
                                        _20487 = _20488;
                                        _20482 = _20483;
                                    }
                                    _20486 = _20487;
                                    _20481 = _20482;
                                }
                                float2 _6045 = float2(0.5) / _5976;
                                float2 _6048 = _5983 + _6045;
                                float2 _6054 = (_5983 + float2(0.03125)) - _6045;
                                float _6061 = _5779 * fast::clamp(1.0 - (_4066 * 0.00048828125), 0.0, 1.0);
                                int _20491;
                                if (_6061 > 0.300000011920928955078125)
                                {
                                    _20491 = 1;
                                }
                                else
                                {
                                    _20491 = (_6061 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6074 = max(1, (_357._m18 / _20491));
                                float _20493;
                                _20493 = 0.0;
                                float _6148;
                                for (int _20492 = 0; _20492 < _6074; _20493 = _6148, _20492++)
                                {
                                    float3 _6120 = _6027 + (((_20481 * ((_5105 * _2495[_20492].x) - (_5103 * _2495[_20492].y))) - (_20486 * ((_5103 * _2495[_20492].x) + (_5105 * _2495[_20492].y)))) * _6005);
                                    float3 _6292 = abs(_6120);
                                    float _6294 = _6292.x;
                                    float _6296 = _6292.y;
                                    bool _6297 = _6294 >= _6296;
                                    bool _6305;
                                    if (_6297)
                                    {
                                        _6305 = _6294 >= _6292.z;
                                    }
                                    else
                                    {
                                        _6305 = _6297;
                                    }
                                    float _20494;
                                    float _20499;
                                    float _20504;
                                    int _20509;
                                    if (_6305)
                                    {
                                        bool _6311 = _6120.x > 0.0;
                                        float _20495;
                                        if (_6311)
                                        {
                                            _20495 = -_6120.z;
                                        }
                                        else
                                        {
                                            _20495 = _6120.z;
                                        }
                                        _20509 = _6311 ? 0 : 1;
                                        _20504 = _6294;
                                        _20499 = -_6120.y;
                                        _20494 = _20495;
                                    }
                                    else
                                    {
                                        bool _6331 = _6296 >= _6294;
                                        bool _6339;
                                        if (_6331)
                                        {
                                            _6339 = _6296 >= _6292.z;
                                        }
                                        else
                                        {
                                            _6339 = _6331;
                                        }
                                        float _20496;
                                        float _20501;
                                        float _20506;
                                        int _20511;
                                        if (_6339)
                                        {
                                            bool _6345 = _6120.y > 0.0;
                                            float _20502;
                                            if (_6345)
                                            {
                                                _20502 = _6120.z;
                                            }
                                            else
                                            {
                                                _20502 = -_6120.z;
                                            }
                                            _20511 = _6345 ? 2 : 3;
                                            _20506 = _6296;
                                            _20501 = _20502;
                                            _20496 = _6120.x;
                                        }
                                        else
                                        {
                                            bool _6363 = _6120.z > 0.0;
                                            float _20498;
                                            if (_6363)
                                            {
                                                _20498 = _6120.x;
                                            }
                                            else
                                            {
                                                _20498 = -_6120.x;
                                            }
                                            _20511 = _6363 ? 4 : 5;
                                            _20506 = _6292.z;
                                            _20501 = -_6120.y;
                                            _20496 = _20498;
                                        }
                                        _20509 = _20511;
                                        _20504 = _20506;
                                        _20499 = _20501;
                                        _20494 = _20496;
                                    }
                                    float2 _6388 = (float2(_20494, _20499) / float2(2.0 * _20504)) + float2(0.5);
                                    _6388.y = 1.0 - _6388.y;
                                    float3 _6144 = float3(fast::clamp(_5983 + (_6388 * float2(0.03125)), _6048, _6054), _6033);
                                    float _20514;
                                    do
                                    {
                                        if (_20509 == 0)
                                        {
                                            _20514 = _2228.sample_compare(_2228Smplr, _6144.xy, _6033);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20509 == 1)
                                            {
                                                _20514 = _2239.sample_compare(_2239Smplr, _6144.xy, _6033);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20509 == 2)
                                                {
                                                    _20514 = _2250.sample_compare(_2250Smplr, _6144.xy, _6033);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20509 == 3)
                                                    {
                                                        _20514 = _2261.sample_compare(_2261Smplr, _6144.xy, _6033);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20509 == 4)
                                                        {
                                                            _20514 = _2272.sample_compare(_2272Smplr, _6144.xy, _6033);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20514 = _2279.sample_compare(_2279Smplr, _6144.xy, _6033);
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
                                    _6148 = _20493 + _20514;
                                }
                                _20531 = _20493 / float(_6074);
                                break;
                            } while(false);
                            if (_20531 <= 0.0)
                            {
                                _20658 = _19941;
                                _20657 = _19938;
                                break;
                            }
                            bool _5841 = !_5804;
                            bool _5847;
                            if (_5841)
                            {
                                _5847 = _357._m19 != 0;
                            }
                            else
                            {
                                _5847 = _5841;
                            }
                            float _20644;
                            if (_5847)
                            {
                                float _20611;
                                do
                                {
                                    float3 _6482 = fast::normalize(float3(dot(_5793, _4056._m4), dot(_5793, _4056._m5), dot(_5793, _4056._m3)));
                                    float2 _6495 = ((_6482.xy / float2(fast::max(_6482.z, 0.100000001490116119384765625))) * _4712) * _4712;
                                    float _6501 = length(_6495) / exp2(_4073.y);
                                    float _6603 = fast::clamp((_6501 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6603 <= 0.0)
                                    {
                                        _20611 = 1.0;
                                        break;
                                    }
                                    float3 _6610 = float3(_18789, 1.0);
                                    float4 _6612 = _1054.sample(_1054Smplr, _6610.xy, uint(rint(_6610.z)), level(_4073.y));
                                    float _6613 = _6612.w;
                                    float _6514 = 1.0 - _6613;
                                    float _6517 = _6603 * _6514;
                                    float _6534 = fast::clamp(ceil(((_6501 * _6517) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                    float3 _6551 = float3((_6495 * _6517) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _6514) / float3(_6534);
                                    float _20606;
                                    float3 _20609;
                                    _20609 = float3(_18789, _6613);
                                    _20606 = 0.0;
                                    int _20605 = 0;
                                    for (;;)
                                    {
                                        bool _6563 = _20605 < int(_6534);
                                        bool _6569;
                                        if (_6563)
                                        {
                                            _6569 = (_20606 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6569 = _6563;
                                        }
                                        if (_6569)
                                        {
                                            float3 _6573 = _20609 + _6551;
                                            float3 _6620 = float3(_6573.xy, 1.0);
                                            _20609 = _6573;
                                            _20606 = fast::max(_20606, _1054.sample(_1054Smplr, _6620.xy, uint(rint(_6620.z)), level(_4073.y)).w - _6573.z);
                                            _20605++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20611 = fast::clamp(1.0 - (_20606 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5854 = _20531 * _20611;
                                if (_5854 <= 0.0)
                                {
                                    _20658 = _19941;
                                    _20657 = _19938;
                                    break;
                                }
                                _20644 = _5854;
                            }
                            else
                            {
                                _20644 = _20531;
                            }
                            float _6642 = fast::max(0.0, _5808);
                            float3 _6647 = fast::normalize(_5793 + _4061);
                            float _6660 = fast::max(0.0, dot(_4061, _19923));
                            float _6662 = _19922.w + 2.0;
                            float _6663 = 2.0 / _6662;
                            float _6669 = 1.0 - _6663;
                            float _6722 = 1.0 - fast::clamp(fast::max(0.0, dot(_6647, _4061)), 0.0, 1.0);
                            float _6725 = _6722 * _6722;
                            _20658 = _19941 + ((_5913 * _20473) * _20644);
                            _20657 = _19938 + (((_5913 * _20644) * (_18124.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5217, fast::max(_5219, _5221)), 0.0, 1.0)) - _18124.xyz) * ((_6725 * _6725) * _6722)))) * ((((_6662 * 0.5) * powr(fast::max(0.0, dot(_6647, _19923)), _19922.w)) * (0.5 / fast::max((_6660 * sqrt(((_6642 * _6642) * _6669) + _6663)) + (_6642 * sqrt(((_6660 * _6660) * _6669) + _6663)), 9.9999997473787516355514526367188e-05))) * _6642));
                            break;
                        } while(false);
                    }
                    _19940 = _19941;
                    _19937 = _19938;
                }
                else
                {
                    _19940 = float3(0.0);
                    _19937 = float3(0.0);
                }
                float3 _19936;
                float3 _19939;
                _19939 = _19940;
                _19936 = _19937;
                spvUnsafeArray<uint4, 4> _5441;
                float3 _20878;
                float3 _20879;
                for (int _19927 = 0; _19927 < _3181._m0; _19939 = _20879, _19936 = _20878, _19927++)
                {
                    _5441[0] = _3188._m1[0u];
                    _5441[1] = _3188._m1[1u];
                    _5441[2] = _3188._m1[2u];
                    _5441[3] = _3188._m1[3u];
                    if ((_5441[_19927 >> 7][(_19927 >> 5) & 3] & (1u << uint(_19927 & 31))) != 0u)
                    {
                        float3 _20440;
                        float3 _20441;
                        do
                        {
                            float3 _6794 = _3181._m1[_19927]._m0.xyz - _4056._m0;
                            float _6803 = fast::clamp(1.0 - (length(_6794) / _3181._m1[_19927]._m0.w), 0.0, 1.0);
                            if (_6803 <= 0.0)
                            {
                                _20441 = _19939;
                                _20440 = _19936;
                                break;
                            }
                            float3 _6817 = fast::normalize(_357._m2 * float4(_6794, 0.0)).xyz;
                            bool _6828 = _1078._m13 != 0;
                            float _6832 = dot(_6817, _19923);
                            float _20256;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _6828)
                            {
                                _20256 = abs(_6832);
                            }
                            else
                            {
                                _20256 = fast::max(0.0, _6832);
                            }
                            if ((_6803 * _20256) <= 0.0)
                            {
                                _20441 = _19939;
                                _20440 = _19936;
                                break;
                            }
                            float3 _6924 = (_3181._m1[_19927]._m1.xyz * _3181._m1[_19927]._m1.w) * _357._m13;
                            float3 _6937 = powr(fast::max(mix(float3(dot(_6924, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6924, float3(_357._m14)) * _6803, float3(0.0)), float3(2.2000000476837158203125));
                            float _20314;
                            do
                            {
                                if (_3181._m1[_19927]._m2.x < 0.0)
                                {
                                    _20314 = 1.0;
                                    break;
                                }
                                float2 _7000 = float2(int2(_2228.get_width(), _2228.get_height()));
                                float2 _7007 = _3181._m1[_19927]._m2 / _7000;
                                float3 _7017 = _4056._m0 - _3181._m1[_19927]._m0.xyz;
                                float _7029 = ((_3181._m1[_19927]._m0.w * 3.0) * (length(_7017) / _3181._m1[_19927]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7051 = (_4056._m0 + ((_4056._m1 * _7029) * (1.0 - fast::max(dot(_4056._m1, fast::normalize(-_7017)), 0.0)))) - _3181._m1[_19927]._m0.xyz;
                                float _7057 = length(_7051) / _3181._m1[_19927]._m0.w;
                                float3 _7188 = abs(_7051);
                                float _7190 = _7188.x;
                                float _7192 = _7188.y;
                                bool _7193 = _7190 >= _7192;
                                bool _7201;
                                if (_7193)
                                {
                                    _7201 = _7190 >= _7188.z;
                                }
                                else
                                {
                                    _7201 = _7193;
                                }
                                int _20259;
                                if (_7201)
                                {
                                    _20259 = (_7051.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7227 = _7192 >= _7190;
                                    bool _7235;
                                    if (_7227)
                                    {
                                        _7235 = _7192 >= _7188.z;
                                    }
                                    else
                                    {
                                        _7235 = _7227;
                                    }
                                    int _20261;
                                    if (_7235)
                                    {
                                        _20261 = (_7051.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20261 = (_7051.z > 0.0) ? 4 : 5;
                                    }
                                    _20259 = _20261;
                                }
                                float3 _20264;
                                float3 _20269;
                                if (_20259 == 0)
                                {
                                    _20269 = float3(0.0, -1.0, 0.0);
                                    _20264 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20265;
                                    float3 _20270;
                                    if (_20259 == 1)
                                    {
                                        _20270 = float3(0.0, -1.0, 0.0);
                                        _20265 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20266;
                                        float3 _20271;
                                        if (_20259 == 2)
                                        {
                                            _20271 = float3(0.0, 0.0, 1.0);
                                            _20266 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7299 = _20259 == 3;
                                            float3 _20267;
                                            if (_7299)
                                            {
                                                _20267 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20267 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20259 == 4));
                                            }
                                            _20271 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7299));
                                            _20266 = _20267;
                                        }
                                        _20270 = _20271;
                                        _20265 = _20266;
                                    }
                                    _20269 = _20270;
                                    _20264 = _20265;
                                }
                                float2 _7069 = float2(0.5) / _7000;
                                float2 _7072 = _7007 + _7069;
                                float2 _7078 = (_7007 + float2(0.03125)) - _7069;
                                float _7085 = _6803 * fast::clamp(1.0 - (_4066 * 0.00048828125), 0.0, 1.0);
                                int _20274;
                                if (_7085 > 0.300000011920928955078125)
                                {
                                    _20274 = 1;
                                }
                                else
                                {
                                    _20274 = (_7085 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7098 = max(1, (_357._m18 / _20274));
                                float _20276;
                                _20276 = 0.0;
                                float _7172;
                                for (int _20275 = 0; _20275 < _7098; _20276 = _7172, _20275++)
                                {
                                    float3 _7144 = _7051 + (((_20264 * ((_5105 * _2495[_20275].x) - (_5103 * _2495[_20275].y))) - (_20269 * ((_5103 * _2495[_20275].x) + (_5105 * _2495[_20275].y)))) * _7029);
                                    float3 _7316 = abs(_7144);
                                    float _7318 = _7316.x;
                                    float _7320 = _7316.y;
                                    bool _7321 = _7318 >= _7320;
                                    bool _7329;
                                    if (_7321)
                                    {
                                        _7329 = _7318 >= _7316.z;
                                    }
                                    else
                                    {
                                        _7329 = _7321;
                                    }
                                    float _20277;
                                    float _20282;
                                    float _20287;
                                    int _20292;
                                    if (_7329)
                                    {
                                        bool _7335 = _7144.x > 0.0;
                                        float _20278;
                                        if (_7335)
                                        {
                                            _20278 = -_7144.z;
                                        }
                                        else
                                        {
                                            _20278 = _7144.z;
                                        }
                                        _20292 = _7335 ? 0 : 1;
                                        _20287 = _7318;
                                        _20282 = -_7144.y;
                                        _20277 = _20278;
                                    }
                                    else
                                    {
                                        bool _7355 = _7320 >= _7318;
                                        bool _7363;
                                        if (_7355)
                                        {
                                            _7363 = _7320 >= _7316.z;
                                        }
                                        else
                                        {
                                            _7363 = _7355;
                                        }
                                        float _20279;
                                        float _20284;
                                        float _20289;
                                        int _20294;
                                        if (_7363)
                                        {
                                            bool _7369 = _7144.y > 0.0;
                                            float _20285;
                                            if (_7369)
                                            {
                                                _20285 = _7144.z;
                                            }
                                            else
                                            {
                                                _20285 = -_7144.z;
                                            }
                                            _20294 = _7369 ? 2 : 3;
                                            _20289 = _7320;
                                            _20284 = _20285;
                                            _20279 = _7144.x;
                                        }
                                        else
                                        {
                                            bool _7387 = _7144.z > 0.0;
                                            float _20281;
                                            if (_7387)
                                            {
                                                _20281 = _7144.x;
                                            }
                                            else
                                            {
                                                _20281 = -_7144.x;
                                            }
                                            _20294 = _7387 ? 4 : 5;
                                            _20289 = _7316.z;
                                            _20284 = -_7144.y;
                                            _20279 = _20281;
                                        }
                                        _20292 = _20294;
                                        _20287 = _20289;
                                        _20282 = _20284;
                                        _20277 = _20279;
                                    }
                                    float2 _7412 = (float2(_20277, _20282) / float2(2.0 * _20287)) + float2(0.5);
                                    _7412.y = 1.0 - _7412.y;
                                    float3 _7168 = float3(fast::clamp(_7007 + (_7412 * float2(0.03125)), _7072, _7078), _7057);
                                    float _20297;
                                    do
                                    {
                                        if (_20292 == 0)
                                        {
                                            _20297 = _2228.sample_compare(_2228Smplr, _7168.xy, _7057);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20292 == 1)
                                            {
                                                _20297 = _2239.sample_compare(_2239Smplr, _7168.xy, _7057);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20292 == 2)
                                                {
                                                    _20297 = _2250.sample_compare(_2250Smplr, _7168.xy, _7057);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20292 == 3)
                                                    {
                                                        _20297 = _2261.sample_compare(_2261Smplr, _7168.xy, _7057);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20292 == 4)
                                                        {
                                                            _20297 = _2272.sample_compare(_2272Smplr, _7168.xy, _7057);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20297 = _2279.sample_compare(_2279Smplr, _7168.xy, _7057);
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
                                    _7172 = _20276 + _20297;
                                }
                                _20314 = _20276 / float(_7098);
                                break;
                            } while(false);
                            if (_20314 <= 0.0)
                            {
                                _20441 = _19939;
                                _20440 = _19936;
                                break;
                            }
                            bool _6865 = !_6828;
                            bool _6871;
                            if (_6865)
                            {
                                _6871 = _357._m19 != 0;
                            }
                            else
                            {
                                _6871 = _6865;
                            }
                            float _20427;
                            if (_6871)
                            {
                                float _20394;
                                do
                                {
                                    float3 _7506 = fast::normalize(float3(dot(_6817, _4056._m4), dot(_6817, _4056._m5), dot(_6817, _4056._m3)));
                                    float2 _7519 = ((_7506.xy / float2(fast::max(_7506.z, 0.100000001490116119384765625))) * _4712) * _4712;
                                    float _7525 = length(_7519) / exp2(_4073.y);
                                    float _7627 = fast::clamp((_7525 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7627 <= 0.0)
                                    {
                                        _20394 = 1.0;
                                        break;
                                    }
                                    float3 _7634 = float3(_18789, 1.0);
                                    float4 _7636 = _1054.sample(_1054Smplr, _7634.xy, uint(rint(_7634.z)), level(_4073.y));
                                    float _7637 = _7636.w;
                                    float _7538 = 1.0 - _7637;
                                    float _7541 = _7627 * _7538;
                                    float _7558 = fast::clamp(ceil(((_7525 * _7541) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                    float3 _7575 = float3((_7519 * _7541) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _7538) / float3(_7558);
                                    float _20389;
                                    float3 _20392;
                                    _20392 = float3(_18789, _7637);
                                    _20389 = 0.0;
                                    int _20388 = 0;
                                    for (;;)
                                    {
                                        bool _7587 = _20388 < int(_7558);
                                        bool _7593;
                                        if (_7587)
                                        {
                                            _7593 = (_20389 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7593 = _7587;
                                        }
                                        if (_7593)
                                        {
                                            float3 _7597 = _20392 + _7575;
                                            float3 _7644 = float3(_7597.xy, 1.0);
                                            _20392 = _7597;
                                            _20389 = fast::max(_20389, _1054.sample(_1054Smplr, _7644.xy, uint(rint(_7644.z)), level(_4073.y)).w - _7597.z);
                                            _20388++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20394 = fast::clamp(1.0 - (_20389 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6878 = _20314 * _20394;
                                if (_6878 <= 0.0)
                                {
                                    _20441 = _19939;
                                    _20440 = _19936;
                                    break;
                                }
                                _20427 = _6878;
                            }
                            else
                            {
                                _20427 = _20314;
                            }
                            float _7666 = fast::max(0.0, _6832);
                            float3 _7671 = fast::normalize(_6817 + _4061);
                            float _7684 = fast::max(0.0, dot(_4061, _19923));
                            float _7686 = _19922.w + 2.0;
                            float _7687 = 2.0 / _7686;
                            float _7693 = 1.0 - _7687;
                            float _7746 = 1.0 - fast::clamp(fast::max(0.0, dot(_7671, _4061)), 0.0, 1.0);
                            float _7749 = _7746 * _7746;
                            _20441 = _19939 + ((_6937 * _20256) * _20427);
                            _20440 = _19936 + (((_6937 * _20427) * (_18124.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5217, fast::max(_5219, _5221)), 0.0, 1.0)) - _18124.xyz) * ((_7749 * _7749) * _7746)))) * ((((_7686 * 0.5) * powr(fast::max(0.0, dot(_7671, _19923)), _19922.w)) * (0.5 / fast::max((_7684 * sqrt(((_7666 * _7666) * _7693) + _7687)) + (_7666 * sqrt(((_7684 * _7684) * _7693) + _7687)), 9.9999997473787516355514526367188e-05))) * _7666));
                            break;
                        } while(false);
                        _20879 = _20441;
                        _20878 = _20440;
                    }
                    else
                    {
                        _20879 = _19939;
                        _20878 = _19936;
                    }
                }
                float3 _19990;
                do
                {
                    float4 _7865 = _1476.sample(_1476Smplr, _4056._m7);
                    float3 _7873 = ((_7865.xyz * 2.0) - float3(1.0)) * _357._m15;
                    float _7791 = length(_7873);
                    if (_7791 == 0.0)
                    {
                        _19990 = _19939;
                        break;
                    }
                    float _7817 = _7791 * ((dot(_4056._m3, fast::normalize(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz) * _7873)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7817 == 0.0)
                    {
                        _19990 = _19939;
                        break;
                    }
                    float3 _7833 = (_4056._m0 * 0.0500000007450580596923828125) + float3(float(_357._m11) * 0.0005000000237487256526947021484375);
                    float3 _7888 = floor(_7833);
                    float3 _7891 = _7833 - _7888;
                    float3 _7899 = (_7891 * _7891) * (float3(3.0) - (_7891 * 2.0));
                    float3 _7973 = fract(_7888 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7982 = _7973 + float3(dot(_7973, _7973.yxz + float3(19.1900005340576171875)));
                    float _7984 = _7982.x;
                    float _7986 = _7982.y;
                    float _7989 = _7982.z;
                    float3 _8016 = fract((_7888 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8025 = _8016 + float3(dot(_8016, _8016.yxz + float3(19.1900005340576171875)));
                    float _8027 = _8025.x;
                    float _8029 = _8025.y;
                    float _8032 = _8025.z;
                    float _7913 = _7899.x;
                    float3 _8059 = fract((_7888 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8068 = _8059 + float3(dot(_8059, _8059.yxz + float3(19.1900005340576171875)));
                    float _8070 = _8068.x;
                    float _8072 = _8068.y;
                    float _8075 = _8068.z;
                    float3 _8102 = fract((_7888 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8111 = _8102 + float3(dot(_8102, _8102.yxz + float3(19.1900005340576171875)));
                    float _8113 = _8111.x;
                    float _8115 = _8111.y;
                    float _8118 = _8111.z;
                    float _7931 = _7899.z;
                    float3 _8145 = fract((_7888 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8154 = _8145 + float3(dot(_8145, _8145.yxz + float3(19.1900005340576171875)));
                    float _8156 = _8154.x;
                    float _8158 = _8154.y;
                    float _8161 = _8154.z;
                    float3 _8188 = fract((_7888 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8197 = _8188 + float3(dot(_8188, _8188.yxz + float3(19.1900005340576171875)));
                    float _8199 = _8197.x;
                    float _8201 = _8197.y;
                    float _8204 = _8197.z;
                    float3 _8231 = fract((_7888 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8240 = _8231 + float3(dot(_8231, _8231.yxz + float3(19.1900005340576171875)));
                    float _8242 = _8240.x;
                    float _8244 = _8240.y;
                    float _8247 = _8240.z;
                    float3 _8274 = fract((_7888 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8283 = _8274 + float3(dot(_8274, _8274.yxz + float3(19.1900005340576171875)));
                    float _8285 = _8283.x;
                    float _8287 = _8283.y;
                    float _8290 = _8283.z;
                    float _7968 = mix(mix(mix(dot(_7891, float3(-1.0) + (fract(float3((_7984 + _7986) * _7989, (_7984 + _7989) * _7986, (_7986 + _7989) * _7984)) * 2.0)), dot(_7891 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8027 + _8029) * _8032, (_8027 + _8032) * _8029, (_8029 + _8032) * _8027)) * 2.0)), _7913), mix(dot(_7891 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8070 + _8072) * _8075, (_8070 + _8075) * _8072, (_8072 + _8075) * _8070)) * 2.0)), dot(_7891 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8113 + _8115) * _8118, (_8113 + _8118) * _8115, (_8115 + _8118) * _8113)) * 2.0)), _7913), _7931), mix(mix(dot(_7891 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8156 + _8158) * _8161, (_8156 + _8161) * _8158, (_8158 + _8161) * _8156)) * 2.0)), dot(_7891 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8199 + _8201) * _8204, (_8199 + _8204) * _8201, (_8201 + _8204) * _8199)) * 2.0)), _7913), mix(dot(_7891 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8242 + _8244) * _8247, (_8242 + _8247) * _8244, (_8244 + _8247) * _8242)) * 2.0)), dot(_7891 - float3(1.0), float3(-1.0) + (fract(float3((_8285 + _8287) * _8290, (_8285 + _8290) * _8287, (_8287 + _8290) * _8285)) * 2.0)), _7913), _7931), _7899.y);
                    _19990 = _19939 + fast::max(float3(0.0), ((_5597 + _19939) * _7817) * fast::clamp(powr(1.019999980926513671875 - abs(_7968), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8340 = (_1078._m7 & 112) != int(0u);
                bool _8344 = (_1078._m7 & 8) != int(0u);
                bool _8347 = _1078._m13 != 0;
                float _8485 = 1.0 - fast::clamp(_5089 * 0.001953125, 0.0, 1.0);
                float3 _19992;
                float3 _19993;
                _19993 = _19990;
                _19992 = _19936;
                float3 _20892;
                float3 _20893;
                float _21048;
                float _20131;
                for (int _19991 = 0; _19991 < _357._m27; _20131 = _21048, _19993 = _20893, _19992 = _20892, _19991++)
                {
                    float3 _8369 = fast::normalize(_357._m2 * float4(_357._m29[_19991]._m0.xyz, 0.0)).xyz;
                    float _8373 = dot(_8369, _19923);
                    float _20099;
                    if ((_8340 || _8344) || _8347)
                    {
                        _20099 = abs(_8373);
                    }
                    else
                    {
                        _20099 = fast::max(0.0, _8373);
                    }
                    if (_20099 <= 0.0)
                    {
                        _21048 = _20131;
                        _20893 = _19993;
                        _20892 = _19992;
                        continue;
                    }
                    float _20148;
                    if (_357._m29[_19991]._m5 > 0.0)
                    {
                        float _8529 = mix(1.0, _1670.sample(_1670Smplr, (((_4056._m0.xy + (_357._m41.xy * (_357._m41.z - _4056._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_19991]._m5 * fast::clamp(1.0 - ((_4056._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                        if (_8529 <= 0.0)
                        {
                            _21048 = _20131;
                            _20893 = _19993;
                            _20892 = _19992;
                            continue;
                        }
                        _20148 = _8529;
                    }
                    else
                    {
                        _20148 = 1.0;
                    }
                    float _20126;
                    do
                    {
                        if (_357._m29[_19991]._m3 == 0)
                        {
                            _20126 = 1.0;
                            break;
                        }
                        float2 _8581 = float2(1.0) / float2(int3(_1786.get_width(), _1786.get_height(), _1786.get_array_size()).xy);
                        bool _20118;
                        float _20127;
                        int _20102 = 0;
                        for (;;)
                        {
                            if (_20102 < _357._m29[_19991]._m3)
                            {
                                int _8664 = _20102 / 4;
                                int _8666 = spvSMod(_20102, 4);
                                float4 _8682 = _357._m29[_19991]._m7[_20102] * float4(_4056._m0 + (_5543 * _357._m29[_19991]._m2[_8664][_8666]), 1.0);
                                float _8685 = _8682.x * 0.5;
                                float _8686 = _8685 + 0.5;
                                float _8689 = _8682.y * 0.5;
                                float _8690 = 0.5 - _8689;
                                float _8692 = _8682.z;
                                float3 _8693 = float3(_8686, _8690, _8692);
                                float _8709 = _8581.x * 2.0;
                                float _8710 = fast::min(fast::min(_8686, _8690), fast::min(0.5 - _8685, _8689 + 0.5)) - _8709;
                                if ((isunordered(_8710, 0.0) || _8710 < 0.0))
                                {
                                    _20102++;
                                    continue;
                                }
                                float _8758 = float(_357._m29[_19991]._m4 + _20102);
                                int _20103;
                                float _20104;
                                _20104 = 0.0;
                                _20103 = -1;
                                float _20125;
                                for (; _20103 <= 1; _20104 = _20125, _20103++)
                                {
                                    _20125 = _20104;
                                    for (int _20123 = -1; _20123 <= 1; )
                                    {
                                        float4 _8785 = float4(_8693.xy + (float2(float(_20103), float(_20123)) * _8581), _8758, _8692);
                                        _20125 += _1786.sample_compare(_1786Smplr, _8785.xy, uint(rint(_8785.z)), _8692);
                                        _20123++;
                                        continue;
                                    }
                                }
                                float _8799 = _20104 * 0.111111111938953399658203125;
                                int _8730 = _20102 + 1;
                                bool _8736 = _357._m29[_19991]._m6 > 0.0;
                                float _20105;
                                if ((_8730 == _357._m29[_19991]._m3) && _8736)
                                {
                                    _20105 = mix(1.0, _8799, fast::clamp(_8710 / _357._m29[_19991]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _20105 = _8799;
                                }
                                float _8606 = _8710 * 10.0;
                                bool _8608 = _8606 < 1.0;
                                bool _8615;
                                if (_8608)
                                {
                                    _8615 = _8730 < _357._m29[_19991]._m3;
                                }
                                else
                                {
                                    _8615 = _8608;
                                }
                                float _20115;
                                if (_8615)
                                {
                                    float4 _8824 = _357._m29[_19991]._m7[_8730] * float4(_4056._m0 + (_5543 * _357._m29[_19991]._m2[_8730 / 4][spvSMod(_8730, 4)]), 1.0);
                                    float _8827 = _8824.x * 0.5;
                                    float _8828 = _8827 + 0.5;
                                    float _8831 = _8824.y * 0.5;
                                    float _8832 = 0.5 - _8831;
                                    float _8834 = _8824.z;
                                    float3 _8835 = float3(_8828, _8832, _8834);
                                    float _8852 = fast::min(fast::min(_8828, _8832), fast::min(0.5 - _8827, _8831 + 0.5)) - _8709;
                                    float _20116;
                                    if (_8852 >= 0.0)
                                    {
                                        float _8900 = float(_357._m29[_19991]._m4 + _8730);
                                        int _20110;
                                        float _20111;
                                        _20111 = 0.0;
                                        _20110 = -1;
                                        float _20122;
                                        for (; _20110 <= 1; _20111 = _20122, _20110++)
                                        {
                                            _20122 = _20111;
                                            for (int _20120 = -1; _20120 <= 1; )
                                            {
                                                float4 _8927 = float4(_8835.xy + (float2(float(_20110), float(_20120)) * _8581), _8900, _8834);
                                                _20122 += _1786.sample_compare(_1786Smplr, _8927.xy, uint(rint(_8927.z)), _8834);
                                                _20120++;
                                                continue;
                                            }
                                        }
                                        float _8941 = _20111 * 0.111111111938953399658203125;
                                        float _20112;
                                        if (((_20102 + 2) == _357._m29[_19991]._m3) && _8736)
                                        {
                                            _20112 = mix(1.0, _8941, fast::clamp(_8852 / _357._m29[_19991]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _20112 = _8941;
                                        }
                                        _20116 = mix(_20112, _20105, _8606);
                                    }
                                    else
                                    {
                                        float _20117;
                                        if (_8736)
                                        {
                                            _20117 = mix(1.0, _20105, _8606);
                                        }
                                        else
                                        {
                                            _20117 = _20105;
                                        }
                                        _20116 = _20117;
                                    }
                                    _20115 = _20116;
                                }
                                else
                                {
                                    _20115 = _20105;
                                }
                                _20127 = _20115;
                                _20118 = true;
                                break;
                            }
                            else
                            {
                                _20127 = _20131;
                                _20118 = false;
                                break;
                            }
                        }
                        if (_20118)
                        {
                            _20126 = _20127;
                            break;
                        }
                        _20126 = 1.0;
                        break;
                    } while(false);
                    float _8415 = _20148 * _20126;
                    if (_8415 <= 0.0)
                    {
                        _21048 = _20126;
                        _20893 = _19993;
                        _20892 = _19992;
                        continue;
                    }
                    bool _8421 = !_8347;
                    bool _8427;
                    if (_8421)
                    {
                        _8427 = _357._m19 != 0;
                    }
                    else
                    {
                        _8427 = _8421;
                    }
                    bool _8433;
                    if (_8427)
                    {
                        _8433 = _4712 != 0.0;
                    }
                    else
                    {
                        _8433 = _8427;
                    }
                    float _20246;
                    if (_8433 && (_8485 > 0.0))
                    {
                        float _20201;
                        do
                        {
                            float3 _8979 = fast::normalize(float3(dot(_8369, _4056._m4), dot(_8369, _4056._m5), dot(_8369, _4056._m3)));
                            float2 _8992 = ((_8979.xy / float2(fast::max(_8979.z, 0.100000001490116119384765625))) * _4712) * _4712;
                            float _8998 = length(_8992) / exp2(_4073.y);
                            float _9100 = fast::clamp((_8998 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9100 <= 0.0)
                            {
                                _20201 = 1.0;
                                break;
                            }
                            float3 _9107 = float3(_18789, 1.0);
                            float4 _9109 = _1054.sample(_1054Smplr, _9107.xy, uint(rint(_9107.z)), level(_4073.y));
                            float _9110 = _9109.w;
                            float _9011 = 1.0 - _9110;
                            float _9014 = _9100 * _9011;
                            float _9031 = fast::clamp(ceil(((_8998 * _9014) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                            float3 _9048 = float3((_8992 * _9014) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _9011) / float3(_9031);
                            float _20196;
                            float3 _20199;
                            _20199 = float3(_18789, _9110);
                            _20196 = 0.0;
                            int _20195 = 0;
                            for (;;)
                            {
                                bool _9060 = _20195 < int(_9031);
                                bool _9066;
                                if (_9060)
                                {
                                    _9066 = (_20196 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9066 = _9060;
                                }
                                if (_9066)
                                {
                                    float3 _9070 = _20199 + _9048;
                                    float3 _9117 = float3(_9070.xy, 1.0);
                                    _20199 = _9070;
                                    _20196 = fast::max(_20196, _1054.sample(_1054Smplr, _9117.xy, uint(rint(_9117.z)), level(_4073.y)).w - _9070.z);
                                    _20195++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _20201 = fast::clamp(1.0 - (_20196 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8445 = _8415 * mix(1.0, _20201, _8485);
                        if (_8445 <= 0.0)
                        {
                            _21048 = _20126;
                            _20893 = _19993;
                            _20892 = _19992;
                            continue;
                        }
                        _20246 = _8445;
                    }
                    else
                    {
                        _20246 = _8415;
                    }
                    float3 _9140 = (_357._m29[_19991]._m1.xyz * _357._m29[_19991]._m1.w) * _357._m13;
                    float3 _9153 = powr(fast::max(mix(float3(dot(_9140, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9140, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _9172 = fast::max(0.0, _8373);
                    float3 _9177 = fast::normalize(_8369 + _4061);
                    float _9190 = fast::max(0.0, dot(_4061, _19923));
                    float _9192 = _19922.w + 2.0;
                    float _9193 = 2.0 / _9192;
                    float _9199 = 1.0 - _9193;
                    float _9252 = 1.0 - fast::clamp(fast::max(0.0, dot(_9177, _4061)), 0.0, 1.0);
                    float _9255 = _9252 * _9252;
                    _21048 = _20126;
                    _20893 = _19993 + ((_9153 * _20099) * _20246);
                    _20892 = _19992 + (((_9153 * _20246) * (_18124.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5217, fast::max(_5219, _5221)), 0.0, 1.0)) - _18124.xyz) * ((_9255 * _9255) * _9252)))) * ((((_9192 * 0.5) * powr(fast::max(0.0, dot(_9177, _19923)), _19922.w)) * (0.5 / fast::max((_9190 * sqrt(((_9172 * _9172) * _9199) + _9193)) + (_9172 * sqrt(((_9190 * _9190) * _9199) + _9193)), 9.9999997473787516355514526367188e-05))) * _9172));
                }
                _20019 = _19923;
                _20015 = _18124;
                _20000 = _19992;
                _19995 = _19993;
                _19994 = _5597;
            }
            else
            {
                _20019 = _18741;
                _20015 = _18751;
                _20000 = float3(0.0);
                _19995 = float3(0.0);
                _19994 = float3(0.0);
            }
            float3 _20009;
            float3 _20010;
            float3 _20011;
            if (_5091 > 0.0)
            {
                float3 _5129 = float3(_5091);
                bool _9303;
                if (_3995)
                {
                    _9303 = (_1078._m7 & 120) == 0;
                }
                else
                {
                    _9303 = _3995;
                }
                float3 _9306 = fast::normalize(_4056._m1);
                float3 _19997;
                _19997 = float3(0.0);
                float3 _20894;
                for (int _19996 = 0; _19996 < _357._m27; _19997 = _20894, _19996++)
                {
                    float _9319 = dot(_357._m29[_19996]._m0.xyz, _9306);
                    float _20077;
                    if (_9303)
                    {
                        _20077 = fast::max(0.0, _9319);
                    }
                    else
                    {
                        _20077 = abs(_9319);
                    }
                    if (_20077 <= 0.0)
                    {
                        _20894 = _19997;
                        continue;
                    }
                    float _20079;
                    if (_357._m29[_19996]._m5 > 0.0)
                    {
                        _20079 = mix(1.0, _1670.sample(_1670Smplr, (((_4056._m0.xy + (_357._m41.xy * (_357._m41.z - _4056._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_19996]._m5 * fast::clamp(1.0 - ((_4056._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _20079 = 1.0;
                    }
                    float _20092;
                    if (_20079 > 0.0)
                    {
                        float _20082;
                        do
                        {
                            int _9435 = _357._m29[_19996]._m3 - 1;
                            if (_9435 < 0)
                            {
                                _20082 = 1.0;
                                break;
                            }
                            float4 _9516 = _357._m29[_19996]._m7[_9435] * float4(_4056._m0 + (_9306 * _357._m29[_19996]._m2[_9435 / 4][spvSMod(_9435, 4)]), 1.0);
                            float _9519 = _9516.x * 0.5;
                            float _9520 = _9519 + 0.5;
                            float _9523 = _9516.y * 0.5;
                            float _9524 = 0.5 - _9523;
                            float _9526 = _9516.z;
                            float _9544 = fast::min(fast::min(_9520, _9524), fast::min(0.5 - _9519, _9523 + 0.5)) - ((float2(1.0) / float2(int3(_1786.get_width(), _1786.get_height(), _1786.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9544, 0.0) || _9544 < 0.0))
                            {
                                _20082 = 1.0;
                                break;
                            }
                            float4 _9471 = float4(_9520, _9524, float(_357._m29[_19996]._m4 + _9435), _9526);
                            float _9473 = _1786.sample_compare(_1786Smplr, _9471.xy, uint(rint(_9471.z)), _9526);
                            float _20081;
                            if (_357._m29[_19996]._m6 > 0.0)
                            {
                                _20081 = mix(1.0, _9473, fast::clamp(_9544 / _357._m29[_19996]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _20081 = _9473;
                            }
                            _20082 = _20081;
                            break;
                        } while(false);
                        _20092 = _20079 * _20082;
                    }
                    else
                    {
                        _20092 = _20079;
                    }
                    float3 _9566 = (_357._m29[_19996]._m1.xyz * _357._m29[_19996]._m1.w) * _357._m13;
                    _20894 = _19997 + ((powr(fast::max(mix(float3(dot(_9566, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9566, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _20077) * _20092);
                }
                _20011 = mix(_19994, _4056._m9, _5129);
                _20010 = mix(_19995, _4056._m10 + _19997, _5129);
                _20009 = _20000 * (1.0 - _5091);
            }
            else
            {
                _20011 = _19994;
                _20010 = _19995;
                _20009 = _20000;
            }
            float4 _4131 = out.m_3990;
            float3 _9600 = powr(fast::max((powr(fast::max(_4131.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_20011 + _20010)) + _20009, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3990.x = _9600.x;
            out.m_3990.y = _9600.y;
            out.m_3990.z = _9600.z;
            if ((_1078._m7 & 65536) != int(0u))
            {
                float4 _9605 = _1491.sample(_1491Smplr, _4056._m7);
                float3 _20062;
                do
                {
                    float _9634 = 1.0 - _5091;
                    if (_9634 <= 0.0)
                    {
                        _20062 = out.m_3990.xyz;
                        break;
                    }
                    float3 _9645 = float3(_18789, 2.0);
                    float4 _9646 = _1054.sample(_1054Smplr, _9645.xy, uint(rint(_9645.z)));
                    float3x3 _9658 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz));
                    float3 _9665 = _9658 * reflect(-_4061, _20019);
                    float _9731 = _9665.z;
                    float _9757 = fast::max(dot(_9665, _357._m31.xyz), 0.0);
                    float _9761 = 1.0 - abs(_9731);
                    float _20059;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _20059 = 0.0;
                            break;
                        }
                        float3 _9816 = fast::normalize(_9665);
                        float _9818 = _9816.z;
                        float _20058;
                        if (_9818 > 0.0)
                        {
                            float3 _9882 = -(_9658 * _357._m2[3].xyz);
                            float _9822 = _9882.z;
                            _20058 = fast::clamp((fast::max(_357._m35 - _9822, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_9822, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_9818 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _20058 = 1.0;
                        }
                        _20059 = ((_357._m6.w * _357._m34) * (1.0 - smoothstep(0.0, _357._m7.z, _9818))) * mix(_20058, 1.0, _357._m36);
                        break;
                    } while(false);
                    float3 _20061;
                    _20061 = float3(0.0);
                    for (int _20060 = 0; _20060 < _357._m27; )
                    {
                        float3 _9946 = (_357._m29[_20060]._m1.xyz * _357._m29[_20060]._m1.w) * _357._m13;
                        _20061 += (powr(fast::max(mix(float3(dot(_9946, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9946, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_357._m29[_20060]._m0.z, 0.0));
                        _20060++;
                        continue;
                    }
                    float3 _9682 = mix(_20061 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_949.sample(_949Smplr, float3(-_9665.x, _9665.y, _9731), level(fast::clamp(7.0 - log2(_20015.w + 1.0), 0.0, 6.0))).xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_9757 * _9757) * _9757) * _9757) * _9761) * _9761) + (0.5 * powr(_9757, 64.0)))), _357._m6.xyz, float3(fast::max(_20059, _357._m6.w * _357._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9731)));
                    float _9967 = 1.0 - fast::clamp(dot(_20019, _4061), 0.0, 1.0);
                    float _9970 = _9967 * _9967;
                    _20062 = powr(fast::max(powr(fast::max(out.m_3990.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_20015.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_20015.x, fast::max(_20015.y, _20015.z)), 0.0, 1.0)) - _20015.xyz) * ((_9970 * _9970) * _9967))) * mix(float3(dot(_9682, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9682, float3(0.1500000059604644775390625))) * powr(_9646.w, 4.0)) * (1.0 - (_9605.x * _357._m16))) * _9634), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3990.x = _20062.x;
                out.m_3990.y = _20062.y;
                out.m_3990.z = _20062.z;
            }
            float _10011 = _357._m6.w * _357._m34;
            float3 _10085 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz)) * _357._m2[3].xyz;
            float3 _10086 = -_10085;
            float _10038 = _10086.z;
            float _10042 = fast::min(_10038, _4056._m0.z);
            float _10046 = fast::max(_10038, _4056._m0.z);
            float _10049 = _10046 - _10042;
            float _20068;
            if (_10049 > 1.0)
            {
                _20068 = ((fast::min(_10046, _357._m35) - fast::min(_10042, _357._m35)) + (_357._m37 * (exp((-fast::max(fast::max(_10042, _357._m35) - _357._m35, 0.0)) / _357._m37) - exp((-fast::max(fast::max(_10046, _357._m35) - _357._m35, 0.0)) / _357._m37)))) / _10049;
            }
            else
            {
                _20068 = exp((-fast::max((0.5 * (_10042 + _10046)) - _357._m35, 0.0)) / _357._m37);
            }
            float4 _4176 = out.m_3990;
            float3 _4183 = mix(_4176.xyz, _357._m6.xyz, float3(_10011 * smoothstep(_357._m7.x, fast::max(_357._m7.y, _357._m7.x + 1.0), _4066 * mix(_20068, 1.0, _357._m36))));
            out.m_3990.x = _4183.x;
            out.m_3990.y = _4183.y;
            out.m_3990.z = _4183.z;
            float _20073;
            do
            {
                if (_357._m6.w <= 0.0)
                {
                    _20073 = 0.0;
                    break;
                }
                float _20069;
                do
                {
                    if (_357._m28.y <= 0.0)
                    {
                        _20069 = 0.0;
                        break;
                    }
                    _20069 = smoothstep(_357._m28.x, fast::max(_357._m28.y, _357._m28.x + 1.0), distance(_10086, _4056._m0));
                    break;
                } while(false);
                float _20072;
                do
                {
                    if (_357._m7.w <= 0.0)
                    {
                        _20072 = 0.0;
                        break;
                    }
                    float _20071;
                    _20071 = 0.0;
                    for (int _20070 = 0; _20070 < 16; )
                    {
                        float2 _10253 = mix(_10086.xy, _4056._m0.xy, float2((float(_20070) + 0.5) * 0.0625));
                        float2 _10264 = fast::min(_10253 - _357._m8.xy, _357._m8.zw - _10253);
                        _20071 += (1.0 - smoothstep(0.0, _357._m7.w, fast::min(_10264.x, _10264.y)));
                        _20070++;
                        continue;
                    }
                    _20072 = 1.0 - exp(-(((_20071 * 0.375) * distance(_10086.xy, _4056._m0.xy)) / _357._m7.w));
                    break;
                } while(false);
                _20073 = _357._m6.w * fast::max(_20069, _20072);
                break;
            } while(false);
            if (_20073 > 0.0)
            {
                float4 _4199 = out.m_3990;
                float3 _10304 = fast::normalize(_4056._m0 + _10085);
                float4 _10338 = _949.sample(_949Smplr, float3(-_10304.x, _10304.yz));
                float _10361 = fast::max(dot(_10304, _357._m31.xyz), 0.0);
                float _10365 = 1.0 - abs(_10304.z);
                float _20075;
                do
                {
                    if (_357._m7.z <= 0.0)
                    {
                        _20075 = 0.0;
                        break;
                    }
                    float3 _10420 = fast::normalize(_10304);
                    float _10422 = _10420.z;
                    float _20074;
                    if (_10422 > 0.0)
                    {
                        _20074 = fast::clamp((fast::max(_357._m35 - _10038, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_10038, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_10422 * _357._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _20074 = 1.0;
                    }
                    _20075 = (_10011 * (1.0 - smoothstep(0.0, _357._m7.z, _10422))) * mix(_20074, 1.0, _357._m36);
                    break;
                } while(false);
                float3 _4207 = mix(_4199.xyz, mix((_10338.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_10361 * _10361) * _10361) * _10361) * _10365) * _10365) + (0.5 * powr(_10361, 64.0)))), _357._m6.xyz, float3(fast::max(_20075, _357._m6.w * _357._m30.w))), float3(_20073));
                out.m_3990.x = _4207.x;
                out.m_3990.y = _4207.y;
                out.m_3990.z = _4207.z;
            }
        }
        else
        {
            bool _4220 = (_1078._m13 & 6291456) != 0;
            bool _4226;
            if (_4220)
            {
                _4226 = _3188._m2 >= 0;
            }
            else
            {
                _4226 = _4220;
            }
            bool _4234;
            if (_4226)
            {
                _4234 = _3188._m3 != 0;
            }
            else
            {
                _4234 = _4226;
            }
            float2 _18792;
            if (_4226)
            {
                _18792 = gl_FragCoord.xy / float2(_357._m0.zw);
            }
            else
            {
                _18792 = _18789;
            }
            float2 _18799;
            if (_4234)
            {
                float2 _18396 = _18792;
                _18396.x = 1.0 - _18792.x;
                _18799 = _18396;
            }
            else
            {
                _18799 = _18792;
            }
            bool _4266;
            if (_4226)
            {
                _4266 = (_1078._m13 & 16384) == 16384;
            }
            else
            {
                _4266 = _4226;
            }
            float2 _18800;
            if (_4266)
            {
                float3 _4272 = fast::normalize(_4056._m3);
                float3 _10507 = float3(_18789, 1.0);
                float4 _10508 = _1054.sample(_1054Smplr, _10507.xy, uint(rint(_10507.z)));
                float2 _4304 = (fast::normalize(float3x3(_4056._m4, _4056._m5, _4272) * (((_10508.xyz * 2.0) - float3(1.0)) * float3(_1078._m9, _1078._m9, 1.0))) - _4272).xy * _1078._m22;
                float _4307 = -_4304.y;
                float2 _18399 = _4304;
                _18399.y = _4307;
                float2 _18796;
                if (_4234)
                {
                    _18796 = float2(-_4304.x, _4307);
                }
                else
                {
                    _18796 = _18399;
                }
                _18800 = _18799 + _18796;
            }
            else
            {
                _18800 = _18799;
            }
            float2 _18805;
            if ((_1078._m13 & 32768) == 32768)
            {
                float4 _4350 = _4337.sample(_4337Smplr, (select(_18800, _4056._m6, bool2(_4226)) + float2((float(_357._m11) * _1078._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4356 = (_4350.xy - float2(0.5)) * _1078._m6.y;
                float2 _18806;
                if (_4226)
                {
                    float2 _4363 = dfdx(_4056._m6);
                    float2 _4367 = dfdy(_4056._m6);
                    float _4370 = _4363.x;
                    float _4372 = _4367.y;
                    float _4375 = _4367.x;
                    float _4377 = _4363.y;
                    float _4379 = (_4370 * _4372) - (_4375 * _4377);
                    float2 _18807;
                    if (abs(_4379) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4390 = _4356.x;
                        float _4395 = _4356.y;
                        float2 _4412 = float2((_4372 * _4390) - (_4375 * _4395), (_4370 * _4395) - (_4377 * _4390)) / float2(_4379);
                        float2 _18803;
                        if (_4234)
                        {
                            float2 _18417 = _4412;
                            _18417.x = -_4412.x;
                            _18803 = _18417;
                        }
                        else
                        {
                            _18803 = _4412;
                        }
                        _18807 = _18800 + (_18803 / float2(_357._m0.zw));
                    }
                    else
                    {
                        _18807 = _18800;
                    }
                    _18806 = _18807;
                }
                else
                {
                    _18806 = _18800 + _4356;
                }
                _18805 = _18806;
            }
            else
            {
                _18805 = _18800;
            }
            float4 _18811;
            if (_4226)
            {
                float3 _4442 = float3(_18805, float(_3188._m2));
                _18811 = float4(_4037.sample(_4037Smplr, _4442.xy, uint(rint(_4442.z))).xyz, 1.0);
            }
            else
            {
                float4 _18812;
                if ((_1078._m13 & 33554432) == 33554432)
                {
                    float3 _10578 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz)) * _357._m2[3].xyz;
                    float3 _10579 = -_10578;
                    float3 _10534 = fast::normalize(_4056._m0 + _10578);
                    float3 _10539 = faceforward(fast::normalize(_4056._m1), _10534, _4056._m1);
                    float _10544 = fast::clamp(1.0 + dot(_10539, _10534), 0.0, 1.0);
                    float3 _10547 = reflect(_10534, _10539);
                    float4 _10595 = _949.sample(_949Smplr, float3(-_10547.x, _10547.yz));
                    float _10618 = fast::max(dot(_10547, _357._m31.xyz), 0.0);
                    float _10622 = 1.0 - abs(_10547.z);
                    float _18810;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _18810 = 0.0;
                            break;
                        }
                        float3 _10677 = fast::normalize(_10547);
                        float _10679 = _10677.z;
                        float _18809;
                        if (_10679 > 0.0)
                        {
                            float _10683 = _10579.z;
                            _18809 = fast::clamp((fast::max(_357._m35 - _10683, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_10683, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_10679 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18809 = 1.0;
                        }
                        _18810 = ((_357._m6.w * _357._m34) * (1.0 - smoothstep(0.0, _357._m7.z, _10679))) * mix(_18809, 1.0, _357._m36);
                        break;
                    } while(false);
                    float3 _10606 = mix((_10595.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_10618 * _10618) * _10618) * _10618) * _10622) * _10622) + (0.5 * powr(_10618, 64.0)))), _357._m6.xyz, float3(fast::max(_18810, _357._m6.w * _357._m30.w)));
                    _18812 = float4(_10606, mix(0.07999999821186065673828125, 1.0, (((_10544 * _10544) * _10544) * _10544) * _10544));
                }
                else
                {
                    float4 _18808;
                    do
                    {
                        if ((_1078._m13 & 2048) == 2048)
                        {
                            _18808 = mix(_1212.sample(_1212Smplr, _18805), _1216.sample(_1216Smplr, _18805), float4(_1078._m20));
                            break;
                        }
                        _18808 = _1212.sample(_1212Smplr, _18805);
                        break;
                    } while(false);
                    _18812 = _18808;
                }
                _18811 = _18812;
            }
            float4 _4475 = _18811 * _4056._m8;
            float4 _18815;
            if (_357._m26 == 2)
            {
                float3 _18813;
                do
                {
                    int3 _10841 = clamp(int3(floor(((_4056._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                    int _10868 = (((((_10841.z * int(_357._m5._m3.y)) + _10841.y) * int(_357._m5._m3.x)) + _10841.x) * 2) + 1;
                    if (_1402._m0[_10868] < 3)
                    {
                        _18813 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1402._m0[_10868] < 6)
                        {
                            _18813 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1402._m0[_10868] < 9)
                            {
                                _18813 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18813 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10790 = _18813 * (0.5 + dot(_4475.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18429 = _4475;
                _18429.x = _10790.x;
                _18429.y = _10790.y;
                _18429.z = _10790.z;
                _18815 = _18429;
            }
            else
            {
                _18815 = _4475;
            }
            out.m_3990 = _18815;
            if ((_1078._m13 & 65536) == 65536)
            {
                float _10887 = _4066 - _357._m17;
                float _10889 = fast::clamp(_10887 * 0.0078125, 0.0, 1.0);
                float3 _19168;
                float3 _19169;
                float3 _19174;
                if (_10889 < 1.0)
                {
                    float4 _19096;
                    float3 _19097;
                    if ((_1078._m13 & 131072) == 131072)
                    {
                        float _10966 = powr(1.0 + _1078._m10, 4.0);
                        _19097 = fast::normalize(_4056._m3);
                        _19096 = float4(_18815.xyz * powr(8.0 / (_10966 + 2.0), 0.4545454680919647216796875), _10966);
                    }
                    else
                    {
                        float3 _11028 = float3(_18789, 1.0);
                        float3 _11039 = float3(_1078._m9, _1078._m9, 1.0);
                        float3 _11066 = float3(_18789, 2.0);
                        float4 _11067 = _1054.sample(_1054Smplr, _11066.xy, uint(rint(_11066.z)));
                        float2 _11076;
                        _11076.x = _1054.calculate_clamped_lod(_1054Smplr, _18789);
                        _11076.y = _1054.calculate_unclamped_lod(_1054Smplr, _18789);
                        float3 _11087 = (_1054.sample(_1054Smplr, _11028.xy, uint(rint(_11028.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _11099 = (_1054.sample(_1054Smplr, _11028.xy, uint(rint(_11028.z)), level(fast::max(1.0, _11076.x))).xyz * 2.0) - float3(1.0);
                        float _11137 = length(_11087);
                        float _11143 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _11076.x, 0.0, 1.0);
                        float _11160 = length(_11099);
                        float _11116 = powr(1.0 + (_1078._m10 * _11067.w), 4.0);
                        _19097 = fast::normalize(float3x3(_4056._m4, _4056._m5, _4056._m3) * (((_1054.sample(_1054Smplr, _11028.xy, uint(rint(_11028.z))).xyz * 2.0) - float3(1.0)) * _11039));
                        _19096 = float4(_11067.xyz, _11116 * fast::min(1.0 / (1.0 + (_11116 * ((1.0 / fast::clamp(length((_11087 * (fast::min(_11137 + _11143, fast::max(_11137, 1.0)) / _11137)) * _11039), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_11116 * ((1.0 / fast::clamp(length((_11099 * (fast::min(_11160 + _11143, fast::max(_11160, 1.0)) / _11160)) * _11039), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _11218 = powr(fast::max(_19096.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _11015 = _11218.x;
                    float4 _18436;
                    _18436.x = _11015;
                    float _11017 = _11218.y;
                    _18436.y = _11017;
                    float _11019 = _11218.z;
                    _18436.z = _11019;
                    float _11226 = fract(sin(dot(_4056._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10901 = sin(_11226);
                    float _10903 = cos(_11226);
                    float3 _11341 = fast::normalize(_4056._m1);
                    float _11362 = 0.5 * _11341.z;
                    float4 _11400 = _1491.sample(_1491Smplr, _4056._m7);
                    float4 _11407 = _1491.sample(_1491Smplr, _4056._m7);
                    float _11372 = fast::max(0.25, _11400.y) * (1.0 - (_11407.x * _357._m16));
                    float3 _19099;
                    _19099 = float3(0.0);
                    for (int _19098 = 0; _19098 < _357._m27; )
                    {
                        float3 _11460 = (_357._m29[_19098]._m1.xyz * _357._m29[_19098]._m1.w) * _357._m13;
                        _19099 += (powr(fast::max(mix(float3(dot(_11460, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11460, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_357._m29[_19098]._m0.z, 0.0));
                        _19098++;
                        continue;
                    }
                    float3 _11395 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _11341, level(6.0)).xyz, float3(2.0)) * float3(_357._m12)) * _11372, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11362)) + (((_19099 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11372), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11362));
                    float3 _19111;
                    float3 _19114;
                    if (_357._m23 == 0)
                    {
                        int3 _11501 = clamp(int3(floor(((_4056._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                        int _11522 = ((((_11501.z * int(_357._m5._m3.y)) + _11501.y) * int(_357._m5._m3.x)) + _11501.x) * 2;
                        int _11528 = _11522 + 1;
                        float3 _19112;
                        float3 _19115;
                        _19115 = float3(0.0);
                        _19112 = float3(0.0);
                        float3 _19857;
                        float3 _19858;
                        for (int _19100 = 0; _19100 < _1402._m0[_11528]; _19115 = _19858, _19112 = _19857, _19100++)
                        {
                            int _11271 = _1402._m0[_11522] + _19100;
                            do
                            {
                                float3 _11568 = _3151._m1[_1419._m0[_11271]]._m0.xyz - _4056._m0;
                                float _11577 = fast::clamp(1.0 - (length(_11568) / _3151._m1[_1419._m0[_11271]]._m0.w), 0.0, 1.0);
                                if (_11577 <= 0.0)
                                {
                                    _19858 = _19115;
                                    _19857 = _19112;
                                    break;
                                }
                                float3 _11591 = fast::normalize(_357._m2 * float4(_11568, 0.0)).xyz;
                                bool _11602 = _1078._m13 != 0;
                                float _11606 = dot(_11591, _19097);
                                float _19673;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _11602)
                                {
                                    _19673 = abs(_11606);
                                }
                                else
                                {
                                    _19673 = fast::max(0.0, _11606);
                                }
                                if ((_11577 * _19673) <= 0.0)
                                {
                                    _19858 = _19115;
                                    _19857 = _19112;
                                    break;
                                }
                                float3 _11698 = (_3151._m1[_1419._m0[_11271]]._m1.xyz * _3151._m1[_1419._m0[_11271]]._m1.w) * _357._m13;
                                float3 _11711 = powr(fast::max(mix(float3(dot(_11698, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11698, float3(_357._m14)) * _11577, float3(0.0)), float3(2.2000000476837158203125));
                                float _19731;
                                do
                                {
                                    if (_3151._m1[_1419._m0[_11271]]._m2.x < 0.0)
                                    {
                                        _19731 = 1.0;
                                        break;
                                    }
                                    float2 _11774 = float2(int2(_2228.get_width(), _2228.get_height()));
                                    float2 _11781 = _3151._m1[_1419._m0[_11271]]._m2 / _11774;
                                    float3 _11791 = _4056._m0 - _3151._m1[_1419._m0[_11271]]._m0.xyz;
                                    float _11803 = ((_3151._m1[_1419._m0[_11271]]._m0.w * 3.0) * (length(_11791) / _3151._m1[_1419._m0[_11271]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11825 = (_4056._m0 + ((_4056._m1 * _11803) * (1.0 - fast::max(dot(_4056._m1, fast::normalize(-_11791)), 0.0)))) - _3151._m1[_1419._m0[_11271]]._m0.xyz;
                                    float _11831 = length(_11825) / _3151._m1[_1419._m0[_11271]]._m0.w;
                                    float3 _11962 = abs(_11825);
                                    float _11964 = _11962.x;
                                    float _11966 = _11962.y;
                                    bool _11967 = _11964 >= _11966;
                                    bool _11975;
                                    if (_11967)
                                    {
                                        _11975 = _11964 >= _11962.z;
                                    }
                                    else
                                    {
                                        _11975 = _11967;
                                    }
                                    int _19676;
                                    if (_11975)
                                    {
                                        _19676 = (_11825.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12001 = _11966 >= _11964;
                                        bool _12009;
                                        if (_12001)
                                        {
                                            _12009 = _11966 >= _11962.z;
                                        }
                                        else
                                        {
                                            _12009 = _12001;
                                        }
                                        int _19678;
                                        if (_12009)
                                        {
                                            _19678 = (_11825.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19678 = (_11825.z > 0.0) ? 4 : 5;
                                        }
                                        _19676 = _19678;
                                    }
                                    float3 _19681;
                                    float3 _19686;
                                    if (_19676 == 0)
                                    {
                                        _19686 = float3(0.0, -1.0, 0.0);
                                        _19681 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19682;
                                        float3 _19687;
                                        if (_19676 == 1)
                                        {
                                            _19687 = float3(0.0, -1.0, 0.0);
                                            _19682 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19683;
                                            float3 _19688;
                                            if (_19676 == 2)
                                            {
                                                _19688 = float3(0.0, 0.0, 1.0);
                                                _19683 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12073 = _19676 == 3;
                                                float3 _19684;
                                                if (_12073)
                                                {
                                                    _19684 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19684 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19676 == 4));
                                                }
                                                _19688 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12073));
                                                _19683 = _19684;
                                            }
                                            _19687 = _19688;
                                            _19682 = _19683;
                                        }
                                        _19686 = _19687;
                                        _19681 = _19682;
                                    }
                                    float2 _11843 = float2(0.5) / _11774;
                                    float2 _11846 = _11781 + _11843;
                                    float2 _11852 = (_11781 + float2(0.03125)) - _11843;
                                    float _11859 = _11577 * fast::clamp(1.0 - (_4066 * 0.00048828125), 0.0, 1.0);
                                    int _19691;
                                    if (_11859 > 0.300000011920928955078125)
                                    {
                                        _19691 = 1;
                                    }
                                    else
                                    {
                                        _19691 = (_11859 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11872 = max(1, (_357._m18 / _19691));
                                    float _19693;
                                    _19693 = 0.0;
                                    float _11946;
                                    for (int _19692 = 0; _19692 < _11872; _19693 = _11946, _19692++)
                                    {
                                        float3 _11918 = _11825 + (((_19681 * ((_10903 * _2495[_19692].x) - (_10901 * _2495[_19692].y))) - (_19686 * ((_10901 * _2495[_19692].x) + (_10903 * _2495[_19692].y)))) * _11803);
                                        float3 _12090 = abs(_11918);
                                        float _12092 = _12090.x;
                                        float _12094 = _12090.y;
                                        bool _12095 = _12092 >= _12094;
                                        bool _12103;
                                        if (_12095)
                                        {
                                            _12103 = _12092 >= _12090.z;
                                        }
                                        else
                                        {
                                            _12103 = _12095;
                                        }
                                        float _19694;
                                        float _19699;
                                        float _19704;
                                        int _19709;
                                        if (_12103)
                                        {
                                            bool _12109 = _11918.x > 0.0;
                                            float _19695;
                                            if (_12109)
                                            {
                                                _19695 = -_11918.z;
                                            }
                                            else
                                            {
                                                _19695 = _11918.z;
                                            }
                                            _19709 = _12109 ? 0 : 1;
                                            _19704 = _12092;
                                            _19699 = -_11918.y;
                                            _19694 = _19695;
                                        }
                                        else
                                        {
                                            bool _12129 = _12094 >= _12092;
                                            bool _12137;
                                            if (_12129)
                                            {
                                                _12137 = _12094 >= _12090.z;
                                            }
                                            else
                                            {
                                                _12137 = _12129;
                                            }
                                            float _19696;
                                            float _19701;
                                            float _19706;
                                            int _19711;
                                            if (_12137)
                                            {
                                                bool _12143 = _11918.y > 0.0;
                                                float _19702;
                                                if (_12143)
                                                {
                                                    _19702 = _11918.z;
                                                }
                                                else
                                                {
                                                    _19702 = -_11918.z;
                                                }
                                                _19711 = _12143 ? 2 : 3;
                                                _19706 = _12094;
                                                _19701 = _19702;
                                                _19696 = _11918.x;
                                            }
                                            else
                                            {
                                                bool _12161 = _11918.z > 0.0;
                                                float _19698;
                                                if (_12161)
                                                {
                                                    _19698 = _11918.x;
                                                }
                                                else
                                                {
                                                    _19698 = -_11918.x;
                                                }
                                                _19711 = _12161 ? 4 : 5;
                                                _19706 = _12090.z;
                                                _19701 = -_11918.y;
                                                _19696 = _19698;
                                            }
                                            _19709 = _19711;
                                            _19704 = _19706;
                                            _19699 = _19701;
                                            _19694 = _19696;
                                        }
                                        float2 _12186 = (float2(_19694, _19699) / float2(2.0 * _19704)) + float2(0.5);
                                        _12186.y = 1.0 - _12186.y;
                                        float3 _11942 = float3(fast::clamp(_11781 + (_12186 * float2(0.03125)), _11846, _11852), _11831);
                                        float _19714;
                                        do
                                        {
                                            if (_19709 == 0)
                                            {
                                                _19714 = _2228.sample_compare(_2228Smplr, _11942.xy, _11831);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19709 == 1)
                                                {
                                                    _19714 = _2239.sample_compare(_2239Smplr, _11942.xy, _11831);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19709 == 2)
                                                    {
                                                        _19714 = _2250.sample_compare(_2250Smplr, _11942.xy, _11831);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19709 == 3)
                                                        {
                                                            _19714 = _2261.sample_compare(_2261Smplr, _11942.xy, _11831);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19709 == 4)
                                                            {
                                                                _19714 = _2272.sample_compare(_2272Smplr, _11942.xy, _11831);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19714 = _2279.sample_compare(_2279Smplr, _11942.xy, _11831);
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
                                        _11946 = _19693 + _19714;
                                    }
                                    _19731 = _19693 / float(_11872);
                                    break;
                                } while(false);
                                if (_19731 <= 0.0)
                                {
                                    _19858 = _19115;
                                    _19857 = _19112;
                                    break;
                                }
                                bool _11639 = !_11602;
                                bool _11645;
                                if (_11639)
                                {
                                    _11645 = _357._m19 != 0;
                                }
                                else
                                {
                                    _11645 = _11639;
                                }
                                float _19844;
                                if (_11645)
                                {
                                    float _19811;
                                    do
                                    {
                                        float3 _12280 = fast::normalize(float3(dot(_11591, _4056._m4), dot(_11591, _4056._m5), dot(_11591, _4056._m3)));
                                        float2 _12293 = ((_12280.xy / float2(fast::max(_12280.z, 0.100000001490116119384765625))) * _4712) * _4712;
                                        float _12299 = length(_12293) / exp2(_4073.y);
                                        float _12401 = fast::clamp((_12299 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12401 <= 0.0)
                                        {
                                            _19811 = 1.0;
                                            break;
                                        }
                                        float3 _12408 = float3(_18789, 1.0);
                                        float4 _12410 = _1054.sample(_1054Smplr, _12408.xy, uint(rint(_12408.z)), level(_4073.y));
                                        float _12411 = _12410.w;
                                        float _12312 = 1.0 - _12411;
                                        float _12315 = _12401 * _12312;
                                        float _12332 = fast::clamp(ceil(((_12299 * _12315) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                        float3 _12349 = float3((_12293 * _12315) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _12312) / float3(_12332);
                                        float _19806;
                                        float3 _19809;
                                        _19809 = float3(_18789, _12411);
                                        _19806 = 0.0;
                                        int _19805 = 0;
                                        for (;;)
                                        {
                                            bool _12361 = _19805 < int(_12332);
                                            bool _12367;
                                            if (_12361)
                                            {
                                                _12367 = (_19806 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12367 = _12361;
                                            }
                                            if (_12367)
                                            {
                                                float3 _12371 = _19809 + _12349;
                                                float3 _12418 = float3(_12371.xy, 1.0);
                                                _19809 = _12371;
                                                _19806 = fast::max(_19806, _1054.sample(_1054Smplr, _12418.xy, uint(rint(_12418.z)), level(_4073.y)).w - _12371.z);
                                                _19805++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19811 = fast::clamp(1.0 - (_19806 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11652 = _19731 * _19811;
                                    if (_11652 <= 0.0)
                                    {
                                        _19858 = _19115;
                                        _19857 = _19112;
                                        break;
                                    }
                                    _19844 = _11652;
                                }
                                else
                                {
                                    _19844 = _19731;
                                }
                                float _12440 = fast::max(0.0, _11606);
                                float3 _12445 = fast::normalize(_11591 + _4061);
                                float _12458 = fast::max(0.0, dot(_4061, _19097));
                                float _12460 = _19096.w + 2.0;
                                float _12461 = 2.0 / _12460;
                                float _12467 = 1.0 - _12461;
                                float _12520 = 1.0 - fast::clamp(fast::max(0.0, dot(_12445, _4061)), 0.0, 1.0);
                                float _12523 = _12520 * _12520;
                                _19858 = _19115 + ((_11711 * _19673) * _19844);
                                _19857 = _19112 + (((_11711 * _19844) * (_18436.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11015, fast::max(_11017, _11019)), 0.0, 1.0)) - _18436.xyz) * ((_12523 * _12523) * _12520)))) * ((((_12460 * 0.5) * powr(fast::max(0.0, dot(_12445, _19097)), _19096.w)) * (0.5 / fast::max((_12458 * sqrt(((_12440 * _12440) * _12467) + _12461)) + (_12440 * sqrt(((_12458 * _12458) * _12467) + _12461)), 9.9999997473787516355514526367188e-05))) * _12440));
                                break;
                            } while(false);
                        }
                        _19114 = _19115;
                        _19111 = _19112;
                    }
                    else
                    {
                        _19114 = float3(0.0);
                        _19111 = float3(0.0);
                    }
                    float3 _19110;
                    float3 _19113;
                    _19113 = _19114;
                    _19110 = _19111;
                    spvUnsafeArray<uint4, 4> _11239;
                    float3 _20698;
                    float3 _20699;
                    for (int _19101 = 0; _19101 < _3181._m0; _19113 = _20699, _19110 = _20698, _19101++)
                    {
                        _11239[0] = _3188._m1[0u];
                        _11239[1] = _3188._m1[1u];
                        _11239[2] = _3188._m1[2u];
                        _11239[3] = _3188._m1[3u];
                        if ((_11239[_19101 >> 7][(_19101 >> 5) & 3] & (1u << uint(_19101 & 31))) != 0u)
                        {
                            float3 _19640;
                            float3 _19641;
                            do
                            {
                                float3 _12592 = _3181._m1[_19101]._m0.xyz - _4056._m0;
                                float _12601 = fast::clamp(1.0 - (length(_12592) / _3181._m1[_19101]._m0.w), 0.0, 1.0);
                                if (_12601 <= 0.0)
                                {
                                    _19641 = _19113;
                                    _19640 = _19110;
                                    break;
                                }
                                float3 _12615 = fast::normalize(_357._m2 * float4(_12592, 0.0)).xyz;
                                bool _12626 = _1078._m13 != 0;
                                float _12630 = dot(_12615, _19097);
                                float _19456;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _12626)
                                {
                                    _19456 = abs(_12630);
                                }
                                else
                                {
                                    _19456 = fast::max(0.0, _12630);
                                }
                                if ((_12601 * _19456) <= 0.0)
                                {
                                    _19641 = _19113;
                                    _19640 = _19110;
                                    break;
                                }
                                float3 _12722 = (_3181._m1[_19101]._m1.xyz * _3181._m1[_19101]._m1.w) * _357._m13;
                                float3 _12735 = powr(fast::max(mix(float3(dot(_12722, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12722, float3(_357._m14)) * _12601, float3(0.0)), float3(2.2000000476837158203125));
                                float _19514;
                                do
                                {
                                    if (_3181._m1[_19101]._m2.x < 0.0)
                                    {
                                        _19514 = 1.0;
                                        break;
                                    }
                                    float2 _12798 = float2(int2(_2228.get_width(), _2228.get_height()));
                                    float2 _12805 = _3181._m1[_19101]._m2 / _12798;
                                    float3 _12815 = _4056._m0 - _3181._m1[_19101]._m0.xyz;
                                    float _12827 = ((_3181._m1[_19101]._m0.w * 3.0) * (length(_12815) / _3181._m1[_19101]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12849 = (_4056._m0 + ((_4056._m1 * _12827) * (1.0 - fast::max(dot(_4056._m1, fast::normalize(-_12815)), 0.0)))) - _3181._m1[_19101]._m0.xyz;
                                    float _12855 = length(_12849) / _3181._m1[_19101]._m0.w;
                                    float3 _12986 = abs(_12849);
                                    float _12988 = _12986.x;
                                    float _12990 = _12986.y;
                                    bool _12991 = _12988 >= _12990;
                                    bool _12999;
                                    if (_12991)
                                    {
                                        _12999 = _12988 >= _12986.z;
                                    }
                                    else
                                    {
                                        _12999 = _12991;
                                    }
                                    int _19459;
                                    if (_12999)
                                    {
                                        _19459 = (_12849.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _13025 = _12990 >= _12988;
                                        bool _13033;
                                        if (_13025)
                                        {
                                            _13033 = _12990 >= _12986.z;
                                        }
                                        else
                                        {
                                            _13033 = _13025;
                                        }
                                        int _19461;
                                        if (_13033)
                                        {
                                            _19461 = (_12849.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19461 = (_12849.z > 0.0) ? 4 : 5;
                                        }
                                        _19459 = _19461;
                                    }
                                    float3 _19464;
                                    float3 _19469;
                                    if (_19459 == 0)
                                    {
                                        _19469 = float3(0.0, -1.0, 0.0);
                                        _19464 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19465;
                                        float3 _19470;
                                        if (_19459 == 1)
                                        {
                                            _19470 = float3(0.0, -1.0, 0.0);
                                            _19465 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19466;
                                            float3 _19471;
                                            if (_19459 == 2)
                                            {
                                                _19471 = float3(0.0, 0.0, 1.0);
                                                _19466 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _13097 = _19459 == 3;
                                                float3 _19467;
                                                if (_13097)
                                                {
                                                    _19467 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19467 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19459 == 4));
                                                }
                                                _19471 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_13097));
                                                _19466 = _19467;
                                            }
                                            _19470 = _19471;
                                            _19465 = _19466;
                                        }
                                        _19469 = _19470;
                                        _19464 = _19465;
                                    }
                                    float2 _12867 = float2(0.5) / _12798;
                                    float2 _12870 = _12805 + _12867;
                                    float2 _12876 = (_12805 + float2(0.03125)) - _12867;
                                    float _12883 = _12601 * fast::clamp(1.0 - (_4066 * 0.00048828125), 0.0, 1.0);
                                    int _19474;
                                    if (_12883 > 0.300000011920928955078125)
                                    {
                                        _19474 = 1;
                                    }
                                    else
                                    {
                                        _19474 = (_12883 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12896 = max(1, (_357._m18 / _19474));
                                    float _19476;
                                    _19476 = 0.0;
                                    float _12970;
                                    for (int _19475 = 0; _19475 < _12896; _19476 = _12970, _19475++)
                                    {
                                        float3 _12942 = _12849 + (((_19464 * ((_10903 * _2495[_19475].x) - (_10901 * _2495[_19475].y))) - (_19469 * ((_10901 * _2495[_19475].x) + (_10903 * _2495[_19475].y)))) * _12827);
                                        float3 _13114 = abs(_12942);
                                        float _13116 = _13114.x;
                                        float _13118 = _13114.y;
                                        bool _13119 = _13116 >= _13118;
                                        bool _13127;
                                        if (_13119)
                                        {
                                            _13127 = _13116 >= _13114.z;
                                        }
                                        else
                                        {
                                            _13127 = _13119;
                                        }
                                        float _19477;
                                        float _19482;
                                        float _19487;
                                        int _19492;
                                        if (_13127)
                                        {
                                            bool _13133 = _12942.x > 0.0;
                                            float _19478;
                                            if (_13133)
                                            {
                                                _19478 = -_12942.z;
                                            }
                                            else
                                            {
                                                _19478 = _12942.z;
                                            }
                                            _19492 = _13133 ? 0 : 1;
                                            _19487 = _13116;
                                            _19482 = -_12942.y;
                                            _19477 = _19478;
                                        }
                                        else
                                        {
                                            bool _13153 = _13118 >= _13116;
                                            bool _13161;
                                            if (_13153)
                                            {
                                                _13161 = _13118 >= _13114.z;
                                            }
                                            else
                                            {
                                                _13161 = _13153;
                                            }
                                            float _19479;
                                            float _19484;
                                            float _19489;
                                            int _19494;
                                            if (_13161)
                                            {
                                                bool _13167 = _12942.y > 0.0;
                                                float _19485;
                                                if (_13167)
                                                {
                                                    _19485 = _12942.z;
                                                }
                                                else
                                                {
                                                    _19485 = -_12942.z;
                                                }
                                                _19494 = _13167 ? 2 : 3;
                                                _19489 = _13118;
                                                _19484 = _19485;
                                                _19479 = _12942.x;
                                            }
                                            else
                                            {
                                                bool _13185 = _12942.z > 0.0;
                                                float _19481;
                                                if (_13185)
                                                {
                                                    _19481 = _12942.x;
                                                }
                                                else
                                                {
                                                    _19481 = -_12942.x;
                                                }
                                                _19494 = _13185 ? 4 : 5;
                                                _19489 = _13114.z;
                                                _19484 = -_12942.y;
                                                _19479 = _19481;
                                            }
                                            _19492 = _19494;
                                            _19487 = _19489;
                                            _19482 = _19484;
                                            _19477 = _19479;
                                        }
                                        float2 _13210 = (float2(_19477, _19482) / float2(2.0 * _19487)) + float2(0.5);
                                        _13210.y = 1.0 - _13210.y;
                                        float3 _12966 = float3(fast::clamp(_12805 + (_13210 * float2(0.03125)), _12870, _12876), _12855);
                                        float _19497;
                                        do
                                        {
                                            if (_19492 == 0)
                                            {
                                                _19497 = _2228.sample_compare(_2228Smplr, _12966.xy, _12855);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19492 == 1)
                                                {
                                                    _19497 = _2239.sample_compare(_2239Smplr, _12966.xy, _12855);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19492 == 2)
                                                    {
                                                        _19497 = _2250.sample_compare(_2250Smplr, _12966.xy, _12855);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19492 == 3)
                                                        {
                                                            _19497 = _2261.sample_compare(_2261Smplr, _12966.xy, _12855);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19492 == 4)
                                                            {
                                                                _19497 = _2272.sample_compare(_2272Smplr, _12966.xy, _12855);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19497 = _2279.sample_compare(_2279Smplr, _12966.xy, _12855);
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
                                        _12970 = _19476 + _19497;
                                    }
                                    _19514 = _19476 / float(_12896);
                                    break;
                                } while(false);
                                if (_19514 <= 0.0)
                                {
                                    _19641 = _19113;
                                    _19640 = _19110;
                                    break;
                                }
                                bool _12663 = !_12626;
                                bool _12669;
                                if (_12663)
                                {
                                    _12669 = _357._m19 != 0;
                                }
                                else
                                {
                                    _12669 = _12663;
                                }
                                float _19627;
                                if (_12669)
                                {
                                    float _19594;
                                    do
                                    {
                                        float3 _13304 = fast::normalize(float3(dot(_12615, _4056._m4), dot(_12615, _4056._m5), dot(_12615, _4056._m3)));
                                        float2 _13317 = ((_13304.xy / float2(fast::max(_13304.z, 0.100000001490116119384765625))) * _4712) * _4712;
                                        float _13323 = length(_13317) / exp2(_4073.y);
                                        float _13425 = fast::clamp((_13323 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13425 <= 0.0)
                                        {
                                            _19594 = 1.0;
                                            break;
                                        }
                                        float3 _13432 = float3(_18789, 1.0);
                                        float4 _13434 = _1054.sample(_1054Smplr, _13432.xy, uint(rint(_13432.z)), level(_4073.y));
                                        float _13435 = _13434.w;
                                        float _13336 = 1.0 - _13435;
                                        float _13339 = _13425 * _13336;
                                        float _13356 = fast::clamp(ceil(((_13323 * _13339) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                        float3 _13373 = float3((_13317 * _13339) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _13336) / float3(_13356);
                                        float _19589;
                                        float3 _19592;
                                        _19592 = float3(_18789, _13435);
                                        _19589 = 0.0;
                                        int _19588 = 0;
                                        for (;;)
                                        {
                                            bool _13385 = _19588 < int(_13356);
                                            bool _13391;
                                            if (_13385)
                                            {
                                                _13391 = (_19589 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13391 = _13385;
                                            }
                                            if (_13391)
                                            {
                                                float3 _13395 = _19592 + _13373;
                                                float3 _13442 = float3(_13395.xy, 1.0);
                                                _19592 = _13395;
                                                _19589 = fast::max(_19589, _1054.sample(_1054Smplr, _13442.xy, uint(rint(_13442.z)), level(_4073.y)).w - _13395.z);
                                                _19588++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19594 = fast::clamp(1.0 - (_19589 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12676 = _19514 * _19594;
                                    if (_12676 <= 0.0)
                                    {
                                        _19641 = _19113;
                                        _19640 = _19110;
                                        break;
                                    }
                                    _19627 = _12676;
                                }
                                else
                                {
                                    _19627 = _19514;
                                }
                                float _13464 = fast::max(0.0, _12630);
                                float3 _13469 = fast::normalize(_12615 + _4061);
                                float _13482 = fast::max(0.0, dot(_4061, _19097));
                                float _13484 = _19096.w + 2.0;
                                float _13485 = 2.0 / _13484;
                                float _13491 = 1.0 - _13485;
                                float _13544 = 1.0 - fast::clamp(fast::max(0.0, dot(_13469, _4061)), 0.0, 1.0);
                                float _13547 = _13544 * _13544;
                                _19641 = _19113 + ((_12735 * _19456) * _19627);
                                _19640 = _19110 + (((_12735 * _19627) * (_18436.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11015, fast::max(_11017, _11019)), 0.0, 1.0)) - _18436.xyz) * ((_13547 * _13547) * _13544)))) * ((((_13484 * 0.5) * powr(fast::max(0.0, dot(_13469, _19097)), _19096.w)) * (0.5 / fast::max((_13482 * sqrt(((_13464 * _13464) * _13491) + _13485)) + (_13464 * sqrt(((_13482 * _13482) * _13491) + _13485)), 9.9999997473787516355514526367188e-05))) * _13464));
                                break;
                            } while(false);
                            _20699 = _19641;
                            _20698 = _19640;
                        }
                        else
                        {
                            _20699 = _19113;
                            _20698 = _19110;
                        }
                    }
                    float3 _19164;
                    do
                    {
                        float4 _13663 = _1476.sample(_1476Smplr, _4056._m7);
                        float3 _13671 = ((_13663.xyz * 2.0) - float3(1.0)) * _357._m15;
                        float _13589 = length(_13671);
                        if (_13589 == 0.0)
                        {
                            _19164 = _19113;
                            break;
                        }
                        float _13615 = _13589 * ((dot(_4056._m3, fast::normalize(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz) * _13671)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13615 == 0.0)
                        {
                            _19164 = _19113;
                            break;
                        }
                        float3 _13631 = (_4056._m0 * 0.0500000007450580596923828125) + float3(float(_357._m11) * 0.0005000000237487256526947021484375);
                        float3 _13686 = floor(_13631);
                        float3 _13689 = _13631 - _13686;
                        float3 _13697 = (_13689 * _13689) * (float3(3.0) - (_13689 * 2.0));
                        float3 _13771 = fract(_13686 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13780 = _13771 + float3(dot(_13771, _13771.yxz + float3(19.1900005340576171875)));
                        float _13782 = _13780.x;
                        float _13784 = _13780.y;
                        float _13787 = _13780.z;
                        float3 _13814 = fract((_13686 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13823 = _13814 + float3(dot(_13814, _13814.yxz + float3(19.1900005340576171875)));
                        float _13825 = _13823.x;
                        float _13827 = _13823.y;
                        float _13830 = _13823.z;
                        float _13711 = _13697.x;
                        float3 _13857 = fract((_13686 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13866 = _13857 + float3(dot(_13857, _13857.yxz + float3(19.1900005340576171875)));
                        float _13868 = _13866.x;
                        float _13870 = _13866.y;
                        float _13873 = _13866.z;
                        float3 _13900 = fract((_13686 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13909 = _13900 + float3(dot(_13900, _13900.yxz + float3(19.1900005340576171875)));
                        float _13911 = _13909.x;
                        float _13913 = _13909.y;
                        float _13916 = _13909.z;
                        float _13729 = _13697.z;
                        float3 _13943 = fract((_13686 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13952 = _13943 + float3(dot(_13943, _13943.yxz + float3(19.1900005340576171875)));
                        float _13954 = _13952.x;
                        float _13956 = _13952.y;
                        float _13959 = _13952.z;
                        float3 _13986 = fract((_13686 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13995 = _13986 + float3(dot(_13986, _13986.yxz + float3(19.1900005340576171875)));
                        float _13997 = _13995.x;
                        float _13999 = _13995.y;
                        float _14002 = _13995.z;
                        float3 _14029 = fract((_13686 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14038 = _14029 + float3(dot(_14029, _14029.yxz + float3(19.1900005340576171875)));
                        float _14040 = _14038.x;
                        float _14042 = _14038.y;
                        float _14045 = _14038.z;
                        float3 _14072 = fract((_13686 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14081 = _14072 + float3(dot(_14072, _14072.yxz + float3(19.1900005340576171875)));
                        float _14083 = _14081.x;
                        float _14085 = _14081.y;
                        float _14088 = _14081.z;
                        float _13766 = mix(mix(mix(dot(_13689, float3(-1.0) + (fract(float3((_13782 + _13784) * _13787, (_13782 + _13787) * _13784, (_13784 + _13787) * _13782)) * 2.0)), dot(_13689 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13825 + _13827) * _13830, (_13825 + _13830) * _13827, (_13827 + _13830) * _13825)) * 2.0)), _13711), mix(dot(_13689 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13868 + _13870) * _13873, (_13868 + _13873) * _13870, (_13870 + _13873) * _13868)) * 2.0)), dot(_13689 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13911 + _13913) * _13916, (_13911 + _13916) * _13913, (_13913 + _13916) * _13911)) * 2.0)), _13711), _13729), mix(mix(dot(_13689 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13954 + _13956) * _13959, (_13954 + _13959) * _13956, (_13956 + _13959) * _13954)) * 2.0)), dot(_13689 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13997 + _13999) * _14002, (_13997 + _14002) * _13999, (_13999 + _14002) * _13997)) * 2.0)), _13711), mix(dot(_13689 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_14040 + _14042) * _14045, (_14040 + _14045) * _14042, (_14042 + _14045) * _14040)) * 2.0)), dot(_13689 - float3(1.0), float3(-1.0) + (fract(float3((_14083 + _14085) * _14088, (_14083 + _14088) * _14085, (_14085 + _14088) * _14083)) * 2.0)), _13711), _13729), _13697.y);
                        _19164 = _19113 + fast::max(float3(0.0), ((_11395 + _19113) * _13615) * fast::clamp(powr(1.019999980926513671875 - abs(_13766), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _14138 = (_1078._m7 & 112) != int(0u);
                    bool _14142 = (_1078._m7 & 8) != int(0u);
                    bool _14145 = _1078._m13 != 0;
                    float _14283 = 1.0 - fast::clamp(_10887 * 0.001953125, 0.0, 1.0);
                    float3 _19166;
                    float3 _19167;
                    _19167 = _19164;
                    _19166 = _19110;
                    float3 _20712;
                    float3 _20713;
                    float _20868;
                    float _19314;
                    for (int _19165 = 0; _19165 < _357._m27; _19314 = _20868, _19167 = _20713, _19166 = _20712, _19165++)
                    {
                        float3 _14167 = fast::normalize(_357._m2 * float4(_357._m29[_19165]._m0.xyz, 0.0)).xyz;
                        float _14171 = dot(_14167, _19097);
                        float _19282;
                        if ((_14138 || _14142) || _14145)
                        {
                            _19282 = abs(_14171);
                        }
                        else
                        {
                            _19282 = fast::max(0.0, _14171);
                        }
                        if (_19282 <= 0.0)
                        {
                            _20868 = _19314;
                            _20713 = _19167;
                            _20712 = _19166;
                            continue;
                        }
                        float _19348;
                        if (_357._m29[_19165]._m5 > 0.0)
                        {
                            float _14327 = mix(1.0, _1670.sample(_1670Smplr, (((_4056._m0.xy + (_357._m41.xy * (_357._m41.z - _4056._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_19165]._m5 * fast::clamp(1.0 - ((_4056._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                            if (_14327 <= 0.0)
                            {
                                _20868 = _19314;
                                _20713 = _19167;
                                _20712 = _19166;
                                continue;
                            }
                            _19348 = _14327;
                        }
                        else
                        {
                            _19348 = 1.0;
                        }
                        float _19309;
                        do
                        {
                            if (_357._m29[_19165]._m3 == 0)
                            {
                                _19309 = 1.0;
                                break;
                            }
                            float2 _14379 = float2(1.0) / float2(int3(_1786.get_width(), _1786.get_height(), _1786.get_array_size()).xy);
                            bool _19301;
                            float _19310;
                            int _19285 = 0;
                            for (;;)
                            {
                                if (_19285 < _357._m29[_19165]._m3)
                                {
                                    int _14462 = _19285 / 4;
                                    int _14464 = spvSMod(_19285, 4);
                                    float4 _14480 = _357._m29[_19165]._m7[_19285] * float4(_4056._m0 + (_11341 * _357._m29[_19165]._m2[_14462][_14464]), 1.0);
                                    float _14483 = _14480.x * 0.5;
                                    float _14484 = _14483 + 0.5;
                                    float _14487 = _14480.y * 0.5;
                                    float _14488 = 0.5 - _14487;
                                    float _14490 = _14480.z;
                                    float3 _14491 = float3(_14484, _14488, _14490);
                                    float _14507 = _14379.x * 2.0;
                                    float _14508 = fast::min(fast::min(_14484, _14488), fast::min(0.5 - _14483, _14487 + 0.5)) - _14507;
                                    if ((isunordered(_14508, 0.0) || _14508 < 0.0))
                                    {
                                        _19285++;
                                        continue;
                                    }
                                    float _14556 = float(_357._m29[_19165]._m4 + _19285);
                                    int _19286;
                                    float _19287;
                                    _19287 = 0.0;
                                    _19286 = -1;
                                    float _19308;
                                    for (; _19286 <= 1; _19287 = _19308, _19286++)
                                    {
                                        _19308 = _19287;
                                        for (int _19306 = -1; _19306 <= 1; )
                                        {
                                            float4 _14583 = float4(_14491.xy + (float2(float(_19286), float(_19306)) * _14379), _14556, _14490);
                                            _19308 += _1786.sample_compare(_1786Smplr, _14583.xy, uint(rint(_14583.z)), _14490);
                                            _19306++;
                                            continue;
                                        }
                                    }
                                    float _14597 = _19287 * 0.111111111938953399658203125;
                                    int _14528 = _19285 + 1;
                                    bool _14534 = _357._m29[_19165]._m6 > 0.0;
                                    float _19288;
                                    if ((_14528 == _357._m29[_19165]._m3) && _14534)
                                    {
                                        _19288 = mix(1.0, _14597, fast::clamp(_14508 / _357._m29[_19165]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _19288 = _14597;
                                    }
                                    float _14404 = _14508 * 10.0;
                                    bool _14406 = _14404 < 1.0;
                                    bool _14413;
                                    if (_14406)
                                    {
                                        _14413 = _14528 < _357._m29[_19165]._m3;
                                    }
                                    else
                                    {
                                        _14413 = _14406;
                                    }
                                    float _19298;
                                    if (_14413)
                                    {
                                        float4 _14622 = _357._m29[_19165]._m7[_14528] * float4(_4056._m0 + (_11341 * _357._m29[_19165]._m2[_14528 / 4][spvSMod(_14528, 4)]), 1.0);
                                        float _14625 = _14622.x * 0.5;
                                        float _14626 = _14625 + 0.5;
                                        float _14629 = _14622.y * 0.5;
                                        float _14630 = 0.5 - _14629;
                                        float _14632 = _14622.z;
                                        float3 _14633 = float3(_14626, _14630, _14632);
                                        float _14650 = fast::min(fast::min(_14626, _14630), fast::min(0.5 - _14625, _14629 + 0.5)) - _14507;
                                        float _19299;
                                        if (_14650 >= 0.0)
                                        {
                                            float _14698 = float(_357._m29[_19165]._m4 + _14528);
                                            int _19293;
                                            float _19294;
                                            _19294 = 0.0;
                                            _19293 = -1;
                                            float _19305;
                                            for (; _19293 <= 1; _19294 = _19305, _19293++)
                                            {
                                                _19305 = _19294;
                                                for (int _19303 = -1; _19303 <= 1; )
                                                {
                                                    float4 _14725 = float4(_14633.xy + (float2(float(_19293), float(_19303)) * _14379), _14698, _14632);
                                                    _19305 += _1786.sample_compare(_1786Smplr, _14725.xy, uint(rint(_14725.z)), _14632);
                                                    _19303++;
                                                    continue;
                                                }
                                            }
                                            float _14739 = _19294 * 0.111111111938953399658203125;
                                            float _19295;
                                            if (((_19285 + 2) == _357._m29[_19165]._m3) && _14534)
                                            {
                                                _19295 = mix(1.0, _14739, fast::clamp(_14650 / _357._m29[_19165]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _19295 = _14739;
                                            }
                                            _19299 = mix(_19295, _19288, _14404);
                                        }
                                        else
                                        {
                                            float _19300;
                                            if (_14534)
                                            {
                                                _19300 = mix(1.0, _19288, _14404);
                                            }
                                            else
                                            {
                                                _19300 = _19288;
                                            }
                                            _19299 = _19300;
                                        }
                                        _19298 = _19299;
                                    }
                                    else
                                    {
                                        _19298 = _19288;
                                    }
                                    _19310 = _19298;
                                    _19301 = true;
                                    break;
                                }
                                else
                                {
                                    _19310 = _19314;
                                    _19301 = false;
                                    break;
                                }
                            }
                            if (_19301)
                            {
                                _19309 = _19310;
                                break;
                            }
                            _19309 = 1.0;
                            break;
                        } while(false);
                        float _14213 = _19348 * _19309;
                        if (_14213 <= 0.0)
                        {
                            _20868 = _19309;
                            _20713 = _19167;
                            _20712 = _19166;
                            continue;
                        }
                        bool _14219 = !_14145;
                        bool _14225;
                        if (_14219)
                        {
                            _14225 = _357._m19 != 0;
                        }
                        else
                        {
                            _14225 = _14219;
                        }
                        bool _14231;
                        if (_14225)
                        {
                            _14231 = _4712 != 0.0;
                        }
                        else
                        {
                            _14231 = _14225;
                        }
                        float _19446;
                        if (_14231 && (_14283 > 0.0))
                        {
                            float _19401;
                            do
                            {
                                float3 _14777 = fast::normalize(float3(dot(_14167, _4056._m4), dot(_14167, _4056._m5), dot(_14167, _4056._m3)));
                                float2 _14790 = ((_14777.xy / float2(fast::max(_14777.z, 0.100000001490116119384765625))) * _4712) * _4712;
                                float _14796 = length(_14790) / exp2(_4073.y);
                                float _14898 = fast::clamp((_14796 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14898 <= 0.0)
                                {
                                    _19401 = 1.0;
                                    break;
                                }
                                float3 _14905 = float3(_18789, 1.0);
                                float4 _14907 = _1054.sample(_1054Smplr, _14905.xy, uint(rint(_14905.z)), level(_4073.y));
                                float _14908 = _14907.w;
                                float _14809 = 1.0 - _14908;
                                float _14812 = _14898 * _14809;
                                float _14829 = fast::clamp(ceil(((_14796 * _14812) * 2.0) * _357._m21), 1.0, 16.0 * _357._m21);
                                float3 _14846 = float3((_14790 * _14812) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _14809) / float3(_14829);
                                float _19396;
                                float3 _19399;
                                _19399 = float3(_18789, _14908);
                                _19396 = 0.0;
                                int _19395 = 0;
                                for (;;)
                                {
                                    bool _14858 = _19395 < int(_14829);
                                    bool _14864;
                                    if (_14858)
                                    {
                                        _14864 = (_19396 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14864 = _14858;
                                    }
                                    if (_14864)
                                    {
                                        float3 _14868 = _19399 + _14846;
                                        float3 _14915 = float3(_14868.xy, 1.0);
                                        _19399 = _14868;
                                        _19396 = fast::max(_19396, _1054.sample(_1054Smplr, _14915.xy, uint(rint(_14915.z)), level(_4073.y)).w - _14868.z);
                                        _19395++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19401 = fast::clamp(1.0 - (_19396 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _14243 = _14213 * mix(1.0, _19401, _14283);
                            if (_14243 <= 0.0)
                            {
                                _20868 = _19309;
                                _20713 = _19167;
                                _20712 = _19166;
                                continue;
                            }
                            _19446 = _14243;
                        }
                        else
                        {
                            _19446 = _14213;
                        }
                        float3 _14938 = (_357._m29[_19165]._m1.xyz * _357._m29[_19165]._m1.w) * _357._m13;
                        float3 _14951 = powr(fast::max(mix(float3(dot(_14938, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14938, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _14970 = fast::max(0.0, _14171);
                        float3 _14975 = fast::normalize(_14167 + _4061);
                        float _14988 = fast::max(0.0, dot(_4061, _19097));
                        float _14990 = _19096.w + 2.0;
                        float _14991 = 2.0 / _14990;
                        float _14997 = 1.0 - _14991;
                        float _15050 = 1.0 - fast::clamp(fast::max(0.0, dot(_14975, _4061)), 0.0, 1.0);
                        float _15053 = _15050 * _15050;
                        _20868 = _19309;
                        _20713 = _19167 + ((_14951 * _19282) * _19446);
                        _20712 = _19166 + (((_14951 * _19446) * (_18436.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11015, fast::max(_11017, _11019)), 0.0, 1.0)) - _18436.xyz) * ((_15053 * _15053) * _15050)))) * ((((_14990 * 0.5) * powr(fast::max(0.0, dot(_14975, _19097)), _19096.w)) * (0.5 / fast::max((_14988 * sqrt(((_14970 * _14970) * _14997) + _14991)) + (_14970 * sqrt(((_14988 * _14988) * _14997) + _14991)), 9.9999997473787516355514526367188e-05))) * _14970));
                    }
                    _19174 = _19166;
                    _19169 = _19167;
                    _19168 = _11395;
                }
                else
                {
                    _19174 = float3(0.0);
                    _19169 = float3(0.0);
                    _19168 = float3(0.0);
                }
                float3 _19183;
                float3 _19184;
                float3 _19185;
                if (_10889 > 0.0)
                {
                    float3 _10927 = float3(_10889);
                    bool _15101;
                    if (_3995)
                    {
                        _15101 = (_1078._m7 & 120) == 0;
                    }
                    else
                    {
                        _15101 = _3995;
                    }
                    float3 _15104 = fast::normalize(_4056._m1);
                    float3 _19171;
                    _19171 = float3(0.0);
                    float3 _20714;
                    for (int _19170 = 0; _19170 < _357._m27; _19171 = _20714, _19170++)
                    {
                        float _15117 = dot(_357._m29[_19170]._m0.xyz, _15104);
                        float _19260;
                        if (_15101)
                        {
                            _19260 = fast::max(0.0, _15117);
                        }
                        else
                        {
                            _19260 = abs(_15117);
                        }
                        if (_19260 <= 0.0)
                        {
                            _20714 = _19171;
                            continue;
                        }
                        float _19262;
                        if (_357._m29[_19170]._m5 > 0.0)
                        {
                            _19262 = mix(1.0, _1670.sample(_1670Smplr, (((_4056._m0.xy + (_357._m41.xy * (_357._m41.z - _4056._m0.z))) - _357._m40.xy) * _357._m40.zw), level(0.0)).x, _357._m29[_19170]._m5 * fast::clamp(1.0 - ((_4056._m0.z - _357._m41.z) * _357._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _19262 = 1.0;
                        }
                        float _19275;
                        if (_19262 > 0.0)
                        {
                            float _19265;
                            do
                            {
                                int _15233 = _357._m29[_19170]._m3 - 1;
                                if (_15233 < 0)
                                {
                                    _19265 = 1.0;
                                    break;
                                }
                                float4 _15314 = _357._m29[_19170]._m7[_15233] * float4(_4056._m0 + (_15104 * _357._m29[_19170]._m2[_15233 / 4][spvSMod(_15233, 4)]), 1.0);
                                float _15317 = _15314.x * 0.5;
                                float _15318 = _15317 + 0.5;
                                float _15321 = _15314.y * 0.5;
                                float _15322 = 0.5 - _15321;
                                float _15324 = _15314.z;
                                float _15342 = fast::min(fast::min(_15318, _15322), fast::min(0.5 - _15317, _15321 + 0.5)) - ((float2(1.0) / float2(int3(_1786.get_width(), _1786.get_height(), _1786.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_15342, 0.0) || _15342 < 0.0))
                                {
                                    _19265 = 1.0;
                                    break;
                                }
                                float4 _15269 = float4(_15318, _15322, float(_357._m29[_19170]._m4 + _15233), _15324);
                                float _15271 = _1786.sample_compare(_1786Smplr, _15269.xy, uint(rint(_15269.z)), _15324);
                                float _19264;
                                if (_357._m29[_19170]._m6 > 0.0)
                                {
                                    _19264 = mix(1.0, _15271, fast::clamp(_15342 / _357._m29[_19170]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19264 = _15271;
                                }
                                _19265 = _19264;
                                break;
                            } while(false);
                            _19275 = _19262 * _19265;
                        }
                        else
                        {
                            _19275 = _19262;
                        }
                        float3 _15364 = (_357._m29[_19170]._m1.xyz * _357._m29[_19170]._m1.w) * _357._m13;
                        _20714 = _19171 + ((powr(fast::max(mix(float3(dot(_15364, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _15364, float3(_357._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19260) * _19275);
                    }
                    _19185 = mix(_19168, _4056._m9, _10927);
                    _19184 = mix(_19169, _4056._m10 + _19171, _10927);
                    _19183 = _19174 * (1.0 - _10889);
                }
                else
                {
                    _19185 = _19168;
                    _19184 = _19169;
                    _19183 = _19174;
                }
                float4 _4526 = out.m_3990;
                float3 _15398 = powr(fast::max((powr(fast::max(_4526.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _19185 + _19184, float3(_1078._m18))) + (_19183 * _1078._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3990.x = _15398.x;
                out.m_3990.y = _15398.y;
                out.m_3990.z = _15398.z;
            }
            if ((_1078._m13 & 262144) == 262144)
            {
                float4 _4551 = out.m_3990;
                float3 _4553 = _4551.xyz + (_18815.xyz * _1078._m19);
                out.m_3990.x = _4553.x;
                out.m_3990.y = _4553.y;
                out.m_3990.z = _4553.z;
            }
            float4 _4561 = out.m_3990;
            float4 _19258;
            do
            {
                float _15526 = _357._m6.w * _357._m34;
                float3 _15600 = transpose(float3x3(_357._m2[0].xyz, _357._m2[1].xyz, _357._m2[2].xyz)) * _357._m2[3].xyz;
                float3 _15601 = -_15600;
                float _15553 = _15601.z;
                float _15557 = fast::min(_15553, _4056._m0.z);
                float _15561 = fast::max(_15553, _4056._m0.z);
                float _15564 = _15561 - _15557;
                float _19235;
                if (_15564 > 1.0)
                {
                    _19235 = ((fast::min(_15561, _357._m35) - fast::min(_15557, _357._m35)) + (_357._m37 * (exp((-fast::max(fast::max(_15557, _357._m35) - _357._m35, 0.0)) / _357._m37) - exp((-fast::max(fast::max(_15561, _357._m35) - _357._m35, 0.0)) / _357._m37)))) / _15564;
                }
                else
                {
                    _19235 = exp((-fast::max((0.5 * (_15557 + _15561)) - _357._m35, 0.0)) / _357._m37);
                }
                float _15540 = _15526 * smoothstep(_357._m7.x, fast::max(_357._m7.y, _357._m7.x + 1.0), _4066 * mix(_19235, 1.0, _357._m36));
                float _19240;
                do
                {
                    if (_357._m6.w <= 0.0)
                    {
                        _19240 = 0.0;
                        break;
                    }
                    float _19236;
                    do
                    {
                        if (_357._m28.y <= 0.0)
                        {
                            _19236 = 0.0;
                            break;
                        }
                        _19236 = smoothstep(_357._m28.x, fast::max(_357._m28.y, _357._m28.x + 1.0), distance(_15601, _4056._m0));
                        break;
                    } while(false);
                    float _19239;
                    do
                    {
                        if (_357._m7.w <= 0.0)
                        {
                            _19239 = 0.0;
                            break;
                        }
                        float _19238;
                        _19238 = 0.0;
                        for (int _19237 = 0; _19237 < 16; )
                        {
                            float2 _15768 = mix(_15601.xy, _4056._m0.xy, float2((float(_19237) + 0.5) * 0.0625));
                            float2 _15779 = fast::min(_15768 - _357._m8.xy, _357._m8.zw - _15768);
                            _19238 += (1.0 - smoothstep(0.0, _357._m7.w, fast::min(_15779.x, _15779.y)));
                            _19237++;
                            continue;
                        }
                        _19239 = 1.0 - exp(-(((_19238 * 0.375) * distance(_15601.xy, _4056._m0.xy)) / _357._m7.w));
                        break;
                    } while(false);
                    _19240 = _357._m6.w * fast::max(_19236, _19239);
                    break;
                } while(false);
                float _19247;
                if ((_1078._m13 & 16777216) == 16777216)
                {
                    _19247 = 1.0 - smoothstep(_1078._m23, _1078._m24, _4066);
                }
                else
                {
                    _19247 = 1.0;
                }
                if ((_1078._m13 & 67108864) == 67108864)
                {
                    float3 _15440 = mix(_4561.xyz, _357._m6.xyz, float3(_15540));
                    float4 _18687;
                    _18687.x = _15440.x;
                    _18687.y = _15440.y;
                    _18687.z = _15440.z;
                    float3 _15819 = fast::normalize(_4056._m0 + _15600);
                    float4 _15853 = _949.sample(_949Smplr, float3(-_15819.x, _15819.yz));
                    float _15876 = fast::max(dot(_15819, _357._m31.xyz), 0.0);
                    float _15880 = 1.0 - abs(_15819.z);
                    float _19253;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _19253 = 0.0;
                            break;
                        }
                        float3 _15935 = fast::normalize(_15819);
                        float _15937 = _15935.z;
                        float _19252;
                        if (_15937 > 0.0)
                        {
                            _19252 = fast::clamp((fast::max(_357._m35 - _15553, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_15553, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_15937 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19252 = 1.0;
                        }
                        _19253 = (_15526 * (1.0 - smoothstep(0.0, _357._m7.z, _15937))) * mix(_19252, 1.0, _357._m36);
                        break;
                    } while(false);
                    _19258 = float4(mix(_18687.xyz, mix((_15853.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_15876 * _15876) * _15876) * _15876) * _15880) * _15880) + (0.5 * powr(_15876, 64.0)))), _357._m6.xyz, float3(fast::max(_19253, _357._m6.w * _357._m30.w))), float3(_19240)), _4561.w * _19247);
                    break;
                }
                float4 _19259;
                if (_1078._m25 < 0.0)
                {
                    float3 _15477 = mix(_4561.xyz, _357._m6.xyz, float3(_15540));
                    float4 _18709 = _4561;
                    _18709.x = _15477.x;
                    _18709.y = _15477.y;
                    _18709.z = _15477.z;
                    float3 _16020 = fast::normalize(_4056._m0 + _15600);
                    float4 _16054 = _949.sample(_949Smplr, float3(-_16020.x, _16020.yz));
                    float _16077 = fast::max(dot(_16020, _357._m31.xyz), 0.0);
                    float _16081 = 1.0 - abs(_16020.z);
                    float _19249;
                    do
                    {
                        if (_357._m7.z <= 0.0)
                        {
                            _19249 = 0.0;
                            break;
                        }
                        float3 _16136 = fast::normalize(_16020);
                        float _16138 = _16136.z;
                        float _19248;
                        if (_16138 > 0.0)
                        {
                            _19248 = fast::clamp((fast::max(_357._m35 - _15553, 0.0) + (_357._m37 * exp((-fast::max(fast::max(_15553, _357._m35) - _357._m35, 0.0)) / _357._m37))) / (_16138 * _357._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19248 = 1.0;
                        }
                        _19249 = (_15526 * (1.0 - smoothstep(0.0, _357._m7.z, _16138))) * mix(_19248, 1.0, _357._m36);
                        break;
                    } while(false);
                    float3 _15490 = mix(_18709.xyz, mix((_16054.xyz * _357._m30.xyz) + (_357._m33.xyz * ((((((_16077 * _16077) * _16077) * _16077) * _16081) * _16081) + (0.5 * powr(_16077, 64.0)))), _357._m6.xyz, float3(fast::max(_19249, _357._m6.w * _357._m30.w))), float3(_19240));
                    float4 _18722 = _18709;
                    _18722.x = _15490.x;
                    _18722.y = _15490.y;
                    _18722.z = _15490.z;
                    _19259 = _18722;
                }
                else
                {
                    _19259 = mix(float4(_1078._m25, _1078._m25, _1078._m25, _1078._m26), _4561, float4(((1.0 - _15540) * (1.0 - _19240)) * _19247));
                }
                _19258 = _19259;
                break;
            } while(false);
            out.m_3990 = _19258;
        }
        if (_357._m26 == 1)
        {
            float3 _20076;
            do
            {
                int3 _16265 = clamp(int3(floor(((_4056._m0 - _357._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_357._m5._m3.xyz) - int3(1));
                int _16292 = (((((_16265.z * int(_357._m5._m3.y)) + _16265.y) * int(_357._m5._m3.x)) + _16265.x) * 2) + 1;
                if (_1402._m0[_16292] < 3)
                {
                    _20076 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1402._m0[_16292] < 6)
                    {
                        _20076 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1402._m0[_16292] < 9)
                        {
                            _20076 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _20076 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3990.x = _20076.x;
            out.m_3990.y = _20076.y;
            out.m_3990.z = _20076.z;
        }
        break;
    } while(false);
    return out;
}


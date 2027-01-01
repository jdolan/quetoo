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

struct _345
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _350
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

struct _352
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _345 _m5;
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
    _350 _m29[2];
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

struct _1053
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

struct _1405
{
    int _m0[1];
};

struct _1422
{
    int _m0[1];
};

struct _3049
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3051
{
    int _m0;
    _3049 _m1[1];
};

struct _3081
{
    int _m0;
    _3049 _m1[1];
};

struct _3088
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18016 = {};
constant float3 _18020 = {};
constant float4 _18030 = {};
constant float4 _20481 = {};

constant spvUnsafeArray<float2, 16> _2498 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3905 [[color(0)]];
    float m_3893 [[color(1)]];
};

struct main0_in
{
    float3 m_3971_m0 [[user(locn0)]];
    float3 m_3971_m1 [[user(locn1)]];
    float3 m_3971_m2 [[user(locn2)]];
    float3 m_3971_m3 [[user(locn3)]];
    float3 m_3971_m4 [[user(locn4)]];
    float3 m_3971_m5 [[user(locn5)]];
    float2 m_3971_m6 [[user(locn6)]];
    float3 m_3971_m7 [[user(locn7)]];
    float4 m_3971_m8 [[user(locn8)]];
    float3 m_3971_m9 [[user(locn9)]];
    float3 m_3971_m10 [[user(locn10)]];
    float m_3971_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _352& _354 [[buffer(0)]], constant _3088& _3090 [[buffer(1)]], constant _1053& _1055 [[buffer(2)]], const device _3051& _3053 [[buffer(3)]], const device _3081& _3083 [[buffer(4)]], const device _1405& _1407 [[buffer(5)]], const device _1422& _1424 [[buffer(6)]], texture2d_array<float> _1031 [[texture(0)]], depth2d<float> _2231 [[texture(1)]], depth2d<float> _2242 [[texture(2)]], depth2d<float> _2253 [[texture(3)]], depth2d<float> _2264 [[texture(4)]], depth2d<float> _2275 [[texture(5)]], depth2d<float> _2282 [[texture(6)]], texture3d<float> _1481 [[texture(7)]], texture3d<float> _1496 [[texture(8)]], texturecube<float> _926 [[texture(9)]], texture2d<float> _1217 [[texture(10)]], texture2d<float> _1221 [[texture(11)]], texture2d<float> _4251 [[texture(12)]], texture2d_array<float> _3952 [[texture(13)]], depth2d_array<float> _1789 [[texture(14)]], texture2d<float> _1673 [[texture(15)]], sampler _1031Smplr [[sampler(0)]], sampler _2231Smplr [[sampler(1)]], sampler _2242Smplr [[sampler(2)]], sampler _2253Smplr [[sampler(3)]], sampler _2264Smplr [[sampler(4)]], sampler _2275Smplr [[sampler(5)]], sampler _2282Smplr [[sampler(6)]], sampler _1481Smplr [[sampler(7)]], sampler _1496Smplr [[sampler(8)]], sampler _926Smplr [[sampler(9)]], sampler _1217Smplr [[sampler(10)]], sampler _1221Smplr [[sampler(11)]], sampler _4251Smplr [[sampler(12)]], sampler _3952Smplr [[sampler(13)]], sampler _1789Smplr [[sampler(14)]], sampler _1673Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3971 = {};
    _3971._m0 = in.m_3971_m0;
    _3971._m1 = in.m_3971_m1;
    _3971._m2 = in.m_3971_m2;
    _3971._m3 = in.m_3971_m3;
    _3971._m4 = in.m_3971_m4;
    _3971._m5 = in.m_3971_m5;
    _3971._m6 = in.m_3971_m6;
    _3971._m7 = in.m_3971_m7;
    _3971._m8 = in.m_3971_m8;
    _3971._m9 = in.m_3971_m9;
    _3971._m10 = in.m_3971_m10;
    _3971._m11 = in.m_3971_m11;
    do
    {
        out.m_3893 = gl_FragCoord.z;
        if (_354._m25 != 0)
        {
            out.m_3905 = float4(1.0);
            break;
        }
        bool _3910 = _1055._m14 == 0;
        bool _3918;
        if (_3910)
        {
            _3918 = (_1055._m7 & 24576) != 0;
        }
        else
        {
            _3918 = _3910;
        }
        bool _3925;
        if (_3918)
        {
            _3925 = (_1055._m7 & 112) == 0;
        }
        else
        {
            _3925 = _3918;
        }
        bool _3931;
        if (_3925)
        {
            _3931 = _3090._m2 >= 0;
        }
        else
        {
            _3931 = _3925;
        }
        if (_3931)
        {
            float2 _3942 = gl_FragCoord.xy / float2(_354._m0.zw);
            float2 _20009;
            if (_3090._m3 != 0)
            {
                float2 _17382 = _3942;
                _17382.x = 1.0 - _3942.x;
                _20009 = _17382;
            }
            else
            {
                _20009 = _3942;
            }
            float3 _3960 = float3(_20009, float(_3090._m2));
            out.m_3905 = float4(_3952.sample(_3952Smplr, _3960.xy, uint(rint(_3960.z))).xyz, 1.0);
            break;
        }
        float _4626;
        float3 _3976 = fast::normalize(-_3971._m2);
        float _3981 = length(_3971._m2);
        float2 _3988;
        _3988.x = _1031.calculate_clamped_lod(_1031Smplr, _3971._m6);
        _3988.y = _1031.calculate_unclamped_lod(_1031Smplr, _3971._m6);
        float2 _18068;
        do
        {
            _4626 = _1055._m12;
            if (_4626 == 0.0)
            {
                _18068 = _3971._m6;
                break;
            }
            float _4825 = 1.0 - fast::clamp((_3981 - _354._m17) * 0.001953125, 0.0, 1.0);
            if (_4825 <= 0.0)
            {
                _18068 = _3971._m6;
                break;
            }
            float3 _4658 = fast::normalize(_3976 * float3x3(_3971._m4, _3971._m5, _3971._m3));
            float2 _4671 = ((_4658.xy / float2(fast::max(_4658.z, 0.100000001490116119384765625))) * _4626) * _4626;
            float _4677 = length(_4671) / exp2(_3988.y);
            float _4681 = fast::clamp((_4677 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4825;
            if (_4681 <= 0.0)
            {
                _18068 = _3971._m6;
                break;
            }
            float _4701 = fast::clamp(ceil(((_4677 * _4681) * 2.0) * _354._m20), 1.0, 64.0 * _354._m20);
            float2 _4711 = (_4671 * _4681) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy));
            float2 _4714 = _4711 / float2(_4701);
            float _4716 = 1.0 / _4701;
            float2 _4726 = _3971._m6 + (_4711 * (1.0 - _1055._m13));
            float3 _4850 = float3(_4726, 1.0);
            float _4843 = 1.0 - _1031.sample(_1031Smplr, _4850.xy, uint(rint(_4850.z)), level(_3988.y)).w;
            float _18054;
            float _18055;
            float _18058;
            float _18060;
            float2 _18064;
            float2 _18066;
            float2 _18066_copy;
            _18066 = _4726;
            _18064 = _4726;
            _18060 = 0.0;
            _18058 = _4843;
            _18055 = _4843;
            _18054 = 0.0;
            for (int _18053 = 0; (_18053 < int(_4701)) && (_18054 < _18055); )
            {
                float2 _4750 = _18066 - _4714;
                float3 _4868 = float3(_4750, 1.0);
                _18066_copy = _18066;
                _18066 = _4750;
                _18064 = _18066_copy;
                _18060 = _18054;
                _18058 = _18055;
                _18055 = 1.0 - _1031.sample(_1031Smplr, _4868.xy, uint(rint(_4868.z)), level(_3988.y)).w;
                _18054 += _4716;
                _18053++;
                continue;
            }
            float _18057;
            float _18059;
            float _18061;
            float _18062;
            float2 _18063;
            float2 _18065;
            _18065 = _18066;
            _18063 = _18064;
            _18062 = _18054;
            _18061 = _18055;
            _18059 = _18060;
            _18057 = _18058;
            for (int _18056 = 0; _18056 < _354._m22; )
            {
                float2 _4771 = _18063 + _18065;
                float2 _4772 = _4771 * 0.5;
                float _4775 = _18059 + _18062;
                float _4776 = _4775 * 0.5;
                float3 _4886 = float3(_4772, 1.0);
                float _4879 = 1.0 - _1031.sample(_1031Smplr, _4886.xy, uint(rint(_4886.z)), level(_3988.y)).w;
                bool _4783 = _4776 < _4879;
                bool2 _20483 = bool2(_4783);
                _18065 = select(_4772, _18065, _20483);
                _18063 = select(_18063, _4772, _20483);
                _18062 = _4783 ? _18062 : _4776;
                _18061 = _4783 ? _18061 : _4879;
                _18059 = _4783 ? _4776 : _18059;
                _18057 = _4783 ? _4879 : _18057;
                _18056++;
                continue;
            }
            float _4799 = _18057 - _18059;
            _18068 = mix(_18063, _18065, float2(fast::clamp(_4799 / fast::max(_4799 - (_18061 - _18062), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3910)
        {
            float3 _4896 = float3(_18068, 0.0);
            float4 _4897 = _1031.sample(_1031Smplr, _4896.xy, uint(rint(_4896.z)));
            float4 _19199;
            if (_354._m26 == 2)
            {
                float3 _19197;
                do
                {
                    int3 _4957 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _4984 = (((((_4957.z * int(_354._m5._m3.y)) + _4957.y) * int(_354._m5._m3.x)) + _4957.x) * 2) + 1;
                    if (_1407._m0[_4984] < 3)
                    {
                        _19197 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1407._m0[_4984] < 6)
                        {
                            _19197 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1407._m0[_4984] < 9)
                            {
                                _19197 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19197 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4906 = _19197 * (0.5 + dot(_4897.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17388 = _4897;
                _17388.x = _4906.x;
                _17388.y = _4906.y;
                _17388.z = _4906.z;
                _19199 = _17388;
            }
            else
            {
                _19199 = _4897;
            }
            out.m_3905 = _19199;
            out.m_3905 *= _3971._m8;
            float _5003 = _3981 - _354._m17;
            float _5005 = fast::clamp(_5003 * 0.0078125, 0.0, 1.0);
            float3 _19313;
            float3 _19314;
            float3 _19319;
            float4 _19334;
            float3 _19338;
            if (_5005 < 1.0)
            {
                float4 _19240;
                float3 _19241;
                if ((_1055._m14 & 131072) == 131072)
                {
                    _19241 = fast::normalize(_3971._m3);
                    _19240 = float4(_19199.xyz, powr(1.0 + _1055._m11, 4.0));
                }
                else
                {
                    float3 _5137 = float3(_18068, 1.0);
                    float4 _5138 = _1031.sample(_1031Smplr, _5137.xy, uint(rint(_5137.z)));
                    float3 _5148 = float3(_1055._m9, _1055._m9, 1.0);
                    float3 _5173 = float3(_18068, 2.0);
                    float4 _5174 = _1031.sample(_1031Smplr, _5173.xy, uint(rint(_5173.z)));
                    float3 _5179 = _5174.xyz * _1055._m10;
                    float4 _17394;
                    _17394.x = _5179.x;
                    _17394.y = _5179.y;
                    _17394.z = _5179.z;
                    float2 _5206;
                    _5206.x = _1031.calculate_clamped_lod(_1031Smplr, _18068);
                    _5206.y = _1031.calculate_unclamped_lod(_1031Smplr, _18068);
                    float _5228 = powr(1.0 + (_1055._m11 * _5174.w), 4.0);
                    float4 _19239;
                    if ((_1055._m7 & 65536) != int(0u))
                    {
                        float3 _5246 = _17394.xyz * powr((_5228 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _17401;
                        _17401.x = _5246.x;
                        _17401.y = _5246.y;
                        _17401.z = _5246.z;
                        _19239 = _17401;
                    }
                    else
                    {
                        _19239 = _17394;
                    }
                    float4 _17407 = _19239;
                    _17407.w = _5228 * fast::min(1.0 / (1.0 + (_5228 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5137.xy, uint(rint(_5137.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5148), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5228 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5137.xy, uint(rint(_5137.z)), level(fast::max(1.0, _5206.x))).xyz * 2.0) - float3(1.0)) * _5148), 0.0, 1.0)) - 1.0))));
                    _19241 = fast::normalize(float3x3(_3971._m4, _3971._m5, _3971._m3) * (((_5138.xyz * 2.0) - float3(1.0)) * _5148));
                    _19240 = _17407;
                }
                float3 _5305 = powr(fast::max(_19240.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _17409 = _19240;
                _17409.x = _5305.x;
                _17409.y = _5305.y;
                _17409.z = _5305.z;
                float _5313 = fract(sin(dot(_3971._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5017 = sin(_5313);
                float _5019 = cos(_5313);
                float3 _5428 = fast::normalize(_3971._m1);
                float _5449 = 0.5 * _5428.z;
                float4 _5487 = _1496.sample(_1496Smplr, _3971._m7);
                float4 _5494 = _1496.sample(_1496Smplr, _3971._m7);
                float _5459 = fast::max(0.25, _5487.y) * (1.0 - (_5494.x * _354._m16));
                float3 _19244;
                _19244 = float3(0.0);
                for (int _19243 = 0; _19243 < _354._m27; )
                {
                    float3 _5547 = (_354._m29[_19243]._m1.xyz * _354._m29[_19243]._m1.w) * _354._m13;
                    _19244 += (powr(fast::max(mix(float3(dot(_5547, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5547, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19243]._m0.z, 0.0));
                    _19243++;
                    continue;
                }
                float3 _5482 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _5428, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _5459, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5449)) + (((_19244 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5459), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5449));
                float3 _19256;
                float3 _19259;
                if (_354._m23 == 0)
                {
                    int3 _5588 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5609 = ((((_5588.z * int(_354._m5._m3.y)) + _5588.y) * int(_354._m5._m3.x)) + _5588.x) * 2;
                    int _5615 = _5609 + 1;
                    float3 _19257;
                    float3 _19260;
                    _19260 = float3(0.0);
                    _19257 = float3(0.0);
                    float3 _19977;
                    float3 _19978;
                    for (int _19245 = 0; _19245 < _1407._m0[_5615]; _19260 = _19978, _19257 = _19977, _19245++)
                    {
                        int _5358 = _1407._m0[_5609] + _19245;
                        do
                        {
                            float3 _5655 = _3053._m1[_1424._m0[_5358]]._m0.xyz - _3971._m0;
                            float _5664 = fast::clamp(1.0 - (length(_5655) / _3053._m1[_1424._m0[_5358]]._m0.w), 0.0, 1.0);
                            if (_5664 <= 0.0)
                            {
                                _19978 = _19260;
                                _19977 = _19257;
                                break;
                            }
                            float3 _5678 = fast::normalize(_354._m2 * float4(_5655, 0.0)).xyz;
                            bool _5689 = _1055._m14 != 0;
                            float _5693 = dot(_5678, _19241);
                            float _19793;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _5689)
                            {
                                _19793 = abs(_5693);
                            }
                            else
                            {
                                _19793 = fast::max(0.0, _5693);
                            }
                            if ((_5664 * _19793) <= 0.0)
                            {
                                _19978 = _19260;
                                _19977 = _19257;
                                break;
                            }
                            float3 _5785 = (_3053._m1[_1424._m0[_5358]]._m1.xyz * _3053._m1[_1424._m0[_5358]]._m1.w) * _354._m13;
                            float3 _5798 = powr(fast::max(mix(float3(dot(_5785, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5785, float3(_354._m14)) * _5664, float3(0.0)), float3(2.2000000476837158203125));
                            float _19851;
                            do
                            {
                                if (_3053._m1[_1424._m0[_5358]]._m2.x < 0.0)
                                {
                                    _19851 = 1.0;
                                    break;
                                }
                                float2 _5861 = float2(int2(_2231.get_width(), _2231.get_height()));
                                float2 _5868 = _3053._m1[_1424._m0[_5358]]._m2 / _5861;
                                float3 _5878 = _3971._m0 - _3053._m1[_1424._m0[_5358]]._m0.xyz;
                                float _5890 = ((_3053._m1[_1424._m0[_5358]]._m0.w * 3.0) * (length(_5878) / _3053._m1[_1424._m0[_5358]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5912 = (_3971._m0 + ((_3971._m1 * _5890) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_5878)), 0.0)))) - _3053._m1[_1424._m0[_5358]]._m0.xyz;
                                float _5918 = length(_5912) / _3053._m1[_1424._m0[_5358]]._m0.w;
                                float3 _6049 = abs(_5912);
                                float _6051 = _6049.x;
                                float _6053 = _6049.y;
                                bool _6054 = _6051 >= _6053;
                                bool _6062;
                                if (_6054)
                                {
                                    _6062 = _6051 >= _6049.z;
                                }
                                else
                                {
                                    _6062 = _6054;
                                }
                                int _19796;
                                if (_6062)
                                {
                                    _19796 = (_5912.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6088 = _6053 >= _6051;
                                    bool _6096;
                                    if (_6088)
                                    {
                                        _6096 = _6053 >= _6049.z;
                                    }
                                    else
                                    {
                                        _6096 = _6088;
                                    }
                                    int _19798;
                                    if (_6096)
                                    {
                                        _19798 = (_5912.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19798 = (_5912.z > 0.0) ? 4 : 5;
                                    }
                                    _19796 = _19798;
                                }
                                float3 _19801;
                                float3 _19806;
                                if (_19796 == 0)
                                {
                                    _19806 = float3(0.0, -1.0, 0.0);
                                    _19801 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19802;
                                    float3 _19807;
                                    if (_19796 == 1)
                                    {
                                        _19807 = float3(0.0, -1.0, 0.0);
                                        _19802 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19803;
                                        float3 _19808;
                                        if (_19796 == 2)
                                        {
                                            _19808 = float3(0.0, 0.0, 1.0);
                                            _19803 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6160 = _19796 == 3;
                                            float3 _19804;
                                            if (_6160)
                                            {
                                                _19804 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19804 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19796 == 4));
                                            }
                                            _19808 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6160));
                                            _19803 = _19804;
                                        }
                                        _19807 = _19808;
                                        _19802 = _19803;
                                    }
                                    _19806 = _19807;
                                    _19801 = _19802;
                                }
                                float2 _5930 = float2(0.5) / _5861;
                                float2 _5933 = _5868 + _5930;
                                float2 _5939 = (_5868 + float2(0.03125)) - _5930;
                                float _5946 = _5664 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                int _19811;
                                if (_5946 > 0.300000011920928955078125)
                                {
                                    _19811 = 1;
                                }
                                else
                                {
                                    _19811 = (_5946 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5959 = max(1, (_354._m18 / _19811));
                                float _19813;
                                _19813 = 0.0;
                                float _6033;
                                for (int _19812 = 0; _19812 < _5959; _19813 = _6033, _19812++)
                                {
                                    float3 _6005 = _5912 + (((_19801 * ((_5019 * _2498[_19812].x) - (_5017 * _2498[_19812].y))) - (_19806 * ((_5017 * _2498[_19812].x) + (_5019 * _2498[_19812].y)))) * _5890);
                                    float3 _6177 = abs(_6005);
                                    float _6179 = _6177.x;
                                    float _6181 = _6177.y;
                                    bool _6182 = _6179 >= _6181;
                                    bool _6190;
                                    if (_6182)
                                    {
                                        _6190 = _6179 >= _6177.z;
                                    }
                                    else
                                    {
                                        _6190 = _6182;
                                    }
                                    float _19814;
                                    float _19819;
                                    float _19824;
                                    int _19829;
                                    if (_6190)
                                    {
                                        bool _6196 = _6005.x > 0.0;
                                        float _19815;
                                        if (_6196)
                                        {
                                            _19815 = -_6005.z;
                                        }
                                        else
                                        {
                                            _19815 = _6005.z;
                                        }
                                        _19829 = _6196 ? 0 : 1;
                                        _19824 = _6179;
                                        _19819 = -_6005.y;
                                        _19814 = _19815;
                                    }
                                    else
                                    {
                                        bool _6216 = _6181 >= _6179;
                                        bool _6224;
                                        if (_6216)
                                        {
                                            _6224 = _6181 >= _6177.z;
                                        }
                                        else
                                        {
                                            _6224 = _6216;
                                        }
                                        float _19816;
                                        float _19821;
                                        float _19826;
                                        int _19831;
                                        if (_6224)
                                        {
                                            bool _6230 = _6005.y > 0.0;
                                            float _19822;
                                            if (_6230)
                                            {
                                                _19822 = _6005.z;
                                            }
                                            else
                                            {
                                                _19822 = -_6005.z;
                                            }
                                            _19831 = _6230 ? 2 : 3;
                                            _19826 = _6181;
                                            _19821 = _19822;
                                            _19816 = _6005.x;
                                        }
                                        else
                                        {
                                            bool _6248 = _6005.z > 0.0;
                                            float _19818;
                                            if (_6248)
                                            {
                                                _19818 = _6005.x;
                                            }
                                            else
                                            {
                                                _19818 = -_6005.x;
                                            }
                                            _19831 = _6248 ? 4 : 5;
                                            _19826 = _6177.z;
                                            _19821 = -_6005.y;
                                            _19816 = _19818;
                                        }
                                        _19829 = _19831;
                                        _19824 = _19826;
                                        _19819 = _19821;
                                        _19814 = _19816;
                                    }
                                    float2 _6273 = (float2(_19814, _19819) / float2(2.0 * _19824)) + float2(0.5);
                                    _6273.y = 1.0 - _6273.y;
                                    float3 _6029 = float3(fast::clamp(_5868 + (_6273 * float2(0.03125)), _5933, _5939), _5918);
                                    float _19834;
                                    do
                                    {
                                        if (_19829 == 0)
                                        {
                                            _19834 = _2231.sample_compare(_2231Smplr, _6029.xy, _5918);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19829 == 1)
                                            {
                                                _19834 = _2242.sample_compare(_2242Smplr, _6029.xy, _5918);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19829 == 2)
                                                {
                                                    _19834 = _2253.sample_compare(_2253Smplr, _6029.xy, _5918);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19829 == 3)
                                                    {
                                                        _19834 = _2264.sample_compare(_2264Smplr, _6029.xy, _5918);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19829 == 4)
                                                        {
                                                            _19834 = _2275.sample_compare(_2275Smplr, _6029.xy, _5918);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19834 = _2282.sample_compare(_2282Smplr, _6029.xy, _5918);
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
                                    _6033 = _19813 + _19834;
                                }
                                _19851 = _19813 / float(_5959);
                                break;
                            } while(false);
                            if (_19851 <= 0.0)
                            {
                                _19978 = _19260;
                                _19977 = _19257;
                                break;
                            }
                            bool _5726 = !_5689;
                            bool _5732;
                            if (_5726)
                            {
                                _5732 = _354._m19 != 0;
                            }
                            else
                            {
                                _5732 = _5726;
                            }
                            float _19964;
                            if (_5732)
                            {
                                float _19931;
                                do
                                {
                                    float3 _6367 = fast::normalize(float3(dot(_5678, _3971._m4), dot(_5678, _3971._m5), dot(_5678, _3971._m3)));
                                    float2 _6380 = ((_6367.xy / float2(fast::max(_6367.z, 0.100000001490116119384765625))) * _4626) * _4626;
                                    float _6386 = length(_6380) / exp2(_3988.y);
                                    float _6488 = fast::clamp((_6386 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6488 <= 0.0)
                                    {
                                        _19931 = 1.0;
                                        break;
                                    }
                                    float3 _6495 = float3(_18068, 1.0);
                                    float4 _6497 = _1031.sample(_1031Smplr, _6495.xy, uint(rint(_6495.z)), level(_3988.y));
                                    float _6498 = _6497.w;
                                    float _6399 = 1.0 - _6498;
                                    float _6402 = _6488 * _6399;
                                    float _6419 = fast::clamp(ceil(((_6386 * _6402) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _6436 = float3((_6380 * _6402) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _6399) / float3(_6419);
                                    float _19926;
                                    float3 _19929;
                                    _19929 = float3(_18068, _6498);
                                    _19926 = 0.0;
                                    int _19925 = 0;
                                    for (;;)
                                    {
                                        bool _6448 = _19925 < int(_6419);
                                        bool _6454;
                                        if (_6448)
                                        {
                                            _6454 = (_19926 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6454 = _6448;
                                        }
                                        if (_6454)
                                        {
                                            float3 _6458 = _19929 + _6436;
                                            float3 _6505 = float3(_6458.xy, 1.0);
                                            _19929 = _6458;
                                            _19926 = fast::max(_19926, _1031.sample(_1031Smplr, _6505.xy, uint(rint(_6505.z)), level(_3988.y)).w - _6458.z);
                                            _19925++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19931 = fast::clamp(1.0 - (_19926 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5739 = _19851 * _19931;
                                if (_5739 <= 0.0)
                                {
                                    _19978 = _19260;
                                    _19977 = _19257;
                                    break;
                                }
                                _19964 = _5739;
                            }
                            else
                            {
                                _19964 = _19851;
                            }
                            _19978 = _19260 + ((_5798 * _19793) * _19964);
                            _19977 = _19257 + (((_5798 * _19964) * _17409.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5678 + _3976), _19241)), _19240.w));
                            break;
                        } while(false);
                    }
                    _19259 = _19260;
                    _19256 = _19257;
                }
                else
                {
                    _19259 = float3(0.0);
                    _19256 = float3(0.0);
                }
                float3 _19255;
                float3 _19258;
                _19258 = _19259;
                _19255 = _19256;
                spvUnsafeArray<uint4, 4> _5326;
                float3 _20198;
                float3 _20199;
                for (int _19246 = 0; _19246 < _3083._m0; _19258 = _20199, _19255 = _20198, _19246++)
                {
                    _5326[0] = _3090._m1[0u];
                    _5326[1] = _3090._m1[1u];
                    _5326[2] = _3090._m1[2u];
                    _5326[3] = _3090._m1[3u];
                    if ((_5326[_19246 >> 7][(_19246 >> 5) & 3] & (1u << uint(_19246 & 31))) != 0u)
                    {
                        float3 _19760;
                        float3 _19761;
                        do
                        {
                            float3 _6581 = _3083._m1[_19246]._m0.xyz - _3971._m0;
                            float _6590 = fast::clamp(1.0 - (length(_6581) / _3083._m1[_19246]._m0.w), 0.0, 1.0);
                            if (_6590 <= 0.0)
                            {
                                _19761 = _19258;
                                _19760 = _19255;
                                break;
                            }
                            float3 _6604 = fast::normalize(_354._m2 * float4(_6581, 0.0)).xyz;
                            bool _6615 = _1055._m14 != 0;
                            float _6619 = dot(_6604, _19241);
                            float _19576;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _6615)
                            {
                                _19576 = abs(_6619);
                            }
                            else
                            {
                                _19576 = fast::max(0.0, _6619);
                            }
                            if ((_6590 * _19576) <= 0.0)
                            {
                                _19761 = _19258;
                                _19760 = _19255;
                                break;
                            }
                            float3 _6711 = (_3083._m1[_19246]._m1.xyz * _3083._m1[_19246]._m1.w) * _354._m13;
                            float3 _6724 = powr(fast::max(mix(float3(dot(_6711, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6711, float3(_354._m14)) * _6590, float3(0.0)), float3(2.2000000476837158203125));
                            float _19634;
                            do
                            {
                                if (_3083._m1[_19246]._m2.x < 0.0)
                                {
                                    _19634 = 1.0;
                                    break;
                                }
                                float2 _6787 = float2(int2(_2231.get_width(), _2231.get_height()));
                                float2 _6794 = _3083._m1[_19246]._m2 / _6787;
                                float3 _6804 = _3971._m0 - _3083._m1[_19246]._m0.xyz;
                                float _6816 = ((_3083._m1[_19246]._m0.w * 3.0) * (length(_6804) / _3083._m1[_19246]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6838 = (_3971._m0 + ((_3971._m1 * _6816) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_6804)), 0.0)))) - _3083._m1[_19246]._m0.xyz;
                                float _6844 = length(_6838) / _3083._m1[_19246]._m0.w;
                                float3 _6975 = abs(_6838);
                                float _6977 = _6975.x;
                                float _6979 = _6975.y;
                                bool _6980 = _6977 >= _6979;
                                bool _6988;
                                if (_6980)
                                {
                                    _6988 = _6977 >= _6975.z;
                                }
                                else
                                {
                                    _6988 = _6980;
                                }
                                int _19579;
                                if (_6988)
                                {
                                    _19579 = (_6838.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7014 = _6979 >= _6977;
                                    bool _7022;
                                    if (_7014)
                                    {
                                        _7022 = _6979 >= _6975.z;
                                    }
                                    else
                                    {
                                        _7022 = _7014;
                                    }
                                    int _19581;
                                    if (_7022)
                                    {
                                        _19581 = (_6838.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19581 = (_6838.z > 0.0) ? 4 : 5;
                                    }
                                    _19579 = _19581;
                                }
                                float3 _19584;
                                float3 _19589;
                                if (_19579 == 0)
                                {
                                    _19589 = float3(0.0, -1.0, 0.0);
                                    _19584 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19585;
                                    float3 _19590;
                                    if (_19579 == 1)
                                    {
                                        _19590 = float3(0.0, -1.0, 0.0);
                                        _19585 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19586;
                                        float3 _19591;
                                        if (_19579 == 2)
                                        {
                                            _19591 = float3(0.0, 0.0, 1.0);
                                            _19586 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7086 = _19579 == 3;
                                            float3 _19587;
                                            if (_7086)
                                            {
                                                _19587 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19587 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19579 == 4));
                                            }
                                            _19591 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7086));
                                            _19586 = _19587;
                                        }
                                        _19590 = _19591;
                                        _19585 = _19586;
                                    }
                                    _19589 = _19590;
                                    _19584 = _19585;
                                }
                                float2 _6856 = float2(0.5) / _6787;
                                float2 _6859 = _6794 + _6856;
                                float2 _6865 = (_6794 + float2(0.03125)) - _6856;
                                float _6872 = _6590 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                int _19594;
                                if (_6872 > 0.300000011920928955078125)
                                {
                                    _19594 = 1;
                                }
                                else
                                {
                                    _19594 = (_6872 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6885 = max(1, (_354._m18 / _19594));
                                float _19596;
                                _19596 = 0.0;
                                float _6959;
                                for (int _19595 = 0; _19595 < _6885; _19596 = _6959, _19595++)
                                {
                                    float3 _6931 = _6838 + (((_19584 * ((_5019 * _2498[_19595].x) - (_5017 * _2498[_19595].y))) - (_19589 * ((_5017 * _2498[_19595].x) + (_5019 * _2498[_19595].y)))) * _6816);
                                    float3 _7103 = abs(_6931);
                                    float _7105 = _7103.x;
                                    float _7107 = _7103.y;
                                    bool _7108 = _7105 >= _7107;
                                    bool _7116;
                                    if (_7108)
                                    {
                                        _7116 = _7105 >= _7103.z;
                                    }
                                    else
                                    {
                                        _7116 = _7108;
                                    }
                                    float _19597;
                                    float _19602;
                                    float _19607;
                                    int _19612;
                                    if (_7116)
                                    {
                                        bool _7122 = _6931.x > 0.0;
                                        float _19598;
                                        if (_7122)
                                        {
                                            _19598 = -_6931.z;
                                        }
                                        else
                                        {
                                            _19598 = _6931.z;
                                        }
                                        _19612 = _7122 ? 0 : 1;
                                        _19607 = _7105;
                                        _19602 = -_6931.y;
                                        _19597 = _19598;
                                    }
                                    else
                                    {
                                        bool _7142 = _7107 >= _7105;
                                        bool _7150;
                                        if (_7142)
                                        {
                                            _7150 = _7107 >= _7103.z;
                                        }
                                        else
                                        {
                                            _7150 = _7142;
                                        }
                                        float _19599;
                                        float _19604;
                                        float _19609;
                                        int _19614;
                                        if (_7150)
                                        {
                                            bool _7156 = _6931.y > 0.0;
                                            float _19605;
                                            if (_7156)
                                            {
                                                _19605 = _6931.z;
                                            }
                                            else
                                            {
                                                _19605 = -_6931.z;
                                            }
                                            _19614 = _7156 ? 2 : 3;
                                            _19609 = _7107;
                                            _19604 = _19605;
                                            _19599 = _6931.x;
                                        }
                                        else
                                        {
                                            bool _7174 = _6931.z > 0.0;
                                            float _19601;
                                            if (_7174)
                                            {
                                                _19601 = _6931.x;
                                            }
                                            else
                                            {
                                                _19601 = -_6931.x;
                                            }
                                            _19614 = _7174 ? 4 : 5;
                                            _19609 = _7103.z;
                                            _19604 = -_6931.y;
                                            _19599 = _19601;
                                        }
                                        _19612 = _19614;
                                        _19607 = _19609;
                                        _19602 = _19604;
                                        _19597 = _19599;
                                    }
                                    float2 _7199 = (float2(_19597, _19602) / float2(2.0 * _19607)) + float2(0.5);
                                    _7199.y = 1.0 - _7199.y;
                                    float3 _6955 = float3(fast::clamp(_6794 + (_7199 * float2(0.03125)), _6859, _6865), _6844);
                                    float _19617;
                                    do
                                    {
                                        if (_19612 == 0)
                                        {
                                            _19617 = _2231.sample_compare(_2231Smplr, _6955.xy, _6844);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19612 == 1)
                                            {
                                                _19617 = _2242.sample_compare(_2242Smplr, _6955.xy, _6844);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19612 == 2)
                                                {
                                                    _19617 = _2253.sample_compare(_2253Smplr, _6955.xy, _6844);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19612 == 3)
                                                    {
                                                        _19617 = _2264.sample_compare(_2264Smplr, _6955.xy, _6844);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19612 == 4)
                                                        {
                                                            _19617 = _2275.sample_compare(_2275Smplr, _6955.xy, _6844);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19617 = _2282.sample_compare(_2282Smplr, _6955.xy, _6844);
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
                                    _6959 = _19596 + _19617;
                                }
                                _19634 = _19596 / float(_6885);
                                break;
                            } while(false);
                            if (_19634 <= 0.0)
                            {
                                _19761 = _19258;
                                _19760 = _19255;
                                break;
                            }
                            bool _6652 = !_6615;
                            bool _6658;
                            if (_6652)
                            {
                                _6658 = _354._m19 != 0;
                            }
                            else
                            {
                                _6658 = _6652;
                            }
                            float _19747;
                            if (_6658)
                            {
                                float _19714;
                                do
                                {
                                    float3 _7293 = fast::normalize(float3(dot(_6604, _3971._m4), dot(_6604, _3971._m5), dot(_6604, _3971._m3)));
                                    float2 _7306 = ((_7293.xy / float2(fast::max(_7293.z, 0.100000001490116119384765625))) * _4626) * _4626;
                                    float _7312 = length(_7306) / exp2(_3988.y);
                                    float _7414 = fast::clamp((_7312 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7414 <= 0.0)
                                    {
                                        _19714 = 1.0;
                                        break;
                                    }
                                    float3 _7421 = float3(_18068, 1.0);
                                    float4 _7423 = _1031.sample(_1031Smplr, _7421.xy, uint(rint(_7421.z)), level(_3988.y));
                                    float _7424 = _7423.w;
                                    float _7325 = 1.0 - _7424;
                                    float _7328 = _7414 * _7325;
                                    float _7345 = fast::clamp(ceil(((_7312 * _7328) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _7362 = float3((_7306 * _7328) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _7325) / float3(_7345);
                                    float _19709;
                                    float3 _19712;
                                    _19712 = float3(_18068, _7424);
                                    _19709 = 0.0;
                                    int _19708 = 0;
                                    for (;;)
                                    {
                                        bool _7374 = _19708 < int(_7345);
                                        bool _7380;
                                        if (_7374)
                                        {
                                            _7380 = (_19709 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7380 = _7374;
                                        }
                                        if (_7380)
                                        {
                                            float3 _7384 = _19712 + _7362;
                                            float3 _7431 = float3(_7384.xy, 1.0);
                                            _19712 = _7384;
                                            _19709 = fast::max(_19709, _1031.sample(_1031Smplr, _7431.xy, uint(rint(_7431.z)), level(_3988.y)).w - _7384.z);
                                            _19708++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19714 = fast::clamp(1.0 - (_19709 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6665 = _19634 * _19714;
                                if (_6665 <= 0.0)
                                {
                                    _19761 = _19258;
                                    _19760 = _19255;
                                    break;
                                }
                                _19747 = _6665;
                            }
                            else
                            {
                                _19747 = _19634;
                            }
                            _19761 = _19258 + ((_6724 * _19576) * _19747);
                            _19760 = _19255 + (((_6724 * _19747) * _17409.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6604 + _3976), _19241)), _19240.w));
                            break;
                        } while(false);
                        _20199 = _19761;
                        _20198 = _19760;
                    }
                    else
                    {
                        _20199 = _19258;
                        _20198 = _19255;
                    }
                }
                float3 _19309;
                do
                {
                    float4 _7554 = _1481.sample(_1481Smplr, _3971._m7);
                    float3 _7562 = ((_7554.xyz * 2.0) - float3(1.0)) * _354._m15;
                    float _7480 = length(_7562);
                    if (_7480 == 0.0)
                    {
                        _19309 = _19258;
                        break;
                    }
                    float _7506 = _7480 * ((dot(_3971._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _7562)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7506 == 0.0)
                    {
                        _19309 = _19258;
                        break;
                    }
                    float3 _7522 = (_3971._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                    float3 _7577 = floor(_7522);
                    float3 _7580 = _7522 - _7577;
                    float3 _7588 = (_7580 * _7580) * (float3(3.0) - (_7580 * 2.0));
                    float3 _7662 = fract(_7577 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7671 = _7662 + float3(dot(_7662, _7662.yxz + float3(19.1900005340576171875)));
                    float _7673 = _7671.x;
                    float _7675 = _7671.y;
                    float _7678 = _7671.z;
                    float3 _7705 = fract((_7577 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7714 = _7705 + float3(dot(_7705, _7705.yxz + float3(19.1900005340576171875)));
                    float _7716 = _7714.x;
                    float _7718 = _7714.y;
                    float _7721 = _7714.z;
                    float _7602 = _7588.x;
                    float3 _7748 = fract((_7577 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7757 = _7748 + float3(dot(_7748, _7748.yxz + float3(19.1900005340576171875)));
                    float _7759 = _7757.x;
                    float _7761 = _7757.y;
                    float _7764 = _7757.z;
                    float3 _7791 = fract((_7577 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7800 = _7791 + float3(dot(_7791, _7791.yxz + float3(19.1900005340576171875)));
                    float _7802 = _7800.x;
                    float _7804 = _7800.y;
                    float _7807 = _7800.z;
                    float _7620 = _7588.z;
                    float3 _7834 = fract((_7577 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7843 = _7834 + float3(dot(_7834, _7834.yxz + float3(19.1900005340576171875)));
                    float _7845 = _7843.x;
                    float _7847 = _7843.y;
                    float _7850 = _7843.z;
                    float3 _7877 = fract((_7577 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7886 = _7877 + float3(dot(_7877, _7877.yxz + float3(19.1900005340576171875)));
                    float _7888 = _7886.x;
                    float _7890 = _7886.y;
                    float _7893 = _7886.z;
                    float3 _7920 = fract((_7577 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7929 = _7920 + float3(dot(_7920, _7920.yxz + float3(19.1900005340576171875)));
                    float _7931 = _7929.x;
                    float _7933 = _7929.y;
                    float _7936 = _7929.z;
                    float3 _7963 = fract((_7577 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7972 = _7963 + float3(dot(_7963, _7963.yxz + float3(19.1900005340576171875)));
                    float _7974 = _7972.x;
                    float _7976 = _7972.y;
                    float _7979 = _7972.z;
                    float _7657 = mix(mix(mix(dot(_7580, float3(-1.0) + (fract(float3((_7673 + _7675) * _7678, (_7673 + _7678) * _7675, (_7675 + _7678) * _7673)) * 2.0)), dot(_7580 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7716 + _7718) * _7721, (_7716 + _7721) * _7718, (_7718 + _7721) * _7716)) * 2.0)), _7602), mix(dot(_7580 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7759 + _7761) * _7764, (_7759 + _7764) * _7761, (_7761 + _7764) * _7759)) * 2.0)), dot(_7580 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7802 + _7804) * _7807, (_7802 + _7807) * _7804, (_7804 + _7807) * _7802)) * 2.0)), _7602), _7620), mix(mix(dot(_7580 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7845 + _7847) * _7850, (_7845 + _7850) * _7847, (_7847 + _7850) * _7845)) * 2.0)), dot(_7580 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7888 + _7890) * _7893, (_7888 + _7893) * _7890, (_7890 + _7893) * _7888)) * 2.0)), _7602), mix(dot(_7580 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7931 + _7933) * _7936, (_7931 + _7936) * _7933, (_7933 + _7936) * _7931)) * 2.0)), dot(_7580 - float3(1.0), float3(-1.0) + (fract(float3((_7974 + _7976) * _7979, (_7974 + _7979) * _7976, (_7976 + _7979) * _7974)) * 2.0)), _7602), _7620), _7588.y);
                    _19309 = _19258 + fast::max(float3(0.0), ((_5482 + _19258) * _7506) * fast::clamp(powr(1.019999980926513671875 - abs(_7657), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8029 = (_1055._m7 & 112) != int(0u);
                bool _8033 = (_1055._m7 & 8) != int(0u);
                bool _8036 = _1055._m14 != 0;
                float _8174 = 1.0 - fast::clamp(_5003 * 0.001953125, 0.0, 1.0);
                float3 _19311;
                float3 _19312;
                _19312 = _19309;
                _19311 = _19255;
                float3 _20212;
                float3 _20213;
                float _20368;
                float _19450;
                for (int _19310 = 0; _19310 < _354._m27; _19450 = _20368, _19312 = _20213, _19311 = _20212, _19310++)
                {
                    float3 _8058 = fast::normalize(_354._m2 * float4(_354._m29[_19310]._m0.xyz, 0.0)).xyz;
                    float _8062 = dot(_8058, _19241);
                    float _19418;
                    if ((_8029 || _8033) || _8036)
                    {
                        _19418 = abs(_8062);
                    }
                    else
                    {
                        _19418 = fast::max(0.0, _8062);
                    }
                    if (_19418 <= 0.0)
                    {
                        _20368 = _19450;
                        _20213 = _19312;
                        _20212 = _19311;
                        continue;
                    }
                    float _19468;
                    if (_354._m29[_19310]._m5 > 0.0)
                    {
                        float _8218 = mix(1.0, _1673.sample(_1673Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19310]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        if (_8218 <= 0.0)
                        {
                            _20368 = _19450;
                            _20213 = _19312;
                            _20212 = _19311;
                            continue;
                        }
                        _19468 = _8218;
                    }
                    else
                    {
                        _19468 = 1.0;
                    }
                    float _19445;
                    do
                    {
                        if (_354._m29[_19310]._m3 == 0)
                        {
                            _19445 = 1.0;
                            break;
                        }
                        float2 _8270 = float2(1.0) / float2(int3(_1789.get_width(), _1789.get_height(), _1789.get_array_size()).xy);
                        bool _19437;
                        float _19446;
                        int _19421 = 0;
                        for (;;)
                        {
                            if (_19421 < _354._m29[_19310]._m3)
                            {
                                int _8353 = _19421 / 4;
                                int _8355 = spvSMod(_19421, 4);
                                float4 _8371 = _354._m29[_19310]._m7[_19421] * float4(_3971._m0 + (_5428 * _354._m29[_19310]._m2[_8353][_8355]), 1.0);
                                float _8374 = _8371.x * 0.5;
                                float _8375 = _8374 + 0.5;
                                float _8378 = _8371.y * 0.5;
                                float _8379 = 0.5 - _8378;
                                float _8381 = _8371.z;
                                float3 _8382 = float3(_8375, _8379, _8381);
                                float _8398 = _8270.x * 2.0;
                                float _8399 = fast::min(fast::min(_8375, _8379), fast::min(0.5 - _8374, _8378 + 0.5)) - _8398;
                                if ((isunordered(_8399, 0.0) || _8399 < 0.0))
                                {
                                    _19421++;
                                    continue;
                                }
                                float _8447 = float(_354._m29[_19310]._m4 + _19421);
                                int _19422;
                                float _19423;
                                _19423 = 0.0;
                                _19422 = -1;
                                float _19444;
                                for (; _19422 <= 1; _19423 = _19444, _19422++)
                                {
                                    _19444 = _19423;
                                    for (int _19442 = -1; _19442 <= 1; )
                                    {
                                        float4 _8474 = float4(_8382.xy + (float2(float(_19422), float(_19442)) * _8270), _8447, _8381);
                                        _19444 += _1789.sample_compare(_1789Smplr, _8474.xy, uint(rint(_8474.z)), _8381);
                                        _19442++;
                                        continue;
                                    }
                                }
                                float _8488 = _19423 * 0.111111111938953399658203125;
                                int _8419 = _19421 + 1;
                                bool _8425 = _354._m29[_19310]._m6 > 0.0;
                                float _19424;
                                if ((_8419 == _354._m29[_19310]._m3) && _8425)
                                {
                                    _19424 = mix(1.0, _8488, fast::clamp(_8399 / _354._m29[_19310]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19424 = _8488;
                                }
                                float _8295 = _8399 * 10.0;
                                bool _8297 = _8295 < 1.0;
                                bool _8304;
                                if (_8297)
                                {
                                    _8304 = _8419 < _354._m29[_19310]._m3;
                                }
                                else
                                {
                                    _8304 = _8297;
                                }
                                float _19434;
                                if (_8304)
                                {
                                    float4 _8513 = _354._m29[_19310]._m7[_8419] * float4(_3971._m0 + (_5428 * _354._m29[_19310]._m2[_8419 / 4][spvSMod(_8419, 4)]), 1.0);
                                    float _8516 = _8513.x * 0.5;
                                    float _8517 = _8516 + 0.5;
                                    float _8520 = _8513.y * 0.5;
                                    float _8521 = 0.5 - _8520;
                                    float _8523 = _8513.z;
                                    float3 _8524 = float3(_8517, _8521, _8523);
                                    float _8541 = fast::min(fast::min(_8517, _8521), fast::min(0.5 - _8516, _8520 + 0.5)) - _8398;
                                    float _19435;
                                    if (_8541 >= 0.0)
                                    {
                                        float _8589 = float(_354._m29[_19310]._m4 + _8419);
                                        int _19429;
                                        float _19430;
                                        _19430 = 0.0;
                                        _19429 = -1;
                                        float _19441;
                                        for (; _19429 <= 1; _19430 = _19441, _19429++)
                                        {
                                            _19441 = _19430;
                                            for (int _19439 = -1; _19439 <= 1; )
                                            {
                                                float4 _8616 = float4(_8524.xy + (float2(float(_19429), float(_19439)) * _8270), _8589, _8523);
                                                _19441 += _1789.sample_compare(_1789Smplr, _8616.xy, uint(rint(_8616.z)), _8523);
                                                _19439++;
                                                continue;
                                            }
                                        }
                                        float _8630 = _19430 * 0.111111111938953399658203125;
                                        float _19431;
                                        if (((_19421 + 2) == _354._m29[_19310]._m3) && _8425)
                                        {
                                            _19431 = mix(1.0, _8630, fast::clamp(_8541 / _354._m29[_19310]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19431 = _8630;
                                        }
                                        _19435 = mix(_19431, _19424, _8295);
                                    }
                                    else
                                    {
                                        float _19436;
                                        if (_8425)
                                        {
                                            _19436 = mix(1.0, _19424, _8295);
                                        }
                                        else
                                        {
                                            _19436 = _19424;
                                        }
                                        _19435 = _19436;
                                    }
                                    _19434 = _19435;
                                }
                                else
                                {
                                    _19434 = _19424;
                                }
                                _19446 = _19434;
                                _19437 = true;
                                break;
                            }
                            else
                            {
                                _19446 = _19450;
                                _19437 = false;
                                break;
                            }
                        }
                        if (_19437)
                        {
                            _19445 = _19446;
                            break;
                        }
                        _19445 = 1.0;
                        break;
                    } while(false);
                    float _8104 = _19468 * _19445;
                    if (_8104 <= 0.0)
                    {
                        _20368 = _19445;
                        _20213 = _19312;
                        _20212 = _19311;
                        continue;
                    }
                    bool _8110 = !_8036;
                    bool _8116;
                    if (_8110)
                    {
                        _8116 = _354._m19 != 0;
                    }
                    else
                    {
                        _8116 = _8110;
                    }
                    bool _8122;
                    if (_8116)
                    {
                        _8122 = _4626 != 0.0;
                    }
                    else
                    {
                        _8122 = _8116;
                    }
                    float _19566;
                    if (_8122 && (_8174 > 0.0))
                    {
                        float _19521;
                        do
                        {
                            float3 _8668 = fast::normalize(float3(dot(_8058, _3971._m4), dot(_8058, _3971._m5), dot(_8058, _3971._m3)));
                            float2 _8681 = ((_8668.xy / float2(fast::max(_8668.z, 0.100000001490116119384765625))) * _4626) * _4626;
                            float _8687 = length(_8681) / exp2(_3988.y);
                            float _8789 = fast::clamp((_8687 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8789 <= 0.0)
                            {
                                _19521 = 1.0;
                                break;
                            }
                            float3 _8796 = float3(_18068, 1.0);
                            float4 _8798 = _1031.sample(_1031Smplr, _8796.xy, uint(rint(_8796.z)), level(_3988.y));
                            float _8799 = _8798.w;
                            float _8700 = 1.0 - _8799;
                            float _8703 = _8789 * _8700;
                            float _8720 = fast::clamp(ceil(((_8687 * _8703) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                            float3 _8737 = float3((_8681 * _8703) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _8700) / float3(_8720);
                            float _19516;
                            float3 _19519;
                            _19519 = float3(_18068, _8799);
                            _19516 = 0.0;
                            int _19515 = 0;
                            for (;;)
                            {
                                bool _8749 = _19515 < int(_8720);
                                bool _8755;
                                if (_8749)
                                {
                                    _8755 = (_19516 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8755 = _8749;
                                }
                                if (_8755)
                                {
                                    float3 _8759 = _19519 + _8737;
                                    float3 _8806 = float3(_8759.xy, 1.0);
                                    _19519 = _8759;
                                    _19516 = fast::max(_19516, _1031.sample(_1031Smplr, _8806.xy, uint(rint(_8806.z)), level(_3988.y)).w - _8759.z);
                                    _19515++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19521 = fast::clamp(1.0 - (_19516 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8134 = _8104 * mix(1.0, _19521, _8174);
                        if (_8134 <= 0.0)
                        {
                            _20368 = _19445;
                            _20213 = _19312;
                            _20212 = _19311;
                            continue;
                        }
                        _19566 = _8134;
                    }
                    else
                    {
                        _19566 = _8104;
                    }
                    float3 _8829 = (_354._m29[_19310]._m1.xyz * _354._m29[_19310]._m1.w) * _354._m13;
                    float3 _8842 = powr(fast::max(mix(float3(dot(_8829, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8829, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _20368 = _19445;
                    _20213 = _19312 + ((_8842 * _19418) * _19566);
                    _20212 = _19311 + (((_8842 * _19566) * _17409.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8058 + _3976), _19241)), _19240.w));
                }
                _19338 = _19241;
                _19334 = _17409;
                _19319 = _19311;
                _19314 = _19312;
                _19313 = _5482;
            }
            else
            {
                _19338 = _18020;
                _19334 = _18030;
                _19319 = float3(0.0);
                _19314 = float3(0.0);
                _19313 = float3(0.0);
            }
            float3 _19328;
            float3 _19329;
            float3 _19330;
            if (_5005 > 0.0)
            {
                float3 _5043 = float3(_5005);
                bool _8894;
                if (_3910)
                {
                    _8894 = (_1055._m7 & 120) == 0;
                }
                else
                {
                    _8894 = _3910;
                }
                float3 _8897 = fast::normalize(_3971._m1);
                float3 _19316;
                _19316 = float3(0.0);
                float3 _20214;
                for (int _19315 = 0; _19315 < _354._m27; _19316 = _20214, _19315++)
                {
                    float _8910 = dot(_354._m29[_19315]._m0.xyz, _8897);
                    float _19396;
                    if (_8894)
                    {
                        _19396 = fast::max(0.0, _8910);
                    }
                    else
                    {
                        _19396 = abs(_8910);
                    }
                    if (_19396 <= 0.0)
                    {
                        _20214 = _19316;
                        continue;
                    }
                    float _19398;
                    if (_354._m29[_19315]._m5 > 0.0)
                    {
                        _19398 = mix(1.0, _1673.sample(_1673Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19315]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19398 = 1.0;
                    }
                    float _19411;
                    if (_19398 > 0.0)
                    {
                        float _19401;
                        do
                        {
                            int _9026 = _354._m29[_19315]._m3 - 1;
                            if (_9026 < 0)
                            {
                                _19401 = 1.0;
                                break;
                            }
                            float4 _9107 = _354._m29[_19315]._m7[_9026] * float4(_3971._m0 + (_8897 * _354._m29[_19315]._m2[_9026 / 4][spvSMod(_9026, 4)]), 1.0);
                            float _9110 = _9107.x * 0.5;
                            float _9111 = _9110 + 0.5;
                            float _9114 = _9107.y * 0.5;
                            float _9115 = 0.5 - _9114;
                            float _9117 = _9107.z;
                            float _9135 = fast::min(fast::min(_9111, _9115), fast::min(0.5 - _9110, _9114 + 0.5)) - ((float2(1.0) / float2(int3(_1789.get_width(), _1789.get_height(), _1789.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9135, 0.0) || _9135 < 0.0))
                            {
                                _19401 = 1.0;
                                break;
                            }
                            float4 _9062 = float4(_9111, _9115, float(_354._m29[_19315]._m4 + _9026), _9117);
                            float _9064 = _1789.sample_compare(_1789Smplr, _9062.xy, uint(rint(_9062.z)), _9117);
                            float _19400;
                            if (_354._m29[_19315]._m6 > 0.0)
                            {
                                _19400 = mix(1.0, _9064, fast::clamp(_9135 / _354._m29[_19315]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19400 = _9064;
                            }
                            _19401 = _19400;
                            break;
                        } while(false);
                        _19411 = _19398 * _19401;
                    }
                    else
                    {
                        _19411 = _19398;
                    }
                    float3 _9157 = (_354._m29[_19315]._m1.xyz * _354._m29[_19315]._m1.w) * _354._m13;
                    _20214 = _19316 + ((powr(fast::max(mix(float3(dot(_9157, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9157, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19396) * _19411);
                }
                _19330 = mix(_19313, _3971._m9, _5043);
                _19329 = mix(_19314, _3971._m10 + _19316, _5043);
                _19328 = _19319 * (1.0 - _5005);
            }
            else
            {
                _19330 = _19313;
                _19329 = _19314;
                _19328 = _19319;
            }
            float4 _4046 = out.m_3905;
            float3 _9191 = powr(fast::max((powr(fast::max(_4046.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19330 + _19329)) + _19328, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3905.x = _9191.x;
            out.m_3905.y = _9191.y;
            out.m_3905.z = _9191.z;
            if ((_1055._m7 & 65536) != int(0u))
            {
                float4 _9196 = _1496.sample(_1496Smplr, _3971._m7);
                float3 _19381;
                do
                {
                    float _9228 = 1.0 - _5005;
                    if (_9228 <= 0.0)
                    {
                        _19381 = out.m_3905.xyz;
                        break;
                    }
                    float3 _9239 = float3(_18068, 2.0);
                    float4 _9240 = _1031.sample(_1031Smplr, _9239.xy, uint(rint(_9239.z)));
                    float3x3 _9253 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz));
                    float3 _9260 = _9253 * reflect(-_3976, _19338);
                    float _9342 = _9260.z;
                    float _9368 = fast::max(dot(_9260, _354._m31.xyz), 0.0);
                    float _9372 = 1.0 - abs(_9342);
                    float _19378;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _19378 = 0.0;
                            break;
                        }
                        float3 _9427 = fast::normalize(_9260);
                        float _9429 = _9427.z;
                        float _19377;
                        if (_9429 > 0.0)
                        {
                            float3 _9493 = -(_9253 * _354._m2[3].xyz);
                            float _9433 = _9493.z;
                            _19377 = fast::clamp((fast::max(_354._m35 - _9433, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9433, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9429 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19377 = 1.0;
                        }
                        _19378 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _9429))) * mix(_19377, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _19380;
                    _19380 = float3(0.0);
                    for (int _19379 = 0; _19379 < _354._m27; )
                    {
                        float3 _9557 = (_354._m29[_19379]._m1.xyz * _354._m29[_19379]._m1.w) * _354._m13;
                        _19380 += (powr(fast::max(mix(float3(dot(_9557, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9557, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19379]._m0.z, 0.0));
                        _19379++;
                        continue;
                    }
                    float3 _9277 = mix(_19380 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_926.sample(_926Smplr, float3(-_9260.x, _9260.y, _9342), level(fast::clamp(7.0 - log2(_19334.w + 1.0), 0.0, 6.0))).xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9368 * _9368) * _9368) * _9368) * _9372) * _9372) + (0.5 * powr(_9368, 64.0)))), _354._m6.xyz, float3(fast::max(_19378, _354._m6.w * _354._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9342)));
                    float _9290 = 1.0 - fast::clamp(dot(_19338, _3976), 0.0, 1.0);
                    float _9293 = _9290 * _9290;
                    float3 _9298 = fast::clamp(powr(fast::max(_9240.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _19381 = powr(fast::max(powr(fast::max(out.m_3905.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_9298 + ((float3(1.0) - _9298) * ((_9293 * _9293) * _9290))) * mix(float3(dot(_9277, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9277, float3(0.1500000059604644775390625))) * powr(_9240.w, 4.0)) * (1.0 - (_9196.x * _354._m16))) * _9228), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3905.x = _19381.x;
                out.m_3905.y = _19381.y;
                out.m_3905.z = _19381.z;
            }
            float _9593 = _354._m6.w * _354._m34;
            float3 _9667 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
            float3 _9668 = -_9667;
            float _9620 = _9668.z;
            float _9624 = fast::min(_9620, _3971._m0.z);
            float _9628 = fast::max(_9620, _3971._m0.z);
            float _9631 = _9628 - _9624;
            float _19387;
            if (_9631 > 1.0)
            {
                _19387 = ((fast::min(_9628, _354._m35) - fast::min(_9624, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_9624, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_9628, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _9631;
            }
            else
            {
                _19387 = exp((-fast::max((0.5 * (_9624 + _9628)) - _354._m35, 0.0)) / _354._m37);
            }
            float4 _4090 = out.m_3905;
            float3 _4097 = mix(_4090.xyz, _354._m6.xyz, float3(_9593 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3981 * mix(_19387, 1.0, _354._m36))));
            out.m_3905.x = _4097.x;
            out.m_3905.y = _4097.y;
            out.m_3905.z = _4097.z;
            float _19392;
            do
            {
                if (_354._m6.w <= 0.0)
                {
                    _19392 = 0.0;
                    break;
                }
                float _19388;
                do
                {
                    if (_354._m28.y <= 0.0)
                    {
                        _19388 = 0.0;
                        break;
                    }
                    _19388 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_9668, _3971._m0));
                    break;
                } while(false);
                float _19391;
                do
                {
                    if (_354._m7.w <= 0.0)
                    {
                        _19391 = 0.0;
                        break;
                    }
                    float _19390;
                    _19390 = 0.0;
                    for (int _19389 = 0; _19389 < 16; )
                    {
                        float2 _9835 = mix(_9668.xy, _3971._m0.xy, float2((float(_19389) + 0.5) * 0.0625));
                        float2 _9846 = fast::min(_9835 - _354._m8.xy, _354._m8.zw - _9835);
                        _19390 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_9846.x, _9846.y)));
                        _19389++;
                        continue;
                    }
                    _19391 = 1.0 - exp(-(((_19390 * 0.375) * distance(_9668.xy, _3971._m0.xy)) / _354._m7.w));
                    break;
                } while(false);
                _19392 = _354._m6.w * fast::max(_19388, _19391);
                break;
            } while(false);
            if (_19392 > 0.0)
            {
                float4 _4113 = out.m_3905;
                float3 _9886 = fast::normalize(_3971._m0 + _9667);
                float4 _9920 = _926.sample(_926Smplr, float3(-_9886.x, _9886.yz));
                float _9943 = fast::max(dot(_9886, _354._m31.xyz), 0.0);
                float _9947 = 1.0 - abs(_9886.z);
                float _19394;
                do
                {
                    if (_354._m7.z <= 0.0)
                    {
                        _19394 = 0.0;
                        break;
                    }
                    float3 _10002 = fast::normalize(_9886);
                    float _10004 = _10002.z;
                    float _19393;
                    if (_10004 > 0.0)
                    {
                        _19393 = fast::clamp((fast::max(_354._m35 - _9620, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9620, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10004 * _354._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19393 = 1.0;
                    }
                    _19394 = (_9593 * (1.0 - smoothstep(0.0, _354._m7.z, _10004))) * mix(_19393, 1.0, _354._m36);
                    break;
                } while(false);
                float3 _4121 = mix(_4113.xyz, mix((_9920.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9943 * _9943) * _9943) * _9943) * _9947) * _9947) + (0.5 * powr(_9943, 64.0)))), _354._m6.xyz, float3(fast::max(_19394, _354._m6.w * _354._m30.w))), float3(_19392));
                out.m_3905.x = _4121.x;
                out.m_3905.y = _4121.y;
                out.m_3905.z = _4121.z;
            }
        }
        else
        {
            bool _4134 = (_1055._m14 & 6291456) != 0;
            bool _4140;
            if (_4134)
            {
                _4140 = _3090._m2 >= 0;
            }
            else
            {
                _4140 = _4134;
            }
            bool _4148;
            if (_4140)
            {
                _4148 = _3090._m3 != 0;
            }
            else
            {
                _4148 = _4140;
            }
            float2 _18071;
            if (_4140)
            {
                _18071 = gl_FragCoord.xy / float2(_354._m0.zw);
            }
            else
            {
                _18071 = _18068;
            }
            float2 _18078;
            if (_4148)
            {
                float2 _17670 = _18071;
                _17670.x = 1.0 - _18071.x;
                _18078 = _17670;
            }
            else
            {
                _18078 = _18071;
            }
            bool _4180;
            if (_4140)
            {
                _4180 = (_1055._m14 & 16384) == 16384;
            }
            else
            {
                _4180 = _4140;
            }
            float2 _18079;
            if (_4180)
            {
                float3 _4186 = fast::normalize(_3971._m3);
                float3 _10089 = float3(_18068, 1.0);
                float4 _10090 = _1031.sample(_1031Smplr, _10089.xy, uint(rint(_10089.z)));
                float2 _4218 = (fast::normalize(float3x3(_3971._m4, _3971._m5, _4186) * (((_10090.xyz * 2.0) - float3(1.0)) * float3(_1055._m9, _1055._m9, 1.0))) - _4186).xy * _1055._m23;
                float _4221 = -_4218.y;
                float2 _17673 = _4218;
                _17673.y = _4221;
                float2 _18075;
                if (_4148)
                {
                    _18075 = float2(-_4218.x, _4221);
                }
                else
                {
                    _18075 = _17673;
                }
                _18079 = _18078 + _18075;
            }
            else
            {
                _18079 = _18078;
            }
            float2 _18084;
            if ((_1055._m14 & 32768) == 32768)
            {
                float4 _4264 = _4251.sample(_4251Smplr, (select(_18079, _3971._m6, bool2(_4140)) + float2((float(_354._m11) * _1055._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4270 = (_4264.xy - float2(0.5)) * _1055._m6.y;
                float2 _18085;
                if (_4140)
                {
                    float2 _4277 = dfdx(_3971._m6);
                    float2 _4281 = dfdy(_3971._m6);
                    float _4284 = _4277.x;
                    float _4286 = _4281.y;
                    float _4289 = _4281.x;
                    float _4291 = _4277.y;
                    float _4293 = (_4284 * _4286) - (_4289 * _4291);
                    float2 _18086;
                    if (abs(_4293) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4304 = _4270.x;
                        float _4309 = _4270.y;
                        float2 _4326 = float2((_4286 * _4304) - (_4289 * _4309), (_4284 * _4309) - (_4291 * _4304)) / float2(_4293);
                        float2 _18082;
                        if (_4148)
                        {
                            float2 _17691 = _4326;
                            _17691.x = -_4326.x;
                            _18082 = _17691;
                        }
                        else
                        {
                            _18082 = _4326;
                        }
                        _18086 = _18079 + (_18082 / float2(_354._m0.zw));
                    }
                    else
                    {
                        _18086 = _18079;
                    }
                    _18085 = _18086;
                }
                else
                {
                    _18085 = _18079 + _4270;
                }
                _18084 = _18085;
            }
            else
            {
                _18084 = _18079;
            }
            float4 _18090;
            if (_4140)
            {
                float3 _4356 = float3(_18084, float(_3090._m2));
                _18090 = float4(_3952.sample(_3952Smplr, _4356.xy, uint(rint(_4356.z))).xyz, 1.0);
            }
            else
            {
                float4 _18091;
                if ((_1055._m14 & 33554432) == 33554432)
                {
                    float3 _10160 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                    float3 _10161 = -_10160;
                    float3 _10116 = fast::normalize(_3971._m0 + _10160);
                    float3 _10121 = faceforward(fast::normalize(_3971._m1), _10116, _3971._m1);
                    float _10126 = fast::clamp(1.0 + dot(_10121, _10116), 0.0, 1.0);
                    float3 _10129 = reflect(_10116, _10121);
                    float4 _10177 = _926.sample(_926Smplr, float3(-_10129.x, _10129.yz));
                    float _10200 = fast::max(dot(_10129, _354._m31.xyz), 0.0);
                    float _10204 = 1.0 - abs(_10129.z);
                    float _18089;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18089 = 0.0;
                            break;
                        }
                        float3 _10259 = fast::normalize(_10129);
                        float _10261 = _10259.z;
                        float _18088;
                        if (_10261 > 0.0)
                        {
                            float _10265 = _10161.z;
                            _18088 = fast::clamp((fast::max(_354._m35 - _10265, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_10265, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10261 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18088 = 1.0;
                        }
                        _18089 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _10261))) * mix(_18088, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _10188 = mix((_10177.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_10200 * _10200) * _10200) * _10200) * _10204) * _10204) + (0.5 * powr(_10200, 64.0)))), _354._m6.xyz, float3(fast::max(_18089, _354._m6.w * _354._m30.w)));
                    _18091 = float4(_10188, mix(0.07999999821186065673828125, 1.0, (((_10126 * _10126) * _10126) * _10126) * _10126));
                }
                else
                {
                    float4 _18087;
                    do
                    {
                        if ((_1055._m14 & 2048) == 2048)
                        {
                            _18087 = mix(_1217.sample(_1217Smplr, _18084), _1221.sample(_1221Smplr, _18084), float4(_1055._m21));
                            break;
                        }
                        _18087 = _1217.sample(_1217Smplr, _18084);
                        break;
                    } while(false);
                    _18091 = _18087;
                }
                _18090 = _18091;
            }
            float4 _4389 = _18090 * _3971._m8;
            float4 _18094;
            if (_354._m26 == 2)
            {
                float3 _18092;
                do
                {
                    int3 _10423 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _10450 = (((((_10423.z * int(_354._m5._m3.y)) + _10423.y) * int(_354._m5._m3.x)) + _10423.x) * 2) + 1;
                    if (_1407._m0[_10450] < 3)
                    {
                        _18092 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1407._m0[_10450] < 6)
                        {
                            _18092 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1407._m0[_10450] < 9)
                            {
                                _18092 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18092 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10372 = _18092 * (0.5 + dot(_4389.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17703 = _4389;
                _17703.x = _10372.x;
                _17703.y = _10372.y;
                _17703.z = _10372.z;
                _18094 = _17703;
            }
            else
            {
                _18094 = _4389;
            }
            out.m_3905 = _18094;
            if ((_1055._m14 & 65536) == 65536)
            {
                float _10469 = _3981 - _354._m17;
                float _10471 = fast::clamp(_10469 * 0.0078125, 0.0, 1.0);
                float3 _18475;
                float3 _18476;
                float3 _18481;
                if (_10471 < 1.0)
                {
                    float4 _18402;
                    float3 _18403;
                    if ((_1055._m14 & 131072) == 131072)
                    {
                        _18403 = fast::normalize(_3971._m3);
                        _18402 = float4(_18094.xyz, powr(1.0 + _1055._m11, 4.0));
                    }
                    else
                    {
                        float3 _10603 = float3(_18068, 1.0);
                        float4 _10604 = _1031.sample(_1031Smplr, _10603.xy, uint(rint(_10603.z)));
                        float3 _10614 = float3(_1055._m9, _1055._m9, 1.0);
                        float3 _10639 = float3(_18068, 2.0);
                        float4 _10640 = _1031.sample(_1031Smplr, _10639.xy, uint(rint(_10639.z)));
                        float3 _10645 = _10640.xyz * _1055._m10;
                        float4 _17709;
                        _17709.x = _10645.x;
                        _17709.y = _10645.y;
                        _17709.z = _10645.z;
                        float2 _10672;
                        _10672.x = _1031.calculate_clamped_lod(_1031Smplr, _18068);
                        _10672.y = _1031.calculate_unclamped_lod(_1031Smplr, _18068);
                        float _10694 = powr(1.0 + (_1055._m11 * _10640.w), 4.0);
                        float4 _18401;
                        if ((_1055._m7 & 65536) != int(0u))
                        {
                            float3 _10712 = _17709.xyz * powr((_10694 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _17716;
                            _17716.x = _10712.x;
                            _17716.y = _10712.y;
                            _17716.z = _10712.z;
                            _18401 = _17716;
                        }
                        else
                        {
                            _18401 = _17709;
                        }
                        float4 _17722 = _18401;
                        _17722.w = _10694 * fast::min(1.0 / (1.0 + (_10694 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10603.xy, uint(rint(_10603.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10614), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10694 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10603.xy, uint(rint(_10603.z)), level(fast::max(1.0, _10672.x))).xyz * 2.0) - float3(1.0)) * _10614), 0.0, 1.0)) - 1.0))));
                        _18403 = fast::normalize(float3x3(_3971._m4, _3971._m5, _3971._m3) * (((_10604.xyz * 2.0) - float3(1.0)) * _10614));
                        _18402 = _17722;
                    }
                    float3 _10771 = powr(fast::max(_18402.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17724;
                    _17724.x = _10771.x;
                    _17724.y = _10771.y;
                    _17724.z = _10771.z;
                    float _10779 = fract(sin(dot(_3971._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10483 = sin(_10779);
                    float _10485 = cos(_10779);
                    float3 _10894 = fast::normalize(_3971._m1);
                    float _10915 = 0.5 * _10894.z;
                    float4 _10953 = _1496.sample(_1496Smplr, _3971._m7);
                    float4 _10960 = _1496.sample(_1496Smplr, _3971._m7);
                    float _10925 = fast::max(0.25, _10953.y) * (1.0 - (_10960.x * _354._m16));
                    float3 _18406;
                    _18406 = float3(0.0);
                    for (int _18405 = 0; _18405 < _354._m27; )
                    {
                        float3 _11013 = (_354._m29[_18405]._m1.xyz * _354._m29[_18405]._m1.w) * _354._m13;
                        _18406 += (powr(fast::max(mix(float3(dot(_11013, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11013, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_18405]._m0.z, 0.0));
                        _18405++;
                        continue;
                    }
                    float3 _10948 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _10894, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _10925, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10915)) + (((_18406 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10925), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10915));
                    float3 _18418;
                    float3 _18421;
                    if (_354._m23 == 0)
                    {
                        int3 _11054 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                        int _11075 = ((((_11054.z * int(_354._m5._m3.y)) + _11054.y) * int(_354._m5._m3.x)) + _11054.x) * 2;
                        int _11081 = _11075 + 1;
                        float3 _18419;
                        float3 _18422;
                        _18422 = float3(0.0);
                        _18419 = float3(0.0);
                        float3 _19165;
                        float3 _19166;
                        for (int _18407 = 0; _18407 < _1407._m0[_11081]; _18422 = _19166, _18419 = _19165, _18407++)
                        {
                            int _10824 = _1407._m0[_11075] + _18407;
                            do
                            {
                                float3 _11121 = _3053._m1[_1424._m0[_10824]]._m0.xyz - _3971._m0;
                                float _11130 = fast::clamp(1.0 - (length(_11121) / _3053._m1[_1424._m0[_10824]]._m0.w), 0.0, 1.0);
                                if (_11130 <= 0.0)
                                {
                                    _19166 = _18422;
                                    _19165 = _18419;
                                    break;
                                }
                                float3 _11144 = fast::normalize(_354._m2 * float4(_11121, 0.0)).xyz;
                                bool _11155 = _1055._m14 != 0;
                                float _11159 = dot(_11144, _18403);
                                float _18981;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _11155)
                                {
                                    _18981 = abs(_11159);
                                }
                                else
                                {
                                    _18981 = fast::max(0.0, _11159);
                                }
                                if ((_11130 * _18981) <= 0.0)
                                {
                                    _19166 = _18422;
                                    _19165 = _18419;
                                    break;
                                }
                                float3 _11251 = (_3053._m1[_1424._m0[_10824]]._m1.xyz * _3053._m1[_1424._m0[_10824]]._m1.w) * _354._m13;
                                float3 _11264 = powr(fast::max(mix(float3(dot(_11251, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11251, float3(_354._m14)) * _11130, float3(0.0)), float3(2.2000000476837158203125));
                                float _19039;
                                do
                                {
                                    if (_3053._m1[_1424._m0[_10824]]._m2.x < 0.0)
                                    {
                                        _19039 = 1.0;
                                        break;
                                    }
                                    float2 _11327 = float2(int2(_2231.get_width(), _2231.get_height()));
                                    float2 _11334 = _3053._m1[_1424._m0[_10824]]._m2 / _11327;
                                    float3 _11344 = _3971._m0 - _3053._m1[_1424._m0[_10824]]._m0.xyz;
                                    float _11356 = ((_3053._m1[_1424._m0[_10824]]._m0.w * 3.0) * (length(_11344) / _3053._m1[_1424._m0[_10824]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11378 = (_3971._m0 + ((_3971._m1 * _11356) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_11344)), 0.0)))) - _3053._m1[_1424._m0[_10824]]._m0.xyz;
                                    float _11384 = length(_11378) / _3053._m1[_1424._m0[_10824]]._m0.w;
                                    float3 _11515 = abs(_11378);
                                    float _11517 = _11515.x;
                                    float _11519 = _11515.y;
                                    bool _11520 = _11517 >= _11519;
                                    bool _11528;
                                    if (_11520)
                                    {
                                        _11528 = _11517 >= _11515.z;
                                    }
                                    else
                                    {
                                        _11528 = _11520;
                                    }
                                    int _18984;
                                    if (_11528)
                                    {
                                        _18984 = (_11378.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11554 = _11519 >= _11517;
                                        bool _11562;
                                        if (_11554)
                                        {
                                            _11562 = _11519 >= _11515.z;
                                        }
                                        else
                                        {
                                            _11562 = _11554;
                                        }
                                        int _18986;
                                        if (_11562)
                                        {
                                            _18986 = (_11378.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18986 = (_11378.z > 0.0) ? 4 : 5;
                                        }
                                        _18984 = _18986;
                                    }
                                    float3 _18989;
                                    float3 _18994;
                                    if (_18984 == 0)
                                    {
                                        _18994 = float3(0.0, -1.0, 0.0);
                                        _18989 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18990;
                                        float3 _18995;
                                        if (_18984 == 1)
                                        {
                                            _18995 = float3(0.0, -1.0, 0.0);
                                            _18990 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18991;
                                            float3 _18996;
                                            if (_18984 == 2)
                                            {
                                                _18996 = float3(0.0, 0.0, 1.0);
                                                _18991 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11626 = _18984 == 3;
                                                float3 _18992;
                                                if (_11626)
                                                {
                                                    _18992 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18992 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18984 == 4));
                                                }
                                                _18996 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11626));
                                                _18991 = _18992;
                                            }
                                            _18995 = _18996;
                                            _18990 = _18991;
                                        }
                                        _18994 = _18995;
                                        _18989 = _18990;
                                    }
                                    float2 _11396 = float2(0.5) / _11327;
                                    float2 _11399 = _11334 + _11396;
                                    float2 _11405 = (_11334 + float2(0.03125)) - _11396;
                                    float _11412 = _11130 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                    int _18999;
                                    if (_11412 > 0.300000011920928955078125)
                                    {
                                        _18999 = 1;
                                    }
                                    else
                                    {
                                        _18999 = (_11412 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11425 = max(1, (_354._m18 / _18999));
                                    float _19001;
                                    _19001 = 0.0;
                                    float _11499;
                                    for (int _19000 = 0; _19000 < _11425; _19001 = _11499, _19000++)
                                    {
                                        float3 _11471 = _11378 + (((_18989 * ((_10485 * _2498[_19000].x) - (_10483 * _2498[_19000].y))) - (_18994 * ((_10483 * _2498[_19000].x) + (_10485 * _2498[_19000].y)))) * _11356);
                                        float3 _11643 = abs(_11471);
                                        float _11645 = _11643.x;
                                        float _11647 = _11643.y;
                                        bool _11648 = _11645 >= _11647;
                                        bool _11656;
                                        if (_11648)
                                        {
                                            _11656 = _11645 >= _11643.z;
                                        }
                                        else
                                        {
                                            _11656 = _11648;
                                        }
                                        float _19002;
                                        float _19007;
                                        float _19012;
                                        int _19017;
                                        if (_11656)
                                        {
                                            bool _11662 = _11471.x > 0.0;
                                            float _19003;
                                            if (_11662)
                                            {
                                                _19003 = -_11471.z;
                                            }
                                            else
                                            {
                                                _19003 = _11471.z;
                                            }
                                            _19017 = _11662 ? 0 : 1;
                                            _19012 = _11645;
                                            _19007 = -_11471.y;
                                            _19002 = _19003;
                                        }
                                        else
                                        {
                                            bool _11682 = _11647 >= _11645;
                                            bool _11690;
                                            if (_11682)
                                            {
                                                _11690 = _11647 >= _11643.z;
                                            }
                                            else
                                            {
                                                _11690 = _11682;
                                            }
                                            float _19004;
                                            float _19009;
                                            float _19014;
                                            int _19019;
                                            if (_11690)
                                            {
                                                bool _11696 = _11471.y > 0.0;
                                                float _19010;
                                                if (_11696)
                                                {
                                                    _19010 = _11471.z;
                                                }
                                                else
                                                {
                                                    _19010 = -_11471.z;
                                                }
                                                _19019 = _11696 ? 2 : 3;
                                                _19014 = _11647;
                                                _19009 = _19010;
                                                _19004 = _11471.x;
                                            }
                                            else
                                            {
                                                bool _11714 = _11471.z > 0.0;
                                                float _19006;
                                                if (_11714)
                                                {
                                                    _19006 = _11471.x;
                                                }
                                                else
                                                {
                                                    _19006 = -_11471.x;
                                                }
                                                _19019 = _11714 ? 4 : 5;
                                                _19014 = _11643.z;
                                                _19009 = -_11471.y;
                                                _19004 = _19006;
                                            }
                                            _19017 = _19019;
                                            _19012 = _19014;
                                            _19007 = _19009;
                                            _19002 = _19004;
                                        }
                                        float2 _11739 = (float2(_19002, _19007) / float2(2.0 * _19012)) + float2(0.5);
                                        _11739.y = 1.0 - _11739.y;
                                        float3 _11495 = float3(fast::clamp(_11334 + (_11739 * float2(0.03125)), _11399, _11405), _11384);
                                        float _19022;
                                        do
                                        {
                                            if (_19017 == 0)
                                            {
                                                _19022 = _2231.sample_compare(_2231Smplr, _11495.xy, _11384);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19017 == 1)
                                                {
                                                    _19022 = _2242.sample_compare(_2242Smplr, _11495.xy, _11384);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19017 == 2)
                                                    {
                                                        _19022 = _2253.sample_compare(_2253Smplr, _11495.xy, _11384);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19017 == 3)
                                                        {
                                                            _19022 = _2264.sample_compare(_2264Smplr, _11495.xy, _11384);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19017 == 4)
                                                            {
                                                                _19022 = _2275.sample_compare(_2275Smplr, _11495.xy, _11384);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19022 = _2282.sample_compare(_2282Smplr, _11495.xy, _11384);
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
                                        _11499 = _19001 + _19022;
                                    }
                                    _19039 = _19001 / float(_11425);
                                    break;
                                } while(false);
                                if (_19039 <= 0.0)
                                {
                                    _19166 = _18422;
                                    _19165 = _18419;
                                    break;
                                }
                                bool _11192 = !_11155;
                                bool _11198;
                                if (_11192)
                                {
                                    _11198 = _354._m19 != 0;
                                }
                                else
                                {
                                    _11198 = _11192;
                                }
                                float _19152;
                                if (_11198)
                                {
                                    float _19119;
                                    do
                                    {
                                        float3 _11833 = fast::normalize(float3(dot(_11144, _3971._m4), dot(_11144, _3971._m5), dot(_11144, _3971._m3)));
                                        float2 _11846 = ((_11833.xy / float2(fast::max(_11833.z, 0.100000001490116119384765625))) * _4626) * _4626;
                                        float _11852 = length(_11846) / exp2(_3988.y);
                                        float _11954 = fast::clamp((_11852 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11954 <= 0.0)
                                        {
                                            _19119 = 1.0;
                                            break;
                                        }
                                        float3 _11961 = float3(_18068, 1.0);
                                        float4 _11963 = _1031.sample(_1031Smplr, _11961.xy, uint(rint(_11961.z)), level(_3988.y));
                                        float _11964 = _11963.w;
                                        float _11865 = 1.0 - _11964;
                                        float _11868 = _11954 * _11865;
                                        float _11885 = fast::clamp(ceil(((_11852 * _11868) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _11902 = float3((_11846 * _11868) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _11865) / float3(_11885);
                                        float _19114;
                                        float3 _19117;
                                        _19117 = float3(_18068, _11964);
                                        _19114 = 0.0;
                                        int _19113 = 0;
                                        for (;;)
                                        {
                                            bool _11914 = _19113 < int(_11885);
                                            bool _11920;
                                            if (_11914)
                                            {
                                                _11920 = (_19114 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11920 = _11914;
                                            }
                                            if (_11920)
                                            {
                                                float3 _11924 = _19117 + _11902;
                                                float3 _11971 = float3(_11924.xy, 1.0);
                                                _19117 = _11924;
                                                _19114 = fast::max(_19114, _1031.sample(_1031Smplr, _11971.xy, uint(rint(_11971.z)), level(_3988.y)).w - _11924.z);
                                                _19113++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19119 = fast::clamp(1.0 - (_19114 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11205 = _19039 * _19119;
                                    if (_11205 <= 0.0)
                                    {
                                        _19166 = _18422;
                                        _19165 = _18419;
                                        break;
                                    }
                                    _19152 = _11205;
                                }
                                else
                                {
                                    _19152 = _19039;
                                }
                                _19166 = _18422 + ((_11264 * _18981) * _19152);
                                _19165 = _18419 + (((_11264 * _19152) * _17724.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11144 + _3976), _18403)), _18402.w));
                                break;
                            } while(false);
                        }
                        _18421 = _18422;
                        _18418 = _18419;
                    }
                    else
                    {
                        _18421 = float3(0.0);
                        _18418 = float3(0.0);
                    }
                    float3 _18417;
                    float3 _18420;
                    _18420 = _18421;
                    _18417 = _18418;
                    spvUnsafeArray<uint4, 4> _10792;
                    float3 _20018;
                    float3 _20019;
                    for (int _18408 = 0; _18408 < _3083._m0; _18420 = _20019, _18417 = _20018, _18408++)
                    {
                        _10792[0] = _3090._m1[0u];
                        _10792[1] = _3090._m1[1u];
                        _10792[2] = _3090._m1[2u];
                        _10792[3] = _3090._m1[3u];
                        if ((_10792[_18408 >> 7][(_18408 >> 5) & 3] & (1u << uint(_18408 & 31))) != 0u)
                        {
                            float3 _18948;
                            float3 _18949;
                            do
                            {
                                float3 _12047 = _3083._m1[_18408]._m0.xyz - _3971._m0;
                                float _12056 = fast::clamp(1.0 - (length(_12047) / _3083._m1[_18408]._m0.w), 0.0, 1.0);
                                if (_12056 <= 0.0)
                                {
                                    _18949 = _18420;
                                    _18948 = _18417;
                                    break;
                                }
                                float3 _12070 = fast::normalize(_354._m2 * float4(_12047, 0.0)).xyz;
                                bool _12081 = _1055._m14 != 0;
                                float _12085 = dot(_12070, _18403);
                                float _18764;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _12081)
                                {
                                    _18764 = abs(_12085);
                                }
                                else
                                {
                                    _18764 = fast::max(0.0, _12085);
                                }
                                if ((_12056 * _18764) <= 0.0)
                                {
                                    _18949 = _18420;
                                    _18948 = _18417;
                                    break;
                                }
                                float3 _12177 = (_3083._m1[_18408]._m1.xyz * _3083._m1[_18408]._m1.w) * _354._m13;
                                float3 _12190 = powr(fast::max(mix(float3(dot(_12177, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12177, float3(_354._m14)) * _12056, float3(0.0)), float3(2.2000000476837158203125));
                                float _18822;
                                do
                                {
                                    if (_3083._m1[_18408]._m2.x < 0.0)
                                    {
                                        _18822 = 1.0;
                                        break;
                                    }
                                    float2 _12253 = float2(int2(_2231.get_width(), _2231.get_height()));
                                    float2 _12260 = _3083._m1[_18408]._m2 / _12253;
                                    float3 _12270 = _3971._m0 - _3083._m1[_18408]._m0.xyz;
                                    float _12282 = ((_3083._m1[_18408]._m0.w * 3.0) * (length(_12270) / _3083._m1[_18408]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12304 = (_3971._m0 + ((_3971._m1 * _12282) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_12270)), 0.0)))) - _3083._m1[_18408]._m0.xyz;
                                    float _12310 = length(_12304) / _3083._m1[_18408]._m0.w;
                                    float3 _12441 = abs(_12304);
                                    float _12443 = _12441.x;
                                    float _12445 = _12441.y;
                                    bool _12446 = _12443 >= _12445;
                                    bool _12454;
                                    if (_12446)
                                    {
                                        _12454 = _12443 >= _12441.z;
                                    }
                                    else
                                    {
                                        _12454 = _12446;
                                    }
                                    int _18767;
                                    if (_12454)
                                    {
                                        _18767 = (_12304.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12480 = _12445 >= _12443;
                                        bool _12488;
                                        if (_12480)
                                        {
                                            _12488 = _12445 >= _12441.z;
                                        }
                                        else
                                        {
                                            _12488 = _12480;
                                        }
                                        int _18769;
                                        if (_12488)
                                        {
                                            _18769 = (_12304.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18769 = (_12304.z > 0.0) ? 4 : 5;
                                        }
                                        _18767 = _18769;
                                    }
                                    float3 _18772;
                                    float3 _18777;
                                    if (_18767 == 0)
                                    {
                                        _18777 = float3(0.0, -1.0, 0.0);
                                        _18772 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18773;
                                        float3 _18778;
                                        if (_18767 == 1)
                                        {
                                            _18778 = float3(0.0, -1.0, 0.0);
                                            _18773 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18774;
                                            float3 _18779;
                                            if (_18767 == 2)
                                            {
                                                _18779 = float3(0.0, 0.0, 1.0);
                                                _18774 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12552 = _18767 == 3;
                                                float3 _18775;
                                                if (_12552)
                                                {
                                                    _18775 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18775 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18767 == 4));
                                                }
                                                _18779 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12552));
                                                _18774 = _18775;
                                            }
                                            _18778 = _18779;
                                            _18773 = _18774;
                                        }
                                        _18777 = _18778;
                                        _18772 = _18773;
                                    }
                                    float2 _12322 = float2(0.5) / _12253;
                                    float2 _12325 = _12260 + _12322;
                                    float2 _12331 = (_12260 + float2(0.03125)) - _12322;
                                    float _12338 = _12056 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                    int _18782;
                                    if (_12338 > 0.300000011920928955078125)
                                    {
                                        _18782 = 1;
                                    }
                                    else
                                    {
                                        _18782 = (_12338 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12351 = max(1, (_354._m18 / _18782));
                                    float _18784;
                                    _18784 = 0.0;
                                    float _12425;
                                    for (int _18783 = 0; _18783 < _12351; _18784 = _12425, _18783++)
                                    {
                                        float3 _12397 = _12304 + (((_18772 * ((_10485 * _2498[_18783].x) - (_10483 * _2498[_18783].y))) - (_18777 * ((_10483 * _2498[_18783].x) + (_10485 * _2498[_18783].y)))) * _12282);
                                        float3 _12569 = abs(_12397);
                                        float _12571 = _12569.x;
                                        float _12573 = _12569.y;
                                        bool _12574 = _12571 >= _12573;
                                        bool _12582;
                                        if (_12574)
                                        {
                                            _12582 = _12571 >= _12569.z;
                                        }
                                        else
                                        {
                                            _12582 = _12574;
                                        }
                                        float _18785;
                                        float _18790;
                                        float _18795;
                                        int _18800;
                                        if (_12582)
                                        {
                                            bool _12588 = _12397.x > 0.0;
                                            float _18786;
                                            if (_12588)
                                            {
                                                _18786 = -_12397.z;
                                            }
                                            else
                                            {
                                                _18786 = _12397.z;
                                            }
                                            _18800 = _12588 ? 0 : 1;
                                            _18795 = _12571;
                                            _18790 = -_12397.y;
                                            _18785 = _18786;
                                        }
                                        else
                                        {
                                            bool _12608 = _12573 >= _12571;
                                            bool _12616;
                                            if (_12608)
                                            {
                                                _12616 = _12573 >= _12569.z;
                                            }
                                            else
                                            {
                                                _12616 = _12608;
                                            }
                                            float _18787;
                                            float _18792;
                                            float _18797;
                                            int _18802;
                                            if (_12616)
                                            {
                                                bool _12622 = _12397.y > 0.0;
                                                float _18793;
                                                if (_12622)
                                                {
                                                    _18793 = _12397.z;
                                                }
                                                else
                                                {
                                                    _18793 = -_12397.z;
                                                }
                                                _18802 = _12622 ? 2 : 3;
                                                _18797 = _12573;
                                                _18792 = _18793;
                                                _18787 = _12397.x;
                                            }
                                            else
                                            {
                                                bool _12640 = _12397.z > 0.0;
                                                float _18789;
                                                if (_12640)
                                                {
                                                    _18789 = _12397.x;
                                                }
                                                else
                                                {
                                                    _18789 = -_12397.x;
                                                }
                                                _18802 = _12640 ? 4 : 5;
                                                _18797 = _12569.z;
                                                _18792 = -_12397.y;
                                                _18787 = _18789;
                                            }
                                            _18800 = _18802;
                                            _18795 = _18797;
                                            _18790 = _18792;
                                            _18785 = _18787;
                                        }
                                        float2 _12665 = (float2(_18785, _18790) / float2(2.0 * _18795)) + float2(0.5);
                                        _12665.y = 1.0 - _12665.y;
                                        float3 _12421 = float3(fast::clamp(_12260 + (_12665 * float2(0.03125)), _12325, _12331), _12310);
                                        float _18805;
                                        do
                                        {
                                            if (_18800 == 0)
                                            {
                                                _18805 = _2231.sample_compare(_2231Smplr, _12421.xy, _12310);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18800 == 1)
                                                {
                                                    _18805 = _2242.sample_compare(_2242Smplr, _12421.xy, _12310);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18800 == 2)
                                                    {
                                                        _18805 = _2253.sample_compare(_2253Smplr, _12421.xy, _12310);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18800 == 3)
                                                        {
                                                            _18805 = _2264.sample_compare(_2264Smplr, _12421.xy, _12310);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18800 == 4)
                                                            {
                                                                _18805 = _2275.sample_compare(_2275Smplr, _12421.xy, _12310);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18805 = _2282.sample_compare(_2282Smplr, _12421.xy, _12310);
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
                                        _12425 = _18784 + _18805;
                                    }
                                    _18822 = _18784 / float(_12351);
                                    break;
                                } while(false);
                                if (_18822 <= 0.0)
                                {
                                    _18949 = _18420;
                                    _18948 = _18417;
                                    break;
                                }
                                bool _12118 = !_12081;
                                bool _12124;
                                if (_12118)
                                {
                                    _12124 = _354._m19 != 0;
                                }
                                else
                                {
                                    _12124 = _12118;
                                }
                                float _18935;
                                if (_12124)
                                {
                                    float _18902;
                                    do
                                    {
                                        float3 _12759 = fast::normalize(float3(dot(_12070, _3971._m4), dot(_12070, _3971._m5), dot(_12070, _3971._m3)));
                                        float2 _12772 = ((_12759.xy / float2(fast::max(_12759.z, 0.100000001490116119384765625))) * _4626) * _4626;
                                        float _12778 = length(_12772) / exp2(_3988.y);
                                        float _12880 = fast::clamp((_12778 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12880 <= 0.0)
                                        {
                                            _18902 = 1.0;
                                            break;
                                        }
                                        float3 _12887 = float3(_18068, 1.0);
                                        float4 _12889 = _1031.sample(_1031Smplr, _12887.xy, uint(rint(_12887.z)), level(_3988.y));
                                        float _12890 = _12889.w;
                                        float _12791 = 1.0 - _12890;
                                        float _12794 = _12880 * _12791;
                                        float _12811 = fast::clamp(ceil(((_12778 * _12794) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _12828 = float3((_12772 * _12794) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _12791) / float3(_12811);
                                        float _18897;
                                        float3 _18900;
                                        _18900 = float3(_18068, _12890);
                                        _18897 = 0.0;
                                        int _18896 = 0;
                                        for (;;)
                                        {
                                            bool _12840 = _18896 < int(_12811);
                                            bool _12846;
                                            if (_12840)
                                            {
                                                _12846 = (_18897 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12846 = _12840;
                                            }
                                            if (_12846)
                                            {
                                                float3 _12850 = _18900 + _12828;
                                                float3 _12897 = float3(_12850.xy, 1.0);
                                                _18900 = _12850;
                                                _18897 = fast::max(_18897, _1031.sample(_1031Smplr, _12897.xy, uint(rint(_12897.z)), level(_3988.y)).w - _12850.z);
                                                _18896++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18902 = fast::clamp(1.0 - (_18897 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12131 = _18822 * _18902;
                                    if (_12131 <= 0.0)
                                    {
                                        _18949 = _18420;
                                        _18948 = _18417;
                                        break;
                                    }
                                    _18935 = _12131;
                                }
                                else
                                {
                                    _18935 = _18822;
                                }
                                _18949 = _18420 + ((_12190 * _18764) * _18935);
                                _18948 = _18417 + (((_12190 * _18935) * _17724.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12070 + _3976), _18403)), _18402.w));
                                break;
                            } while(false);
                            _20019 = _18949;
                            _20018 = _18948;
                        }
                        else
                        {
                            _20019 = _18420;
                            _20018 = _18417;
                        }
                    }
                    float3 _18471;
                    do
                    {
                        float4 _13020 = _1481.sample(_1481Smplr, _3971._m7);
                        float3 _13028 = ((_13020.xyz * 2.0) - float3(1.0)) * _354._m15;
                        float _12946 = length(_13028);
                        if (_12946 == 0.0)
                        {
                            _18471 = _18420;
                            break;
                        }
                        float _12972 = _12946 * ((dot(_3971._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _13028)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12972 == 0.0)
                        {
                            _18471 = _18420;
                            break;
                        }
                        float3 _12988 = (_3971._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                        float3 _13043 = floor(_12988);
                        float3 _13046 = _12988 - _13043;
                        float3 _13054 = (_13046 * _13046) * (float3(3.0) - (_13046 * 2.0));
                        float3 _13128 = fract(_13043 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13137 = _13128 + float3(dot(_13128, _13128.yxz + float3(19.1900005340576171875)));
                        float _13139 = _13137.x;
                        float _13141 = _13137.y;
                        float _13144 = _13137.z;
                        float3 _13171 = fract((_13043 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13180 = _13171 + float3(dot(_13171, _13171.yxz + float3(19.1900005340576171875)));
                        float _13182 = _13180.x;
                        float _13184 = _13180.y;
                        float _13187 = _13180.z;
                        float _13068 = _13054.x;
                        float3 _13214 = fract((_13043 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13223 = _13214 + float3(dot(_13214, _13214.yxz + float3(19.1900005340576171875)));
                        float _13225 = _13223.x;
                        float _13227 = _13223.y;
                        float _13230 = _13223.z;
                        float3 _13257 = fract((_13043 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13266 = _13257 + float3(dot(_13257, _13257.yxz + float3(19.1900005340576171875)));
                        float _13268 = _13266.x;
                        float _13270 = _13266.y;
                        float _13273 = _13266.z;
                        float _13086 = _13054.z;
                        float3 _13300 = fract((_13043 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13309 = _13300 + float3(dot(_13300, _13300.yxz + float3(19.1900005340576171875)));
                        float _13311 = _13309.x;
                        float _13313 = _13309.y;
                        float _13316 = _13309.z;
                        float3 _13343 = fract((_13043 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13352 = _13343 + float3(dot(_13343, _13343.yxz + float3(19.1900005340576171875)));
                        float _13354 = _13352.x;
                        float _13356 = _13352.y;
                        float _13359 = _13352.z;
                        float3 _13386 = fract((_13043 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13395 = _13386 + float3(dot(_13386, _13386.yxz + float3(19.1900005340576171875)));
                        float _13397 = _13395.x;
                        float _13399 = _13395.y;
                        float _13402 = _13395.z;
                        float3 _13429 = fract((_13043 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13438 = _13429 + float3(dot(_13429, _13429.yxz + float3(19.1900005340576171875)));
                        float _13440 = _13438.x;
                        float _13442 = _13438.y;
                        float _13445 = _13438.z;
                        float _13123 = mix(mix(mix(dot(_13046, float3(-1.0) + (fract(float3((_13139 + _13141) * _13144, (_13139 + _13144) * _13141, (_13141 + _13144) * _13139)) * 2.0)), dot(_13046 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13182 + _13184) * _13187, (_13182 + _13187) * _13184, (_13184 + _13187) * _13182)) * 2.0)), _13068), mix(dot(_13046 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13225 + _13227) * _13230, (_13225 + _13230) * _13227, (_13227 + _13230) * _13225)) * 2.0)), dot(_13046 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13268 + _13270) * _13273, (_13268 + _13273) * _13270, (_13270 + _13273) * _13268)) * 2.0)), _13068), _13086), mix(mix(dot(_13046 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13311 + _13313) * _13316, (_13311 + _13316) * _13313, (_13313 + _13316) * _13311)) * 2.0)), dot(_13046 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13354 + _13356) * _13359, (_13354 + _13359) * _13356, (_13356 + _13359) * _13354)) * 2.0)), _13068), mix(dot(_13046 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13397 + _13399) * _13402, (_13397 + _13402) * _13399, (_13399 + _13402) * _13397)) * 2.0)), dot(_13046 - float3(1.0), float3(-1.0) + (fract(float3((_13440 + _13442) * _13445, (_13440 + _13445) * _13442, (_13442 + _13445) * _13440)) * 2.0)), _13068), _13086), _13054.y);
                        _18471 = _18420 + fast::max(float3(0.0), ((_10948 + _18420) * _12972) * fast::clamp(powr(1.019999980926513671875 - abs(_13123), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13495 = (_1055._m7 & 112) != int(0u);
                    bool _13499 = (_1055._m7 & 8) != int(0u);
                    bool _13502 = _1055._m14 != 0;
                    float _13640 = 1.0 - fast::clamp(_10469 * 0.001953125, 0.0, 1.0);
                    float3 _18473;
                    float3 _18474;
                    _18474 = _18471;
                    _18473 = _18417;
                    float3 _20032;
                    float3 _20033;
                    float _20188;
                    float _18621;
                    for (int _18472 = 0; _18472 < _354._m27; _18621 = _20188, _18474 = _20033, _18473 = _20032, _18472++)
                    {
                        float3 _13524 = fast::normalize(_354._m2 * float4(_354._m29[_18472]._m0.xyz, 0.0)).xyz;
                        float _13528 = dot(_13524, _18403);
                        float _18589;
                        if ((_13495 || _13499) || _13502)
                        {
                            _18589 = abs(_13528);
                        }
                        else
                        {
                            _18589 = fast::max(0.0, _13528);
                        }
                        if (_18589 <= 0.0)
                        {
                            _20188 = _18621;
                            _20033 = _18474;
                            _20032 = _18473;
                            continue;
                        }
                        float _18656;
                        if (_354._m29[_18472]._m5 > 0.0)
                        {
                            float _13684 = mix(1.0, _1673.sample(_1673Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18472]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                            if (_13684 <= 0.0)
                            {
                                _20188 = _18621;
                                _20033 = _18474;
                                _20032 = _18473;
                                continue;
                            }
                            _18656 = _13684;
                        }
                        else
                        {
                            _18656 = 1.0;
                        }
                        float _18616;
                        do
                        {
                            if (_354._m29[_18472]._m3 == 0)
                            {
                                _18616 = 1.0;
                                break;
                            }
                            float2 _13736 = float2(1.0) / float2(int3(_1789.get_width(), _1789.get_height(), _1789.get_array_size()).xy);
                            bool _18608;
                            float _18617;
                            int _18592 = 0;
                            for (;;)
                            {
                                if (_18592 < _354._m29[_18472]._m3)
                                {
                                    int _13819 = _18592 / 4;
                                    int _13821 = spvSMod(_18592, 4);
                                    float4 _13837 = _354._m29[_18472]._m7[_18592] * float4(_3971._m0 + (_10894 * _354._m29[_18472]._m2[_13819][_13821]), 1.0);
                                    float _13840 = _13837.x * 0.5;
                                    float _13841 = _13840 + 0.5;
                                    float _13844 = _13837.y * 0.5;
                                    float _13845 = 0.5 - _13844;
                                    float _13847 = _13837.z;
                                    float3 _13848 = float3(_13841, _13845, _13847);
                                    float _13864 = _13736.x * 2.0;
                                    float _13865 = fast::min(fast::min(_13841, _13845), fast::min(0.5 - _13840, _13844 + 0.5)) - _13864;
                                    if ((isunordered(_13865, 0.0) || _13865 < 0.0))
                                    {
                                        _18592++;
                                        continue;
                                    }
                                    float _13913 = float(_354._m29[_18472]._m4 + _18592);
                                    int _18593;
                                    float _18594;
                                    _18594 = 0.0;
                                    _18593 = -1;
                                    float _18615;
                                    for (; _18593 <= 1; _18594 = _18615, _18593++)
                                    {
                                        _18615 = _18594;
                                        for (int _18613 = -1; _18613 <= 1; )
                                        {
                                            float4 _13940 = float4(_13848.xy + (float2(float(_18593), float(_18613)) * _13736), _13913, _13847);
                                            _18615 += _1789.sample_compare(_1789Smplr, _13940.xy, uint(rint(_13940.z)), _13847);
                                            _18613++;
                                            continue;
                                        }
                                    }
                                    float _13954 = _18594 * 0.111111111938953399658203125;
                                    int _13885 = _18592 + 1;
                                    bool _13891 = _354._m29[_18472]._m6 > 0.0;
                                    float _18595;
                                    if ((_13885 == _354._m29[_18472]._m3) && _13891)
                                    {
                                        _18595 = mix(1.0, _13954, fast::clamp(_13865 / _354._m29[_18472]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18595 = _13954;
                                    }
                                    float _13761 = _13865 * 10.0;
                                    bool _13763 = _13761 < 1.0;
                                    bool _13770;
                                    if (_13763)
                                    {
                                        _13770 = _13885 < _354._m29[_18472]._m3;
                                    }
                                    else
                                    {
                                        _13770 = _13763;
                                    }
                                    float _18605;
                                    if (_13770)
                                    {
                                        float4 _13979 = _354._m29[_18472]._m7[_13885] * float4(_3971._m0 + (_10894 * _354._m29[_18472]._m2[_13885 / 4][spvSMod(_13885, 4)]), 1.0);
                                        float _13982 = _13979.x * 0.5;
                                        float _13983 = _13982 + 0.5;
                                        float _13986 = _13979.y * 0.5;
                                        float _13987 = 0.5 - _13986;
                                        float _13989 = _13979.z;
                                        float3 _13990 = float3(_13983, _13987, _13989);
                                        float _14007 = fast::min(fast::min(_13983, _13987), fast::min(0.5 - _13982, _13986 + 0.5)) - _13864;
                                        float _18606;
                                        if (_14007 >= 0.0)
                                        {
                                            float _14055 = float(_354._m29[_18472]._m4 + _13885);
                                            int _18600;
                                            float _18601;
                                            _18601 = 0.0;
                                            _18600 = -1;
                                            float _18612;
                                            for (; _18600 <= 1; _18601 = _18612, _18600++)
                                            {
                                                _18612 = _18601;
                                                for (int _18610 = -1; _18610 <= 1; )
                                                {
                                                    float4 _14082 = float4(_13990.xy + (float2(float(_18600), float(_18610)) * _13736), _14055, _13989);
                                                    _18612 += _1789.sample_compare(_1789Smplr, _14082.xy, uint(rint(_14082.z)), _13989);
                                                    _18610++;
                                                    continue;
                                                }
                                            }
                                            float _14096 = _18601 * 0.111111111938953399658203125;
                                            float _18602;
                                            if (((_18592 + 2) == _354._m29[_18472]._m3) && _13891)
                                            {
                                                _18602 = mix(1.0, _14096, fast::clamp(_14007 / _354._m29[_18472]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18602 = _14096;
                                            }
                                            _18606 = mix(_18602, _18595, _13761);
                                        }
                                        else
                                        {
                                            float _18607;
                                            if (_13891)
                                            {
                                                _18607 = mix(1.0, _18595, _13761);
                                            }
                                            else
                                            {
                                                _18607 = _18595;
                                            }
                                            _18606 = _18607;
                                        }
                                        _18605 = _18606;
                                    }
                                    else
                                    {
                                        _18605 = _18595;
                                    }
                                    _18617 = _18605;
                                    _18608 = true;
                                    break;
                                }
                                else
                                {
                                    _18617 = _18621;
                                    _18608 = false;
                                    break;
                                }
                            }
                            if (_18608)
                            {
                                _18616 = _18617;
                                break;
                            }
                            _18616 = 1.0;
                            break;
                        } while(false);
                        float _13570 = _18656 * _18616;
                        if (_13570 <= 0.0)
                        {
                            _20188 = _18616;
                            _20033 = _18474;
                            _20032 = _18473;
                            continue;
                        }
                        bool _13576 = !_13502;
                        bool _13582;
                        if (_13576)
                        {
                            _13582 = _354._m19 != 0;
                        }
                        else
                        {
                            _13582 = _13576;
                        }
                        bool _13588;
                        if (_13582)
                        {
                            _13588 = _4626 != 0.0;
                        }
                        else
                        {
                            _13588 = _13582;
                        }
                        float _18754;
                        if (_13588 && (_13640 > 0.0))
                        {
                            float _18709;
                            do
                            {
                                float3 _14134 = fast::normalize(float3(dot(_13524, _3971._m4), dot(_13524, _3971._m5), dot(_13524, _3971._m3)));
                                float2 _14147 = ((_14134.xy / float2(fast::max(_14134.z, 0.100000001490116119384765625))) * _4626) * _4626;
                                float _14153 = length(_14147) / exp2(_3988.y);
                                float _14255 = fast::clamp((_14153 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14255 <= 0.0)
                                {
                                    _18709 = 1.0;
                                    break;
                                }
                                float3 _14262 = float3(_18068, 1.0);
                                float4 _14264 = _1031.sample(_1031Smplr, _14262.xy, uint(rint(_14262.z)), level(_3988.y));
                                float _14265 = _14264.w;
                                float _14166 = 1.0 - _14265;
                                float _14169 = _14255 * _14166;
                                float _14186 = fast::clamp(ceil(((_14153 * _14169) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                float3 _14203 = float3((_14147 * _14169) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _14166) / float3(_14186);
                                float _18704;
                                float3 _18707;
                                _18707 = float3(_18068, _14265);
                                _18704 = 0.0;
                                int _18703 = 0;
                                for (;;)
                                {
                                    bool _14215 = _18703 < int(_14186);
                                    bool _14221;
                                    if (_14215)
                                    {
                                        _14221 = (_18704 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14221 = _14215;
                                    }
                                    if (_14221)
                                    {
                                        float3 _14225 = _18707 + _14203;
                                        float3 _14272 = float3(_14225.xy, 1.0);
                                        _18707 = _14225;
                                        _18704 = fast::max(_18704, _1031.sample(_1031Smplr, _14272.xy, uint(rint(_14272.z)), level(_3988.y)).w - _14225.z);
                                        _18703++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18709 = fast::clamp(1.0 - (_18704 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13600 = _13570 * mix(1.0, _18709, _13640);
                            if (_13600 <= 0.0)
                            {
                                _20188 = _18616;
                                _20033 = _18474;
                                _20032 = _18473;
                                continue;
                            }
                            _18754 = _13600;
                        }
                        else
                        {
                            _18754 = _13570;
                        }
                        float3 _14295 = (_354._m29[_18472]._m1.xyz * _354._m29[_18472]._m1.w) * _354._m13;
                        float3 _14308 = powr(fast::max(mix(float3(dot(_14295, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14295, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _20188 = _18616;
                        _20033 = _18474 + ((_14308 * _18589) * _18754);
                        _20032 = _18473 + (((_14308 * _18754) * _17724.xyz) * powr(fast::max(0.0, dot(fast::normalize(_13524 + _3976), _18403)), _18402.w));
                    }
                    _18481 = _18473;
                    _18476 = _18474;
                    _18475 = _10948;
                }
                else
                {
                    _18481 = float3(0.0);
                    _18476 = float3(0.0);
                    _18475 = float3(0.0);
                }
                float3 _18490;
                float3 _18491;
                float3 _18492;
                if (_10471 > 0.0)
                {
                    float3 _10509 = float3(_10471);
                    bool _14360;
                    if (_3910)
                    {
                        _14360 = (_1055._m7 & 120) == 0;
                    }
                    else
                    {
                        _14360 = _3910;
                    }
                    float3 _14363 = fast::normalize(_3971._m1);
                    float3 _18478;
                    _18478 = float3(0.0);
                    float3 _20034;
                    for (int _18477 = 0; _18477 < _354._m27; _18478 = _20034, _18477++)
                    {
                        float _14376 = dot(_354._m29[_18477]._m0.xyz, _14363);
                        float _18567;
                        if (_14360)
                        {
                            _18567 = fast::max(0.0, _14376);
                        }
                        else
                        {
                            _18567 = abs(_14376);
                        }
                        if (_18567 <= 0.0)
                        {
                            _20034 = _18478;
                            continue;
                        }
                        float _18569;
                        if (_354._m29[_18477]._m5 > 0.0)
                        {
                            _18569 = mix(1.0, _1673.sample(_1673Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18477]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18569 = 1.0;
                        }
                        float _18582;
                        if (_18569 > 0.0)
                        {
                            float _18572;
                            do
                            {
                                int _14492 = _354._m29[_18477]._m3 - 1;
                                if (_14492 < 0)
                                {
                                    _18572 = 1.0;
                                    break;
                                }
                                float4 _14573 = _354._m29[_18477]._m7[_14492] * float4(_3971._m0 + (_14363 * _354._m29[_18477]._m2[_14492 / 4][spvSMod(_14492, 4)]), 1.0);
                                float _14576 = _14573.x * 0.5;
                                float _14577 = _14576 + 0.5;
                                float _14580 = _14573.y * 0.5;
                                float _14581 = 0.5 - _14580;
                                float _14583 = _14573.z;
                                float _14601 = fast::min(fast::min(_14577, _14581), fast::min(0.5 - _14576, _14580 + 0.5)) - ((float2(1.0) / float2(int3(_1789.get_width(), _1789.get_height(), _1789.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14601, 0.0) || _14601 < 0.0))
                                {
                                    _18572 = 1.0;
                                    break;
                                }
                                float4 _14528 = float4(_14577, _14581, float(_354._m29[_18477]._m4 + _14492), _14583);
                                float _14530 = _1789.sample_compare(_1789Smplr, _14528.xy, uint(rint(_14528.z)), _14583);
                                float _18571;
                                if (_354._m29[_18477]._m6 > 0.0)
                                {
                                    _18571 = mix(1.0, _14530, fast::clamp(_14601 / _354._m29[_18477]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18571 = _14530;
                                }
                                _18572 = _18571;
                                break;
                            } while(false);
                            _18582 = _18569 * _18572;
                        }
                        else
                        {
                            _18582 = _18569;
                        }
                        float3 _14623 = (_354._m29[_18477]._m1.xyz * _354._m29[_18477]._m1.w) * _354._m13;
                        _20034 = _18478 + ((powr(fast::max(mix(float3(dot(_14623, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14623, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18567) * _18582);
                    }
                    _18492 = mix(_18475, _3971._m9, _10509);
                    _18491 = mix(_18476, _3971._m10 + _18478, _10509);
                    _18490 = _18481 * (1.0 - _10471);
                }
                else
                {
                    _18492 = _18475;
                    _18491 = _18476;
                    _18490 = _18481;
                }
                float4 _4440 = out.m_3905;
                float3 _14657 = powr(fast::max((powr(fast::max(_4440.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18492 + _18491, float3(_1055._m19))) + (_18490 * _1055._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3905.x = _14657.x;
                out.m_3905.y = _14657.y;
                out.m_3905.z = _14657.z;
            }
            if ((_1055._m14 & 262144) == 262144)
            {
                float4 _4465 = out.m_3905;
                float3 _4467 = _4465.xyz + (_18094.xyz * _1055._m20);
                out.m_3905.x = _4467.x;
                out.m_3905.y = _4467.y;
                out.m_3905.z = _4467.z;
            }
            float4 _4475 = out.m_3905;
            float4 _18565;
            do
            {
                float _14785 = _354._m6.w * _354._m34;
                float3 _14859 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                float3 _14860 = -_14859;
                float _14812 = _14860.z;
                float _14816 = fast::min(_14812, _3971._m0.z);
                float _14820 = fast::max(_14812, _3971._m0.z);
                float _14823 = _14820 - _14816;
                float _18542;
                if (_14823 > 1.0)
                {
                    _18542 = ((fast::min(_14820, _354._m35) - fast::min(_14816, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_14816, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_14820, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _14823;
                }
                else
                {
                    _18542 = exp((-fast::max((0.5 * (_14816 + _14820)) - _354._m35, 0.0)) / _354._m37);
                }
                float _14799 = _14785 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3981 * mix(_18542, 1.0, _354._m36));
                float _18547;
                do
                {
                    if (_354._m6.w <= 0.0)
                    {
                        _18547 = 0.0;
                        break;
                    }
                    float _18543;
                    do
                    {
                        if (_354._m28.y <= 0.0)
                        {
                            _18543 = 0.0;
                            break;
                        }
                        _18543 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_14860, _3971._m0));
                        break;
                    } while(false);
                    float _18546;
                    do
                    {
                        if (_354._m7.w <= 0.0)
                        {
                            _18546 = 0.0;
                            break;
                        }
                        float _18545;
                        _18545 = 0.0;
                        for (int _18544 = 0; _18544 < 16; )
                        {
                            float2 _15027 = mix(_14860.xy, _3971._m0.xy, float2((float(_18544) + 0.5) * 0.0625));
                            float2 _15038 = fast::min(_15027 - _354._m8.xy, _354._m8.zw - _15027);
                            _18545 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_15038.x, _15038.y)));
                            _18544++;
                            continue;
                        }
                        _18546 = 1.0 - exp(-(((_18545 * 0.375) * distance(_14860.xy, _3971._m0.xy)) / _354._m7.w));
                        break;
                    } while(false);
                    _18547 = _354._m6.w * fast::max(_18543, _18546);
                    break;
                } while(false);
                float _18554;
                if ((_1055._m14 & 16777216) == 16777216)
                {
                    _18554 = 1.0 - smoothstep(_1055._m24, _1055._m25, _3981);
                }
                else
                {
                    _18554 = 1.0;
                }
                if ((_1055._m14 & 67108864) == 67108864)
                {
                    float3 _14699 = mix(_4475.xyz, _354._m6.xyz, float3(_14799));
                    float4 _17966;
                    _17966.x = _14699.x;
                    _17966.y = _14699.y;
                    _17966.z = _14699.z;
                    float3 _15078 = fast::normalize(_3971._m0 + _14859);
                    float4 _15112 = _926.sample(_926Smplr, float3(-_15078.x, _15078.yz));
                    float _15135 = fast::max(dot(_15078, _354._m31.xyz), 0.0);
                    float _15139 = 1.0 - abs(_15078.z);
                    float _18560;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18560 = 0.0;
                            break;
                        }
                        float3 _15194 = fast::normalize(_15078);
                        float _15196 = _15194.z;
                        float _18559;
                        if (_15196 > 0.0)
                        {
                            _18559 = fast::clamp((fast::max(_354._m35 - _14812, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14812, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15196 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18559 = 1.0;
                        }
                        _18560 = (_14785 * (1.0 - smoothstep(0.0, _354._m7.z, _15196))) * mix(_18559, 1.0, _354._m36);
                        break;
                    } while(false);
                    _18565 = float4(mix(_17966.xyz, mix((_15112.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15135 * _15135) * _15135) * _15135) * _15139) * _15139) + (0.5 * powr(_15135, 64.0)))), _354._m6.xyz, float3(fast::max(_18560, _354._m6.w * _354._m30.w))), float3(_18547)), _4475.w * _18554);
                    break;
                }
                float4 _18566;
                if (_1055._m26 < 0.0)
                {
                    float3 _14736 = mix(_4475.xyz, _354._m6.xyz, float3(_14799));
                    float4 _17988 = _4475;
                    _17988.x = _14736.x;
                    _17988.y = _14736.y;
                    _17988.z = _14736.z;
                    float3 _15279 = fast::normalize(_3971._m0 + _14859);
                    float4 _15313 = _926.sample(_926Smplr, float3(-_15279.x, _15279.yz));
                    float _15336 = fast::max(dot(_15279, _354._m31.xyz), 0.0);
                    float _15340 = 1.0 - abs(_15279.z);
                    float _18556;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18556 = 0.0;
                            break;
                        }
                        float3 _15395 = fast::normalize(_15279);
                        float _15397 = _15395.z;
                        float _18555;
                        if (_15397 > 0.0)
                        {
                            _18555 = fast::clamp((fast::max(_354._m35 - _14812, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14812, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15397 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18555 = 1.0;
                        }
                        _18556 = (_14785 * (1.0 - smoothstep(0.0, _354._m7.z, _15397))) * mix(_18555, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _14749 = mix(_17988.xyz, mix((_15313.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15336 * _15336) * _15336) * _15336) * _15340) * _15340) + (0.5 * powr(_15336, 64.0)))), _354._m6.xyz, float3(fast::max(_18556, _354._m6.w * _354._m30.w))), float3(_18547));
                    float4 _18001 = _17988;
                    _18001.x = _14749.x;
                    _18001.y = _14749.y;
                    _18001.z = _14749.z;
                    _18566 = _18001;
                }
                else
                {
                    _18566 = mix(float4(_1055._m26, _1055._m26, _1055._m26, _1055._m27), _4475, float4(((1.0 - _14799) * (1.0 - _18547)) * _18554));
                }
                _18565 = _18566;
                break;
            } while(false);
            out.m_3905 = _18565;
        }
        if (_354._m26 == 1)
        {
            float3 _19395;
            do
            {
                int3 _15524 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                int _15551 = (((((_15524.z * int(_354._m5._m3.y)) + _15524.y) * int(_354._m5._m3.x)) + _15524.x) * 2) + 1;
                if (_1407._m0[_15551] < 3)
                {
                    _19395 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1407._m0[_15551] < 6)
                    {
                        _19395 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1407._m0[_15551] < 9)
                        {
                            _19395 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19395 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3905.x = _19395.x;
            out.m_3905.y = _19395.y;
            out.m_3905.z = _19395.z;
        }
        break;
    } while(false);
    return out;
}


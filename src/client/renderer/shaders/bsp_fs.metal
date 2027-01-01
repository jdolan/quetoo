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

struct _344
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _349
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

struct _351
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _344 _m5;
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
    _349 _m29[2];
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

struct _1052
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

struct _1366
{
    int _m0[1];
};

struct _1383
{
    int _m0[1];
};

struct _3113
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3115
{
    int _m0;
    _3113 _m1[1];
};

struct _3145
{
    int _m0;
    _3113 _m1[1];
};

struct _3152
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18591 = {};
constant float3 _18595 = {};
constant float4 _18605 = {};
constant float4 _21015 = {};

constant spvUnsafeArray<float2, 16> _2461 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3956 [[color(0)]];
    float m_3944 [[color(1)]];
};

struct main0_in
{
    float3 m_4022_m0 [[user(locn0)]];
    float3 m_4022_m1 [[user(locn1)]];
    float3 m_4022_m2 [[user(locn2)]];
    float3 m_4022_m3 [[user(locn3)]];
    float3 m_4022_m4 [[user(locn4)]];
    float3 m_4022_m5 [[user(locn5)]];
    float2 m_4022_m6 [[user(locn6)]];
    float3 m_4022_m7 [[user(locn7)]];
    float4 m_4022_m8 [[user(locn8)]];
    float3 m_4022_m9 [[user(locn9)]];
    float3 m_4022_m10 [[user(locn10)]];
    float m_4022_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _351& _353 [[buffer(0)]], constant _3152& _3154 [[buffer(1)]], constant _1052& _1054 [[buffer(2)]], const device _3115& _3117 [[buffer(3)]], const device _3145& _3147 [[buffer(4)]], const device _1366& _1368 [[buffer(5)]], const device _1383& _1385 [[buffer(6)]], texture2d_array<float> _1030 [[texture(0)]], depth2d<float> _2194 [[texture(1)]], depth2d<float> _2205 [[texture(2)]], depth2d<float> _2216 [[texture(3)]], depth2d<float> _2227 [[texture(4)]], depth2d<float> _2238 [[texture(5)]], depth2d<float> _2245 [[texture(6)]], texture3d<float> _1442 [[texture(7)]], texture3d<float> _1457 [[texture(8)]], texturecube<float> _925 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], texture2d<float> _4303 [[texture(12)]], texture2d_array<float> _4003 [[texture(13)]], depth2d_array<float> _1752 [[texture(14)]], texture2d<float> _1636 [[texture(15)]], sampler _1030Smplr [[sampler(0)]], sampler _2194Smplr [[sampler(1)]], sampler _2205Smplr [[sampler(2)]], sampler _2216Smplr [[sampler(3)]], sampler _2227Smplr [[sampler(4)]], sampler _2238Smplr [[sampler(5)]], sampler _2245Smplr [[sampler(6)]], sampler _1442Smplr [[sampler(7)]], sampler _1457Smplr [[sampler(8)]], sampler _925Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _4303Smplr [[sampler(12)]], sampler _4003Smplr [[sampler(13)]], sampler _1752Smplr [[sampler(14)]], sampler _1636Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _4022 = {};
    _4022._m0 = in.m_4022_m0;
    _4022._m1 = in.m_4022_m1;
    _4022._m2 = in.m_4022_m2;
    _4022._m3 = in.m_4022_m3;
    _4022._m4 = in.m_4022_m4;
    _4022._m5 = in.m_4022_m5;
    _4022._m6 = in.m_4022_m6;
    _4022._m7 = in.m_4022_m7;
    _4022._m8 = in.m_4022_m8;
    _4022._m9 = in.m_4022_m9;
    _4022._m10 = in.m_4022_m10;
    _4022._m11 = in.m_4022_m11;
    do
    {
        out.m_3944 = gl_FragCoord.z;
        if (_353._m25 != 0)
        {
            out.m_3956 = float4(1.0);
            break;
        }
        bool _3961 = _1054._m13 == 0;
        bool _3969;
        if (_3961)
        {
            _3969 = (_1054._m7 & 24576) != 0;
        }
        else
        {
            _3969 = _3961;
        }
        bool _3976;
        if (_3969)
        {
            _3976 = (_1054._m7 & 112) == 0;
        }
        else
        {
            _3976 = _3969;
        }
        bool _3982;
        if (_3976)
        {
            _3982 = _3154._m2 >= 0;
        }
        else
        {
            _3982 = _3976;
        }
        if (_3982)
        {
            float2 _3993 = gl_FragCoord.xy / float2(_353._m0.zw);
            float2 _20543;
            if (_3154._m3 != 0)
            {
                float2 _17965 = _3993;
                _17965.x = 1.0 - _3993.x;
                _20543 = _17965;
            }
            else
            {
                _20543 = _3993;
            }
            float3 _4011 = float3(_20543, float(_3154._m2));
            out.m_3956 = float4(_4003.sample(_4003Smplr, _4011.xy, uint(rint(_4011.z))).xyz, 1.0);
            break;
        }
        float _4678;
        float3 _4027 = fast::normalize(-_4022._m2);
        float _4032 = length(_4022._m2);
        float2 _4039;
        _4039.x = _1030.calculate_clamped_lod(_1030Smplr, _4022._m6);
        _4039.y = _1030.calculate_unclamped_lod(_1030Smplr, _4022._m6);
        float2 _18643;
        do
        {
            _4678 = _1054._m11;
            if (_4678 == 0.0)
            {
                _18643 = _4022._m6;
                break;
            }
            float _4877 = 1.0 - fast::clamp((_4032 - _353._m17) * 0.001953125, 0.0, 1.0);
            if (_4877 <= 0.0)
            {
                _18643 = _4022._m6;
                break;
            }
            float3 _4710 = fast::normalize(_4027 * float3x3(_4022._m4, _4022._m5, _4022._m3));
            float2 _4723 = ((_4710.xy / float2(fast::max(_4710.z, 0.100000001490116119384765625))) * _4678) * _4678;
            float _4729 = length(_4723) / exp2(_4039.y);
            float _4733 = fast::clamp((_4729 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4877;
            if (_4733 <= 0.0)
            {
                _18643 = _4022._m6;
                break;
            }
            float _4753 = fast::clamp(ceil(((_4729 * _4733) * 2.0) * _353._m20), 1.0, 64.0 * _353._m20);
            float2 _4763 = (_4723 * _4733) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy));
            float2 _4766 = _4763 / float2(_4753);
            float _4768 = 1.0 / _4753;
            float2 _4778 = _4022._m6 + (_4763 * (1.0 - _1054._m12));
            float3 _4902 = float3(_4778, 1.0);
            float _4895 = 1.0 - _1030.sample(_1030Smplr, _4902.xy, uint(rint(_4902.z)), level(_4039.y)).w;
            float _18629;
            float _18630;
            float _18633;
            float _18635;
            float2 _18639;
            float2 _18641;
            float2 _18641_copy;
            _18641 = _4778;
            _18639 = _4778;
            _18635 = 0.0;
            _18633 = _4895;
            _18630 = _4895;
            _18629 = 0.0;
            for (int _18628 = 0; (_18628 < int(_4753)) && (_18629 < _18630); )
            {
                float2 _4802 = _18641 - _4766;
                float3 _4920 = float3(_4802, 1.0);
                _18641_copy = _18641;
                _18641 = _4802;
                _18639 = _18641_copy;
                _18635 = _18629;
                _18633 = _18630;
                _18630 = 1.0 - _1030.sample(_1030Smplr, _4920.xy, uint(rint(_4920.z)), level(_4039.y)).w;
                _18629 += _4768;
                _18628++;
                continue;
            }
            float _18632;
            float _18634;
            float _18636;
            float _18637;
            float2 _18638;
            float2 _18640;
            _18640 = _18641;
            _18638 = _18639;
            _18637 = _18629;
            _18636 = _18630;
            _18634 = _18635;
            _18632 = _18633;
            for (int _18631 = 0; _18631 < _353._m22; )
            {
                float2 _4823 = _18638 + _18640;
                float2 _4824 = _4823 * 0.5;
                float _4827 = _18634 + _18637;
                float _4828 = _4827 * 0.5;
                float3 _4938 = float3(_4824, 1.0);
                float _4931 = 1.0 - _1030.sample(_1030Smplr, _4938.xy, uint(rint(_4938.z)), level(_4039.y)).w;
                bool _4835 = _4828 < _4931;
                bool2 _21017 = bool2(_4835);
                _18640 = select(_4824, _18640, _21017);
                _18638 = select(_18638, _4824, _21017);
                _18637 = _4835 ? _18637 : _4828;
                _18636 = _4835 ? _18636 : _4931;
                _18634 = _4835 ? _4828 : _18634;
                _18632 = _4835 ? _4931 : _18632;
                _18631++;
                continue;
            }
            float _4851 = _18632 - _18634;
            _18643 = mix(_18638, _18640, float2(fast::clamp(_4851 / fast::max(_4851 - (_18636 - _18637), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3961)
        {
            float3 _4948 = float3(_18643, 0.0);
            float4 _4949 = _1030.sample(_1030Smplr, _4948.xy, uint(rint(_4948.z)));
            float4 _19745;
            if (_353._m26 == 2)
            {
                float3 _19743;
                do
                {
                    int3 _5009 = clamp(int3(floor(((_4022._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5036 = (((((_5009.z * int(_353._m5._m3.y)) + _5009.y) * int(_353._m5._m3.x)) + _5009.x) * 2) + 1;
                    if (_1368._m0[_5036] < 3)
                    {
                        _19743 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_5036] < 6)
                        {
                            _19743 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1368._m0[_5036] < 9)
                            {
                                _19743 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19743 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4958 = _19743 * (0.5 + dot(_4949.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17971 = _4949;
                _17971.x = _4958.x;
                _17971.y = _4958.y;
                _17971.z = _4958.z;
                _19745 = _17971;
            }
            else
            {
                _19745 = _4949;
            }
            out.m_3956 = _19745;
            out.m_3956 *= _4022._m8;
            float _5055 = _4032 - _353._m17;
            float _5057 = fast::clamp(_5055 * 0.0078125, 0.0, 1.0);
            float3 _19848;
            float3 _19849;
            float3 _19854;
            float4 _19869;
            float3 _19873;
            if (_5057 < 1.0)
            {
                float4 _19776;
                float3 _19777;
                if ((_1054._m13 & 131072) == 131072)
                {
                    float _5134 = powr(1.0 + _1054._m10, 4.0);
                    _19777 = fast::normalize(_4022._m3);
                    _19776 = float4(_19745.xyz * powr(8.0 / (_5134 + 2.0), 0.4545454680919647216796875), _5134);
                }
                else
                {
                    float3 _5196 = float3(_18643, 1.0);
                    float3 _5207 = float3(_1054._m9, _1054._m9, 1.0);
                    float3 _5230 = float3(_18643, 2.0);
                    float4 _5231 = _1030.sample(_1030Smplr, _5230.xy, uint(rint(_5230.z)));
                    float2 _5252;
                    _5252.x = _1030.calculate_clamped_lod(_1030Smplr, _18643);
                    _5252.y = _1030.calculate_unclamped_lod(_1030Smplr, _18643);
                    float _5274 = powr(1.0 + (_1054._m10 * _5231.w), 4.0);
                    _19777 = fast::normalize(float3x3(_4022._m4, _4022._m5, _4022._m3) * (((_1030.sample(_1030Smplr, _5196.xy, uint(rint(_5196.z))).xyz * 2.0) - float3(1.0)) * _5207));
                    _19776 = float4(_5231.xyz, _5274 * fast::min(1.0 / (1.0 + (_5274 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5196.xy, uint(rint(_5196.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5207), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5274 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _5196.xy, uint(rint(_5196.z)), level(fast::max(1.0, _5252.x))).xyz * 2.0) - float3(1.0)) * _5207), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5330 = powr(fast::max(_19776.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5183 = _5330.x;
                float4 _17978 = _19776;
                _17978.x = _5183;
                float _5185 = _5330.y;
                _17978.y = _5185;
                float _5187 = _5330.z;
                _17978.z = _5187;
                float _5338 = fract(sin(dot(_4022._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5069 = sin(_5338);
                float _5071 = cos(_5338);
                float3 _5453 = fast::normalize(_4022._m1);
                float _5474 = 0.5 * _5453.z;
                float4 _5512 = _1457.sample(_1457Smplr, _4022._m7);
                float4 _5519 = _1457.sample(_1457Smplr, _4022._m7);
                float _5484 = fast::max(0.25, _5512.y) * (1.0 - (_5519.x * _353._m16));
                float3 _19779;
                _19779 = float3(0.0);
                for (int _19778 = 0; _19778 < _353._m27; )
                {
                    float3 _5572 = (_353._m29[_19778]._m1.xyz * _353._m29[_19778]._m1.w) * _353._m13;
                    _19779 += (powr(fast::max(mix(float3(dot(_5572, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5572, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19778]._m0.z, 0.0));
                    _19778++;
                    continue;
                }
                float3 _5507 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _5453, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _5484, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5474)) + (((_19779 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5484), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5474));
                float3 _19791;
                float3 _19794;
                if (_353._m23 == 0)
                {
                    int3 _5613 = clamp(int3(floor(((_4022._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _5634 = ((((_5613.z * int(_353._m5._m3.y)) + _5613.y) * int(_353._m5._m3.x)) + _5613.x) * 2;
                    int _5640 = _5634 + 1;
                    float3 _19792;
                    float3 _19795;
                    _19795 = float3(0.0);
                    _19792 = float3(0.0);
                    float3 _20511;
                    float3 _20512;
                    for (int _19780 = 0; _19780 < _1368._m0[_5640]; _19795 = _20512, _19792 = _20511, _19780++)
                    {
                        int _5383 = _1368._m0[_5634] + _19780;
                        do
                        {
                            float3 _5680 = _3117._m1[_1385._m0[_5383]]._m0.xyz - _4022._m0;
                            float _5689 = fast::clamp(1.0 - (length(_5680) / _3117._m1[_1385._m0[_5383]]._m0.w), 0.0, 1.0);
                            if (_5689 <= 0.0)
                            {
                                _20512 = _19795;
                                _20511 = _19792;
                                break;
                            }
                            float3 _5703 = fast::normalize(_353._m2 * float4(_5680, 0.0)).xyz;
                            bool _5714 = _1054._m13 != 0;
                            float _5718 = dot(_5703, _19777);
                            float _20327;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _5714)
                            {
                                _20327 = abs(_5718);
                            }
                            else
                            {
                                _20327 = fast::max(0.0, _5718);
                            }
                            if ((_5689 * _20327) <= 0.0)
                            {
                                _20512 = _19795;
                                _20511 = _19792;
                                break;
                            }
                            float3 _5810 = (_3117._m1[_1385._m0[_5383]]._m1.xyz * _3117._m1[_1385._m0[_5383]]._m1.w) * _353._m13;
                            float3 _5823 = powr(fast::max(mix(float3(dot(_5810, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5810, float3(_353._m14)) * _5689, float3(0.0)), float3(2.2000000476837158203125));
                            float _20385;
                            do
                            {
                                if (_3117._m1[_1385._m0[_5383]]._m2.x < 0.0)
                                {
                                    _20385 = 1.0;
                                    break;
                                }
                                float2 _5886 = float2(int2(_2194.get_width(), _2194.get_height()));
                                float2 _5893 = _3117._m1[_1385._m0[_5383]]._m2 / _5886;
                                float3 _5903 = _4022._m0 - _3117._m1[_1385._m0[_5383]]._m0.xyz;
                                float _5915 = ((_3117._m1[_1385._m0[_5383]]._m0.w * 3.0) * (length(_5903) / _3117._m1[_1385._m0[_5383]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5937 = (_4022._m0 + ((_4022._m1 * _5915) * (1.0 - fast::max(dot(_4022._m1, fast::normalize(-_5903)), 0.0)))) - _3117._m1[_1385._m0[_5383]]._m0.xyz;
                                float _5943 = length(_5937) / _3117._m1[_1385._m0[_5383]]._m0.w;
                                float3 _6074 = abs(_5937);
                                float _6076 = _6074.x;
                                float _6078 = _6074.y;
                                bool _6079 = _6076 >= _6078;
                                bool _6087;
                                if (_6079)
                                {
                                    _6087 = _6076 >= _6074.z;
                                }
                                else
                                {
                                    _6087 = _6079;
                                }
                                int _20330;
                                if (_6087)
                                {
                                    _20330 = (_5937.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6113 = _6078 >= _6076;
                                    bool _6121;
                                    if (_6113)
                                    {
                                        _6121 = _6078 >= _6074.z;
                                    }
                                    else
                                    {
                                        _6121 = _6113;
                                    }
                                    int _20332;
                                    if (_6121)
                                    {
                                        _20332 = (_5937.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20332 = (_5937.z > 0.0) ? 4 : 5;
                                    }
                                    _20330 = _20332;
                                }
                                float3 _20335;
                                float3 _20340;
                                if (_20330 == 0)
                                {
                                    _20340 = float3(0.0, -1.0, 0.0);
                                    _20335 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20336;
                                    float3 _20341;
                                    if (_20330 == 1)
                                    {
                                        _20341 = float3(0.0, -1.0, 0.0);
                                        _20336 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20337;
                                        float3 _20342;
                                        if (_20330 == 2)
                                        {
                                            _20342 = float3(0.0, 0.0, 1.0);
                                            _20337 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6185 = _20330 == 3;
                                            float3 _20338;
                                            if (_6185)
                                            {
                                                _20338 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20338 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20330 == 4));
                                            }
                                            _20342 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6185));
                                            _20337 = _20338;
                                        }
                                        _20341 = _20342;
                                        _20336 = _20337;
                                    }
                                    _20340 = _20341;
                                    _20335 = _20336;
                                }
                                float2 _5955 = float2(0.5) / _5886;
                                float2 _5958 = _5893 + _5955;
                                float2 _5964 = (_5893 + float2(0.03125)) - _5955;
                                float _5971 = _5689 * fast::clamp(1.0 - (_4032 * 0.00048828125), 0.0, 1.0);
                                int _20345;
                                if (_5971 > 0.300000011920928955078125)
                                {
                                    _20345 = 1;
                                }
                                else
                                {
                                    _20345 = (_5971 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5984 = max(1, (_353._m18 / _20345));
                                float _20347;
                                _20347 = 0.0;
                                float _6058;
                                for (int _20346 = 0; _20346 < _5984; _20347 = _6058, _20346++)
                                {
                                    float3 _6030 = _5937 + (((_20335 * ((_5071 * _2461[_20346].x) - (_5069 * _2461[_20346].y))) - (_20340 * ((_5069 * _2461[_20346].x) + (_5071 * _2461[_20346].y)))) * _5915);
                                    float3 _6202 = abs(_6030);
                                    float _6204 = _6202.x;
                                    float _6206 = _6202.y;
                                    bool _6207 = _6204 >= _6206;
                                    bool _6215;
                                    if (_6207)
                                    {
                                        _6215 = _6204 >= _6202.z;
                                    }
                                    else
                                    {
                                        _6215 = _6207;
                                    }
                                    float _20348;
                                    float _20353;
                                    float _20358;
                                    int _20363;
                                    if (_6215)
                                    {
                                        bool _6221 = _6030.x > 0.0;
                                        float _20349;
                                        if (_6221)
                                        {
                                            _20349 = -_6030.z;
                                        }
                                        else
                                        {
                                            _20349 = _6030.z;
                                        }
                                        _20363 = _6221 ? 0 : 1;
                                        _20358 = _6204;
                                        _20353 = -_6030.y;
                                        _20348 = _20349;
                                    }
                                    else
                                    {
                                        bool _6241 = _6206 >= _6204;
                                        bool _6249;
                                        if (_6241)
                                        {
                                            _6249 = _6206 >= _6202.z;
                                        }
                                        else
                                        {
                                            _6249 = _6241;
                                        }
                                        float _20350;
                                        float _20355;
                                        float _20360;
                                        int _20365;
                                        if (_6249)
                                        {
                                            bool _6255 = _6030.y > 0.0;
                                            float _20356;
                                            if (_6255)
                                            {
                                                _20356 = _6030.z;
                                            }
                                            else
                                            {
                                                _20356 = -_6030.z;
                                            }
                                            _20365 = _6255 ? 2 : 3;
                                            _20360 = _6206;
                                            _20355 = _20356;
                                            _20350 = _6030.x;
                                        }
                                        else
                                        {
                                            bool _6273 = _6030.z > 0.0;
                                            float _20352;
                                            if (_6273)
                                            {
                                                _20352 = _6030.x;
                                            }
                                            else
                                            {
                                                _20352 = -_6030.x;
                                            }
                                            _20365 = _6273 ? 4 : 5;
                                            _20360 = _6202.z;
                                            _20355 = -_6030.y;
                                            _20350 = _20352;
                                        }
                                        _20363 = _20365;
                                        _20358 = _20360;
                                        _20353 = _20355;
                                        _20348 = _20350;
                                    }
                                    float2 _6298 = (float2(_20348, _20353) / float2(2.0 * _20358)) + float2(0.5);
                                    _6298.y = 1.0 - _6298.y;
                                    float3 _6054 = float3(fast::clamp(_5893 + (_6298 * float2(0.03125)), _5958, _5964), _5943);
                                    float _20368;
                                    do
                                    {
                                        if (_20363 == 0)
                                        {
                                            _20368 = _2194.sample_compare(_2194Smplr, _6054.xy, _5943);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20363 == 1)
                                            {
                                                _20368 = _2205.sample_compare(_2205Smplr, _6054.xy, _5943);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20363 == 2)
                                                {
                                                    _20368 = _2216.sample_compare(_2216Smplr, _6054.xy, _5943);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20363 == 3)
                                                    {
                                                        _20368 = _2227.sample_compare(_2227Smplr, _6054.xy, _5943);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20363 == 4)
                                                        {
                                                            _20368 = _2238.sample_compare(_2238Smplr, _6054.xy, _5943);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20368 = _2245.sample_compare(_2245Smplr, _6054.xy, _5943);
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
                                    _6058 = _20347 + _20368;
                                }
                                _20385 = _20347 / float(_5984);
                                break;
                            } while(false);
                            if (_20385 <= 0.0)
                            {
                                _20512 = _19795;
                                _20511 = _19792;
                                break;
                            }
                            bool _5751 = !_5714;
                            bool _5757;
                            if (_5751)
                            {
                                _5757 = _353._m19 != 0;
                            }
                            else
                            {
                                _5757 = _5751;
                            }
                            float _20498;
                            if (_5757)
                            {
                                float _20465;
                                do
                                {
                                    float3 _6392 = fast::normalize(float3(dot(_5703, _4022._m4), dot(_5703, _4022._m5), dot(_5703, _4022._m3)));
                                    float2 _6405 = ((_6392.xy / float2(fast::max(_6392.z, 0.100000001490116119384765625))) * _4678) * _4678;
                                    float _6411 = length(_6405) / exp2(_4039.y);
                                    float _6513 = fast::clamp((_6411 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6513 <= 0.0)
                                    {
                                        _20465 = 1.0;
                                        break;
                                    }
                                    float3 _6520 = float3(_18643, 1.0);
                                    float4 _6522 = _1030.sample(_1030Smplr, _6520.xy, uint(rint(_6520.z)), level(_4039.y));
                                    float _6523 = _6522.w;
                                    float _6424 = 1.0 - _6523;
                                    float _6427 = _6513 * _6424;
                                    float _6444 = fast::clamp(ceil(((_6411 * _6427) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _6461 = float3((_6405 * _6427) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _6424) / float3(_6444);
                                    float _20460;
                                    float3 _20463;
                                    _20463 = float3(_18643, _6523);
                                    _20460 = 0.0;
                                    int _20459 = 0;
                                    for (;;)
                                    {
                                        bool _6473 = _20459 < int(_6444);
                                        bool _6479;
                                        if (_6473)
                                        {
                                            _6479 = (_20460 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6479 = _6473;
                                        }
                                        if (_6479)
                                        {
                                            float3 _6483 = _20463 + _6461;
                                            float3 _6530 = float3(_6483.xy, 1.0);
                                            _20463 = _6483;
                                            _20460 = fast::max(_20460, _1030.sample(_1030Smplr, _6530.xy, uint(rint(_6530.z)), level(_4039.y)).w - _6483.z);
                                            _20459++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20465 = fast::clamp(1.0 - (_20460 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5764 = _20385 * _20465;
                                if (_5764 <= 0.0)
                                {
                                    _20512 = _19795;
                                    _20511 = _19792;
                                    break;
                                }
                                _20498 = _5764;
                            }
                            else
                            {
                                _20498 = _20385;
                            }
                            float _6552 = fast::max(0.0, _5718);
                            float3 _6557 = fast::normalize(_5703 + _4027);
                            float _6570 = fast::max(0.0, dot(_4027, _19777));
                            float _6572 = _19776.w + 2.0;
                            float _6573 = 2.0 / _6572;
                            float _6579 = 1.0 - _6573;
                            float _6632 = 1.0 - fast::clamp(fast::max(0.0, dot(_6557, _4027)), 0.0, 1.0);
                            float _6635 = _6632 * _6632;
                            _20512 = _19795 + ((_5823 * _20327) * _20498);
                            _20511 = _19792 + (((_5823 * _20498) * (_17978.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5183, fast::max(_5185, _5187)), 0.0, 1.0)) - _17978.xyz) * ((_6635 * _6635) * _6632)))) * ((((_6572 * 0.5) * powr(fast::max(0.0, dot(_6557, _19777)), _19776.w)) * (0.5 / fast::max((_6570 * sqrt(((_6552 * _6552) * _6579) + _6573)) + (_6552 * sqrt(((_6570 * _6570) * _6579) + _6573)), 9.9999997473787516355514526367188e-05))) * _6552));
                            break;
                        } while(false);
                    }
                    _19794 = _19795;
                    _19791 = _19792;
                }
                else
                {
                    _19794 = float3(0.0);
                    _19791 = float3(0.0);
                }
                float3 _19790;
                float3 _19793;
                _19793 = _19794;
                _19790 = _19791;
                spvUnsafeArray<uint4, 4> _5351;
                float3 _20732;
                float3 _20733;
                for (int _19781 = 0; _19781 < _3147._m0; _19793 = _20733, _19790 = _20732, _19781++)
                {
                    _5351[0] = _3154._m1[0u];
                    _5351[1] = _3154._m1[1u];
                    _5351[2] = _3154._m1[2u];
                    _5351[3] = _3154._m1[3u];
                    if ((_5351[_19781 >> 7][(_19781 >> 5) & 3] & (1u << uint(_19781 & 31))) != 0u)
                    {
                        float3 _20294;
                        float3 _20295;
                        do
                        {
                            float3 _6704 = _3147._m1[_19781]._m0.xyz - _4022._m0;
                            float _6713 = fast::clamp(1.0 - (length(_6704) / _3147._m1[_19781]._m0.w), 0.0, 1.0);
                            if (_6713 <= 0.0)
                            {
                                _20295 = _19793;
                                _20294 = _19790;
                                break;
                            }
                            float3 _6727 = fast::normalize(_353._m2 * float4(_6704, 0.0)).xyz;
                            bool _6738 = _1054._m13 != 0;
                            float _6742 = dot(_6727, _19777);
                            float _20110;
                            if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _6738)
                            {
                                _20110 = abs(_6742);
                            }
                            else
                            {
                                _20110 = fast::max(0.0, _6742);
                            }
                            if ((_6713 * _20110) <= 0.0)
                            {
                                _20295 = _19793;
                                _20294 = _19790;
                                break;
                            }
                            float3 _6834 = (_3147._m1[_19781]._m1.xyz * _3147._m1[_19781]._m1.w) * _353._m13;
                            float3 _6847 = powr(fast::max(mix(float3(dot(_6834, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6834, float3(_353._m14)) * _6713, float3(0.0)), float3(2.2000000476837158203125));
                            float _20168;
                            do
                            {
                                if (_3147._m1[_19781]._m2.x < 0.0)
                                {
                                    _20168 = 1.0;
                                    break;
                                }
                                float2 _6910 = float2(int2(_2194.get_width(), _2194.get_height()));
                                float2 _6917 = _3147._m1[_19781]._m2 / _6910;
                                float3 _6927 = _4022._m0 - _3147._m1[_19781]._m0.xyz;
                                float _6939 = ((_3147._m1[_19781]._m0.w * 3.0) * (length(_6927) / _3147._m1[_19781]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6961 = (_4022._m0 + ((_4022._m1 * _6939) * (1.0 - fast::max(dot(_4022._m1, fast::normalize(-_6927)), 0.0)))) - _3147._m1[_19781]._m0.xyz;
                                float _6967 = length(_6961) / _3147._m1[_19781]._m0.w;
                                float3 _7098 = abs(_6961);
                                float _7100 = _7098.x;
                                float _7102 = _7098.y;
                                bool _7103 = _7100 >= _7102;
                                bool _7111;
                                if (_7103)
                                {
                                    _7111 = _7100 >= _7098.z;
                                }
                                else
                                {
                                    _7111 = _7103;
                                }
                                int _20113;
                                if (_7111)
                                {
                                    _20113 = (_6961.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7137 = _7102 >= _7100;
                                    bool _7145;
                                    if (_7137)
                                    {
                                        _7145 = _7102 >= _7098.z;
                                    }
                                    else
                                    {
                                        _7145 = _7137;
                                    }
                                    int _20115;
                                    if (_7145)
                                    {
                                        _20115 = (_6961.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20115 = (_6961.z > 0.0) ? 4 : 5;
                                    }
                                    _20113 = _20115;
                                }
                                float3 _20118;
                                float3 _20123;
                                if (_20113 == 0)
                                {
                                    _20123 = float3(0.0, -1.0, 0.0);
                                    _20118 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20119;
                                    float3 _20124;
                                    if (_20113 == 1)
                                    {
                                        _20124 = float3(0.0, -1.0, 0.0);
                                        _20119 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20120;
                                        float3 _20125;
                                        if (_20113 == 2)
                                        {
                                            _20125 = float3(0.0, 0.0, 1.0);
                                            _20120 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7209 = _20113 == 3;
                                            float3 _20121;
                                            if (_7209)
                                            {
                                                _20121 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20121 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20113 == 4));
                                            }
                                            _20125 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7209));
                                            _20120 = _20121;
                                        }
                                        _20124 = _20125;
                                        _20119 = _20120;
                                    }
                                    _20123 = _20124;
                                    _20118 = _20119;
                                }
                                float2 _6979 = float2(0.5) / _6910;
                                float2 _6982 = _6917 + _6979;
                                float2 _6988 = (_6917 + float2(0.03125)) - _6979;
                                float _6995 = _6713 * fast::clamp(1.0 - (_4032 * 0.00048828125), 0.0, 1.0);
                                int _20128;
                                if (_6995 > 0.300000011920928955078125)
                                {
                                    _20128 = 1;
                                }
                                else
                                {
                                    _20128 = (_6995 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7008 = max(1, (_353._m18 / _20128));
                                float _20130;
                                _20130 = 0.0;
                                float _7082;
                                for (int _20129 = 0; _20129 < _7008; _20130 = _7082, _20129++)
                                {
                                    float3 _7054 = _6961 + (((_20118 * ((_5071 * _2461[_20129].x) - (_5069 * _2461[_20129].y))) - (_20123 * ((_5069 * _2461[_20129].x) + (_5071 * _2461[_20129].y)))) * _6939);
                                    float3 _7226 = abs(_7054);
                                    float _7228 = _7226.x;
                                    float _7230 = _7226.y;
                                    bool _7231 = _7228 >= _7230;
                                    bool _7239;
                                    if (_7231)
                                    {
                                        _7239 = _7228 >= _7226.z;
                                    }
                                    else
                                    {
                                        _7239 = _7231;
                                    }
                                    float _20131;
                                    float _20136;
                                    float _20141;
                                    int _20146;
                                    if (_7239)
                                    {
                                        bool _7245 = _7054.x > 0.0;
                                        float _20132;
                                        if (_7245)
                                        {
                                            _20132 = -_7054.z;
                                        }
                                        else
                                        {
                                            _20132 = _7054.z;
                                        }
                                        _20146 = _7245 ? 0 : 1;
                                        _20141 = _7228;
                                        _20136 = -_7054.y;
                                        _20131 = _20132;
                                    }
                                    else
                                    {
                                        bool _7265 = _7230 >= _7228;
                                        bool _7273;
                                        if (_7265)
                                        {
                                            _7273 = _7230 >= _7226.z;
                                        }
                                        else
                                        {
                                            _7273 = _7265;
                                        }
                                        float _20133;
                                        float _20138;
                                        float _20143;
                                        int _20148;
                                        if (_7273)
                                        {
                                            bool _7279 = _7054.y > 0.0;
                                            float _20139;
                                            if (_7279)
                                            {
                                                _20139 = _7054.z;
                                            }
                                            else
                                            {
                                                _20139 = -_7054.z;
                                            }
                                            _20148 = _7279 ? 2 : 3;
                                            _20143 = _7230;
                                            _20138 = _20139;
                                            _20133 = _7054.x;
                                        }
                                        else
                                        {
                                            bool _7297 = _7054.z > 0.0;
                                            float _20135;
                                            if (_7297)
                                            {
                                                _20135 = _7054.x;
                                            }
                                            else
                                            {
                                                _20135 = -_7054.x;
                                            }
                                            _20148 = _7297 ? 4 : 5;
                                            _20143 = _7226.z;
                                            _20138 = -_7054.y;
                                            _20133 = _20135;
                                        }
                                        _20146 = _20148;
                                        _20141 = _20143;
                                        _20136 = _20138;
                                        _20131 = _20133;
                                    }
                                    float2 _7322 = (float2(_20131, _20136) / float2(2.0 * _20141)) + float2(0.5);
                                    _7322.y = 1.0 - _7322.y;
                                    float3 _7078 = float3(fast::clamp(_6917 + (_7322 * float2(0.03125)), _6982, _6988), _6967);
                                    float _20151;
                                    do
                                    {
                                        if (_20146 == 0)
                                        {
                                            _20151 = _2194.sample_compare(_2194Smplr, _7078.xy, _6967);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20146 == 1)
                                            {
                                                _20151 = _2205.sample_compare(_2205Smplr, _7078.xy, _6967);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20146 == 2)
                                                {
                                                    _20151 = _2216.sample_compare(_2216Smplr, _7078.xy, _6967);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20146 == 3)
                                                    {
                                                        _20151 = _2227.sample_compare(_2227Smplr, _7078.xy, _6967);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20146 == 4)
                                                        {
                                                            _20151 = _2238.sample_compare(_2238Smplr, _7078.xy, _6967);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20151 = _2245.sample_compare(_2245Smplr, _7078.xy, _6967);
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
                                    _7082 = _20130 + _20151;
                                }
                                _20168 = _20130 / float(_7008);
                                break;
                            } while(false);
                            if (_20168 <= 0.0)
                            {
                                _20295 = _19793;
                                _20294 = _19790;
                                break;
                            }
                            bool _6775 = !_6738;
                            bool _6781;
                            if (_6775)
                            {
                                _6781 = _353._m19 != 0;
                            }
                            else
                            {
                                _6781 = _6775;
                            }
                            float _20281;
                            if (_6781)
                            {
                                float _20248;
                                do
                                {
                                    float3 _7416 = fast::normalize(float3(dot(_6727, _4022._m4), dot(_6727, _4022._m5), dot(_6727, _4022._m3)));
                                    float2 _7429 = ((_7416.xy / float2(fast::max(_7416.z, 0.100000001490116119384765625))) * _4678) * _4678;
                                    float _7435 = length(_7429) / exp2(_4039.y);
                                    float _7537 = fast::clamp((_7435 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7537 <= 0.0)
                                    {
                                        _20248 = 1.0;
                                        break;
                                    }
                                    float3 _7544 = float3(_18643, 1.0);
                                    float4 _7546 = _1030.sample(_1030Smplr, _7544.xy, uint(rint(_7544.z)), level(_4039.y));
                                    float _7547 = _7546.w;
                                    float _7448 = 1.0 - _7547;
                                    float _7451 = _7537 * _7448;
                                    float _7468 = fast::clamp(ceil(((_7435 * _7451) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                    float3 _7485 = float3((_7429 * _7451) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _7448) / float3(_7468);
                                    float _20243;
                                    float3 _20246;
                                    _20246 = float3(_18643, _7547);
                                    _20243 = 0.0;
                                    int _20242 = 0;
                                    for (;;)
                                    {
                                        bool _7497 = _20242 < int(_7468);
                                        bool _7503;
                                        if (_7497)
                                        {
                                            _7503 = (_20243 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7503 = _7497;
                                        }
                                        if (_7503)
                                        {
                                            float3 _7507 = _20246 + _7485;
                                            float3 _7554 = float3(_7507.xy, 1.0);
                                            _20246 = _7507;
                                            _20243 = fast::max(_20243, _1030.sample(_1030Smplr, _7554.xy, uint(rint(_7554.z)), level(_4039.y)).w - _7507.z);
                                            _20242++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20248 = fast::clamp(1.0 - (_20243 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6788 = _20168 * _20248;
                                if (_6788 <= 0.0)
                                {
                                    _20295 = _19793;
                                    _20294 = _19790;
                                    break;
                                }
                                _20281 = _6788;
                            }
                            else
                            {
                                _20281 = _20168;
                            }
                            float _7576 = fast::max(0.0, _6742);
                            float3 _7581 = fast::normalize(_6727 + _4027);
                            float _7594 = fast::max(0.0, dot(_4027, _19777));
                            float _7596 = _19776.w + 2.0;
                            float _7597 = 2.0 / _7596;
                            float _7603 = 1.0 - _7597;
                            float _7656 = 1.0 - fast::clamp(fast::max(0.0, dot(_7581, _4027)), 0.0, 1.0);
                            float _7659 = _7656 * _7656;
                            _20295 = _19793 + ((_6847 * _20110) * _20281);
                            _20294 = _19790 + (((_6847 * _20281) * (_17978.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5183, fast::max(_5185, _5187)), 0.0, 1.0)) - _17978.xyz) * ((_7659 * _7659) * _7656)))) * ((((_7596 * 0.5) * powr(fast::max(0.0, dot(_7581, _19777)), _19776.w)) * (0.5 / fast::max((_7594 * sqrt(((_7576 * _7576) * _7603) + _7597)) + (_7576 * sqrt(((_7594 * _7594) * _7603) + _7597)), 9.9999997473787516355514526367188e-05))) * _7576));
                            break;
                        } while(false);
                        _20733 = _20295;
                        _20732 = _20294;
                    }
                    else
                    {
                        _20733 = _19793;
                        _20732 = _19790;
                    }
                }
                float3 _19844;
                do
                {
                    float4 _7775 = _1442.sample(_1442Smplr, _4022._m7);
                    float3 _7783 = ((_7775.xyz * 2.0) - float3(1.0)) * _353._m15;
                    float _7701 = length(_7783);
                    if (_7701 == 0.0)
                    {
                        _19844 = _19793;
                        break;
                    }
                    float _7727 = _7701 * ((dot(_4022._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _7783)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7727 == 0.0)
                    {
                        _19844 = _19793;
                        break;
                    }
                    float3 _7743 = (_4022._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                    float3 _7798 = floor(_7743);
                    float3 _7801 = _7743 - _7798;
                    float3 _7809 = (_7801 * _7801) * (float3(3.0) - (_7801 * 2.0));
                    float3 _7883 = fract(_7798 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7892 = _7883 + float3(dot(_7883, _7883.yxz + float3(19.1900005340576171875)));
                    float _7894 = _7892.x;
                    float _7896 = _7892.y;
                    float _7899 = _7892.z;
                    float3 _7926 = fract((_7798 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7935 = _7926 + float3(dot(_7926, _7926.yxz + float3(19.1900005340576171875)));
                    float _7937 = _7935.x;
                    float _7939 = _7935.y;
                    float _7942 = _7935.z;
                    float _7823 = _7809.x;
                    float3 _7969 = fract((_7798 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7978 = _7969 + float3(dot(_7969, _7969.yxz + float3(19.1900005340576171875)));
                    float _7980 = _7978.x;
                    float _7982 = _7978.y;
                    float _7985 = _7978.z;
                    float3 _8012 = fract((_7798 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8021 = _8012 + float3(dot(_8012, _8012.yxz + float3(19.1900005340576171875)));
                    float _8023 = _8021.x;
                    float _8025 = _8021.y;
                    float _8028 = _8021.z;
                    float _7841 = _7809.z;
                    float3 _8055 = fract((_7798 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8064 = _8055 + float3(dot(_8055, _8055.yxz + float3(19.1900005340576171875)));
                    float _8066 = _8064.x;
                    float _8068 = _8064.y;
                    float _8071 = _8064.z;
                    float3 _8098 = fract((_7798 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8107 = _8098 + float3(dot(_8098, _8098.yxz + float3(19.1900005340576171875)));
                    float _8109 = _8107.x;
                    float _8111 = _8107.y;
                    float _8114 = _8107.z;
                    float3 _8141 = fract((_7798 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8150 = _8141 + float3(dot(_8141, _8141.yxz + float3(19.1900005340576171875)));
                    float _8152 = _8150.x;
                    float _8154 = _8150.y;
                    float _8157 = _8150.z;
                    float3 _8184 = fract((_7798 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8193 = _8184 + float3(dot(_8184, _8184.yxz + float3(19.1900005340576171875)));
                    float _8195 = _8193.x;
                    float _8197 = _8193.y;
                    float _8200 = _8193.z;
                    float _7878 = mix(mix(mix(dot(_7801, float3(-1.0) + (fract(float3((_7894 + _7896) * _7899, (_7894 + _7899) * _7896, (_7896 + _7899) * _7894)) * 2.0)), dot(_7801 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7937 + _7939) * _7942, (_7937 + _7942) * _7939, (_7939 + _7942) * _7937)) * 2.0)), _7823), mix(dot(_7801 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7980 + _7982) * _7985, (_7980 + _7985) * _7982, (_7982 + _7985) * _7980)) * 2.0)), dot(_7801 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8023 + _8025) * _8028, (_8023 + _8028) * _8025, (_8025 + _8028) * _8023)) * 2.0)), _7823), _7841), mix(mix(dot(_7801 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8066 + _8068) * _8071, (_8066 + _8071) * _8068, (_8068 + _8071) * _8066)) * 2.0)), dot(_7801 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8109 + _8111) * _8114, (_8109 + _8114) * _8111, (_8111 + _8114) * _8109)) * 2.0)), _7823), mix(dot(_7801 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8152 + _8154) * _8157, (_8152 + _8157) * _8154, (_8154 + _8157) * _8152)) * 2.0)), dot(_7801 - float3(1.0), float3(-1.0) + (fract(float3((_8195 + _8197) * _8200, (_8195 + _8200) * _8197, (_8197 + _8200) * _8195)) * 2.0)), _7823), _7841), _7809.y);
                    _19844 = _19793 + fast::max(float3(0.0), ((_5507 + _19793) * _7727) * fast::clamp(powr(1.019999980926513671875 - abs(_7878), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8250 = (_1054._m7 & 112) != int(0u);
                bool _8254 = (_1054._m7 & 8) != int(0u);
                bool _8257 = _1054._m13 != 0;
                float _8395 = 1.0 - fast::clamp(_5055 * 0.001953125, 0.0, 1.0);
                float3 _19846;
                float3 _19847;
                _19847 = _19844;
                _19846 = _19790;
                float3 _20746;
                float3 _20747;
                float _20902;
                float _19985;
                for (int _19845 = 0; _19845 < _353._m27; _19985 = _20902, _19847 = _20747, _19846 = _20746, _19845++)
                {
                    float3 _8279 = fast::normalize(_353._m2 * float4(_353._m29[_19845]._m0.xyz, 0.0)).xyz;
                    float _8283 = dot(_8279, _19777);
                    float _19953;
                    if ((_8250 || _8254) || _8257)
                    {
                        _19953 = abs(_8283);
                    }
                    else
                    {
                        _19953 = fast::max(0.0, _8283);
                    }
                    if (_19953 <= 0.0)
                    {
                        _20902 = _19985;
                        _20747 = _19847;
                        _20746 = _19846;
                        continue;
                    }
                    float _20002;
                    if (_353._m29[_19845]._m5 > 0.0)
                    {
                        float _8439 = mix(1.0, _1636.sample(_1636Smplr, (((_4022._m0.xy + (_353._m41.xy * (_353._m41.z - _4022._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19845]._m5 * fast::clamp(1.0 - ((_4022._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        if (_8439 <= 0.0)
                        {
                            _20902 = _19985;
                            _20747 = _19847;
                            _20746 = _19846;
                            continue;
                        }
                        _20002 = _8439;
                    }
                    else
                    {
                        _20002 = 1.0;
                    }
                    float _19980;
                    do
                    {
                        if (_353._m29[_19845]._m3 == 0)
                        {
                            _19980 = 1.0;
                            break;
                        }
                        float2 _8491 = float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy);
                        bool _19972;
                        float _19981;
                        int _19956 = 0;
                        for (;;)
                        {
                            if (_19956 < _353._m29[_19845]._m3)
                            {
                                int _8574 = _19956 / 4;
                                int _8576 = spvSMod(_19956, 4);
                                float4 _8592 = _353._m29[_19845]._m7[_19956] * float4(_4022._m0 + (_5453 * _353._m29[_19845]._m2[_8574][_8576]), 1.0);
                                float _8595 = _8592.x * 0.5;
                                float _8596 = _8595 + 0.5;
                                float _8599 = _8592.y * 0.5;
                                float _8600 = 0.5 - _8599;
                                float _8602 = _8592.z;
                                float3 _8603 = float3(_8596, _8600, _8602);
                                float _8619 = _8491.x * 2.0;
                                float _8620 = fast::min(fast::min(_8596, _8600), fast::min(0.5 - _8595, _8599 + 0.5)) - _8619;
                                if ((isunordered(_8620, 0.0) || _8620 < 0.0))
                                {
                                    _19956++;
                                    continue;
                                }
                                float _8668 = float(_353._m29[_19845]._m4 + _19956);
                                int _19957;
                                float _19958;
                                _19958 = 0.0;
                                _19957 = -1;
                                float _19979;
                                for (; _19957 <= 1; _19958 = _19979, _19957++)
                                {
                                    _19979 = _19958;
                                    for (int _19977 = -1; _19977 <= 1; )
                                    {
                                        float4 _8695 = float4(_8603.xy + (float2(float(_19957), float(_19977)) * _8491), _8668, _8602);
                                        _19979 += _1752.sample_compare(_1752Smplr, _8695.xy, uint(rint(_8695.z)), _8602);
                                        _19977++;
                                        continue;
                                    }
                                }
                                float _8709 = _19958 * 0.111111111938953399658203125;
                                int _8640 = _19956 + 1;
                                bool _8646 = _353._m29[_19845]._m6 > 0.0;
                                float _19959;
                                if ((_8640 == _353._m29[_19845]._m3) && _8646)
                                {
                                    _19959 = mix(1.0, _8709, fast::clamp(_8620 / _353._m29[_19845]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19959 = _8709;
                                }
                                float _8516 = _8620 * 10.0;
                                bool _8518 = _8516 < 1.0;
                                bool _8525;
                                if (_8518)
                                {
                                    _8525 = _8640 < _353._m29[_19845]._m3;
                                }
                                else
                                {
                                    _8525 = _8518;
                                }
                                float _19969;
                                if (_8525)
                                {
                                    float4 _8734 = _353._m29[_19845]._m7[_8640] * float4(_4022._m0 + (_5453 * _353._m29[_19845]._m2[_8640 / 4][spvSMod(_8640, 4)]), 1.0);
                                    float _8737 = _8734.x * 0.5;
                                    float _8738 = _8737 + 0.5;
                                    float _8741 = _8734.y * 0.5;
                                    float _8742 = 0.5 - _8741;
                                    float _8744 = _8734.z;
                                    float3 _8745 = float3(_8738, _8742, _8744);
                                    float _8762 = fast::min(fast::min(_8738, _8742), fast::min(0.5 - _8737, _8741 + 0.5)) - _8619;
                                    float _19970;
                                    if (_8762 >= 0.0)
                                    {
                                        float _8810 = float(_353._m29[_19845]._m4 + _8640);
                                        int _19964;
                                        float _19965;
                                        _19965 = 0.0;
                                        _19964 = -1;
                                        float _19976;
                                        for (; _19964 <= 1; _19965 = _19976, _19964++)
                                        {
                                            _19976 = _19965;
                                            for (int _19974 = -1; _19974 <= 1; )
                                            {
                                                float4 _8837 = float4(_8745.xy + (float2(float(_19964), float(_19974)) * _8491), _8810, _8744);
                                                _19976 += _1752.sample_compare(_1752Smplr, _8837.xy, uint(rint(_8837.z)), _8744);
                                                _19974++;
                                                continue;
                                            }
                                        }
                                        float _8851 = _19965 * 0.111111111938953399658203125;
                                        float _19966;
                                        if (((_19956 + 2) == _353._m29[_19845]._m3) && _8646)
                                        {
                                            _19966 = mix(1.0, _8851, fast::clamp(_8762 / _353._m29[_19845]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19966 = _8851;
                                        }
                                        _19970 = mix(_19966, _19959, _8516);
                                    }
                                    else
                                    {
                                        float _19971;
                                        if (_8646)
                                        {
                                            _19971 = mix(1.0, _19959, _8516);
                                        }
                                        else
                                        {
                                            _19971 = _19959;
                                        }
                                        _19970 = _19971;
                                    }
                                    _19969 = _19970;
                                }
                                else
                                {
                                    _19969 = _19959;
                                }
                                _19981 = _19969;
                                _19972 = true;
                                break;
                            }
                            else
                            {
                                _19981 = _19985;
                                _19972 = false;
                                break;
                            }
                        }
                        if (_19972)
                        {
                            _19980 = _19981;
                            break;
                        }
                        _19980 = 1.0;
                        break;
                    } while(false);
                    float _8325 = _20002 * _19980;
                    if (_8325 <= 0.0)
                    {
                        _20902 = _19980;
                        _20747 = _19847;
                        _20746 = _19846;
                        continue;
                    }
                    bool _8331 = !_8257;
                    bool _8337;
                    if (_8331)
                    {
                        _8337 = _353._m19 != 0;
                    }
                    else
                    {
                        _8337 = _8331;
                    }
                    bool _8343;
                    if (_8337)
                    {
                        _8343 = _4678 != 0.0;
                    }
                    else
                    {
                        _8343 = _8337;
                    }
                    float _20100;
                    if (_8343 && (_8395 > 0.0))
                    {
                        float _20055;
                        do
                        {
                            float3 _8889 = fast::normalize(float3(dot(_8279, _4022._m4), dot(_8279, _4022._m5), dot(_8279, _4022._m3)));
                            float2 _8902 = ((_8889.xy / float2(fast::max(_8889.z, 0.100000001490116119384765625))) * _4678) * _4678;
                            float _8908 = length(_8902) / exp2(_4039.y);
                            float _9010 = fast::clamp((_8908 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9010 <= 0.0)
                            {
                                _20055 = 1.0;
                                break;
                            }
                            float3 _9017 = float3(_18643, 1.0);
                            float4 _9019 = _1030.sample(_1030Smplr, _9017.xy, uint(rint(_9017.z)), level(_4039.y));
                            float _9020 = _9019.w;
                            float _8921 = 1.0 - _9020;
                            float _8924 = _9010 * _8921;
                            float _8941 = fast::clamp(ceil(((_8908 * _8924) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                            float3 _8958 = float3((_8902 * _8924) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _8921) / float3(_8941);
                            float _20050;
                            float3 _20053;
                            _20053 = float3(_18643, _9020);
                            _20050 = 0.0;
                            int _20049 = 0;
                            for (;;)
                            {
                                bool _8970 = _20049 < int(_8941);
                                bool _8976;
                                if (_8970)
                                {
                                    _8976 = (_20050 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8976 = _8970;
                                }
                                if (_8976)
                                {
                                    float3 _8980 = _20053 + _8958;
                                    float3 _9027 = float3(_8980.xy, 1.0);
                                    _20053 = _8980;
                                    _20050 = fast::max(_20050, _1030.sample(_1030Smplr, _9027.xy, uint(rint(_9027.z)), level(_4039.y)).w - _8980.z);
                                    _20049++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _20055 = fast::clamp(1.0 - (_20050 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8355 = _8325 * mix(1.0, _20055, _8395);
                        if (_8355 <= 0.0)
                        {
                            _20902 = _19980;
                            _20747 = _19847;
                            _20746 = _19846;
                            continue;
                        }
                        _20100 = _8355;
                    }
                    else
                    {
                        _20100 = _8325;
                    }
                    float3 _9050 = (_353._m29[_19845]._m1.xyz * _353._m29[_19845]._m1.w) * _353._m13;
                    float3 _9063 = powr(fast::max(mix(float3(dot(_9050, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9050, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _9082 = fast::max(0.0, _8283);
                    float3 _9087 = fast::normalize(_8279 + _4027);
                    float _9100 = fast::max(0.0, dot(_4027, _19777));
                    float _9102 = _19776.w + 2.0;
                    float _9103 = 2.0 / _9102;
                    float _9109 = 1.0 - _9103;
                    float _9162 = 1.0 - fast::clamp(fast::max(0.0, dot(_9087, _4027)), 0.0, 1.0);
                    float _9165 = _9162 * _9162;
                    _20902 = _19980;
                    _20747 = _19847 + ((_9063 * _19953) * _20100);
                    _20746 = _19846 + (((_9063 * _20100) * (_17978.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5183, fast::max(_5185, _5187)), 0.0, 1.0)) - _17978.xyz) * ((_9165 * _9165) * _9162)))) * ((((_9102 * 0.5) * powr(fast::max(0.0, dot(_9087, _19777)), _19776.w)) * (0.5 / fast::max((_9100 * sqrt(((_9082 * _9082) * _9109) + _9103)) + (_9082 * sqrt(((_9100 * _9100) * _9109) + _9103)), 9.9999997473787516355514526367188e-05))) * _9082));
                }
                _19873 = _19777;
                _19869 = _17978;
                _19854 = _19846;
                _19849 = _19847;
                _19848 = _5507;
            }
            else
            {
                _19873 = _18595;
                _19869 = _18605;
                _19854 = float3(0.0);
                _19849 = float3(0.0);
                _19848 = float3(0.0);
            }
            float3 _19863;
            float3 _19864;
            float3 _19865;
            if (_5057 > 0.0)
            {
                float3 _5095 = float3(_5057);
                bool _9213;
                if (_3961)
                {
                    _9213 = (_1054._m7 & 120) == 0;
                }
                else
                {
                    _9213 = _3961;
                }
                float3 _9216 = fast::normalize(_4022._m1);
                float3 _19851;
                _19851 = float3(0.0);
                float3 _20748;
                for (int _19850 = 0; _19850 < _353._m27; _19851 = _20748, _19850++)
                {
                    float _9229 = dot(_353._m29[_19850]._m0.xyz, _9216);
                    float _19931;
                    if (_9213)
                    {
                        _19931 = fast::max(0.0, _9229);
                    }
                    else
                    {
                        _19931 = abs(_9229);
                    }
                    if (_19931 <= 0.0)
                    {
                        _20748 = _19851;
                        continue;
                    }
                    float _19933;
                    if (_353._m29[_19850]._m5 > 0.0)
                    {
                        _19933 = mix(1.0, _1636.sample(_1636Smplr, (((_4022._m0.xy + (_353._m41.xy * (_353._m41.z - _4022._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19850]._m5 * fast::clamp(1.0 - ((_4022._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19933 = 1.0;
                    }
                    float _19946;
                    if (_19933 > 0.0)
                    {
                        float _19936;
                        do
                        {
                            int _9345 = _353._m29[_19850]._m3 - 1;
                            if (_9345 < 0)
                            {
                                _19936 = 1.0;
                                break;
                            }
                            float4 _9426 = _353._m29[_19850]._m7[_9345] * float4(_4022._m0 + (_9216 * _353._m29[_19850]._m2[_9345 / 4][spvSMod(_9345, 4)]), 1.0);
                            float _9429 = _9426.x * 0.5;
                            float _9430 = _9429 + 0.5;
                            float _9433 = _9426.y * 0.5;
                            float _9434 = 0.5 - _9433;
                            float _9436 = _9426.z;
                            float _9454 = fast::min(fast::min(_9430, _9434), fast::min(0.5 - _9429, _9433 + 0.5)) - ((float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9454, 0.0) || _9454 < 0.0))
                            {
                                _19936 = 1.0;
                                break;
                            }
                            float4 _9381 = float4(_9430, _9434, float(_353._m29[_19850]._m4 + _9345), _9436);
                            float _9383 = _1752.sample_compare(_1752Smplr, _9381.xy, uint(rint(_9381.z)), _9436);
                            float _19935;
                            if (_353._m29[_19850]._m6 > 0.0)
                            {
                                _19935 = mix(1.0, _9383, fast::clamp(_9454 / _353._m29[_19850]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19935 = _9383;
                            }
                            _19936 = _19935;
                            break;
                        } while(false);
                        _19946 = _19933 * _19936;
                    }
                    else
                    {
                        _19946 = _19933;
                    }
                    float3 _9476 = (_353._m29[_19850]._m1.xyz * _353._m29[_19850]._m1.w) * _353._m13;
                    _20748 = _19851 + ((powr(fast::max(mix(float3(dot(_9476, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9476, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19931) * _19946);
                }
                _19865 = mix(_19848, _4022._m9, _5095);
                _19864 = mix(_19849, _4022._m10 + _19851, _5095);
                _19863 = _19854 * (1.0 - _5057);
            }
            else
            {
                _19865 = _19848;
                _19864 = _19849;
                _19863 = _19854;
            }
            float4 _4097 = out.m_3956;
            float3 _9510 = powr(fast::max((powr(fast::max(_4097.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19865 + _19864)) + _19863, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3956.x = _9510.x;
            out.m_3956.y = _9510.y;
            out.m_3956.z = _9510.z;
            if ((_1054._m7 & 65536) != int(0u))
            {
                float4 _9515 = _1457.sample(_1457Smplr, _4022._m7);
                float3 _19916;
                do
                {
                    float _9544 = 1.0 - _5057;
                    if (_9544 <= 0.0)
                    {
                        _19916 = out.m_3956.xyz;
                        break;
                    }
                    float3 _9555 = float3(_18643, 2.0);
                    float4 _9556 = _1030.sample(_1030Smplr, _9555.xy, uint(rint(_9555.z)));
                    float3x3 _9568 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz));
                    float3 _9575 = _9568 * reflect(-_4027, _19873);
                    float _9641 = _9575.z;
                    float _9667 = fast::max(dot(_9575, _353._m31.xyz), 0.0);
                    float _9671 = 1.0 - abs(_9641);
                    float _19913;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19913 = 0.0;
                            break;
                        }
                        float3 _9726 = fast::normalize(_9575);
                        float _9728 = _9726.z;
                        float _19912;
                        if (_9728 > 0.0)
                        {
                            float3 _9792 = -(_9568 * _353._m2[3].xyz);
                            float _9732 = _9792.z;
                            _19912 = fast::clamp((fast::max(_353._m35 - _9732, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9732, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_9728 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19912 = 1.0;
                        }
                        _19913 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _9728))) * mix(_19912, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _19915;
                    _19915 = float3(0.0);
                    for (int _19914 = 0; _19914 < _353._m27; )
                    {
                        float3 _9856 = (_353._m29[_19914]._m1.xyz * _353._m29[_19914]._m1.w) * _353._m13;
                        _19915 += (powr(fast::max(mix(float3(dot(_9856, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9856, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_19914]._m0.z, 0.0));
                        _19914++;
                        continue;
                    }
                    float3 _9592 = mix(_19915 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_925.sample(_925Smplr, float3(-_9575.x, _9575.y, _9641), level(fast::clamp(7.0 - log2(_19869.w + 1.0), 0.0, 6.0))).xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_9667 * _9667) * _9667) * _9667) * _9671) * _9671) + (0.5 * powr(_9667, 64.0)))), _353._m6.xyz, float3(fast::max(_19913, _353._m6.w * _353._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9641)));
                    float _9877 = 1.0 - fast::clamp(dot(_19873, _4027), 0.0, 1.0);
                    float _9880 = _9877 * _9877;
                    _19916 = powr(fast::max(powr(fast::max(out.m_3956.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_19869.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_19869.x, fast::max(_19869.y, _19869.z)), 0.0, 1.0)) - _19869.xyz) * ((_9880 * _9880) * _9877))) * mix(float3(dot(_9592, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9592, float3(0.1500000059604644775390625))) * powr(_9556.w, 4.0)) * (1.0 - (_9515.x * _353._m16))) * _9544), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3956.x = _19916.x;
                out.m_3956.y = _19916.y;
                out.m_3956.z = _19916.z;
            }
            float _9921 = _353._m6.w * _353._m34;
            float3 _9995 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
            float3 _9996 = -_9995;
            float _9948 = _9996.z;
            float _9952 = fast::min(_9948, _4022._m0.z);
            float _9956 = fast::max(_9948, _4022._m0.z);
            float _9959 = _9956 - _9952;
            float _19922;
            if (_9959 > 1.0)
            {
                _19922 = ((fast::min(_9956, _353._m35) - fast::min(_9952, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_9952, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_9956, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _9959;
            }
            else
            {
                _19922 = exp((-fast::max((0.5 * (_9952 + _9956)) - _353._m35, 0.0)) / _353._m37);
            }
            float4 _4142 = out.m_3956;
            float3 _4149 = mix(_4142.xyz, _353._m6.xyz, float3(_9921 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _4032 * mix(_19922, 1.0, _353._m36))));
            out.m_3956.x = _4149.x;
            out.m_3956.y = _4149.y;
            out.m_3956.z = _4149.z;
            float _19927;
            do
            {
                if (_353._m6.w <= 0.0)
                {
                    _19927 = 0.0;
                    break;
                }
                float _19923;
                do
                {
                    if (_353._m28.y <= 0.0)
                    {
                        _19923 = 0.0;
                        break;
                    }
                    _19923 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_9996, _4022._m0));
                    break;
                } while(false);
                float _19926;
                do
                {
                    if (_353._m7.w <= 0.0)
                    {
                        _19926 = 0.0;
                        break;
                    }
                    float _19925;
                    _19925 = 0.0;
                    for (int _19924 = 0; _19924 < 16; )
                    {
                        float2 _10163 = mix(_9996.xy, _4022._m0.xy, float2((float(_19924) + 0.5) * 0.0625));
                        float2 _10174 = fast::min(_10163 - _353._m8.xy, _353._m8.zw - _10163);
                        _19925 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_10174.x, _10174.y)));
                        _19924++;
                        continue;
                    }
                    _19926 = 1.0 - exp(-(((_19925 * 0.375) * distance(_9996.xy, _4022._m0.xy)) / _353._m7.w));
                    break;
                } while(false);
                _19927 = _353._m6.w * fast::max(_19923, _19926);
                break;
            } while(false);
            if (_19927 > 0.0)
            {
                float4 _4165 = out.m_3956;
                float3 _10214 = fast::normalize(_4022._m0 + _9995);
                float4 _10248 = _925.sample(_925Smplr, float3(-_10214.x, _10214.yz));
                float _10271 = fast::max(dot(_10214, _353._m31.xyz), 0.0);
                float _10275 = 1.0 - abs(_10214.z);
                float _19929;
                do
                {
                    if (_353._m7.z <= 0.0)
                    {
                        _19929 = 0.0;
                        break;
                    }
                    float3 _10330 = fast::normalize(_10214);
                    float _10332 = _10330.z;
                    float _19928;
                    if (_10332 > 0.0)
                    {
                        _19928 = fast::clamp((fast::max(_353._m35 - _9948, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_9948, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10332 * _353._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19928 = 1.0;
                    }
                    _19929 = (_9921 * (1.0 - smoothstep(0.0, _353._m7.z, _10332))) * mix(_19928, 1.0, _353._m36);
                    break;
                } while(false);
                float3 _4173 = mix(_4165.xyz, mix((_10248.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10271 * _10271) * _10271) * _10271) * _10275) * _10275) + (0.5 * powr(_10271, 64.0)))), _353._m6.xyz, float3(fast::max(_19929, _353._m6.w * _353._m30.w))), float3(_19927));
                out.m_3956.x = _4173.x;
                out.m_3956.y = _4173.y;
                out.m_3956.z = _4173.z;
            }
        }
        else
        {
            bool _4186 = (_1054._m13 & 6291456) != 0;
            bool _4192;
            if (_4186)
            {
                _4192 = _3154._m2 >= 0;
            }
            else
            {
                _4192 = _4186;
            }
            bool _4200;
            if (_4192)
            {
                _4200 = _3154._m3 != 0;
            }
            else
            {
                _4200 = _4192;
            }
            float2 _18646;
            if (_4192)
            {
                _18646 = gl_FragCoord.xy / float2(_353._m0.zw);
            }
            else
            {
                _18646 = _18643;
            }
            float2 _18653;
            if (_4200)
            {
                float2 _18250 = _18646;
                _18250.x = 1.0 - _18646.x;
                _18653 = _18250;
            }
            else
            {
                _18653 = _18646;
            }
            bool _4232;
            if (_4192)
            {
                _4232 = (_1054._m13 & 16384) == 16384;
            }
            else
            {
                _4232 = _4192;
            }
            float2 _18654;
            if (_4232)
            {
                float3 _4238 = fast::normalize(_4022._m3);
                float3 _10417 = float3(_18643, 1.0);
                float4 _10418 = _1030.sample(_1030Smplr, _10417.xy, uint(rint(_10417.z)));
                float2 _4270 = (fast::normalize(float3x3(_4022._m4, _4022._m5, _4238) * (((_10418.xyz * 2.0) - float3(1.0)) * float3(_1054._m9, _1054._m9, 1.0))) - _4238).xy * _1054._m22;
                float _4273 = -_4270.y;
                float2 _18253 = _4270;
                _18253.y = _4273;
                float2 _18650;
                if (_4200)
                {
                    _18650 = float2(-_4270.x, _4273);
                }
                else
                {
                    _18650 = _18253;
                }
                _18654 = _18653 + _18650;
            }
            else
            {
                _18654 = _18653;
            }
            float2 _18659;
            if ((_1054._m13 & 32768) == 32768)
            {
                float4 _4316 = _4303.sample(_4303Smplr, (select(_18654, _4022._m6, bool2(_4192)) + float2((float(_353._m11) * _1054._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4322 = (_4316.xy - float2(0.5)) * _1054._m6.y;
                float2 _18660;
                if (_4192)
                {
                    float2 _4329 = dfdx(_4022._m6);
                    float2 _4333 = dfdy(_4022._m6);
                    float _4336 = _4329.x;
                    float _4338 = _4333.y;
                    float _4341 = _4333.x;
                    float _4343 = _4329.y;
                    float _4345 = (_4336 * _4338) - (_4341 * _4343);
                    float2 _18661;
                    if (abs(_4345) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4356 = _4322.x;
                        float _4361 = _4322.y;
                        float2 _4378 = float2((_4338 * _4356) - (_4341 * _4361), (_4336 * _4361) - (_4343 * _4356)) / float2(_4345);
                        float2 _18657;
                        if (_4200)
                        {
                            float2 _18271 = _4378;
                            _18271.x = -_4378.x;
                            _18657 = _18271;
                        }
                        else
                        {
                            _18657 = _4378;
                        }
                        _18661 = _18654 + (_18657 / float2(_353._m0.zw));
                    }
                    else
                    {
                        _18661 = _18654;
                    }
                    _18660 = _18661;
                }
                else
                {
                    _18660 = _18654 + _4322;
                }
                _18659 = _18660;
            }
            else
            {
                _18659 = _18654;
            }
            float4 _18665;
            if (_4192)
            {
                float3 _4408 = float3(_18659, float(_3154._m2));
                _18665 = float4(_4003.sample(_4003Smplr, _4408.xy, uint(rint(_4408.z))).xyz, 1.0);
            }
            else
            {
                float4 _18666;
                if ((_1054._m13 & 33554432) == 33554432)
                {
                    float3 _10488 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                    float3 _10489 = -_10488;
                    float3 _10444 = fast::normalize(_4022._m0 + _10488);
                    float3 _10449 = faceforward(fast::normalize(_4022._m1), _10444, _4022._m1);
                    float _10454 = fast::clamp(1.0 + dot(_10449, _10444), 0.0, 1.0);
                    float3 _10457 = reflect(_10444, _10449);
                    float4 _10505 = _925.sample(_925Smplr, float3(-_10457.x, _10457.yz));
                    float _10528 = fast::max(dot(_10457, _353._m31.xyz), 0.0);
                    float _10532 = 1.0 - abs(_10457.z);
                    float _18664;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _18664 = 0.0;
                            break;
                        }
                        float3 _10587 = fast::normalize(_10457);
                        float _10589 = _10587.z;
                        float _18663;
                        if (_10589 > 0.0)
                        {
                            float _10593 = _10489.z;
                            _18663 = fast::clamp((fast::max(_353._m35 - _10593, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_10593, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_10589 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18663 = 1.0;
                        }
                        _18664 = ((_353._m6.w * _353._m34) * (1.0 - smoothstep(0.0, _353._m7.z, _10589))) * mix(_18663, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _10516 = mix((_10505.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_10528 * _10528) * _10528) * _10528) * _10532) * _10532) + (0.5 * powr(_10528, 64.0)))), _353._m6.xyz, float3(fast::max(_18664, _353._m6.w * _353._m30.w)));
                    _18666 = float4(_10516, mix(0.07999999821186065673828125, 1.0, (((_10454 * _10454) * _10454) * _10454) * _10454));
                }
                else
                {
                    float4 _18662;
                    do
                    {
                        if ((_1054._m13 & 2048) == 2048)
                        {
                            _18662 = mix(_1178.sample(_1178Smplr, _18659), _1182.sample(_1182Smplr, _18659), float4(_1054._m20));
                            break;
                        }
                        _18662 = _1178.sample(_1178Smplr, _18659);
                        break;
                    } while(false);
                    _18666 = _18662;
                }
                _18665 = _18666;
            }
            float4 _4441 = _18665 * _4022._m8;
            float4 _18669;
            if (_353._m26 == 2)
            {
                float3 _18667;
                do
                {
                    int3 _10751 = clamp(int3(floor(((_4022._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                    int _10778 = (((((_10751.z * int(_353._m5._m3.y)) + _10751.y) * int(_353._m5._m3.x)) + _10751.x) * 2) + 1;
                    if (_1368._m0[_10778] < 3)
                    {
                        _18667 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_10778] < 6)
                        {
                            _18667 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1368._m0[_10778] < 9)
                            {
                                _18667 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18667 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10700 = _18667 * (0.5 + dot(_4441.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18283 = _4441;
                _18283.x = _10700.x;
                _18283.y = _10700.y;
                _18283.z = _10700.z;
                _18669 = _18283;
            }
            else
            {
                _18669 = _4441;
            }
            out.m_3956 = _18669;
            if ((_1054._m13 & 65536) == 65536)
            {
                float _10797 = _4032 - _353._m17;
                float _10799 = fast::clamp(_10797 * 0.0078125, 0.0, 1.0);
                float3 _19022;
                float3 _19023;
                float3 _19028;
                if (_10799 < 1.0)
                {
                    float4 _18950;
                    float3 _18951;
                    if ((_1054._m13 & 131072) == 131072)
                    {
                        float _10876 = powr(1.0 + _1054._m10, 4.0);
                        _18951 = fast::normalize(_4022._m3);
                        _18950 = float4(_18669.xyz * powr(8.0 / (_10876 + 2.0), 0.4545454680919647216796875), _10876);
                    }
                    else
                    {
                        float3 _10938 = float3(_18643, 1.0);
                        float3 _10949 = float3(_1054._m9, _1054._m9, 1.0);
                        float3 _10972 = float3(_18643, 2.0);
                        float4 _10973 = _1030.sample(_1030Smplr, _10972.xy, uint(rint(_10972.z)));
                        float2 _10994;
                        _10994.x = _1030.calculate_clamped_lod(_1030Smplr, _18643);
                        _10994.y = _1030.calculate_unclamped_lod(_1030Smplr, _18643);
                        float _11016 = powr(1.0 + (_1054._m10 * _10973.w), 4.0);
                        _18951 = fast::normalize(float3x3(_4022._m4, _4022._m5, _4022._m3) * (((_1030.sample(_1030Smplr, _10938.xy, uint(rint(_10938.z))).xyz * 2.0) - float3(1.0)) * _10949));
                        _18950 = float4(_10973.xyz, _11016 * fast::min(1.0 / (1.0 + (_11016 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10938.xy, uint(rint(_10938.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10949), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_11016 * ((1.0 / fast::clamp(length(((_1030.sample(_1030Smplr, _10938.xy, uint(rint(_10938.z)), level(fast::max(1.0, _10994.x))).xyz * 2.0) - float3(1.0)) * _10949), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _11072 = powr(fast::max(_18950.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _10925 = _11072.x;
                    float4 _18290;
                    _18290.x = _10925;
                    float _10927 = _11072.y;
                    _18290.y = _10927;
                    float _10929 = _11072.z;
                    _18290.z = _10929;
                    float _11080 = fract(sin(dot(_4022._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10811 = sin(_11080);
                    float _10813 = cos(_11080);
                    float3 _11195 = fast::normalize(_4022._m1);
                    float _11216 = 0.5 * _11195.z;
                    float4 _11254 = _1457.sample(_1457Smplr, _4022._m7);
                    float4 _11261 = _1457.sample(_1457Smplr, _4022._m7);
                    float _11226 = fast::max(0.25, _11254.y) * (1.0 - (_11261.x * _353._m16));
                    float3 _18953;
                    _18953 = float3(0.0);
                    for (int _18952 = 0; _18952 < _353._m27; )
                    {
                        float3 _11314 = (_353._m29[_18952]._m1.xyz * _353._m29[_18952]._m1.w) * _353._m13;
                        _18953 += (powr(fast::max(mix(float3(dot(_11314, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11314, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_353._m29[_18952]._m0.z, 0.0));
                        _18952++;
                        continue;
                    }
                    float3 _11249 = (powr(fast::max((powr(float3(2.0) + _925.sample(_925Smplr, _11195, level(6.0)).xyz, float3(2.0)) * float3(_353._m12)) * _11226, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11216)) + (((_18953 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11226), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11216));
                    float3 _18965;
                    float3 _18968;
                    if (_353._m23 == 0)
                    {
                        int3 _11355 = clamp(int3(floor(((_4022._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                        int _11376 = ((((_11355.z * int(_353._m5._m3.y)) + _11355.y) * int(_353._m5._m3.x)) + _11355.x) * 2;
                        int _11382 = _11376 + 1;
                        float3 _18966;
                        float3 _18969;
                        _18969 = float3(0.0);
                        _18966 = float3(0.0);
                        float3 _19711;
                        float3 _19712;
                        for (int _18954 = 0; _18954 < _1368._m0[_11382]; _18969 = _19712, _18966 = _19711, _18954++)
                        {
                            int _11125 = _1368._m0[_11376] + _18954;
                            do
                            {
                                float3 _11422 = _3117._m1[_1385._m0[_11125]]._m0.xyz - _4022._m0;
                                float _11431 = fast::clamp(1.0 - (length(_11422) / _3117._m1[_1385._m0[_11125]]._m0.w), 0.0, 1.0);
                                if (_11431 <= 0.0)
                                {
                                    _19712 = _18969;
                                    _19711 = _18966;
                                    break;
                                }
                                float3 _11445 = fast::normalize(_353._m2 * float4(_11422, 0.0)).xyz;
                                bool _11456 = _1054._m13 != 0;
                                float _11460 = dot(_11445, _18951);
                                float _19527;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _11456)
                                {
                                    _19527 = abs(_11460);
                                }
                                else
                                {
                                    _19527 = fast::max(0.0, _11460);
                                }
                                if ((_11431 * _19527) <= 0.0)
                                {
                                    _19712 = _18969;
                                    _19711 = _18966;
                                    break;
                                }
                                float3 _11552 = (_3117._m1[_1385._m0[_11125]]._m1.xyz * _3117._m1[_1385._m0[_11125]]._m1.w) * _353._m13;
                                float3 _11565 = powr(fast::max(mix(float3(dot(_11552, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11552, float3(_353._m14)) * _11431, float3(0.0)), float3(2.2000000476837158203125));
                                float _19585;
                                do
                                {
                                    if (_3117._m1[_1385._m0[_11125]]._m2.x < 0.0)
                                    {
                                        _19585 = 1.0;
                                        break;
                                    }
                                    float2 _11628 = float2(int2(_2194.get_width(), _2194.get_height()));
                                    float2 _11635 = _3117._m1[_1385._m0[_11125]]._m2 / _11628;
                                    float3 _11645 = _4022._m0 - _3117._m1[_1385._m0[_11125]]._m0.xyz;
                                    float _11657 = ((_3117._m1[_1385._m0[_11125]]._m0.w * 3.0) * (length(_11645) / _3117._m1[_1385._m0[_11125]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11679 = (_4022._m0 + ((_4022._m1 * _11657) * (1.0 - fast::max(dot(_4022._m1, fast::normalize(-_11645)), 0.0)))) - _3117._m1[_1385._m0[_11125]]._m0.xyz;
                                    float _11685 = length(_11679) / _3117._m1[_1385._m0[_11125]]._m0.w;
                                    float3 _11816 = abs(_11679);
                                    float _11818 = _11816.x;
                                    float _11820 = _11816.y;
                                    bool _11821 = _11818 >= _11820;
                                    bool _11829;
                                    if (_11821)
                                    {
                                        _11829 = _11818 >= _11816.z;
                                    }
                                    else
                                    {
                                        _11829 = _11821;
                                    }
                                    int _19530;
                                    if (_11829)
                                    {
                                        _19530 = (_11679.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11855 = _11820 >= _11818;
                                        bool _11863;
                                        if (_11855)
                                        {
                                            _11863 = _11820 >= _11816.z;
                                        }
                                        else
                                        {
                                            _11863 = _11855;
                                        }
                                        int _19532;
                                        if (_11863)
                                        {
                                            _19532 = (_11679.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19532 = (_11679.z > 0.0) ? 4 : 5;
                                        }
                                        _19530 = _19532;
                                    }
                                    float3 _19535;
                                    float3 _19540;
                                    if (_19530 == 0)
                                    {
                                        _19540 = float3(0.0, -1.0, 0.0);
                                        _19535 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19536;
                                        float3 _19541;
                                        if (_19530 == 1)
                                        {
                                            _19541 = float3(0.0, -1.0, 0.0);
                                            _19536 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19537;
                                            float3 _19542;
                                            if (_19530 == 2)
                                            {
                                                _19542 = float3(0.0, 0.0, 1.0);
                                                _19537 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11927 = _19530 == 3;
                                                float3 _19538;
                                                if (_11927)
                                                {
                                                    _19538 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19538 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19530 == 4));
                                                }
                                                _19542 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11927));
                                                _19537 = _19538;
                                            }
                                            _19541 = _19542;
                                            _19536 = _19537;
                                        }
                                        _19540 = _19541;
                                        _19535 = _19536;
                                    }
                                    float2 _11697 = float2(0.5) / _11628;
                                    float2 _11700 = _11635 + _11697;
                                    float2 _11706 = (_11635 + float2(0.03125)) - _11697;
                                    float _11713 = _11431 * fast::clamp(1.0 - (_4032 * 0.00048828125), 0.0, 1.0);
                                    int _19545;
                                    if (_11713 > 0.300000011920928955078125)
                                    {
                                        _19545 = 1;
                                    }
                                    else
                                    {
                                        _19545 = (_11713 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11726 = max(1, (_353._m18 / _19545));
                                    float _19547;
                                    _19547 = 0.0;
                                    float _11800;
                                    for (int _19546 = 0; _19546 < _11726; _19547 = _11800, _19546++)
                                    {
                                        float3 _11772 = _11679 + (((_19535 * ((_10813 * _2461[_19546].x) - (_10811 * _2461[_19546].y))) - (_19540 * ((_10811 * _2461[_19546].x) + (_10813 * _2461[_19546].y)))) * _11657);
                                        float3 _11944 = abs(_11772);
                                        float _11946 = _11944.x;
                                        float _11948 = _11944.y;
                                        bool _11949 = _11946 >= _11948;
                                        bool _11957;
                                        if (_11949)
                                        {
                                            _11957 = _11946 >= _11944.z;
                                        }
                                        else
                                        {
                                            _11957 = _11949;
                                        }
                                        float _19548;
                                        float _19553;
                                        float _19558;
                                        int _19563;
                                        if (_11957)
                                        {
                                            bool _11963 = _11772.x > 0.0;
                                            float _19549;
                                            if (_11963)
                                            {
                                                _19549 = -_11772.z;
                                            }
                                            else
                                            {
                                                _19549 = _11772.z;
                                            }
                                            _19563 = _11963 ? 0 : 1;
                                            _19558 = _11946;
                                            _19553 = -_11772.y;
                                            _19548 = _19549;
                                        }
                                        else
                                        {
                                            bool _11983 = _11948 >= _11946;
                                            bool _11991;
                                            if (_11983)
                                            {
                                                _11991 = _11948 >= _11944.z;
                                            }
                                            else
                                            {
                                                _11991 = _11983;
                                            }
                                            float _19550;
                                            float _19555;
                                            float _19560;
                                            int _19565;
                                            if (_11991)
                                            {
                                                bool _11997 = _11772.y > 0.0;
                                                float _19556;
                                                if (_11997)
                                                {
                                                    _19556 = _11772.z;
                                                }
                                                else
                                                {
                                                    _19556 = -_11772.z;
                                                }
                                                _19565 = _11997 ? 2 : 3;
                                                _19560 = _11948;
                                                _19555 = _19556;
                                                _19550 = _11772.x;
                                            }
                                            else
                                            {
                                                bool _12015 = _11772.z > 0.0;
                                                float _19552;
                                                if (_12015)
                                                {
                                                    _19552 = _11772.x;
                                                }
                                                else
                                                {
                                                    _19552 = -_11772.x;
                                                }
                                                _19565 = _12015 ? 4 : 5;
                                                _19560 = _11944.z;
                                                _19555 = -_11772.y;
                                                _19550 = _19552;
                                            }
                                            _19563 = _19565;
                                            _19558 = _19560;
                                            _19553 = _19555;
                                            _19548 = _19550;
                                        }
                                        float2 _12040 = (float2(_19548, _19553) / float2(2.0 * _19558)) + float2(0.5);
                                        _12040.y = 1.0 - _12040.y;
                                        float3 _11796 = float3(fast::clamp(_11635 + (_12040 * float2(0.03125)), _11700, _11706), _11685);
                                        float _19568;
                                        do
                                        {
                                            if (_19563 == 0)
                                            {
                                                _19568 = _2194.sample_compare(_2194Smplr, _11796.xy, _11685);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19563 == 1)
                                                {
                                                    _19568 = _2205.sample_compare(_2205Smplr, _11796.xy, _11685);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19563 == 2)
                                                    {
                                                        _19568 = _2216.sample_compare(_2216Smplr, _11796.xy, _11685);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19563 == 3)
                                                        {
                                                            _19568 = _2227.sample_compare(_2227Smplr, _11796.xy, _11685);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19563 == 4)
                                                            {
                                                                _19568 = _2238.sample_compare(_2238Smplr, _11796.xy, _11685);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19568 = _2245.sample_compare(_2245Smplr, _11796.xy, _11685);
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
                                        _11800 = _19547 + _19568;
                                    }
                                    _19585 = _19547 / float(_11726);
                                    break;
                                } while(false);
                                if (_19585 <= 0.0)
                                {
                                    _19712 = _18969;
                                    _19711 = _18966;
                                    break;
                                }
                                bool _11493 = !_11456;
                                bool _11499;
                                if (_11493)
                                {
                                    _11499 = _353._m19 != 0;
                                }
                                else
                                {
                                    _11499 = _11493;
                                }
                                float _19698;
                                if (_11499)
                                {
                                    float _19665;
                                    do
                                    {
                                        float3 _12134 = fast::normalize(float3(dot(_11445, _4022._m4), dot(_11445, _4022._m5), dot(_11445, _4022._m3)));
                                        float2 _12147 = ((_12134.xy / float2(fast::max(_12134.z, 0.100000001490116119384765625))) * _4678) * _4678;
                                        float _12153 = length(_12147) / exp2(_4039.y);
                                        float _12255 = fast::clamp((_12153 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12255 <= 0.0)
                                        {
                                            _19665 = 1.0;
                                            break;
                                        }
                                        float3 _12262 = float3(_18643, 1.0);
                                        float4 _12264 = _1030.sample(_1030Smplr, _12262.xy, uint(rint(_12262.z)), level(_4039.y));
                                        float _12265 = _12264.w;
                                        float _12166 = 1.0 - _12265;
                                        float _12169 = _12255 * _12166;
                                        float _12186 = fast::clamp(ceil(((_12153 * _12169) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _12203 = float3((_12147 * _12169) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _12166) / float3(_12186);
                                        float _19660;
                                        float3 _19663;
                                        _19663 = float3(_18643, _12265);
                                        _19660 = 0.0;
                                        int _19659 = 0;
                                        for (;;)
                                        {
                                            bool _12215 = _19659 < int(_12186);
                                            bool _12221;
                                            if (_12215)
                                            {
                                                _12221 = (_19660 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12221 = _12215;
                                            }
                                            if (_12221)
                                            {
                                                float3 _12225 = _19663 + _12203;
                                                float3 _12272 = float3(_12225.xy, 1.0);
                                                _19663 = _12225;
                                                _19660 = fast::max(_19660, _1030.sample(_1030Smplr, _12272.xy, uint(rint(_12272.z)), level(_4039.y)).w - _12225.z);
                                                _19659++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19665 = fast::clamp(1.0 - (_19660 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11506 = _19585 * _19665;
                                    if (_11506 <= 0.0)
                                    {
                                        _19712 = _18969;
                                        _19711 = _18966;
                                        break;
                                    }
                                    _19698 = _11506;
                                }
                                else
                                {
                                    _19698 = _19585;
                                }
                                float _12294 = fast::max(0.0, _11460);
                                float3 _12299 = fast::normalize(_11445 + _4027);
                                float _12312 = fast::max(0.0, dot(_4027, _18951));
                                float _12314 = _18950.w + 2.0;
                                float _12315 = 2.0 / _12314;
                                float _12321 = 1.0 - _12315;
                                float _12374 = 1.0 - fast::clamp(fast::max(0.0, dot(_12299, _4027)), 0.0, 1.0);
                                float _12377 = _12374 * _12374;
                                _19712 = _18969 + ((_11565 * _19527) * _19698);
                                _19711 = _18966 + (((_11565 * _19698) * (_18290.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10925, fast::max(_10927, _10929)), 0.0, 1.0)) - _18290.xyz) * ((_12377 * _12377) * _12374)))) * ((((_12314 * 0.5) * powr(fast::max(0.0, dot(_12299, _18951)), _18950.w)) * (0.5 / fast::max((_12312 * sqrt(((_12294 * _12294) * _12321) + _12315)) + (_12294 * sqrt(((_12312 * _12312) * _12321) + _12315)), 9.9999997473787516355514526367188e-05))) * _12294));
                                break;
                            } while(false);
                        }
                        _18968 = _18969;
                        _18965 = _18966;
                    }
                    else
                    {
                        _18968 = float3(0.0);
                        _18965 = float3(0.0);
                    }
                    float3 _18964;
                    float3 _18967;
                    _18967 = _18968;
                    _18964 = _18965;
                    spvUnsafeArray<uint4, 4> _11093;
                    float3 _20552;
                    float3 _20553;
                    for (int _18955 = 0; _18955 < _3147._m0; _18967 = _20553, _18964 = _20552, _18955++)
                    {
                        _11093[0] = _3154._m1[0u];
                        _11093[1] = _3154._m1[1u];
                        _11093[2] = _3154._m1[2u];
                        _11093[3] = _3154._m1[3u];
                        if ((_11093[_18955 >> 7][(_18955 >> 5) & 3] & (1u << uint(_18955 & 31))) != 0u)
                        {
                            float3 _19494;
                            float3 _19495;
                            do
                            {
                                float3 _12446 = _3147._m1[_18955]._m0.xyz - _4022._m0;
                                float _12455 = fast::clamp(1.0 - (length(_12446) / _3147._m1[_18955]._m0.w), 0.0, 1.0);
                                if (_12455 <= 0.0)
                                {
                                    _19495 = _18967;
                                    _19494 = _18964;
                                    break;
                                }
                                float3 _12469 = fast::normalize(_353._m2 * float4(_12446, 0.0)).xyz;
                                bool _12480 = _1054._m13 != 0;
                                float _12484 = dot(_12469, _18951);
                                float _19310;
                                if ((((_1054._m7 & 112) != int(0u)) || ((_1054._m7 & 8) != int(0u))) || _12480)
                                {
                                    _19310 = abs(_12484);
                                }
                                else
                                {
                                    _19310 = fast::max(0.0, _12484);
                                }
                                if ((_12455 * _19310) <= 0.0)
                                {
                                    _19495 = _18967;
                                    _19494 = _18964;
                                    break;
                                }
                                float3 _12576 = (_3147._m1[_18955]._m1.xyz * _3147._m1[_18955]._m1.w) * _353._m13;
                                float3 _12589 = powr(fast::max(mix(float3(dot(_12576, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12576, float3(_353._m14)) * _12455, float3(0.0)), float3(2.2000000476837158203125));
                                float _19368;
                                do
                                {
                                    if (_3147._m1[_18955]._m2.x < 0.0)
                                    {
                                        _19368 = 1.0;
                                        break;
                                    }
                                    float2 _12652 = float2(int2(_2194.get_width(), _2194.get_height()));
                                    float2 _12659 = _3147._m1[_18955]._m2 / _12652;
                                    float3 _12669 = _4022._m0 - _3147._m1[_18955]._m0.xyz;
                                    float _12681 = ((_3147._m1[_18955]._m0.w * 3.0) * (length(_12669) / _3147._m1[_18955]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12703 = (_4022._m0 + ((_4022._m1 * _12681) * (1.0 - fast::max(dot(_4022._m1, fast::normalize(-_12669)), 0.0)))) - _3147._m1[_18955]._m0.xyz;
                                    float _12709 = length(_12703) / _3147._m1[_18955]._m0.w;
                                    float3 _12840 = abs(_12703);
                                    float _12842 = _12840.x;
                                    float _12844 = _12840.y;
                                    bool _12845 = _12842 >= _12844;
                                    bool _12853;
                                    if (_12845)
                                    {
                                        _12853 = _12842 >= _12840.z;
                                    }
                                    else
                                    {
                                        _12853 = _12845;
                                    }
                                    int _19313;
                                    if (_12853)
                                    {
                                        _19313 = (_12703.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12879 = _12844 >= _12842;
                                        bool _12887;
                                        if (_12879)
                                        {
                                            _12887 = _12844 >= _12840.z;
                                        }
                                        else
                                        {
                                            _12887 = _12879;
                                        }
                                        int _19315;
                                        if (_12887)
                                        {
                                            _19315 = (_12703.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19315 = (_12703.z > 0.0) ? 4 : 5;
                                        }
                                        _19313 = _19315;
                                    }
                                    float3 _19318;
                                    float3 _19323;
                                    if (_19313 == 0)
                                    {
                                        _19323 = float3(0.0, -1.0, 0.0);
                                        _19318 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19319;
                                        float3 _19324;
                                        if (_19313 == 1)
                                        {
                                            _19324 = float3(0.0, -1.0, 0.0);
                                            _19319 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19320;
                                            float3 _19325;
                                            if (_19313 == 2)
                                            {
                                                _19325 = float3(0.0, 0.0, 1.0);
                                                _19320 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12951 = _19313 == 3;
                                                float3 _19321;
                                                if (_12951)
                                                {
                                                    _19321 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19321 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19313 == 4));
                                                }
                                                _19325 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12951));
                                                _19320 = _19321;
                                            }
                                            _19324 = _19325;
                                            _19319 = _19320;
                                        }
                                        _19323 = _19324;
                                        _19318 = _19319;
                                    }
                                    float2 _12721 = float2(0.5) / _12652;
                                    float2 _12724 = _12659 + _12721;
                                    float2 _12730 = (_12659 + float2(0.03125)) - _12721;
                                    float _12737 = _12455 * fast::clamp(1.0 - (_4032 * 0.00048828125), 0.0, 1.0);
                                    int _19328;
                                    if (_12737 > 0.300000011920928955078125)
                                    {
                                        _19328 = 1;
                                    }
                                    else
                                    {
                                        _19328 = (_12737 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12750 = max(1, (_353._m18 / _19328));
                                    float _19330;
                                    _19330 = 0.0;
                                    float _12824;
                                    for (int _19329 = 0; _19329 < _12750; _19330 = _12824, _19329++)
                                    {
                                        float3 _12796 = _12703 + (((_19318 * ((_10813 * _2461[_19329].x) - (_10811 * _2461[_19329].y))) - (_19323 * ((_10811 * _2461[_19329].x) + (_10813 * _2461[_19329].y)))) * _12681);
                                        float3 _12968 = abs(_12796);
                                        float _12970 = _12968.x;
                                        float _12972 = _12968.y;
                                        bool _12973 = _12970 >= _12972;
                                        bool _12981;
                                        if (_12973)
                                        {
                                            _12981 = _12970 >= _12968.z;
                                        }
                                        else
                                        {
                                            _12981 = _12973;
                                        }
                                        float _19331;
                                        float _19336;
                                        float _19341;
                                        int _19346;
                                        if (_12981)
                                        {
                                            bool _12987 = _12796.x > 0.0;
                                            float _19332;
                                            if (_12987)
                                            {
                                                _19332 = -_12796.z;
                                            }
                                            else
                                            {
                                                _19332 = _12796.z;
                                            }
                                            _19346 = _12987 ? 0 : 1;
                                            _19341 = _12970;
                                            _19336 = -_12796.y;
                                            _19331 = _19332;
                                        }
                                        else
                                        {
                                            bool _13007 = _12972 >= _12970;
                                            bool _13015;
                                            if (_13007)
                                            {
                                                _13015 = _12972 >= _12968.z;
                                            }
                                            else
                                            {
                                                _13015 = _13007;
                                            }
                                            float _19333;
                                            float _19338;
                                            float _19343;
                                            int _19348;
                                            if (_13015)
                                            {
                                                bool _13021 = _12796.y > 0.0;
                                                float _19339;
                                                if (_13021)
                                                {
                                                    _19339 = _12796.z;
                                                }
                                                else
                                                {
                                                    _19339 = -_12796.z;
                                                }
                                                _19348 = _13021 ? 2 : 3;
                                                _19343 = _12972;
                                                _19338 = _19339;
                                                _19333 = _12796.x;
                                            }
                                            else
                                            {
                                                bool _13039 = _12796.z > 0.0;
                                                float _19335;
                                                if (_13039)
                                                {
                                                    _19335 = _12796.x;
                                                }
                                                else
                                                {
                                                    _19335 = -_12796.x;
                                                }
                                                _19348 = _13039 ? 4 : 5;
                                                _19343 = _12968.z;
                                                _19338 = -_12796.y;
                                                _19333 = _19335;
                                            }
                                            _19346 = _19348;
                                            _19341 = _19343;
                                            _19336 = _19338;
                                            _19331 = _19333;
                                        }
                                        float2 _13064 = (float2(_19331, _19336) / float2(2.0 * _19341)) + float2(0.5);
                                        _13064.y = 1.0 - _13064.y;
                                        float3 _12820 = float3(fast::clamp(_12659 + (_13064 * float2(0.03125)), _12724, _12730), _12709);
                                        float _19351;
                                        do
                                        {
                                            if (_19346 == 0)
                                            {
                                                _19351 = _2194.sample_compare(_2194Smplr, _12820.xy, _12709);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19346 == 1)
                                                {
                                                    _19351 = _2205.sample_compare(_2205Smplr, _12820.xy, _12709);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19346 == 2)
                                                    {
                                                        _19351 = _2216.sample_compare(_2216Smplr, _12820.xy, _12709);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19346 == 3)
                                                        {
                                                            _19351 = _2227.sample_compare(_2227Smplr, _12820.xy, _12709);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19346 == 4)
                                                            {
                                                                _19351 = _2238.sample_compare(_2238Smplr, _12820.xy, _12709);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19351 = _2245.sample_compare(_2245Smplr, _12820.xy, _12709);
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
                                        _12824 = _19330 + _19351;
                                    }
                                    _19368 = _19330 / float(_12750);
                                    break;
                                } while(false);
                                if (_19368 <= 0.0)
                                {
                                    _19495 = _18967;
                                    _19494 = _18964;
                                    break;
                                }
                                bool _12517 = !_12480;
                                bool _12523;
                                if (_12517)
                                {
                                    _12523 = _353._m19 != 0;
                                }
                                else
                                {
                                    _12523 = _12517;
                                }
                                float _19481;
                                if (_12523)
                                {
                                    float _19448;
                                    do
                                    {
                                        float3 _13158 = fast::normalize(float3(dot(_12469, _4022._m4), dot(_12469, _4022._m5), dot(_12469, _4022._m3)));
                                        float2 _13171 = ((_13158.xy / float2(fast::max(_13158.z, 0.100000001490116119384765625))) * _4678) * _4678;
                                        float _13177 = length(_13171) / exp2(_4039.y);
                                        float _13279 = fast::clamp((_13177 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13279 <= 0.0)
                                        {
                                            _19448 = 1.0;
                                            break;
                                        }
                                        float3 _13286 = float3(_18643, 1.0);
                                        float4 _13288 = _1030.sample(_1030Smplr, _13286.xy, uint(rint(_13286.z)), level(_4039.y));
                                        float _13289 = _13288.w;
                                        float _13190 = 1.0 - _13289;
                                        float _13193 = _13279 * _13190;
                                        float _13210 = fast::clamp(ceil(((_13177 * _13193) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                        float3 _13227 = float3((_13171 * _13193) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _13190) / float3(_13210);
                                        float _19443;
                                        float3 _19446;
                                        _19446 = float3(_18643, _13289);
                                        _19443 = 0.0;
                                        int _19442 = 0;
                                        for (;;)
                                        {
                                            bool _13239 = _19442 < int(_13210);
                                            bool _13245;
                                            if (_13239)
                                            {
                                                _13245 = (_19443 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13245 = _13239;
                                            }
                                            if (_13245)
                                            {
                                                float3 _13249 = _19446 + _13227;
                                                float3 _13296 = float3(_13249.xy, 1.0);
                                                _19446 = _13249;
                                                _19443 = fast::max(_19443, _1030.sample(_1030Smplr, _13296.xy, uint(rint(_13296.z)), level(_4039.y)).w - _13249.z);
                                                _19442++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19448 = fast::clamp(1.0 - (_19443 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12530 = _19368 * _19448;
                                    if (_12530 <= 0.0)
                                    {
                                        _19495 = _18967;
                                        _19494 = _18964;
                                        break;
                                    }
                                    _19481 = _12530;
                                }
                                else
                                {
                                    _19481 = _19368;
                                }
                                float _13318 = fast::max(0.0, _12484);
                                float3 _13323 = fast::normalize(_12469 + _4027);
                                float _13336 = fast::max(0.0, dot(_4027, _18951));
                                float _13338 = _18950.w + 2.0;
                                float _13339 = 2.0 / _13338;
                                float _13345 = 1.0 - _13339;
                                float _13398 = 1.0 - fast::clamp(fast::max(0.0, dot(_13323, _4027)), 0.0, 1.0);
                                float _13401 = _13398 * _13398;
                                _19495 = _18967 + ((_12589 * _19310) * _19481);
                                _19494 = _18964 + (((_12589 * _19481) * (_18290.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10925, fast::max(_10927, _10929)), 0.0, 1.0)) - _18290.xyz) * ((_13401 * _13401) * _13398)))) * ((((_13338 * 0.5) * powr(fast::max(0.0, dot(_13323, _18951)), _18950.w)) * (0.5 / fast::max((_13336 * sqrt(((_13318 * _13318) * _13345) + _13339)) + (_13318 * sqrt(((_13336 * _13336) * _13345) + _13339)), 9.9999997473787516355514526367188e-05))) * _13318));
                                break;
                            } while(false);
                            _20553 = _19495;
                            _20552 = _19494;
                        }
                        else
                        {
                            _20553 = _18967;
                            _20552 = _18964;
                        }
                    }
                    float3 _19018;
                    do
                    {
                        float4 _13517 = _1442.sample(_1442Smplr, _4022._m7);
                        float3 _13525 = ((_13517.xyz * 2.0) - float3(1.0)) * _353._m15;
                        float _13443 = length(_13525);
                        if (_13443 == 0.0)
                        {
                            _19018 = _18967;
                            break;
                        }
                        float _13469 = _13443 * ((dot(_4022._m3, fast::normalize(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz) * _13525)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13469 == 0.0)
                        {
                            _19018 = _18967;
                            break;
                        }
                        float3 _13485 = (_4022._m0 * 0.0500000007450580596923828125) + float3(float(_353._m11) * 0.0005000000237487256526947021484375);
                        float3 _13540 = floor(_13485);
                        float3 _13543 = _13485 - _13540;
                        float3 _13551 = (_13543 * _13543) * (float3(3.0) - (_13543 * 2.0));
                        float3 _13625 = fract(_13540 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13634 = _13625 + float3(dot(_13625, _13625.yxz + float3(19.1900005340576171875)));
                        float _13636 = _13634.x;
                        float _13638 = _13634.y;
                        float _13641 = _13634.z;
                        float3 _13668 = fract((_13540 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13677 = _13668 + float3(dot(_13668, _13668.yxz + float3(19.1900005340576171875)));
                        float _13679 = _13677.x;
                        float _13681 = _13677.y;
                        float _13684 = _13677.z;
                        float _13565 = _13551.x;
                        float3 _13711 = fract((_13540 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13720 = _13711 + float3(dot(_13711, _13711.yxz + float3(19.1900005340576171875)));
                        float _13722 = _13720.x;
                        float _13724 = _13720.y;
                        float _13727 = _13720.z;
                        float3 _13754 = fract((_13540 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13763 = _13754 + float3(dot(_13754, _13754.yxz + float3(19.1900005340576171875)));
                        float _13765 = _13763.x;
                        float _13767 = _13763.y;
                        float _13770 = _13763.z;
                        float _13583 = _13551.z;
                        float3 _13797 = fract((_13540 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13806 = _13797 + float3(dot(_13797, _13797.yxz + float3(19.1900005340576171875)));
                        float _13808 = _13806.x;
                        float _13810 = _13806.y;
                        float _13813 = _13806.z;
                        float3 _13840 = fract((_13540 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13849 = _13840 + float3(dot(_13840, _13840.yxz + float3(19.1900005340576171875)));
                        float _13851 = _13849.x;
                        float _13853 = _13849.y;
                        float _13856 = _13849.z;
                        float3 _13883 = fract((_13540 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13892 = _13883 + float3(dot(_13883, _13883.yxz + float3(19.1900005340576171875)));
                        float _13894 = _13892.x;
                        float _13896 = _13892.y;
                        float _13899 = _13892.z;
                        float3 _13926 = fract((_13540 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13935 = _13926 + float3(dot(_13926, _13926.yxz + float3(19.1900005340576171875)));
                        float _13937 = _13935.x;
                        float _13939 = _13935.y;
                        float _13942 = _13935.z;
                        float _13620 = mix(mix(mix(dot(_13543, float3(-1.0) + (fract(float3((_13636 + _13638) * _13641, (_13636 + _13641) * _13638, (_13638 + _13641) * _13636)) * 2.0)), dot(_13543 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13679 + _13681) * _13684, (_13679 + _13684) * _13681, (_13681 + _13684) * _13679)) * 2.0)), _13565), mix(dot(_13543 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13722 + _13724) * _13727, (_13722 + _13727) * _13724, (_13724 + _13727) * _13722)) * 2.0)), dot(_13543 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13765 + _13767) * _13770, (_13765 + _13770) * _13767, (_13767 + _13770) * _13765)) * 2.0)), _13565), _13583), mix(mix(dot(_13543 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13808 + _13810) * _13813, (_13808 + _13813) * _13810, (_13810 + _13813) * _13808)) * 2.0)), dot(_13543 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13851 + _13853) * _13856, (_13851 + _13856) * _13853, (_13853 + _13856) * _13851)) * 2.0)), _13565), mix(dot(_13543 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13894 + _13896) * _13899, (_13894 + _13899) * _13896, (_13896 + _13899) * _13894)) * 2.0)), dot(_13543 - float3(1.0), float3(-1.0) + (fract(float3((_13937 + _13939) * _13942, (_13937 + _13942) * _13939, (_13939 + _13942) * _13937)) * 2.0)), _13565), _13583), _13551.y);
                        _19018 = _18967 + fast::max(float3(0.0), ((_11249 + _18967) * _13469) * fast::clamp(powr(1.019999980926513671875 - abs(_13620), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13992 = (_1054._m7 & 112) != int(0u);
                    bool _13996 = (_1054._m7 & 8) != int(0u);
                    bool _13999 = _1054._m13 != 0;
                    float _14137 = 1.0 - fast::clamp(_10797 * 0.001953125, 0.0, 1.0);
                    float3 _19020;
                    float3 _19021;
                    _19021 = _19018;
                    _19020 = _18964;
                    float3 _20566;
                    float3 _20567;
                    float _20722;
                    float _19168;
                    for (int _19019 = 0; _19019 < _353._m27; _19168 = _20722, _19021 = _20567, _19020 = _20566, _19019++)
                    {
                        float3 _14021 = fast::normalize(_353._m2 * float4(_353._m29[_19019]._m0.xyz, 0.0)).xyz;
                        float _14025 = dot(_14021, _18951);
                        float _19136;
                        if ((_13992 || _13996) || _13999)
                        {
                            _19136 = abs(_14025);
                        }
                        else
                        {
                            _19136 = fast::max(0.0, _14025);
                        }
                        if (_19136 <= 0.0)
                        {
                            _20722 = _19168;
                            _20567 = _19021;
                            _20566 = _19020;
                            continue;
                        }
                        float _19202;
                        if (_353._m29[_19019]._m5 > 0.0)
                        {
                            float _14181 = mix(1.0, _1636.sample(_1636Smplr, (((_4022._m0.xy + (_353._m41.xy * (_353._m41.z - _4022._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19019]._m5 * fast::clamp(1.0 - ((_4022._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                            if (_14181 <= 0.0)
                            {
                                _20722 = _19168;
                                _20567 = _19021;
                                _20566 = _19020;
                                continue;
                            }
                            _19202 = _14181;
                        }
                        else
                        {
                            _19202 = 1.0;
                        }
                        float _19163;
                        do
                        {
                            if (_353._m29[_19019]._m3 == 0)
                            {
                                _19163 = 1.0;
                                break;
                            }
                            float2 _14233 = float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy);
                            bool _19155;
                            float _19164;
                            int _19139 = 0;
                            for (;;)
                            {
                                if (_19139 < _353._m29[_19019]._m3)
                                {
                                    int _14316 = _19139 / 4;
                                    int _14318 = spvSMod(_19139, 4);
                                    float4 _14334 = _353._m29[_19019]._m7[_19139] * float4(_4022._m0 + (_11195 * _353._m29[_19019]._m2[_14316][_14318]), 1.0);
                                    float _14337 = _14334.x * 0.5;
                                    float _14338 = _14337 + 0.5;
                                    float _14341 = _14334.y * 0.5;
                                    float _14342 = 0.5 - _14341;
                                    float _14344 = _14334.z;
                                    float3 _14345 = float3(_14338, _14342, _14344);
                                    float _14361 = _14233.x * 2.0;
                                    float _14362 = fast::min(fast::min(_14338, _14342), fast::min(0.5 - _14337, _14341 + 0.5)) - _14361;
                                    if ((isunordered(_14362, 0.0) || _14362 < 0.0))
                                    {
                                        _19139++;
                                        continue;
                                    }
                                    float _14410 = float(_353._m29[_19019]._m4 + _19139);
                                    int _19140;
                                    float _19141;
                                    _19141 = 0.0;
                                    _19140 = -1;
                                    float _19162;
                                    for (; _19140 <= 1; _19141 = _19162, _19140++)
                                    {
                                        _19162 = _19141;
                                        for (int _19160 = -1; _19160 <= 1; )
                                        {
                                            float4 _14437 = float4(_14345.xy + (float2(float(_19140), float(_19160)) * _14233), _14410, _14344);
                                            _19162 += _1752.sample_compare(_1752Smplr, _14437.xy, uint(rint(_14437.z)), _14344);
                                            _19160++;
                                            continue;
                                        }
                                    }
                                    float _14451 = _19141 * 0.111111111938953399658203125;
                                    int _14382 = _19139 + 1;
                                    bool _14388 = _353._m29[_19019]._m6 > 0.0;
                                    float _19142;
                                    if ((_14382 == _353._m29[_19019]._m3) && _14388)
                                    {
                                        _19142 = mix(1.0, _14451, fast::clamp(_14362 / _353._m29[_19019]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _19142 = _14451;
                                    }
                                    float _14258 = _14362 * 10.0;
                                    bool _14260 = _14258 < 1.0;
                                    bool _14267;
                                    if (_14260)
                                    {
                                        _14267 = _14382 < _353._m29[_19019]._m3;
                                    }
                                    else
                                    {
                                        _14267 = _14260;
                                    }
                                    float _19152;
                                    if (_14267)
                                    {
                                        float4 _14476 = _353._m29[_19019]._m7[_14382] * float4(_4022._m0 + (_11195 * _353._m29[_19019]._m2[_14382 / 4][spvSMod(_14382, 4)]), 1.0);
                                        float _14479 = _14476.x * 0.5;
                                        float _14480 = _14479 + 0.5;
                                        float _14483 = _14476.y * 0.5;
                                        float _14484 = 0.5 - _14483;
                                        float _14486 = _14476.z;
                                        float3 _14487 = float3(_14480, _14484, _14486);
                                        float _14504 = fast::min(fast::min(_14480, _14484), fast::min(0.5 - _14479, _14483 + 0.5)) - _14361;
                                        float _19153;
                                        if (_14504 >= 0.0)
                                        {
                                            float _14552 = float(_353._m29[_19019]._m4 + _14382);
                                            int _19147;
                                            float _19148;
                                            _19148 = 0.0;
                                            _19147 = -1;
                                            float _19159;
                                            for (; _19147 <= 1; _19148 = _19159, _19147++)
                                            {
                                                _19159 = _19148;
                                                for (int _19157 = -1; _19157 <= 1; )
                                                {
                                                    float4 _14579 = float4(_14487.xy + (float2(float(_19147), float(_19157)) * _14233), _14552, _14486);
                                                    _19159 += _1752.sample_compare(_1752Smplr, _14579.xy, uint(rint(_14579.z)), _14486);
                                                    _19157++;
                                                    continue;
                                                }
                                            }
                                            float _14593 = _19148 * 0.111111111938953399658203125;
                                            float _19149;
                                            if (((_19139 + 2) == _353._m29[_19019]._m3) && _14388)
                                            {
                                                _19149 = mix(1.0, _14593, fast::clamp(_14504 / _353._m29[_19019]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _19149 = _14593;
                                            }
                                            _19153 = mix(_19149, _19142, _14258);
                                        }
                                        else
                                        {
                                            float _19154;
                                            if (_14388)
                                            {
                                                _19154 = mix(1.0, _19142, _14258);
                                            }
                                            else
                                            {
                                                _19154 = _19142;
                                            }
                                            _19153 = _19154;
                                        }
                                        _19152 = _19153;
                                    }
                                    else
                                    {
                                        _19152 = _19142;
                                    }
                                    _19164 = _19152;
                                    _19155 = true;
                                    break;
                                }
                                else
                                {
                                    _19164 = _19168;
                                    _19155 = false;
                                    break;
                                }
                            }
                            if (_19155)
                            {
                                _19163 = _19164;
                                break;
                            }
                            _19163 = 1.0;
                            break;
                        } while(false);
                        float _14067 = _19202 * _19163;
                        if (_14067 <= 0.0)
                        {
                            _20722 = _19163;
                            _20567 = _19021;
                            _20566 = _19020;
                            continue;
                        }
                        bool _14073 = !_13999;
                        bool _14079;
                        if (_14073)
                        {
                            _14079 = _353._m19 != 0;
                        }
                        else
                        {
                            _14079 = _14073;
                        }
                        bool _14085;
                        if (_14079)
                        {
                            _14085 = _4678 != 0.0;
                        }
                        else
                        {
                            _14085 = _14079;
                        }
                        float _19300;
                        if (_14085 && (_14137 > 0.0))
                        {
                            float _19255;
                            do
                            {
                                float3 _14631 = fast::normalize(float3(dot(_14021, _4022._m4), dot(_14021, _4022._m5), dot(_14021, _4022._m3)));
                                float2 _14644 = ((_14631.xy / float2(fast::max(_14631.z, 0.100000001490116119384765625))) * _4678) * _4678;
                                float _14650 = length(_14644) / exp2(_4039.y);
                                float _14752 = fast::clamp((_14650 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14752 <= 0.0)
                                {
                                    _19255 = 1.0;
                                    break;
                                }
                                float3 _14759 = float3(_18643, 1.0);
                                float4 _14761 = _1030.sample(_1030Smplr, _14759.xy, uint(rint(_14759.z)), level(_4039.y));
                                float _14762 = _14761.w;
                                float _14663 = 1.0 - _14762;
                                float _14666 = _14752 * _14663;
                                float _14683 = fast::clamp(ceil(((_14650 * _14666) * 2.0) * _353._m21), 1.0, 16.0 * _353._m21);
                                float3 _14700 = float3((_14644 * _14666) * (float2(1.0) / float2(int3(_1030.get_width(), _1030.get_height(), _1030.get_array_size()).xy)), _14663) / float3(_14683);
                                float _19250;
                                float3 _19253;
                                _19253 = float3(_18643, _14762);
                                _19250 = 0.0;
                                int _19249 = 0;
                                for (;;)
                                {
                                    bool _14712 = _19249 < int(_14683);
                                    bool _14718;
                                    if (_14712)
                                    {
                                        _14718 = (_19250 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14718 = _14712;
                                    }
                                    if (_14718)
                                    {
                                        float3 _14722 = _19253 + _14700;
                                        float3 _14769 = float3(_14722.xy, 1.0);
                                        _19253 = _14722;
                                        _19250 = fast::max(_19250, _1030.sample(_1030Smplr, _14769.xy, uint(rint(_14769.z)), level(_4039.y)).w - _14722.z);
                                        _19249++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19255 = fast::clamp(1.0 - (_19250 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _14097 = _14067 * mix(1.0, _19255, _14137);
                            if (_14097 <= 0.0)
                            {
                                _20722 = _19163;
                                _20567 = _19021;
                                _20566 = _19020;
                                continue;
                            }
                            _19300 = _14097;
                        }
                        else
                        {
                            _19300 = _14067;
                        }
                        float3 _14792 = (_353._m29[_19019]._m1.xyz * _353._m29[_19019]._m1.w) * _353._m13;
                        float3 _14805 = powr(fast::max(mix(float3(dot(_14792, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14792, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _14824 = fast::max(0.0, _14025);
                        float3 _14829 = fast::normalize(_14021 + _4027);
                        float _14842 = fast::max(0.0, dot(_4027, _18951));
                        float _14844 = _18950.w + 2.0;
                        float _14845 = 2.0 / _14844;
                        float _14851 = 1.0 - _14845;
                        float _14904 = 1.0 - fast::clamp(fast::max(0.0, dot(_14829, _4027)), 0.0, 1.0);
                        float _14907 = _14904 * _14904;
                        _20722 = _19163;
                        _20567 = _19021 + ((_14805 * _19136) * _19300);
                        _20566 = _19020 + (((_14805 * _19300) * (_18290.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_10925, fast::max(_10927, _10929)), 0.0, 1.0)) - _18290.xyz) * ((_14907 * _14907) * _14904)))) * ((((_14844 * 0.5) * powr(fast::max(0.0, dot(_14829, _18951)), _18950.w)) * (0.5 / fast::max((_14842 * sqrt(((_14824 * _14824) * _14851) + _14845)) + (_14824 * sqrt(((_14842 * _14842) * _14851) + _14845)), 9.9999997473787516355514526367188e-05))) * _14824));
                    }
                    _19028 = _19020;
                    _19023 = _19021;
                    _19022 = _11249;
                }
                else
                {
                    _19028 = float3(0.0);
                    _19023 = float3(0.0);
                    _19022 = float3(0.0);
                }
                float3 _19037;
                float3 _19038;
                float3 _19039;
                if (_10799 > 0.0)
                {
                    float3 _10837 = float3(_10799);
                    bool _14955;
                    if (_3961)
                    {
                        _14955 = (_1054._m7 & 120) == 0;
                    }
                    else
                    {
                        _14955 = _3961;
                    }
                    float3 _14958 = fast::normalize(_4022._m1);
                    float3 _19025;
                    _19025 = float3(0.0);
                    float3 _20568;
                    for (int _19024 = 0; _19024 < _353._m27; _19025 = _20568, _19024++)
                    {
                        float _14971 = dot(_353._m29[_19024]._m0.xyz, _14958);
                        float _19114;
                        if (_14955)
                        {
                            _19114 = fast::max(0.0, _14971);
                        }
                        else
                        {
                            _19114 = abs(_14971);
                        }
                        if (_19114 <= 0.0)
                        {
                            _20568 = _19025;
                            continue;
                        }
                        float _19116;
                        if (_353._m29[_19024]._m5 > 0.0)
                        {
                            _19116 = mix(1.0, _1636.sample(_1636Smplr, (((_4022._m0.xy + (_353._m41.xy * (_353._m41.z - _4022._m0.z))) - _353._m40.xy) * _353._m40.zw), level(0.0)).x, _353._m29[_19024]._m5 * fast::clamp(1.0 - ((_4022._m0.z - _353._m41.z) * _353._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _19116 = 1.0;
                        }
                        float _19129;
                        if (_19116 > 0.0)
                        {
                            float _19119;
                            do
                            {
                                int _15087 = _353._m29[_19024]._m3 - 1;
                                if (_15087 < 0)
                                {
                                    _19119 = 1.0;
                                    break;
                                }
                                float4 _15168 = _353._m29[_19024]._m7[_15087] * float4(_4022._m0 + (_14958 * _353._m29[_19024]._m2[_15087 / 4][spvSMod(_15087, 4)]), 1.0);
                                float _15171 = _15168.x * 0.5;
                                float _15172 = _15171 + 0.5;
                                float _15175 = _15168.y * 0.5;
                                float _15176 = 0.5 - _15175;
                                float _15178 = _15168.z;
                                float _15196 = fast::min(fast::min(_15172, _15176), fast::min(0.5 - _15171, _15175 + 0.5)) - ((float2(1.0) / float2(int3(_1752.get_width(), _1752.get_height(), _1752.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_15196, 0.0) || _15196 < 0.0))
                                {
                                    _19119 = 1.0;
                                    break;
                                }
                                float4 _15123 = float4(_15172, _15176, float(_353._m29[_19024]._m4 + _15087), _15178);
                                float _15125 = _1752.sample_compare(_1752Smplr, _15123.xy, uint(rint(_15123.z)), _15178);
                                float _19118;
                                if (_353._m29[_19024]._m6 > 0.0)
                                {
                                    _19118 = mix(1.0, _15125, fast::clamp(_15196 / _353._m29[_19024]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19118 = _15125;
                                }
                                _19119 = _19118;
                                break;
                            } while(false);
                            _19129 = _19116 * _19119;
                        }
                        else
                        {
                            _19129 = _19116;
                        }
                        float3 _15218 = (_353._m29[_19024]._m1.xyz * _353._m29[_19024]._m1.w) * _353._m13;
                        _20568 = _19025 + ((powr(fast::max(mix(float3(dot(_15218, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _15218, float3(_353._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19114) * _19129);
                    }
                    _19039 = mix(_19022, _4022._m9, _10837);
                    _19038 = mix(_19023, _4022._m10 + _19025, _10837);
                    _19037 = _19028 * (1.0 - _10799);
                }
                else
                {
                    _19039 = _19022;
                    _19038 = _19023;
                    _19037 = _19028;
                }
                float4 _4492 = out.m_3956;
                float3 _15252 = powr(fast::max((powr(fast::max(_4492.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _19039 + _19038, float3(_1054._m18))) + (_19037 * _1054._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3956.x = _15252.x;
                out.m_3956.y = _15252.y;
                out.m_3956.z = _15252.z;
            }
            if ((_1054._m13 & 262144) == 262144)
            {
                float4 _4517 = out.m_3956;
                float3 _4519 = _4517.xyz + (_18669.xyz * _1054._m19);
                out.m_3956.x = _4519.x;
                out.m_3956.y = _4519.y;
                out.m_3956.z = _4519.z;
            }
            float4 _4527 = out.m_3956;
            float4 _19112;
            do
            {
                float _15380 = _353._m6.w * _353._m34;
                float3 _15454 = transpose(float3x3(_353._m2[0].xyz, _353._m2[1].xyz, _353._m2[2].xyz)) * _353._m2[3].xyz;
                float3 _15455 = -_15454;
                float _15407 = _15455.z;
                float _15411 = fast::min(_15407, _4022._m0.z);
                float _15415 = fast::max(_15407, _4022._m0.z);
                float _15418 = _15415 - _15411;
                float _19089;
                if (_15418 > 1.0)
                {
                    _19089 = ((fast::min(_15415, _353._m35) - fast::min(_15411, _353._m35)) + (_353._m37 * (exp((-fast::max(fast::max(_15411, _353._m35) - _353._m35, 0.0)) / _353._m37) - exp((-fast::max(fast::max(_15415, _353._m35) - _353._m35, 0.0)) / _353._m37)))) / _15418;
                }
                else
                {
                    _19089 = exp((-fast::max((0.5 * (_15411 + _15415)) - _353._m35, 0.0)) / _353._m37);
                }
                float _15394 = _15380 * smoothstep(_353._m7.x, fast::max(_353._m7.y, _353._m7.x + 1.0), _4032 * mix(_19089, 1.0, _353._m36));
                float _19094;
                do
                {
                    if (_353._m6.w <= 0.0)
                    {
                        _19094 = 0.0;
                        break;
                    }
                    float _19090;
                    do
                    {
                        if (_353._m28.y <= 0.0)
                        {
                            _19090 = 0.0;
                            break;
                        }
                        _19090 = smoothstep(_353._m28.x, fast::max(_353._m28.y, _353._m28.x + 1.0), distance(_15455, _4022._m0));
                        break;
                    } while(false);
                    float _19093;
                    do
                    {
                        if (_353._m7.w <= 0.0)
                        {
                            _19093 = 0.0;
                            break;
                        }
                        float _19092;
                        _19092 = 0.0;
                        for (int _19091 = 0; _19091 < 16; )
                        {
                            float2 _15622 = mix(_15455.xy, _4022._m0.xy, float2((float(_19091) + 0.5) * 0.0625));
                            float2 _15633 = fast::min(_15622 - _353._m8.xy, _353._m8.zw - _15622);
                            _19092 += (1.0 - smoothstep(0.0, _353._m7.w, fast::min(_15633.x, _15633.y)));
                            _19091++;
                            continue;
                        }
                        _19093 = 1.0 - exp(-(((_19092 * 0.375) * distance(_15455.xy, _4022._m0.xy)) / _353._m7.w));
                        break;
                    } while(false);
                    _19094 = _353._m6.w * fast::max(_19090, _19093);
                    break;
                } while(false);
                float _19101;
                if ((_1054._m13 & 16777216) == 16777216)
                {
                    _19101 = 1.0 - smoothstep(_1054._m23, _1054._m24, _4032);
                }
                else
                {
                    _19101 = 1.0;
                }
                if ((_1054._m13 & 67108864) == 67108864)
                {
                    float3 _15294 = mix(_4527.xyz, _353._m6.xyz, float3(_15394));
                    float4 _18541;
                    _18541.x = _15294.x;
                    _18541.y = _15294.y;
                    _18541.z = _15294.z;
                    float3 _15673 = fast::normalize(_4022._m0 + _15454);
                    float4 _15707 = _925.sample(_925Smplr, float3(-_15673.x, _15673.yz));
                    float _15730 = fast::max(dot(_15673, _353._m31.xyz), 0.0);
                    float _15734 = 1.0 - abs(_15673.z);
                    float _19107;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19107 = 0.0;
                            break;
                        }
                        float3 _15789 = fast::normalize(_15673);
                        float _15791 = _15789.z;
                        float _19106;
                        if (_15791 > 0.0)
                        {
                            _19106 = fast::clamp((fast::max(_353._m35 - _15407, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15407, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15791 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19106 = 1.0;
                        }
                        _19107 = (_15380 * (1.0 - smoothstep(0.0, _353._m7.z, _15791))) * mix(_19106, 1.0, _353._m36);
                        break;
                    } while(false);
                    _19112 = float4(mix(_18541.xyz, mix((_15707.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15730 * _15730) * _15730) * _15730) * _15734) * _15734) + (0.5 * powr(_15730, 64.0)))), _353._m6.xyz, float3(fast::max(_19107, _353._m6.w * _353._m30.w))), float3(_19094)), _4527.w * _19101);
                    break;
                }
                float4 _19113;
                if (_1054._m25 < 0.0)
                {
                    float3 _15331 = mix(_4527.xyz, _353._m6.xyz, float3(_15394));
                    float4 _18563 = _4527;
                    _18563.x = _15331.x;
                    _18563.y = _15331.y;
                    _18563.z = _15331.z;
                    float3 _15874 = fast::normalize(_4022._m0 + _15454);
                    float4 _15908 = _925.sample(_925Smplr, float3(-_15874.x, _15874.yz));
                    float _15931 = fast::max(dot(_15874, _353._m31.xyz), 0.0);
                    float _15935 = 1.0 - abs(_15874.z);
                    float _19103;
                    do
                    {
                        if (_353._m7.z <= 0.0)
                        {
                            _19103 = 0.0;
                            break;
                        }
                        float3 _15990 = fast::normalize(_15874);
                        float _15992 = _15990.z;
                        float _19102;
                        if (_15992 > 0.0)
                        {
                            _19102 = fast::clamp((fast::max(_353._m35 - _15407, 0.0) + (_353._m37 * exp((-fast::max(fast::max(_15407, _353._m35) - _353._m35, 0.0)) / _353._m37))) / (_15992 * _353._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19102 = 1.0;
                        }
                        _19103 = (_15380 * (1.0 - smoothstep(0.0, _353._m7.z, _15992))) * mix(_19102, 1.0, _353._m36);
                        break;
                    } while(false);
                    float3 _15344 = mix(_18563.xyz, mix((_15908.xyz * _353._m30.xyz) + (_353._m33.xyz * ((((((_15931 * _15931) * _15931) * _15931) * _15935) * _15935) + (0.5 * powr(_15931, 64.0)))), _353._m6.xyz, float3(fast::max(_19103, _353._m6.w * _353._m30.w))), float3(_19094));
                    float4 _18576 = _18563;
                    _18576.x = _15344.x;
                    _18576.y = _15344.y;
                    _18576.z = _15344.z;
                    _19113 = _18576;
                }
                else
                {
                    _19113 = mix(float4(_1054._m25, _1054._m25, _1054._m25, _1054._m26), _4527, float4(((1.0 - _15394) * (1.0 - _19094)) * _19101));
                }
                _19112 = _19113;
                break;
            } while(false);
            out.m_3956 = _19112;
        }
        if (_353._m26 == 1)
        {
            float3 _19930;
            do
            {
                int3 _16119 = clamp(int3(floor(((_4022._m0 - _353._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_353._m5._m3.xyz) - int3(1));
                int _16146 = (((((_16119.z * int(_353._m5._m3.y)) + _16119.y) * int(_353._m5._m3.x)) + _16119.x) * 2) + 1;
                if (_1368._m0[_16146] < 3)
                {
                    _19930 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1368._m0[_16146] < 6)
                    {
                        _19930 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1368._m0[_16146] < 9)
                        {
                            _19930 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19930 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3956.x = _19930.x;
            out.m_3956.y = _19930.y;
            out.m_3956.z = _19930.z;
        }
        break;
    } while(false);
    return out;
}


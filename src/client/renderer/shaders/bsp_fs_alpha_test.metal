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

struct _268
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

struct _334
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _339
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

struct _341
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _334 _m5;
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
    _339 _m29[2];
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

struct _1014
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
};

struct _1364
{
    int _m0[1];
};

struct _1381
{
    int _m0[1];
};

struct _3008
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3010
{
    int _m0;
    _3008 _m1[1];
};

struct _3040
{
    int _m0;
    _3008 _m1[1];
};

struct _3047
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _17396 = {};
constant float4 _19864 = {};

constant spvUnsafeArray<float2, 16> _2457 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3735 [[color(0)]];
    float m_3723 [[color(1)]];
};

struct main0_in
{
    float3 m_3801_m0 [[user(locn0)]];
    float3 m_3801_m1 [[user(locn1)]];
    float3 m_3801_m2 [[user(locn2)]];
    float3 m_3801_m3 [[user(locn3)]];
    float3 m_3801_m4 [[user(locn4)]];
    float3 m_3801_m5 [[user(locn5)]];
    float2 m_3801_m6 [[user(locn6)]];
    float3 m_3801_m7 [[user(locn7)]];
    float4 m_3801_m8 [[user(locn8)]];
    float3 m_3801_m9 [[user(locn9)]];
    float3 m_3801_m10 [[user(locn10)]];
    float m_3801_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3047& _3049 [[buffer(1)]], constant _1014& _1016 [[buffer(2)]], const device _3010& _3012 [[buffer(3)]], const device _3040& _3042 [[buffer(4)]], const device _1364& _1366 [[buffer(5)]], const device _1381& _1383 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2190 [[texture(1)]], depth2d<float> _2201 [[texture(2)]], depth2d<float> _2212 [[texture(3)]], depth2d<float> _2223 [[texture(4)]], depth2d<float> _2234 [[texture(5)]], depth2d<float> _2241 [[texture(6)]], texture3d<float> _1440 [[texture(7)]], texture3d<float> _1455 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1171 [[texture(10)]], texture2d<float> _1175 [[texture(11)]], texture2d<float> _4073 [[texture(12)]], texture2d_array<float> _3782 [[texture(13)]], depth2d_array<float> _1748 [[texture(14)]], texture2d<float> _1632 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2190Smplr [[sampler(1)]], sampler _2201Smplr [[sampler(2)]], sampler _2212Smplr [[sampler(3)]], sampler _2223Smplr [[sampler(4)]], sampler _2234Smplr [[sampler(5)]], sampler _2241Smplr [[sampler(6)]], sampler _1440Smplr [[sampler(7)]], sampler _1455Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1171Smplr [[sampler(10)]], sampler _1175Smplr [[sampler(11)]], sampler _4073Smplr [[sampler(12)]], sampler _3782Smplr [[sampler(13)]], sampler _1748Smplr [[sampler(14)]], sampler _1632Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _268 _3801 = {};
    _3801._m0 = in.m_3801_m0;
    _3801._m1 = in.m_3801_m1;
    _3801._m2 = in.m_3801_m2;
    _3801._m3 = in.m_3801_m3;
    _3801._m4 = in.m_3801_m4;
    _3801._m5 = in.m_3801_m5;
    _3801._m6 = in.m_3801_m6;
    _3801._m7 = in.m_3801_m7;
    _3801._m8 = in.m_3801_m8;
    _3801._m9 = in.m_3801_m9;
    _3801._m10 = in.m_3801_m10;
    _3801._m11 = in.m_3801_m11;
    do
    {
        out.m_3723 = gl_FragCoord.z;
        if (_343._m25 != 0)
        {
            out.m_3735 = float4(1.0);
            break;
        }
        bool _3740 = _1016._m14 == 0;
        bool _3748;
        if (_3740)
        {
            _3748 = (_1016._m7 & 24576) != 0;
        }
        else
        {
            _3748 = _3740;
        }
        bool _3755;
        if (_3748)
        {
            _3755 = (_1016._m7 & 112) == 0;
        }
        else
        {
            _3755 = _3748;
        }
        bool _3761;
        if (_3755)
        {
            _3761 = _3049._m2 >= 0;
        }
        else
        {
            _3761 = _3755;
        }
        if (_3761)
        {
            float2 _3772 = gl_FragCoord.xy / float2(_343._m0.zw);
            float2 _19391;
            if (_3049._m3 != 0)
            {
                float2 _16772 = _3772;
                _16772.x = 1.0 - _3772.x;
                _19391 = _16772;
            }
            else
            {
                _19391 = _3772;
            }
            float3 _3790 = float3(_19391, float(_3049._m2));
            out.m_3735 = float4(_3782.sample(_3782Smplr, _3790.xy, uint(rint(_3790.z))).xyz, 1.0);
            break;
        }
        float _4444;
        float3 _3806 = fast::normalize(-_3801._m2);
        float _3811 = length(_3801._m2);
        float2 _3818;
        _3818.x = _992.calculate_clamped_lod(_992Smplr, _3801._m6);
        _3818.y = _992.calculate_unclamped_lod(_992Smplr, _3801._m6);
        float2 _17448;
        do
        {
            _4444 = _1016._m12;
            if (_4444 == 0.0)
            {
                _17448 = _3801._m6;
                break;
            }
            float _4643 = 1.0 - fast::clamp((_3811 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4643 <= 0.0)
            {
                _17448 = _3801._m6;
                break;
            }
            float3 _4476 = fast::normalize(_3806 * float3x3(_3801._m4, _3801._m5, _3801._m3));
            float2 _4489 = ((_4476.xy / float2(fast::max(_4476.z, 0.100000001490116119384765625))) * _4444) * _4444;
            float _4495 = length(_4489) / exp2(_3818.y);
            float _4499 = fast::clamp((_4495 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4643;
            if (_4499 <= 0.0)
            {
                _17448 = _3801._m6;
                break;
            }
            float _4519 = fast::clamp(ceil(((_4495 * _4499) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4529 = (_4489 * _4499) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4532 = _4529 / float2(_4519);
            float _4534 = 1.0 / _4519;
            float2 _4544 = _3801._m6 + (_4529 * (1.0 - _1016._m13));
            float3 _4668 = float3(_4544, 1.0);
            float _4661 = 1.0 - _992.sample(_992Smplr, _4668.xy, uint(rint(_4668.z)), level(_3818.y)).w;
            float _17434;
            float _17435;
            float _17438;
            float _17440;
            float2 _17444;
            float2 _17446;
            float2 _17446_copy;
            _17446 = _4544;
            _17444 = _4544;
            _17440 = 0.0;
            _17438 = _4661;
            _17435 = _4661;
            _17434 = 0.0;
            for (int _17433 = 0; (_17433 < int(_4519)) && (_17434 < _17435); )
            {
                float2 _4568 = _17446 - _4532;
                float3 _4686 = float3(_4568, 1.0);
                _17446_copy = _17446;
                _17446 = _4568;
                _17444 = _17446_copy;
                _17440 = _17434;
                _17438 = _17435;
                _17435 = 1.0 - _992.sample(_992Smplr, _4686.xy, uint(rint(_4686.z)), level(_3818.y)).w;
                _17434 += _4534;
                _17433++;
                continue;
            }
            float _17437;
            float _17439;
            float _17441;
            float _17442;
            float2 _17443;
            float2 _17445;
            _17445 = _17446;
            _17443 = _17444;
            _17442 = _17434;
            _17441 = _17435;
            _17439 = _17440;
            _17437 = _17438;
            for (int _17436 = 0; _17436 < _343._m22; )
            {
                float2 _4589 = _17443 + _17445;
                float2 _4590 = _4589 * 0.5;
                float _4593 = _17439 + _17442;
                float _4594 = _4593 * 0.5;
                float3 _4704 = float3(_4590, 1.0);
                float _4697 = 1.0 - _992.sample(_992Smplr, _4704.xy, uint(rint(_4704.z)), level(_3818.y)).w;
                bool _4601 = _4594 < _4697;
                bool2 _19866 = bool2(_4601);
                _17445 = select(_4590, _17445, _19866);
                _17443 = select(_17443, _4590, _19866);
                _17442 = _4601 ? _17442 : _4594;
                _17441 = _4601 ? _17441 : _4697;
                _17439 = _4601 ? _4594 : _17439;
                _17437 = _4601 ? _4697 : _17437;
                _17436++;
                continue;
            }
            float _4617 = _17437 - _17439;
            _17448 = mix(_17443, _17445, float2(fast::clamp(_4617 / fast::max(_4617 - (_17441 - _17442), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3740)
        {
            float3 _4714 = float3(_17448, 0.0);
            float4 _4715 = _992.sample(_992Smplr, _4714.xy, uint(rint(_4714.z)));
            if ((_1016._m7 & 1024) == 1024)
            {
                if (_4715.w < _1016._m8)
                {
                    discard_fragment();
                }
            }
            float4 _18577;
            if (_343._m26 == 2)
            {
                float3 _18575;
                do
                {
                    int3 _4775 = clamp(int3(floor(((_3801._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4802 = (((((_4775.z * int(_343._m5._m3.y)) + _4775.y) * int(_343._m5._m3.x)) + _4775.x) * 2) + 1;
                    if (_1366._m0[_4802] < 3)
                    {
                        _18575 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1366._m0[_4802] < 6)
                        {
                            _18575 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1366._m0[_4802] < 9)
                            {
                                _18575 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18575 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4724 = _18575 * (0.5 + dot(_4715.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16779 = _4715;
                _16779.x = _4724.x;
                _16779.y = _4724.y;
                _16779.z = _4724.z;
                _18577 = _16779;
            }
            else
            {
                _18577 = _4715;
            }
            out.m_3735 = _18577;
            out.m_3735 *= _3801._m8;
            float _4821 = _3811 - _343._m17;
            float _4823 = fast::clamp(_4821 * 0.0078125, 0.0, 1.0);
            float3 _18705;
            float3 _18706;
            float3 _18711;
            if (_4823 < 1.0)
            {
                float4 _18633;
                float3 _18634;
                if ((_1016._m14 & 131072) == 131072)
                {
                    _18634 = fast::normalize(_3801._m3);
                    _18633 = float4(_18577.xyz, powr(1.0 + _1016._m11, 4.0));
                }
                else
                {
                    float3 _4955 = float3(_17448, 1.0);
                    float3 _4966 = float3(_1016._m9, _1016._m9, 1.0);
                    float3 _4991 = float3(_17448, 2.0);
                    float4 _4992 = _992.sample(_992Smplr, _4991.xy, uint(rint(_4991.z)));
                    float3 _4997 = _4992.xyz * _1016._m10;
                    float4 _16785;
                    _16785.x = _4997.x;
                    _16785.y = _4997.y;
                    _16785.z = _4997.z;
                    float2 _5024;
                    _5024.x = _992.calculate_clamped_lod(_992Smplr, _17448);
                    _5024.y = _992.calculate_unclamped_lod(_992Smplr, _17448);
                    float _5046 = powr(1.0 + (_1016._m11 * _4992.w), 4.0);
                    _18634 = fast::normalize(float3x3(_3801._m4, _3801._m5, _3801._m3) * (((_992.sample(_992Smplr, _4955.xy, uint(rint(_4955.z))).xyz * 2.0) - float3(1.0)) * _4966));
                    _18633 = float4(_16785.xyz * powr((_5046 + 8.0) / (powr(1.0 + _1016._m11, 4.0) + 8.0), 0.4545454680919647216796875), _5046 * fast::min(1.0 / (1.0 + (_5046 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4955.xy, uint(rint(_4955.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4966), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5046 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4955.xy, uint(rint(_4955.z)), level(fast::max(1.0, _5024.x))).xyz * 2.0) - float3(1.0)) * _4966), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5117 = powr(fast::max(_18633.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16800;
                _16800.x = _5117.x;
                _16800.y = _5117.y;
                _16800.z = _5117.z;
                float _5125 = fract(sin(dot(_3801._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4835 = sin(_5125);
                float _4837 = cos(_5125);
                float3 _5240 = fast::normalize(_3801._m1);
                float _5261 = 0.5 * _5240.z;
                float4 _5299 = _1455.sample(_1455Smplr, _3801._m7);
                float4 _5306 = _1455.sample(_1455Smplr, _3801._m7);
                float _5271 = fast::max(0.25, _5299.y) * (1.0 - (_5306.x * _343._m16));
                float3 _18636;
                _18636 = float3(0.0);
                for (int _18635 = 0; _18635 < _343._m27; )
                {
                    float3 _5359 = (_343._m29[_18635]._m1.xyz * _343._m29[_18635]._m1.w) * _343._m13;
                    _18636 += (powr(fast::max(mix(float3(dot(_5359, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5359, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18635]._m0.z, 0.0));
                    _18635++;
                    continue;
                }
                float3 _5294 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5240, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5271, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5261)) + (((_18636 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5271), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5261));
                float3 _18648;
                float3 _18651;
                if (_343._m23 == 0)
                {
                    int3 _5400 = clamp(int3(floor(((_3801._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5421 = ((((_5400.z * int(_343._m5._m3.y)) + _5400.y) * int(_343._m5._m3.x)) + _5400.x) * 2;
                    int _5427 = _5421 + 1;
                    float3 _18649;
                    float3 _18652;
                    _18652 = float3(0.0);
                    _18649 = float3(0.0);
                    float3 _19359;
                    float3 _19360;
                    for (int _18637 = 0; _18637 < _1366._m0[_5427]; _18652 = _19360, _18649 = _19359, _18637++)
                    {
                        int _5170 = _1366._m0[_5421] + _18637;
                        do
                        {
                            float3 _5467 = _3012._m1[_1383._m0[_5170]]._m0.xyz - _3801._m0;
                            float _5476 = fast::clamp(1.0 - (length(_5467) / _3012._m1[_1383._m0[_5170]]._m0.w), 0.0, 1.0);
                            if (_5476 <= 0.0)
                            {
                                _19360 = _18652;
                                _19359 = _18649;
                                break;
                            }
                            float3 _5490 = fast::normalize(_343._m2 * float4(_5467, 0.0)).xyz;
                            bool _5501 = _1016._m14 != 0;
                            float _5505 = dot(_5490, _18634);
                            float _19175;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _5501)
                            {
                                _19175 = abs(_5505);
                            }
                            else
                            {
                                _19175 = fast::max(0.0, _5505);
                            }
                            if ((_5476 * _19175) <= 0.0)
                            {
                                _19360 = _18652;
                                _19359 = _18649;
                                break;
                            }
                            float3 _5597 = (_3012._m1[_1383._m0[_5170]]._m1.xyz * _3012._m1[_1383._m0[_5170]]._m1.w) * _343._m13;
                            float3 _5610 = powr(fast::max(mix(float3(dot(_5597, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5597, float3(_343._m14)) * _5476, float3(0.0)), float3(2.2000000476837158203125));
                            float _19233;
                            do
                            {
                                if (_3012._m1[_1383._m0[_5170]]._m2.x < 0.0)
                                {
                                    _19233 = 1.0;
                                    break;
                                }
                                float2 _5673 = float2(int2(_2190.get_width(), _2190.get_height()));
                                float2 _5680 = _3012._m1[_1383._m0[_5170]]._m2 / _5673;
                                float3 _5690 = _3801._m0 - _3012._m1[_1383._m0[_5170]]._m0.xyz;
                                float _5702 = ((_3012._m1[_1383._m0[_5170]]._m0.w * 3.0) * (length(_5690) / _3012._m1[_1383._m0[_5170]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5724 = (_3801._m0 + ((_3801._m1 * _5702) * (1.0 - fast::max(dot(_3801._m1, fast::normalize(-_5690)), 0.0)))) - _3012._m1[_1383._m0[_5170]]._m0.xyz;
                                float _5730 = length(_5724) / _3012._m1[_1383._m0[_5170]]._m0.w;
                                float3 _5861 = abs(_5724);
                                float _5863 = _5861.x;
                                float _5865 = _5861.y;
                                bool _5866 = _5863 >= _5865;
                                bool _5874;
                                if (_5866)
                                {
                                    _5874 = _5863 >= _5861.z;
                                }
                                else
                                {
                                    _5874 = _5866;
                                }
                                int _19178;
                                if (_5874)
                                {
                                    _19178 = (_5724.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5900 = _5865 >= _5863;
                                    bool _5908;
                                    if (_5900)
                                    {
                                        _5908 = _5865 >= _5861.z;
                                    }
                                    else
                                    {
                                        _5908 = _5900;
                                    }
                                    int _19180;
                                    if (_5908)
                                    {
                                        _19180 = (_5724.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19180 = (_5724.z > 0.0) ? 4 : 5;
                                    }
                                    _19178 = _19180;
                                }
                                float3 _19183;
                                float3 _19188;
                                if (_19178 == 0)
                                {
                                    _19188 = float3(0.0, -1.0, 0.0);
                                    _19183 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19184;
                                    float3 _19189;
                                    if (_19178 == 1)
                                    {
                                        _19189 = float3(0.0, -1.0, 0.0);
                                        _19184 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19185;
                                        float3 _19190;
                                        if (_19178 == 2)
                                        {
                                            _19190 = float3(0.0, 0.0, 1.0);
                                            _19185 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5972 = _19178 == 3;
                                            float3 _19186;
                                            if (_5972)
                                            {
                                                _19186 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19186 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19178 == 4));
                                            }
                                            _19190 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5972));
                                            _19185 = _19186;
                                        }
                                        _19189 = _19190;
                                        _19184 = _19185;
                                    }
                                    _19188 = _19189;
                                    _19183 = _19184;
                                }
                                float2 _5742 = float2(0.5) / _5673;
                                float2 _5745 = _5680 + _5742;
                                float2 _5751 = (_5680 + float2(0.03125)) - _5742;
                                float _5758 = _5476 * fast::clamp(1.0 - (_3811 * 0.00048828125), 0.0, 1.0);
                                int _19193;
                                if (_5758 > 0.300000011920928955078125)
                                {
                                    _19193 = 1;
                                }
                                else
                                {
                                    _19193 = (_5758 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5771 = max(1, (_343._m18 / _19193));
                                float _19195;
                                _19195 = 0.0;
                                float _5845;
                                for (int _19194 = 0; _19194 < _5771; _19195 = _5845, _19194++)
                                {
                                    float3 _5817 = _5724 + (((_19183 * ((_4837 * _2457[_19194].x) - (_4835 * _2457[_19194].y))) - (_19188 * ((_4835 * _2457[_19194].x) + (_4837 * _2457[_19194].y)))) * _5702);
                                    float3 _5989 = abs(_5817);
                                    float _5991 = _5989.x;
                                    float _5993 = _5989.y;
                                    bool _5994 = _5991 >= _5993;
                                    bool _6002;
                                    if (_5994)
                                    {
                                        _6002 = _5991 >= _5989.z;
                                    }
                                    else
                                    {
                                        _6002 = _5994;
                                    }
                                    float _19196;
                                    float _19201;
                                    float _19206;
                                    int _19211;
                                    if (_6002)
                                    {
                                        bool _6008 = _5817.x > 0.0;
                                        float _19197;
                                        if (_6008)
                                        {
                                            _19197 = -_5817.z;
                                        }
                                        else
                                        {
                                            _19197 = _5817.z;
                                        }
                                        _19211 = _6008 ? 0 : 1;
                                        _19206 = _5991;
                                        _19201 = -_5817.y;
                                        _19196 = _19197;
                                    }
                                    else
                                    {
                                        bool _6028 = _5993 >= _5991;
                                        bool _6036;
                                        if (_6028)
                                        {
                                            _6036 = _5993 >= _5989.z;
                                        }
                                        else
                                        {
                                            _6036 = _6028;
                                        }
                                        float _19198;
                                        float _19203;
                                        float _19208;
                                        int _19213;
                                        if (_6036)
                                        {
                                            bool _6042 = _5817.y > 0.0;
                                            float _19204;
                                            if (_6042)
                                            {
                                                _19204 = _5817.z;
                                            }
                                            else
                                            {
                                                _19204 = -_5817.z;
                                            }
                                            _19213 = _6042 ? 2 : 3;
                                            _19208 = _5993;
                                            _19203 = _19204;
                                            _19198 = _5817.x;
                                        }
                                        else
                                        {
                                            bool _6060 = _5817.z > 0.0;
                                            float _19200;
                                            if (_6060)
                                            {
                                                _19200 = _5817.x;
                                            }
                                            else
                                            {
                                                _19200 = -_5817.x;
                                            }
                                            _19213 = _6060 ? 4 : 5;
                                            _19208 = _5989.z;
                                            _19203 = -_5817.y;
                                            _19198 = _19200;
                                        }
                                        _19211 = _19213;
                                        _19206 = _19208;
                                        _19201 = _19203;
                                        _19196 = _19198;
                                    }
                                    float2 _6085 = (float2(_19196, _19201) / float2(2.0 * _19206)) + float2(0.5);
                                    _6085.y = 1.0 - _6085.y;
                                    float3 _5841 = float3(fast::clamp(_5680 + (_6085 * float2(0.03125)), _5745, _5751), _5730);
                                    float _19216;
                                    do
                                    {
                                        if (_19211 == 0)
                                        {
                                            _19216 = _2190.sample_compare(_2190Smplr, _5841.xy, _5730);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19211 == 1)
                                            {
                                                _19216 = _2201.sample_compare(_2201Smplr, _5841.xy, _5730);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19211 == 2)
                                                {
                                                    _19216 = _2212.sample_compare(_2212Smplr, _5841.xy, _5730);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19211 == 3)
                                                    {
                                                        _19216 = _2223.sample_compare(_2223Smplr, _5841.xy, _5730);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19211 == 4)
                                                        {
                                                            _19216 = _2234.sample_compare(_2234Smplr, _5841.xy, _5730);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19216 = _2241.sample_compare(_2241Smplr, _5841.xy, _5730);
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
                                    _5845 = _19195 + _19216;
                                }
                                _19233 = _19195 / float(_5771);
                                break;
                            } while(false);
                            if (_19233 <= 0.0)
                            {
                                _19360 = _18652;
                                _19359 = _18649;
                                break;
                            }
                            bool _5538 = !_5501;
                            bool _5544;
                            if (_5538)
                            {
                                _5544 = _343._m19 != 0;
                            }
                            else
                            {
                                _5544 = _5538;
                            }
                            float _19346;
                            if (_5544)
                            {
                                float _19313;
                                do
                                {
                                    float3 _6179 = fast::normalize(float3(dot(_5490, _3801._m4), dot(_5490, _3801._m5), dot(_5490, _3801._m3)));
                                    float2 _6192 = ((_6179.xy / float2(fast::max(_6179.z, 0.100000001490116119384765625))) * _4444) * _4444;
                                    float _6198 = length(_6192) / exp2(_3818.y);
                                    float _6300 = fast::clamp((_6198 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6300 <= 0.0)
                                    {
                                        _19313 = 1.0;
                                        break;
                                    }
                                    float3 _6307 = float3(_17448, 1.0);
                                    float4 _6309 = _992.sample(_992Smplr, _6307.xy, uint(rint(_6307.z)), level(_3818.y));
                                    float _6310 = _6309.w;
                                    float _6211 = 1.0 - _6310;
                                    float _6214 = _6300 * _6211;
                                    float _6231 = fast::clamp(ceil(((_6198 * _6214) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6248 = float3((_6192 * _6214) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6211) / float3(_6231);
                                    float _19308;
                                    float3 _19311;
                                    _19311 = float3(_17448, _6310);
                                    _19308 = 0.0;
                                    int _19307 = 0;
                                    for (;;)
                                    {
                                        bool _6260 = _19307 < int(_6231);
                                        bool _6266;
                                        if (_6260)
                                        {
                                            _6266 = (_19308 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6266 = _6260;
                                        }
                                        if (_6266)
                                        {
                                            float3 _6270 = _19311 + _6248;
                                            float3 _6317 = float3(_6270.xy, 1.0);
                                            _19311 = _6270;
                                            _19308 = fast::max(_19308, _992.sample(_992Smplr, _6317.xy, uint(rint(_6317.z)), level(_3818.y)).w - _6270.z);
                                            _19307++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19313 = fast::clamp(1.0 - (_19308 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5551 = _19233 * _19313;
                                if (_5551 <= 0.0)
                                {
                                    _19360 = _18652;
                                    _19359 = _18649;
                                    break;
                                }
                                _19346 = _5551;
                            }
                            else
                            {
                                _19346 = _19233;
                            }
                            _19360 = _18652 + ((_5610 * _19175) * _19346);
                            _19359 = _18649 + (((_5610 * _19346) * _16800.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5490 + _3806), _18634)), _18633.w));
                            break;
                        } while(false);
                    }
                    _18651 = _18652;
                    _18648 = _18649;
                }
                else
                {
                    _18651 = float3(0.0);
                    _18648 = float3(0.0);
                }
                float3 _18647;
                float3 _18650;
                _18650 = _18651;
                _18647 = _18648;
                spvUnsafeArray<uint4, 4> _5138;
                float3 _19580;
                float3 _19581;
                for (int _18638 = 0; _18638 < _3042._m0; _18650 = _19581, _18647 = _19580, _18638++)
                {
                    _5138[0] = _3049._m1[0u];
                    _5138[1] = _3049._m1[1u];
                    _5138[2] = _3049._m1[2u];
                    _5138[3] = _3049._m1[3u];
                    if ((_5138[_18638 >> 7][(_18638 >> 5) & 3] & (1u << uint(_18638 & 31))) != 0u)
                    {
                        float3 _19142;
                        float3 _19143;
                        do
                        {
                            float3 _6393 = _3042._m1[_18638]._m0.xyz - _3801._m0;
                            float _6402 = fast::clamp(1.0 - (length(_6393) / _3042._m1[_18638]._m0.w), 0.0, 1.0);
                            if (_6402 <= 0.0)
                            {
                                _19143 = _18650;
                                _19142 = _18647;
                                break;
                            }
                            float3 _6416 = fast::normalize(_343._m2 * float4(_6393, 0.0)).xyz;
                            bool _6427 = _1016._m14 != 0;
                            float _6431 = dot(_6416, _18634);
                            float _18958;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _6427)
                            {
                                _18958 = abs(_6431);
                            }
                            else
                            {
                                _18958 = fast::max(0.0, _6431);
                            }
                            if ((_6402 * _18958) <= 0.0)
                            {
                                _19143 = _18650;
                                _19142 = _18647;
                                break;
                            }
                            float3 _6523 = (_3042._m1[_18638]._m1.xyz * _3042._m1[_18638]._m1.w) * _343._m13;
                            float3 _6536 = powr(fast::max(mix(float3(dot(_6523, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6523, float3(_343._m14)) * _6402, float3(0.0)), float3(2.2000000476837158203125));
                            float _19016;
                            do
                            {
                                if (_3042._m1[_18638]._m2.x < 0.0)
                                {
                                    _19016 = 1.0;
                                    break;
                                }
                                float2 _6599 = float2(int2(_2190.get_width(), _2190.get_height()));
                                float2 _6606 = _3042._m1[_18638]._m2 / _6599;
                                float3 _6616 = _3801._m0 - _3042._m1[_18638]._m0.xyz;
                                float _6628 = ((_3042._m1[_18638]._m0.w * 3.0) * (length(_6616) / _3042._m1[_18638]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6650 = (_3801._m0 + ((_3801._m1 * _6628) * (1.0 - fast::max(dot(_3801._m1, fast::normalize(-_6616)), 0.0)))) - _3042._m1[_18638]._m0.xyz;
                                float _6656 = length(_6650) / _3042._m1[_18638]._m0.w;
                                float3 _6787 = abs(_6650);
                                float _6789 = _6787.x;
                                float _6791 = _6787.y;
                                bool _6792 = _6789 >= _6791;
                                bool _6800;
                                if (_6792)
                                {
                                    _6800 = _6789 >= _6787.z;
                                }
                                else
                                {
                                    _6800 = _6792;
                                }
                                int _18961;
                                if (_6800)
                                {
                                    _18961 = (_6650.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6826 = _6791 >= _6789;
                                    bool _6834;
                                    if (_6826)
                                    {
                                        _6834 = _6791 >= _6787.z;
                                    }
                                    else
                                    {
                                        _6834 = _6826;
                                    }
                                    int _18963;
                                    if (_6834)
                                    {
                                        _18963 = (_6650.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18963 = (_6650.z > 0.0) ? 4 : 5;
                                    }
                                    _18961 = _18963;
                                }
                                float3 _18966;
                                float3 _18971;
                                if (_18961 == 0)
                                {
                                    _18971 = float3(0.0, -1.0, 0.0);
                                    _18966 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18967;
                                    float3 _18972;
                                    if (_18961 == 1)
                                    {
                                        _18972 = float3(0.0, -1.0, 0.0);
                                        _18967 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18968;
                                        float3 _18973;
                                        if (_18961 == 2)
                                        {
                                            _18973 = float3(0.0, 0.0, 1.0);
                                            _18968 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6898 = _18961 == 3;
                                            float3 _18969;
                                            if (_6898)
                                            {
                                                _18969 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18969 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18961 == 4));
                                            }
                                            _18973 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6898));
                                            _18968 = _18969;
                                        }
                                        _18972 = _18973;
                                        _18967 = _18968;
                                    }
                                    _18971 = _18972;
                                    _18966 = _18967;
                                }
                                float2 _6668 = float2(0.5) / _6599;
                                float2 _6671 = _6606 + _6668;
                                float2 _6677 = (_6606 + float2(0.03125)) - _6668;
                                float _6684 = _6402 * fast::clamp(1.0 - (_3811 * 0.00048828125), 0.0, 1.0);
                                int _18976;
                                if (_6684 > 0.300000011920928955078125)
                                {
                                    _18976 = 1;
                                }
                                else
                                {
                                    _18976 = (_6684 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6697 = max(1, (_343._m18 / _18976));
                                float _18978;
                                _18978 = 0.0;
                                float _6771;
                                for (int _18977 = 0; _18977 < _6697; _18978 = _6771, _18977++)
                                {
                                    float3 _6743 = _6650 + (((_18966 * ((_4837 * _2457[_18977].x) - (_4835 * _2457[_18977].y))) - (_18971 * ((_4835 * _2457[_18977].x) + (_4837 * _2457[_18977].y)))) * _6628);
                                    float3 _6915 = abs(_6743);
                                    float _6917 = _6915.x;
                                    float _6919 = _6915.y;
                                    bool _6920 = _6917 >= _6919;
                                    bool _6928;
                                    if (_6920)
                                    {
                                        _6928 = _6917 >= _6915.z;
                                    }
                                    else
                                    {
                                        _6928 = _6920;
                                    }
                                    float _18979;
                                    float _18984;
                                    float _18989;
                                    int _18994;
                                    if (_6928)
                                    {
                                        bool _6934 = _6743.x > 0.0;
                                        float _18980;
                                        if (_6934)
                                        {
                                            _18980 = -_6743.z;
                                        }
                                        else
                                        {
                                            _18980 = _6743.z;
                                        }
                                        _18994 = _6934 ? 0 : 1;
                                        _18989 = _6917;
                                        _18984 = -_6743.y;
                                        _18979 = _18980;
                                    }
                                    else
                                    {
                                        bool _6954 = _6919 >= _6917;
                                        bool _6962;
                                        if (_6954)
                                        {
                                            _6962 = _6919 >= _6915.z;
                                        }
                                        else
                                        {
                                            _6962 = _6954;
                                        }
                                        float _18981;
                                        float _18986;
                                        float _18991;
                                        int _18996;
                                        if (_6962)
                                        {
                                            bool _6968 = _6743.y > 0.0;
                                            float _18987;
                                            if (_6968)
                                            {
                                                _18987 = _6743.z;
                                            }
                                            else
                                            {
                                                _18987 = -_6743.z;
                                            }
                                            _18996 = _6968 ? 2 : 3;
                                            _18991 = _6919;
                                            _18986 = _18987;
                                            _18981 = _6743.x;
                                        }
                                        else
                                        {
                                            bool _6986 = _6743.z > 0.0;
                                            float _18983;
                                            if (_6986)
                                            {
                                                _18983 = _6743.x;
                                            }
                                            else
                                            {
                                                _18983 = -_6743.x;
                                            }
                                            _18996 = _6986 ? 4 : 5;
                                            _18991 = _6915.z;
                                            _18986 = -_6743.y;
                                            _18981 = _18983;
                                        }
                                        _18994 = _18996;
                                        _18989 = _18991;
                                        _18984 = _18986;
                                        _18979 = _18981;
                                    }
                                    float2 _7011 = (float2(_18979, _18984) / float2(2.0 * _18989)) + float2(0.5);
                                    _7011.y = 1.0 - _7011.y;
                                    float3 _6767 = float3(fast::clamp(_6606 + (_7011 * float2(0.03125)), _6671, _6677), _6656);
                                    float _18999;
                                    do
                                    {
                                        if (_18994 == 0)
                                        {
                                            _18999 = _2190.sample_compare(_2190Smplr, _6767.xy, _6656);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18994 == 1)
                                            {
                                                _18999 = _2201.sample_compare(_2201Smplr, _6767.xy, _6656);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18994 == 2)
                                                {
                                                    _18999 = _2212.sample_compare(_2212Smplr, _6767.xy, _6656);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18994 == 3)
                                                    {
                                                        _18999 = _2223.sample_compare(_2223Smplr, _6767.xy, _6656);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18994 == 4)
                                                        {
                                                            _18999 = _2234.sample_compare(_2234Smplr, _6767.xy, _6656);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18999 = _2241.sample_compare(_2241Smplr, _6767.xy, _6656);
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
                                    _6771 = _18978 + _18999;
                                }
                                _19016 = _18978 / float(_6697);
                                break;
                            } while(false);
                            if (_19016 <= 0.0)
                            {
                                _19143 = _18650;
                                _19142 = _18647;
                                break;
                            }
                            bool _6464 = !_6427;
                            bool _6470;
                            if (_6464)
                            {
                                _6470 = _343._m19 != 0;
                            }
                            else
                            {
                                _6470 = _6464;
                            }
                            float _19129;
                            if (_6470)
                            {
                                float _19096;
                                do
                                {
                                    float3 _7105 = fast::normalize(float3(dot(_6416, _3801._m4), dot(_6416, _3801._m5), dot(_6416, _3801._m3)));
                                    float2 _7118 = ((_7105.xy / float2(fast::max(_7105.z, 0.100000001490116119384765625))) * _4444) * _4444;
                                    float _7124 = length(_7118) / exp2(_3818.y);
                                    float _7226 = fast::clamp((_7124 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7226 <= 0.0)
                                    {
                                        _19096 = 1.0;
                                        break;
                                    }
                                    float3 _7233 = float3(_17448, 1.0);
                                    float4 _7235 = _992.sample(_992Smplr, _7233.xy, uint(rint(_7233.z)), level(_3818.y));
                                    float _7236 = _7235.w;
                                    float _7137 = 1.0 - _7236;
                                    float _7140 = _7226 * _7137;
                                    float _7157 = fast::clamp(ceil(((_7124 * _7140) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7174 = float3((_7118 * _7140) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7137) / float3(_7157);
                                    float _19091;
                                    float3 _19094;
                                    _19094 = float3(_17448, _7236);
                                    _19091 = 0.0;
                                    int _19090 = 0;
                                    for (;;)
                                    {
                                        bool _7186 = _19090 < int(_7157);
                                        bool _7192;
                                        if (_7186)
                                        {
                                            _7192 = (_19091 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7192 = _7186;
                                        }
                                        if (_7192)
                                        {
                                            float3 _7196 = _19094 + _7174;
                                            float3 _7243 = float3(_7196.xy, 1.0);
                                            _19094 = _7196;
                                            _19091 = fast::max(_19091, _992.sample(_992Smplr, _7243.xy, uint(rint(_7243.z)), level(_3818.y)).w - _7196.z);
                                            _19090++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19096 = fast::clamp(1.0 - (_19091 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6477 = _19016 * _19096;
                                if (_6477 <= 0.0)
                                {
                                    _19143 = _18650;
                                    _19142 = _18647;
                                    break;
                                }
                                _19129 = _6477;
                            }
                            else
                            {
                                _19129 = _19016;
                            }
                            _19143 = _18650 + ((_6536 * _18958) * _19129);
                            _19142 = _18647 + (((_6536 * _19129) * _16800.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6416 + _3806), _18634)), _18633.w));
                            break;
                        } while(false);
                        _19581 = _19143;
                        _19580 = _19142;
                    }
                    else
                    {
                        _19581 = _18650;
                        _19580 = _18647;
                    }
                }
                float3 _18701;
                do
                {
                    float4 _7366 = _1440.sample(_1440Smplr, _3801._m7);
                    float3 _7374 = ((_7366.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7292 = length(_7374);
                    if (_7292 == 0.0)
                    {
                        _18701 = _18650;
                        break;
                    }
                    float _7318 = _7292 * ((dot(_3801._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7374)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7318 == 0.0)
                    {
                        _18701 = _18650;
                        break;
                    }
                    float3 _7334 = (_3801._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7389 = floor(_7334);
                    float3 _7392 = _7334 - _7389;
                    float3 _7400 = (_7392 * _7392) * (float3(3.0) - (_7392 * 2.0));
                    float3 _7474 = fract(_7389 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7483 = _7474 + float3(dot(_7474, _7474.yxz + float3(19.1900005340576171875)));
                    float _7485 = _7483.x;
                    float _7487 = _7483.y;
                    float _7490 = _7483.z;
                    float3 _7517 = fract((_7389 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7526 = _7517 + float3(dot(_7517, _7517.yxz + float3(19.1900005340576171875)));
                    float _7528 = _7526.x;
                    float _7530 = _7526.y;
                    float _7533 = _7526.z;
                    float _7414 = _7400.x;
                    float3 _7560 = fract((_7389 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7569 = _7560 + float3(dot(_7560, _7560.yxz + float3(19.1900005340576171875)));
                    float _7571 = _7569.x;
                    float _7573 = _7569.y;
                    float _7576 = _7569.z;
                    float3 _7603 = fract((_7389 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7612 = _7603 + float3(dot(_7603, _7603.yxz + float3(19.1900005340576171875)));
                    float _7614 = _7612.x;
                    float _7616 = _7612.y;
                    float _7619 = _7612.z;
                    float _7432 = _7400.z;
                    float3 _7646 = fract((_7389 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7655 = _7646 + float3(dot(_7646, _7646.yxz + float3(19.1900005340576171875)));
                    float _7657 = _7655.x;
                    float _7659 = _7655.y;
                    float _7662 = _7655.z;
                    float3 _7689 = fract((_7389 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7698 = _7689 + float3(dot(_7689, _7689.yxz + float3(19.1900005340576171875)));
                    float _7700 = _7698.x;
                    float _7702 = _7698.y;
                    float _7705 = _7698.z;
                    float3 _7732 = fract((_7389 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7741 = _7732 + float3(dot(_7732, _7732.yxz + float3(19.1900005340576171875)));
                    float _7743 = _7741.x;
                    float _7745 = _7741.y;
                    float _7748 = _7741.z;
                    float3 _7775 = fract((_7389 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7784 = _7775 + float3(dot(_7775, _7775.yxz + float3(19.1900005340576171875)));
                    float _7786 = _7784.x;
                    float _7788 = _7784.y;
                    float _7791 = _7784.z;
                    float _7469 = mix(mix(mix(dot(_7392, float3(-1.0) + (fract(float3((_7485 + _7487) * _7490, (_7485 + _7490) * _7487, (_7487 + _7490) * _7485)) * 2.0)), dot(_7392 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7528 + _7530) * _7533, (_7528 + _7533) * _7530, (_7530 + _7533) * _7528)) * 2.0)), _7414), mix(dot(_7392 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7571 + _7573) * _7576, (_7571 + _7576) * _7573, (_7573 + _7576) * _7571)) * 2.0)), dot(_7392 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7614 + _7616) * _7619, (_7614 + _7619) * _7616, (_7616 + _7619) * _7614)) * 2.0)), _7414), _7432), mix(mix(dot(_7392 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7657 + _7659) * _7662, (_7657 + _7662) * _7659, (_7659 + _7662) * _7657)) * 2.0)), dot(_7392 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7700 + _7702) * _7705, (_7700 + _7705) * _7702, (_7702 + _7705) * _7700)) * 2.0)), _7414), mix(dot(_7392 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7743 + _7745) * _7748, (_7743 + _7748) * _7745, (_7745 + _7748) * _7743)) * 2.0)), dot(_7392 - float3(1.0), float3(-1.0) + (fract(float3((_7786 + _7788) * _7791, (_7786 + _7791) * _7788, (_7788 + _7791) * _7786)) * 2.0)), _7414), _7432), _7400.y);
                    _18701 = _18650 + fast::max(float3(0.0), ((_5294 + _18650) * _7318) * fast::clamp(powr(1.019999980926513671875 - abs(_7469), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7841 = (_1016._m7 & 112) != int(0u);
                bool _7845 = (_1016._m7 & 8) != int(0u);
                bool _7848 = _1016._m14 != 0;
                float _7986 = 1.0 - fast::clamp(_4821 * 0.001953125, 0.0, 1.0);
                float3 _18703;
                float3 _18704;
                _18704 = _18701;
                _18703 = _18647;
                float3 _19594;
                float3 _19595;
                float _19750;
                float _18832;
                for (int _18702 = 0; _18702 < _343._m27; _18832 = _19750, _18704 = _19595, _18703 = _19594, _18702++)
                {
                    float3 _7870 = fast::normalize(_343._m2 * float4(_343._m29[_18702]._m0.xyz, 0.0)).xyz;
                    float _7874 = dot(_7870, _18634);
                    float _18800;
                    if ((_7841 || _7845) || _7848)
                    {
                        _18800 = abs(_7874);
                    }
                    else
                    {
                        _18800 = fast::max(0.0, _7874);
                    }
                    if (_18800 <= 0.0)
                    {
                        _19750 = _18832;
                        _19595 = _18704;
                        _19594 = _18703;
                        continue;
                    }
                    float _18850;
                    if (_343._m29[_18702]._m5 > 0.0)
                    {
                        float _8030 = mix(1.0, _1632.sample(_1632Smplr, (((_3801._m0.xy + (_343._m41.xy * (_343._m41.z - _3801._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18702]._m5 * fast::clamp(1.0 - ((_3801._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_8030 <= 0.0)
                        {
                            _19750 = _18832;
                            _19595 = _18704;
                            _19594 = _18703;
                            continue;
                        }
                        _18850 = _8030;
                    }
                    else
                    {
                        _18850 = 1.0;
                    }
                    float _18827;
                    do
                    {
                        if (_343._m29[_18702]._m3 == 0)
                        {
                            _18827 = 1.0;
                            break;
                        }
                        float2 _8082 = float2(1.0) / float2(int3(_1748.get_width(), _1748.get_height(), _1748.get_array_size()).xy);
                        bool _18819;
                        float _18828;
                        int _18803 = 0;
                        for (;;)
                        {
                            if (_18803 < _343._m29[_18702]._m3)
                            {
                                int _8165 = _18803 / 4;
                                int _8167 = spvSMod(_18803, 4);
                                float4 _8183 = _343._m29[_18702]._m7[_18803] * float4(_3801._m0 + (_5240 * _343._m29[_18702]._m2[_8165][_8167]), 1.0);
                                float _8186 = _8183.x * 0.5;
                                float _8187 = _8186 + 0.5;
                                float _8190 = _8183.y * 0.5;
                                float _8191 = 0.5 - _8190;
                                float _8193 = _8183.z;
                                float3 _8194 = float3(_8187, _8191, _8193);
                                float _8210 = _8082.x * 2.0;
                                float _8211 = fast::min(fast::min(_8187, _8191), fast::min(0.5 - _8186, _8190 + 0.5)) - _8210;
                                if ((isunordered(_8211, 0.0) || _8211 < 0.0))
                                {
                                    _18803++;
                                    continue;
                                }
                                float _8259 = float(_343._m29[_18702]._m4 + _18803);
                                int _18804;
                                float _18805;
                                _18805 = 0.0;
                                _18804 = -1;
                                float _18826;
                                for (; _18804 <= 1; _18805 = _18826, _18804++)
                                {
                                    _18826 = _18805;
                                    for (int _18824 = -1; _18824 <= 1; )
                                    {
                                        float4 _8286 = float4(_8194.xy + (float2(float(_18804), float(_18824)) * _8082), _8259, _8193);
                                        _18826 += _1748.sample_compare(_1748Smplr, _8286.xy, uint(rint(_8286.z)), _8193);
                                        _18824++;
                                        continue;
                                    }
                                }
                                float _8300 = _18805 * 0.111111111938953399658203125;
                                int _8231 = _18803 + 1;
                                bool _8237 = _343._m29[_18702]._m6 > 0.0;
                                float _18806;
                                if ((_8231 == _343._m29[_18702]._m3) && _8237)
                                {
                                    _18806 = mix(1.0, _8300, fast::clamp(_8211 / _343._m29[_18702]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18806 = _8300;
                                }
                                float _8107 = _8211 * 10.0;
                                bool _8109 = _8107 < 1.0;
                                bool _8116;
                                if (_8109)
                                {
                                    _8116 = _8231 < _343._m29[_18702]._m3;
                                }
                                else
                                {
                                    _8116 = _8109;
                                }
                                float _18816;
                                if (_8116)
                                {
                                    float4 _8325 = _343._m29[_18702]._m7[_8231] * float4(_3801._m0 + (_5240 * _343._m29[_18702]._m2[_8231 / 4][spvSMod(_8231, 4)]), 1.0);
                                    float _8328 = _8325.x * 0.5;
                                    float _8329 = _8328 + 0.5;
                                    float _8332 = _8325.y * 0.5;
                                    float _8333 = 0.5 - _8332;
                                    float _8335 = _8325.z;
                                    float3 _8336 = float3(_8329, _8333, _8335);
                                    float _8353 = fast::min(fast::min(_8329, _8333), fast::min(0.5 - _8328, _8332 + 0.5)) - _8210;
                                    float _18817;
                                    if (_8353 >= 0.0)
                                    {
                                        float _8401 = float(_343._m29[_18702]._m4 + _8231);
                                        int _18811;
                                        float _18812;
                                        _18812 = 0.0;
                                        _18811 = -1;
                                        float _18823;
                                        for (; _18811 <= 1; _18812 = _18823, _18811++)
                                        {
                                            _18823 = _18812;
                                            for (int _18821 = -1; _18821 <= 1; )
                                            {
                                                float4 _8428 = float4(_8336.xy + (float2(float(_18811), float(_18821)) * _8082), _8401, _8335);
                                                _18823 += _1748.sample_compare(_1748Smplr, _8428.xy, uint(rint(_8428.z)), _8335);
                                                _18821++;
                                                continue;
                                            }
                                        }
                                        float _8442 = _18812 * 0.111111111938953399658203125;
                                        float _18813;
                                        if (((_18803 + 2) == _343._m29[_18702]._m3) && _8237)
                                        {
                                            _18813 = mix(1.0, _8442, fast::clamp(_8353 / _343._m29[_18702]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18813 = _8442;
                                        }
                                        _18817 = mix(_18813, _18806, _8107);
                                    }
                                    else
                                    {
                                        float _18818;
                                        if (_8237)
                                        {
                                            _18818 = mix(1.0, _18806, _8107);
                                        }
                                        else
                                        {
                                            _18818 = _18806;
                                        }
                                        _18817 = _18818;
                                    }
                                    _18816 = _18817;
                                }
                                else
                                {
                                    _18816 = _18806;
                                }
                                _18828 = _18816;
                                _18819 = true;
                                break;
                            }
                            else
                            {
                                _18828 = _18832;
                                _18819 = false;
                                break;
                            }
                        }
                        if (_18819)
                        {
                            _18827 = _18828;
                            break;
                        }
                        _18827 = 1.0;
                        break;
                    } while(false);
                    float _7916 = _18850 * _18827;
                    if (_7916 <= 0.0)
                    {
                        _19750 = _18827;
                        _19595 = _18704;
                        _19594 = _18703;
                        continue;
                    }
                    bool _7922 = !_7848;
                    bool _7928;
                    if (_7922)
                    {
                        _7928 = _343._m19 != 0;
                    }
                    else
                    {
                        _7928 = _7922;
                    }
                    bool _7934;
                    if (_7928)
                    {
                        _7934 = _4444 != 0.0;
                    }
                    else
                    {
                        _7934 = _7928;
                    }
                    float _18948;
                    if (_7934 && (_7986 > 0.0))
                    {
                        float _18903;
                        do
                        {
                            float3 _8480 = fast::normalize(float3(dot(_7870, _3801._m4), dot(_7870, _3801._m5), dot(_7870, _3801._m3)));
                            float2 _8493 = ((_8480.xy / float2(fast::max(_8480.z, 0.100000001490116119384765625))) * _4444) * _4444;
                            float _8499 = length(_8493) / exp2(_3818.y);
                            float _8601 = fast::clamp((_8499 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8601 <= 0.0)
                            {
                                _18903 = 1.0;
                                break;
                            }
                            float3 _8608 = float3(_17448, 1.0);
                            float4 _8610 = _992.sample(_992Smplr, _8608.xy, uint(rint(_8608.z)), level(_3818.y));
                            float _8611 = _8610.w;
                            float _8512 = 1.0 - _8611;
                            float _8515 = _8601 * _8512;
                            float _8532 = fast::clamp(ceil(((_8499 * _8515) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8549 = float3((_8493 * _8515) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8512) / float3(_8532);
                            float _18898;
                            float3 _18901;
                            _18901 = float3(_17448, _8611);
                            _18898 = 0.0;
                            int _18897 = 0;
                            for (;;)
                            {
                                bool _8561 = _18897 < int(_8532);
                                bool _8567;
                                if (_8561)
                                {
                                    _8567 = (_18898 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8567 = _8561;
                                }
                                if (_8567)
                                {
                                    float3 _8571 = _18901 + _8549;
                                    float3 _8618 = float3(_8571.xy, 1.0);
                                    _18901 = _8571;
                                    _18898 = fast::max(_18898, _992.sample(_992Smplr, _8618.xy, uint(rint(_8618.z)), level(_3818.y)).w - _8571.z);
                                    _18897++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18903 = fast::clamp(1.0 - (_18898 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7946 = _7916 * mix(1.0, _18903, _7986);
                        if (_7946 <= 0.0)
                        {
                            _19750 = _18827;
                            _19595 = _18704;
                            _19594 = _18703;
                            continue;
                        }
                        _18948 = _7946;
                    }
                    else
                    {
                        _18948 = _7916;
                    }
                    float3 _8641 = (_343._m29[_18702]._m1.xyz * _343._m29[_18702]._m1.w) * _343._m13;
                    float3 _8654 = powr(fast::max(mix(float3(dot(_8641, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8641, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19750 = _18827;
                    _19595 = _18704 + ((_8654 * _18800) * _18948);
                    _19594 = _18703 + (((_8654 * _18948) * _16800.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7870 + _3806), _18634)), _18633.w));
                }
                _18711 = _18703;
                _18706 = _18704;
                _18705 = _5294;
            }
            else
            {
                _18711 = float3(0.0);
                _18706 = float3(0.0);
                _18705 = float3(0.0);
            }
            float3 _18720;
            float3 _18721;
            float3 _18722;
            if (_4823 > 0.0)
            {
                float3 _4861 = float3(_4823);
                bool _8706;
                if (_3740)
                {
                    _8706 = (_1016._m7 & 120) == 0;
                }
                else
                {
                    _8706 = _3740;
                }
                float3 _8709 = fast::normalize(_3801._m1);
                float3 _18708;
                _18708 = float3(0.0);
                float3 _19596;
                for (int _18707 = 0; _18707 < _343._m27; _18708 = _19596, _18707++)
                {
                    float _8722 = dot(_343._m29[_18707]._m0.xyz, _8709);
                    float _18778;
                    if (_8706)
                    {
                        _18778 = fast::max(0.0, _8722);
                    }
                    else
                    {
                        _18778 = abs(_8722);
                    }
                    if (_18778 <= 0.0)
                    {
                        _19596 = _18708;
                        continue;
                    }
                    float _18780;
                    if (_343._m29[_18707]._m5 > 0.0)
                    {
                        _18780 = mix(1.0, _1632.sample(_1632Smplr, (((_3801._m0.xy + (_343._m41.xy * (_343._m41.z - _3801._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18707]._m5 * fast::clamp(1.0 - ((_3801._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18780 = 1.0;
                    }
                    float _18793;
                    if (_18780 > 0.0)
                    {
                        float _18783;
                        do
                        {
                            int _8838 = _343._m29[_18707]._m3 - 1;
                            if (_8838 < 0)
                            {
                                _18783 = 1.0;
                                break;
                            }
                            float4 _8919 = _343._m29[_18707]._m7[_8838] * float4(_3801._m0 + (_8709 * _343._m29[_18707]._m2[_8838 / 4][spvSMod(_8838, 4)]), 1.0);
                            float _8922 = _8919.x * 0.5;
                            float _8923 = _8922 + 0.5;
                            float _8926 = _8919.y * 0.5;
                            float _8927 = 0.5 - _8926;
                            float _8929 = _8919.z;
                            float _8947 = fast::min(fast::min(_8923, _8927), fast::min(0.5 - _8922, _8926 + 0.5)) - ((float2(1.0) / float2(int3(_1748.get_width(), _1748.get_height(), _1748.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8947, 0.0) || _8947 < 0.0))
                            {
                                _18783 = 1.0;
                                break;
                            }
                            float4 _8874 = float4(_8923, _8927, float(_343._m29[_18707]._m4 + _8838), _8929);
                            float _8876 = _1748.sample_compare(_1748Smplr, _8874.xy, uint(rint(_8874.z)), _8929);
                            float _18782;
                            if (_343._m29[_18707]._m6 > 0.0)
                            {
                                _18782 = mix(1.0, _8876, fast::clamp(_8947 / _343._m29[_18707]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18782 = _8876;
                            }
                            _18783 = _18782;
                            break;
                        } while(false);
                        _18793 = _18780 * _18783;
                    }
                    else
                    {
                        _18793 = _18780;
                    }
                    float3 _8969 = (_343._m29[_18707]._m1.xyz * _343._m29[_18707]._m1.w) * _343._m13;
                    _19596 = _18708 + ((powr(fast::max(mix(float3(dot(_8969, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8969, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18778) * _18793);
                }
                _18722 = mix(_18705, _3801._m9, _4861);
                _18721 = mix(_18706, _3801._m10 + _18708, _4861);
                _18720 = _18711 * (1.0 - _4823);
            }
            else
            {
                _18722 = _18705;
                _18721 = _18706;
                _18720 = _18711;
            }
            float4 _3891 = out.m_3735;
            float3 _9003 = powr(fast::max((powr(fast::max(_3891.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18722 + _18721)) + _18720, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3735.x = _9003.x;
            out.m_3735.y = _9003.y;
            out.m_3735.z = _9003.z;
            float _9011 = _343._m6.w * _343._m34;
            float3 _9085 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9086 = -_9085;
            float _9038 = _9086.z;
            float _9042 = fast::min(_9038, _3801._m0.z);
            float _9046 = fast::max(_9038, _3801._m0.z);
            float _9049 = _9046 - _9042;
            float _18769;
            if (_9049 > 1.0)
            {
                _18769 = ((fast::min(_9046, _343._m35) - fast::min(_9042, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_9042, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_9046, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _9049;
            }
            else
            {
                _18769 = exp((-fast::max((0.5 * (_9042 + _9046)) - _343._m35, 0.0)) / _343._m37);
            }
            float4 _3912 = out.m_3735;
            float3 _3919 = mix(_3912.xyz, _343._m6.xyz, float3(_9011 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3811 * mix(_18769, 1.0, _343._m36))));
            out.m_3735.x = _3919.x;
            out.m_3735.y = _3919.y;
            out.m_3735.z = _3919.z;
            float _18774;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18774 = 0.0;
                    break;
                }
                float _18770;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18770 = 0.0;
                        break;
                    }
                    _18770 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9086, _3801._m0));
                    break;
                } while(false);
                float _18773;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18773 = 0.0;
                        break;
                    }
                    float _18772;
                    _18772 = 0.0;
                    for (int _18771 = 0; _18771 < 16; )
                    {
                        float2 _9253 = mix(_9086.xy, _3801._m0.xy, float2((float(_18771) + 0.5) * 0.0625));
                        float2 _9264 = fast::min(_9253 - _343._m8.xy, _343._m8.zw - _9253);
                        _18772 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9264.x, _9264.y)));
                        _18771++;
                        continue;
                    }
                    _18773 = 1.0 - exp(-(((_18772 * 0.375) * distance(_9086.xy, _3801._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18774 = _343._m6.w * fast::max(_18770, _18773);
                break;
            } while(false);
            if (_18774 > 0.0)
            {
                float4 _3935 = out.m_3735;
                float3 _9304 = fast::normalize(_3801._m0 + _9085);
                float4 _9338 = _915.sample(_915Smplr, float3(-_9304.x, _9304.yz));
                float _9361 = fast::max(dot(_9304, _343._m31.xyz), 0.0);
                float _9365 = 1.0 - abs(_9304.z);
                float _18776;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18776 = 0.0;
                        break;
                    }
                    float3 _9420 = fast::normalize(_9304);
                    float _9422 = _9420.z;
                    float _18775;
                    if (_9422 > 0.0)
                    {
                        _18775 = fast::clamp((fast::max(_343._m35 - _9038, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9038, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9422 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18775 = 1.0;
                    }
                    _18776 = (_9011 * (1.0 - smoothstep(0.0, _343._m7.z, _9422))) * mix(_18775, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3943 = mix(_3935.xyz, mix((_9338.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9361 * _9361) * _9361) * _9361) * _9365) * _9365) + (0.5 * powr(_9361, 64.0)))), _343._m6.xyz, float3(fast::max(_18776, _343._m6.w * _343._m30.w))), float3(_18774));
                out.m_3735.x = _3943.x;
                out.m_3735.y = _3943.y;
                out.m_3735.z = _3943.z;
            }
        }
        else
        {
            bool _3956 = (_1016._m14 & 6291456) != 0;
            bool _3962;
            if (_3956)
            {
                _3962 = _3049._m2 >= 0;
            }
            else
            {
                _3962 = _3956;
            }
            bool _3970;
            if (_3962)
            {
                _3970 = _3049._m3 != 0;
            }
            else
            {
                _3970 = _3962;
            }
            float2 _17451;
            if (_3962)
            {
                _17451 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17451 = _17448;
            }
            float2 _17458;
            if (_3970)
            {
                float2 _17050 = _17451;
                _17050.x = 1.0 - _17451.x;
                _17458 = _17050;
            }
            else
            {
                _17458 = _17451;
            }
            bool _4002;
            if (_3962)
            {
                _4002 = (_1016._m14 & 16384) == 16384;
            }
            else
            {
                _4002 = _3962;
            }
            float2 _17459;
            if (_4002)
            {
                float3 _4008 = fast::normalize(_3801._m3);
                float3 _9507 = float3(_17448, 1.0);
                float4 _9508 = _992.sample(_992Smplr, _9507.xy, uint(rint(_9507.z)));
                float2 _4040 = (fast::normalize(float3x3(_3801._m4, _3801._m5, _4008) * (((_9508.xyz * 2.0) - float3(1.0)) * float3(_1016._m9, _1016._m9, 1.0))) - _4008).xy * _1016._m23;
                float _4043 = -_4040.y;
                float2 _17053 = _4040;
                _17053.y = _4043;
                float2 _17455;
                if (_3970)
                {
                    _17455 = float2(-_4040.x, _4043);
                }
                else
                {
                    _17455 = _17053;
                }
                _17459 = _17458 + _17455;
            }
            else
            {
                _17459 = _17458;
            }
            float2 _17464;
            if ((_1016._m14 & 32768) == 32768)
            {
                float4 _4086 = _4073.sample(_4073Smplr, (select(_17459, _3801._m6, bool2(_3962)) + float2((float(_343._m11) * _1016._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4092 = (_4086.xy - float2(0.5)) * _1016._m6.y;
                float2 _17465;
                if (_3962)
                {
                    float2 _4099 = dfdx(_3801._m6);
                    float2 _4103 = dfdy(_3801._m6);
                    float _4106 = _4099.x;
                    float _4108 = _4103.y;
                    float _4111 = _4103.x;
                    float _4113 = _4099.y;
                    float _4115 = (_4106 * _4108) - (_4111 * _4113);
                    float2 _17466;
                    if (abs(_4115) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4126 = _4092.x;
                        float _4131 = _4092.y;
                        float2 _4148 = float2((_4108 * _4126) - (_4111 * _4131), (_4106 * _4131) - (_4113 * _4126)) / float2(_4115);
                        float2 _17462;
                        if (_3970)
                        {
                            float2 _17071 = _4148;
                            _17071.x = -_4148.x;
                            _17462 = _17071;
                        }
                        else
                        {
                            _17462 = _4148;
                        }
                        _17466 = _17459 + (_17462 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17466 = _17459;
                    }
                    _17465 = _17466;
                }
                else
                {
                    _17465 = _17459 + _4092;
                }
                _17464 = _17465;
            }
            else
            {
                _17464 = _17459;
            }
            float4 _17470;
            if (_3962)
            {
                float3 _4178 = float3(_17464, float(_3049._m2));
                _17470 = float4(_3782.sample(_3782Smplr, _4178.xy, uint(rint(_4178.z))).xyz, 1.0);
            }
            else
            {
                float4 _17471;
                if ((_1016._m14 & 33554432) == 33554432)
                {
                    float3 _9578 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9579 = -_9578;
                    float3 _9534 = fast::normalize(_3801._m0 + _9578);
                    float3 _9539 = faceforward(fast::normalize(_3801._m1), _9534, _3801._m1);
                    float _9544 = fast::clamp(1.0 + dot(_9539, _9534), 0.0, 1.0);
                    float3 _9547 = reflect(_9534, _9539);
                    float4 _9595 = _915.sample(_915Smplr, float3(-_9547.x, _9547.yz));
                    float _9618 = fast::max(dot(_9547, _343._m31.xyz), 0.0);
                    float _9622 = 1.0 - abs(_9547.z);
                    float _17469;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17469 = 0.0;
                            break;
                        }
                        float3 _9677 = fast::normalize(_9547);
                        float _9679 = _9677.z;
                        float _17468;
                        if (_9679 > 0.0)
                        {
                            float _9683 = _9579.z;
                            _17468 = fast::clamp((fast::max(_343._m35 - _9683, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9683, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9679 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17468 = 1.0;
                        }
                        _17469 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9679))) * mix(_17468, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9606 = mix((_9595.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9618 * _9618) * _9618) * _9618) * _9622) * _9622) + (0.5 * powr(_9618, 64.0)))), _343._m6.xyz, float3(fast::max(_17469, _343._m6.w * _343._m30.w)));
                    _17471 = float4(_9606, mix(0.07999999821186065673828125, 1.0, (((_9544 * _9544) * _9544) * _9544) * _9544));
                }
                else
                {
                    float4 _17467;
                    do
                    {
                        if ((_1016._m14 & 2048) == 2048)
                        {
                            _17467 = mix(_1171.sample(_1171Smplr, _17464), _1175.sample(_1175Smplr, _17464), float4(_1016._m21));
                            break;
                        }
                        _17467 = _1171.sample(_1171Smplr, _17464);
                        break;
                    } while(false);
                    _17471 = _17467;
                }
                _17470 = _17471;
            }
            float4 _4211 = _17470 * _3801._m8;
            float4 _17474;
            if (_343._m26 == 2)
            {
                float3 _17472;
                do
                {
                    int3 _9841 = clamp(int3(floor(((_3801._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9868 = (((((_9841.z * int(_343._m5._m3.y)) + _9841.y) * int(_343._m5._m3.x)) + _9841.x) * 2) + 1;
                    if (_1366._m0[_9868] < 3)
                    {
                        _17472 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1366._m0[_9868] < 6)
                        {
                            _17472 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1366._m0[_9868] < 9)
                            {
                                _17472 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17472 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9790 = _17472 * (0.5 + dot(_4211.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17083 = _4211;
                _17083.x = _9790.x;
                _17083.y = _9790.y;
                _17083.z = _9790.z;
                _17474 = _17083;
            }
            else
            {
                _17474 = _4211;
            }
            out.m_3735 = _17474;
            if ((_1016._m14 & 65536) == 65536)
            {
                float _9887 = _3811 - _343._m17;
                float _9889 = fast::clamp(_9887 * 0.0078125, 0.0, 1.0);
                float3 _17853;
                float3 _17854;
                float3 _17859;
                if (_9889 < 1.0)
                {
                    float4 _17781;
                    float3 _17782;
                    if ((_1016._m14 & 131072) == 131072)
                    {
                        _17782 = fast::normalize(_3801._m3);
                        _17781 = float4(_17474.xyz, powr(1.0 + _1016._m11, 4.0));
                    }
                    else
                    {
                        float3 _10021 = float3(_17448, 1.0);
                        float3 _10032 = float3(_1016._m9, _1016._m9, 1.0);
                        float3 _10057 = float3(_17448, 2.0);
                        float4 _10058 = _992.sample(_992Smplr, _10057.xy, uint(rint(_10057.z)));
                        float3 _10063 = _10058.xyz * _1016._m10;
                        float4 _17089;
                        _17089.x = _10063.x;
                        _17089.y = _10063.y;
                        _17089.z = _10063.z;
                        float2 _10090;
                        _10090.x = _992.calculate_clamped_lod(_992Smplr, _17448);
                        _10090.y = _992.calculate_unclamped_lod(_992Smplr, _17448);
                        float _10112 = powr(1.0 + (_1016._m11 * _10058.w), 4.0);
                        _17782 = fast::normalize(float3x3(_3801._m4, _3801._m5, _3801._m3) * (((_992.sample(_992Smplr, _10021.xy, uint(rint(_10021.z))).xyz * 2.0) - float3(1.0)) * _10032));
                        _17781 = float4(_17089.xyz * powr((_10112 + 8.0) / (powr(1.0 + _1016._m11, 4.0) + 8.0), 0.4545454680919647216796875), _10112 * fast::min(1.0 / (1.0 + (_10112 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _10021.xy, uint(rint(_10021.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10032), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10112 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _10021.xy, uint(rint(_10021.z)), level(fast::max(1.0, _10090.x))).xyz * 2.0) - float3(1.0)) * _10032), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10183 = powr(fast::max(_17781.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17104;
                    _17104.x = _10183.x;
                    _17104.y = _10183.y;
                    _17104.z = _10183.z;
                    float _10191 = fract(sin(dot(_3801._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9901 = sin(_10191);
                    float _9903 = cos(_10191);
                    float3 _10306 = fast::normalize(_3801._m1);
                    float _10327 = 0.5 * _10306.z;
                    float4 _10365 = _1455.sample(_1455Smplr, _3801._m7);
                    float4 _10372 = _1455.sample(_1455Smplr, _3801._m7);
                    float _10337 = fast::max(0.25, _10365.y) * (1.0 - (_10372.x * _343._m16));
                    float3 _17784;
                    _17784 = float3(0.0);
                    for (int _17783 = 0; _17783 < _343._m27; )
                    {
                        float3 _10425 = (_343._m29[_17783]._m1.xyz * _343._m29[_17783]._m1.w) * _343._m13;
                        _17784 += (powr(fast::max(mix(float3(dot(_10425, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10425, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17783]._m0.z, 0.0));
                        _17783++;
                        continue;
                    }
                    float3 _10360 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10306, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10337, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10327)) + (((_17784 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10337), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10327));
                    float3 _17796;
                    float3 _17799;
                    if (_343._m23 == 0)
                    {
                        int3 _10466 = clamp(int3(floor(((_3801._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10487 = ((((_10466.z * int(_343._m5._m3.y)) + _10466.y) * int(_343._m5._m3.x)) + _10466.x) * 2;
                        int _10493 = _10487 + 1;
                        float3 _17797;
                        float3 _17800;
                        _17800 = float3(0.0);
                        _17797 = float3(0.0);
                        float3 _18542;
                        float3 _18543;
                        for (int _17785 = 0; _17785 < _1366._m0[_10493]; _17800 = _18543, _17797 = _18542, _17785++)
                        {
                            int _10236 = _1366._m0[_10487] + _17785;
                            do
                            {
                                float3 _10533 = _3012._m1[_1383._m0[_10236]]._m0.xyz - _3801._m0;
                                float _10542 = fast::clamp(1.0 - (length(_10533) / _3012._m1[_1383._m0[_10236]]._m0.w), 0.0, 1.0);
                                if (_10542 <= 0.0)
                                {
                                    _18543 = _17800;
                                    _18542 = _17797;
                                    break;
                                }
                                float3 _10556 = fast::normalize(_343._m2 * float4(_10533, 0.0)).xyz;
                                bool _10567 = _1016._m14 != 0;
                                float _10571 = dot(_10556, _17782);
                                float _18358;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _10567)
                                {
                                    _18358 = abs(_10571);
                                }
                                else
                                {
                                    _18358 = fast::max(0.0, _10571);
                                }
                                if ((_10542 * _18358) <= 0.0)
                                {
                                    _18543 = _17800;
                                    _18542 = _17797;
                                    break;
                                }
                                float3 _10663 = (_3012._m1[_1383._m0[_10236]]._m1.xyz * _3012._m1[_1383._m0[_10236]]._m1.w) * _343._m13;
                                float3 _10676 = powr(fast::max(mix(float3(dot(_10663, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10663, float3(_343._m14)) * _10542, float3(0.0)), float3(2.2000000476837158203125));
                                float _18416;
                                do
                                {
                                    if (_3012._m1[_1383._m0[_10236]]._m2.x < 0.0)
                                    {
                                        _18416 = 1.0;
                                        break;
                                    }
                                    float2 _10739 = float2(int2(_2190.get_width(), _2190.get_height()));
                                    float2 _10746 = _3012._m1[_1383._m0[_10236]]._m2 / _10739;
                                    float3 _10756 = _3801._m0 - _3012._m1[_1383._m0[_10236]]._m0.xyz;
                                    float _10768 = ((_3012._m1[_1383._m0[_10236]]._m0.w * 3.0) * (length(_10756) / _3012._m1[_1383._m0[_10236]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10790 = (_3801._m0 + ((_3801._m1 * _10768) * (1.0 - fast::max(dot(_3801._m1, fast::normalize(-_10756)), 0.0)))) - _3012._m1[_1383._m0[_10236]]._m0.xyz;
                                    float _10796 = length(_10790) / _3012._m1[_1383._m0[_10236]]._m0.w;
                                    float3 _10927 = abs(_10790);
                                    float _10929 = _10927.x;
                                    float _10931 = _10927.y;
                                    bool _10932 = _10929 >= _10931;
                                    bool _10940;
                                    if (_10932)
                                    {
                                        _10940 = _10929 >= _10927.z;
                                    }
                                    else
                                    {
                                        _10940 = _10932;
                                    }
                                    int _18361;
                                    if (_10940)
                                    {
                                        _18361 = (_10790.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10966 = _10931 >= _10929;
                                        bool _10974;
                                        if (_10966)
                                        {
                                            _10974 = _10931 >= _10927.z;
                                        }
                                        else
                                        {
                                            _10974 = _10966;
                                        }
                                        int _18363;
                                        if (_10974)
                                        {
                                            _18363 = (_10790.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18363 = (_10790.z > 0.0) ? 4 : 5;
                                        }
                                        _18361 = _18363;
                                    }
                                    float3 _18366;
                                    float3 _18371;
                                    if (_18361 == 0)
                                    {
                                        _18371 = float3(0.0, -1.0, 0.0);
                                        _18366 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18367;
                                        float3 _18372;
                                        if (_18361 == 1)
                                        {
                                            _18372 = float3(0.0, -1.0, 0.0);
                                            _18367 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18368;
                                            float3 _18373;
                                            if (_18361 == 2)
                                            {
                                                _18373 = float3(0.0, 0.0, 1.0);
                                                _18368 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11038 = _18361 == 3;
                                                float3 _18369;
                                                if (_11038)
                                                {
                                                    _18369 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18369 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18361 == 4));
                                                }
                                                _18373 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11038));
                                                _18368 = _18369;
                                            }
                                            _18372 = _18373;
                                            _18367 = _18368;
                                        }
                                        _18371 = _18372;
                                        _18366 = _18367;
                                    }
                                    float2 _10808 = float2(0.5) / _10739;
                                    float2 _10811 = _10746 + _10808;
                                    float2 _10817 = (_10746 + float2(0.03125)) - _10808;
                                    float _10824 = _10542 * fast::clamp(1.0 - (_3811 * 0.00048828125), 0.0, 1.0);
                                    int _18376;
                                    if (_10824 > 0.300000011920928955078125)
                                    {
                                        _18376 = 1;
                                    }
                                    else
                                    {
                                        _18376 = (_10824 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10837 = max(1, (_343._m18 / _18376));
                                    float _18378;
                                    _18378 = 0.0;
                                    float _10911;
                                    for (int _18377 = 0; _18377 < _10837; _18378 = _10911, _18377++)
                                    {
                                        float3 _10883 = _10790 + (((_18366 * ((_9903 * _2457[_18377].x) - (_9901 * _2457[_18377].y))) - (_18371 * ((_9901 * _2457[_18377].x) + (_9903 * _2457[_18377].y)))) * _10768);
                                        float3 _11055 = abs(_10883);
                                        float _11057 = _11055.x;
                                        float _11059 = _11055.y;
                                        bool _11060 = _11057 >= _11059;
                                        bool _11068;
                                        if (_11060)
                                        {
                                            _11068 = _11057 >= _11055.z;
                                        }
                                        else
                                        {
                                            _11068 = _11060;
                                        }
                                        float _18379;
                                        float _18384;
                                        float _18389;
                                        int _18394;
                                        if (_11068)
                                        {
                                            bool _11074 = _10883.x > 0.0;
                                            float _18380;
                                            if (_11074)
                                            {
                                                _18380 = -_10883.z;
                                            }
                                            else
                                            {
                                                _18380 = _10883.z;
                                            }
                                            _18394 = _11074 ? 0 : 1;
                                            _18389 = _11057;
                                            _18384 = -_10883.y;
                                            _18379 = _18380;
                                        }
                                        else
                                        {
                                            bool _11094 = _11059 >= _11057;
                                            bool _11102;
                                            if (_11094)
                                            {
                                                _11102 = _11059 >= _11055.z;
                                            }
                                            else
                                            {
                                                _11102 = _11094;
                                            }
                                            float _18381;
                                            float _18386;
                                            float _18391;
                                            int _18396;
                                            if (_11102)
                                            {
                                                bool _11108 = _10883.y > 0.0;
                                                float _18387;
                                                if (_11108)
                                                {
                                                    _18387 = _10883.z;
                                                }
                                                else
                                                {
                                                    _18387 = -_10883.z;
                                                }
                                                _18396 = _11108 ? 2 : 3;
                                                _18391 = _11059;
                                                _18386 = _18387;
                                                _18381 = _10883.x;
                                            }
                                            else
                                            {
                                                bool _11126 = _10883.z > 0.0;
                                                float _18383;
                                                if (_11126)
                                                {
                                                    _18383 = _10883.x;
                                                }
                                                else
                                                {
                                                    _18383 = -_10883.x;
                                                }
                                                _18396 = _11126 ? 4 : 5;
                                                _18391 = _11055.z;
                                                _18386 = -_10883.y;
                                                _18381 = _18383;
                                            }
                                            _18394 = _18396;
                                            _18389 = _18391;
                                            _18384 = _18386;
                                            _18379 = _18381;
                                        }
                                        float2 _11151 = (float2(_18379, _18384) / float2(2.0 * _18389)) + float2(0.5);
                                        _11151.y = 1.0 - _11151.y;
                                        float3 _10907 = float3(fast::clamp(_10746 + (_11151 * float2(0.03125)), _10811, _10817), _10796);
                                        float _18399;
                                        do
                                        {
                                            if (_18394 == 0)
                                            {
                                                _18399 = _2190.sample_compare(_2190Smplr, _10907.xy, _10796);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18394 == 1)
                                                {
                                                    _18399 = _2201.sample_compare(_2201Smplr, _10907.xy, _10796);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18394 == 2)
                                                    {
                                                        _18399 = _2212.sample_compare(_2212Smplr, _10907.xy, _10796);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18394 == 3)
                                                        {
                                                            _18399 = _2223.sample_compare(_2223Smplr, _10907.xy, _10796);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18394 == 4)
                                                            {
                                                                _18399 = _2234.sample_compare(_2234Smplr, _10907.xy, _10796);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18399 = _2241.sample_compare(_2241Smplr, _10907.xy, _10796);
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
                                        _10911 = _18378 + _18399;
                                    }
                                    _18416 = _18378 / float(_10837);
                                    break;
                                } while(false);
                                if (_18416 <= 0.0)
                                {
                                    _18543 = _17800;
                                    _18542 = _17797;
                                    break;
                                }
                                bool _10604 = !_10567;
                                bool _10610;
                                if (_10604)
                                {
                                    _10610 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10610 = _10604;
                                }
                                float _18529;
                                if (_10610)
                                {
                                    float _18496;
                                    do
                                    {
                                        float3 _11245 = fast::normalize(float3(dot(_10556, _3801._m4), dot(_10556, _3801._m5), dot(_10556, _3801._m3)));
                                        float2 _11258 = ((_11245.xy / float2(fast::max(_11245.z, 0.100000001490116119384765625))) * _4444) * _4444;
                                        float _11264 = length(_11258) / exp2(_3818.y);
                                        float _11366 = fast::clamp((_11264 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11366 <= 0.0)
                                        {
                                            _18496 = 1.0;
                                            break;
                                        }
                                        float3 _11373 = float3(_17448, 1.0);
                                        float4 _11375 = _992.sample(_992Smplr, _11373.xy, uint(rint(_11373.z)), level(_3818.y));
                                        float _11376 = _11375.w;
                                        float _11277 = 1.0 - _11376;
                                        float _11280 = _11366 * _11277;
                                        float _11297 = fast::clamp(ceil(((_11264 * _11280) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11314 = float3((_11258 * _11280) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11277) / float3(_11297);
                                        float _18491;
                                        float3 _18494;
                                        _18494 = float3(_17448, _11376);
                                        _18491 = 0.0;
                                        int _18490 = 0;
                                        for (;;)
                                        {
                                            bool _11326 = _18490 < int(_11297);
                                            bool _11332;
                                            if (_11326)
                                            {
                                                _11332 = (_18491 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11332 = _11326;
                                            }
                                            if (_11332)
                                            {
                                                float3 _11336 = _18494 + _11314;
                                                float3 _11383 = float3(_11336.xy, 1.0);
                                                _18494 = _11336;
                                                _18491 = fast::max(_18491, _992.sample(_992Smplr, _11383.xy, uint(rint(_11383.z)), level(_3818.y)).w - _11336.z);
                                                _18490++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18496 = fast::clamp(1.0 - (_18491 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10617 = _18416 * _18496;
                                    if (_10617 <= 0.0)
                                    {
                                        _18543 = _17800;
                                        _18542 = _17797;
                                        break;
                                    }
                                    _18529 = _10617;
                                }
                                else
                                {
                                    _18529 = _18416;
                                }
                                _18543 = _17800 + ((_10676 * _18358) * _18529);
                                _18542 = _17797 + (((_10676 * _18529) * _17104.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10556 + _3806), _17782)), _17781.w));
                                break;
                            } while(false);
                        }
                        _17799 = _17800;
                        _17796 = _17797;
                    }
                    else
                    {
                        _17799 = float3(0.0);
                        _17796 = float3(0.0);
                    }
                    float3 _17795;
                    float3 _17798;
                    _17798 = _17799;
                    _17795 = _17796;
                    spvUnsafeArray<uint4, 4> _10204;
                    float3 _19400;
                    float3 _19401;
                    for (int _17786 = 0; _17786 < _3042._m0; _17798 = _19401, _17795 = _19400, _17786++)
                    {
                        _10204[0] = _3049._m1[0u];
                        _10204[1] = _3049._m1[1u];
                        _10204[2] = _3049._m1[2u];
                        _10204[3] = _3049._m1[3u];
                        if ((_10204[_17786 >> 7][(_17786 >> 5) & 3] & (1u << uint(_17786 & 31))) != 0u)
                        {
                            float3 _18325;
                            float3 _18326;
                            do
                            {
                                float3 _11459 = _3042._m1[_17786]._m0.xyz - _3801._m0;
                                float _11468 = fast::clamp(1.0 - (length(_11459) / _3042._m1[_17786]._m0.w), 0.0, 1.0);
                                if (_11468 <= 0.0)
                                {
                                    _18326 = _17798;
                                    _18325 = _17795;
                                    break;
                                }
                                float3 _11482 = fast::normalize(_343._m2 * float4(_11459, 0.0)).xyz;
                                bool _11493 = _1016._m14 != 0;
                                float _11497 = dot(_11482, _17782);
                                float _18141;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _11493)
                                {
                                    _18141 = abs(_11497);
                                }
                                else
                                {
                                    _18141 = fast::max(0.0, _11497);
                                }
                                if ((_11468 * _18141) <= 0.0)
                                {
                                    _18326 = _17798;
                                    _18325 = _17795;
                                    break;
                                }
                                float3 _11589 = (_3042._m1[_17786]._m1.xyz * _3042._m1[_17786]._m1.w) * _343._m13;
                                float3 _11602 = powr(fast::max(mix(float3(dot(_11589, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11589, float3(_343._m14)) * _11468, float3(0.0)), float3(2.2000000476837158203125));
                                float _18199;
                                do
                                {
                                    if (_3042._m1[_17786]._m2.x < 0.0)
                                    {
                                        _18199 = 1.0;
                                        break;
                                    }
                                    float2 _11665 = float2(int2(_2190.get_width(), _2190.get_height()));
                                    float2 _11672 = _3042._m1[_17786]._m2 / _11665;
                                    float3 _11682 = _3801._m0 - _3042._m1[_17786]._m0.xyz;
                                    float _11694 = ((_3042._m1[_17786]._m0.w * 3.0) * (length(_11682) / _3042._m1[_17786]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11716 = (_3801._m0 + ((_3801._m1 * _11694) * (1.0 - fast::max(dot(_3801._m1, fast::normalize(-_11682)), 0.0)))) - _3042._m1[_17786]._m0.xyz;
                                    float _11722 = length(_11716) / _3042._m1[_17786]._m0.w;
                                    float3 _11853 = abs(_11716);
                                    float _11855 = _11853.x;
                                    float _11857 = _11853.y;
                                    bool _11858 = _11855 >= _11857;
                                    bool _11866;
                                    if (_11858)
                                    {
                                        _11866 = _11855 >= _11853.z;
                                    }
                                    else
                                    {
                                        _11866 = _11858;
                                    }
                                    int _18144;
                                    if (_11866)
                                    {
                                        _18144 = (_11716.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11892 = _11857 >= _11855;
                                        bool _11900;
                                        if (_11892)
                                        {
                                            _11900 = _11857 >= _11853.z;
                                        }
                                        else
                                        {
                                            _11900 = _11892;
                                        }
                                        int _18146;
                                        if (_11900)
                                        {
                                            _18146 = (_11716.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18146 = (_11716.z > 0.0) ? 4 : 5;
                                        }
                                        _18144 = _18146;
                                    }
                                    float3 _18149;
                                    float3 _18154;
                                    if (_18144 == 0)
                                    {
                                        _18154 = float3(0.0, -1.0, 0.0);
                                        _18149 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18150;
                                        float3 _18155;
                                        if (_18144 == 1)
                                        {
                                            _18155 = float3(0.0, -1.0, 0.0);
                                            _18150 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18151;
                                            float3 _18156;
                                            if (_18144 == 2)
                                            {
                                                _18156 = float3(0.0, 0.0, 1.0);
                                                _18151 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11964 = _18144 == 3;
                                                float3 _18152;
                                                if (_11964)
                                                {
                                                    _18152 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18152 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18144 == 4));
                                                }
                                                _18156 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11964));
                                                _18151 = _18152;
                                            }
                                            _18155 = _18156;
                                            _18150 = _18151;
                                        }
                                        _18154 = _18155;
                                        _18149 = _18150;
                                    }
                                    float2 _11734 = float2(0.5) / _11665;
                                    float2 _11737 = _11672 + _11734;
                                    float2 _11743 = (_11672 + float2(0.03125)) - _11734;
                                    float _11750 = _11468 * fast::clamp(1.0 - (_3811 * 0.00048828125), 0.0, 1.0);
                                    int _18159;
                                    if (_11750 > 0.300000011920928955078125)
                                    {
                                        _18159 = 1;
                                    }
                                    else
                                    {
                                        _18159 = (_11750 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11763 = max(1, (_343._m18 / _18159));
                                    float _18161;
                                    _18161 = 0.0;
                                    float _11837;
                                    for (int _18160 = 0; _18160 < _11763; _18161 = _11837, _18160++)
                                    {
                                        float3 _11809 = _11716 + (((_18149 * ((_9903 * _2457[_18160].x) - (_9901 * _2457[_18160].y))) - (_18154 * ((_9901 * _2457[_18160].x) + (_9903 * _2457[_18160].y)))) * _11694);
                                        float3 _11981 = abs(_11809);
                                        float _11983 = _11981.x;
                                        float _11985 = _11981.y;
                                        bool _11986 = _11983 >= _11985;
                                        bool _11994;
                                        if (_11986)
                                        {
                                            _11994 = _11983 >= _11981.z;
                                        }
                                        else
                                        {
                                            _11994 = _11986;
                                        }
                                        float _18162;
                                        float _18167;
                                        float _18172;
                                        int _18177;
                                        if (_11994)
                                        {
                                            bool _12000 = _11809.x > 0.0;
                                            float _18163;
                                            if (_12000)
                                            {
                                                _18163 = -_11809.z;
                                            }
                                            else
                                            {
                                                _18163 = _11809.z;
                                            }
                                            _18177 = _12000 ? 0 : 1;
                                            _18172 = _11983;
                                            _18167 = -_11809.y;
                                            _18162 = _18163;
                                        }
                                        else
                                        {
                                            bool _12020 = _11985 >= _11983;
                                            bool _12028;
                                            if (_12020)
                                            {
                                                _12028 = _11985 >= _11981.z;
                                            }
                                            else
                                            {
                                                _12028 = _12020;
                                            }
                                            float _18164;
                                            float _18169;
                                            float _18174;
                                            int _18179;
                                            if (_12028)
                                            {
                                                bool _12034 = _11809.y > 0.0;
                                                float _18170;
                                                if (_12034)
                                                {
                                                    _18170 = _11809.z;
                                                }
                                                else
                                                {
                                                    _18170 = -_11809.z;
                                                }
                                                _18179 = _12034 ? 2 : 3;
                                                _18174 = _11985;
                                                _18169 = _18170;
                                                _18164 = _11809.x;
                                            }
                                            else
                                            {
                                                bool _12052 = _11809.z > 0.0;
                                                float _18166;
                                                if (_12052)
                                                {
                                                    _18166 = _11809.x;
                                                }
                                                else
                                                {
                                                    _18166 = -_11809.x;
                                                }
                                                _18179 = _12052 ? 4 : 5;
                                                _18174 = _11981.z;
                                                _18169 = -_11809.y;
                                                _18164 = _18166;
                                            }
                                            _18177 = _18179;
                                            _18172 = _18174;
                                            _18167 = _18169;
                                            _18162 = _18164;
                                        }
                                        float2 _12077 = (float2(_18162, _18167) / float2(2.0 * _18172)) + float2(0.5);
                                        _12077.y = 1.0 - _12077.y;
                                        float3 _11833 = float3(fast::clamp(_11672 + (_12077 * float2(0.03125)), _11737, _11743), _11722);
                                        float _18182;
                                        do
                                        {
                                            if (_18177 == 0)
                                            {
                                                _18182 = _2190.sample_compare(_2190Smplr, _11833.xy, _11722);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18177 == 1)
                                                {
                                                    _18182 = _2201.sample_compare(_2201Smplr, _11833.xy, _11722);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18177 == 2)
                                                    {
                                                        _18182 = _2212.sample_compare(_2212Smplr, _11833.xy, _11722);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18177 == 3)
                                                        {
                                                            _18182 = _2223.sample_compare(_2223Smplr, _11833.xy, _11722);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18177 == 4)
                                                            {
                                                                _18182 = _2234.sample_compare(_2234Smplr, _11833.xy, _11722);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18182 = _2241.sample_compare(_2241Smplr, _11833.xy, _11722);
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
                                        _11837 = _18161 + _18182;
                                    }
                                    _18199 = _18161 / float(_11763);
                                    break;
                                } while(false);
                                if (_18199 <= 0.0)
                                {
                                    _18326 = _17798;
                                    _18325 = _17795;
                                    break;
                                }
                                bool _11530 = !_11493;
                                bool _11536;
                                if (_11530)
                                {
                                    _11536 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11536 = _11530;
                                }
                                float _18312;
                                if (_11536)
                                {
                                    float _18279;
                                    do
                                    {
                                        float3 _12171 = fast::normalize(float3(dot(_11482, _3801._m4), dot(_11482, _3801._m5), dot(_11482, _3801._m3)));
                                        float2 _12184 = ((_12171.xy / float2(fast::max(_12171.z, 0.100000001490116119384765625))) * _4444) * _4444;
                                        float _12190 = length(_12184) / exp2(_3818.y);
                                        float _12292 = fast::clamp((_12190 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12292 <= 0.0)
                                        {
                                            _18279 = 1.0;
                                            break;
                                        }
                                        float3 _12299 = float3(_17448, 1.0);
                                        float4 _12301 = _992.sample(_992Smplr, _12299.xy, uint(rint(_12299.z)), level(_3818.y));
                                        float _12302 = _12301.w;
                                        float _12203 = 1.0 - _12302;
                                        float _12206 = _12292 * _12203;
                                        float _12223 = fast::clamp(ceil(((_12190 * _12206) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12240 = float3((_12184 * _12206) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12203) / float3(_12223);
                                        float _18274;
                                        float3 _18277;
                                        _18277 = float3(_17448, _12302);
                                        _18274 = 0.0;
                                        int _18273 = 0;
                                        for (;;)
                                        {
                                            bool _12252 = _18273 < int(_12223);
                                            bool _12258;
                                            if (_12252)
                                            {
                                                _12258 = (_18274 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12258 = _12252;
                                            }
                                            if (_12258)
                                            {
                                                float3 _12262 = _18277 + _12240;
                                                float3 _12309 = float3(_12262.xy, 1.0);
                                                _18277 = _12262;
                                                _18274 = fast::max(_18274, _992.sample(_992Smplr, _12309.xy, uint(rint(_12309.z)), level(_3818.y)).w - _12262.z);
                                                _18273++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18279 = fast::clamp(1.0 - (_18274 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11543 = _18199 * _18279;
                                    if (_11543 <= 0.0)
                                    {
                                        _18326 = _17798;
                                        _18325 = _17795;
                                        break;
                                    }
                                    _18312 = _11543;
                                }
                                else
                                {
                                    _18312 = _18199;
                                }
                                _18326 = _17798 + ((_11602 * _18141) * _18312);
                                _18325 = _17795 + (((_11602 * _18312) * _17104.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11482 + _3806), _17782)), _17781.w));
                                break;
                            } while(false);
                            _19401 = _18326;
                            _19400 = _18325;
                        }
                        else
                        {
                            _19401 = _17798;
                            _19400 = _17795;
                        }
                    }
                    float3 _17849;
                    do
                    {
                        float4 _12432 = _1440.sample(_1440Smplr, _3801._m7);
                        float3 _12440 = ((_12432.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12358 = length(_12440);
                        if (_12358 == 0.0)
                        {
                            _17849 = _17798;
                            break;
                        }
                        float _12384 = _12358 * ((dot(_3801._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12440)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12384 == 0.0)
                        {
                            _17849 = _17798;
                            break;
                        }
                        float3 _12400 = (_3801._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12455 = floor(_12400);
                        float3 _12458 = _12400 - _12455;
                        float3 _12466 = (_12458 * _12458) * (float3(3.0) - (_12458 * 2.0));
                        float3 _12540 = fract(_12455 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12549 = _12540 + float3(dot(_12540, _12540.yxz + float3(19.1900005340576171875)));
                        float _12551 = _12549.x;
                        float _12553 = _12549.y;
                        float _12556 = _12549.z;
                        float3 _12583 = fract((_12455 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12592 = _12583 + float3(dot(_12583, _12583.yxz + float3(19.1900005340576171875)));
                        float _12594 = _12592.x;
                        float _12596 = _12592.y;
                        float _12599 = _12592.z;
                        float _12480 = _12466.x;
                        float3 _12626 = fract((_12455 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12635 = _12626 + float3(dot(_12626, _12626.yxz + float3(19.1900005340576171875)));
                        float _12637 = _12635.x;
                        float _12639 = _12635.y;
                        float _12642 = _12635.z;
                        float3 _12669 = fract((_12455 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12678 = _12669 + float3(dot(_12669, _12669.yxz + float3(19.1900005340576171875)));
                        float _12680 = _12678.x;
                        float _12682 = _12678.y;
                        float _12685 = _12678.z;
                        float _12498 = _12466.z;
                        float3 _12712 = fract((_12455 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12721 = _12712 + float3(dot(_12712, _12712.yxz + float3(19.1900005340576171875)));
                        float _12723 = _12721.x;
                        float _12725 = _12721.y;
                        float _12728 = _12721.z;
                        float3 _12755 = fract((_12455 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12764 = _12755 + float3(dot(_12755, _12755.yxz + float3(19.1900005340576171875)));
                        float _12766 = _12764.x;
                        float _12768 = _12764.y;
                        float _12771 = _12764.z;
                        float3 _12798 = fract((_12455 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12807 = _12798 + float3(dot(_12798, _12798.yxz + float3(19.1900005340576171875)));
                        float _12809 = _12807.x;
                        float _12811 = _12807.y;
                        float _12814 = _12807.z;
                        float3 _12841 = fract((_12455 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12850 = _12841 + float3(dot(_12841, _12841.yxz + float3(19.1900005340576171875)));
                        float _12852 = _12850.x;
                        float _12854 = _12850.y;
                        float _12857 = _12850.z;
                        float _12535 = mix(mix(mix(dot(_12458, float3(-1.0) + (fract(float3((_12551 + _12553) * _12556, (_12551 + _12556) * _12553, (_12553 + _12556) * _12551)) * 2.0)), dot(_12458 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12594 + _12596) * _12599, (_12594 + _12599) * _12596, (_12596 + _12599) * _12594)) * 2.0)), _12480), mix(dot(_12458 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12637 + _12639) * _12642, (_12637 + _12642) * _12639, (_12639 + _12642) * _12637)) * 2.0)), dot(_12458 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12680 + _12682) * _12685, (_12680 + _12685) * _12682, (_12682 + _12685) * _12680)) * 2.0)), _12480), _12498), mix(mix(dot(_12458 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12723 + _12725) * _12728, (_12723 + _12728) * _12725, (_12725 + _12728) * _12723)) * 2.0)), dot(_12458 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12766 + _12768) * _12771, (_12766 + _12771) * _12768, (_12768 + _12771) * _12766)) * 2.0)), _12480), mix(dot(_12458 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12809 + _12811) * _12814, (_12809 + _12814) * _12811, (_12811 + _12814) * _12809)) * 2.0)), dot(_12458 - float3(1.0), float3(-1.0) + (fract(float3((_12852 + _12854) * _12857, (_12852 + _12857) * _12854, (_12854 + _12857) * _12852)) * 2.0)), _12480), _12498), _12466.y);
                        _17849 = _17798 + fast::max(float3(0.0), ((_10360 + _17798) * _12384) * fast::clamp(powr(1.019999980926513671875 - abs(_12535), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12907 = (_1016._m7 & 112) != int(0u);
                    bool _12911 = (_1016._m7 & 8) != int(0u);
                    bool _12914 = _1016._m14 != 0;
                    float _13052 = 1.0 - fast::clamp(_9887 * 0.001953125, 0.0, 1.0);
                    float3 _17851;
                    float3 _17852;
                    _17852 = _17849;
                    _17851 = _17795;
                    float3 _19414;
                    float3 _19415;
                    float _19570;
                    float _17999;
                    for (int _17850 = 0; _17850 < _343._m27; _17999 = _19570, _17852 = _19415, _17851 = _19414, _17850++)
                    {
                        float3 _12936 = fast::normalize(_343._m2 * float4(_343._m29[_17850]._m0.xyz, 0.0)).xyz;
                        float _12940 = dot(_12936, _17782);
                        float _17967;
                        if ((_12907 || _12911) || _12914)
                        {
                            _17967 = abs(_12940);
                        }
                        else
                        {
                            _17967 = fast::max(0.0, _12940);
                        }
                        if (_17967 <= 0.0)
                        {
                            _19570 = _17999;
                            _19415 = _17852;
                            _19414 = _17851;
                            continue;
                        }
                        float _18033;
                        if (_343._m29[_17850]._m5 > 0.0)
                        {
                            float _13096 = mix(1.0, _1632.sample(_1632Smplr, (((_3801._m0.xy + (_343._m41.xy * (_343._m41.z - _3801._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17850]._m5 * fast::clamp(1.0 - ((_3801._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13096 <= 0.0)
                            {
                                _19570 = _17999;
                                _19415 = _17852;
                                _19414 = _17851;
                                continue;
                            }
                            _18033 = _13096;
                        }
                        else
                        {
                            _18033 = 1.0;
                        }
                        float _17994;
                        do
                        {
                            if (_343._m29[_17850]._m3 == 0)
                            {
                                _17994 = 1.0;
                                break;
                            }
                            float2 _13148 = float2(1.0) / float2(int3(_1748.get_width(), _1748.get_height(), _1748.get_array_size()).xy);
                            bool _17986;
                            float _17995;
                            int _17970 = 0;
                            for (;;)
                            {
                                if (_17970 < _343._m29[_17850]._m3)
                                {
                                    int _13231 = _17970 / 4;
                                    int _13233 = spvSMod(_17970, 4);
                                    float4 _13249 = _343._m29[_17850]._m7[_17970] * float4(_3801._m0 + (_10306 * _343._m29[_17850]._m2[_13231][_13233]), 1.0);
                                    float _13252 = _13249.x * 0.5;
                                    float _13253 = _13252 + 0.5;
                                    float _13256 = _13249.y * 0.5;
                                    float _13257 = 0.5 - _13256;
                                    float _13259 = _13249.z;
                                    float3 _13260 = float3(_13253, _13257, _13259);
                                    float _13276 = _13148.x * 2.0;
                                    float _13277 = fast::min(fast::min(_13253, _13257), fast::min(0.5 - _13252, _13256 + 0.5)) - _13276;
                                    if ((isunordered(_13277, 0.0) || _13277 < 0.0))
                                    {
                                        _17970++;
                                        continue;
                                    }
                                    float _13325 = float(_343._m29[_17850]._m4 + _17970);
                                    int _17971;
                                    float _17972;
                                    _17972 = 0.0;
                                    _17971 = -1;
                                    float _17993;
                                    for (; _17971 <= 1; _17972 = _17993, _17971++)
                                    {
                                        _17993 = _17972;
                                        for (int _17991 = -1; _17991 <= 1; )
                                        {
                                            float4 _13352 = float4(_13260.xy + (float2(float(_17971), float(_17991)) * _13148), _13325, _13259);
                                            _17993 += _1748.sample_compare(_1748Smplr, _13352.xy, uint(rint(_13352.z)), _13259);
                                            _17991++;
                                            continue;
                                        }
                                    }
                                    float _13366 = _17972 * 0.111111111938953399658203125;
                                    int _13297 = _17970 + 1;
                                    bool _13303 = _343._m29[_17850]._m6 > 0.0;
                                    float _17973;
                                    if ((_13297 == _343._m29[_17850]._m3) && _13303)
                                    {
                                        _17973 = mix(1.0, _13366, fast::clamp(_13277 / _343._m29[_17850]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17973 = _13366;
                                    }
                                    float _13173 = _13277 * 10.0;
                                    bool _13175 = _13173 < 1.0;
                                    bool _13182;
                                    if (_13175)
                                    {
                                        _13182 = _13297 < _343._m29[_17850]._m3;
                                    }
                                    else
                                    {
                                        _13182 = _13175;
                                    }
                                    float _17983;
                                    if (_13182)
                                    {
                                        float4 _13391 = _343._m29[_17850]._m7[_13297] * float4(_3801._m0 + (_10306 * _343._m29[_17850]._m2[_13297 / 4][spvSMod(_13297, 4)]), 1.0);
                                        float _13394 = _13391.x * 0.5;
                                        float _13395 = _13394 + 0.5;
                                        float _13398 = _13391.y * 0.5;
                                        float _13399 = 0.5 - _13398;
                                        float _13401 = _13391.z;
                                        float3 _13402 = float3(_13395, _13399, _13401);
                                        float _13419 = fast::min(fast::min(_13395, _13399), fast::min(0.5 - _13394, _13398 + 0.5)) - _13276;
                                        float _17984;
                                        if (_13419 >= 0.0)
                                        {
                                            float _13467 = float(_343._m29[_17850]._m4 + _13297);
                                            int _17978;
                                            float _17979;
                                            _17979 = 0.0;
                                            _17978 = -1;
                                            float _17990;
                                            for (; _17978 <= 1; _17979 = _17990, _17978++)
                                            {
                                                _17990 = _17979;
                                                for (int _17988 = -1; _17988 <= 1; )
                                                {
                                                    float4 _13494 = float4(_13402.xy + (float2(float(_17978), float(_17988)) * _13148), _13467, _13401);
                                                    _17990 += _1748.sample_compare(_1748Smplr, _13494.xy, uint(rint(_13494.z)), _13401);
                                                    _17988++;
                                                    continue;
                                                }
                                            }
                                            float _13508 = _17979 * 0.111111111938953399658203125;
                                            float _17980;
                                            if (((_17970 + 2) == _343._m29[_17850]._m3) && _13303)
                                            {
                                                _17980 = mix(1.0, _13508, fast::clamp(_13419 / _343._m29[_17850]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17980 = _13508;
                                            }
                                            _17984 = mix(_17980, _17973, _13173);
                                        }
                                        else
                                        {
                                            float _17985;
                                            if (_13303)
                                            {
                                                _17985 = mix(1.0, _17973, _13173);
                                            }
                                            else
                                            {
                                                _17985 = _17973;
                                            }
                                            _17984 = _17985;
                                        }
                                        _17983 = _17984;
                                    }
                                    else
                                    {
                                        _17983 = _17973;
                                    }
                                    _17995 = _17983;
                                    _17986 = true;
                                    break;
                                }
                                else
                                {
                                    _17995 = _17999;
                                    _17986 = false;
                                    break;
                                }
                            }
                            if (_17986)
                            {
                                _17994 = _17995;
                                break;
                            }
                            _17994 = 1.0;
                            break;
                        } while(false);
                        float _12982 = _18033 * _17994;
                        if (_12982 <= 0.0)
                        {
                            _19570 = _17994;
                            _19415 = _17852;
                            _19414 = _17851;
                            continue;
                        }
                        bool _12988 = !_12914;
                        bool _12994;
                        if (_12988)
                        {
                            _12994 = _343._m19 != 0;
                        }
                        else
                        {
                            _12994 = _12988;
                        }
                        bool _13000;
                        if (_12994)
                        {
                            _13000 = _4444 != 0.0;
                        }
                        else
                        {
                            _13000 = _12994;
                        }
                        float _18131;
                        if (_13000 && (_13052 > 0.0))
                        {
                            float _18086;
                            do
                            {
                                float3 _13546 = fast::normalize(float3(dot(_12936, _3801._m4), dot(_12936, _3801._m5), dot(_12936, _3801._m3)));
                                float2 _13559 = ((_13546.xy / float2(fast::max(_13546.z, 0.100000001490116119384765625))) * _4444) * _4444;
                                float _13565 = length(_13559) / exp2(_3818.y);
                                float _13667 = fast::clamp((_13565 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13667 <= 0.0)
                                {
                                    _18086 = 1.0;
                                    break;
                                }
                                float3 _13674 = float3(_17448, 1.0);
                                float4 _13676 = _992.sample(_992Smplr, _13674.xy, uint(rint(_13674.z)), level(_3818.y));
                                float _13677 = _13676.w;
                                float _13578 = 1.0 - _13677;
                                float _13581 = _13667 * _13578;
                                float _13598 = fast::clamp(ceil(((_13565 * _13581) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13615 = float3((_13559 * _13581) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13578) / float3(_13598);
                                float _18081;
                                float3 _18084;
                                _18084 = float3(_17448, _13677);
                                _18081 = 0.0;
                                int _18080 = 0;
                                for (;;)
                                {
                                    bool _13627 = _18080 < int(_13598);
                                    bool _13633;
                                    if (_13627)
                                    {
                                        _13633 = (_18081 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13633 = _13627;
                                    }
                                    if (_13633)
                                    {
                                        float3 _13637 = _18084 + _13615;
                                        float3 _13684 = float3(_13637.xy, 1.0);
                                        _18084 = _13637;
                                        _18081 = fast::max(_18081, _992.sample(_992Smplr, _13684.xy, uint(rint(_13684.z)), level(_3818.y)).w - _13637.z);
                                        _18080++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18086 = fast::clamp(1.0 - (_18081 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13012 = _12982 * mix(1.0, _18086, _13052);
                            if (_13012 <= 0.0)
                            {
                                _19570 = _17994;
                                _19415 = _17852;
                                _19414 = _17851;
                                continue;
                            }
                            _18131 = _13012;
                        }
                        else
                        {
                            _18131 = _12982;
                        }
                        float3 _13707 = (_343._m29[_17850]._m1.xyz * _343._m29[_17850]._m1.w) * _343._m13;
                        float3 _13720 = powr(fast::max(mix(float3(dot(_13707, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13707, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19570 = _17994;
                        _19415 = _17852 + ((_13720 * _17967) * _18131);
                        _19414 = _17851 + (((_13720 * _18131) * _17104.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12936 + _3806), _17782)), _17781.w));
                    }
                    _17859 = _17851;
                    _17854 = _17852;
                    _17853 = _10360;
                }
                else
                {
                    _17859 = float3(0.0);
                    _17854 = float3(0.0);
                    _17853 = float3(0.0);
                }
                float3 _17868;
                float3 _17869;
                float3 _17870;
                if (_9889 > 0.0)
                {
                    float3 _9927 = float3(_9889);
                    bool _13772;
                    if (_3740)
                    {
                        _13772 = (_1016._m7 & 120) == 0;
                    }
                    else
                    {
                        _13772 = _3740;
                    }
                    float3 _13775 = fast::normalize(_3801._m1);
                    float3 _17856;
                    _17856 = float3(0.0);
                    float3 _19416;
                    for (int _17855 = 0; _17855 < _343._m27; _17856 = _19416, _17855++)
                    {
                        float _13788 = dot(_343._m29[_17855]._m0.xyz, _13775);
                        float _17945;
                        if (_13772)
                        {
                            _17945 = fast::max(0.0, _13788);
                        }
                        else
                        {
                            _17945 = abs(_13788);
                        }
                        if (_17945 <= 0.0)
                        {
                            _19416 = _17856;
                            continue;
                        }
                        float _17947;
                        if (_343._m29[_17855]._m5 > 0.0)
                        {
                            _17947 = mix(1.0, _1632.sample(_1632Smplr, (((_3801._m0.xy + (_343._m41.xy * (_343._m41.z - _3801._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17855]._m5 * fast::clamp(1.0 - ((_3801._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17947 = 1.0;
                        }
                        float _17960;
                        if (_17947 > 0.0)
                        {
                            float _17950;
                            do
                            {
                                int _13904 = _343._m29[_17855]._m3 - 1;
                                if (_13904 < 0)
                                {
                                    _17950 = 1.0;
                                    break;
                                }
                                float4 _13985 = _343._m29[_17855]._m7[_13904] * float4(_3801._m0 + (_13775 * _343._m29[_17855]._m2[_13904 / 4][spvSMod(_13904, 4)]), 1.0);
                                float _13988 = _13985.x * 0.5;
                                float _13989 = _13988 + 0.5;
                                float _13992 = _13985.y * 0.5;
                                float _13993 = 0.5 - _13992;
                                float _13995 = _13985.z;
                                float _14013 = fast::min(fast::min(_13989, _13993), fast::min(0.5 - _13988, _13992 + 0.5)) - ((float2(1.0) / float2(int3(_1748.get_width(), _1748.get_height(), _1748.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14013, 0.0) || _14013 < 0.0))
                                {
                                    _17950 = 1.0;
                                    break;
                                }
                                float4 _13940 = float4(_13989, _13993, float(_343._m29[_17855]._m4 + _13904), _13995);
                                float _13942 = _1748.sample_compare(_1748Smplr, _13940.xy, uint(rint(_13940.z)), _13995);
                                float _17949;
                                if (_343._m29[_17855]._m6 > 0.0)
                                {
                                    _17949 = mix(1.0, _13942, fast::clamp(_14013 / _343._m29[_17855]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17949 = _13942;
                                }
                                _17950 = _17949;
                                break;
                            } while(false);
                            _17960 = _17947 * _17950;
                        }
                        else
                        {
                            _17960 = _17947;
                        }
                        float3 _14035 = (_343._m29[_17855]._m1.xyz * _343._m29[_17855]._m1.w) * _343._m13;
                        _19416 = _17856 + ((powr(fast::max(mix(float3(dot(_14035, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14035, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17945) * _17960);
                    }
                    _17870 = mix(_17853, _3801._m9, _9927);
                    _17869 = mix(_17854, _3801._m10 + _17856, _9927);
                    _17868 = _17859 * (1.0 - _9889);
                }
                else
                {
                    _17870 = _17853;
                    _17869 = _17854;
                    _17868 = _17859;
                }
                float4 _4263 = out.m_3735;
                float3 _14069 = powr(fast::max((powr(fast::max(_4263.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17870 + _17869, float3(_1016._m19))) + (_17868 * _1016._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3735.x = _14069.x;
                out.m_3735.y = _14069.y;
                out.m_3735.z = _14069.z;
            }
            if ((_1016._m14 & 262144) == 262144)
            {
                float4 _4288 = out.m_3735;
                float3 _4290 = _4288.xyz + (_17474.xyz * _1016._m20);
                out.m_3735.x = _4290.x;
                out.m_3735.y = _4290.y;
                out.m_3735.z = _4290.z;
            }
            float4 _4298 = out.m_3735;
            float4 _17943;
            do
            {
                float _14202 = _343._m6.w * _343._m34;
                float3 _14276 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14277 = -_14276;
                float _14229 = _14277.z;
                float _14233 = fast::min(_14229, _3801._m0.z);
                float _14237 = fast::max(_14229, _3801._m0.z);
                float _14240 = _14237 - _14233;
                float _17920;
                if (_14240 > 1.0)
                {
                    _17920 = ((fast::min(_14237, _343._m35) - fast::min(_14233, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14233, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14237, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14240;
                }
                else
                {
                    _17920 = exp((-fast::max((0.5 * (_14233 + _14237)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14216 = _14202 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3811 * mix(_17920, 1.0, _343._m36));
                float _17925;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17925 = 0.0;
                        break;
                    }
                    float _17921;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17921 = 0.0;
                            break;
                        }
                        _17921 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14277, _3801._m0));
                        break;
                    } while(false);
                    float _17924;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17924 = 0.0;
                            break;
                        }
                        float _17923;
                        _17923 = 0.0;
                        for (int _17922 = 0; _17922 < 16; )
                        {
                            float2 _14444 = mix(_14277.xy, _3801._m0.xy, float2((float(_17922) + 0.5) * 0.0625));
                            float2 _14455 = fast::min(_14444 - _343._m8.xy, _343._m8.zw - _14444);
                            _17923 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14455.x, _14455.y)));
                            _17922++;
                            continue;
                        }
                        _17924 = 1.0 - exp(-(((_17923 * 0.375) * distance(_14277.xy, _3801._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17925 = _343._m6.w * fast::max(_17921, _17924);
                    break;
                } while(false);
                float _17932;
                if ((_1016._m14 & 16777216) == 16777216)
                {
                    _17932 = 1.0 - smoothstep(_1016._m24, _1016._m25, _3811);
                }
                else
                {
                    _17932 = 1.0;
                }
                if ((_1016._m14 & 67108864) == 67108864)
                {
                    float3 _14111 = mix(_4298.xyz, _343._m6.xyz, float3(_14216));
                    float4 _17346;
                    _17346.x = _14111.x;
                    _17346.y = _14111.y;
                    _17346.z = _14111.z;
                    float3 _14495 = fast::normalize(_3801._m0 + _14276);
                    float4 _14529 = _915.sample(_915Smplr, float3(-_14495.x, _14495.yz));
                    float _14552 = fast::max(dot(_14495, _343._m31.xyz), 0.0);
                    float _14556 = 1.0 - abs(_14495.z);
                    float _17938;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17938 = 0.0;
                            break;
                        }
                        float3 _14611 = fast::normalize(_14495);
                        float _14613 = _14611.z;
                        float _17937;
                        if (_14613 > 0.0)
                        {
                            _17937 = fast::clamp((fast::max(_343._m35 - _14229, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14229, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14613 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17937 = 1.0;
                        }
                        _17938 = (_14202 * (1.0 - smoothstep(0.0, _343._m7.z, _14613))) * mix(_17937, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17943 = float4(mix(_17346.xyz, mix((_14529.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14552 * _14552) * _14552) * _14552) * _14556) * _14556) + (0.5 * powr(_14552, 64.0)))), _343._m6.xyz, float3(fast::max(_17938, _343._m6.w * _343._m30.w))), float3(_17925)), _4298.w * _17932);
                    break;
                }
                float4 _17944;
                if (_1016._m26 < 0.0)
                {
                    if (_17932 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14152 = mix(_4298.xyz, _343._m6.xyz, float3(_14216));
                    float4 _17368 = _4298;
                    _17368.x = _14152.x;
                    _17368.y = _14152.y;
                    _17368.z = _14152.z;
                    float3 _14696 = fast::normalize(_3801._m0 + _14276);
                    float4 _14730 = _915.sample(_915Smplr, float3(-_14696.x, _14696.yz));
                    float _14753 = fast::max(dot(_14696, _343._m31.xyz), 0.0);
                    float _14757 = 1.0 - abs(_14696.z);
                    float _17934;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17934 = 0.0;
                            break;
                        }
                        float3 _14812 = fast::normalize(_14696);
                        float _14814 = _14812.z;
                        float _17933;
                        if (_14814 > 0.0)
                        {
                            _17933 = fast::clamp((fast::max(_343._m35 - _14229, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14229, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14814 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17933 = 1.0;
                        }
                        _17934 = (_14202 * (1.0 - smoothstep(0.0, _343._m7.z, _14814))) * mix(_17933, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14165 = mix(_17368.xyz, mix((_14730.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14753 * _14753) * _14753) * _14753) * _14757) * _14757) + (0.5 * powr(_14753, 64.0)))), _343._m6.xyz, float3(fast::max(_17934, _343._m6.w * _343._m30.w))), float3(_17925));
                    float4 _17381 = _17368;
                    _17381.x = _14165.x;
                    _17381.y = _14165.y;
                    _17381.z = _14165.z;
                    _17944 = _17381;
                }
                else
                {
                    _17944 = mix(float4(_1016._m26, _1016._m26, _1016._m26, _1016._m27), _4298, float4(((1.0 - _14216) * (1.0 - _17925)) * _17932));
                }
                _17943 = _17944;
                break;
            } while(false);
            out.m_3735 = _17943;
        }
        if (_343._m26 == 1)
        {
            float3 _18777;
            do
            {
                int3 _14941 = clamp(int3(floor(((_3801._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14968 = (((((_14941.z * int(_343._m5._m3.y)) + _14941.y) * int(_343._m5._m3.x)) + _14941.x) * 2) + 1;
                if (_1366._m0[_14968] < 3)
                {
                    _18777 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1366._m0[_14968] < 6)
                    {
                        _18777 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1366._m0[_14968] < 9)
                        {
                            _18777 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18777 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3735.x = _18777.x;
            out.m_3735.y = _18777.y;
            out.m_3735.z = _18777.z;
        }
        break;
    } while(false);
    return out;
}


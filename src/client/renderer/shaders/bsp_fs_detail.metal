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

struct _301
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

struct _377
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _382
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

struct _384
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _377 _m5;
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
    _382 _m29[2];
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

struct _1105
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

struct _1429
{
    int _m0[1];
};

struct _1446
{
    int _m0[1];
};

struct _4342
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4344
{
    int _m0;
    _4342 _m1[1];
};

struct _4374
{
    int _m0;
    _4342 _m1[1];
};

struct _4381
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _37386 = {};
constant float3 _37390 = {};
constant float4 _37400 = {};
constant float4 _40460 = {};

constant spvUnsafeArray<float2, 16> _3695 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5234 [[color(0)]];
    float m_5380 [[color(1)]];
};

struct main0_in
{
    float3 m_5202_m0 [[user(locn0)]];
    float3 m_5202_m1 [[user(locn1)]];
    float3 m_5202_m2 [[user(locn2)]];
    float3 m_5202_m3 [[user(locn3)]];
    float3 m_5202_m4 [[user(locn4)]];
    float3 m_5202_m5 [[user(locn5)]];
    float2 m_5202_m6 [[user(locn6)]];
    float3 m_5202_m7 [[user(locn7)]];
    float4 m_5202_m8 [[user(locn8)]];
    float3 m_5202_m9 [[user(locn9)]];
    float3 m_5202_m10 [[user(locn10)]];
    float m_5202_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _384& _386 [[buffer(0)]], constant _4381& _4383 [[buffer(1)]], constant _1105& _1107 [[buffer(2)]], const device _4344& _4346 [[buffer(3)]], const device _4374& _4376 [[buffer(4)]], const device _1429& _1431 [[buffer(5)]], const device _1446& _1448 [[buffer(6)]], texture2d_array<float> _1083 [[texture(0)]], depth2d<float> _3430 [[texture(1)]], depth2d<float> _3441 [[texture(2)]], depth2d<float> _3452 [[texture(3)]], depth2d<float> _3463 [[texture(4)]], depth2d<float> _3474 [[texture(5)]], depth2d<float> _3481 [[texture(6)]], texture3d<float> _1505 [[texture(7)]], texture3d<float> _1520 [[texture(8)]], texturecube<float> _978 [[texture(9)]], texture2d<float> _1241 [[texture(10)]], texture2d<float> _1245 [[texture(11)]], texture2d<float> _5199 [[texture(12)]], texture2d_array<float> _5436 [[texture(13)]], depth2d_array<float> _2990 [[texture(14)]], texture2d<float> _2874 [[texture(15)]], sampler _1083Smplr [[sampler(0)]], sampler _3430Smplr [[sampler(1)]], sampler _3441Smplr [[sampler(2)]], sampler _3452Smplr [[sampler(3)]], sampler _3463Smplr [[sampler(4)]], sampler _3474Smplr [[sampler(5)]], sampler _3481Smplr [[sampler(6)]], sampler _1505Smplr [[sampler(7)]], sampler _1520Smplr [[sampler(8)]], sampler _978Smplr [[sampler(9)]], sampler _1241Smplr [[sampler(10)]], sampler _1245Smplr [[sampler(11)]], sampler _5199Smplr [[sampler(12)]], sampler _5436Smplr [[sampler(13)]], sampler _2990Smplr [[sampler(14)]], sampler _2874Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _301 _5202 = {};
    _5202._m0 = in.m_5202_m0;
    _5202._m1 = in.m_5202_m1;
    _5202._m2 = in.m_5202_m2;
    _5202._m3 = in.m_5202_m3;
    _5202._m4 = in.m_5202_m4;
    _5202._m5 = in.m_5202_m5;
    _5202._m6 = in.m_5202_m6;
    _5202._m7 = in.m_5202_m7;
    _5202._m8 = in.m_5202_m8;
    _5202._m9 = in.m_5202_m9;
    _5202._m10 = in.m_5202_m10;
    _5202._m11 = in.m_5202_m11;
    do
    {
        out.m_5380 = gl_FragCoord.z;
        if (_386._m25 != 0)
        {
            out.m_5234 = float4(1.0);
            break;
        }
        bool _5394 = _1107._m13 == 0;
        bool _5402;
        if (_5394)
        {
            _5402 = (_1107._m7 & 24576) != 0;
        }
        else
        {
            _5402 = _5394;
        }
        bool _5409;
        if (_5402)
        {
            _5409 = (_1107._m7 & 112) == 0;
        }
        else
        {
            _5409 = _5402;
        }
        bool _5415;
        if (_5409)
        {
            _5415 = _4383._m2 >= 0;
        }
        else
        {
            _5415 = _5409;
        }
        if (_5415)
        {
            float2 _5426 = gl_FragCoord.xy / float2(_386._m0.zw);
            float2 _39639;
            if (_4383._m3 != 0)
            {
                float2 _33623 = _5426;
                _33623.x = 1.0 - _5426.x;
                _39639 = _33623;
            }
            else
            {
                _39639 = _5426;
            }
            float3 _5444 = float3(_39639, float(_4383._m2));
            out.m_5234 = float4(_5436.sample(_5436Smplr, _5444.xy, uint(rint(_5444.z))).xyz, 1.0);
            break;
        }
        float _6042;
        float3 _5455 = fast::normalize(-_5202._m2);
        float _5459 = length(_5202._m2);
        float2 _5464;
        _5464.x = _1083.calculate_clamped_lod(_1083Smplr, _5202._m6);
        _5464.y = _1083.calculate_unclamped_lod(_1083Smplr, _5202._m6);
        float2 _37438;
        do
        {
            _6042 = _1107._m11;
            if (_6042 == 0.0)
            {
                _37438 = _5202._m6;
                break;
            }
            float _6241 = 1.0 - fast::clamp((_5459 - _386._m17) * 0.001953125, 0.0, 1.0);
            if (_6241 <= 0.0)
            {
                _37438 = _5202._m6;
                break;
            }
            float3 _6074 = fast::normalize(_5455 * float3x3(_5202._m4, _5202._m5, _5202._m3));
            float2 _6087 = ((_6074.xy / float2(fast::max(_6074.z, 0.100000001490116119384765625))) * _6042) * _6042;
            float _6093 = length(_6087) / exp2(_5464.y);
            float _6097 = fast::clamp((_6093 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6241;
            if (_6097 <= 0.0)
            {
                _37438 = _5202._m6;
                break;
            }
            float _6117 = fast::clamp(ceil(((_6093 * _6097) * 2.0) * _386._m20), 1.0, 64.0 * _386._m20);
            float2 _6127 = (_6087 * _6097) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy));
            float2 _6130 = _6127 / float2(_6117);
            float _6132 = 1.0 / _6117;
            float2 _6142 = _5202._m6 + (_6127 * (1.0 - _1107._m12));
            float3 _6266 = float3(_6142, 1.0);
            float _6259 = 1.0 - _1083.sample(_1083Smplr, _6266.xy, uint(rint(_6266.z)), level(_5464.y)).w;
            float _37424;
            float _37425;
            float _37428;
            float _37430;
            float2 _37434;
            float2 _37436;
            float2 _37436_copy;
            _37436 = _6142;
            _37434 = _6142;
            _37430 = 0.0;
            _37428 = _6259;
            _37425 = _6259;
            _37424 = 0.0;
            for (int _37423 = 0; (_37423 < int(_6117)) && (_37424 < _37425); )
            {
                float2 _6166 = _37436 - _6130;
                float3 _6284 = float3(_6166, 1.0);
                _37436_copy = _37436;
                _37436 = _6166;
                _37434 = _37436_copy;
                _37430 = _37424;
                _37428 = _37425;
                _37425 = 1.0 - _1083.sample(_1083Smplr, _6284.xy, uint(rint(_6284.z)), level(_5464.y)).w;
                _37424 += _6132;
                _37423++;
                continue;
            }
            float _37427;
            float _37429;
            float _37431;
            float _37432;
            float2 _37433;
            float2 _37435;
            _37435 = _37436;
            _37433 = _37434;
            _37432 = _37424;
            _37431 = _37425;
            _37429 = _37430;
            _37427 = _37428;
            for (int _37426 = 0; _37426 < _386._m22; )
            {
                float2 _6187 = _37433 + _37435;
                float2 _6188 = _6187 * 0.5;
                float _6191 = _37429 + _37432;
                float _6192 = _6191 * 0.5;
                float3 _6302 = float3(_6188, 1.0);
                float _6295 = 1.0 - _1083.sample(_1083Smplr, _6302.xy, uint(rint(_6302.z)), level(_5464.y)).w;
                bool _6199 = _6192 < _6295;
                bool2 _40462 = bool2(_6199);
                _37435 = select(_6188, _37435, _40462);
                _37433 = select(_37433, _6188, _40462);
                _37432 = _6199 ? _37432 : _6192;
                _37431 = _6199 ? _37431 : _6295;
                _37429 = _6199 ? _6192 : _37429;
                _37427 = _6199 ? _6295 : _37427;
                _37426++;
                continue;
            }
            float _6215 = _37427 - _37429;
            _37438 = mix(_37433, _37435, float2(fast::clamp(_6215 / fast::max(_6215 - (_37431 - _37432), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5394)
        {
            float3 _6312 = float3(_37438, 0.0);
            float4 _6313 = _1083.sample(_1083Smplr, _6312.xy, uint(rint(_6312.z)));
            float4 _38704;
            if (_386._m26 == 2)
            {
                float3 _38702;
                do
                {
                    int3 _6373 = clamp(int3(floor(((_5202._m0 - _386._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_386._m5._m3.xyz) - int3(1));
                    int _6400 = (((((_6373.z * int(_386._m5._m3.y)) + _6373.y) * int(_386._m5._m3.x)) + _6373.x) * 2) + 1;
                    if (_1431._m0[_6400] < 3)
                    {
                        _38702 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1431._m0[_6400] < 6)
                        {
                            _38702 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1431._m0[_6400] < 9)
                            {
                                _38702 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38702 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6322 = _38702 * (0.5 + dot(_6313.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33629 = _6313;
                _33629.x = _6322.x;
                _33629.y = _6322.y;
                _33629.z = _6322.z;
                _38704 = _33629;
            }
            else
            {
                _38704 = _6313;
            }
            out.m_5234 = _38704;
            out.m_5234 *= _5202._m8;
            float _6419 = _5459 - _386._m17;
            float _6421 = fast::clamp(_6419 * 0.0078125, 0.0, 1.0);
            float3 _38807;
            float3 _38808;
            float3 _38813;
            float4 _38828;
            float3 _38832;
            if (_6421 < 1.0)
            {
                float4 _38735;
                float3 _38736;
                if ((_1107._m13 & 131072) == 131072)
                {
                    float _6498 = powr(1.0 + _1107._m10, 4.0);
                    _38736 = fast::normalize(_5202._m3);
                    _38735 = float4(_38704.xyz * powr(8.0 / (_6498 + 2.0), 0.4545454680919647216796875), _6498);
                }
                else
                {
                    float3 _6560 = float3(_37438, 1.0);
                    float3 _6571 = float3(_1107._m9, _1107._m9, 1.0);
                    float3 _6598 = float3(_37438, 2.0);
                    float4 _6599 = _1083.sample(_1083Smplr, _6598.xy, uint(rint(_6598.z)));
                    float2 _6608;
                    _6608.x = _1083.calculate_clamped_lod(_1083Smplr, _37438);
                    _6608.y = _1083.calculate_unclamped_lod(_1083Smplr, _37438);
                    float3 _6619 = (_1083.sample(_1083Smplr, _6560.xy, uint(rint(_6560.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _6631 = (_1083.sample(_1083Smplr, _6560.xy, uint(rint(_6560.z)), level(fast::max(1.0, _6608.x))).xyz * 2.0) - float3(1.0);
                    float _6669 = length(_6619);
                    float _6675 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _6608.x, 0.0, 1.0);
                    float _6692 = length(_6631);
                    float _6648 = powr(1.0 + (_1107._m10 * _6599.w), 4.0);
                    _38736 = fast::normalize(float3x3(_5202._m4, _5202._m5, _5202._m3) * (((_1083.sample(_1083Smplr, _6560.xy, uint(rint(_6560.z))).xyz * 2.0) - float3(1.0)) * _6571));
                    _38735 = float4(_6599.xyz, _6648 * fast::min(1.0 / (1.0 + (_6648 * ((1.0 / fast::clamp(length((_6619 * (fast::min(_6669 + _6675, fast::max(_6669, 1.0)) / _6669)) * _6571), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6648 * ((1.0 / fast::clamp(length((_6631 * (fast::min(_6692 + _6675, fast::max(_6692, 1.0)) / _6692)) * _6571), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6750 = powr(fast::max(_38735.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _6547 = _6750.x;
                float4 _33636 = _38735;
                _33636.x = _6547;
                float _6549 = _6750.y;
                _33636.y = _6549;
                float _6551 = _6750.z;
                _33636.z = _6551;
                float _6758 = fract(sin(dot(_5202._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6433 = sin(_6758);
                float _6435 = cos(_6758);
                float3 _6873 = fast::normalize(_5202._m1);
                float _6894 = 0.5 * _6873.z;
                float4 _6932 = _1520.sample(_1520Smplr, _5202._m7);
                float4 _6939 = _1520.sample(_1520Smplr, _5202._m7);
                float _6904 = fast::max(0.25, _6932.y) * (1.0 - (_6939.x * _386._m16));
                float3 _38738;
                _38738 = float3(0.0);
                for (int _38737 = 0; _38737 < _386._m27; )
                {
                    float3 _6992 = (_386._m29[_38737]._m1.xyz * _386._m29[_38737]._m1.w) * _386._m13;
                    _38738 += (powr(fast::max(mix(float3(dot(_6992, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6992, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_386._m29[_38737]._m0.z, 0.0));
                    _38737++;
                    continue;
                }
                float3 _6927 = (powr(fast::max((powr(float3(2.0) + _978.sample(_978Smplr, _6873, level(6.0)).xyz, float3(2.0)) * float3(_386._m12)) * _6904, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6894)) + (((_38738 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6904), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6894));
                float3 _38750;
                float3 _38753;
                if (_386._m23 == 0)
                {
                    int3 _7033 = clamp(int3(floor(((_5202._m0 - _386._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_386._m5._m3.xyz) - int3(1));
                    int _7054 = ((((_7033.z * int(_386._m5._m3.y)) + _7033.y) * int(_386._m5._m3.x)) + _7033.x) * 2;
                    int _7060 = _7054 + 1;
                    float3 _38751;
                    float3 _38754;
                    _38754 = float3(0.0);
                    _38751 = float3(0.0);
                    float3 _39607;
                    float3 _39608;
                    for (int _38739 = 0; _38739 < _1431._m0[_7060]; _38754 = _39608, _38751 = _39607, _38739++)
                    {
                        int _6803 = _1431._m0[_7054] + _38739;
                        do
                        {
                            float3 _7100 = _4346._m1[_1448._m0[_6803]]._m0.xyz - _5202._m0;
                            float _7109 = fast::clamp(1.0 - (length(_7100) / _4346._m1[_1448._m0[_6803]]._m0.w), 0.0, 1.0);
                            if (_7109 <= 0.0)
                            {
                                _39608 = _38754;
                                _39607 = _38751;
                                break;
                            }
                            float3 _7123 = fast::normalize(_386._m2 * float4(_7100, 0.0)).xyz;
                            bool _7134 = _1107._m13 != 0;
                            float _7138 = dot(_7123, _38736);
                            float _39423;
                            if ((((_1107._m7 & 112) != int(0u)) || ((_1107._m7 & 8) != int(0u))) || _7134)
                            {
                                _39423 = abs(_7138);
                            }
                            else
                            {
                                _39423 = fast::max(0.0, _7138);
                            }
                            if ((_7109 * _39423) <= 0.0)
                            {
                                _39608 = _38754;
                                _39607 = _38751;
                                break;
                            }
                            float3 _7230 = (_4346._m1[_1448._m0[_6803]]._m1.xyz * _4346._m1[_1448._m0[_6803]]._m1.w) * _386._m13;
                            float3 _7243 = powr(fast::max(mix(float3(dot(_7230, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7230, float3(_386._m14)) * _7109, float3(0.0)), float3(2.2000000476837158203125));
                            float _39481;
                            do
                            {
                                if (_4346._m1[_1448._m0[_6803]]._m2.x < 0.0)
                                {
                                    _39481 = 1.0;
                                    break;
                                }
                                float2 _7306 = float2(int2(_3430.get_width(), _3430.get_height()));
                                float2 _7313 = _4346._m1[_1448._m0[_6803]]._m2 / _7306;
                                float3 _7323 = _5202._m0 - _4346._m1[_1448._m0[_6803]]._m0.xyz;
                                float _7335 = ((_4346._m1[_1448._m0[_6803]]._m0.w * 3.0) * (length(_7323) / _4346._m1[_1448._m0[_6803]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7357 = (_5202._m0 + ((_5202._m1 * _7335) * (1.0 - fast::max(dot(_5202._m1, fast::normalize(-_7323)), 0.0)))) - _4346._m1[_1448._m0[_6803]]._m0.xyz;
                                float _7363 = length(_7357) / _4346._m1[_1448._m0[_6803]]._m0.w;
                                float3 _7494 = abs(_7357);
                                float _7496 = _7494.x;
                                float _7498 = _7494.y;
                                bool _7499 = _7496 >= _7498;
                                bool _7507;
                                if (_7499)
                                {
                                    _7507 = _7496 >= _7494.z;
                                }
                                else
                                {
                                    _7507 = _7499;
                                }
                                int _39426;
                                if (_7507)
                                {
                                    _39426 = (_7357.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7533 = _7498 >= _7496;
                                    bool _7541;
                                    if (_7533)
                                    {
                                        _7541 = _7498 >= _7494.z;
                                    }
                                    else
                                    {
                                        _7541 = _7533;
                                    }
                                    int _39428;
                                    if (_7541)
                                    {
                                        _39428 = (_7357.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39428 = (_7357.z > 0.0) ? 4 : 5;
                                    }
                                    _39426 = _39428;
                                }
                                float3 _39431;
                                float3 _39436;
                                if (_39426 == 0)
                                {
                                    _39436 = float3(0.0, -1.0, 0.0);
                                    _39431 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39432;
                                    float3 _39437;
                                    if (_39426 == 1)
                                    {
                                        _39437 = float3(0.0, -1.0, 0.0);
                                        _39432 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39433;
                                        float3 _39438;
                                        if (_39426 == 2)
                                        {
                                            _39438 = float3(0.0, 0.0, 1.0);
                                            _39433 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7605 = _39426 == 3;
                                            float3 _39434;
                                            if (_7605)
                                            {
                                                _39434 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39434 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39426 == 4));
                                            }
                                            _39438 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7605));
                                            _39433 = _39434;
                                        }
                                        _39437 = _39438;
                                        _39432 = _39433;
                                    }
                                    _39436 = _39437;
                                    _39431 = _39432;
                                }
                                float2 _7375 = float2(0.5) / _7306;
                                float2 _7378 = _7313 + _7375;
                                float2 _7384 = (_7313 + float2(0.03125)) - _7375;
                                float _7391 = _7109 * fast::clamp(1.0 - (_5459 * 0.00048828125), 0.0, 1.0);
                                int _39441;
                                if (_7391 > 0.300000011920928955078125)
                                {
                                    _39441 = 1;
                                }
                                else
                                {
                                    _39441 = (_7391 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7404 = max(1, (_386._m18 / _39441));
                                float _39443;
                                _39443 = 0.0;
                                float _7478;
                                for (int _39442 = 0; _39442 < _7404; _39443 = _7478, _39442++)
                                {
                                    float3 _7450 = _7357 + (((_39431 * ((_6435 * _3695[_39442].x) - (_6433 * _3695[_39442].y))) - (_39436 * ((_6433 * _3695[_39442].x) + (_6435 * _3695[_39442].y)))) * _7335);
                                    float3 _7622 = abs(_7450);
                                    float _7624 = _7622.x;
                                    float _7626 = _7622.y;
                                    bool _7627 = _7624 >= _7626;
                                    bool _7635;
                                    if (_7627)
                                    {
                                        _7635 = _7624 >= _7622.z;
                                    }
                                    else
                                    {
                                        _7635 = _7627;
                                    }
                                    float _39444;
                                    float _39449;
                                    float _39454;
                                    int _39459;
                                    if (_7635)
                                    {
                                        bool _7641 = _7450.x > 0.0;
                                        float _39445;
                                        if (_7641)
                                        {
                                            _39445 = -_7450.z;
                                        }
                                        else
                                        {
                                            _39445 = _7450.z;
                                        }
                                        _39459 = _7641 ? 0 : 1;
                                        _39454 = _7624;
                                        _39449 = -_7450.y;
                                        _39444 = _39445;
                                    }
                                    else
                                    {
                                        bool _7661 = _7626 >= _7624;
                                        bool _7669;
                                        if (_7661)
                                        {
                                            _7669 = _7626 >= _7622.z;
                                        }
                                        else
                                        {
                                            _7669 = _7661;
                                        }
                                        float _39446;
                                        float _39451;
                                        float _39456;
                                        int _39461;
                                        if (_7669)
                                        {
                                            bool _7675 = _7450.y > 0.0;
                                            float _39452;
                                            if (_7675)
                                            {
                                                _39452 = _7450.z;
                                            }
                                            else
                                            {
                                                _39452 = -_7450.z;
                                            }
                                            _39461 = _7675 ? 2 : 3;
                                            _39456 = _7626;
                                            _39451 = _39452;
                                            _39446 = _7450.x;
                                        }
                                        else
                                        {
                                            bool _7693 = _7450.z > 0.0;
                                            float _39448;
                                            if (_7693)
                                            {
                                                _39448 = _7450.x;
                                            }
                                            else
                                            {
                                                _39448 = -_7450.x;
                                            }
                                            _39461 = _7693 ? 4 : 5;
                                            _39456 = _7622.z;
                                            _39451 = -_7450.y;
                                            _39446 = _39448;
                                        }
                                        _39459 = _39461;
                                        _39454 = _39456;
                                        _39449 = _39451;
                                        _39444 = _39446;
                                    }
                                    float2 _7718 = (float2(_39444, _39449) / float2(2.0 * _39454)) + float2(0.5);
                                    _7718.y = 1.0 - _7718.y;
                                    float3 _7474 = float3(fast::clamp(_7313 + (_7718 * float2(0.03125)), _7378, _7384), _7363);
                                    float _39464;
                                    do
                                    {
                                        if (_39459 == 0)
                                        {
                                            _39464 = _3430.sample_compare(_3430Smplr, _7474.xy, _7363);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39459 == 1)
                                            {
                                                _39464 = _3441.sample_compare(_3441Smplr, _7474.xy, _7363);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39459 == 2)
                                                {
                                                    _39464 = _3452.sample_compare(_3452Smplr, _7474.xy, _7363);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39459 == 3)
                                                    {
                                                        _39464 = _3463.sample_compare(_3463Smplr, _7474.xy, _7363);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39459 == 4)
                                                        {
                                                            _39464 = _3474.sample_compare(_3474Smplr, _7474.xy, _7363);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39464 = _3481.sample_compare(_3481Smplr, _7474.xy, _7363);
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
                                    _7478 = _39443 + _39464;
                                }
                                _39481 = _39443 / float(_7404);
                                break;
                            } while(false);
                            if (_39481 <= 0.0)
                            {
                                _39608 = _38754;
                                _39607 = _38751;
                                break;
                            }
                            bool _7171 = !_7134;
                            bool _7177;
                            if (_7171)
                            {
                                _7177 = _386._m19 != 0;
                            }
                            else
                            {
                                _7177 = _7171;
                            }
                            float _39594;
                            if (_7177)
                            {
                                float _39561;
                                do
                                {
                                    float3 _7812 = fast::normalize(float3(dot(_7123, _5202._m4), dot(_7123, _5202._m5), dot(_7123, _5202._m3)));
                                    float2 _7825 = ((_7812.xy / float2(fast::max(_7812.z, 0.100000001490116119384765625))) * _6042) * _6042;
                                    float _7831 = length(_7825) / exp2(_5464.y);
                                    float _7933 = fast::clamp((_7831 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7933 <= 0.0)
                                    {
                                        _39561 = 1.0;
                                        break;
                                    }
                                    float3 _7940 = float3(_37438, 1.0);
                                    float4 _7942 = _1083.sample(_1083Smplr, _7940.xy, uint(rint(_7940.z)), level(_5464.y));
                                    float _7943 = _7942.w;
                                    float _7844 = 1.0 - _7943;
                                    float _7847 = _7933 * _7844;
                                    float _7864 = fast::clamp(ceil(((_7831 * _7847) * 2.0) * _386._m21), 1.0, 16.0 * _386._m21);
                                    float3 _7881 = float3((_7825 * _7847) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy)), _7844) / float3(_7864);
                                    float _39556;
                                    float3 _39559;
                                    _39559 = float3(_37438, _7943);
                                    _39556 = 0.0;
                                    int _39555 = 0;
                                    for (;;)
                                    {
                                        bool _7893 = _39555 < int(_7864);
                                        bool _7899;
                                        if (_7893)
                                        {
                                            _7899 = (_39556 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7899 = _7893;
                                        }
                                        if (_7899)
                                        {
                                            float3 _7903 = _39559 + _7881;
                                            float3 _7950 = float3(_7903.xy, 1.0);
                                            _39559 = _7903;
                                            _39556 = fast::max(_39556, _1083.sample(_1083Smplr, _7950.xy, uint(rint(_7950.z)), level(_5464.y)).w - _7903.z);
                                            _39555++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39561 = fast::clamp(1.0 - (_39556 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7184 = _39481 * _39561;
                                if (_7184 <= 0.0)
                                {
                                    _39608 = _38754;
                                    _39607 = _38751;
                                    break;
                                }
                                _39594 = _7184;
                            }
                            else
                            {
                                _39594 = _39481;
                            }
                            float _7972 = fast::max(0.0, _7138);
                            float3 _7977 = fast::normalize(_7123 + _5455);
                            float _7990 = fast::max(0.0, dot(_5455, _38736));
                            float _7992 = _38735.w + 2.0;
                            float _7993 = 2.0 / _7992;
                            float _7999 = 1.0 - _7993;
                            float _8052 = 1.0 - fast::clamp(fast::max(0.0, dot(_7977, _5455)), 0.0, 1.0);
                            float _8055 = _8052 * _8052;
                            _39608 = _38754 + ((_7243 * _39423) * _39594);
                            _39607 = _38751 + (((_7243 * _39594) * (_33636.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6547, fast::max(_6549, _6551)), 0.0, 1.0)) - _33636.xyz) * ((_8055 * _8055) * _8052)))) * ((((_7992 * 0.5) * powr(fast::max(0.0, dot(_7977, _38736)), _38735.w)) * (0.5 / fast::max((_7990 * sqrt(((_7972 * _7972) * _7999) + _7993)) + (_7972 * sqrt(((_7990 * _7990) * _7999) + _7993)), 9.9999997473787516355514526367188e-05))) * _7972));
                            break;
                        } while(false);
                    }
                    _38753 = _38754;
                    _38750 = _38751;
                }
                else
                {
                    _38753 = float3(0.0);
                    _38750 = float3(0.0);
                }
                float3 _38749;
                float3 _38752;
                _38752 = _38753;
                _38749 = _38750;
                spvUnsafeArray<uint4, 4> _6771;
                float3 _39828;
                float3 _39829;
                for (int _38740 = 0; _38740 < _4376._m0; _38752 = _39829, _38749 = _39828, _38740++)
                {
                    _6771[0] = _4383._m1[0u];
                    _6771[1] = _4383._m1[1u];
                    _6771[2] = _4383._m1[2u];
                    _6771[3] = _4383._m1[3u];
                    if ((_6771[_38740 >> 7][(_38740 >> 5) & 3] & (1u << uint(_38740 & 31))) != 0u)
                    {
                        float3 _39390;
                        float3 _39391;
                        do
                        {
                            float3 _8124 = _4376._m1[_38740]._m0.xyz - _5202._m0;
                            float _8133 = fast::clamp(1.0 - (length(_8124) / _4376._m1[_38740]._m0.w), 0.0, 1.0);
                            if (_8133 <= 0.0)
                            {
                                _39391 = _38752;
                                _39390 = _38749;
                                break;
                            }
                            float3 _8147 = fast::normalize(_386._m2 * float4(_8124, 0.0)).xyz;
                            bool _8158 = _1107._m13 != 0;
                            float _8162 = dot(_8147, _38736);
                            float _39206;
                            if ((((_1107._m7 & 112) != int(0u)) || ((_1107._m7 & 8) != int(0u))) || _8158)
                            {
                                _39206 = abs(_8162);
                            }
                            else
                            {
                                _39206 = fast::max(0.0, _8162);
                            }
                            if ((_8133 * _39206) <= 0.0)
                            {
                                _39391 = _38752;
                                _39390 = _38749;
                                break;
                            }
                            float3 _8254 = (_4376._m1[_38740]._m1.xyz * _4376._m1[_38740]._m1.w) * _386._m13;
                            float3 _8267 = powr(fast::max(mix(float3(dot(_8254, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8254, float3(_386._m14)) * _8133, float3(0.0)), float3(2.2000000476837158203125));
                            float _39264;
                            do
                            {
                                if (_4376._m1[_38740]._m2.x < 0.0)
                                {
                                    _39264 = 1.0;
                                    break;
                                }
                                float2 _8330 = float2(int2(_3430.get_width(), _3430.get_height()));
                                float2 _8337 = _4376._m1[_38740]._m2 / _8330;
                                float3 _8347 = _5202._m0 - _4376._m1[_38740]._m0.xyz;
                                float _8359 = ((_4376._m1[_38740]._m0.w * 3.0) * (length(_8347) / _4376._m1[_38740]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8381 = (_5202._m0 + ((_5202._m1 * _8359) * (1.0 - fast::max(dot(_5202._m1, fast::normalize(-_8347)), 0.0)))) - _4376._m1[_38740]._m0.xyz;
                                float _8387 = length(_8381) / _4376._m1[_38740]._m0.w;
                                float3 _8518 = abs(_8381);
                                float _8520 = _8518.x;
                                float _8522 = _8518.y;
                                bool _8523 = _8520 >= _8522;
                                bool _8531;
                                if (_8523)
                                {
                                    _8531 = _8520 >= _8518.z;
                                }
                                else
                                {
                                    _8531 = _8523;
                                }
                                int _39209;
                                if (_8531)
                                {
                                    _39209 = (_8381.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8557 = _8522 >= _8520;
                                    bool _8565;
                                    if (_8557)
                                    {
                                        _8565 = _8522 >= _8518.z;
                                    }
                                    else
                                    {
                                        _8565 = _8557;
                                    }
                                    int _39211;
                                    if (_8565)
                                    {
                                        _39211 = (_8381.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39211 = (_8381.z > 0.0) ? 4 : 5;
                                    }
                                    _39209 = _39211;
                                }
                                float3 _39214;
                                float3 _39219;
                                if (_39209 == 0)
                                {
                                    _39219 = float3(0.0, -1.0, 0.0);
                                    _39214 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39215;
                                    float3 _39220;
                                    if (_39209 == 1)
                                    {
                                        _39220 = float3(0.0, -1.0, 0.0);
                                        _39215 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39216;
                                        float3 _39221;
                                        if (_39209 == 2)
                                        {
                                            _39221 = float3(0.0, 0.0, 1.0);
                                            _39216 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8629 = _39209 == 3;
                                            float3 _39217;
                                            if (_8629)
                                            {
                                                _39217 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39217 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39209 == 4));
                                            }
                                            _39221 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8629));
                                            _39216 = _39217;
                                        }
                                        _39220 = _39221;
                                        _39215 = _39216;
                                    }
                                    _39219 = _39220;
                                    _39214 = _39215;
                                }
                                float2 _8399 = float2(0.5) / _8330;
                                float2 _8402 = _8337 + _8399;
                                float2 _8408 = (_8337 + float2(0.03125)) - _8399;
                                float _8415 = _8133 * fast::clamp(1.0 - (_5459 * 0.00048828125), 0.0, 1.0);
                                int _39224;
                                if (_8415 > 0.300000011920928955078125)
                                {
                                    _39224 = 1;
                                }
                                else
                                {
                                    _39224 = (_8415 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8428 = max(1, (_386._m18 / _39224));
                                float _39226;
                                _39226 = 0.0;
                                float _8502;
                                for (int _39225 = 0; _39225 < _8428; _39226 = _8502, _39225++)
                                {
                                    float3 _8474 = _8381 + (((_39214 * ((_6435 * _3695[_39225].x) - (_6433 * _3695[_39225].y))) - (_39219 * ((_6433 * _3695[_39225].x) + (_6435 * _3695[_39225].y)))) * _8359);
                                    float3 _8646 = abs(_8474);
                                    float _8648 = _8646.x;
                                    float _8650 = _8646.y;
                                    bool _8651 = _8648 >= _8650;
                                    bool _8659;
                                    if (_8651)
                                    {
                                        _8659 = _8648 >= _8646.z;
                                    }
                                    else
                                    {
                                        _8659 = _8651;
                                    }
                                    float _39227;
                                    float _39232;
                                    float _39237;
                                    int _39242;
                                    if (_8659)
                                    {
                                        bool _8665 = _8474.x > 0.0;
                                        float _39228;
                                        if (_8665)
                                        {
                                            _39228 = -_8474.z;
                                        }
                                        else
                                        {
                                            _39228 = _8474.z;
                                        }
                                        _39242 = _8665 ? 0 : 1;
                                        _39237 = _8648;
                                        _39232 = -_8474.y;
                                        _39227 = _39228;
                                    }
                                    else
                                    {
                                        bool _8685 = _8650 >= _8648;
                                        bool _8693;
                                        if (_8685)
                                        {
                                            _8693 = _8650 >= _8646.z;
                                        }
                                        else
                                        {
                                            _8693 = _8685;
                                        }
                                        float _39229;
                                        float _39234;
                                        float _39239;
                                        int _39244;
                                        if (_8693)
                                        {
                                            bool _8699 = _8474.y > 0.0;
                                            float _39235;
                                            if (_8699)
                                            {
                                                _39235 = _8474.z;
                                            }
                                            else
                                            {
                                                _39235 = -_8474.z;
                                            }
                                            _39244 = _8699 ? 2 : 3;
                                            _39239 = _8650;
                                            _39234 = _39235;
                                            _39229 = _8474.x;
                                        }
                                        else
                                        {
                                            bool _8717 = _8474.z > 0.0;
                                            float _39231;
                                            if (_8717)
                                            {
                                                _39231 = _8474.x;
                                            }
                                            else
                                            {
                                                _39231 = -_8474.x;
                                            }
                                            _39244 = _8717 ? 4 : 5;
                                            _39239 = _8646.z;
                                            _39234 = -_8474.y;
                                            _39229 = _39231;
                                        }
                                        _39242 = _39244;
                                        _39237 = _39239;
                                        _39232 = _39234;
                                        _39227 = _39229;
                                    }
                                    float2 _8742 = (float2(_39227, _39232) / float2(2.0 * _39237)) + float2(0.5);
                                    _8742.y = 1.0 - _8742.y;
                                    float3 _8498 = float3(fast::clamp(_8337 + (_8742 * float2(0.03125)), _8402, _8408), _8387);
                                    float _39247;
                                    do
                                    {
                                        if (_39242 == 0)
                                        {
                                            _39247 = _3430.sample_compare(_3430Smplr, _8498.xy, _8387);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39242 == 1)
                                            {
                                                _39247 = _3441.sample_compare(_3441Smplr, _8498.xy, _8387);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39242 == 2)
                                                {
                                                    _39247 = _3452.sample_compare(_3452Smplr, _8498.xy, _8387);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39242 == 3)
                                                    {
                                                        _39247 = _3463.sample_compare(_3463Smplr, _8498.xy, _8387);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39242 == 4)
                                                        {
                                                            _39247 = _3474.sample_compare(_3474Smplr, _8498.xy, _8387);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39247 = _3481.sample_compare(_3481Smplr, _8498.xy, _8387);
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
                                    _8502 = _39226 + _39247;
                                }
                                _39264 = _39226 / float(_8428);
                                break;
                            } while(false);
                            if (_39264 <= 0.0)
                            {
                                _39391 = _38752;
                                _39390 = _38749;
                                break;
                            }
                            bool _8195 = !_8158;
                            bool _8201;
                            if (_8195)
                            {
                                _8201 = _386._m19 != 0;
                            }
                            else
                            {
                                _8201 = _8195;
                            }
                            float _39377;
                            if (_8201)
                            {
                                float _39344;
                                do
                                {
                                    float3 _8836 = fast::normalize(float3(dot(_8147, _5202._m4), dot(_8147, _5202._m5), dot(_8147, _5202._m3)));
                                    float2 _8849 = ((_8836.xy / float2(fast::max(_8836.z, 0.100000001490116119384765625))) * _6042) * _6042;
                                    float _8855 = length(_8849) / exp2(_5464.y);
                                    float _8957 = fast::clamp((_8855 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8957 <= 0.0)
                                    {
                                        _39344 = 1.0;
                                        break;
                                    }
                                    float3 _8964 = float3(_37438, 1.0);
                                    float4 _8966 = _1083.sample(_1083Smplr, _8964.xy, uint(rint(_8964.z)), level(_5464.y));
                                    float _8967 = _8966.w;
                                    float _8868 = 1.0 - _8967;
                                    float _8871 = _8957 * _8868;
                                    float _8888 = fast::clamp(ceil(((_8855 * _8871) * 2.0) * _386._m21), 1.0, 16.0 * _386._m21);
                                    float3 _8905 = float3((_8849 * _8871) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy)), _8868) / float3(_8888);
                                    float _39339;
                                    float3 _39342;
                                    _39342 = float3(_37438, _8967);
                                    _39339 = 0.0;
                                    int _39338 = 0;
                                    for (;;)
                                    {
                                        bool _8917 = _39338 < int(_8888);
                                        bool _8923;
                                        if (_8917)
                                        {
                                            _8923 = (_39339 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8923 = _8917;
                                        }
                                        if (_8923)
                                        {
                                            float3 _8927 = _39342 + _8905;
                                            float3 _8974 = float3(_8927.xy, 1.0);
                                            _39342 = _8927;
                                            _39339 = fast::max(_39339, _1083.sample(_1083Smplr, _8974.xy, uint(rint(_8974.z)), level(_5464.y)).w - _8927.z);
                                            _39338++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39344 = fast::clamp(1.0 - (_39339 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _8208 = _39264 * _39344;
                                if (_8208 <= 0.0)
                                {
                                    _39391 = _38752;
                                    _39390 = _38749;
                                    break;
                                }
                                _39377 = _8208;
                            }
                            else
                            {
                                _39377 = _39264;
                            }
                            float _8996 = fast::max(0.0, _8162);
                            float3 _9001 = fast::normalize(_8147 + _5455);
                            float _9014 = fast::max(0.0, dot(_5455, _38736));
                            float _9016 = _38735.w + 2.0;
                            float _9017 = 2.0 / _9016;
                            float _9023 = 1.0 - _9017;
                            float _9076 = 1.0 - fast::clamp(fast::max(0.0, dot(_9001, _5455)), 0.0, 1.0);
                            float _9079 = _9076 * _9076;
                            _39391 = _38752 + ((_8267 * _39206) * _39377);
                            _39390 = _38749 + (((_8267 * _39377) * (_33636.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6547, fast::max(_6549, _6551)), 0.0, 1.0)) - _33636.xyz) * ((_9079 * _9079) * _9076)))) * ((((_9016 * 0.5) * powr(fast::max(0.0, dot(_9001, _38736)), _38735.w)) * (0.5 / fast::max((_9014 * sqrt(((_8996 * _8996) * _9023) + _9017)) + (_8996 * sqrt(((_9014 * _9014) * _9023) + _9017)), 9.9999997473787516355514526367188e-05))) * _8996));
                            break;
                        } while(false);
                        _39829 = _39391;
                        _39828 = _39390;
                    }
                    else
                    {
                        _39829 = _38752;
                        _39828 = _38749;
                    }
                }
                float3 _38803;
                do
                {
                    float4 _9195 = _1505.sample(_1505Smplr, _5202._m7);
                    float3 _9203 = ((_9195.xyz * 2.0) - float3(1.0)) * _386._m15;
                    float _9121 = length(_9203);
                    if (_9121 == 0.0)
                    {
                        _38803 = _38752;
                        break;
                    }
                    float _9147 = _9121 * ((dot(_5202._m3, fast::normalize(float3x3(_386._m2[0].xyz, _386._m2[1].xyz, _386._m2[2].xyz) * _9203)) < (-0.25)) ? 0.25 : 1.0);
                    if (_9147 == 0.0)
                    {
                        _38803 = _38752;
                        break;
                    }
                    float3 _9163 = (_5202._m0 * 0.0500000007450580596923828125) + float3(float(_386._m11) * 0.0005000000237487256526947021484375);
                    float3 _9218 = floor(_9163);
                    float3 _9221 = _9163 - _9218;
                    float3 _9229 = (_9221 * _9221) * (float3(3.0) - (_9221 * 2.0));
                    float3 _9303 = fract(_9218 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9312 = _9303 + float3(dot(_9303, _9303.yxz + float3(19.1900005340576171875)));
                    float _9314 = _9312.x;
                    float _9316 = _9312.y;
                    float _9319 = _9312.z;
                    float3 _9346 = fract((_9218 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9355 = _9346 + float3(dot(_9346, _9346.yxz + float3(19.1900005340576171875)));
                    float _9357 = _9355.x;
                    float _9359 = _9355.y;
                    float _9362 = _9355.z;
                    float _9243 = _9229.x;
                    float3 _9389 = fract((_9218 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9398 = _9389 + float3(dot(_9389, _9389.yxz + float3(19.1900005340576171875)));
                    float _9400 = _9398.x;
                    float _9402 = _9398.y;
                    float _9405 = _9398.z;
                    float3 _9432 = fract((_9218 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9441 = _9432 + float3(dot(_9432, _9432.yxz + float3(19.1900005340576171875)));
                    float _9443 = _9441.x;
                    float _9445 = _9441.y;
                    float _9448 = _9441.z;
                    float _9261 = _9229.z;
                    float3 _9475 = fract((_9218 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9484 = _9475 + float3(dot(_9475, _9475.yxz + float3(19.1900005340576171875)));
                    float _9486 = _9484.x;
                    float _9488 = _9484.y;
                    float _9491 = _9484.z;
                    float3 _9518 = fract((_9218 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9527 = _9518 + float3(dot(_9518, _9518.yxz + float3(19.1900005340576171875)));
                    float _9529 = _9527.x;
                    float _9531 = _9527.y;
                    float _9534 = _9527.z;
                    float3 _9561 = fract((_9218 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9570 = _9561 + float3(dot(_9561, _9561.yxz + float3(19.1900005340576171875)));
                    float _9572 = _9570.x;
                    float _9574 = _9570.y;
                    float _9577 = _9570.z;
                    float3 _9604 = fract((_9218 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9613 = _9604 + float3(dot(_9604, _9604.yxz + float3(19.1900005340576171875)));
                    float _9615 = _9613.x;
                    float _9617 = _9613.y;
                    float _9620 = _9613.z;
                    float _9298 = mix(mix(mix(dot(_9221, float3(-1.0) + (fract(float3((_9314 + _9316) * _9319, (_9314 + _9319) * _9316, (_9316 + _9319) * _9314)) * 2.0)), dot(_9221 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9357 + _9359) * _9362, (_9357 + _9362) * _9359, (_9359 + _9362) * _9357)) * 2.0)), _9243), mix(dot(_9221 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9400 + _9402) * _9405, (_9400 + _9405) * _9402, (_9402 + _9405) * _9400)) * 2.0)), dot(_9221 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9443 + _9445) * _9448, (_9443 + _9448) * _9445, (_9445 + _9448) * _9443)) * 2.0)), _9243), _9261), mix(mix(dot(_9221 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9486 + _9488) * _9491, (_9486 + _9491) * _9488, (_9488 + _9491) * _9486)) * 2.0)), dot(_9221 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9529 + _9531) * _9534, (_9529 + _9534) * _9531, (_9531 + _9534) * _9529)) * 2.0)), _9243), mix(dot(_9221 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9572 + _9574) * _9577, (_9572 + _9577) * _9574, (_9574 + _9577) * _9572)) * 2.0)), dot(_9221 - float3(1.0), float3(-1.0) + (fract(float3((_9615 + _9617) * _9620, (_9615 + _9620) * _9617, (_9617 + _9620) * _9615)) * 2.0)), _9243), _9261), _9229.y);
                    _38803 = _38752 + fast::max(float3(0.0), ((_6927 + _38752) * _9147) * fast::clamp(powr(1.019999980926513671875 - abs(_9298), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9670 = (_1107._m7 & 112) != int(0u);
                bool _9674 = (_1107._m7 & 8) != int(0u);
                bool _9677 = _1107._m13 != 0;
                float _9815 = 1.0 - fast::clamp(_6419 * 0.001953125, 0.0, 1.0);
                float3 _38805;
                float3 _38806;
                _38806 = _38803;
                _38805 = _38749;
                float3 _39842;
                float3 _39843;
                float _40006;
                float _39081;
                for (int _38804 = 0; _38804 < _386._m27; _39081 = _40006, _38806 = _39843, _38805 = _39842, _38804++)
                {
                    float3 _9699 = fast::normalize(_386._m2 * float4(_386._m29[_38804]._m0.xyz, 0.0)).xyz;
                    float _9703 = dot(_9699, _38736);
                    float _39049;
                    if ((_9670 || _9674) || _9677)
                    {
                        _39049 = abs(_9703);
                    }
                    else
                    {
                        _39049 = fast::max(0.0, _9703);
                    }
                    if (_39049 <= 0.0)
                    {
                        _40006 = _39081;
                        _39843 = _38806;
                        _39842 = _38805;
                        continue;
                    }
                    float _39098;
                    if (_386._m29[_38804]._m5 > 0.0)
                    {
                        float _9859 = mix(1.0, _2874.sample(_2874Smplr, (((_5202._m0.xy + (_386._m41.xy * (_386._m41.z - _5202._m0.z))) - _386._m40.xy) * _386._m40.zw), level(0.0)).x, _386._m29[_38804]._m5 * fast::clamp(1.0 - ((_5202._m0.z - _386._m41.z) * _386._m41.w), 0.0, 1.0));
                        if (_9859 <= 0.0)
                        {
                            _40006 = _39081;
                            _39843 = _38806;
                            _39842 = _38805;
                            continue;
                        }
                        _39098 = _9859;
                    }
                    else
                    {
                        _39098 = 1.0;
                    }
                    float _39076;
                    do
                    {
                        if (_386._m29[_38804]._m3 == 0)
                        {
                            _39076 = 1.0;
                            break;
                        }
                        float2 _9911 = float2(1.0) / float2(int3(_2990.get_width(), _2990.get_height(), _2990.get_array_size()).xy);
                        bool _39068;
                        float _39077;
                        int _39052 = 0;
                        for (;;)
                        {
                            if (_39052 < _386._m29[_38804]._m3)
                            {
                                int _9994 = _39052 / 4;
                                int _9996 = spvSMod(_39052, 4);
                                float4 _10012 = _386._m29[_38804]._m7[_39052] * float4(_5202._m0 + (_6873 * _386._m29[_38804]._m2[_9994][_9996]), 1.0);
                                float _10015 = _10012.x * 0.5;
                                float _10016 = _10015 + 0.5;
                                float _10019 = _10012.y * 0.5;
                                float _10020 = 0.5 - _10019;
                                float _10022 = _10012.z;
                                float3 _10023 = float3(_10016, _10020, _10022);
                                float _10039 = _9911.x * 2.0;
                                float _10040 = fast::min(fast::min(_10016, _10020), fast::min(0.5 - _10015, _10019 + 0.5)) - _10039;
                                if ((isunordered(_10040, 0.0) || _10040 < 0.0))
                                {
                                    _39052++;
                                    continue;
                                }
                                float _10088 = float(_386._m29[_38804]._m4 + _39052);
                                int _39053;
                                float _39054;
                                _39054 = 0.0;
                                _39053 = -1;
                                float _39075;
                                for (; _39053 <= 1; _39054 = _39075, _39053++)
                                {
                                    _39075 = _39054;
                                    for (int _39073 = -1; _39073 <= 1; )
                                    {
                                        float4 _10115 = float4(_10023.xy + (float2(float(_39053), float(_39073)) * _9911), _10088, _10022);
                                        _39075 += _2990.sample_compare(_2990Smplr, _10115.xy, uint(rint(_10115.z)), _10022);
                                        _39073++;
                                        continue;
                                    }
                                }
                                float _10129 = _39054 * 0.111111111938953399658203125;
                                int _10060 = _39052 + 1;
                                bool _10066 = _386._m29[_38804]._m6 > 0.0;
                                float _39055;
                                if ((_10060 == _386._m29[_38804]._m3) && _10066)
                                {
                                    _39055 = mix(1.0, _10129, fast::clamp(_10040 / _386._m29[_38804]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _39055 = _10129;
                                }
                                float _9936 = _10040 * 10.0;
                                bool _9938 = _9936 < 1.0;
                                bool _9945;
                                if (_9938)
                                {
                                    _9945 = _10060 < _386._m29[_38804]._m3;
                                }
                                else
                                {
                                    _9945 = _9938;
                                }
                                float _39065;
                                if (_9945)
                                {
                                    float4 _10154 = _386._m29[_38804]._m7[_10060] * float4(_5202._m0 + (_6873 * _386._m29[_38804]._m2[_10060 / 4][spvSMod(_10060, 4)]), 1.0);
                                    float _10157 = _10154.x * 0.5;
                                    float _10158 = _10157 + 0.5;
                                    float _10161 = _10154.y * 0.5;
                                    float _10162 = 0.5 - _10161;
                                    float _10164 = _10154.z;
                                    float3 _10165 = float3(_10158, _10162, _10164);
                                    float _10182 = fast::min(fast::min(_10158, _10162), fast::min(0.5 - _10157, _10161 + 0.5)) - _10039;
                                    float _39066;
                                    if (_10182 >= 0.0)
                                    {
                                        float _10230 = float(_386._m29[_38804]._m4 + _10060);
                                        int _39060;
                                        float _39061;
                                        _39061 = 0.0;
                                        _39060 = -1;
                                        float _39072;
                                        for (; _39060 <= 1; _39061 = _39072, _39060++)
                                        {
                                            _39072 = _39061;
                                            for (int _39070 = -1; _39070 <= 1; )
                                            {
                                                float4 _10257 = float4(_10165.xy + (float2(float(_39060), float(_39070)) * _9911), _10230, _10164);
                                                _39072 += _2990.sample_compare(_2990Smplr, _10257.xy, uint(rint(_10257.z)), _10164);
                                                _39070++;
                                                continue;
                                            }
                                        }
                                        float _10271 = _39061 * 0.111111111938953399658203125;
                                        float _39062;
                                        if (((_39052 + 2) == _386._m29[_38804]._m3) && _10066)
                                        {
                                            _39062 = mix(1.0, _10271, fast::clamp(_10182 / _386._m29[_38804]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _39062 = _10271;
                                        }
                                        _39066 = mix(_39062, _39055, _9936);
                                    }
                                    else
                                    {
                                        float _39067;
                                        if (_10066)
                                        {
                                            _39067 = mix(1.0, _39055, _9936);
                                        }
                                        else
                                        {
                                            _39067 = _39055;
                                        }
                                        _39066 = _39067;
                                    }
                                    _39065 = _39066;
                                }
                                else
                                {
                                    _39065 = _39055;
                                }
                                _39077 = _39065;
                                _39068 = true;
                                break;
                            }
                            else
                            {
                                _39077 = _39081;
                                _39068 = false;
                                break;
                            }
                        }
                        if (_39068)
                        {
                            _39076 = _39077;
                            break;
                        }
                        _39076 = 1.0;
                        break;
                    } while(false);
                    float _9745 = _39098 * _39076;
                    if (_9745 <= 0.0)
                    {
                        _40006 = _39076;
                        _39843 = _38806;
                        _39842 = _38805;
                        continue;
                    }
                    bool _9751 = !_9677;
                    bool _9757;
                    if (_9751)
                    {
                        _9757 = _386._m19 != 0;
                    }
                    else
                    {
                        _9757 = _9751;
                    }
                    bool _9763;
                    if (_9757)
                    {
                        _9763 = _6042 != 0.0;
                    }
                    else
                    {
                        _9763 = _9757;
                    }
                    float _39196;
                    if (_9763 && (_9815 > 0.0))
                    {
                        float _39151;
                        do
                        {
                            float3 _10309 = fast::normalize(float3(dot(_9699, _5202._m4), dot(_9699, _5202._m5), dot(_9699, _5202._m3)));
                            float2 _10322 = ((_10309.xy / float2(fast::max(_10309.z, 0.100000001490116119384765625))) * _6042) * _6042;
                            float _10328 = length(_10322) / exp2(_5464.y);
                            float _10430 = fast::clamp((_10328 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10430 <= 0.0)
                            {
                                _39151 = 1.0;
                                break;
                            }
                            float3 _10437 = float3(_37438, 1.0);
                            float4 _10439 = _1083.sample(_1083Smplr, _10437.xy, uint(rint(_10437.z)), level(_5464.y));
                            float _10440 = _10439.w;
                            float _10341 = 1.0 - _10440;
                            float _10344 = _10430 * _10341;
                            float _10361 = fast::clamp(ceil(((_10328 * _10344) * 2.0) * _386._m21), 1.0, 16.0 * _386._m21);
                            float3 _10378 = float3((_10322 * _10344) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy)), _10341) / float3(_10361);
                            float _39146;
                            float3 _39149;
                            _39149 = float3(_37438, _10440);
                            _39146 = 0.0;
                            int _39145 = 0;
                            for (;;)
                            {
                                bool _10390 = _39145 < int(_10361);
                                bool _10396;
                                if (_10390)
                                {
                                    _10396 = (_39146 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10396 = _10390;
                                }
                                if (_10396)
                                {
                                    float3 _10400 = _39149 + _10378;
                                    float3 _10447 = float3(_10400.xy, 1.0);
                                    _39149 = _10400;
                                    _39146 = fast::max(_39146, _1083.sample(_1083Smplr, _10447.xy, uint(rint(_10447.z)), level(_5464.y)).w - _10400.z);
                                    _39145++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _39151 = fast::clamp(1.0 - (_39146 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9775 = _9745 * mix(1.0, _39151, _9815);
                        if (_9775 <= 0.0)
                        {
                            _40006 = _39076;
                            _39843 = _38806;
                            _39842 = _38805;
                            continue;
                        }
                        _39196 = _9775;
                    }
                    else
                    {
                        _39196 = _9745;
                    }
                    float3 _10470 = (_386._m29[_38804]._m1.xyz * _386._m29[_38804]._m1.w) * _386._m13;
                    float3 _10483 = powr(fast::max(mix(float3(dot(_10470, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10470, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _10502 = fast::max(0.0, _9703);
                    float3 _10507 = fast::normalize(_9699 + _5455);
                    float _10520 = fast::max(0.0, dot(_5455, _38736));
                    float _10522 = _38735.w + 2.0;
                    float _10523 = 2.0 / _10522;
                    float _10529 = 1.0 - _10523;
                    float _10582 = 1.0 - fast::clamp(fast::max(0.0, dot(_10507, _5455)), 0.0, 1.0);
                    float _10585 = _10582 * _10582;
                    _40006 = _39076;
                    _39843 = _38806 + ((_10483 * _39049) * _39196);
                    _39842 = _38805 + (((_10483 * _39196) * (_33636.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6547, fast::max(_6549, _6551)), 0.0, 1.0)) - _33636.xyz) * ((_10585 * _10585) * _10582)))) * ((((_10522 * 0.5) * powr(fast::max(0.0, dot(_10507, _38736)), _38735.w)) * (0.5 / fast::max((_10520 * sqrt(((_10502 * _10502) * _10529) + _10523)) + (_10502 * sqrt(((_10520 * _10520) * _10529) + _10523)), 9.9999997473787516355514526367188e-05))) * _10502));
                }
                _38832 = _38736;
                _38828 = _33636;
                _38813 = _38805;
                _38808 = _38806;
                _38807 = _6927;
            }
            else
            {
                _38832 = _37390;
                _38828 = _37400;
                _38813 = float3(0.0);
                _38808 = float3(0.0);
                _38807 = float3(0.0);
            }
            float3 _38822;
            float3 _38823;
            float3 _38824;
            if (_6421 > 0.0)
            {
                float3 _6459 = float3(_6421);
                bool _10633;
                if (_5394)
                {
                    _10633 = (_1107._m7 & 120) == 0;
                }
                else
                {
                    _10633 = _5394;
                }
                float3 _10636 = fast::normalize(_5202._m1);
                float3 _38810;
                _38810 = float3(0.0);
                float3 _39844;
                for (int _38809 = 0; _38809 < _386._m27; _38810 = _39844, _38809++)
                {
                    float _10649 = dot(_386._m29[_38809]._m0.xyz, _10636);
                    float _39027;
                    if (_10633)
                    {
                        _39027 = fast::max(0.0, _10649);
                    }
                    else
                    {
                        _39027 = abs(_10649);
                    }
                    if (_39027 <= 0.0)
                    {
                        _39844 = _38810;
                        continue;
                    }
                    float _39029;
                    if (_386._m29[_38809]._m5 > 0.0)
                    {
                        _39029 = mix(1.0, _2874.sample(_2874Smplr, (((_5202._m0.xy + (_386._m41.xy * (_386._m41.z - _5202._m0.z))) - _386._m40.xy) * _386._m40.zw), level(0.0)).x, _386._m29[_38809]._m5 * fast::clamp(1.0 - ((_5202._m0.z - _386._m41.z) * _386._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _39029 = 1.0;
                    }
                    float _39042;
                    if (_39029 > 0.0)
                    {
                        float _39032;
                        do
                        {
                            int _10765 = _386._m29[_38809]._m3 - 1;
                            if (_10765 < 0)
                            {
                                _39032 = 1.0;
                                break;
                            }
                            float4 _10846 = _386._m29[_38809]._m7[_10765] * float4(_5202._m0 + (_10636 * _386._m29[_38809]._m2[_10765 / 4][spvSMod(_10765, 4)]), 1.0);
                            float _10849 = _10846.x * 0.5;
                            float _10850 = _10849 + 0.5;
                            float _10853 = _10846.y * 0.5;
                            float _10854 = 0.5 - _10853;
                            float _10856 = _10846.z;
                            float _10874 = fast::min(fast::min(_10850, _10854), fast::min(0.5 - _10849, _10853 + 0.5)) - ((float2(1.0) / float2(int3(_2990.get_width(), _2990.get_height(), _2990.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10874, 0.0) || _10874 < 0.0))
                            {
                                _39032 = 1.0;
                                break;
                            }
                            float4 _10801 = float4(_10850, _10854, float(_386._m29[_38809]._m4 + _10765), _10856);
                            float _10803 = _2990.sample_compare(_2990Smplr, _10801.xy, uint(rint(_10801.z)), _10856);
                            float _39031;
                            if (_386._m29[_38809]._m6 > 0.0)
                            {
                                _39031 = mix(1.0, _10803, fast::clamp(_10874 / _386._m29[_38809]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _39031 = _10803;
                            }
                            _39032 = _39031;
                            break;
                        } while(false);
                        _39042 = _39029 * _39032;
                    }
                    else
                    {
                        _39042 = _39029;
                    }
                    float3 _10896 = (_386._m29[_38809]._m1.xyz * _386._m29[_38809]._m1.w) * _386._m13;
                    _39844 = _38810 + ((powr(fast::max(mix(float3(dot(_10896, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10896, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _39027) * _39042);
                }
                _38824 = mix(_38807, _5202._m9, _6459);
                _38823 = mix(_38808, _5202._m10 + _38810, _6459);
                _38822 = _38813 * (1.0 - _6421);
            }
            else
            {
                _38824 = _38807;
                _38823 = _38808;
                _38822 = _38813;
            }
            float3 _5520 = _38824 + _38823;
            float4 _5522 = out.m_5234;
            float3 _10930 = powr(fast::max((powr(fast::max(_5522.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5520) + _38822, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5234.x = _10930.x;
            out.m_5234.y = _10930.y;
            out.m_5234.z = _10930.z;
            if ((_1107._m7 & 65536) != int(0u))
            {
                float4 _10935 = _1520.sample(_1520Smplr, _5202._m7);
                float3 _38875;
                do
                {
                    float _10964 = 1.0 - _6421;
                    if (_10964 <= 0.0)
                    {
                        _38875 = out.m_5234.xyz;
                        break;
                    }
                    float3 _10975 = float3(_37438, 2.0);
                    float4 _10976 = _1083.sample(_1083Smplr, _10975.xy, uint(rint(_10975.z)));
                    float3x3 _10988 = transpose(float3x3(_386._m2[0].xyz, _386._m2[1].xyz, _386._m2[2].xyz));
                    float3 _10995 = _10988 * reflect(-_5455, _38832);
                    float _11061 = _10995.z;
                    float _11087 = fast::max(dot(_10995, _386._m31.xyz), 0.0);
                    float _11091 = 1.0 - abs(_11061);
                    float _38872;
                    do
                    {
                        if (_386._m7.z <= 0.0)
                        {
                            _38872 = 0.0;
                            break;
                        }
                        float3 _11146 = fast::normalize(_10995);
                        float _11148 = _11146.z;
                        float _38871;
                        if (_11148 > 0.0)
                        {
                            float3 _11212 = -(_10988 * _386._m2[3].xyz);
                            float _11152 = _11212.z;
                            _38871 = fast::clamp((fast::max(_386._m35 - _11152, 0.0) + (_386._m37 * exp((-fast::max(fast::max(_11152, _386._m35) - _386._m35, 0.0)) / _386._m37))) / (_11148 * _386._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38871 = 1.0;
                        }
                        _38872 = ((_386._m6.w * _386._m34) * (1.0 - smoothstep(0.0, _386._m7.z, _11148))) * mix(_38871, 1.0, _386._m36);
                        break;
                    } while(false);
                    float3 _38874;
                    _38874 = float3(0.0);
                    for (int _38873 = 0; _38873 < _386._m27; )
                    {
                        float3 _11276 = (_386._m29[_38873]._m1.xyz * _386._m29[_38873]._m1.w) * _386._m13;
                        _38874 += (powr(fast::max(mix(float3(dot(_11276, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11276, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_386._m29[_38873]._m0.z, 0.0));
                        _38873++;
                        continue;
                    }
                    float3 _11012 = mix(_38874 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_978.sample(_978Smplr, float3(-_10995.x, _10995.y, _11061), level(fast::clamp(7.0 - log2(_38828.w + 1.0), 0.0, 6.0))).xyz * _386._m30.xyz) + (_386._m33.xyz * ((((((_11087 * _11087) * _11087) * _11087) * _11091) * _11091) + (0.5 * powr(_11087, 64.0)))), _386._m6.xyz, float3(fast::max(_38872, _386._m6.w * _386._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _11061)));
                    float _11297 = 1.0 - fast::clamp(dot(_38832, _5455), 0.0, 1.0);
                    float _11300 = _11297 * _11297;
                    _38875 = powr(fast::max(powr(fast::max(out.m_5234.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_38828.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_38828.x, fast::max(_38828.y, _38828.z)), 0.0, 1.0)) - _38828.xyz) * ((_11300 * _11300) * _11297))) * mix(float3(dot(_11012, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11012, float3(0.1500000059604644775390625))) * powr(_10976.w, 4.0)) * (1.0 - (_10935.x * _386._m16))) * _10964), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5234.x = _38875.x;
                out.m_5234.y = _38875.y;
                out.m_5234.z = _38875.z;
            }
            float _11341 = _386._m6.w * _386._m34;
            float3 _11415 = transpose(float3x3(_386._m2[0].xyz, _386._m2[1].xyz, _386._m2[2].xyz)) * _386._m2[3].xyz;
            float3 _11416 = -_11415;
            float _11368 = _11416.z;
            float _11372 = fast::min(_11368, _5202._m0.z);
            float _11376 = fast::max(_11368, _5202._m0.z);
            float _11379 = _11376 - _11372;
            float _38881;
            if (_11379 > 1.0)
            {
                _38881 = ((fast::min(_11376, _386._m35) - fast::min(_11372, _386._m35)) + (_386._m37 * (exp((-fast::max(fast::max(_11372, _386._m35) - _386._m35, 0.0)) / _386._m37) - exp((-fast::max(fast::max(_11376, _386._m35) - _386._m35, 0.0)) / _386._m37)))) / _11379;
            }
            else
            {
                _38881 = exp((-fast::max((0.5 * (_11372 + _11376)) - _386._m35, 0.0)) / _386._m37);
            }
            float _11355 = _11341 * smoothstep(_386._m7.x, fast::max(_386._m7.y, _386._m7.x + 1.0), _5459 * mix(_38881, 1.0, _386._m36));
            float4 _5567 = out.m_5234;
            float3 _5573 = float3(_11355);
            float3 _5574 = mix(_5567.xyz, _386._m6.xyz, _5573);
            out.m_5234.x = _5574.x;
            out.m_5234.y = _5574.y;
            out.m_5234.z = _5574.z;
            float _38886;
            do
            {
                if (_386._m6.w <= 0.0)
                {
                    _38886 = 0.0;
                    break;
                }
                float _38882;
                do
                {
                    if (_386._m28.y <= 0.0)
                    {
                        _38882 = 0.0;
                        break;
                    }
                    _38882 = smoothstep(_386._m28.x, fast::max(_386._m28.y, _386._m28.x + 1.0), distance(_11416, _5202._m0));
                    break;
                } while(false);
                float _38885;
                do
                {
                    if (_386._m7.w <= 0.0)
                    {
                        _38885 = 0.0;
                        break;
                    }
                    float _38884;
                    _38884 = 0.0;
                    for (int _38883 = 0; _38883 < 16; )
                    {
                        float2 _11583 = mix(_11416.xy, _5202._m0.xy, float2((float(_38883) + 0.5) * 0.0625));
                        float2 _11594 = fast::min(_11583 - _386._m8.xy, _386._m8.zw - _11583);
                        _38884 += (1.0 - smoothstep(0.0, _386._m7.w, fast::min(_11594.x, _11594.y)));
                        _38883++;
                        continue;
                    }
                    _38885 = 1.0 - exp(-(((_38884 * 0.375) * distance(_11416.xy, _5202._m0.xy)) / _386._m7.w));
                    break;
                } while(false);
                _38886 = _386._m6.w * fast::max(_38882, _38885);
                break;
            } while(false);
            bool _5587 = _38886 > 0.0;
            if (_5587)
            {
                float4 _5590 = out.m_5234;
                float3 _11634 = fast::normalize(_5202._m0 + _11415);
                float4 _11668 = _978.sample(_978Smplr, float3(-_11634.x, _11634.yz));
                float _11691 = fast::max(dot(_11634, _386._m31.xyz), 0.0);
                float _11695 = 1.0 - abs(_11634.z);
                float _38888;
                do
                {
                    if (_386._m7.z <= 0.0)
                    {
                        _38888 = 0.0;
                        break;
                    }
                    float3 _11750 = fast::normalize(_11634);
                    float _11752 = _11750.z;
                    float _38887;
                    if (_11752 > 0.0)
                    {
                        _38887 = fast::clamp((fast::max(_386._m35 - _11368, 0.0) + (_386._m37 * exp((-fast::max(fast::max(_11368, _386._m35) - _386._m35, 0.0)) / _386._m37))) / (_11752 * _386._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38887 = 1.0;
                    }
                    _38888 = (_11341 * (1.0 - smoothstep(0.0, _386._m7.z, _11752))) * mix(_38887, 1.0, _386._m36);
                    break;
                } while(false);
                float3 _5598 = mix(_5590.xyz, mix((_11668.xyz * _386._m30.xyz) + (_386._m33.xyz * ((((((_11691 * _11691) * _11691) * _11691) * _11695) * _11695) + (0.5 * powr(_11691, 64.0)))), _386._m6.xyz, float3(fast::max(_38888, _386._m6.w * _386._m30.w))), float3(_38886));
                out.m_5234.x = _5598.x;
                out.m_5234.y = _5598.y;
                out.m_5234.z = _5598.z;
            }
            if (_1107._m30 != 0)
            {
                do
                {
                    float _11851 = (1.0 - _11355) * (1.0 - _38886);
                    for (int _38889 = 0; _38889 < 2; _38889++)
                    {
                        if ((_1107._m30 & (1 << _38889)) == 0)
                        {
                            continue;
                        }
                        float4 _11874 = _5199.sample(_5199Smplr, (_5202._m6 * _1107._m31[_38889].xy));
                        float _39024;
                        if (_1107._m31[_38889].w > 0.0)
                        {
                            _39024 = 1.0 - smoothstep(_1107._m31[_38889].z, _1107._m31[_38889].w, _5459);
                        }
                        else
                        {
                            _39024 = 1.0;
                        }
                        float4 _11900 = out.m_5234;
                        float3 _11902 = _11900.xyz * (float3(1.0) - ((_11874.xyz * _5202._m8.xyz) * (_11851 * _39024)));
                        out.m_5234.x = _11902.x;
                        out.m_5234.y = _11902.y;
                        out.m_5234.z = _11902.z;
                    }
                    if ((_1107._m30 & 4) == 0)
                    {
                        break;
                    }
                    bool _11921 = _1107._m24 > 0.0;
                    bool _11929;
                    if (_11921)
                    {
                        _11929 = _5459 >= _1107._m24;
                    }
                    else
                    {
                        _11929 = _11921;
                    }
                    if (_11929)
                    {
                        break;
                    }
                    float2 _12165 = float2(_5202._m0.x - _1107._m27, _1107._m28 - _5202._m0.y) * _1107._m29;
                    float2 _12169 = fast::clamp(_12165, float2(0.0), float2(1.0));
                    float2 _12177 = (_12169 * float2(int2(_1245.get_width(), _1245.get_height()))) - float2(0.5);
                    int2 _12180 = int2(floor(_12177));
                    float2 _12182 = fract(_12177);
                    float4 _12888 = _1245.read(uint2(clamp(_12180, int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                    float _12891 = _12888.z * 255.0;
                    bool _12892 = _12891 > 254.5;
                    bool _12899;
                    if (_12892)
                    {
                        _12899 = (_12888.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12899 = _12892;
                    }
                    float _38899;
                    if (_12899)
                    {
                        _38899 = _12888.x * 255.0;
                    }
                    else
                    {
                        _38899 = _12891;
                    }
                    float4 _38900;
                    if (_12899)
                    {
                        _38900 = float4(0.0, 0.0, 0.0, _12888.w);
                    }
                    else
                    {
                        _38900 = _12888;
                    }
                    float4 _12939 = _1245.read(uint2(clamp(_12180 + int2(1, 0), int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                    float _12942 = _12939.z * 255.0;
                    bool _12943 = _12942 > 254.5;
                    bool _12950;
                    if (_12943)
                    {
                        _12950 = (_12939.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12950 = _12943;
                    }
                    float _38901;
                    if (_12950)
                    {
                        _38901 = _12939.x * 255.0;
                    }
                    else
                    {
                        _38901 = _12942;
                    }
                    float4 _38902;
                    if (_12950)
                    {
                        _38902 = float4(0.0, 0.0, 0.0, _12939.w);
                    }
                    else
                    {
                        _38902 = _12939;
                    }
                    float4 _12990 = _1245.read(uint2(clamp(_12180 + int2(0, 1), int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                    float _12993 = _12990.z * 255.0;
                    bool _12994 = _12993 > 254.5;
                    bool _13001;
                    if (_12994)
                    {
                        _13001 = (_12990.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _13001 = _12994;
                    }
                    float _38903;
                    if (_13001)
                    {
                        _38903 = _12990.x * 255.0;
                    }
                    else
                    {
                        _38903 = _12993;
                    }
                    float4 _38904;
                    if (_13001)
                    {
                        _38904 = float4(0.0, 0.0, 0.0, _12990.w);
                    }
                    else
                    {
                        _38904 = _12990;
                    }
                    float4 _13041 = _1245.read(uint2(clamp(_12180 + int2(1), int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                    float _13044 = _13041.z * 255.0;
                    bool _13045 = _13044 > 254.5;
                    bool _13052;
                    if (_13045)
                    {
                        _13052 = (_13041.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _13052 = _13045;
                    }
                    float _38905;
                    if (_13052)
                    {
                        _38905 = _13041.x * 255.0;
                    }
                    else
                    {
                        _38905 = _13044;
                    }
                    float4 _38906;
                    if (_13052)
                    {
                        _38906 = float4(0.0, 0.0, 0.0, _13041.w);
                    }
                    else
                    {
                        _38906 = _13041;
                    }
                    float _12205 = _12182.x;
                    float4 _12206 = float4(_12205);
                    float _12215 = _12182.y;
                    float4 _12217 = mix(mix(_38900, _38902, _12206), mix(_38904, _38906, _12206), float4(_12215));
                    float _12243 = mix(mix(float(_12899), float(_12950), _12205), mix(float(_13001), float(_13052), _12205), _12215);
                    float2 _12245 = _5202._m0.xy * 1.7000000476837158203125;
                    float2 _13090 = fract(_12245);
                    int2 _13093 = int2(floor(_12245));
                    float2 _13101 = (_13090 * _13090) * (float2(3.0) - (_13090 * 2.0));
                    uint2 _13146 = (uint2(_13093) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13148 = _13146.y;
                    uint _13152 = _13146.x + (_13148 * 1664525u);
                    uint2 _40288 = uint2(_13152, _13148 + (_13152 * 1664525u));
                    uint2 _13165 = _40288 ^ (_40288 >> uint2(16u));
                    uint _13167 = _13165.y;
                    uint _13171 = _13165.x + (_13167 * 1664525u);
                    uint2 _40289 = uint2(_13171, _13167 + (_13171 * 1664525u));
                    uint2 _13184 = _40289 ^ (_40289 >> uint2(16u));
                    uint2 _13198 = (uint2(_13093 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13200 = _13198.y;
                    uint _13204 = _13198.x + (_13200 * 1664525u);
                    uint2 _40290 = uint2(_13204, _13200 + (_13204 * 1664525u));
                    uint2 _13217 = _40290 ^ (_40290 >> uint2(16u));
                    uint _13219 = _13217.y;
                    uint _13223 = _13217.x + (_13219 * 1664525u);
                    uint2 _40291 = uint2(_13223, _13219 + (_13223 * 1664525u));
                    uint2 _13236 = _40291 ^ (_40291 >> uint2(16u));
                    uint2 _13250 = (uint2(_13093 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13252 = _13250.y;
                    uint _13256 = _13250.x + (_13252 * 1664525u);
                    uint2 _40292 = uint2(_13256, _13252 + (_13256 * 1664525u));
                    uint2 _13269 = _40292 ^ (_40292 >> uint2(16u));
                    uint _13271 = _13269.y;
                    uint _13275 = _13269.x + (_13271 * 1664525u);
                    uint2 _40293 = uint2(_13275, _13271 + (_13275 * 1664525u));
                    uint2 _13288 = _40293 ^ (_40293 >> uint2(16u));
                    uint2 _13302 = (uint2(_13093 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13304 = _13302.y;
                    uint _13308 = _13302.x + (_13304 * 1664525u);
                    uint2 _40294 = uint2(_13308, _13304 + (_13308 * 1664525u));
                    uint2 _13321 = _40294 ^ (_40294 >> uint2(16u));
                    uint _13323 = _13321.y;
                    uint _13327 = _13321.x + (_13323 * 1664525u);
                    uint2 _40295 = uint2(_13327, _13323 + (_13327 * 1664525u));
                    uint2 _13340 = _40295 ^ (_40295 >> uint2(16u));
                    float _13128 = _13101.x;
                    float2 _12252 = (_5202._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _13360 = fract(_12252);
                    int2 _13363 = int2(floor(_12252));
                    float2 _13371 = (_13360 * _13360) * (float2(3.0) - (_13360 * 2.0));
                    uint2 _13416 = (uint2(_13363) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13418 = _13416.y;
                    uint _13422 = _13416.x + (_13418 * 1664525u);
                    uint2 _40296 = uint2(_13422, _13418 + (_13422 * 1664525u));
                    uint2 _13435 = _40296 ^ (_40296 >> uint2(16u));
                    uint _13437 = _13435.y;
                    uint _13441 = _13435.x + (_13437 * 1664525u);
                    uint2 _40297 = uint2(_13441, _13437 + (_13441 * 1664525u));
                    uint2 _13454 = _40297 ^ (_40297 >> uint2(16u));
                    uint2 _13468 = (uint2(_13363 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13470 = _13468.y;
                    uint _13474 = _13468.x + (_13470 * 1664525u);
                    uint2 _40298 = uint2(_13474, _13470 + (_13474 * 1664525u));
                    uint2 _13487 = _40298 ^ (_40298 >> uint2(16u));
                    uint _13489 = _13487.y;
                    uint _13493 = _13487.x + (_13489 * 1664525u);
                    uint2 _40299 = uint2(_13493, _13489 + (_13493 * 1664525u));
                    uint2 _13506 = _40299 ^ (_40299 >> uint2(16u));
                    uint2 _13520 = (uint2(_13363 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13522 = _13520.y;
                    uint _13526 = _13520.x + (_13522 * 1664525u);
                    uint2 _40300 = uint2(_13526, _13522 + (_13526 * 1664525u));
                    uint2 _13539 = _40300 ^ (_40300 >> uint2(16u));
                    uint _13541 = _13539.y;
                    uint _13545 = _13539.x + (_13541 * 1664525u);
                    uint2 _40301 = uint2(_13545, _13541 + (_13545 * 1664525u));
                    uint2 _13558 = _40301 ^ (_40301 >> uint2(16u));
                    uint2 _13572 = (uint2(_13363 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13574 = _13572.y;
                    uint _13578 = _13572.x + (_13574 * 1664525u);
                    uint2 _40302 = uint2(_13578, _13574 + (_13578 * 1664525u));
                    uint2 _13591 = _40302 ^ (_40302 >> uint2(16u));
                    uint _13593 = _13591.y;
                    uint _13597 = _13591.x + (_13593 * 1664525u);
                    uint2 _40303 = uint2(_13597, _13593 + (_13597 * 1664525u));
                    uint2 _13610 = _40303 ^ (_40303 >> uint2(16u));
                    float _13398 = _13371.x;
                    float _12256 = ((mix(mix(float((_13184.x ^ _13184.y) >> 8u) * 5.9604644775390625e-08, float((_13236.x ^ _13236.y) >> 8u) * 5.9604644775390625e-08, _13128), mix(float((_13288.x ^ _13288.y) >> 8u) * 5.9604644775390625e-08, float((_13340.x ^ _13340.y) >> 8u) * 5.9604644775390625e-08, _13128), _13101.y) - 0.5) * 0.5) + ((mix(mix(float((_13454.x ^ _13454.y) >> 8u) * 5.9604644775390625e-08, float((_13506.x ^ _13506.y) >> 8u) * 5.9604644775390625e-08, _13398), mix(float((_13558.x ^ _13558.y) >> 8u) * 5.9604644775390625e-08, float((_13610.x ^ _13610.y) >> 8u) * 5.9604644775390625e-08, _13398), _13371.y) - 0.5) * 0.89999997615814208984375);
                    float _12261 = ((_12217.z * 255.0) - 128.0) * 0.25;
                    float _12264 = _12261 + _12256;
                    float _12266 = fwidth(_12264);
                    float _12267 = fast::max(_12266, 0.0199999995529651641845703125);
                    float _12271 = _12217.x * 15.9375;
                    float _12276 = smoothstep(-_12267, _12267, _12264);
                    float2 _12280 = (_5202._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13630 = fract(_12280);
                    int2 _13633 = int2(floor(_12280));
                    float2 _13641 = (_13630 * _13630) * (float2(3.0) - (_13630 * 2.0));
                    uint2 _13686 = (uint2(_13633) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13688 = _13686.y;
                    uint _13692 = _13686.x + (_13688 * 1664525u);
                    uint2 _40304 = uint2(_13692, _13688 + (_13692 * 1664525u));
                    uint2 _13705 = _40304 ^ (_40304 >> uint2(16u));
                    uint _13707 = _13705.y;
                    uint _13711 = _13705.x + (_13707 * 1664525u);
                    uint2 _40305 = uint2(_13711, _13707 + (_13711 * 1664525u));
                    uint2 _13724 = _40305 ^ (_40305 >> uint2(16u));
                    uint2 _13738 = (uint2(_13633 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13740 = _13738.y;
                    uint _13744 = _13738.x + (_13740 * 1664525u);
                    uint2 _40306 = uint2(_13744, _13740 + (_13744 * 1664525u));
                    uint2 _13757 = _40306 ^ (_40306 >> uint2(16u));
                    uint _13759 = _13757.y;
                    uint _13763 = _13757.x + (_13759 * 1664525u);
                    uint2 _40307 = uint2(_13763, _13759 + (_13763 * 1664525u));
                    uint2 _13776 = _40307 ^ (_40307 >> uint2(16u));
                    uint2 _13790 = (uint2(_13633 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13792 = _13790.y;
                    uint _13796 = _13790.x + (_13792 * 1664525u);
                    uint2 _40308 = uint2(_13796, _13792 + (_13796 * 1664525u));
                    uint2 _13809 = _40308 ^ (_40308 >> uint2(16u));
                    uint _13811 = _13809.y;
                    uint _13815 = _13809.x + (_13811 * 1664525u);
                    uint2 _40309 = uint2(_13815, _13811 + (_13815 * 1664525u));
                    uint2 _13828 = _40309 ^ (_40309 >> uint2(16u));
                    uint2 _13842 = (uint2(_13633 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13844 = _13842.y;
                    uint _13848 = _13842.x + (_13844 * 1664525u);
                    uint2 _40310 = uint2(_13848, _13844 + (_13848 * 1664525u));
                    uint2 _13861 = _40310 ^ (_40310 >> uint2(16u));
                    uint _13863 = _13861.y;
                    uint _13867 = _13861.x + (_13863 * 1664525u);
                    uint2 _40311 = uint2(_13867, _13863 + (_13867 * 1664525u));
                    uint2 _13880 = _40311 ^ (_40311 >> uint2(16u));
                    float _13668 = _13641.x;
                    float _13677 = mix(mix(float((_13724.x ^ _13724.y) >> 8u) * 5.9604644775390625e-08, float((_13776.x ^ _13776.y) >> 8u) * 5.9604644775390625e-08, _13668), mix(float((_13828.x ^ _13828.y) >> 8u) * 5.9604644775390625e-08, float((_13880.x ^ _13880.y) >> 8u) * 5.9604644775390625e-08, _13668), _13641.y);
                    float2 _12296 = (_5202._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13900 = fract(_12296);
                    int2 _13903 = int2(floor(_12296));
                    float2 _13911 = (_13900 * _13900) * (float2(3.0) - (_13900 * 2.0));
                    uint2 _13956 = (uint2(_13903) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13958 = _13956.y;
                    uint _13962 = _13956.x + (_13958 * 1664525u);
                    uint2 _40312 = uint2(_13962, _13958 + (_13962 * 1664525u));
                    uint2 _13975 = _40312 ^ (_40312 >> uint2(16u));
                    uint _13977 = _13975.y;
                    uint _13981 = _13975.x + (_13977 * 1664525u);
                    uint2 _40313 = uint2(_13981, _13977 + (_13981 * 1664525u));
                    uint2 _13994 = _40313 ^ (_40313 >> uint2(16u));
                    uint2 _14008 = (uint2(_13903 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14010 = _14008.y;
                    uint _14014 = _14008.x + (_14010 * 1664525u);
                    uint2 _40314 = uint2(_14014, _14010 + (_14014 * 1664525u));
                    uint2 _14027 = _40314 ^ (_40314 >> uint2(16u));
                    uint _14029 = _14027.y;
                    uint _14033 = _14027.x + (_14029 * 1664525u);
                    uint2 _40315 = uint2(_14033, _14029 + (_14033 * 1664525u));
                    uint2 _14046 = _40315 ^ (_40315 >> uint2(16u));
                    uint2 _14060 = (uint2(_13903 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14062 = _14060.y;
                    uint _14066 = _14060.x + (_14062 * 1664525u);
                    uint2 _40316 = uint2(_14066, _14062 + (_14066 * 1664525u));
                    uint2 _14079 = _40316 ^ (_40316 >> uint2(16u));
                    uint _14081 = _14079.y;
                    uint _14085 = _14079.x + (_14081 * 1664525u);
                    uint2 _40317 = uint2(_14085, _14081 + (_14085 * 1664525u));
                    uint2 _14098 = _40317 ^ (_40317 >> uint2(16u));
                    uint2 _14112 = (uint2(_13903 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14114 = _14112.y;
                    uint _14118 = _14112.x + (_14114 * 1664525u);
                    uint2 _40318 = uint2(_14118, _14114 + (_14118 * 1664525u));
                    uint2 _14131 = _40318 ^ (_40318 >> uint2(16u));
                    uint _14133 = _14131.y;
                    uint _14137 = _14131.x + (_14133 * 1664525u);
                    uint2 _40319 = uint2(_14137, _14133 + (_14137 * 1664525u));
                    uint2 _14150 = _40319 ^ (_40319 >> uint2(16u));
                    float _13938 = _13911.x;
                    float _12300 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13677), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13677), _12264) * (1.0 - _12276)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13994.x ^ _13994.y) >> 8u) * 5.9604644775390625e-08, float((_14046.x ^ _14046.y) >> 8u) * 5.9604644775390625e-08, _13938), mix(float((_14098.x ^ _14098.y) >> 8u) * 5.9604644775390625e-08, float((_14150.x ^ _14150.y) >> 8u) * 5.9604644775390625e-08, _13938), _13911.y)));
                    float2 _12302 = _5202._m0.xy * 0.23299999535083770751953125;
                    float2 _14166 = dfdx(_12302);
                    float2 _14168 = dfdy(_12302);
                    float2 _14172 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _14176 = _14172.x;
                    float _14179 = floor((_14172.y / _14176) + 0.5);
                    float _14195 = (0.5 * exp2(log2(fast::max(fast::max(length(_14166), length(_14168)) * _14176, 1.0)))) / _14176;
                    float2 _14203 = fast::clamp(fract(_12302), float2(_14195), float2(1.0 - _14195));
                    float2 _14217 = float2(1.0, 1.0 / _14179);
                    float3 _14225 = _1241.sample(_1241Smplr, float2(_14203.x, _14203.y / _14179), gradient2d(_14166 * _14217, _14168 * _14217)).xyz;
                    float2 _12309 = float2(_5202._m0.y, -_5202._m0.x);
                    float2 _12312 = (_12309 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _14236 = dfdx(_12312);
                    float2 _14238 = dfdy(_12312);
                    float2 _14242 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _14246 = _14242.x;
                    float _14249 = floor((_14242.y / _14246) + 0.5);
                    float _14265 = (0.5 * exp2(log2(fast::max(fast::max(length(_14236), length(_14238)) * _14246, 1.0)))) / _14246;
                    float2 _14273 = fast::clamp(fract(_12312), float2(_14265), float2(1.0 - _14265));
                    float2 _14287 = float2(1.0, 1.0 / _14249);
                    float2 _12326 = float2(1.0) / float2(int2(_1245.get_width(), _1245.get_height()));
                    float2 _12331 = float2(_12326.x, 0.0);
                    float2 _12348 = float2(0.0, _12326.y);
                    float _12366 = floor((_12217.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _12387 = (_5202._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _14310 = fract(_12387);
                    int2 _14313 = int2(floor(_12387));
                    float2 _14321 = (_14310 * _14310) * (float2(3.0) - (_14310 * 2.0));
                    uint2 _14366 = (uint2(_14313) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14368 = _14366.y;
                    uint _14372 = _14366.x + (_14368 * 1664525u);
                    uint2 _40320 = uint2(_14372, _14368 + (_14372 * 1664525u));
                    uint2 _14385 = _40320 ^ (_40320 >> uint2(16u));
                    uint _14387 = _14385.y;
                    uint _14391 = _14385.x + (_14387 * 1664525u);
                    uint2 _40321 = uint2(_14391, _14387 + (_14391 * 1664525u));
                    uint2 _14404 = _40321 ^ (_40321 >> uint2(16u));
                    uint2 _14418 = (uint2(_14313 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14420 = _14418.y;
                    uint _14424 = _14418.x + (_14420 * 1664525u);
                    uint2 _40322 = uint2(_14424, _14420 + (_14424 * 1664525u));
                    uint2 _14437 = _40322 ^ (_40322 >> uint2(16u));
                    uint _14439 = _14437.y;
                    uint _14443 = _14437.x + (_14439 * 1664525u);
                    uint2 _40323 = uint2(_14443, _14439 + (_14443 * 1664525u));
                    uint2 _14456 = _40323 ^ (_40323 >> uint2(16u));
                    uint2 _14470 = (uint2(_14313 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14472 = _14470.y;
                    uint _14476 = _14470.x + (_14472 * 1664525u);
                    uint2 _40324 = uint2(_14476, _14472 + (_14476 * 1664525u));
                    uint2 _14489 = _40324 ^ (_40324 >> uint2(16u));
                    uint _14491 = _14489.y;
                    uint _14495 = _14489.x + (_14491 * 1664525u);
                    uint2 _40325 = uint2(_14495, _14491 + (_14495 * 1664525u));
                    uint2 _14508 = _40325 ^ (_40325 >> uint2(16u));
                    uint2 _14522 = (uint2(_14313 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14524 = _14522.y;
                    uint _14528 = _14522.x + (_14524 * 1664525u);
                    uint2 _40326 = uint2(_14528, _14524 + (_14528 * 1664525u));
                    uint2 _14541 = _40326 ^ (_40326 >> uint2(16u));
                    uint _14543 = _14541.y;
                    uint _14547 = _14541.x + (_14543 * 1664525u);
                    uint2 _40327 = uint2(_14547, _14543 + (_14547 * 1664525u));
                    uint2 _14560 = _40327 ^ (_40327 >> uint2(16u));
                    float _14348 = _14321.x;
                    float _12391 = ((_12271 - _12261) * ((dot(float2(_1245.sample(_1245Smplr, (_12169 + _12331)).z - _1245.sample(_1245Smplr, (_12169 - _12331)).z, _1245.sample(_1245Smplr, (_12169 - _12348)).z - _1245.sample(_1245Smplr, (_12169 + _12348)).z), float2(-sin(_12366), cos(_12366))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_14404.x ^ _14404.y) >> 8u) * 5.9604644775390625e-08, float((_14456.x ^ _14456.y) >> 8u) * 5.9604644775390625e-08, _14348), mix(float((_14508.x ^ _14508.y) >> 8u) * 5.9604644775390625e-08, float((_14560.x ^ _14560.y) >> 8u) * 5.9604644775390625e-08, _14348), _14321.y) - 0.5));
                    float _12394 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _12271);
                    float2 _12408 = (_5202._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14580 = fract(_12408);
                    int2 _14583 = int2(floor(_12408));
                    float2 _14591 = (_14580 * _14580) * (float2(3.0) - (_14580 * 2.0));
                    uint2 _14636 = (uint2(_14583) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14638 = _14636.y;
                    uint _14642 = _14636.x + (_14638 * 1664525u);
                    uint2 _40328 = uint2(_14642, _14638 + (_14642 * 1664525u));
                    uint2 _14655 = _40328 ^ (_40328 >> uint2(16u));
                    uint _14657 = _14655.y;
                    uint _14661 = _14655.x + (_14657 * 1664525u);
                    uint2 _40329 = uint2(_14661, _14657 + (_14661 * 1664525u));
                    uint2 _14674 = _40329 ^ (_40329 >> uint2(16u));
                    uint2 _14688 = (uint2(_14583 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14690 = _14688.y;
                    uint _14694 = _14688.x + (_14690 * 1664525u);
                    uint2 _40330 = uint2(_14694, _14690 + (_14694 * 1664525u));
                    uint2 _14707 = _40330 ^ (_40330 >> uint2(16u));
                    uint _14709 = _14707.y;
                    uint _14713 = _14707.x + (_14709 * 1664525u);
                    uint2 _40331 = uint2(_14713, _14709 + (_14713 * 1664525u));
                    uint2 _14726 = _40331 ^ (_40331 >> uint2(16u));
                    uint2 _14740 = (uint2(_14583 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14742 = _14740.y;
                    uint _14746 = _14740.x + (_14742 * 1664525u);
                    uint2 _40332 = uint2(_14746, _14742 + (_14746 * 1664525u));
                    uint2 _14759 = _40332 ^ (_40332 >> uint2(16u));
                    uint _14761 = _14759.y;
                    uint _14765 = _14759.x + (_14761 * 1664525u);
                    uint2 _40333 = uint2(_14765, _14761 + (_14765 * 1664525u));
                    uint2 _14778 = _40333 ^ (_40333 >> uint2(16u));
                    uint2 _14792 = (uint2(_14583 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14794 = _14792.y;
                    uint _14798 = _14792.x + (_14794 * 1664525u);
                    uint2 _40334 = uint2(_14798, _14794 + (_14798 * 1664525u));
                    uint2 _14811 = _40334 ^ (_40334 >> uint2(16u));
                    uint _14813 = _14811.y;
                    uint _14817 = _14811.x + (_14813 * 1664525u);
                    uint2 _40335 = uint2(_14817, _14813 + (_14817 * 1664525u));
                    uint2 _14830 = _40335 ^ (_40335 >> uint2(16u));
                    float _14618 = _14591.x;
                    float2 _12423 = (_5202._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14850 = fract(_12423);
                    int2 _14853 = int2(floor(_12423));
                    float2 _14861 = (_14850 * _14850) * (float2(3.0) - (_14850 * 2.0));
                    uint2 _14906 = (uint2(_14853) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14908 = _14906.y;
                    uint _14912 = _14906.x + (_14908 * 1664525u);
                    uint2 _40336 = uint2(_14912, _14908 + (_14912 * 1664525u));
                    uint2 _14925 = _40336 ^ (_40336 >> uint2(16u));
                    uint _14927 = _14925.y;
                    uint _14931 = _14925.x + (_14927 * 1664525u);
                    uint2 _40337 = uint2(_14931, _14927 + (_14931 * 1664525u));
                    uint2 _14944 = _40337 ^ (_40337 >> uint2(16u));
                    uint2 _14958 = (uint2(_14853 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14960 = _14958.y;
                    uint _14964 = _14958.x + (_14960 * 1664525u);
                    uint2 _40338 = uint2(_14964, _14960 + (_14964 * 1664525u));
                    uint2 _14977 = _40338 ^ (_40338 >> uint2(16u));
                    uint _14979 = _14977.y;
                    uint _14983 = _14977.x + (_14979 * 1664525u);
                    uint2 _40339 = uint2(_14983, _14979 + (_14983 * 1664525u));
                    uint2 _14996 = _40339 ^ (_40339 >> uint2(16u));
                    uint2 _15010 = (uint2(_14853 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15012 = _15010.y;
                    uint _15016 = _15010.x + (_15012 * 1664525u);
                    uint2 _40340 = uint2(_15016, _15012 + (_15016 * 1664525u));
                    uint2 _15029 = _40340 ^ (_40340 >> uint2(16u));
                    uint _15031 = _15029.y;
                    uint _15035 = _15029.x + (_15031 * 1664525u);
                    uint2 _40341 = uint2(_15035, _15031 + (_15035 * 1664525u));
                    uint2 _15048 = _40341 ^ (_40341 >> uint2(16u));
                    uint2 _15062 = (uint2(_14853 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15064 = _15062.y;
                    uint _15068 = _15062.x + (_15064 * 1664525u);
                    uint2 _40342 = uint2(_15068, _15064 + (_15068 * 1664525u));
                    uint2 _15081 = _40342 ^ (_40342 >> uint2(16u));
                    uint _15083 = _15081.y;
                    uint _15087 = _15081.x + (_15083 * 1664525u);
                    uint2 _40343 = uint2(_15087, _15083 + (_15087 * 1664525u));
                    uint2 _15100 = _40343 ^ (_40343 >> uint2(16u));
                    float _14888 = _14861.x;
                    float2 _12429 = (_5202._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _15120 = fract(_12429);
                    int2 _15123 = int2(floor(_12429));
                    float2 _15131 = (_15120 * _15120) * (float2(3.0) - (_15120 * 2.0));
                    uint2 _15176 = (uint2(_15123) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15178 = _15176.y;
                    uint _15182 = _15176.x + (_15178 * 1664525u);
                    uint2 _40344 = uint2(_15182, _15178 + (_15182 * 1664525u));
                    uint2 _15195 = _40344 ^ (_40344 >> uint2(16u));
                    uint _15197 = _15195.y;
                    uint _15201 = _15195.x + (_15197 * 1664525u);
                    uint2 _40345 = uint2(_15201, _15197 + (_15201 * 1664525u));
                    uint2 _15214 = _40345 ^ (_40345 >> uint2(16u));
                    uint2 _15228 = (uint2(_15123 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15230 = _15228.y;
                    uint _15234 = _15228.x + (_15230 * 1664525u);
                    uint2 _40346 = uint2(_15234, _15230 + (_15234 * 1664525u));
                    uint2 _15247 = _40346 ^ (_40346 >> uint2(16u));
                    uint _15249 = _15247.y;
                    uint _15253 = _15247.x + (_15249 * 1664525u);
                    uint2 _40347 = uint2(_15253, _15249 + (_15253 * 1664525u));
                    uint2 _15266 = _40347 ^ (_40347 >> uint2(16u));
                    uint2 _15280 = (uint2(_15123 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15282 = _15280.y;
                    uint _15286 = _15280.x + (_15282 * 1664525u);
                    uint2 _40348 = uint2(_15286, _15282 + (_15286 * 1664525u));
                    uint2 _15299 = _40348 ^ (_40348 >> uint2(16u));
                    uint _15301 = _15299.y;
                    uint _15305 = _15299.x + (_15301 * 1664525u);
                    uint2 _40349 = uint2(_15305, _15301 + (_15305 * 1664525u));
                    uint2 _15318 = _40349 ^ (_40349 >> uint2(16u));
                    uint2 _15332 = (uint2(_15123 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15334 = _15332.y;
                    uint _15338 = _15332.x + (_15334 * 1664525u);
                    uint2 _40350 = uint2(_15338, _15334 + (_15338 * 1664525u));
                    uint2 _15351 = _40350 ^ (_40350 >> uint2(16u));
                    uint _15353 = _15351.y;
                    uint _15357 = _15351.x + (_15353 * 1664525u);
                    uint2 _40351 = uint2(_15357, _15353 + (_15357 * 1664525u));
                    uint2 _15370 = _40351 ^ (_40351 >> uint2(16u));
                    float _15158 = _15131.x;
                    float _12446 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_12391))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _12271))) * _12394) * _12276) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14944.x ^ _14944.y) >> 8u) * 5.9604644775390625e-08, float((_14996.x ^ _14996.y) >> 8u) * 5.9604644775390625e-08, _14888), mix(float((_15048.x ^ _15048.y) >> 8u) * 5.9604644775390625e-08, float((_15100.x ^ _15100.y) >> 8u) * 5.9604644775390625e-08, _14888), _14861.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_15214.x ^ _15214.y) >> 8u) * 5.9604644775390625e-08, float((_15266.x ^ _15266.y) >> 8u) * 5.9604644775390625e-08, _15158), mix(float((_15318.x ^ _15318.y) >> 8u) * 5.9604644775390625e-08, float((_15370.x ^ _15370.y) >> 8u) * 5.9604644775390625e-08, _15158), _15131.y)));
                    float3 _12451 = (_14225 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1241.sample(_1241Smplr, float2(_14273.x, _14273.y / _14249), gradient2d(_14236 * _14287, _14238 * _14287)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12391 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12391 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14674.x ^ _14674.y) >> 8u) * 5.9604644775390625e-08, float((_14726.x ^ _14726.y) >> 8u) * 5.9604644775390625e-08, _14618), mix(float((_14778.x ^ _14778.y) >> 8u) * 5.9604644775390625e-08, float((_14830.x ^ _14830.y) >> 8u) * 5.9604644775390625e-08, _14618), _14591.y))) * _12394) * _12276)));
                    float3 _12458 = mix(_12451, _12451 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12446));
                    float3 _12465 = mix(_12458, _12458 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_12300 * 0.89999997615814208984375));
                    float _12472 = _12165.x;
                    float _12473 = step(0.0, _12472);
                    float _12476 = step(_12472, 1.0);
                    float _12479 = _12165.y;
                    float _12480 = step(0.0, _12479);
                    float _12484 = step(_12479, 1.0);
                    float _12487 = fast::max(_12276 * 0.949999988079071044921875, _12300 * 0.550000011920928955078125) * (((_12473 * _12476) * _12480) * _12484);
                    float3 _38907;
                    float _38908;
                    if ((floor((float(int2(_1241.get_width(), _1241.get_height()).y) / float(int2(_1241.get_width(), _1241.get_height()).x)) + 0.5) > 2.5) && (_12243 > 0.00999999977648258209228515625))
                    {
                        float _12512 = ((mix(mix(_38899, _38901, _12205), mix(_38903, _38905, _12205), _12215) - 128.0) * 0.25) + (0.300000011920928955078125 * _12256);
                        float _12515 = fast::max(fwidth(_12512), 0.0199999995529651641845703125);
                        float _12540 = ((((smoothstep(-_12515, _12515, _12512) * smoothstep(0.0199999995529651641845703125, 0.25, _12243)) * _12473) * _12476) * _12480) * _12484;
                        float2 _12544 = (_5202._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _15386 = dfdx(_12544);
                        float2 _15388 = dfdy(_12544);
                        float2 _15392 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _15396 = _15392.x;
                        float _15399 = floor((_15392.y / _15396) + 0.5);
                        float _15415 = (0.5 * exp2(log2(fast::max(fast::max(length(_15386), length(_15388)) * _15396, 1.0)))) / _15396;
                        float2 _15423 = fast::clamp(fract(_12544), float2(_15415), float2(1.0 - _15415));
                        float2 _15437 = float2(1.0, 1.0 / _15399);
                        float2 _12554 = (_12309 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15456 = dfdx(_12554);
                        float2 _15458 = dfdy(_12554);
                        float2 _15462 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _15466 = _15462.x;
                        float _15469 = floor((_15462.y / _15466) + 0.5);
                        float _15485 = (0.5 * exp2(log2(fast::max(fast::max(length(_15456), length(_15458)) * _15466, 1.0)))) / _15466;
                        float2 _15493 = fast::clamp(fract(_12554), float2(_15485), float2(1.0 - _15485));
                        float2 _15507 = float2(1.0, 1.0 / _15469);
                        _38908 = fast::max(_12487 * (1.0 - _12540), _12540 * 0.9700000286102294921875);
                        _38907 = mix(_12465, (_1241.sample(_1241Smplr, float2(_15423.x, (_15423.y + 2.0) / _15399), gradient2d(_15386 * _15437, _15388 * _15437)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1241.sample(_1241Smplr, float2(_15493.x, (_15493.y + 2.0) / _15469), gradient2d(_15456 * _15507, _15458 * _15507)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1107._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12540));
                    }
                    else
                    {
                        _38908 = _12487;
                        _38907 = _12465;
                    }
                    float _12583 = _12217.w * 63.75;
                    float2 _12587 = (_5202._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15530 = fract(_12587);
                    int2 _15533 = int2(floor(_12587));
                    float2 _15541 = (_15530 * _15530) * (float2(3.0) - (_15530 * 2.0));
                    uint2 _15586 = (uint2(_15533) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15588 = _15586.y;
                    uint _15592 = _15586.x + (_15588 * 1664525u);
                    uint2 _40352 = uint2(_15592, _15588 + (_15592 * 1664525u));
                    uint2 _15605 = _40352 ^ (_40352 >> uint2(16u));
                    uint _15607 = _15605.y;
                    uint _15611 = _15605.x + (_15607 * 1664525u);
                    uint2 _40353 = uint2(_15611, _15607 + (_15611 * 1664525u));
                    uint2 _15624 = _40353 ^ (_40353 >> uint2(16u));
                    uint2 _15638 = (uint2(_15533 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15640 = _15638.y;
                    uint _15644 = _15638.x + (_15640 * 1664525u);
                    uint2 _40354 = uint2(_15644, _15640 + (_15644 * 1664525u));
                    uint2 _15657 = _40354 ^ (_40354 >> uint2(16u));
                    uint _15659 = _15657.y;
                    uint _15663 = _15657.x + (_15659 * 1664525u);
                    uint2 _40355 = uint2(_15663, _15659 + (_15663 * 1664525u));
                    uint2 _15676 = _40355 ^ (_40355 >> uint2(16u));
                    uint2 _15690 = (uint2(_15533 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15692 = _15690.y;
                    uint _15696 = _15690.x + (_15692 * 1664525u);
                    uint2 _40356 = uint2(_15696, _15692 + (_15696 * 1664525u));
                    uint2 _15709 = _40356 ^ (_40356 >> uint2(16u));
                    uint _15711 = _15709.y;
                    uint _15715 = _15709.x + (_15711 * 1664525u);
                    uint2 _40357 = uint2(_15715, _15711 + (_15715 * 1664525u));
                    uint2 _15728 = _40357 ^ (_40357 >> uint2(16u));
                    uint2 _15742 = (uint2(_15533 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15744 = _15742.y;
                    uint _15748 = _15742.x + (_15744 * 1664525u);
                    uint2 _40358 = uint2(_15748, _15744 + (_15748 * 1664525u));
                    uint2 _15761 = _40358 ^ (_40358 >> uint2(16u));
                    uint _15763 = _15761.y;
                    uint _15767 = _15761.x + (_15763 * 1664525u);
                    uint2 _40359 = uint2(_15767, _15763 + (_15767 * 1664525u));
                    uint2 _15780 = _40359 ^ (_40359 >> uint2(16u));
                    float _15568 = _15541.x;
                    float _12590 = (mix(mix(float((_15624.x ^ _15624.y) >> 8u) * 5.9604644775390625e-08, float((_15676.x ^ _15676.y) >> 8u) * 5.9604644775390625e-08, _15568), mix(float((_15728.x ^ _15728.y) >> 8u) * 5.9604644775390625e-08, float((_15780.x ^ _15780.y) >> 8u) * 5.9604644775390625e-08, _15568), _15541.y) - 0.5) * 1.60000002384185791015625;
                    float _12601 = (1.0 - smoothstep(1.0 + _12590, 3.0 + _12590, _12583)) * (1.0 - step(60.0, _12583));
                    float3 _12613 = fast::normalize(_5202._m1);
                    float2 _12617 = (_5202._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15800 = fract(_12617);
                    int2 _15803 = int2(floor(_12617));
                    float2 _15811 = (_15800 * _15800) * (float2(3.0) - (_15800 * 2.0));
                    uint2 _15856 = (uint2(_15803) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15858 = _15856.y;
                    uint _15862 = _15856.x + (_15858 * 1664525u);
                    uint2 _40360 = uint2(_15862, _15858 + (_15862 * 1664525u));
                    uint2 _15875 = _40360 ^ (_40360 >> uint2(16u));
                    uint _15877 = _15875.y;
                    uint _15881 = _15875.x + (_15877 * 1664525u);
                    uint2 _40361 = uint2(_15881, _15877 + (_15881 * 1664525u));
                    uint2 _15894 = _40361 ^ (_40361 >> uint2(16u));
                    uint2 _15908 = (uint2(_15803 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15910 = _15908.y;
                    uint _15914 = _15908.x + (_15910 * 1664525u);
                    uint2 _40362 = uint2(_15914, _15910 + (_15914 * 1664525u));
                    uint2 _15927 = _40362 ^ (_40362 >> uint2(16u));
                    uint _15929 = _15927.y;
                    uint _15933 = _15927.x + (_15929 * 1664525u);
                    uint2 _40363 = uint2(_15933, _15929 + (_15933 * 1664525u));
                    uint2 _15946 = _40363 ^ (_40363 >> uint2(16u));
                    uint2 _15960 = (uint2(_15803 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15962 = _15960.y;
                    uint _15966 = _15960.x + (_15962 * 1664525u);
                    uint2 _40364 = uint2(_15966, _15962 + (_15966 * 1664525u));
                    uint2 _15979 = _40364 ^ (_40364 >> uint2(16u));
                    uint _15981 = _15979.y;
                    uint _15985 = _15979.x + (_15981 * 1664525u);
                    uint2 _40365 = uint2(_15985, _15981 + (_15985 * 1664525u));
                    uint2 _15998 = _40365 ^ (_40365 >> uint2(16u));
                    uint2 _16012 = (uint2(_15803 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16014 = _16012.y;
                    uint _16018 = _16012.x + (_16014 * 1664525u);
                    uint2 _40366 = uint2(_16018, _16014 + (_16018 * 1664525u));
                    uint2 _16031 = _40366 ^ (_40366 >> uint2(16u));
                    uint _16033 = _16031.y;
                    uint _16037 = _16031.x + (_16033 * 1664525u);
                    uint2 _40367 = uint2(_16037, _16033 + (_16037 * 1664525u));
                    uint2 _16050 = _40367 ^ (_40367 >> uint2(16u));
                    float _15838 = _15811.x;
                    float2 _12624 = (_5202._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _16070 = fract(_12624);
                    int2 _16073 = int2(floor(_12624));
                    float2 _16081 = (_16070 * _16070) * (float2(3.0) - (_16070 * 2.0));
                    uint2 _16126 = (uint2(_16073) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16128 = _16126.y;
                    uint _16132 = _16126.x + (_16128 * 1664525u);
                    uint2 _40368 = uint2(_16132, _16128 + (_16132 * 1664525u));
                    uint2 _16145 = _40368 ^ (_40368 >> uint2(16u));
                    uint _16147 = _16145.y;
                    uint _16151 = _16145.x + (_16147 * 1664525u);
                    uint2 _40369 = uint2(_16151, _16147 + (_16151 * 1664525u));
                    uint2 _16164 = _40369 ^ (_40369 >> uint2(16u));
                    uint2 _16178 = (uint2(_16073 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16180 = _16178.y;
                    uint _16184 = _16178.x + (_16180 * 1664525u);
                    uint2 _40370 = uint2(_16184, _16180 + (_16184 * 1664525u));
                    uint2 _16197 = _40370 ^ (_40370 >> uint2(16u));
                    uint _16199 = _16197.y;
                    uint _16203 = _16197.x + (_16199 * 1664525u);
                    uint2 _40371 = uint2(_16203, _16199 + (_16203 * 1664525u));
                    uint2 _16216 = _40371 ^ (_40371 >> uint2(16u));
                    uint2 _16230 = (uint2(_16073 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16232 = _16230.y;
                    uint _16236 = _16230.x + (_16232 * 1664525u);
                    uint2 _40372 = uint2(_16236, _16232 + (_16236 * 1664525u));
                    uint2 _16249 = _40372 ^ (_40372 >> uint2(16u));
                    uint _16251 = _16249.y;
                    uint _16255 = _16249.x + (_16251 * 1664525u);
                    uint2 _40373 = uint2(_16255, _16251 + (_16255 * 1664525u));
                    uint2 _16268 = _40373 ^ (_40373 >> uint2(16u));
                    uint2 _16282 = (uint2(_16073 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16284 = _16282.y;
                    uint _16288 = _16282.x + (_16284 * 1664525u);
                    uint2 _40374 = uint2(_16288, _16284 + (_16288 * 1664525u));
                    uint2 _16301 = _40374 ^ (_40374 >> uint2(16u));
                    uint _16303 = _16301.y;
                    uint _16307 = _16301.x + (_16303 * 1664525u);
                    uint2 _40375 = uint2(_16307, _16303 + (_16307 * 1664525u));
                    uint2 _16320 = _40375 ^ (_40375 >> uint2(16u));
                    float _16108 = _16081.x;
                    float2 _12632 = (_5202._m0.xy * 9.0) + float2(71.0);
                    float2 _16340 = fract(_12632);
                    int2 _16343 = int2(floor(_12632));
                    float2 _16351 = (_16340 * _16340) * (float2(3.0) - (_16340 * 2.0));
                    uint2 _16396 = (uint2(_16343) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16398 = _16396.y;
                    uint _16402 = _16396.x + (_16398 * 1664525u);
                    uint2 _40376 = uint2(_16402, _16398 + (_16402 * 1664525u));
                    uint2 _16415 = _40376 ^ (_40376 >> uint2(16u));
                    uint _16417 = _16415.y;
                    uint _16421 = _16415.x + (_16417 * 1664525u);
                    uint2 _40377 = uint2(_16421, _16417 + (_16421 * 1664525u));
                    uint2 _16434 = _40377 ^ (_40377 >> uint2(16u));
                    uint2 _16448 = (uint2(_16343 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16450 = _16448.y;
                    uint _16454 = _16448.x + (_16450 * 1664525u);
                    uint2 _40378 = uint2(_16454, _16450 + (_16454 * 1664525u));
                    uint2 _16467 = _40378 ^ (_40378 >> uint2(16u));
                    uint _16469 = _16467.y;
                    uint _16473 = _16467.x + (_16469 * 1664525u);
                    uint2 _40379 = uint2(_16473, _16469 + (_16473 * 1664525u));
                    uint2 _16486 = _40379 ^ (_40379 >> uint2(16u));
                    uint2 _16500 = (uint2(_16343 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16502 = _16500.y;
                    uint _16506 = _16500.x + (_16502 * 1664525u);
                    uint2 _40380 = uint2(_16506, _16502 + (_16506 * 1664525u));
                    uint2 _16519 = _40380 ^ (_40380 >> uint2(16u));
                    uint _16521 = _16519.y;
                    uint _16525 = _16519.x + (_16521 * 1664525u);
                    uint2 _40381 = uint2(_16525, _16521 + (_16525 * 1664525u));
                    uint2 _16538 = _40381 ^ (_40381 >> uint2(16u));
                    uint2 _16552 = (uint2(_16343 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16554 = _16552.y;
                    uint _16558 = _16552.x + (_16554 * 1664525u);
                    uint2 _40382 = uint2(_16558, _16554 + (_16558 * 1664525u));
                    uint2 _16571 = _40382 ^ (_40382 >> uint2(16u));
                    uint _16573 = _16571.y;
                    uint _16577 = _16571.x + (_16573 * 1664525u);
                    uint2 _40383 = uint2(_16577, _16573 + (_16577 * 1664525u));
                    uint2 _16590 = _40383 ^ (_40383 >> uint2(16u));
                    float _16378 = _16351.x;
                    float _12636 = (((mix(mix(float((_15894.x ^ _15894.y) >> 8u) * 5.9604644775390625e-08, float((_15946.x ^ _15946.y) >> 8u) * 5.9604644775390625e-08, _15838), mix(float((_15998.x ^ _15998.y) >> 8u) * 5.9604644775390625e-08, float((_16050.x ^ _16050.y) >> 8u) * 5.9604644775390625e-08, _15838), _15811.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_16164.x ^ _16164.y) >> 8u) * 5.9604644775390625e-08, float((_16216.x ^ _16216.y) >> 8u) * 5.9604644775390625e-08, _16108), mix(float((_16268.x ^ _16268.y) >> 8u) * 5.9604644775390625e-08, float((_16320.x ^ _16320.y) >> 8u) * 5.9604644775390625e-08, _16108), _16081.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16434.x ^ _16434.y) >> 8u) * 5.9604644775390625e-08, float((_16486.x ^ _16486.y) >> 8u) * 5.9604644775390625e-08, _16378), mix(float((_16538.x ^ _16538.y) >> 8u) * 5.9604644775390625e-08, float((_16590.x ^ _16590.y) >> 8u) * 5.9604644775390625e-08, _16378), _16351.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12639 = _12613.z;
                    float _12642 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12639 + fast::clamp(_12636, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12646 = powr(abs(_12613.xy), float2(4.0));
                    float2 _12655 = _12646 / float2((_12646.x + _12646.y) + 9.9999997473787516355514526367188e-05);
                    float _12661 = _12655.x;
                    float _12662 = mix(_5202._m0.y, _5202._m0.x, _12661);
                    float2 _12673 = float2(_5202._m0.xz);
                    float2 _12674 = _12673 * 0.20000000298023223876953125;
                    float2 _16606 = dfdx(_12674);
                    float2 _16608 = dfdy(_12674);
                    float2 _16612 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _16616 = _16612.x;
                    float _16619 = floor((_16612.y / _16616) + 0.5);
                    float _16635 = (0.5 * exp2(log2(fast::max(fast::max(length(_16606), length(_16608)) * _16616, 1.0)))) / _16616;
                    float2 _16643 = fast::clamp(fract(_12674), float2(_16635), float2(1.0 - _16635));
                    float2 _16657 = float2(1.0, 1.0 / _16619);
                    float2 _12680 = float2(_5202._m0.yz);
                    float2 _12681 = _12680 * 0.20000000298023223876953125;
                    float2 _16676 = dfdx(_12681);
                    float2 _16678 = dfdy(_12681);
                    float2 _16682 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _16686 = _16682.x;
                    float _16689 = floor((_16682.y / _16686) + 0.5);
                    float _16705 = (0.5 * exp2(log2(fast::max(fast::max(length(_16676), length(_16678)) * _16686, 1.0)))) / _16686;
                    float2 _16713 = fast::clamp(fract(_12681), float2(_16705), float2(1.0 - _16705));
                    float2 _16727 = float2(1.0, 1.0 / _16689);
                    float3 _12685 = float3(_12661);
                    float2 _12688 = _5202._m0.xy * 0.20000000298023223876953125;
                    float2 _16746 = dfdx(_12688);
                    float2 _16748 = dfdy(_12688);
                    float2 _16752 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _16756 = _16752.x;
                    float _16759 = floor((_16752.y / _16756) + 0.5);
                    float _16775 = (0.5 * exp2(log2(fast::max(fast::max(length(_16746), length(_16748)) * _16756, 1.0)))) / _16756;
                    float2 _16783 = fast::clamp(fract(_12688), float2(_16775), float2(1.0 - _16775));
                    float2 _16797 = float2(1.0, 1.0 / _16759);
                    float3 _12691 = float3(smoothstep(0.5, 0.800000011920928955078125, _12639));
                    float2 _12700 = (_12673 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16816 = dfdx(_12700);
                    float2 _16818 = dfdy(_12700);
                    float2 _16822 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _16826 = _16822.x;
                    float _16829 = floor((_16822.y / _16826) + 0.5);
                    float _16845 = (0.5 * exp2(log2(fast::max(fast::max(length(_16816), length(_16818)) * _16826, 1.0)))) / _16826;
                    float2 _16853 = fast::clamp(fract(_12700), float2(_16845), float2(1.0 - _16845));
                    float2 _16867 = float2(1.0, 1.0 / _16829);
                    float2 _12709 = (_12680 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16886 = dfdx(_12709);
                    float2 _16888 = dfdy(_12709);
                    float2 _16892 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _16896 = _16892.x;
                    float _16899 = floor((_16892.y / _16896) + 0.5);
                    float _16915 = (0.5 * exp2(log2(fast::max(fast::max(length(_16886), length(_16888)) * _16896, 1.0)))) / _16896;
                    float2 _16923 = fast::clamp(fract(_12709), float2(_16915), float2(1.0 - _16915));
                    float2 _16937 = float2(1.0, 1.0 / _16899);
                    float2 _12718 = (_5202._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16956 = dfdx(_12718);
                    float2 _16958 = dfdy(_12718);
                    float2 _16962 = float2(int2(_1241.get_width(), _1241.get_height()));
                    float _16966 = _16962.x;
                    float _16969 = floor((_16962.y / _16966) + 0.5);
                    float _16985 = (0.5 * exp2(log2(fast::max(fast::max(length(_16956), length(_16958)) * _16966, 1.0)))) / _16966;
                    float2 _16993 = fast::clamp(fract(_12718), float2(_16985), float2(1.0 - _16985));
                    float2 _17007 = float2(1.0, 1.0 / _16969);
                    float2 _12726 = (_5202._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _17030 = fract(_12726);
                    int2 _17033 = int2(floor(_12726));
                    float2 _17041 = (_17030 * _17030) * (float2(3.0) - (_17030 * 2.0));
                    uint2 _17086 = (uint2(_17033) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17088 = _17086.y;
                    uint _17092 = _17086.x + (_17088 * 1664525u);
                    uint2 _40384 = uint2(_17092, _17088 + (_17092 * 1664525u));
                    uint2 _17105 = _40384 ^ (_40384 >> uint2(16u));
                    uint _17107 = _17105.y;
                    uint _17111 = _17105.x + (_17107 * 1664525u);
                    uint2 _40385 = uint2(_17111, _17107 + (_17111 * 1664525u));
                    uint2 _17124 = _40385 ^ (_40385 >> uint2(16u));
                    uint2 _17138 = (uint2(_17033 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17140 = _17138.y;
                    uint _17144 = _17138.x + (_17140 * 1664525u);
                    uint2 _40386 = uint2(_17144, _17140 + (_17144 * 1664525u));
                    uint2 _17157 = _40386 ^ (_40386 >> uint2(16u));
                    uint _17159 = _17157.y;
                    uint _17163 = _17157.x + (_17159 * 1664525u);
                    uint2 _40387 = uint2(_17163, _17159 + (_17163 * 1664525u));
                    uint2 _17176 = _40387 ^ (_40387 >> uint2(16u));
                    uint2 _17190 = (uint2(_17033 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17192 = _17190.y;
                    uint _17196 = _17190.x + (_17192 * 1664525u);
                    uint2 _40388 = uint2(_17196, _17192 + (_17196 * 1664525u));
                    uint2 _17209 = _40388 ^ (_40388 >> uint2(16u));
                    uint _17211 = _17209.y;
                    uint _17215 = _17209.x + (_17211 * 1664525u);
                    uint2 _40389 = uint2(_17215, _17211 + (_17215 * 1664525u));
                    uint2 _17228 = _40389 ^ (_40389 >> uint2(16u));
                    uint2 _17242 = (uint2(_17033 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17244 = _17242.y;
                    uint _17248 = _17242.x + (_17244 * 1664525u);
                    uint2 _40390 = uint2(_17248, _17244 + (_17248 * 1664525u));
                    uint2 _17261 = _40390 ^ (_40390 >> uint2(16u));
                    uint _17263 = _17261.y;
                    uint _17267 = _17261.x + (_17263 * 1664525u);
                    uint2 _40391 = uint2(_17267, _17263 + (_17267 * 1664525u));
                    uint2 _17280 = _40391 ^ (_40391 >> uint2(16u));
                    float _17068 = _17041.x;
                    float2 _12739 = (float2(_5202._m0.x + _5202._m0.y, _5202._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _17300 = fract(_12739);
                    int2 _17303 = int2(floor(_12739));
                    float2 _17311 = (_17300 * _17300) * (float2(3.0) - (_17300 * 2.0));
                    uint2 _17356 = (uint2(_17303) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17358 = _17356.y;
                    uint _17362 = _17356.x + (_17358 * 1664525u);
                    uint2 _40392 = uint2(_17362, _17358 + (_17362 * 1664525u));
                    uint2 _17375 = _40392 ^ (_40392 >> uint2(16u));
                    uint _17377 = _17375.y;
                    uint _17381 = _17375.x + (_17377 * 1664525u);
                    uint2 _40393 = uint2(_17381, _17377 + (_17381 * 1664525u));
                    uint2 _17394 = _40393 ^ (_40393 >> uint2(16u));
                    uint2 _17408 = (uint2(_17303 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17410 = _17408.y;
                    uint _17414 = _17408.x + (_17410 * 1664525u);
                    uint2 _40394 = uint2(_17414, _17410 + (_17414 * 1664525u));
                    uint2 _17427 = _40394 ^ (_40394 >> uint2(16u));
                    uint _17429 = _17427.y;
                    uint _17433 = _17427.x + (_17429 * 1664525u);
                    uint2 _40395 = uint2(_17433, _17429 + (_17433 * 1664525u));
                    uint2 _17446 = _40395 ^ (_40395 >> uint2(16u));
                    uint2 _17460 = (uint2(_17303 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17462 = _17460.y;
                    uint _17466 = _17460.x + (_17462 * 1664525u);
                    uint2 _40396 = uint2(_17466, _17462 + (_17466 * 1664525u));
                    uint2 _17479 = _40396 ^ (_40396 >> uint2(16u));
                    uint _17481 = _17479.y;
                    uint _17485 = _17479.x + (_17481 * 1664525u);
                    uint2 _40397 = uint2(_17485, _17481 + (_17485 * 1664525u));
                    uint2 _17498 = _40397 ^ (_40397 >> uint2(16u));
                    uint2 _17512 = (uint2(_17303 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17514 = _17512.y;
                    uint _17518 = _17512.x + (_17514 * 1664525u);
                    uint2 _40398 = uint2(_17518, _17514 + (_17518 * 1664525u));
                    uint2 _17531 = _40398 ^ (_40398 >> uint2(16u));
                    uint _17533 = _17531.y;
                    uint _17537 = _17531.x + (_17533 * 1664525u);
                    uint2 _40399 = uint2(_17537, _17533 + (_17537 * 1664525u));
                    uint2 _17550 = _40399 ^ (_40399 >> uint2(16u));
                    float _17338 = _17311.x;
                    float2 _12762 = float2(_12662 * 0.17000000178813934326171875, _5202._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17570 = fract(_12762);
                    int2 _17573 = int2(floor(_12762));
                    float2 _17581 = (_17570 * _17570) * (float2(3.0) - (_17570 * 2.0));
                    uint2 _17626 = (uint2(_17573) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17628 = _17626.y;
                    uint _17632 = _17626.x + (_17628 * 1664525u);
                    uint2 _40400 = uint2(_17632, _17628 + (_17632 * 1664525u));
                    uint2 _17645 = _40400 ^ (_40400 >> uint2(16u));
                    uint _17647 = _17645.y;
                    uint _17651 = _17645.x + (_17647 * 1664525u);
                    uint2 _40401 = uint2(_17651, _17647 + (_17651 * 1664525u));
                    uint2 _17664 = _40401 ^ (_40401 >> uint2(16u));
                    uint2 _17678 = (uint2(_17573 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17680 = _17678.y;
                    uint _17684 = _17678.x + (_17680 * 1664525u);
                    uint2 _40402 = uint2(_17684, _17680 + (_17684 * 1664525u));
                    uint2 _17697 = _40402 ^ (_40402 >> uint2(16u));
                    uint _17699 = _17697.y;
                    uint _17703 = _17697.x + (_17699 * 1664525u);
                    uint2 _40403 = uint2(_17703, _17699 + (_17703 * 1664525u));
                    uint2 _17716 = _40403 ^ (_40403 >> uint2(16u));
                    uint2 _17730 = (uint2(_17573 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17732 = _17730.y;
                    uint _17736 = _17730.x + (_17732 * 1664525u);
                    uint2 _40404 = uint2(_17736, _17732 + (_17736 * 1664525u));
                    uint2 _17749 = _40404 ^ (_40404 >> uint2(16u));
                    uint _17751 = _17749.y;
                    uint _17755 = _17749.x + (_17751 * 1664525u);
                    uint2 _40405 = uint2(_17755, _17751 + (_17755 * 1664525u));
                    uint2 _17768 = _40405 ^ (_40405 >> uint2(16u));
                    uint2 _17782 = (uint2(_17573 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17784 = _17782.y;
                    uint _17788 = _17782.x + (_17784 * 1664525u);
                    uint2 _40406 = uint2(_17788, _17784 + (_17788 * 1664525u));
                    uint2 _17801 = _40406 ^ (_40406 >> uint2(16u));
                    uint _17803 = _17801.y;
                    uint _17807 = _17801.x + (_17803 * 1664525u);
                    uint2 _40407 = uint2(_17807, _17803 + (_17807 * 1664525u));
                    uint2 _17820 = _40407 ^ (_40407 >> uint2(16u));
                    float _17608 = _17581.x;
                    float2 _12773 = float2(_12662 * 0.300000011920928955078125, 3.0);
                    float2 _17840 = fract(_12773);
                    int2 _17843 = int2(floor(_12773));
                    float2 _17851 = (_17840 * _17840) * (float2(3.0) - (_17840 * 2.0));
                    uint2 _17896 = (uint2(_17843) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17898 = _17896.y;
                    uint _17902 = _17896.x + (_17898 * 1664525u);
                    uint2 _40408 = uint2(_17902, _17898 + (_17902 * 1664525u));
                    uint2 _17915 = _40408 ^ (_40408 >> uint2(16u));
                    uint _17917 = _17915.y;
                    uint _17921 = _17915.x + (_17917 * 1664525u);
                    uint2 _40409 = uint2(_17921, _17917 + (_17921 * 1664525u));
                    uint2 _17934 = _40409 ^ (_40409 >> uint2(16u));
                    uint2 _17948 = (uint2(_17843 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17950 = _17948.y;
                    uint _17954 = _17948.x + (_17950 * 1664525u);
                    uint2 _40410 = uint2(_17954, _17950 + (_17954 * 1664525u));
                    uint2 _17967 = _40410 ^ (_40410 >> uint2(16u));
                    uint _17969 = _17967.y;
                    uint _17973 = _17967.x + (_17969 * 1664525u);
                    uint2 _40411 = uint2(_17973, _17969 + (_17973 * 1664525u));
                    uint2 _17986 = _40411 ^ (_40411 >> uint2(16u));
                    uint2 _18000 = (uint2(_17843 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18002 = _18000.y;
                    uint _18006 = _18000.x + (_18002 * 1664525u);
                    uint2 _40412 = uint2(_18006, _18002 + (_18006 * 1664525u));
                    uint2 _18019 = _40412 ^ (_40412 >> uint2(16u));
                    uint _18021 = _18019.y;
                    uint _18025 = _18019.x + (_18021 * 1664525u);
                    uint2 _40413 = uint2(_18025, _18021 + (_18025 * 1664525u));
                    uint2 _18038 = _40413 ^ (_40413 >> uint2(16u));
                    uint2 _18052 = (uint2(_17843 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18054 = _18052.y;
                    uint _18058 = _18052.x + (_18054 * 1664525u);
                    uint2 _40414 = uint2(_18058, _18054 + (_18058 * 1664525u));
                    uint2 _18071 = _40414 ^ (_40414 >> uint2(16u));
                    uint _18073 = _18071.y;
                    uint _18077 = _18071.x + (_18073 * 1664525u);
                    uint2 _40415 = uint2(_18077, _18073 + (_18077 * 1664525u));
                    uint2 _18090 = _40415 ^ (_40415 >> uint2(16u));
                    float _17878 = _17851.x;
                    float _12777 = fract(((_5202._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17664.x ^ _17664.y) >> 8u) * 5.9604644775390625e-08, float((_17716.x ^ _17716.y) >> 8u) * 5.9604644775390625e-08, _17608), mix(float((_17768.x ^ _17768.y) >> 8u) * 5.9604644775390625e-08, float((_17820.x ^ _17820.y) >> 8u) * 5.9604644775390625e-08, _17608), _17581.y))) + (0.5 * mix(mix(float((_17934.x ^ _17934.y) >> 8u) * 5.9604644775390625e-08, float((_17986.x ^ _17986.y) >> 8u) * 5.9604644775390625e-08, _17878), mix(float((_18038.x ^ _18038.y) >> 8u) * 5.9604644775390625e-08, float((_18090.x ^ _18090.y) >> 8u) * 5.9604644775390625e-08, _17878), _17851.y)));
                    float2 _12786 = float2(_12662 * 0.3300000131130218505859375, _5202._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _18110 = fract(_12786);
                    int2 _18113 = int2(floor(_12786));
                    float2 _18121 = (_18110 * _18110) * (float2(3.0) - (_18110 * 2.0));
                    uint2 _18166 = (uint2(_18113) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18168 = _18166.y;
                    uint _18172 = _18166.x + (_18168 * 1664525u);
                    uint2 _40416 = uint2(_18172, _18168 + (_18172 * 1664525u));
                    uint2 _18185 = _40416 ^ (_40416 >> uint2(16u));
                    uint _18187 = _18185.y;
                    uint _18191 = _18185.x + (_18187 * 1664525u);
                    uint2 _40417 = uint2(_18191, _18187 + (_18191 * 1664525u));
                    uint2 _18204 = _40417 ^ (_40417 >> uint2(16u));
                    uint2 _18218 = (uint2(_18113 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18220 = _18218.y;
                    uint _18224 = _18218.x + (_18220 * 1664525u);
                    uint2 _40418 = uint2(_18224, _18220 + (_18224 * 1664525u));
                    uint2 _18237 = _40418 ^ (_40418 >> uint2(16u));
                    uint _18239 = _18237.y;
                    uint _18243 = _18237.x + (_18239 * 1664525u);
                    uint2 _40419 = uint2(_18243, _18239 + (_18243 * 1664525u));
                    uint2 _18256 = _40419 ^ (_40419 >> uint2(16u));
                    uint2 _18270 = (uint2(_18113 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18272 = _18270.y;
                    uint _18276 = _18270.x + (_18272 * 1664525u);
                    uint2 _40420 = uint2(_18276, _18272 + (_18276 * 1664525u));
                    uint2 _18289 = _40420 ^ (_40420 >> uint2(16u));
                    uint _18291 = _18289.y;
                    uint _18295 = _18289.x + (_18291 * 1664525u);
                    uint2 _40421 = uint2(_18295, _18291 + (_18295 * 1664525u));
                    uint2 _18308 = _40421 ^ (_40421 >> uint2(16u));
                    uint2 _18322 = (uint2(_18113 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18324 = _18322.y;
                    uint _18328 = _18322.x + (_18324 * 1664525u);
                    uint2 _40422 = uint2(_18328, _18324 + (_18328 * 1664525u));
                    uint2 _18341 = _40422 ^ (_40422 >> uint2(16u));
                    uint _18343 = _18341.y;
                    uint _18347 = _18341.x + (_18343 * 1664525u);
                    uint2 _40423 = uint2(_18347, _18343 + (_18347 * 1664525u));
                    uint2 _18360 = _40423 ^ (_40423 >> uint2(16u));
                    float _18148 = _18121.x;
                    float2 _12814 = float2((_12662 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5202._m0.z), _5202._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _18380 = fract(_12814);
                    int2 _18383 = int2(floor(_12814));
                    float2 _18391 = (_18380 * _18380) * (float2(3.0) - (_18380 * 2.0));
                    uint2 _18436 = (uint2(_18383) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18438 = _18436.y;
                    uint _18442 = _18436.x + (_18438 * 1664525u);
                    uint2 _40424 = uint2(_18442, _18438 + (_18442 * 1664525u));
                    uint2 _18455 = _40424 ^ (_40424 >> uint2(16u));
                    uint _18457 = _18455.y;
                    uint _18461 = _18455.x + (_18457 * 1664525u);
                    uint2 _40425 = uint2(_18461, _18457 + (_18461 * 1664525u));
                    uint2 _18474 = _40425 ^ (_40425 >> uint2(16u));
                    uint2 _18488 = (uint2(_18383 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18490 = _18488.y;
                    uint _18494 = _18488.x + (_18490 * 1664525u);
                    uint2 _40426 = uint2(_18494, _18490 + (_18494 * 1664525u));
                    uint2 _18507 = _40426 ^ (_40426 >> uint2(16u));
                    uint _18509 = _18507.y;
                    uint _18513 = _18507.x + (_18509 * 1664525u);
                    uint2 _40427 = uint2(_18513, _18509 + (_18513 * 1664525u));
                    uint2 _18526 = _40427 ^ (_40427 >> uint2(16u));
                    uint2 _18540 = (uint2(_18383 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18542 = _18540.y;
                    uint _18546 = _18540.x + (_18542 * 1664525u);
                    uint2 _40428 = uint2(_18546, _18542 + (_18546 * 1664525u));
                    uint2 _18559 = _40428 ^ (_40428 >> uint2(16u));
                    uint _18561 = _18559.y;
                    uint _18565 = _18559.x + (_18561 * 1664525u);
                    uint2 _40429 = uint2(_18565, _18561 + (_18565 * 1664525u));
                    uint2 _18578 = _40429 ^ (_40429 >> uint2(16u));
                    uint2 _18592 = (uint2(_18383 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18594 = _18592.y;
                    uint _18598 = _18592.x + (_18594 * 1664525u);
                    uint2 _40430 = uint2(_18598, _18594 + (_18598 * 1664525u));
                    uint2 _18611 = _40430 ^ (_40430 >> uint2(16u));
                    uint _18613 = _18611.y;
                    uint _18617 = _18611.x + (_18613 * 1664525u);
                    uint2 _40431 = uint2(_18617, _18613 + (_18617 * 1664525u));
                    uint2 _18630 = _40431 ^ (_40431 >> uint2(16u));
                    float _18418 = _18391.x;
                    float2 _12828 = float2(_12662 * 2.099999904632568359375, _5202._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18650 = fract(_12828);
                    int2 _18653 = int2(floor(_12828));
                    float2 _18661 = (_18650 * _18650) * (float2(3.0) - (_18650 * 2.0));
                    uint2 _18706 = (uint2(_18653) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18708 = _18706.y;
                    uint _18712 = _18706.x + (_18708 * 1664525u);
                    uint2 _40432 = uint2(_18712, _18708 + (_18712 * 1664525u));
                    uint2 _18725 = _40432 ^ (_40432 >> uint2(16u));
                    uint _18727 = _18725.y;
                    uint _18731 = _18725.x + (_18727 * 1664525u);
                    uint2 _40433 = uint2(_18731, _18727 + (_18731 * 1664525u));
                    uint2 _18744 = _40433 ^ (_40433 >> uint2(16u));
                    uint2 _18758 = (uint2(_18653 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18760 = _18758.y;
                    uint _18764 = _18758.x + (_18760 * 1664525u);
                    uint2 _40434 = uint2(_18764, _18760 + (_18764 * 1664525u));
                    uint2 _18777 = _40434 ^ (_40434 >> uint2(16u));
                    uint _18779 = _18777.y;
                    uint _18783 = _18777.x + (_18779 * 1664525u);
                    uint2 _40435 = uint2(_18783, _18779 + (_18783 * 1664525u));
                    uint2 _18796 = _40435 ^ (_40435 >> uint2(16u));
                    uint2 _18810 = (uint2(_18653 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18812 = _18810.y;
                    uint _18816 = _18810.x + (_18812 * 1664525u);
                    uint2 _40436 = uint2(_18816, _18812 + (_18816 * 1664525u));
                    uint2 _18829 = _40436 ^ (_40436 >> uint2(16u));
                    uint _18831 = _18829.y;
                    uint _18835 = _18829.x + (_18831 * 1664525u);
                    uint2 _40437 = uint2(_18835, _18831 + (_18835 * 1664525u));
                    uint2 _18848 = _40437 ^ (_40437 >> uint2(16u));
                    uint2 _18862 = (uint2(_18653 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18864 = _18862.y;
                    uint _18868 = _18862.x + (_18864 * 1664525u);
                    uint2 _40438 = uint2(_18868, _18864 + (_18868 * 1664525u));
                    uint2 _18881 = _40438 ^ (_40438 >> uint2(16u));
                    uint _18883 = _18881.y;
                    uint _18887 = _18881.x + (_18883 * 1664525u);
                    uint2 _40439 = uint2(_18887, _18883 + (_18887 * 1664525u));
                    uint2 _18900 = _40439 ^ (_40439 >> uint2(16u));
                    float _18688 = _18661.x;
                    float3 _12838 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1241.sample(_1241Smplr, float2(_16643.x, (_16643.y + 1.0) / _16619), gradient2d(_16606 * _16657, _16608 * _16657)).xyz, _1241.sample(_1241Smplr, float2(_16713.x, (_16713.y + 1.0) / _16689), gradient2d(_16676 * _16727, _16678 * _16727)).xyz, _12685), _1241.sample(_1241Smplr, float2(_16783.x, (_16783.y + 1.0) / _16759), gradient2d(_16746 * _16797, _16748 * _16797)).xyz, _12691), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1241.sample(_1241Smplr, float2(_16853.x, (_16853.y + 1.0) / _16829), gradient2d(_16816 * _16867, _16818 * _16867)).xyz, _1241.sample(_1241Smplr, float2(_16923.x, (_16923.y + 1.0) / _16899), gradient2d(_16886 * _16937, _16888 * _16937)).xyz, _12685), _1241.sample(_1241Smplr, float2(_16993.x, (_16993.y + 1.0) / _16969), gradient2d(_16956 * _17007, _16958 * _17007)).xyz, _12691), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12777) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12777))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12777) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_18204.x ^ _18204.y) >> 8u) * 5.9604644775390625e-08, float((_18256.x ^ _18256.y) >> 8u) * 5.9604644775390625e-08, _18148), mix(float((_18308.x ^ _18308.y) >> 8u) * 5.9604644775390625e-08, float((_18360.x ^ _18360.y) >> 8u) * 5.9604644775390625e-08, _18148), _18121.y)))));
                    float _12843 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18474.x ^ _18474.y) >> 8u) * 5.9604644775390625e-08, float((_18526.x ^ _18526.y) >> 8u) * 5.9604644775390625e-08, _18418), mix(float((_18578.x ^ _18578.y) >> 8u) * 5.9604644775390625e-08, float((_18630.x ^ _18630.y) >> 8u) * 5.9604644775390625e-08, _18418), _18391.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18744.x ^ _18744.y) >> 8u) * 5.9604644775390625e-08, float((_18796.x ^ _18796.y) >> 8u) * 5.9604644775390625e-08, _18688), mix(float((_18848.x ^ _18848.y) >> 8u) * 5.9604644775390625e-08, float((_18900.x ^ _18900.y) >> 8u) * 5.9604644775390625e-08, _18688), _18661.y) - 0.5))));
                    float _12848 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_17124.x ^ _17124.y) >> 8u) * 5.9604644775390625e-08, float((_17176.x ^ _17176.y) >> 8u) * 5.9604644775390625e-08, _17068), mix(float((_17228.x ^ _17228.y) >> 8u) * 5.9604644775390625e-08, float((_17280.x ^ _17280.y) >> 8u) * 5.9604644775390625e-08, _17068), _17041.y)) + (0.4000000059604644775390625 * mix(mix(float((_17394.x ^ _17394.y) >> 8u) * 5.9604644775390625e-08, float((_17446.x ^ _17446.y) >> 8u) * 5.9604644775390625e-08, _17338), mix(float((_17498.x ^ _17498.y) >> 8u) * 5.9604644775390625e-08, float((_17550.x ^ _17550.y) >> 8u) * 5.9604644775390625e-08, _17338), _17311.y)));
                    float4 _11950 = float4(mix(mix(_38907, _14225 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12601)), ((_12838 * (1.0 - _12843)) * (0.800000011920928955078125 + _12848)) / fast::max(_1107._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12642)), fast::max(fast::max(_38908, _12601 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12642))) * select(_5202._m8, _1107._m0, bool4((_1107._m30 & 8) != 0));
                    float4 _38926;
                    if (_11921)
                    {
                        float4 _35479 = _11950;
                        _35479.w = _11950.w * (1.0 - smoothstep(_1107._m23, _1107._m24, _5459));
                        _38926 = _35479;
                    }
                    else
                    {
                        _38926 = _11950;
                    }
                    if ((isunordered(_38926.w, 0.0040000001899898052215576171875) || _38926.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11998 = mix(powr(fast::max((powr(fast::max(_38926.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5520, float3(_1107._m18))) + (_38822 * _1107._m18), float3(0.0)), float3(0.4545454680919647216796875)), _386._m6.xyz, _5573);
                    float3 _39019;
                    if (_5587)
                    {
                        float3 _18933 = fast::normalize(_5202._m0 + _11415);
                        float4 _18967 = _978.sample(_978Smplr, float3(-_18933.x, _18933.yz));
                        float _18990 = fast::max(dot(_18933, _386._m31.xyz), 0.0);
                        float _18994 = 1.0 - abs(_18933.z);
                        float _39018;
                        do
                        {
                            if (_386._m7.z <= 0.0)
                            {
                                _39018 = 0.0;
                                break;
                            }
                            float3 _19049 = fast::normalize(_18933);
                            float _19051 = _19049.z;
                            float _39017;
                            if (_19051 > 0.0)
                            {
                                _39017 = fast::clamp((fast::max(_386._m35 - _11368, 0.0) + (_386._m37 * exp((-fast::max(fast::max(_11368, _386._m35) - _386._m35, 0.0)) / _386._m37))) / (_19051 * _386._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _39017 = 1.0;
                            }
                            _39018 = (_11341 * (1.0 - smoothstep(0.0, _386._m7.z, _19051))) * mix(_39017, 1.0, _386._m36);
                            break;
                        } while(false);
                        _39019 = mix(_11998, mix((_18967.xyz * _386._m30.xyz) + (_386._m33.xyz * ((((((_18990 * _18990) * _18990) * _18990) * _18994) * _18994) + (0.5 * powr(_18990, 64.0)))), _386._m6.xyz, float3(fast::max(_39018, _386._m6.w * _386._m30.w))), float3(_38886));
                    }
                    else
                    {
                        _39019 = _11998;
                    }
                    float4 _12010 = out.m_5234;
                    float3 _12016 = mix(_12010.xyz, _39019, float3(_38926.w));
                    out.m_5234.x = _12016.x;
                    out.m_5234.y = _12016.y;
                    out.m_5234.z = _12016.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5621 = (_1107._m13 & 6291456) != 0;
            bool _5627;
            if (_5621)
            {
                _5627 = _4383._m2 >= 0;
            }
            else
            {
                _5627 = _5621;
            }
            bool _5635;
            if (_5627)
            {
                _5635 = _4383._m3 != 0;
            }
            else
            {
                _5635 = _5627;
            }
            float2 _37441;
            if (_5627)
            {
                _37441 = gl_FragCoord.xy / float2(_386._m0.zw);
            }
            else
            {
                _37441 = _37438;
            }
            float2 _37448;
            if (_5635)
            {
                float2 _35491 = _37441;
                _35491.x = 1.0 - _37441.x;
                _37448 = _35491;
            }
            else
            {
                _37448 = _37441;
            }
            bool _5667;
            if (_5627)
            {
                _5667 = (_1107._m13 & 16384) == 16384;
            }
            else
            {
                _5667 = _5627;
            }
            float2 _37449;
            if (_5667)
            {
                float3 _5673 = fast::normalize(_5202._m3);
                float3 _19136 = float3(_37438, 1.0);
                float4 _19137 = _1083.sample(_1083Smplr, _19136.xy, uint(rint(_19136.z)));
                float2 _5705 = (fast::normalize(float3x3(_5202._m4, _5202._m5, _5673) * (((_19137.xyz * 2.0) - float3(1.0)) * float3(_1107._m9, _1107._m9, 1.0))) - _5673).xy * _1107._m22;
                float _5708 = -_5705.y;
                float2 _35494 = _5705;
                _35494.y = _5708;
                float2 _37445;
                if (_5635)
                {
                    _37445 = float2(-_5705.x, _5708);
                }
                else
                {
                    _37445 = _35494;
                }
                _37449 = _37448 + _37445;
            }
            else
            {
                _37449 = _37448;
            }
            float4 _37470;
            if (_5627)
            {
                float3 _5730 = float3(_37449, float(_4383._m2));
                _37470 = float4(_5436.sample(_5436Smplr, _5730.xy, uint(rint(_5730.z))).xyz, 1.0);
            }
            else
            {
                float4 _37471;
                if ((_1107._m13 & 33554432) == 33554432)
                {
                    float3 _19207 = transpose(float3x3(_386._m2[0].xyz, _386._m2[1].xyz, _386._m2[2].xyz)) * _386._m2[3].xyz;
                    float3 _19208 = -_19207;
                    float3 _19163 = fast::normalize(_5202._m0 + _19207);
                    float3 _19168 = faceforward(fast::normalize(_5202._m1), _19163, _5202._m1);
                    float _19173 = fast::clamp(1.0 + dot(_19168, _19163), 0.0, 1.0);
                    float3 _19176 = reflect(_19163, _19168);
                    float4 _19224 = _978.sample(_978Smplr, float3(-_19176.x, _19176.yz));
                    float _19247 = fast::max(dot(_19176, _386._m31.xyz), 0.0);
                    float _19251 = 1.0 - abs(_19176.z);
                    float _37469;
                    do
                    {
                        if (_386._m7.z <= 0.0)
                        {
                            _37469 = 0.0;
                            break;
                        }
                        float3 _19306 = fast::normalize(_19176);
                        float _19308 = _19306.z;
                        float _37468;
                        if (_19308 > 0.0)
                        {
                            float _19312 = _19208.z;
                            _37468 = fast::clamp((fast::max(_386._m35 - _19312, 0.0) + (_386._m37 * exp((-fast::max(fast::max(_19312, _386._m35) - _386._m35, 0.0)) / _386._m37))) / (_19308 * _386._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37468 = 1.0;
                        }
                        _37469 = ((_386._m6.w * _386._m34) * (1.0 - smoothstep(0.0, _386._m7.z, _19308))) * mix(_37468, 1.0, _386._m36);
                        break;
                    } while(false);
                    float3 _19235 = mix((_19224.xyz * _386._m30.xyz) + (_386._m33.xyz * ((((((_19247 * _19247) * _19247) * _19247) * _19251) * _19251) + (0.5 * powr(_19247, 64.0)))), _386._m6.xyz, float3(fast::max(_37469, _386._m6.w * _386._m30.w)));
                    _37471 = float4(_19235, mix(0.07999999821186065673828125, 1.0, (((_19173 * _19173) * _19173) * _19173) * _19173));
                }
                else
                {
                    float4 _37472;
                    if ((_1107._m13 & 67108864) == 67108864)
                    {
                        bool _5764 = (_1107._m13 & 16777216) == 16777216;
                        bool _5772;
                        if (_5764)
                        {
                            _5772 = _5459 >= _1107._m24;
                        }
                        else
                        {
                            _5772 = _5764;
                        }
                        if (_5772)
                        {
                            out.m_5234 = float4(0.0);
                            break;
                        }
                        float2 _19526 = float2(_5202._m0.x - _1107._m27, _1107._m28 - _5202._m0.y) * _1107._m29;
                        float2 _19530 = fast::clamp(_19526, float2(0.0), float2(1.0));
                        float2 _19538 = (_19530 * float2(int2(_1245.get_width(), _1245.get_height()))) - float2(0.5);
                        int2 _19541 = int2(floor(_19538));
                        float2 _19543 = fract(_19538);
                        float4 _20249 = _1245.read(uint2(clamp(_19541, int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                        float _20252 = _20249.z * 255.0;
                        bool _20253 = _20252 > 254.5;
                        bool _20260;
                        if (_20253)
                        {
                            _20260 = (_20249.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20260 = _20253;
                        }
                        float _37458;
                        if (_20260)
                        {
                            _37458 = _20249.x * 255.0;
                        }
                        else
                        {
                            _37458 = _20252;
                        }
                        float4 _37459;
                        if (_20260)
                        {
                            _37459 = float4(0.0, 0.0, 0.0, _20249.w);
                        }
                        else
                        {
                            _37459 = _20249;
                        }
                        float4 _20300 = _1245.read(uint2(clamp(_19541 + int2(1, 0), int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                        float _20303 = _20300.z * 255.0;
                        bool _20304 = _20303 > 254.5;
                        bool _20311;
                        if (_20304)
                        {
                            _20311 = (_20300.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20311 = _20304;
                        }
                        float _37460;
                        if (_20311)
                        {
                            _37460 = _20300.x * 255.0;
                        }
                        else
                        {
                            _37460 = _20303;
                        }
                        float4 _37461;
                        if (_20311)
                        {
                            _37461 = float4(0.0, 0.0, 0.0, _20300.w);
                        }
                        else
                        {
                            _37461 = _20300;
                        }
                        float4 _20351 = _1245.read(uint2(clamp(_19541 + int2(0, 1), int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                        float _20354 = _20351.z * 255.0;
                        bool _20355 = _20354 > 254.5;
                        bool _20362;
                        if (_20355)
                        {
                            _20362 = (_20351.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20362 = _20355;
                        }
                        float _37462;
                        if (_20362)
                        {
                            _37462 = _20351.x * 255.0;
                        }
                        else
                        {
                            _37462 = _20354;
                        }
                        float4 _37463;
                        if (_20362)
                        {
                            _37463 = float4(0.0, 0.0, 0.0, _20351.w);
                        }
                        else
                        {
                            _37463 = _20351;
                        }
                        float4 _20402 = _1245.read(uint2(clamp(_19541 + int2(1), int2(0), int2(_1245.get_width(), _1245.get_height()) - int2(1))), 0);
                        float _20405 = _20402.z * 255.0;
                        bool _20406 = _20405 > 254.5;
                        bool _20413;
                        if (_20406)
                        {
                            _20413 = (_20402.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20413 = _20406;
                        }
                        float _37464;
                        if (_20413)
                        {
                            _37464 = _20402.x * 255.0;
                        }
                        else
                        {
                            _37464 = _20405;
                        }
                        float4 _37465;
                        if (_20413)
                        {
                            _37465 = float4(0.0, 0.0, 0.0, _20402.w);
                        }
                        else
                        {
                            _37465 = _20402;
                        }
                        float _19566 = _19543.x;
                        float4 _19567 = float4(_19566);
                        float _19576 = _19543.y;
                        float4 _19578 = mix(mix(_37459, _37461, _19567), mix(_37463, _37465, _19567), float4(_19576));
                        float _19604 = mix(mix(float(_20260), float(_20311), _19566), mix(float(_20362), float(_20413), _19566), _19576);
                        float2 _19606 = _5202._m0.xy * 1.7000000476837158203125;
                        float2 _20451 = fract(_19606);
                        int2 _20454 = int2(floor(_19606));
                        float2 _20462 = (_20451 * _20451) * (float2(3.0) - (_20451 * 2.0));
                        uint2 _20507 = (uint2(_20454) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20509 = _20507.y;
                        uint _20513 = _20507.x + (_20509 * 1664525u);
                        uint2 _40065 = uint2(_20513, _20509 + (_20513 * 1664525u));
                        uint2 _20526 = _40065 ^ (_40065 >> uint2(16u));
                        uint _20528 = _20526.y;
                        uint _20532 = _20526.x + (_20528 * 1664525u);
                        uint2 _40066 = uint2(_20532, _20528 + (_20532 * 1664525u));
                        uint2 _20545 = _40066 ^ (_40066 >> uint2(16u));
                        uint2 _20559 = (uint2(_20454 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20561 = _20559.y;
                        uint _20565 = _20559.x + (_20561 * 1664525u);
                        uint2 _40067 = uint2(_20565, _20561 + (_20565 * 1664525u));
                        uint2 _20578 = _40067 ^ (_40067 >> uint2(16u));
                        uint _20580 = _20578.y;
                        uint _20584 = _20578.x + (_20580 * 1664525u);
                        uint2 _40068 = uint2(_20584, _20580 + (_20584 * 1664525u));
                        uint2 _20597 = _40068 ^ (_40068 >> uint2(16u));
                        uint2 _20611 = (uint2(_20454 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20613 = _20611.y;
                        uint _20617 = _20611.x + (_20613 * 1664525u);
                        uint2 _40069 = uint2(_20617, _20613 + (_20617 * 1664525u));
                        uint2 _20630 = _40069 ^ (_40069 >> uint2(16u));
                        uint _20632 = _20630.y;
                        uint _20636 = _20630.x + (_20632 * 1664525u);
                        uint2 _40070 = uint2(_20636, _20632 + (_20636 * 1664525u));
                        uint2 _20649 = _40070 ^ (_40070 >> uint2(16u));
                        uint2 _20663 = (uint2(_20454 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20665 = _20663.y;
                        uint _20669 = _20663.x + (_20665 * 1664525u);
                        uint2 _40071 = uint2(_20669, _20665 + (_20669 * 1664525u));
                        uint2 _20682 = _40071 ^ (_40071 >> uint2(16u));
                        uint _20684 = _20682.y;
                        uint _20688 = _20682.x + (_20684 * 1664525u);
                        uint2 _40072 = uint2(_20688, _20684 + (_20688 * 1664525u));
                        uint2 _20701 = _40072 ^ (_40072 >> uint2(16u));
                        float _20489 = _20462.x;
                        float2 _19613 = (_5202._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20721 = fract(_19613);
                        int2 _20724 = int2(floor(_19613));
                        float2 _20732 = (_20721 * _20721) * (float2(3.0) - (_20721 * 2.0));
                        uint2 _20777 = (uint2(_20724) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20779 = _20777.y;
                        uint _20783 = _20777.x + (_20779 * 1664525u);
                        uint2 _40073 = uint2(_20783, _20779 + (_20783 * 1664525u));
                        uint2 _20796 = _40073 ^ (_40073 >> uint2(16u));
                        uint _20798 = _20796.y;
                        uint _20802 = _20796.x + (_20798 * 1664525u);
                        uint2 _40074 = uint2(_20802, _20798 + (_20802 * 1664525u));
                        uint2 _20815 = _40074 ^ (_40074 >> uint2(16u));
                        uint2 _20829 = (uint2(_20724 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20831 = _20829.y;
                        uint _20835 = _20829.x + (_20831 * 1664525u);
                        uint2 _40075 = uint2(_20835, _20831 + (_20835 * 1664525u));
                        uint2 _20848 = _40075 ^ (_40075 >> uint2(16u));
                        uint _20850 = _20848.y;
                        uint _20854 = _20848.x + (_20850 * 1664525u);
                        uint2 _40076 = uint2(_20854, _20850 + (_20854 * 1664525u));
                        uint2 _20867 = _40076 ^ (_40076 >> uint2(16u));
                        uint2 _20881 = (uint2(_20724 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20883 = _20881.y;
                        uint _20887 = _20881.x + (_20883 * 1664525u);
                        uint2 _40077 = uint2(_20887, _20883 + (_20887 * 1664525u));
                        uint2 _20900 = _40077 ^ (_40077 >> uint2(16u));
                        uint _20902 = _20900.y;
                        uint _20906 = _20900.x + (_20902 * 1664525u);
                        uint2 _40078 = uint2(_20906, _20902 + (_20906 * 1664525u));
                        uint2 _20919 = _40078 ^ (_40078 >> uint2(16u));
                        uint2 _20933 = (uint2(_20724 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20935 = _20933.y;
                        uint _20939 = _20933.x + (_20935 * 1664525u);
                        uint2 _40079 = uint2(_20939, _20935 + (_20939 * 1664525u));
                        uint2 _20952 = _40079 ^ (_40079 >> uint2(16u));
                        uint _20954 = _20952.y;
                        uint _20958 = _20952.x + (_20954 * 1664525u);
                        uint2 _40080 = uint2(_20958, _20954 + (_20958 * 1664525u));
                        uint2 _20971 = _40080 ^ (_40080 >> uint2(16u));
                        float _20759 = _20732.x;
                        float _19617 = ((mix(mix(float((_20545.x ^ _20545.y) >> 8u) * 5.9604644775390625e-08, float((_20597.x ^ _20597.y) >> 8u) * 5.9604644775390625e-08, _20489), mix(float((_20649.x ^ _20649.y) >> 8u) * 5.9604644775390625e-08, float((_20701.x ^ _20701.y) >> 8u) * 5.9604644775390625e-08, _20489), _20462.y) - 0.5) * 0.5) + ((mix(mix(float((_20815.x ^ _20815.y) >> 8u) * 5.9604644775390625e-08, float((_20867.x ^ _20867.y) >> 8u) * 5.9604644775390625e-08, _20759), mix(float((_20919.x ^ _20919.y) >> 8u) * 5.9604644775390625e-08, float((_20971.x ^ _20971.y) >> 8u) * 5.9604644775390625e-08, _20759), _20732.y) - 0.5) * 0.89999997615814208984375);
                        float _19622 = ((_19578.z * 255.0) - 128.0) * 0.25;
                        float _19625 = _19622 + _19617;
                        float _19627 = fwidth(_19625);
                        float _19628 = fast::max(_19627, 0.0199999995529651641845703125);
                        float _19632 = _19578.x * 15.9375;
                        float _19637 = smoothstep(-_19628, _19628, _19625);
                        float2 _19641 = (_5202._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20991 = fract(_19641);
                        int2 _20994 = int2(floor(_19641));
                        float2 _21002 = (_20991 * _20991) * (float2(3.0) - (_20991 * 2.0));
                        uint2 _21047 = (uint2(_20994) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21049 = _21047.y;
                        uint _21053 = _21047.x + (_21049 * 1664525u);
                        uint2 _40083 = uint2(_21053, _21049 + (_21053 * 1664525u));
                        uint2 _21066 = _40083 ^ (_40083 >> uint2(16u));
                        uint _21068 = _21066.y;
                        uint _21072 = _21066.x + (_21068 * 1664525u);
                        uint2 _40084 = uint2(_21072, _21068 + (_21072 * 1664525u));
                        uint2 _21085 = _40084 ^ (_40084 >> uint2(16u));
                        uint2 _21099 = (uint2(_20994 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21101 = _21099.y;
                        uint _21105 = _21099.x + (_21101 * 1664525u);
                        uint2 _40085 = uint2(_21105, _21101 + (_21105 * 1664525u));
                        uint2 _21118 = _40085 ^ (_40085 >> uint2(16u));
                        uint _21120 = _21118.y;
                        uint _21124 = _21118.x + (_21120 * 1664525u);
                        uint2 _40086 = uint2(_21124, _21120 + (_21124 * 1664525u));
                        uint2 _21137 = _40086 ^ (_40086 >> uint2(16u));
                        uint2 _21151 = (uint2(_20994 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21153 = _21151.y;
                        uint _21157 = _21151.x + (_21153 * 1664525u);
                        uint2 _40087 = uint2(_21157, _21153 + (_21157 * 1664525u));
                        uint2 _21170 = _40087 ^ (_40087 >> uint2(16u));
                        uint _21172 = _21170.y;
                        uint _21176 = _21170.x + (_21172 * 1664525u);
                        uint2 _40088 = uint2(_21176, _21172 + (_21176 * 1664525u));
                        uint2 _21189 = _40088 ^ (_40088 >> uint2(16u));
                        uint2 _21203 = (uint2(_20994 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21205 = _21203.y;
                        uint _21209 = _21203.x + (_21205 * 1664525u);
                        uint2 _40089 = uint2(_21209, _21205 + (_21209 * 1664525u));
                        uint2 _21222 = _40089 ^ (_40089 >> uint2(16u));
                        uint _21224 = _21222.y;
                        uint _21228 = _21222.x + (_21224 * 1664525u);
                        uint2 _40090 = uint2(_21228, _21224 + (_21228 * 1664525u));
                        uint2 _21241 = _40090 ^ (_40090 >> uint2(16u));
                        float _21029 = _21002.x;
                        float _21038 = mix(mix(float((_21085.x ^ _21085.y) >> 8u) * 5.9604644775390625e-08, float((_21137.x ^ _21137.y) >> 8u) * 5.9604644775390625e-08, _21029), mix(float((_21189.x ^ _21189.y) >> 8u) * 5.9604644775390625e-08, float((_21241.x ^ _21241.y) >> 8u) * 5.9604644775390625e-08, _21029), _21002.y);
                        float2 _19657 = (_5202._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _21261 = fract(_19657);
                        int2 _21264 = int2(floor(_19657));
                        float2 _21272 = (_21261 * _21261) * (float2(3.0) - (_21261 * 2.0));
                        uint2 _21317 = (uint2(_21264) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21319 = _21317.y;
                        uint _21323 = _21317.x + (_21319 * 1664525u);
                        uint2 _40091 = uint2(_21323, _21319 + (_21323 * 1664525u));
                        uint2 _21336 = _40091 ^ (_40091 >> uint2(16u));
                        uint _21338 = _21336.y;
                        uint _21342 = _21336.x + (_21338 * 1664525u);
                        uint2 _40092 = uint2(_21342, _21338 + (_21342 * 1664525u));
                        uint2 _21355 = _40092 ^ (_40092 >> uint2(16u));
                        uint2 _21369 = (uint2(_21264 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21371 = _21369.y;
                        uint _21375 = _21369.x + (_21371 * 1664525u);
                        uint2 _40093 = uint2(_21375, _21371 + (_21375 * 1664525u));
                        uint2 _21388 = _40093 ^ (_40093 >> uint2(16u));
                        uint _21390 = _21388.y;
                        uint _21394 = _21388.x + (_21390 * 1664525u);
                        uint2 _40094 = uint2(_21394, _21390 + (_21394 * 1664525u));
                        uint2 _21407 = _40094 ^ (_40094 >> uint2(16u));
                        uint2 _21421 = (uint2(_21264 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21423 = _21421.y;
                        uint _21427 = _21421.x + (_21423 * 1664525u);
                        uint2 _40095 = uint2(_21427, _21423 + (_21427 * 1664525u));
                        uint2 _21440 = _40095 ^ (_40095 >> uint2(16u));
                        uint _21442 = _21440.y;
                        uint _21446 = _21440.x + (_21442 * 1664525u);
                        uint2 _40096 = uint2(_21446, _21442 + (_21446 * 1664525u));
                        uint2 _21459 = _40096 ^ (_40096 >> uint2(16u));
                        uint2 _21473 = (uint2(_21264 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21475 = _21473.y;
                        uint _21479 = _21473.x + (_21475 * 1664525u);
                        uint2 _40097 = uint2(_21479, _21475 + (_21479 * 1664525u));
                        uint2 _21492 = _40097 ^ (_40097 >> uint2(16u));
                        uint _21494 = _21492.y;
                        uint _21498 = _21492.x + (_21494 * 1664525u);
                        uint2 _40098 = uint2(_21498, _21494 + (_21498 * 1664525u));
                        uint2 _21511 = _40098 ^ (_40098 >> uint2(16u));
                        float _21299 = _21272.x;
                        float _19661 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _21038), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _21038), _19625) * (1.0 - _19637)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_21355.x ^ _21355.y) >> 8u) * 5.9604644775390625e-08, float((_21407.x ^ _21407.y) >> 8u) * 5.9604644775390625e-08, _21299), mix(float((_21459.x ^ _21459.y) >> 8u) * 5.9604644775390625e-08, float((_21511.x ^ _21511.y) >> 8u) * 5.9604644775390625e-08, _21299), _21272.y)));
                        float2 _19663 = _5202._m0.xy * 0.23299999535083770751953125;
                        float2 _21527 = dfdx(_19663);
                        float2 _21529 = dfdy(_19663);
                        float2 _21533 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _21537 = _21533.x;
                        float _21540 = floor((_21533.y / _21537) + 0.5);
                        float _21556 = (0.5 * exp2(log2(fast::max(fast::max(length(_21527), length(_21529)) * _21537, 1.0)))) / _21537;
                        float2 _21564 = fast::clamp(fract(_19663), float2(_21556), float2(1.0 - _21556));
                        float2 _21578 = float2(1.0, 1.0 / _21540);
                        float3 _21586 = _1241.sample(_1241Smplr, float2(_21564.x, _21564.y / _21540), gradient2d(_21527 * _21578, _21529 * _21578)).xyz;
                        float2 _19670 = float2(_5202._m0.y, -_5202._m0.x);
                        float2 _19673 = (_19670 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21597 = dfdx(_19673);
                        float2 _21599 = dfdy(_19673);
                        float2 _21603 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _21607 = _21603.x;
                        float _21610 = floor((_21603.y / _21607) + 0.5);
                        float _21626 = (0.5 * exp2(log2(fast::max(fast::max(length(_21597), length(_21599)) * _21607, 1.0)))) / _21607;
                        float2 _21634 = fast::clamp(fract(_19673), float2(_21626), float2(1.0 - _21626));
                        float2 _21648 = float2(1.0, 1.0 / _21610);
                        float2 _19687 = float2(1.0) / float2(int2(_1245.get_width(), _1245.get_height()));
                        float2 _19692 = float2(_19687.x, 0.0);
                        float2 _19709 = float2(0.0, _19687.y);
                        float _19727 = floor((_19578.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19748 = (_5202._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21671 = fract(_19748);
                        int2 _21674 = int2(floor(_19748));
                        float2 _21682 = (_21671 * _21671) * (float2(3.0) - (_21671 * 2.0));
                        uint2 _21727 = (uint2(_21674) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21729 = _21727.y;
                        uint _21733 = _21727.x + (_21729 * 1664525u);
                        uint2 _40099 = uint2(_21733, _21729 + (_21733 * 1664525u));
                        uint2 _21746 = _40099 ^ (_40099 >> uint2(16u));
                        uint _21748 = _21746.y;
                        uint _21752 = _21746.x + (_21748 * 1664525u);
                        uint2 _40100 = uint2(_21752, _21748 + (_21752 * 1664525u));
                        uint2 _21765 = _40100 ^ (_40100 >> uint2(16u));
                        uint2 _21779 = (uint2(_21674 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21781 = _21779.y;
                        uint _21785 = _21779.x + (_21781 * 1664525u);
                        uint2 _40101 = uint2(_21785, _21781 + (_21785 * 1664525u));
                        uint2 _21798 = _40101 ^ (_40101 >> uint2(16u));
                        uint _21800 = _21798.y;
                        uint _21804 = _21798.x + (_21800 * 1664525u);
                        uint2 _40102 = uint2(_21804, _21800 + (_21804 * 1664525u));
                        uint2 _21817 = _40102 ^ (_40102 >> uint2(16u));
                        uint2 _21831 = (uint2(_21674 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21833 = _21831.y;
                        uint _21837 = _21831.x + (_21833 * 1664525u);
                        uint2 _40103 = uint2(_21837, _21833 + (_21837 * 1664525u));
                        uint2 _21850 = _40103 ^ (_40103 >> uint2(16u));
                        uint _21852 = _21850.y;
                        uint _21856 = _21850.x + (_21852 * 1664525u);
                        uint2 _40104 = uint2(_21856, _21852 + (_21856 * 1664525u));
                        uint2 _21869 = _40104 ^ (_40104 >> uint2(16u));
                        uint2 _21883 = (uint2(_21674 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21885 = _21883.y;
                        uint _21889 = _21883.x + (_21885 * 1664525u);
                        uint2 _40105 = uint2(_21889, _21885 + (_21889 * 1664525u));
                        uint2 _21902 = _40105 ^ (_40105 >> uint2(16u));
                        uint _21904 = _21902.y;
                        uint _21908 = _21902.x + (_21904 * 1664525u);
                        uint2 _40106 = uint2(_21908, _21904 + (_21908 * 1664525u));
                        uint2 _21921 = _40106 ^ (_40106 >> uint2(16u));
                        float _21709 = _21682.x;
                        float _19752 = ((_19632 - _19622) * ((dot(float2(_1245.sample(_1245Smplr, (_19530 + _19692)).z - _1245.sample(_1245Smplr, (_19530 - _19692)).z, _1245.sample(_1245Smplr, (_19530 - _19709)).z - _1245.sample(_1245Smplr, (_19530 + _19709)).z), float2(-sin(_19727), cos(_19727))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21765.x ^ _21765.y) >> 8u) * 5.9604644775390625e-08, float((_21817.x ^ _21817.y) >> 8u) * 5.9604644775390625e-08, _21709), mix(float((_21869.x ^ _21869.y) >> 8u) * 5.9604644775390625e-08, float((_21921.x ^ _21921.y) >> 8u) * 5.9604644775390625e-08, _21709), _21682.y) - 0.5));
                        float _19755 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19632);
                        float2 _19769 = (_5202._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21941 = fract(_19769);
                        int2 _21944 = int2(floor(_19769));
                        float2 _21952 = (_21941 * _21941) * (float2(3.0) - (_21941 * 2.0));
                        uint2 _21997 = (uint2(_21944) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21999 = _21997.y;
                        uint _22003 = _21997.x + (_21999 * 1664525u);
                        uint2 _40107 = uint2(_22003, _21999 + (_22003 * 1664525u));
                        uint2 _22016 = _40107 ^ (_40107 >> uint2(16u));
                        uint _22018 = _22016.y;
                        uint _22022 = _22016.x + (_22018 * 1664525u);
                        uint2 _40108 = uint2(_22022, _22018 + (_22022 * 1664525u));
                        uint2 _22035 = _40108 ^ (_40108 >> uint2(16u));
                        uint2 _22049 = (uint2(_21944 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22051 = _22049.y;
                        uint _22055 = _22049.x + (_22051 * 1664525u);
                        uint2 _40109 = uint2(_22055, _22051 + (_22055 * 1664525u));
                        uint2 _22068 = _40109 ^ (_40109 >> uint2(16u));
                        uint _22070 = _22068.y;
                        uint _22074 = _22068.x + (_22070 * 1664525u);
                        uint2 _40110 = uint2(_22074, _22070 + (_22074 * 1664525u));
                        uint2 _22087 = _40110 ^ (_40110 >> uint2(16u));
                        uint2 _22101 = (uint2(_21944 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22103 = _22101.y;
                        uint _22107 = _22101.x + (_22103 * 1664525u);
                        uint2 _40111 = uint2(_22107, _22103 + (_22107 * 1664525u));
                        uint2 _22120 = _40111 ^ (_40111 >> uint2(16u));
                        uint _22122 = _22120.y;
                        uint _22126 = _22120.x + (_22122 * 1664525u);
                        uint2 _40112 = uint2(_22126, _22122 + (_22126 * 1664525u));
                        uint2 _22139 = _40112 ^ (_40112 >> uint2(16u));
                        uint2 _22153 = (uint2(_21944 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22155 = _22153.y;
                        uint _22159 = _22153.x + (_22155 * 1664525u);
                        uint2 _40113 = uint2(_22159, _22155 + (_22159 * 1664525u));
                        uint2 _22172 = _40113 ^ (_40113 >> uint2(16u));
                        uint _22174 = _22172.y;
                        uint _22178 = _22172.x + (_22174 * 1664525u);
                        uint2 _40114 = uint2(_22178, _22174 + (_22178 * 1664525u));
                        uint2 _22191 = _40114 ^ (_40114 >> uint2(16u));
                        float _21979 = _21952.x;
                        float2 _19784 = (_5202._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _22211 = fract(_19784);
                        int2 _22214 = int2(floor(_19784));
                        float2 _22222 = (_22211 * _22211) * (float2(3.0) - (_22211 * 2.0));
                        uint2 _22267 = (uint2(_22214) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22269 = _22267.y;
                        uint _22273 = _22267.x + (_22269 * 1664525u);
                        uint2 _40115 = uint2(_22273, _22269 + (_22273 * 1664525u));
                        uint2 _22286 = _40115 ^ (_40115 >> uint2(16u));
                        uint _22288 = _22286.y;
                        uint _22292 = _22286.x + (_22288 * 1664525u);
                        uint2 _40116 = uint2(_22292, _22288 + (_22292 * 1664525u));
                        uint2 _22305 = _40116 ^ (_40116 >> uint2(16u));
                        uint2 _22319 = (uint2(_22214 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22321 = _22319.y;
                        uint _22325 = _22319.x + (_22321 * 1664525u);
                        uint2 _40117 = uint2(_22325, _22321 + (_22325 * 1664525u));
                        uint2 _22338 = _40117 ^ (_40117 >> uint2(16u));
                        uint _22340 = _22338.y;
                        uint _22344 = _22338.x + (_22340 * 1664525u);
                        uint2 _40118 = uint2(_22344, _22340 + (_22344 * 1664525u));
                        uint2 _22357 = _40118 ^ (_40118 >> uint2(16u));
                        uint2 _22371 = (uint2(_22214 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22373 = _22371.y;
                        uint _22377 = _22371.x + (_22373 * 1664525u);
                        uint2 _40119 = uint2(_22377, _22373 + (_22377 * 1664525u));
                        uint2 _22390 = _40119 ^ (_40119 >> uint2(16u));
                        uint _22392 = _22390.y;
                        uint _22396 = _22390.x + (_22392 * 1664525u);
                        uint2 _40120 = uint2(_22396, _22392 + (_22396 * 1664525u));
                        uint2 _22409 = _40120 ^ (_40120 >> uint2(16u));
                        uint2 _22423 = (uint2(_22214 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22425 = _22423.y;
                        uint _22429 = _22423.x + (_22425 * 1664525u);
                        uint2 _40121 = uint2(_22429, _22425 + (_22429 * 1664525u));
                        uint2 _22442 = _40121 ^ (_40121 >> uint2(16u));
                        uint _22444 = _22442.y;
                        uint _22448 = _22442.x + (_22444 * 1664525u);
                        uint2 _40122 = uint2(_22448, _22444 + (_22448 * 1664525u));
                        uint2 _22461 = _40122 ^ (_40122 >> uint2(16u));
                        float _22249 = _22222.x;
                        float2 _19790 = (_5202._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22481 = fract(_19790);
                        int2 _22484 = int2(floor(_19790));
                        float2 _22492 = (_22481 * _22481) * (float2(3.0) - (_22481 * 2.0));
                        uint2 _22537 = (uint2(_22484) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22539 = _22537.y;
                        uint _22543 = _22537.x + (_22539 * 1664525u);
                        uint2 _40123 = uint2(_22543, _22539 + (_22543 * 1664525u));
                        uint2 _22556 = _40123 ^ (_40123 >> uint2(16u));
                        uint _22558 = _22556.y;
                        uint _22562 = _22556.x + (_22558 * 1664525u);
                        uint2 _40124 = uint2(_22562, _22558 + (_22562 * 1664525u));
                        uint2 _22575 = _40124 ^ (_40124 >> uint2(16u));
                        uint2 _22589 = (uint2(_22484 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22591 = _22589.y;
                        uint _22595 = _22589.x + (_22591 * 1664525u);
                        uint2 _40125 = uint2(_22595, _22591 + (_22595 * 1664525u));
                        uint2 _22608 = _40125 ^ (_40125 >> uint2(16u));
                        uint _22610 = _22608.y;
                        uint _22614 = _22608.x + (_22610 * 1664525u);
                        uint2 _40126 = uint2(_22614, _22610 + (_22614 * 1664525u));
                        uint2 _22627 = _40126 ^ (_40126 >> uint2(16u));
                        uint2 _22641 = (uint2(_22484 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22643 = _22641.y;
                        uint _22647 = _22641.x + (_22643 * 1664525u);
                        uint2 _40127 = uint2(_22647, _22643 + (_22647 * 1664525u));
                        uint2 _22660 = _40127 ^ (_40127 >> uint2(16u));
                        uint _22662 = _22660.y;
                        uint _22666 = _22660.x + (_22662 * 1664525u);
                        uint2 _40128 = uint2(_22666, _22662 + (_22666 * 1664525u));
                        uint2 _22679 = _40128 ^ (_40128 >> uint2(16u));
                        uint2 _22693 = (uint2(_22484 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22695 = _22693.y;
                        uint _22699 = _22693.x + (_22695 * 1664525u);
                        uint2 _40129 = uint2(_22699, _22695 + (_22699 * 1664525u));
                        uint2 _22712 = _40129 ^ (_40129 >> uint2(16u));
                        uint _22714 = _22712.y;
                        uint _22718 = _22712.x + (_22714 * 1664525u);
                        uint2 _40130 = uint2(_22718, _22714 + (_22718 * 1664525u));
                        uint2 _22731 = _40130 ^ (_40130 >> uint2(16u));
                        float _22519 = _22492.x;
                        float _19807 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19752))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19632))) * _19755) * _19637) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_22305.x ^ _22305.y) >> 8u) * 5.9604644775390625e-08, float((_22357.x ^ _22357.y) >> 8u) * 5.9604644775390625e-08, _22249), mix(float((_22409.x ^ _22409.y) >> 8u) * 5.9604644775390625e-08, float((_22461.x ^ _22461.y) >> 8u) * 5.9604644775390625e-08, _22249), _22222.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22575.x ^ _22575.y) >> 8u) * 5.9604644775390625e-08, float((_22627.x ^ _22627.y) >> 8u) * 5.9604644775390625e-08, _22519), mix(float((_22679.x ^ _22679.y) >> 8u) * 5.9604644775390625e-08, float((_22731.x ^ _22731.y) >> 8u) * 5.9604644775390625e-08, _22519), _22492.y)));
                        float3 _19812 = (_21586 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1241.sample(_1241Smplr, float2(_21634.x, _21634.y / _21610), gradient2d(_21597 * _21648, _21599 * _21648)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19752 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19752 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_22035.x ^ _22035.y) >> 8u) * 5.9604644775390625e-08, float((_22087.x ^ _22087.y) >> 8u) * 5.9604644775390625e-08, _21979), mix(float((_22139.x ^ _22139.y) >> 8u) * 5.9604644775390625e-08, float((_22191.x ^ _22191.y) >> 8u) * 5.9604644775390625e-08, _21979), _21952.y))) * _19755) * _19637)));
                        float3 _19819 = mix(_19812, _19812 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19807));
                        float3 _19826 = mix(_19819, _19819 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19661 * 0.89999997615814208984375));
                        float _19833 = _19526.x;
                        float _19834 = step(0.0, _19833);
                        float _19837 = step(_19833, 1.0);
                        float _19840 = _19526.y;
                        float _19841 = step(0.0, _19840);
                        float _19845 = step(_19840, 1.0);
                        float _19848 = fast::max(_19637 * 0.949999988079071044921875, _19661 * 0.550000011920928955078125) * (((_19834 * _19837) * _19841) * _19845);
                        float3 _37466;
                        float _37467;
                        if ((floor((float(int2(_1241.get_width(), _1241.get_height()).y) / float(int2(_1241.get_width(), _1241.get_height()).x)) + 0.5) > 2.5) && (_19604 > 0.00999999977648258209228515625))
                        {
                            float _19873 = ((mix(mix(_37458, _37460, _19566), mix(_37462, _37464, _19566), _19576) - 128.0) * 0.25) + (0.300000011920928955078125 * _19617);
                            float _19876 = fast::max(fwidth(_19873), 0.0199999995529651641845703125);
                            float _19901 = ((((smoothstep(-_19876, _19876, _19873) * smoothstep(0.0199999995529651641845703125, 0.25, _19604)) * _19834) * _19837) * _19841) * _19845;
                            float2 _19905 = (_5202._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22747 = dfdx(_19905);
                            float2 _22749 = dfdy(_19905);
                            float2 _22753 = float2(int2(_1241.get_width(), _1241.get_height()));
                            float _22757 = _22753.x;
                            float _22760 = floor((_22753.y / _22757) + 0.5);
                            float _22776 = (0.5 * exp2(log2(fast::max(fast::max(length(_22747), length(_22749)) * _22757, 1.0)))) / _22757;
                            float2 _22784 = fast::clamp(fract(_19905), float2(_22776), float2(1.0 - _22776));
                            float2 _22798 = float2(1.0, 1.0 / _22760);
                            float2 _19915 = (_19670 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22817 = dfdx(_19915);
                            float2 _22819 = dfdy(_19915);
                            float2 _22823 = float2(int2(_1241.get_width(), _1241.get_height()));
                            float _22827 = _22823.x;
                            float _22830 = floor((_22823.y / _22827) + 0.5);
                            float _22846 = (0.5 * exp2(log2(fast::max(fast::max(length(_22817), length(_22819)) * _22827, 1.0)))) / _22827;
                            float2 _22854 = fast::clamp(fract(_19915), float2(_22846), float2(1.0 - _22846));
                            float2 _22868 = float2(1.0, 1.0 / _22830);
                            _37467 = fast::max(_19848 * (1.0 - _19901), _19901 * 0.9700000286102294921875);
                            _37466 = mix(_19826, (_1241.sample(_1241Smplr, float2(_22784.x, (_22784.y + 2.0) / _22760), gradient2d(_22747 * _22798, _22749 * _22798)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1241.sample(_1241Smplr, float2(_22854.x, (_22854.y + 2.0) / _22830), gradient2d(_22817 * _22868, _22819 * _22868)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1107._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19901));
                        }
                        else
                        {
                            _37467 = _19848;
                            _37466 = _19826;
                        }
                        float _19944 = _19578.w * 63.75;
                        float2 _19948 = (_5202._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22891 = fract(_19948);
                        int2 _22894 = int2(floor(_19948));
                        float2 _22902 = (_22891 * _22891) * (float2(3.0) - (_22891 * 2.0));
                        uint2 _22947 = (uint2(_22894) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22949 = _22947.y;
                        uint _22953 = _22947.x + (_22949 * 1664525u);
                        uint2 _40132 = uint2(_22953, _22949 + (_22953 * 1664525u));
                        uint2 _22966 = _40132 ^ (_40132 >> uint2(16u));
                        uint _22968 = _22966.y;
                        uint _22972 = _22966.x + (_22968 * 1664525u);
                        uint2 _40133 = uint2(_22972, _22968 + (_22972 * 1664525u));
                        uint2 _22985 = _40133 ^ (_40133 >> uint2(16u));
                        uint2 _22999 = (uint2(_22894 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23001 = _22999.y;
                        uint _23005 = _22999.x + (_23001 * 1664525u);
                        uint2 _40134 = uint2(_23005, _23001 + (_23005 * 1664525u));
                        uint2 _23018 = _40134 ^ (_40134 >> uint2(16u));
                        uint _23020 = _23018.y;
                        uint _23024 = _23018.x + (_23020 * 1664525u);
                        uint2 _40135 = uint2(_23024, _23020 + (_23024 * 1664525u));
                        uint2 _23037 = _40135 ^ (_40135 >> uint2(16u));
                        uint2 _23051 = (uint2(_22894 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23053 = _23051.y;
                        uint _23057 = _23051.x + (_23053 * 1664525u);
                        uint2 _40136 = uint2(_23057, _23053 + (_23057 * 1664525u));
                        uint2 _23070 = _40136 ^ (_40136 >> uint2(16u));
                        uint _23072 = _23070.y;
                        uint _23076 = _23070.x + (_23072 * 1664525u);
                        uint2 _40137 = uint2(_23076, _23072 + (_23076 * 1664525u));
                        uint2 _23089 = _40137 ^ (_40137 >> uint2(16u));
                        uint2 _23103 = (uint2(_22894 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23105 = _23103.y;
                        uint _23109 = _23103.x + (_23105 * 1664525u);
                        uint2 _40138 = uint2(_23109, _23105 + (_23109 * 1664525u));
                        uint2 _23122 = _40138 ^ (_40138 >> uint2(16u));
                        uint _23124 = _23122.y;
                        uint _23128 = _23122.x + (_23124 * 1664525u);
                        uint2 _40139 = uint2(_23128, _23124 + (_23128 * 1664525u));
                        uint2 _23141 = _40139 ^ (_40139 >> uint2(16u));
                        float _22929 = _22902.x;
                        float _19951 = (mix(mix(float((_22985.x ^ _22985.y) >> 8u) * 5.9604644775390625e-08, float((_23037.x ^ _23037.y) >> 8u) * 5.9604644775390625e-08, _22929), mix(float((_23089.x ^ _23089.y) >> 8u) * 5.9604644775390625e-08, float((_23141.x ^ _23141.y) >> 8u) * 5.9604644775390625e-08, _22929), _22902.y) - 0.5) * 1.60000002384185791015625;
                        float _19962 = (1.0 - smoothstep(1.0 + _19951, 3.0 + _19951, _19944)) * (1.0 - step(60.0, _19944));
                        float3 _19974 = fast::normalize(_5202._m1);
                        float2 _19978 = (_5202._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _23161 = fract(_19978);
                        int2 _23164 = int2(floor(_19978));
                        float2 _23172 = (_23161 * _23161) * (float2(3.0) - (_23161 * 2.0));
                        uint2 _23217 = (uint2(_23164) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23219 = _23217.y;
                        uint _23223 = _23217.x + (_23219 * 1664525u);
                        uint2 _40140 = uint2(_23223, _23219 + (_23223 * 1664525u));
                        uint2 _23236 = _40140 ^ (_40140 >> uint2(16u));
                        uint _23238 = _23236.y;
                        uint _23242 = _23236.x + (_23238 * 1664525u);
                        uint2 _40141 = uint2(_23242, _23238 + (_23242 * 1664525u));
                        uint2 _23255 = _40141 ^ (_40141 >> uint2(16u));
                        uint2 _23269 = (uint2(_23164 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23271 = _23269.y;
                        uint _23275 = _23269.x + (_23271 * 1664525u);
                        uint2 _40142 = uint2(_23275, _23271 + (_23275 * 1664525u));
                        uint2 _23288 = _40142 ^ (_40142 >> uint2(16u));
                        uint _23290 = _23288.y;
                        uint _23294 = _23288.x + (_23290 * 1664525u);
                        uint2 _40143 = uint2(_23294, _23290 + (_23294 * 1664525u));
                        uint2 _23307 = _40143 ^ (_40143 >> uint2(16u));
                        uint2 _23321 = (uint2(_23164 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23323 = _23321.y;
                        uint _23327 = _23321.x + (_23323 * 1664525u);
                        uint2 _40144 = uint2(_23327, _23323 + (_23327 * 1664525u));
                        uint2 _23340 = _40144 ^ (_40144 >> uint2(16u));
                        uint _23342 = _23340.y;
                        uint _23346 = _23340.x + (_23342 * 1664525u);
                        uint2 _40145 = uint2(_23346, _23342 + (_23346 * 1664525u));
                        uint2 _23359 = _40145 ^ (_40145 >> uint2(16u));
                        uint2 _23373 = (uint2(_23164 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23375 = _23373.y;
                        uint _23379 = _23373.x + (_23375 * 1664525u);
                        uint2 _40146 = uint2(_23379, _23375 + (_23379 * 1664525u));
                        uint2 _23392 = _40146 ^ (_40146 >> uint2(16u));
                        uint _23394 = _23392.y;
                        uint _23398 = _23392.x + (_23394 * 1664525u);
                        uint2 _40147 = uint2(_23398, _23394 + (_23398 * 1664525u));
                        uint2 _23411 = _40147 ^ (_40147 >> uint2(16u));
                        float _23199 = _23172.x;
                        float2 _19985 = (_5202._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23431 = fract(_19985);
                        int2 _23434 = int2(floor(_19985));
                        float2 _23442 = (_23431 * _23431) * (float2(3.0) - (_23431 * 2.0));
                        uint2 _23487 = (uint2(_23434) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23489 = _23487.y;
                        uint _23493 = _23487.x + (_23489 * 1664525u);
                        uint2 _40148 = uint2(_23493, _23489 + (_23493 * 1664525u));
                        uint2 _23506 = _40148 ^ (_40148 >> uint2(16u));
                        uint _23508 = _23506.y;
                        uint _23512 = _23506.x + (_23508 * 1664525u);
                        uint2 _40149 = uint2(_23512, _23508 + (_23512 * 1664525u));
                        uint2 _23525 = _40149 ^ (_40149 >> uint2(16u));
                        uint2 _23539 = (uint2(_23434 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23541 = _23539.y;
                        uint _23545 = _23539.x + (_23541 * 1664525u);
                        uint2 _40150 = uint2(_23545, _23541 + (_23545 * 1664525u));
                        uint2 _23558 = _40150 ^ (_40150 >> uint2(16u));
                        uint _23560 = _23558.y;
                        uint _23564 = _23558.x + (_23560 * 1664525u);
                        uint2 _40151 = uint2(_23564, _23560 + (_23564 * 1664525u));
                        uint2 _23577 = _40151 ^ (_40151 >> uint2(16u));
                        uint2 _23591 = (uint2(_23434 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23593 = _23591.y;
                        uint _23597 = _23591.x + (_23593 * 1664525u);
                        uint2 _40152 = uint2(_23597, _23593 + (_23597 * 1664525u));
                        uint2 _23610 = _40152 ^ (_40152 >> uint2(16u));
                        uint _23612 = _23610.y;
                        uint _23616 = _23610.x + (_23612 * 1664525u);
                        uint2 _40153 = uint2(_23616, _23612 + (_23616 * 1664525u));
                        uint2 _23629 = _40153 ^ (_40153 >> uint2(16u));
                        uint2 _23643 = (uint2(_23434 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23645 = _23643.y;
                        uint _23649 = _23643.x + (_23645 * 1664525u);
                        uint2 _40154 = uint2(_23649, _23645 + (_23649 * 1664525u));
                        uint2 _23662 = _40154 ^ (_40154 >> uint2(16u));
                        uint _23664 = _23662.y;
                        uint _23668 = _23662.x + (_23664 * 1664525u);
                        uint2 _40155 = uint2(_23668, _23664 + (_23668 * 1664525u));
                        uint2 _23681 = _40155 ^ (_40155 >> uint2(16u));
                        float _23469 = _23442.x;
                        float2 _19993 = (_5202._m0.xy * 9.0) + float2(71.0);
                        float2 _23701 = fract(_19993);
                        int2 _23704 = int2(floor(_19993));
                        float2 _23712 = (_23701 * _23701) * (float2(3.0) - (_23701 * 2.0));
                        uint2 _23757 = (uint2(_23704) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23759 = _23757.y;
                        uint _23763 = _23757.x + (_23759 * 1664525u);
                        uint2 _40156 = uint2(_23763, _23759 + (_23763 * 1664525u));
                        uint2 _23776 = _40156 ^ (_40156 >> uint2(16u));
                        uint _23778 = _23776.y;
                        uint _23782 = _23776.x + (_23778 * 1664525u);
                        uint2 _40157 = uint2(_23782, _23778 + (_23782 * 1664525u));
                        uint2 _23795 = _40157 ^ (_40157 >> uint2(16u));
                        uint2 _23809 = (uint2(_23704 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23811 = _23809.y;
                        uint _23815 = _23809.x + (_23811 * 1664525u);
                        uint2 _40158 = uint2(_23815, _23811 + (_23815 * 1664525u));
                        uint2 _23828 = _40158 ^ (_40158 >> uint2(16u));
                        uint _23830 = _23828.y;
                        uint _23834 = _23828.x + (_23830 * 1664525u);
                        uint2 _40159 = uint2(_23834, _23830 + (_23834 * 1664525u));
                        uint2 _23847 = _40159 ^ (_40159 >> uint2(16u));
                        uint2 _23861 = (uint2(_23704 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23863 = _23861.y;
                        uint _23867 = _23861.x + (_23863 * 1664525u);
                        uint2 _40160 = uint2(_23867, _23863 + (_23867 * 1664525u));
                        uint2 _23880 = _40160 ^ (_40160 >> uint2(16u));
                        uint _23882 = _23880.y;
                        uint _23886 = _23880.x + (_23882 * 1664525u);
                        uint2 _40161 = uint2(_23886, _23882 + (_23886 * 1664525u));
                        uint2 _23899 = _40161 ^ (_40161 >> uint2(16u));
                        uint2 _23913 = (uint2(_23704 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23915 = _23913.y;
                        uint _23919 = _23913.x + (_23915 * 1664525u);
                        uint2 _40162 = uint2(_23919, _23915 + (_23919 * 1664525u));
                        uint2 _23932 = _40162 ^ (_40162 >> uint2(16u));
                        uint _23934 = _23932.y;
                        uint _23938 = _23932.x + (_23934 * 1664525u);
                        uint2 _40163 = uint2(_23938, _23934 + (_23938 * 1664525u));
                        uint2 _23951 = _40163 ^ (_40163 >> uint2(16u));
                        float _23739 = _23712.x;
                        float _19997 = (((mix(mix(float((_23255.x ^ _23255.y) >> 8u) * 5.9604644775390625e-08, float((_23307.x ^ _23307.y) >> 8u) * 5.9604644775390625e-08, _23199), mix(float((_23359.x ^ _23359.y) >> 8u) * 5.9604644775390625e-08, float((_23411.x ^ _23411.y) >> 8u) * 5.9604644775390625e-08, _23199), _23172.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23525.x ^ _23525.y) >> 8u) * 5.9604644775390625e-08, float((_23577.x ^ _23577.y) >> 8u) * 5.9604644775390625e-08, _23469), mix(float((_23629.x ^ _23629.y) >> 8u) * 5.9604644775390625e-08, float((_23681.x ^ _23681.y) >> 8u) * 5.9604644775390625e-08, _23469), _23442.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23795.x ^ _23795.y) >> 8u) * 5.9604644775390625e-08, float((_23847.x ^ _23847.y) >> 8u) * 5.9604644775390625e-08, _23739), mix(float((_23899.x ^ _23899.y) >> 8u) * 5.9604644775390625e-08, float((_23951.x ^ _23951.y) >> 8u) * 5.9604644775390625e-08, _23739), _23712.y) - 0.5) * 0.02999999932944774627685546875);
                        float _20000 = _19974.z;
                        float _20003 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _20000 + fast::clamp(_19997, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _20007 = powr(abs(_19974.xy), float2(4.0));
                        float2 _20016 = _20007 / float2((_20007.x + _20007.y) + 9.9999997473787516355514526367188e-05);
                        float _20022 = _20016.x;
                        float _20023 = mix(_5202._m0.y, _5202._m0.x, _20022);
                        float2 _20034 = float2(_5202._m0.xz);
                        float2 _20035 = _20034 * 0.20000000298023223876953125;
                        float2 _23967 = dfdx(_20035);
                        float2 _23969 = dfdy(_20035);
                        float2 _23973 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _23977 = _23973.x;
                        float _23980 = floor((_23973.y / _23977) + 0.5);
                        float _23996 = (0.5 * exp2(log2(fast::max(fast::max(length(_23967), length(_23969)) * _23977, 1.0)))) / _23977;
                        float2 _24004 = fast::clamp(fract(_20035), float2(_23996), float2(1.0 - _23996));
                        float2 _24018 = float2(1.0, 1.0 / _23980);
                        float2 _20041 = float2(_5202._m0.yz);
                        float2 _20042 = _20041 * 0.20000000298023223876953125;
                        float2 _24037 = dfdx(_20042);
                        float2 _24039 = dfdy(_20042);
                        float2 _24043 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _24047 = _24043.x;
                        float _24050 = floor((_24043.y / _24047) + 0.5);
                        float _24066 = (0.5 * exp2(log2(fast::max(fast::max(length(_24037), length(_24039)) * _24047, 1.0)))) / _24047;
                        float2 _24074 = fast::clamp(fract(_20042), float2(_24066), float2(1.0 - _24066));
                        float2 _24088 = float2(1.0, 1.0 / _24050);
                        float3 _20046 = float3(_20022);
                        float2 _20049 = _5202._m0.xy * 0.20000000298023223876953125;
                        float2 _24107 = dfdx(_20049);
                        float2 _24109 = dfdy(_20049);
                        float2 _24113 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _24117 = _24113.x;
                        float _24120 = floor((_24113.y / _24117) + 0.5);
                        float _24136 = (0.5 * exp2(log2(fast::max(fast::max(length(_24107), length(_24109)) * _24117, 1.0)))) / _24117;
                        float2 _24144 = fast::clamp(fract(_20049), float2(_24136), float2(1.0 - _24136));
                        float2 _24158 = float2(1.0, 1.0 / _24120);
                        float3 _20052 = float3(smoothstep(0.5, 0.800000011920928955078125, _20000));
                        float2 _20061 = (_20034 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24177 = dfdx(_20061);
                        float2 _24179 = dfdy(_20061);
                        float2 _24183 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _24187 = _24183.x;
                        float _24190 = floor((_24183.y / _24187) + 0.5);
                        float _24206 = (0.5 * exp2(log2(fast::max(fast::max(length(_24177), length(_24179)) * _24187, 1.0)))) / _24187;
                        float2 _24214 = fast::clamp(fract(_20061), float2(_24206), float2(1.0 - _24206));
                        float2 _24228 = float2(1.0, 1.0 / _24190);
                        float2 _20070 = (_20041 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24247 = dfdx(_20070);
                        float2 _24249 = dfdy(_20070);
                        float2 _24253 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _24257 = _24253.x;
                        float _24260 = floor((_24253.y / _24257) + 0.5);
                        float _24276 = (0.5 * exp2(log2(fast::max(fast::max(length(_24247), length(_24249)) * _24257, 1.0)))) / _24257;
                        float2 _24284 = fast::clamp(fract(_20070), float2(_24276), float2(1.0 - _24276));
                        float2 _24298 = float2(1.0, 1.0 / _24260);
                        float2 _20079 = (_5202._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24317 = dfdx(_20079);
                        float2 _24319 = dfdy(_20079);
                        float2 _24323 = float2(int2(_1241.get_width(), _1241.get_height()));
                        float _24327 = _24323.x;
                        float _24330 = floor((_24323.y / _24327) + 0.5);
                        float _24346 = (0.5 * exp2(log2(fast::max(fast::max(length(_24317), length(_24319)) * _24327, 1.0)))) / _24327;
                        float2 _24354 = fast::clamp(fract(_20079), float2(_24346), float2(1.0 - _24346));
                        float2 _24368 = float2(1.0, 1.0 / _24330);
                        float2 _20087 = (_5202._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _24391 = fract(_20087);
                        int2 _24394 = int2(floor(_20087));
                        float2 _24402 = (_24391 * _24391) * (float2(3.0) - (_24391 * 2.0));
                        uint2 _24447 = (uint2(_24394) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24449 = _24447.y;
                        uint _24453 = _24447.x + (_24449 * 1664525u);
                        uint2 _40164 = uint2(_24453, _24449 + (_24453 * 1664525u));
                        uint2 _24466 = _40164 ^ (_40164 >> uint2(16u));
                        uint _24468 = _24466.y;
                        uint _24472 = _24466.x + (_24468 * 1664525u);
                        uint2 _40165 = uint2(_24472, _24468 + (_24472 * 1664525u));
                        uint2 _24485 = _40165 ^ (_40165 >> uint2(16u));
                        uint2 _24499 = (uint2(_24394 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24501 = _24499.y;
                        uint _24505 = _24499.x + (_24501 * 1664525u);
                        uint2 _40166 = uint2(_24505, _24501 + (_24505 * 1664525u));
                        uint2 _24518 = _40166 ^ (_40166 >> uint2(16u));
                        uint _24520 = _24518.y;
                        uint _24524 = _24518.x + (_24520 * 1664525u);
                        uint2 _40167 = uint2(_24524, _24520 + (_24524 * 1664525u));
                        uint2 _24537 = _40167 ^ (_40167 >> uint2(16u));
                        uint2 _24551 = (uint2(_24394 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24553 = _24551.y;
                        uint _24557 = _24551.x + (_24553 * 1664525u);
                        uint2 _40168 = uint2(_24557, _24553 + (_24557 * 1664525u));
                        uint2 _24570 = _40168 ^ (_40168 >> uint2(16u));
                        uint _24572 = _24570.y;
                        uint _24576 = _24570.x + (_24572 * 1664525u);
                        uint2 _40169 = uint2(_24576, _24572 + (_24576 * 1664525u));
                        uint2 _24589 = _40169 ^ (_40169 >> uint2(16u));
                        uint2 _24603 = (uint2(_24394 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24605 = _24603.y;
                        uint _24609 = _24603.x + (_24605 * 1664525u);
                        uint2 _40170 = uint2(_24609, _24605 + (_24609 * 1664525u));
                        uint2 _24622 = _40170 ^ (_40170 >> uint2(16u));
                        uint _24624 = _24622.y;
                        uint _24628 = _24622.x + (_24624 * 1664525u);
                        uint2 _40171 = uint2(_24628, _24624 + (_24628 * 1664525u));
                        uint2 _24641 = _40171 ^ (_40171 >> uint2(16u));
                        float _24429 = _24402.x;
                        float2 _20100 = (float2(_5202._m0.x + _5202._m0.y, _5202._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24661 = fract(_20100);
                        int2 _24664 = int2(floor(_20100));
                        float2 _24672 = (_24661 * _24661) * (float2(3.0) - (_24661 * 2.0));
                        uint2 _24717 = (uint2(_24664) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24719 = _24717.y;
                        uint _24723 = _24717.x + (_24719 * 1664525u);
                        uint2 _40172 = uint2(_24723, _24719 + (_24723 * 1664525u));
                        uint2 _24736 = _40172 ^ (_40172 >> uint2(16u));
                        uint _24738 = _24736.y;
                        uint _24742 = _24736.x + (_24738 * 1664525u);
                        uint2 _40173 = uint2(_24742, _24738 + (_24742 * 1664525u));
                        uint2 _24755 = _40173 ^ (_40173 >> uint2(16u));
                        uint2 _24769 = (uint2(_24664 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24771 = _24769.y;
                        uint _24775 = _24769.x + (_24771 * 1664525u);
                        uint2 _40174 = uint2(_24775, _24771 + (_24775 * 1664525u));
                        uint2 _24788 = _40174 ^ (_40174 >> uint2(16u));
                        uint _24790 = _24788.y;
                        uint _24794 = _24788.x + (_24790 * 1664525u);
                        uint2 _40175 = uint2(_24794, _24790 + (_24794 * 1664525u));
                        uint2 _24807 = _40175 ^ (_40175 >> uint2(16u));
                        uint2 _24821 = (uint2(_24664 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24823 = _24821.y;
                        uint _24827 = _24821.x + (_24823 * 1664525u);
                        uint2 _40176 = uint2(_24827, _24823 + (_24827 * 1664525u));
                        uint2 _24840 = _40176 ^ (_40176 >> uint2(16u));
                        uint _24842 = _24840.y;
                        uint _24846 = _24840.x + (_24842 * 1664525u);
                        uint2 _40177 = uint2(_24846, _24842 + (_24846 * 1664525u));
                        uint2 _24859 = _40177 ^ (_40177 >> uint2(16u));
                        uint2 _24873 = (uint2(_24664 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24875 = _24873.y;
                        uint _24879 = _24873.x + (_24875 * 1664525u);
                        uint2 _40178 = uint2(_24879, _24875 + (_24879 * 1664525u));
                        uint2 _24892 = _40178 ^ (_40178 >> uint2(16u));
                        uint _24894 = _24892.y;
                        uint _24898 = _24892.x + (_24894 * 1664525u);
                        uint2 _40179 = uint2(_24898, _24894 + (_24898 * 1664525u));
                        uint2 _24911 = _40179 ^ (_40179 >> uint2(16u));
                        float _24699 = _24672.x;
                        float2 _20123 = float2(_20023 * 0.17000000178813934326171875, _5202._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24931 = fract(_20123);
                        int2 _24934 = int2(floor(_20123));
                        float2 _24942 = (_24931 * _24931) * (float2(3.0) - (_24931 * 2.0));
                        uint2 _24987 = (uint2(_24934) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24989 = _24987.y;
                        uint _24993 = _24987.x + (_24989 * 1664525u);
                        uint2 _40180 = uint2(_24993, _24989 + (_24993 * 1664525u));
                        uint2 _25006 = _40180 ^ (_40180 >> uint2(16u));
                        uint _25008 = _25006.y;
                        uint _25012 = _25006.x + (_25008 * 1664525u);
                        uint2 _40181 = uint2(_25012, _25008 + (_25012 * 1664525u));
                        uint2 _25025 = _40181 ^ (_40181 >> uint2(16u));
                        uint2 _25039 = (uint2(_24934 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25041 = _25039.y;
                        uint _25045 = _25039.x + (_25041 * 1664525u);
                        uint2 _40182 = uint2(_25045, _25041 + (_25045 * 1664525u));
                        uint2 _25058 = _40182 ^ (_40182 >> uint2(16u));
                        uint _25060 = _25058.y;
                        uint _25064 = _25058.x + (_25060 * 1664525u);
                        uint2 _40183 = uint2(_25064, _25060 + (_25064 * 1664525u));
                        uint2 _25077 = _40183 ^ (_40183 >> uint2(16u));
                        uint2 _25091 = (uint2(_24934 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25093 = _25091.y;
                        uint _25097 = _25091.x + (_25093 * 1664525u);
                        uint2 _40184 = uint2(_25097, _25093 + (_25097 * 1664525u));
                        uint2 _25110 = _40184 ^ (_40184 >> uint2(16u));
                        uint _25112 = _25110.y;
                        uint _25116 = _25110.x + (_25112 * 1664525u);
                        uint2 _40185 = uint2(_25116, _25112 + (_25116 * 1664525u));
                        uint2 _25129 = _40185 ^ (_40185 >> uint2(16u));
                        uint2 _25143 = (uint2(_24934 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25145 = _25143.y;
                        uint _25149 = _25143.x + (_25145 * 1664525u);
                        uint2 _40186 = uint2(_25149, _25145 + (_25149 * 1664525u));
                        uint2 _25162 = _40186 ^ (_40186 >> uint2(16u));
                        uint _25164 = _25162.y;
                        uint _25168 = _25162.x + (_25164 * 1664525u);
                        uint2 _40187 = uint2(_25168, _25164 + (_25168 * 1664525u));
                        uint2 _25181 = _40187 ^ (_40187 >> uint2(16u));
                        float _24969 = _24942.x;
                        float2 _20134 = float2(_20023 * 0.300000011920928955078125, 3.0);
                        float2 _25201 = fract(_20134);
                        int2 _25204 = int2(floor(_20134));
                        float2 _25212 = (_25201 * _25201) * (float2(3.0) - (_25201 * 2.0));
                        uint2 _25257 = (uint2(_25204) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25259 = _25257.y;
                        uint _25263 = _25257.x + (_25259 * 1664525u);
                        uint2 _40188 = uint2(_25263, _25259 + (_25263 * 1664525u));
                        uint2 _25276 = _40188 ^ (_40188 >> uint2(16u));
                        uint _25278 = _25276.y;
                        uint _25282 = _25276.x + (_25278 * 1664525u);
                        uint2 _40189 = uint2(_25282, _25278 + (_25282 * 1664525u));
                        uint2 _25295 = _40189 ^ (_40189 >> uint2(16u));
                        uint2 _25309 = (uint2(_25204 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25311 = _25309.y;
                        uint _25315 = _25309.x + (_25311 * 1664525u);
                        uint2 _40190 = uint2(_25315, _25311 + (_25315 * 1664525u));
                        uint2 _25328 = _40190 ^ (_40190 >> uint2(16u));
                        uint _25330 = _25328.y;
                        uint _25334 = _25328.x + (_25330 * 1664525u);
                        uint2 _40191 = uint2(_25334, _25330 + (_25334 * 1664525u));
                        uint2 _25347 = _40191 ^ (_40191 >> uint2(16u));
                        uint2 _25361 = (uint2(_25204 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25363 = _25361.y;
                        uint _25367 = _25361.x + (_25363 * 1664525u);
                        uint2 _40192 = uint2(_25367, _25363 + (_25367 * 1664525u));
                        uint2 _25380 = _40192 ^ (_40192 >> uint2(16u));
                        uint _25382 = _25380.y;
                        uint _25386 = _25380.x + (_25382 * 1664525u);
                        uint2 _40193 = uint2(_25386, _25382 + (_25386 * 1664525u));
                        uint2 _25399 = _40193 ^ (_40193 >> uint2(16u));
                        uint2 _25413 = (uint2(_25204 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25415 = _25413.y;
                        uint _25419 = _25413.x + (_25415 * 1664525u);
                        uint2 _40194 = uint2(_25419, _25415 + (_25419 * 1664525u));
                        uint2 _25432 = _40194 ^ (_40194 >> uint2(16u));
                        uint _25434 = _25432.y;
                        uint _25438 = _25432.x + (_25434 * 1664525u);
                        uint2 _40195 = uint2(_25438, _25434 + (_25438 * 1664525u));
                        uint2 _25451 = _40195 ^ (_40195 >> uint2(16u));
                        float _25239 = _25212.x;
                        float _20138 = fract(((_5202._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_25025.x ^ _25025.y) >> 8u) * 5.9604644775390625e-08, float((_25077.x ^ _25077.y) >> 8u) * 5.9604644775390625e-08, _24969), mix(float((_25129.x ^ _25129.y) >> 8u) * 5.9604644775390625e-08, float((_25181.x ^ _25181.y) >> 8u) * 5.9604644775390625e-08, _24969), _24942.y))) + (0.5 * mix(mix(float((_25295.x ^ _25295.y) >> 8u) * 5.9604644775390625e-08, float((_25347.x ^ _25347.y) >> 8u) * 5.9604644775390625e-08, _25239), mix(float((_25399.x ^ _25399.y) >> 8u) * 5.9604644775390625e-08, float((_25451.x ^ _25451.y) >> 8u) * 5.9604644775390625e-08, _25239), _25212.y)));
                        float2 _20147 = float2(_20023 * 0.3300000131130218505859375, _5202._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25471 = fract(_20147);
                        int2 _25474 = int2(floor(_20147));
                        float2 _25482 = (_25471 * _25471) * (float2(3.0) - (_25471 * 2.0));
                        uint2 _25527 = (uint2(_25474) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25529 = _25527.y;
                        uint _25533 = _25527.x + (_25529 * 1664525u);
                        uint2 _40196 = uint2(_25533, _25529 + (_25533 * 1664525u));
                        uint2 _25546 = _40196 ^ (_40196 >> uint2(16u));
                        uint _25548 = _25546.y;
                        uint _25552 = _25546.x + (_25548 * 1664525u);
                        uint2 _40197 = uint2(_25552, _25548 + (_25552 * 1664525u));
                        uint2 _25565 = _40197 ^ (_40197 >> uint2(16u));
                        uint2 _25579 = (uint2(_25474 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25581 = _25579.y;
                        uint _25585 = _25579.x + (_25581 * 1664525u);
                        uint2 _40198 = uint2(_25585, _25581 + (_25585 * 1664525u));
                        uint2 _25598 = _40198 ^ (_40198 >> uint2(16u));
                        uint _25600 = _25598.y;
                        uint _25604 = _25598.x + (_25600 * 1664525u);
                        uint2 _40199 = uint2(_25604, _25600 + (_25604 * 1664525u));
                        uint2 _25617 = _40199 ^ (_40199 >> uint2(16u));
                        uint2 _25631 = (uint2(_25474 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25633 = _25631.y;
                        uint _25637 = _25631.x + (_25633 * 1664525u);
                        uint2 _40200 = uint2(_25637, _25633 + (_25637 * 1664525u));
                        uint2 _25650 = _40200 ^ (_40200 >> uint2(16u));
                        uint _25652 = _25650.y;
                        uint _25656 = _25650.x + (_25652 * 1664525u);
                        uint2 _40201 = uint2(_25656, _25652 + (_25656 * 1664525u));
                        uint2 _25669 = _40201 ^ (_40201 >> uint2(16u));
                        uint2 _25683 = (uint2(_25474 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25685 = _25683.y;
                        uint _25689 = _25683.x + (_25685 * 1664525u);
                        uint2 _40202 = uint2(_25689, _25685 + (_25689 * 1664525u));
                        uint2 _25702 = _40202 ^ (_40202 >> uint2(16u));
                        uint _25704 = _25702.y;
                        uint _25708 = _25702.x + (_25704 * 1664525u);
                        uint2 _40203 = uint2(_25708, _25704 + (_25708 * 1664525u));
                        uint2 _25721 = _40203 ^ (_40203 >> uint2(16u));
                        float _25509 = _25482.x;
                        float2 _20175 = float2((_20023 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5202._m0.z), _5202._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25741 = fract(_20175);
                        int2 _25744 = int2(floor(_20175));
                        float2 _25752 = (_25741 * _25741) * (float2(3.0) - (_25741 * 2.0));
                        uint2 _25797 = (uint2(_25744) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25799 = _25797.y;
                        uint _25803 = _25797.x + (_25799 * 1664525u);
                        uint2 _40204 = uint2(_25803, _25799 + (_25803 * 1664525u));
                        uint2 _25816 = _40204 ^ (_40204 >> uint2(16u));
                        uint _25818 = _25816.y;
                        uint _25822 = _25816.x + (_25818 * 1664525u);
                        uint2 _40205 = uint2(_25822, _25818 + (_25822 * 1664525u));
                        uint2 _25835 = _40205 ^ (_40205 >> uint2(16u));
                        uint2 _25849 = (uint2(_25744 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25851 = _25849.y;
                        uint _25855 = _25849.x + (_25851 * 1664525u);
                        uint2 _40206 = uint2(_25855, _25851 + (_25855 * 1664525u));
                        uint2 _25868 = _40206 ^ (_40206 >> uint2(16u));
                        uint _25870 = _25868.y;
                        uint _25874 = _25868.x + (_25870 * 1664525u);
                        uint2 _40207 = uint2(_25874, _25870 + (_25874 * 1664525u));
                        uint2 _25887 = _40207 ^ (_40207 >> uint2(16u));
                        uint2 _25901 = (uint2(_25744 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25903 = _25901.y;
                        uint _25907 = _25901.x + (_25903 * 1664525u);
                        uint2 _40208 = uint2(_25907, _25903 + (_25907 * 1664525u));
                        uint2 _25920 = _40208 ^ (_40208 >> uint2(16u));
                        uint _25922 = _25920.y;
                        uint _25926 = _25920.x + (_25922 * 1664525u);
                        uint2 _40209 = uint2(_25926, _25922 + (_25926 * 1664525u));
                        uint2 _25939 = _40209 ^ (_40209 >> uint2(16u));
                        uint2 _25953 = (uint2(_25744 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25955 = _25953.y;
                        uint _25959 = _25953.x + (_25955 * 1664525u);
                        uint2 _40210 = uint2(_25959, _25955 + (_25959 * 1664525u));
                        uint2 _25972 = _40210 ^ (_40210 >> uint2(16u));
                        uint _25974 = _25972.y;
                        uint _25978 = _25972.x + (_25974 * 1664525u);
                        uint2 _40211 = uint2(_25978, _25974 + (_25978 * 1664525u));
                        uint2 _25991 = _40211 ^ (_40211 >> uint2(16u));
                        float _25779 = _25752.x;
                        float2 _20189 = float2(_20023 * 2.099999904632568359375, _5202._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _26011 = fract(_20189);
                        int2 _26014 = int2(floor(_20189));
                        float2 _26022 = (_26011 * _26011) * (float2(3.0) - (_26011 * 2.0));
                        uint2 _26067 = (uint2(_26014) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26069 = _26067.y;
                        uint _26073 = _26067.x + (_26069 * 1664525u);
                        uint2 _40212 = uint2(_26073, _26069 + (_26073 * 1664525u));
                        uint2 _26086 = _40212 ^ (_40212 >> uint2(16u));
                        uint _26088 = _26086.y;
                        uint _26092 = _26086.x + (_26088 * 1664525u);
                        uint2 _40213 = uint2(_26092, _26088 + (_26092 * 1664525u));
                        uint2 _26105 = _40213 ^ (_40213 >> uint2(16u));
                        uint2 _26119 = (uint2(_26014 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26121 = _26119.y;
                        uint _26125 = _26119.x + (_26121 * 1664525u);
                        uint2 _40214 = uint2(_26125, _26121 + (_26125 * 1664525u));
                        uint2 _26138 = _40214 ^ (_40214 >> uint2(16u));
                        uint _26140 = _26138.y;
                        uint _26144 = _26138.x + (_26140 * 1664525u);
                        uint2 _40215 = uint2(_26144, _26140 + (_26144 * 1664525u));
                        uint2 _26157 = _40215 ^ (_40215 >> uint2(16u));
                        uint2 _26171 = (uint2(_26014 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26173 = _26171.y;
                        uint _26177 = _26171.x + (_26173 * 1664525u);
                        uint2 _40216 = uint2(_26177, _26173 + (_26177 * 1664525u));
                        uint2 _26190 = _40216 ^ (_40216 >> uint2(16u));
                        uint _26192 = _26190.y;
                        uint _26196 = _26190.x + (_26192 * 1664525u);
                        uint2 _40217 = uint2(_26196, _26192 + (_26196 * 1664525u));
                        uint2 _26209 = _40217 ^ (_40217 >> uint2(16u));
                        uint2 _26223 = (uint2(_26014 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26225 = _26223.y;
                        uint _26229 = _26223.x + (_26225 * 1664525u);
                        uint2 _40218 = uint2(_26229, _26225 + (_26229 * 1664525u));
                        uint2 _26242 = _40218 ^ (_40218 >> uint2(16u));
                        uint _26244 = _26242.y;
                        uint _26248 = _26242.x + (_26244 * 1664525u);
                        uint2 _40219 = uint2(_26248, _26244 + (_26248 * 1664525u));
                        uint2 _26261 = _40219 ^ (_40219 >> uint2(16u));
                        float _26049 = _26022.x;
                        float3 _20199 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1241.sample(_1241Smplr, float2(_24004.x, (_24004.y + 1.0) / _23980), gradient2d(_23967 * _24018, _23969 * _24018)).xyz, _1241.sample(_1241Smplr, float2(_24074.x, (_24074.y + 1.0) / _24050), gradient2d(_24037 * _24088, _24039 * _24088)).xyz, _20046), _1241.sample(_1241Smplr, float2(_24144.x, (_24144.y + 1.0) / _24120), gradient2d(_24107 * _24158, _24109 * _24158)).xyz, _20052), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1241.sample(_1241Smplr, float2(_24214.x, (_24214.y + 1.0) / _24190), gradient2d(_24177 * _24228, _24179 * _24228)).xyz, _1241.sample(_1241Smplr, float2(_24284.x, (_24284.y + 1.0) / _24260), gradient2d(_24247 * _24298, _24249 * _24298)).xyz, _20046), _1241.sample(_1241Smplr, float2(_24354.x, (_24354.y + 1.0) / _24330), gradient2d(_24317 * _24368, _24319 * _24368)).xyz, _20052), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _20138) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _20138))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _20138) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25565.x ^ _25565.y) >> 8u) * 5.9604644775390625e-08, float((_25617.x ^ _25617.y) >> 8u) * 5.9604644775390625e-08, _25509), mix(float((_25669.x ^ _25669.y) >> 8u) * 5.9604644775390625e-08, float((_25721.x ^ _25721.y) >> 8u) * 5.9604644775390625e-08, _25509), _25482.y)))));
                        float _20204 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25835.x ^ _25835.y) >> 8u) * 5.9604644775390625e-08, float((_25887.x ^ _25887.y) >> 8u) * 5.9604644775390625e-08, _25779), mix(float((_25939.x ^ _25939.y) >> 8u) * 5.9604644775390625e-08, float((_25991.x ^ _25991.y) >> 8u) * 5.9604644775390625e-08, _25779), _25752.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_26105.x ^ _26105.y) >> 8u) * 5.9604644775390625e-08, float((_26157.x ^ _26157.y) >> 8u) * 5.9604644775390625e-08, _26049), mix(float((_26209.x ^ _26209.y) >> 8u) * 5.9604644775390625e-08, float((_26261.x ^ _26261.y) >> 8u) * 5.9604644775390625e-08, _26049), _26022.y) - 0.5))));
                        float _20209 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24485.x ^ _24485.y) >> 8u) * 5.9604644775390625e-08, float((_24537.x ^ _24537.y) >> 8u) * 5.9604644775390625e-08, _24429), mix(float((_24589.x ^ _24589.y) >> 8u) * 5.9604644775390625e-08, float((_24641.x ^ _24641.y) >> 8u) * 5.9604644775390625e-08, _24429), _24402.y)) + (0.4000000059604644775390625 * mix(mix(float((_24755.x ^ _24755.y) >> 8u) * 5.9604644775390625e-08, float((_24807.x ^ _24807.y) >> 8u) * 5.9604644775390625e-08, _24699), mix(float((_24859.x ^ _24859.y) >> 8u) * 5.9604644775390625e-08, float((_24911.x ^ _24911.y) >> 8u) * 5.9604644775390625e-08, _24699), _24672.y)));
                        float _20226 = fast::max(fast::max(_37467, _19962 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _20003));
                        if ((_20226 * _5202._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5234 = float4(0.0);
                            break;
                        }
                        _37472 = float4(mix(mix(_37466, _21586 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19962)), ((_20199 * (1.0 - _20204)) * (0.800000011920928955078125 + _20209)) / fast::max(_1107._m0.xyz, float3(0.0500000007450580596923828125)), float3(_20003)), _20226);
                    }
                    else
                    {
                        float4 _37450;
                        do
                        {
                            if ((_1107._m13 & 2048) == 2048)
                            {
                                _37450 = mix(_1241.sample(_1241Smplr, _37449), _1245.sample(_1245Smplr, _37449), float4(_1107._m20));
                                break;
                            }
                            _37450 = _1241.sample(_1241Smplr, _37449);
                            break;
                        } while(false);
                        _37472 = _37450;
                    }
                    _37471 = _37472;
                }
                _37470 = _37471;
            }
            float4 _5803 = _37470 * _5202._m8;
            float4 _37475;
            if (_386._m26 == 2)
            {
                float3 _37473;
                do
                {
                    int3 _26352 = clamp(int3(floor(((_5202._m0 - _386._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_386._m5._m3.xyz) - int3(1));
                    int _26379 = (((((_26352.z * int(_386._m5._m3.y)) + _26352.y) * int(_386._m5._m3.x)) + _26352.x) * 2) + 1;
                    if (_1431._m0[_26379] < 3)
                    {
                        _37473 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1431._m0[_26379] < 6)
                        {
                            _37473 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1431._m0[_26379] < 9)
                            {
                                _37473 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _37473 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _26301 = _37473 * (0.5 + dot(_5803.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _37078 = _5803;
                _37078.x = _26301.x;
                _37078.y = _26301.y;
                _37078.z = _26301.z;
                _37475 = _37078;
            }
            else
            {
                _37475 = _5803;
            }
            out.m_5234 = _37475;
            if ((_1107._m13 & 65536) == 65536)
            {
                float _26398 = _5459 - _386._m17;
                float _26400 = fast::clamp(_26398 * 0.0078125, 0.0, 1.0);
                float3 _37971;
                float3 _37972;
                float3 _37977;
                if (_26400 < 1.0)
                {
                    float4 _37899;
                    float3 _37900;
                    if ((_1107._m13 & 131072) == 131072)
                    {
                        float _26477 = powr(1.0 + _1107._m10, 4.0);
                        _37900 = fast::normalize(_5202._m3);
                        _37899 = float4(_37475.xyz * powr(8.0 / (_26477 + 2.0), 0.4545454680919647216796875), _26477);
                    }
                    else
                    {
                        float3 _26539 = float3(_37438, 1.0);
                        float3 _26550 = float3(_1107._m9, _1107._m9, 1.0);
                        float3 _26577 = float3(_37438, 2.0);
                        float4 _26578 = _1083.sample(_1083Smplr, _26577.xy, uint(rint(_26577.z)));
                        float2 _26587;
                        _26587.x = _1083.calculate_clamped_lod(_1083Smplr, _37438);
                        _26587.y = _1083.calculate_unclamped_lod(_1083Smplr, _37438);
                        float3 _26598 = (_1083.sample(_1083Smplr, _26539.xy, uint(rint(_26539.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _26610 = (_1083.sample(_1083Smplr, _26539.xy, uint(rint(_26539.z)), level(fast::max(1.0, _26587.x))).xyz * 2.0) - float3(1.0);
                        float _26648 = length(_26598);
                        float _26654 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _26587.x, 0.0, 1.0);
                        float _26671 = length(_26610);
                        float _26627 = powr(1.0 + (_1107._m10 * _26578.w), 4.0);
                        _37900 = fast::normalize(float3x3(_5202._m4, _5202._m5, _5202._m3) * (((_1083.sample(_1083Smplr, _26539.xy, uint(rint(_26539.z))).xyz * 2.0) - float3(1.0)) * _26550));
                        _37899 = float4(_26578.xyz, _26627 * fast::min(1.0 / (1.0 + (_26627 * ((1.0 / fast::clamp(length((_26598 * (fast::min(_26648 + _26654, fast::max(_26648, 1.0)) / _26648)) * _26550), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26627 * ((1.0 / fast::clamp(length((_26610 * (fast::min(_26671 + _26654, fast::max(_26671, 1.0)) / _26671)) * _26550), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _26729 = powr(fast::max(_37899.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _26526 = _26729.x;
                    float4 _37085;
                    _37085.x = _26526;
                    float _26528 = _26729.y;
                    _37085.y = _26528;
                    float _26530 = _26729.z;
                    _37085.z = _26530;
                    float _26737 = fract(sin(dot(_5202._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _26412 = sin(_26737);
                    float _26414 = cos(_26737);
                    float3 _26852 = fast::normalize(_5202._m1);
                    float _26873 = 0.5 * _26852.z;
                    float4 _26911 = _1520.sample(_1520Smplr, _5202._m7);
                    float4 _26918 = _1520.sample(_1520Smplr, _5202._m7);
                    float _26883 = fast::max(0.25, _26911.y) * (1.0 - (_26918.x * _386._m16));
                    float3 _37902;
                    _37902 = float3(0.0);
                    for (int _37901 = 0; _37901 < _386._m27; )
                    {
                        float3 _26971 = (_386._m29[_37901]._m1.xyz * _386._m29[_37901]._m1.w) * _386._m13;
                        _37902 += (powr(fast::max(mix(float3(dot(_26971, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26971, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_386._m29[_37901]._m0.z, 0.0));
                        _37901++;
                        continue;
                    }
                    float3 _26906 = (powr(fast::max((powr(float3(2.0) + _978.sample(_978Smplr, _26852, level(6.0)).xyz, float3(2.0)) * float3(_386._m12)) * _26883, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26873)) + (((_37902 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26883), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26873));
                    float3 _37914;
                    float3 _37917;
                    if (_386._m23 == 0)
                    {
                        int3 _27012 = clamp(int3(floor(((_5202._m0 - _386._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_386._m5._m3.xyz) - int3(1));
                        int _27033 = ((((_27012.z * int(_386._m5._m3.y)) + _27012.y) * int(_386._m5._m3.x)) + _27012.x) * 2;
                        int _27039 = _27033 + 1;
                        float3 _37915;
                        float3 _37918;
                        _37918 = float3(0.0);
                        _37915 = float3(0.0);
                        float3 _38670;
                        float3 _38671;
                        for (int _37903 = 0; _37903 < _1431._m0[_27039]; _37918 = _38671, _37915 = _38670, _37903++)
                        {
                            int _26782 = _1431._m0[_27033] + _37903;
                            do
                            {
                                float3 _27079 = _4346._m1[_1448._m0[_26782]]._m0.xyz - _5202._m0;
                                float _27088 = fast::clamp(1.0 - (length(_27079) / _4346._m1[_1448._m0[_26782]]._m0.w), 0.0, 1.0);
                                if (_27088 <= 0.0)
                                {
                                    _38671 = _37918;
                                    _38670 = _37915;
                                    break;
                                }
                                float3 _27102 = fast::normalize(_386._m2 * float4(_27079, 0.0)).xyz;
                                bool _27113 = _1107._m13 != 0;
                                float _27117 = dot(_27102, _37900);
                                float _38486;
                                if ((((_1107._m7 & 112) != int(0u)) || ((_1107._m7 & 8) != int(0u))) || _27113)
                                {
                                    _38486 = abs(_27117);
                                }
                                else
                                {
                                    _38486 = fast::max(0.0, _27117);
                                }
                                if ((_27088 * _38486) <= 0.0)
                                {
                                    _38671 = _37918;
                                    _38670 = _37915;
                                    break;
                                }
                                float3 _27209 = (_4346._m1[_1448._m0[_26782]]._m1.xyz * _4346._m1[_1448._m0[_26782]]._m1.w) * _386._m13;
                                float3 _27222 = powr(fast::max(mix(float3(dot(_27209, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27209, float3(_386._m14)) * _27088, float3(0.0)), float3(2.2000000476837158203125));
                                float _38544;
                                do
                                {
                                    if (_4346._m1[_1448._m0[_26782]]._m2.x < 0.0)
                                    {
                                        _38544 = 1.0;
                                        break;
                                    }
                                    float2 _27285 = float2(int2(_3430.get_width(), _3430.get_height()));
                                    float2 _27292 = _4346._m1[_1448._m0[_26782]]._m2 / _27285;
                                    float3 _27302 = _5202._m0 - _4346._m1[_1448._m0[_26782]]._m0.xyz;
                                    float _27314 = ((_4346._m1[_1448._m0[_26782]]._m0.w * 3.0) * (length(_27302) / _4346._m1[_1448._m0[_26782]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27336 = (_5202._m0 + ((_5202._m1 * _27314) * (1.0 - fast::max(dot(_5202._m1, fast::normalize(-_27302)), 0.0)))) - _4346._m1[_1448._m0[_26782]]._m0.xyz;
                                    float _27342 = length(_27336) / _4346._m1[_1448._m0[_26782]]._m0.w;
                                    float3 _27473 = abs(_27336);
                                    float _27475 = _27473.x;
                                    float _27477 = _27473.y;
                                    bool _27478 = _27475 >= _27477;
                                    bool _27486;
                                    if (_27478)
                                    {
                                        _27486 = _27475 >= _27473.z;
                                    }
                                    else
                                    {
                                        _27486 = _27478;
                                    }
                                    int _38489;
                                    if (_27486)
                                    {
                                        _38489 = (_27336.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27512 = _27477 >= _27475;
                                        bool _27520;
                                        if (_27512)
                                        {
                                            _27520 = _27477 >= _27473.z;
                                        }
                                        else
                                        {
                                            _27520 = _27512;
                                        }
                                        int _38491;
                                        if (_27520)
                                        {
                                            _38491 = (_27336.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38491 = (_27336.z > 0.0) ? 4 : 5;
                                        }
                                        _38489 = _38491;
                                    }
                                    float3 _38494;
                                    float3 _38499;
                                    if (_38489 == 0)
                                    {
                                        _38499 = float3(0.0, -1.0, 0.0);
                                        _38494 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38495;
                                        float3 _38500;
                                        if (_38489 == 1)
                                        {
                                            _38500 = float3(0.0, -1.0, 0.0);
                                            _38495 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38496;
                                            float3 _38501;
                                            if (_38489 == 2)
                                            {
                                                _38501 = float3(0.0, 0.0, 1.0);
                                                _38496 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27584 = _38489 == 3;
                                                float3 _38497;
                                                if (_27584)
                                                {
                                                    _38497 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38497 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38489 == 4));
                                                }
                                                _38501 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27584));
                                                _38496 = _38497;
                                            }
                                            _38500 = _38501;
                                            _38495 = _38496;
                                        }
                                        _38499 = _38500;
                                        _38494 = _38495;
                                    }
                                    float2 _27354 = float2(0.5) / _27285;
                                    float2 _27357 = _27292 + _27354;
                                    float2 _27363 = (_27292 + float2(0.03125)) - _27354;
                                    float _27370 = _27088 * fast::clamp(1.0 - (_5459 * 0.00048828125), 0.0, 1.0);
                                    int _38504;
                                    if (_27370 > 0.300000011920928955078125)
                                    {
                                        _38504 = 1;
                                    }
                                    else
                                    {
                                        _38504 = (_27370 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27383 = max(1, (_386._m18 / _38504));
                                    float _38506;
                                    _38506 = 0.0;
                                    float _27457;
                                    for (int _38505 = 0; _38505 < _27383; _38506 = _27457, _38505++)
                                    {
                                        float3 _27429 = _27336 + (((_38494 * ((_26414 * _3695[_38505].x) - (_26412 * _3695[_38505].y))) - (_38499 * ((_26412 * _3695[_38505].x) + (_26414 * _3695[_38505].y)))) * _27314);
                                        float3 _27601 = abs(_27429);
                                        float _27603 = _27601.x;
                                        float _27605 = _27601.y;
                                        bool _27606 = _27603 >= _27605;
                                        bool _27614;
                                        if (_27606)
                                        {
                                            _27614 = _27603 >= _27601.z;
                                        }
                                        else
                                        {
                                            _27614 = _27606;
                                        }
                                        float _38507;
                                        float _38512;
                                        float _38517;
                                        int _38522;
                                        if (_27614)
                                        {
                                            bool _27620 = _27429.x > 0.0;
                                            float _38508;
                                            if (_27620)
                                            {
                                                _38508 = -_27429.z;
                                            }
                                            else
                                            {
                                                _38508 = _27429.z;
                                            }
                                            _38522 = _27620 ? 0 : 1;
                                            _38517 = _27603;
                                            _38512 = -_27429.y;
                                            _38507 = _38508;
                                        }
                                        else
                                        {
                                            bool _27640 = _27605 >= _27603;
                                            bool _27648;
                                            if (_27640)
                                            {
                                                _27648 = _27605 >= _27601.z;
                                            }
                                            else
                                            {
                                                _27648 = _27640;
                                            }
                                            float _38509;
                                            float _38514;
                                            float _38519;
                                            int _38524;
                                            if (_27648)
                                            {
                                                bool _27654 = _27429.y > 0.0;
                                                float _38515;
                                                if (_27654)
                                                {
                                                    _38515 = _27429.z;
                                                }
                                                else
                                                {
                                                    _38515 = -_27429.z;
                                                }
                                                _38524 = _27654 ? 2 : 3;
                                                _38519 = _27605;
                                                _38514 = _38515;
                                                _38509 = _27429.x;
                                            }
                                            else
                                            {
                                                bool _27672 = _27429.z > 0.0;
                                                float _38511;
                                                if (_27672)
                                                {
                                                    _38511 = _27429.x;
                                                }
                                                else
                                                {
                                                    _38511 = -_27429.x;
                                                }
                                                _38524 = _27672 ? 4 : 5;
                                                _38519 = _27601.z;
                                                _38514 = -_27429.y;
                                                _38509 = _38511;
                                            }
                                            _38522 = _38524;
                                            _38517 = _38519;
                                            _38512 = _38514;
                                            _38507 = _38509;
                                        }
                                        float2 _27697 = (float2(_38507, _38512) / float2(2.0 * _38517)) + float2(0.5);
                                        _27697.y = 1.0 - _27697.y;
                                        float3 _27453 = float3(fast::clamp(_27292 + (_27697 * float2(0.03125)), _27357, _27363), _27342);
                                        float _38527;
                                        do
                                        {
                                            if (_38522 == 0)
                                            {
                                                _38527 = _3430.sample_compare(_3430Smplr, _27453.xy, _27342);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38522 == 1)
                                                {
                                                    _38527 = _3441.sample_compare(_3441Smplr, _27453.xy, _27342);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38522 == 2)
                                                    {
                                                        _38527 = _3452.sample_compare(_3452Smplr, _27453.xy, _27342);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38522 == 3)
                                                        {
                                                            _38527 = _3463.sample_compare(_3463Smplr, _27453.xy, _27342);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38522 == 4)
                                                            {
                                                                _38527 = _3474.sample_compare(_3474Smplr, _27453.xy, _27342);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38527 = _3481.sample_compare(_3481Smplr, _27453.xy, _27342);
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
                                        _27457 = _38506 + _38527;
                                    }
                                    _38544 = _38506 / float(_27383);
                                    break;
                                } while(false);
                                if (_38544 <= 0.0)
                                {
                                    _38671 = _37918;
                                    _38670 = _37915;
                                    break;
                                }
                                bool _27150 = !_27113;
                                bool _27156;
                                if (_27150)
                                {
                                    _27156 = _386._m19 != 0;
                                }
                                else
                                {
                                    _27156 = _27150;
                                }
                                float _38657;
                                if (_27156)
                                {
                                    float _38624;
                                    do
                                    {
                                        float3 _27791 = fast::normalize(float3(dot(_27102, _5202._m4), dot(_27102, _5202._m5), dot(_27102, _5202._m3)));
                                        float2 _27804 = ((_27791.xy / float2(fast::max(_27791.z, 0.100000001490116119384765625))) * _6042) * _6042;
                                        float _27810 = length(_27804) / exp2(_5464.y);
                                        float _27912 = fast::clamp((_27810 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27912 <= 0.0)
                                        {
                                            _38624 = 1.0;
                                            break;
                                        }
                                        float3 _27919 = float3(_37438, 1.0);
                                        float4 _27921 = _1083.sample(_1083Smplr, _27919.xy, uint(rint(_27919.z)), level(_5464.y));
                                        float _27922 = _27921.w;
                                        float _27823 = 1.0 - _27922;
                                        float _27826 = _27912 * _27823;
                                        float _27843 = fast::clamp(ceil(((_27810 * _27826) * 2.0) * _386._m21), 1.0, 16.0 * _386._m21);
                                        float3 _27860 = float3((_27804 * _27826) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy)), _27823) / float3(_27843);
                                        float _38619;
                                        float3 _38622;
                                        _38622 = float3(_37438, _27922);
                                        _38619 = 0.0;
                                        int _38618 = 0;
                                        for (;;)
                                        {
                                            bool _27872 = _38618 < int(_27843);
                                            bool _27878;
                                            if (_27872)
                                            {
                                                _27878 = (_38619 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27878 = _27872;
                                            }
                                            if (_27878)
                                            {
                                                float3 _27882 = _38622 + _27860;
                                                float3 _27929 = float3(_27882.xy, 1.0);
                                                _38622 = _27882;
                                                _38619 = fast::max(_38619, _1083.sample(_1083Smplr, _27929.xy, uint(rint(_27929.z)), level(_5464.y)).w - _27882.z);
                                                _38618++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38624 = fast::clamp(1.0 - (_38619 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27163 = _38544 * _38624;
                                    if (_27163 <= 0.0)
                                    {
                                        _38671 = _37918;
                                        _38670 = _37915;
                                        break;
                                    }
                                    _38657 = _27163;
                                }
                                else
                                {
                                    _38657 = _38544;
                                }
                                float _27951 = fast::max(0.0, _27117);
                                float3 _27956 = fast::normalize(_27102 + _5455);
                                float _27969 = fast::max(0.0, dot(_5455, _37900));
                                float _27971 = _37899.w + 2.0;
                                float _27972 = 2.0 / _27971;
                                float _27978 = 1.0 - _27972;
                                float _28031 = 1.0 - fast::clamp(fast::max(0.0, dot(_27956, _5455)), 0.0, 1.0);
                                float _28034 = _28031 * _28031;
                                _38671 = _37918 + ((_27222 * _38486) * _38657);
                                _38670 = _37915 + (((_27222 * _38657) * (_37085.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26526, fast::max(_26528, _26530)), 0.0, 1.0)) - _37085.xyz) * ((_28034 * _28034) * _28031)))) * ((((_27971 * 0.5) * powr(fast::max(0.0, dot(_27956, _37900)), _37899.w)) * (0.5 / fast::max((_27969 * sqrt(((_27951 * _27951) * _27978) + _27972)) + (_27951 * sqrt(((_27969 * _27969) * _27978) + _27972)), 9.9999997473787516355514526367188e-05))) * _27951));
                                break;
                            } while(false);
                        }
                        _37917 = _37918;
                        _37914 = _37915;
                    }
                    else
                    {
                        _37917 = float3(0.0);
                        _37914 = float3(0.0);
                    }
                    float3 _37913;
                    float3 _37916;
                    _37916 = _37917;
                    _37913 = _37914;
                    spvUnsafeArray<uint4, 4> _26750;
                    float3 _39648;
                    float3 _39649;
                    for (int _37904 = 0; _37904 < _4376._m0; _37916 = _39649, _37913 = _39648, _37904++)
                    {
                        _26750[0] = _4383._m1[0u];
                        _26750[1] = _4383._m1[1u];
                        _26750[2] = _4383._m1[2u];
                        _26750[3] = _4383._m1[3u];
                        if ((_26750[_37904 >> 7][(_37904 >> 5) & 3] & (1u << uint(_37904 & 31))) != 0u)
                        {
                            float3 _38453;
                            float3 _38454;
                            do
                            {
                                float3 _28103 = _4376._m1[_37904]._m0.xyz - _5202._m0;
                                float _28112 = fast::clamp(1.0 - (length(_28103) / _4376._m1[_37904]._m0.w), 0.0, 1.0);
                                if (_28112 <= 0.0)
                                {
                                    _38454 = _37916;
                                    _38453 = _37913;
                                    break;
                                }
                                float3 _28126 = fast::normalize(_386._m2 * float4(_28103, 0.0)).xyz;
                                bool _28137 = _1107._m13 != 0;
                                float _28141 = dot(_28126, _37900);
                                float _38269;
                                if ((((_1107._m7 & 112) != int(0u)) || ((_1107._m7 & 8) != int(0u))) || _28137)
                                {
                                    _38269 = abs(_28141);
                                }
                                else
                                {
                                    _38269 = fast::max(0.0, _28141);
                                }
                                if ((_28112 * _38269) <= 0.0)
                                {
                                    _38454 = _37916;
                                    _38453 = _37913;
                                    break;
                                }
                                float3 _28233 = (_4376._m1[_37904]._m1.xyz * _4376._m1[_37904]._m1.w) * _386._m13;
                                float3 _28246 = powr(fast::max(mix(float3(dot(_28233, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28233, float3(_386._m14)) * _28112, float3(0.0)), float3(2.2000000476837158203125));
                                float _38327;
                                do
                                {
                                    if (_4376._m1[_37904]._m2.x < 0.0)
                                    {
                                        _38327 = 1.0;
                                        break;
                                    }
                                    float2 _28309 = float2(int2(_3430.get_width(), _3430.get_height()));
                                    float2 _28316 = _4376._m1[_37904]._m2 / _28309;
                                    float3 _28326 = _5202._m0 - _4376._m1[_37904]._m0.xyz;
                                    float _28338 = ((_4376._m1[_37904]._m0.w * 3.0) * (length(_28326) / _4376._m1[_37904]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _28360 = (_5202._m0 + ((_5202._m1 * _28338) * (1.0 - fast::max(dot(_5202._m1, fast::normalize(-_28326)), 0.0)))) - _4376._m1[_37904]._m0.xyz;
                                    float _28366 = length(_28360) / _4376._m1[_37904]._m0.w;
                                    float3 _28497 = abs(_28360);
                                    float _28499 = _28497.x;
                                    float _28501 = _28497.y;
                                    bool _28502 = _28499 >= _28501;
                                    bool _28510;
                                    if (_28502)
                                    {
                                        _28510 = _28499 >= _28497.z;
                                    }
                                    else
                                    {
                                        _28510 = _28502;
                                    }
                                    int _38272;
                                    if (_28510)
                                    {
                                        _38272 = (_28360.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _28536 = _28501 >= _28499;
                                        bool _28544;
                                        if (_28536)
                                        {
                                            _28544 = _28501 >= _28497.z;
                                        }
                                        else
                                        {
                                            _28544 = _28536;
                                        }
                                        int _38274;
                                        if (_28544)
                                        {
                                            _38274 = (_28360.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38274 = (_28360.z > 0.0) ? 4 : 5;
                                        }
                                        _38272 = _38274;
                                    }
                                    float3 _38277;
                                    float3 _38282;
                                    if (_38272 == 0)
                                    {
                                        _38282 = float3(0.0, -1.0, 0.0);
                                        _38277 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38278;
                                        float3 _38283;
                                        if (_38272 == 1)
                                        {
                                            _38283 = float3(0.0, -1.0, 0.0);
                                            _38278 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38279;
                                            float3 _38284;
                                            if (_38272 == 2)
                                            {
                                                _38284 = float3(0.0, 0.0, 1.0);
                                                _38279 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28608 = _38272 == 3;
                                                float3 _38280;
                                                if (_28608)
                                                {
                                                    _38280 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38280 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38272 == 4));
                                                }
                                                _38284 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28608));
                                                _38279 = _38280;
                                            }
                                            _38283 = _38284;
                                            _38278 = _38279;
                                        }
                                        _38282 = _38283;
                                        _38277 = _38278;
                                    }
                                    float2 _28378 = float2(0.5) / _28309;
                                    float2 _28381 = _28316 + _28378;
                                    float2 _28387 = (_28316 + float2(0.03125)) - _28378;
                                    float _28394 = _28112 * fast::clamp(1.0 - (_5459 * 0.00048828125), 0.0, 1.0);
                                    int _38287;
                                    if (_28394 > 0.300000011920928955078125)
                                    {
                                        _38287 = 1;
                                    }
                                    else
                                    {
                                        _38287 = (_28394 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _28407 = max(1, (_386._m18 / _38287));
                                    float _38289;
                                    _38289 = 0.0;
                                    float _28481;
                                    for (int _38288 = 0; _38288 < _28407; _38289 = _28481, _38288++)
                                    {
                                        float3 _28453 = _28360 + (((_38277 * ((_26414 * _3695[_38288].x) - (_26412 * _3695[_38288].y))) - (_38282 * ((_26412 * _3695[_38288].x) + (_26414 * _3695[_38288].y)))) * _28338);
                                        float3 _28625 = abs(_28453);
                                        float _28627 = _28625.x;
                                        float _28629 = _28625.y;
                                        bool _28630 = _28627 >= _28629;
                                        bool _28638;
                                        if (_28630)
                                        {
                                            _28638 = _28627 >= _28625.z;
                                        }
                                        else
                                        {
                                            _28638 = _28630;
                                        }
                                        float _38290;
                                        float _38295;
                                        float _38300;
                                        int _38305;
                                        if (_28638)
                                        {
                                            bool _28644 = _28453.x > 0.0;
                                            float _38291;
                                            if (_28644)
                                            {
                                                _38291 = -_28453.z;
                                            }
                                            else
                                            {
                                                _38291 = _28453.z;
                                            }
                                            _38305 = _28644 ? 0 : 1;
                                            _38300 = _28627;
                                            _38295 = -_28453.y;
                                            _38290 = _38291;
                                        }
                                        else
                                        {
                                            bool _28664 = _28629 >= _28627;
                                            bool _28672;
                                            if (_28664)
                                            {
                                                _28672 = _28629 >= _28625.z;
                                            }
                                            else
                                            {
                                                _28672 = _28664;
                                            }
                                            float _38292;
                                            float _38297;
                                            float _38302;
                                            int _38307;
                                            if (_28672)
                                            {
                                                bool _28678 = _28453.y > 0.0;
                                                float _38298;
                                                if (_28678)
                                                {
                                                    _38298 = _28453.z;
                                                }
                                                else
                                                {
                                                    _38298 = -_28453.z;
                                                }
                                                _38307 = _28678 ? 2 : 3;
                                                _38302 = _28629;
                                                _38297 = _38298;
                                                _38292 = _28453.x;
                                            }
                                            else
                                            {
                                                bool _28696 = _28453.z > 0.0;
                                                float _38294;
                                                if (_28696)
                                                {
                                                    _38294 = _28453.x;
                                                }
                                                else
                                                {
                                                    _38294 = -_28453.x;
                                                }
                                                _38307 = _28696 ? 4 : 5;
                                                _38302 = _28625.z;
                                                _38297 = -_28453.y;
                                                _38292 = _38294;
                                            }
                                            _38305 = _38307;
                                            _38300 = _38302;
                                            _38295 = _38297;
                                            _38290 = _38292;
                                        }
                                        float2 _28721 = (float2(_38290, _38295) / float2(2.0 * _38300)) + float2(0.5);
                                        _28721.y = 1.0 - _28721.y;
                                        float3 _28477 = float3(fast::clamp(_28316 + (_28721 * float2(0.03125)), _28381, _28387), _28366);
                                        float _38310;
                                        do
                                        {
                                            if (_38305 == 0)
                                            {
                                                _38310 = _3430.sample_compare(_3430Smplr, _28477.xy, _28366);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38305 == 1)
                                                {
                                                    _38310 = _3441.sample_compare(_3441Smplr, _28477.xy, _28366);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38305 == 2)
                                                    {
                                                        _38310 = _3452.sample_compare(_3452Smplr, _28477.xy, _28366);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38305 == 3)
                                                        {
                                                            _38310 = _3463.sample_compare(_3463Smplr, _28477.xy, _28366);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38305 == 4)
                                                            {
                                                                _38310 = _3474.sample_compare(_3474Smplr, _28477.xy, _28366);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38310 = _3481.sample_compare(_3481Smplr, _28477.xy, _28366);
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
                                        _28481 = _38289 + _38310;
                                    }
                                    _38327 = _38289 / float(_28407);
                                    break;
                                } while(false);
                                if (_38327 <= 0.0)
                                {
                                    _38454 = _37916;
                                    _38453 = _37913;
                                    break;
                                }
                                bool _28174 = !_28137;
                                bool _28180;
                                if (_28174)
                                {
                                    _28180 = _386._m19 != 0;
                                }
                                else
                                {
                                    _28180 = _28174;
                                }
                                float _38440;
                                if (_28180)
                                {
                                    float _38407;
                                    do
                                    {
                                        float3 _28815 = fast::normalize(float3(dot(_28126, _5202._m4), dot(_28126, _5202._m5), dot(_28126, _5202._m3)));
                                        float2 _28828 = ((_28815.xy / float2(fast::max(_28815.z, 0.100000001490116119384765625))) * _6042) * _6042;
                                        float _28834 = length(_28828) / exp2(_5464.y);
                                        float _28936 = fast::clamp((_28834 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28936 <= 0.0)
                                        {
                                            _38407 = 1.0;
                                            break;
                                        }
                                        float3 _28943 = float3(_37438, 1.0);
                                        float4 _28945 = _1083.sample(_1083Smplr, _28943.xy, uint(rint(_28943.z)), level(_5464.y));
                                        float _28946 = _28945.w;
                                        float _28847 = 1.0 - _28946;
                                        float _28850 = _28936 * _28847;
                                        float _28867 = fast::clamp(ceil(((_28834 * _28850) * 2.0) * _386._m21), 1.0, 16.0 * _386._m21);
                                        float3 _28884 = float3((_28828 * _28850) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy)), _28847) / float3(_28867);
                                        float _38402;
                                        float3 _38405;
                                        _38405 = float3(_37438, _28946);
                                        _38402 = 0.0;
                                        int _38401 = 0;
                                        for (;;)
                                        {
                                            bool _28896 = _38401 < int(_28867);
                                            bool _28902;
                                            if (_28896)
                                            {
                                                _28902 = (_38402 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28902 = _28896;
                                            }
                                            if (_28902)
                                            {
                                                float3 _28906 = _38405 + _28884;
                                                float3 _28953 = float3(_28906.xy, 1.0);
                                                _38405 = _28906;
                                                _38402 = fast::max(_38402, _1083.sample(_1083Smplr, _28953.xy, uint(rint(_28953.z)), level(_5464.y)).w - _28906.z);
                                                _38401++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38407 = fast::clamp(1.0 - (_38402 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _28187 = _38327 * _38407;
                                    if (_28187 <= 0.0)
                                    {
                                        _38454 = _37916;
                                        _38453 = _37913;
                                        break;
                                    }
                                    _38440 = _28187;
                                }
                                else
                                {
                                    _38440 = _38327;
                                }
                                float _28975 = fast::max(0.0, _28141);
                                float3 _28980 = fast::normalize(_28126 + _5455);
                                float _28993 = fast::max(0.0, dot(_5455, _37900));
                                float _28995 = _37899.w + 2.0;
                                float _28996 = 2.0 / _28995;
                                float _29002 = 1.0 - _28996;
                                float _29055 = 1.0 - fast::clamp(fast::max(0.0, dot(_28980, _5455)), 0.0, 1.0);
                                float _29058 = _29055 * _29055;
                                _38454 = _37916 + ((_28246 * _38269) * _38440);
                                _38453 = _37913 + (((_28246 * _38440) * (_37085.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26526, fast::max(_26528, _26530)), 0.0, 1.0)) - _37085.xyz) * ((_29058 * _29058) * _29055)))) * ((((_28995 * 0.5) * powr(fast::max(0.0, dot(_28980, _37900)), _37899.w)) * (0.5 / fast::max((_28993 * sqrt(((_28975 * _28975) * _29002) + _28996)) + (_28975 * sqrt(((_28993 * _28993) * _29002) + _28996)), 9.9999997473787516355514526367188e-05))) * _28975));
                                break;
                            } while(false);
                            _39649 = _38454;
                            _39648 = _38453;
                        }
                        else
                        {
                            _39649 = _37916;
                            _39648 = _37913;
                        }
                    }
                    float3 _37967;
                    do
                    {
                        float4 _29174 = _1505.sample(_1505Smplr, _5202._m7);
                        float3 _29182 = ((_29174.xyz * 2.0) - float3(1.0)) * _386._m15;
                        float _29100 = length(_29182);
                        if (_29100 == 0.0)
                        {
                            _37967 = _37916;
                            break;
                        }
                        float _29126 = _29100 * ((dot(_5202._m3, fast::normalize(float3x3(_386._m2[0].xyz, _386._m2[1].xyz, _386._m2[2].xyz) * _29182)) < (-0.25)) ? 0.25 : 1.0);
                        if (_29126 == 0.0)
                        {
                            _37967 = _37916;
                            break;
                        }
                        float3 _29142 = (_5202._m0 * 0.0500000007450580596923828125) + float3(float(_386._m11) * 0.0005000000237487256526947021484375);
                        float3 _29197 = floor(_29142);
                        float3 _29200 = _29142 - _29197;
                        float3 _29208 = (_29200 * _29200) * (float3(3.0) - (_29200 * 2.0));
                        float3 _29282 = fract(_29197 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29291 = _29282 + float3(dot(_29282, _29282.yxz + float3(19.1900005340576171875)));
                        float _29293 = _29291.x;
                        float _29295 = _29291.y;
                        float _29298 = _29291.z;
                        float3 _29325 = fract((_29197 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29334 = _29325 + float3(dot(_29325, _29325.yxz + float3(19.1900005340576171875)));
                        float _29336 = _29334.x;
                        float _29338 = _29334.y;
                        float _29341 = _29334.z;
                        float _29222 = _29208.x;
                        float3 _29368 = fract((_29197 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29377 = _29368 + float3(dot(_29368, _29368.yxz + float3(19.1900005340576171875)));
                        float _29379 = _29377.x;
                        float _29381 = _29377.y;
                        float _29384 = _29377.z;
                        float3 _29411 = fract((_29197 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29420 = _29411 + float3(dot(_29411, _29411.yxz + float3(19.1900005340576171875)));
                        float _29422 = _29420.x;
                        float _29424 = _29420.y;
                        float _29427 = _29420.z;
                        float _29240 = _29208.z;
                        float3 _29454 = fract((_29197 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29463 = _29454 + float3(dot(_29454, _29454.yxz + float3(19.1900005340576171875)));
                        float _29465 = _29463.x;
                        float _29467 = _29463.y;
                        float _29470 = _29463.z;
                        float3 _29497 = fract((_29197 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29506 = _29497 + float3(dot(_29497, _29497.yxz + float3(19.1900005340576171875)));
                        float _29508 = _29506.x;
                        float _29510 = _29506.y;
                        float _29513 = _29506.z;
                        float3 _29540 = fract((_29197 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29549 = _29540 + float3(dot(_29540, _29540.yxz + float3(19.1900005340576171875)));
                        float _29551 = _29549.x;
                        float _29553 = _29549.y;
                        float _29556 = _29549.z;
                        float3 _29583 = fract((_29197 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29592 = _29583 + float3(dot(_29583, _29583.yxz + float3(19.1900005340576171875)));
                        float _29594 = _29592.x;
                        float _29596 = _29592.y;
                        float _29599 = _29592.z;
                        float _29277 = mix(mix(mix(dot(_29200, float3(-1.0) + (fract(float3((_29293 + _29295) * _29298, (_29293 + _29298) * _29295, (_29295 + _29298) * _29293)) * 2.0)), dot(_29200 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_29336 + _29338) * _29341, (_29336 + _29341) * _29338, (_29338 + _29341) * _29336)) * 2.0)), _29222), mix(dot(_29200 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29379 + _29381) * _29384, (_29379 + _29384) * _29381, (_29381 + _29384) * _29379)) * 2.0)), dot(_29200 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29422 + _29424) * _29427, (_29422 + _29427) * _29424, (_29424 + _29427) * _29422)) * 2.0)), _29222), _29240), mix(mix(dot(_29200 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29465 + _29467) * _29470, (_29465 + _29470) * _29467, (_29467 + _29470) * _29465)) * 2.0)), dot(_29200 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29508 + _29510) * _29513, (_29508 + _29513) * _29510, (_29510 + _29513) * _29508)) * 2.0)), _29222), mix(dot(_29200 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_29551 + _29553) * _29556, (_29551 + _29556) * _29553, (_29553 + _29556) * _29551)) * 2.0)), dot(_29200 - float3(1.0), float3(-1.0) + (fract(float3((_29594 + _29596) * _29599, (_29594 + _29599) * _29596, (_29596 + _29599) * _29594)) * 2.0)), _29222), _29240), _29208.y);
                        _37967 = _37916 + fast::max(float3(0.0), ((_26906 + _37916) * _29126) * fast::clamp(powr(1.019999980926513671875 - abs(_29277), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29649 = (_1107._m7 & 112) != int(0u);
                    bool _29653 = (_1107._m7 & 8) != int(0u);
                    bool _29656 = _1107._m13 != 0;
                    float _29794 = 1.0 - fast::clamp(_26398 * 0.001953125, 0.0, 1.0);
                    float3 _37969;
                    float3 _37970;
                    _37970 = _37967;
                    _37969 = _37913;
                    float3 _39662;
                    float3 _39663;
                    float _39818;
                    float _38117;
                    for (int _37968 = 0; _37968 < _386._m27; _38117 = _39818, _37970 = _39663, _37969 = _39662, _37968++)
                    {
                        float3 _29678 = fast::normalize(_386._m2 * float4(_386._m29[_37968]._m0.xyz, 0.0)).xyz;
                        float _29682 = dot(_29678, _37900);
                        float _38085;
                        if ((_29649 || _29653) || _29656)
                        {
                            _38085 = abs(_29682);
                        }
                        else
                        {
                            _38085 = fast::max(0.0, _29682);
                        }
                        if (_38085 <= 0.0)
                        {
                            _39818 = _38117;
                            _39663 = _37970;
                            _39662 = _37969;
                            continue;
                        }
                        float _38161;
                        if (_386._m29[_37968]._m5 > 0.0)
                        {
                            float _29838 = mix(1.0, _2874.sample(_2874Smplr, (((_5202._m0.xy + (_386._m41.xy * (_386._m41.z - _5202._m0.z))) - _386._m40.xy) * _386._m40.zw), level(0.0)).x, _386._m29[_37968]._m5 * fast::clamp(1.0 - ((_5202._m0.z - _386._m41.z) * _386._m41.w), 0.0, 1.0));
                            if (_29838 <= 0.0)
                            {
                                _39818 = _38117;
                                _39663 = _37970;
                                _39662 = _37969;
                                continue;
                            }
                            _38161 = _29838;
                        }
                        else
                        {
                            _38161 = 1.0;
                        }
                        float _38112;
                        do
                        {
                            if (_386._m29[_37968]._m3 == 0)
                            {
                                _38112 = 1.0;
                                break;
                            }
                            float2 _29890 = float2(1.0) / float2(int3(_2990.get_width(), _2990.get_height(), _2990.get_array_size()).xy);
                            bool _38104;
                            float _38113;
                            int _38088 = 0;
                            for (;;)
                            {
                                if (_38088 < _386._m29[_37968]._m3)
                                {
                                    int _29973 = _38088 / 4;
                                    int _29975 = spvSMod(_38088, 4);
                                    float4 _29991 = _386._m29[_37968]._m7[_38088] * float4(_5202._m0 + (_26852 * _386._m29[_37968]._m2[_29973][_29975]), 1.0);
                                    float _29994 = _29991.x * 0.5;
                                    float _29995 = _29994 + 0.5;
                                    float _29998 = _29991.y * 0.5;
                                    float _29999 = 0.5 - _29998;
                                    float _30001 = _29991.z;
                                    float3 _30002 = float3(_29995, _29999, _30001);
                                    float _30018 = _29890.x * 2.0;
                                    float _30019 = fast::min(fast::min(_29995, _29999), fast::min(0.5 - _29994, _29998 + 0.5)) - _30018;
                                    if ((isunordered(_30019, 0.0) || _30019 < 0.0))
                                    {
                                        _38088++;
                                        continue;
                                    }
                                    float _30067 = float(_386._m29[_37968]._m4 + _38088);
                                    int _38089;
                                    float _38090;
                                    _38090 = 0.0;
                                    _38089 = -1;
                                    float _38111;
                                    for (; _38089 <= 1; _38090 = _38111, _38089++)
                                    {
                                        _38111 = _38090;
                                        for (int _38109 = -1; _38109 <= 1; )
                                        {
                                            float4 _30094 = float4(_30002.xy + (float2(float(_38089), float(_38109)) * _29890), _30067, _30001);
                                            _38111 += _2990.sample_compare(_2990Smplr, _30094.xy, uint(rint(_30094.z)), _30001);
                                            _38109++;
                                            continue;
                                        }
                                    }
                                    float _30108 = _38090 * 0.111111111938953399658203125;
                                    int _30039 = _38088 + 1;
                                    bool _30045 = _386._m29[_37968]._m6 > 0.0;
                                    float _38091;
                                    if ((_30039 == _386._m29[_37968]._m3) && _30045)
                                    {
                                        _38091 = mix(1.0, _30108, fast::clamp(_30019 / _386._m29[_37968]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _38091 = _30108;
                                    }
                                    float _29915 = _30019 * 10.0;
                                    bool _29917 = _29915 < 1.0;
                                    bool _29924;
                                    if (_29917)
                                    {
                                        _29924 = _30039 < _386._m29[_37968]._m3;
                                    }
                                    else
                                    {
                                        _29924 = _29917;
                                    }
                                    float _38101;
                                    if (_29924)
                                    {
                                        float4 _30133 = _386._m29[_37968]._m7[_30039] * float4(_5202._m0 + (_26852 * _386._m29[_37968]._m2[_30039 / 4][spvSMod(_30039, 4)]), 1.0);
                                        float _30136 = _30133.x * 0.5;
                                        float _30137 = _30136 + 0.5;
                                        float _30140 = _30133.y * 0.5;
                                        float _30141 = 0.5 - _30140;
                                        float _30143 = _30133.z;
                                        float3 _30144 = float3(_30137, _30141, _30143);
                                        float _30161 = fast::min(fast::min(_30137, _30141), fast::min(0.5 - _30136, _30140 + 0.5)) - _30018;
                                        float _38102;
                                        if (_30161 >= 0.0)
                                        {
                                            float _30209 = float(_386._m29[_37968]._m4 + _30039);
                                            int _38096;
                                            float _38097;
                                            _38097 = 0.0;
                                            _38096 = -1;
                                            float _38108;
                                            for (; _38096 <= 1; _38097 = _38108, _38096++)
                                            {
                                                _38108 = _38097;
                                                for (int _38106 = -1; _38106 <= 1; )
                                                {
                                                    float4 _30236 = float4(_30144.xy + (float2(float(_38096), float(_38106)) * _29890), _30209, _30143);
                                                    _38108 += _2990.sample_compare(_2990Smplr, _30236.xy, uint(rint(_30236.z)), _30143);
                                                    _38106++;
                                                    continue;
                                                }
                                            }
                                            float _30250 = _38097 * 0.111111111938953399658203125;
                                            float _38098;
                                            if (((_38088 + 2) == _386._m29[_37968]._m3) && _30045)
                                            {
                                                _38098 = mix(1.0, _30250, fast::clamp(_30161 / _386._m29[_37968]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _38098 = _30250;
                                            }
                                            _38102 = mix(_38098, _38091, _29915);
                                        }
                                        else
                                        {
                                            float _38103;
                                            if (_30045)
                                            {
                                                _38103 = mix(1.0, _38091, _29915);
                                            }
                                            else
                                            {
                                                _38103 = _38091;
                                            }
                                            _38102 = _38103;
                                        }
                                        _38101 = _38102;
                                    }
                                    else
                                    {
                                        _38101 = _38091;
                                    }
                                    _38113 = _38101;
                                    _38104 = true;
                                    break;
                                }
                                else
                                {
                                    _38113 = _38117;
                                    _38104 = false;
                                    break;
                                }
                            }
                            if (_38104)
                            {
                                _38112 = _38113;
                                break;
                            }
                            _38112 = 1.0;
                            break;
                        } while(false);
                        float _29724 = _38161 * _38112;
                        if (_29724 <= 0.0)
                        {
                            _39818 = _38112;
                            _39663 = _37970;
                            _39662 = _37969;
                            continue;
                        }
                        bool _29730 = !_29656;
                        bool _29736;
                        if (_29730)
                        {
                            _29736 = _386._m19 != 0;
                        }
                        else
                        {
                            _29736 = _29730;
                        }
                        bool _29742;
                        if (_29736)
                        {
                            _29742 = _6042 != 0.0;
                        }
                        else
                        {
                            _29742 = _29736;
                        }
                        float _38259;
                        if (_29742 && (_29794 > 0.0))
                        {
                            float _38214;
                            do
                            {
                                float3 _30288 = fast::normalize(float3(dot(_29678, _5202._m4), dot(_29678, _5202._m5), dot(_29678, _5202._m3)));
                                float2 _30301 = ((_30288.xy / float2(fast::max(_30288.z, 0.100000001490116119384765625))) * _6042) * _6042;
                                float _30307 = length(_30301) / exp2(_5464.y);
                                float _30409 = fast::clamp((_30307 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_30409 <= 0.0)
                                {
                                    _38214 = 1.0;
                                    break;
                                }
                                float3 _30416 = float3(_37438, 1.0);
                                float4 _30418 = _1083.sample(_1083Smplr, _30416.xy, uint(rint(_30416.z)), level(_5464.y));
                                float _30419 = _30418.w;
                                float _30320 = 1.0 - _30419;
                                float _30323 = _30409 * _30320;
                                float _30340 = fast::clamp(ceil(((_30307 * _30323) * 2.0) * _386._m21), 1.0, 16.0 * _386._m21);
                                float3 _30357 = float3((_30301 * _30323) * (float2(1.0) / float2(int3(_1083.get_width(), _1083.get_height(), _1083.get_array_size()).xy)), _30320) / float3(_30340);
                                float _38209;
                                float3 _38212;
                                _38212 = float3(_37438, _30419);
                                _38209 = 0.0;
                                int _38208 = 0;
                                for (;;)
                                {
                                    bool _30369 = _38208 < int(_30340);
                                    bool _30375;
                                    if (_30369)
                                    {
                                        _30375 = (_38209 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _30375 = _30369;
                                    }
                                    if (_30375)
                                    {
                                        float3 _30379 = _38212 + _30357;
                                        float3 _30426 = float3(_30379.xy, 1.0);
                                        _38212 = _30379;
                                        _38209 = fast::max(_38209, _1083.sample(_1083Smplr, _30426.xy, uint(rint(_30426.z)), level(_5464.y)).w - _30379.z);
                                        _38208++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _38214 = fast::clamp(1.0 - (_38209 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29754 = _29724 * mix(1.0, _38214, _29794);
                            if (_29754 <= 0.0)
                            {
                                _39818 = _38112;
                                _39663 = _37970;
                                _39662 = _37969;
                                continue;
                            }
                            _38259 = _29754;
                        }
                        else
                        {
                            _38259 = _29724;
                        }
                        float3 _30449 = (_386._m29[_37968]._m1.xyz * _386._m29[_37968]._m1.w) * _386._m13;
                        float3 _30462 = powr(fast::max(mix(float3(dot(_30449, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30449, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _30481 = fast::max(0.0, _29682);
                        float3 _30486 = fast::normalize(_29678 + _5455);
                        float _30499 = fast::max(0.0, dot(_5455, _37900));
                        float _30501 = _37899.w + 2.0;
                        float _30502 = 2.0 / _30501;
                        float _30508 = 1.0 - _30502;
                        float _30561 = 1.0 - fast::clamp(fast::max(0.0, dot(_30486, _5455)), 0.0, 1.0);
                        float _30564 = _30561 * _30561;
                        _39818 = _38112;
                        _39663 = _37970 + ((_30462 * _38085) * _38259);
                        _39662 = _37969 + (((_30462 * _38259) * (_37085.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26526, fast::max(_26528, _26530)), 0.0, 1.0)) - _37085.xyz) * ((_30564 * _30564) * _30561)))) * ((((_30501 * 0.5) * powr(fast::max(0.0, dot(_30486, _37900)), _37899.w)) * (0.5 / fast::max((_30499 * sqrt(((_30481 * _30481) * _30508) + _30502)) + (_30481 * sqrt(((_30499 * _30499) * _30508) + _30502)), 9.9999997473787516355514526367188e-05))) * _30481));
                    }
                    _37977 = _37969;
                    _37972 = _37970;
                    _37971 = _26906;
                }
                else
                {
                    _37977 = float3(0.0);
                    _37972 = float3(0.0);
                    _37971 = float3(0.0);
                }
                float3 _37986;
                float3 _37987;
                float3 _37988;
                if (_26400 > 0.0)
                {
                    float3 _26438 = float3(_26400);
                    bool _30612;
                    if (_5394)
                    {
                        _30612 = (_1107._m7 & 120) == 0;
                    }
                    else
                    {
                        _30612 = _5394;
                    }
                    float3 _30615 = fast::normalize(_5202._m1);
                    float3 _37974;
                    _37974 = float3(0.0);
                    float3 _39664;
                    for (int _37973 = 0; _37973 < _386._m27; _37974 = _39664, _37973++)
                    {
                        float _30628 = dot(_386._m29[_37973]._m0.xyz, _30615);
                        float _38063;
                        if (_30612)
                        {
                            _38063 = fast::max(0.0, _30628);
                        }
                        else
                        {
                            _38063 = abs(_30628);
                        }
                        if (_38063 <= 0.0)
                        {
                            _39664 = _37974;
                            continue;
                        }
                        float _38065;
                        if (_386._m29[_37973]._m5 > 0.0)
                        {
                            _38065 = mix(1.0, _2874.sample(_2874Smplr, (((_5202._m0.xy + (_386._m41.xy * (_386._m41.z - _5202._m0.z))) - _386._m40.xy) * _386._m40.zw), level(0.0)).x, _386._m29[_37973]._m5 * fast::clamp(1.0 - ((_5202._m0.z - _386._m41.z) * _386._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _38065 = 1.0;
                        }
                        float _38078;
                        if (_38065 > 0.0)
                        {
                            float _38068;
                            do
                            {
                                int _30744 = _386._m29[_37973]._m3 - 1;
                                if (_30744 < 0)
                                {
                                    _38068 = 1.0;
                                    break;
                                }
                                float4 _30825 = _386._m29[_37973]._m7[_30744] * float4(_5202._m0 + (_30615 * _386._m29[_37973]._m2[_30744 / 4][spvSMod(_30744, 4)]), 1.0);
                                float _30828 = _30825.x * 0.5;
                                float _30829 = _30828 + 0.5;
                                float _30832 = _30825.y * 0.5;
                                float _30833 = 0.5 - _30832;
                                float _30835 = _30825.z;
                                float _30853 = fast::min(fast::min(_30829, _30833), fast::min(0.5 - _30828, _30832 + 0.5)) - ((float2(1.0) / float2(int3(_2990.get_width(), _2990.get_height(), _2990.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30853, 0.0) || _30853 < 0.0))
                                {
                                    _38068 = 1.0;
                                    break;
                                }
                                float4 _30780 = float4(_30829, _30833, float(_386._m29[_37973]._m4 + _30744), _30835);
                                float _30782 = _2990.sample_compare(_2990Smplr, _30780.xy, uint(rint(_30780.z)), _30835);
                                float _38067;
                                if (_386._m29[_37973]._m6 > 0.0)
                                {
                                    _38067 = mix(1.0, _30782, fast::clamp(_30853 / _386._m29[_37973]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38067 = _30782;
                                }
                                _38068 = _38067;
                                break;
                            } while(false);
                            _38078 = _38065 * _38068;
                        }
                        else
                        {
                            _38078 = _38065;
                        }
                        float3 _30875 = (_386._m29[_37973]._m1.xyz * _386._m29[_37973]._m1.w) * _386._m13;
                        _39664 = _37974 + ((powr(fast::max(mix(float3(dot(_30875, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30875, float3(_386._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38063) * _38078);
                    }
                    _37988 = mix(_37971, _5202._m9, _26438);
                    _37987 = mix(_37972, _5202._m10 + _37974, _26438);
                    _37986 = _37977 * (1.0 - _26400);
                }
                else
                {
                    _37988 = _37971;
                    _37987 = _37972;
                    _37986 = _37977;
                }
                float4 _5854 = out.m_5234;
                float3 _30909 = powr(fast::max((powr(fast::max(_5854.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37988 + _37987, float3(_1107._m18))) + (_37986 * _1107._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5234.x = _30909.x;
                out.m_5234.y = _30909.y;
                out.m_5234.z = _30909.z;
            }
            if ((_1107._m13 & 262144) == 262144)
            {
                float4 _5879 = out.m_5234;
                float3 _5881 = _5879.xyz + (_37475.xyz * _1107._m19);
                out.m_5234.x = _5881.x;
                out.m_5234.y = _5881.y;
                out.m_5234.z = _5881.z;
            }
            float4 _5889 = out.m_5234;
            float4 _38061;
            do
            {
                float _31037 = _386._m6.w * _386._m34;
                float3 _31111 = transpose(float3x3(_386._m2[0].xyz, _386._m2[1].xyz, _386._m2[2].xyz)) * _386._m2[3].xyz;
                float3 _31112 = -_31111;
                float _31064 = _31112.z;
                float _31068 = fast::min(_31064, _5202._m0.z);
                float _31072 = fast::max(_31064, _5202._m0.z);
                float _31075 = _31072 - _31068;
                float _38038;
                if (_31075 > 1.0)
                {
                    _38038 = ((fast::min(_31072, _386._m35) - fast::min(_31068, _386._m35)) + (_386._m37 * (exp((-fast::max(fast::max(_31068, _386._m35) - _386._m35, 0.0)) / _386._m37) - exp((-fast::max(fast::max(_31072, _386._m35) - _386._m35, 0.0)) / _386._m37)))) / _31075;
                }
                else
                {
                    _38038 = exp((-fast::max((0.5 * (_31068 + _31072)) - _386._m35, 0.0)) / _386._m37);
                }
                float _31051 = _31037 * smoothstep(_386._m7.x, fast::max(_386._m7.y, _386._m7.x + 1.0), _5459 * mix(_38038, 1.0, _386._m36));
                float _38043;
                do
                {
                    if (_386._m6.w <= 0.0)
                    {
                        _38043 = 0.0;
                        break;
                    }
                    float _38039;
                    do
                    {
                        if (_386._m28.y <= 0.0)
                        {
                            _38039 = 0.0;
                            break;
                        }
                        _38039 = smoothstep(_386._m28.x, fast::max(_386._m28.y, _386._m28.x + 1.0), distance(_31112, _5202._m0));
                        break;
                    } while(false);
                    float _38042;
                    do
                    {
                        if (_386._m7.w <= 0.0)
                        {
                            _38042 = 0.0;
                            break;
                        }
                        float _38041;
                        _38041 = 0.0;
                        for (int _38040 = 0; _38040 < 16; )
                        {
                            float2 _31279 = mix(_31112.xy, _5202._m0.xy, float2((float(_38040) + 0.5) * 0.0625));
                            float2 _31290 = fast::min(_31279 - _386._m8.xy, _386._m8.zw - _31279);
                            _38041 += (1.0 - smoothstep(0.0, _386._m7.w, fast::min(_31290.x, _31290.y)));
                            _38040++;
                            continue;
                        }
                        _38042 = 1.0 - exp(-(((_38041 * 0.375) * distance(_31112.xy, _5202._m0.xy)) / _386._m7.w));
                        break;
                    } while(false);
                    _38043 = _386._m6.w * fast::max(_38039, _38042);
                    break;
                } while(false);
                float _38050;
                if ((_1107._m13 & 16777216) == 16777216)
                {
                    _38050 = 1.0 - smoothstep(_1107._m23, _1107._m24, _5459);
                }
                else
                {
                    _38050 = 1.0;
                }
                if ((_1107._m13 & 67108864) == 67108864)
                {
                    float3 _30951 = mix(_5889.xyz, _386._m6.xyz, float3(_31051));
                    float4 _37336;
                    _37336.x = _30951.x;
                    _37336.y = _30951.y;
                    _37336.z = _30951.z;
                    float3 _31330 = fast::normalize(_5202._m0 + _31111);
                    float4 _31364 = _978.sample(_978Smplr, float3(-_31330.x, _31330.yz));
                    float _31387 = fast::max(dot(_31330, _386._m31.xyz), 0.0);
                    float _31391 = 1.0 - abs(_31330.z);
                    float _38056;
                    do
                    {
                        if (_386._m7.z <= 0.0)
                        {
                            _38056 = 0.0;
                            break;
                        }
                        float3 _31446 = fast::normalize(_31330);
                        float _31448 = _31446.z;
                        float _38055;
                        if (_31448 > 0.0)
                        {
                            _38055 = fast::clamp((fast::max(_386._m35 - _31064, 0.0) + (_386._m37 * exp((-fast::max(fast::max(_31064, _386._m35) - _386._m35, 0.0)) / _386._m37))) / (_31448 * _386._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38055 = 1.0;
                        }
                        _38056 = (_31037 * (1.0 - smoothstep(0.0, _386._m7.z, _31448))) * mix(_38055, 1.0, _386._m36);
                        break;
                    } while(false);
                    _38061 = float4(mix(_37336.xyz, mix((_31364.xyz * _386._m30.xyz) + (_386._m33.xyz * ((((((_31387 * _31387) * _31387) * _31387) * _31391) * _31391) + (0.5 * powr(_31387, 64.0)))), _386._m6.xyz, float3(fast::max(_38056, _386._m6.w * _386._m30.w))), float3(_38043)), _5889.w * _38050);
                    break;
                }
                float4 _38062;
                if (_1107._m25 < 0.0)
                {
                    float3 _30988 = mix(_5889.xyz, _386._m6.xyz, float3(_31051));
                    float4 _37358 = _5889;
                    _37358.x = _30988.x;
                    _37358.y = _30988.y;
                    _37358.z = _30988.z;
                    float3 _31531 = fast::normalize(_5202._m0 + _31111);
                    float4 _31565 = _978.sample(_978Smplr, float3(-_31531.x, _31531.yz));
                    float _31588 = fast::max(dot(_31531, _386._m31.xyz), 0.0);
                    float _31592 = 1.0 - abs(_31531.z);
                    float _38052;
                    do
                    {
                        if (_386._m7.z <= 0.0)
                        {
                            _38052 = 0.0;
                            break;
                        }
                        float3 _31647 = fast::normalize(_31531);
                        float _31649 = _31647.z;
                        float _38051;
                        if (_31649 > 0.0)
                        {
                            _38051 = fast::clamp((fast::max(_386._m35 - _31064, 0.0) + (_386._m37 * exp((-fast::max(fast::max(_31064, _386._m35) - _386._m35, 0.0)) / _386._m37))) / (_31649 * _386._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38051 = 1.0;
                        }
                        _38052 = (_31037 * (1.0 - smoothstep(0.0, _386._m7.z, _31649))) * mix(_38051, 1.0, _386._m36);
                        break;
                    } while(false);
                    float3 _31001 = mix(_37358.xyz, mix((_31565.xyz * _386._m30.xyz) + (_386._m33.xyz * ((((((_31588 * _31588) * _31588) * _31588) * _31592) * _31592) + (0.5 * powr(_31588, 64.0)))), _386._m6.xyz, float3(fast::max(_38052, _386._m6.w * _386._m30.w))), float3(_38043));
                    float4 _37371 = _37358;
                    _37371.x = _31001.x;
                    _37371.y = _31001.y;
                    _37371.z = _31001.z;
                    _38062 = _37371;
                }
                else
                {
                    _38062 = mix(float4(_1107._m25, _1107._m25, _1107._m25, _1107._m26), _5889, float4(((1.0 - _31051) * (1.0 - _38043)) * _38050));
                }
                _38061 = _38062;
                break;
            } while(false);
            out.m_5234 = _38061;
        }
        if (_386._m26 == 1)
        {
            float3 _39023;
            do
            {
                int3 _31776 = clamp(int3(floor(((_5202._m0 - _386._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_386._m5._m3.xyz) - int3(1));
                int _31803 = (((((_31776.z * int(_386._m5._m3.y)) + _31776.y) * int(_386._m5._m3.x)) + _31776.x) * 2) + 1;
                if (_1431._m0[_31803] < 3)
                {
                    _39023 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1431._m0[_31803] < 6)
                    {
                        _39023 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1431._m0[_31803] < 9)
                        {
                            _39023 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _39023 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5234.x = _39023.x;
            out.m_5234.y = _39023.y;
            out.m_5234.z = _39023.z;
        }
        break;
    } while(false);
    return out;
}


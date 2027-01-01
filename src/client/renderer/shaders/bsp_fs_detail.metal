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

struct _291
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

struct _368
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _373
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

struct _375
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _368 _m5;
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
    _373 _m29[2];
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

struct _1421
{
    int _m0[1];
};

struct _1438
{
    int _m0[1];
};

struct _3954
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3956
{
    int _m0;
    _3954 _m1[1];
};

struct _3986
{
    int _m0;
    _3954 _m1[1];
};

struct _3993
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _34855 = {};
constant float3 _34859 = {};
constant float4 _34869 = {};
constant float4 _37665 = {};

constant spvUnsafeArray<float2, 16> _3407 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4860 [[color(0)]];
    float m_5006 [[color(1)]];
};

struct main0_in
{
    float3 m_4828_m0 [[user(locn0)]];
    float3 m_4828_m1 [[user(locn1)]];
    float3 m_4828_m2 [[user(locn2)]];
    float3 m_4828_m3 [[user(locn3)]];
    float3 m_4828_m4 [[user(locn4)]];
    float3 m_4828_m5 [[user(locn5)]];
    float2 m_4828_m6 [[user(locn6)]];
    float3 m_4828_m7 [[user(locn7)]];
    float4 m_4828_m8 [[user(locn8)]];
    float3 m_4828_m9 [[user(locn9)]];
    float3 m_4828_m10 [[user(locn10)]];
    float m_4828_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _375& _377 [[buffer(0)]], constant _3993& _3995 [[buffer(1)]], constant _1076& _1078 [[buffer(2)]], const device _3956& _3958 [[buffer(3)]], const device _3986& _3988 [[buffer(4)]], const device _1421& _1423 [[buffer(5)]], const device _1438& _1440 [[buffer(6)]], texture2d_array<float> _1054 [[texture(0)]], depth2d<float> _3142 [[texture(1)]], depth2d<float> _3153 [[texture(2)]], depth2d<float> _3164 [[texture(3)]], depth2d<float> _3175 [[texture(4)]], depth2d<float> _3186 [[texture(5)]], depth2d<float> _3193 [[texture(6)]], texture3d<float> _1497 [[texture(7)]], texture3d<float> _1512 [[texture(8)]], texturecube<float> _949 [[texture(9)]], texture2d<float> _1233 [[texture(10)]], texture2d<float> _1237 [[texture(11)]], texture2d<float> _4825 [[texture(12)]], texture2d_array<float> _5062 [[texture(13)]], depth2d_array<float> _2702 [[texture(14)]], texture2d<float> _2586 [[texture(15)]], sampler _1054Smplr [[sampler(0)]], sampler _3142Smplr [[sampler(1)]], sampler _3153Smplr [[sampler(2)]], sampler _3164Smplr [[sampler(3)]], sampler _3175Smplr [[sampler(4)]], sampler _3186Smplr [[sampler(5)]], sampler _3193Smplr [[sampler(6)]], sampler _1497Smplr [[sampler(7)]], sampler _1512Smplr [[sampler(8)]], sampler _949Smplr [[sampler(9)]], sampler _1233Smplr [[sampler(10)]], sampler _1237Smplr [[sampler(11)]], sampler _4825Smplr [[sampler(12)]], sampler _5062Smplr [[sampler(13)]], sampler _2702Smplr [[sampler(14)]], sampler _2586Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _291 _4828 = {};
    _4828._m0 = in.m_4828_m0;
    _4828._m1 = in.m_4828_m1;
    _4828._m2 = in.m_4828_m2;
    _4828._m3 = in.m_4828_m3;
    _4828._m4 = in.m_4828_m4;
    _4828._m5 = in.m_4828_m5;
    _4828._m6 = in.m_4828_m6;
    _4828._m7 = in.m_4828_m7;
    _4828._m8 = in.m_4828_m8;
    _4828._m9 = in.m_4828_m9;
    _4828._m10 = in.m_4828_m10;
    _4828._m11 = in.m_4828_m11;
    do
    {
        out.m_5006 = gl_FragCoord.z;
        if (_377._m25 != 0)
        {
            out.m_4860 = float4(1.0);
            break;
        }
        bool _5020 = _1078._m14 == 0;
        bool _5028;
        if (_5020)
        {
            _5028 = (_1078._m7 & 24576) != 0;
        }
        else
        {
            _5028 = _5020;
        }
        bool _5035;
        if (_5028)
        {
            _5035 = (_1078._m7 & 112) == 0;
        }
        else
        {
            _5035 = _5028;
        }
        bool _5041;
        if (_5035)
        {
            _5041 = _3995._m2 >= 0;
        }
        else
        {
            _5041 = _5035;
        }
        if (_5041)
        {
            float2 _5052 = gl_FragCoord.xy / float2(_377._m0.zw);
            float2 _36860;
            if (_3995._m3 != 0)
            {
                float2 _31242 = _5052;
                _31242.x = 1.0 - _5052.x;
                _36860 = _31242;
            }
            else
            {
                _36860 = _5052;
            }
            float3 _5070 = float3(_36860, float(_3995._m2));
            out.m_4860 = float4(_5062.sample(_5062Smplr, _5070.xy, uint(rint(_5070.z))).xyz, 1.0);
            break;
        }
        float _5668;
        float3 _5081 = fast::normalize(-_4828._m2);
        float _5085 = length(_4828._m2);
        float2 _5090;
        _5090.x = _1054.calculate_clamped_lod(_1054Smplr, _4828._m6);
        _5090.y = _1054.calculate_unclamped_lod(_1054Smplr, _4828._m6);
        float2 _34907;
        do
        {
            _5668 = _1078._m12;
            if (_5668 == 0.0)
            {
                _34907 = _4828._m6;
                break;
            }
            float _5867 = 1.0 - fast::clamp((_5085 - _377._m17) * 0.001953125, 0.0, 1.0);
            if (_5867 <= 0.0)
            {
                _34907 = _4828._m6;
                break;
            }
            float3 _5700 = fast::normalize(_5081 * float3x3(_4828._m4, _4828._m5, _4828._m3));
            float2 _5713 = ((_5700.xy / float2(fast::max(_5700.z, 0.100000001490116119384765625))) * _5668) * _5668;
            float _5719 = length(_5713) / exp2(_5090.y);
            float _5723 = fast::clamp((_5719 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5867;
            if (_5723 <= 0.0)
            {
                _34907 = _4828._m6;
                break;
            }
            float _5743 = fast::clamp(ceil(((_5719 * _5723) * 2.0) * _377._m20), 1.0, 64.0 * _377._m20);
            float2 _5753 = (_5713 * _5723) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy));
            float2 _5756 = _5753 / float2(_5743);
            float _5758 = 1.0 / _5743;
            float2 _5768 = _4828._m6 + (_5753 * (1.0 - _1078._m13));
            float3 _5892 = float3(_5768, 1.0);
            float _5885 = 1.0 - _1054.sample(_1054Smplr, _5892.xy, uint(rint(_5892.z)), level(_5090.y)).w;
            float _34893;
            float _34894;
            float _34897;
            float _34899;
            float2 _34903;
            float2 _34905;
            float2 _34905_copy;
            _34905 = _5768;
            _34903 = _5768;
            _34899 = 0.0;
            _34897 = _5885;
            _34894 = _5885;
            _34893 = 0.0;
            for (int _34892 = 0; (_34892 < int(_5743)) && (_34893 < _34894); )
            {
                float2 _5792 = _34905 - _5756;
                float3 _5910 = float3(_5792, 1.0);
                _34905_copy = _34905;
                _34905 = _5792;
                _34903 = _34905_copy;
                _34899 = _34893;
                _34897 = _34894;
                _34894 = 1.0 - _1054.sample(_1054Smplr, _5910.xy, uint(rint(_5910.z)), level(_5090.y)).w;
                _34893 += _5758;
                _34892++;
                continue;
            }
            float _34896;
            float _34898;
            float _34900;
            float _34901;
            float2 _34902;
            float2 _34904;
            _34904 = _34905;
            _34902 = _34903;
            _34901 = _34893;
            _34900 = _34894;
            _34898 = _34899;
            _34896 = _34897;
            for (int _34895 = 0; _34895 < _377._m22; )
            {
                float2 _5813 = _34902 + _34904;
                float2 _5814 = _5813 * 0.5;
                float _5817 = _34898 + _34901;
                float _5818 = _5817 * 0.5;
                float3 _5928 = float3(_5814, 1.0);
                float _5921 = 1.0 - _1054.sample(_1054Smplr, _5928.xy, uint(rint(_5928.z)), level(_5090.y)).w;
                bool _5825 = _5818 < _5921;
                bool2 _37667 = bool2(_5825);
                _34904 = select(_5814, _34904, _37667);
                _34902 = select(_34902, _5814, _37667);
                _34901 = _5825 ? _34901 : _5818;
                _34900 = _5825 ? _34900 : _5921;
                _34898 = _5825 ? _5818 : _34898;
                _34896 = _5825 ? _5921 : _34896;
                _34895++;
                continue;
            }
            float _5841 = _34896 - _34898;
            _34907 = mix(_34902, _34904, float2(fast::clamp(_5841 / fast::max(_5841 - (_34900 - _34901), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5020)
        {
            float3 _5938 = float3(_34907, 0.0);
            float4 _5939 = _1054.sample(_1054Smplr, _5938.xy, uint(rint(_5938.z)));
            float4 _35978;
            if (_377._m26 == 2)
            {
                float3 _35976;
                do
                {
                    int3 _5999 = clamp(int3(floor(((_4828._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _6026 = (((((_5999.z * int(_377._m5._m3.y)) + _5999.y) * int(_377._m5._m3.x)) + _5999.x) * 2) + 1;
                    if (_1423._m0[_6026] < 3)
                    {
                        _35976 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1423._m0[_6026] < 6)
                        {
                            _35976 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1423._m0[_6026] < 9)
                            {
                                _35976 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35976 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5948 = _35976 * (0.5 + dot(_5939.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _31248 = _5939;
                _31248.x = _5948.x;
                _31248.y = _5948.y;
                _31248.z = _5948.z;
                _35978 = _31248;
            }
            else
            {
                _35978 = _5939;
            }
            out.m_4860 = _35978;
            out.m_4860 *= _4828._m8;
            float _6045 = _5085 - _377._m17;
            float _6047 = fast::clamp(_6045 * 0.0078125, 0.0, 1.0);
            float3 _36090;
            float3 _36091;
            float3 _36096;
            float4 _36111;
            float3 _36115;
            if (_6047 < 1.0)
            {
                float4 _36018;
                float3 _36019;
                if ((_1078._m14 & 131072) == 131072)
                {
                    _36019 = fast::normalize(_4828._m3);
                    _36018 = float4(_35978.xyz, powr(1.0 + _1078._m11, 4.0));
                }
                else
                {
                    float3 _6179 = float3(_34907, 1.0);
                    float3 _6190 = float3(_1078._m9, _1078._m9, 1.0);
                    float3 _6215 = float3(_34907, 2.0);
                    float4 _6216 = _1054.sample(_1054Smplr, _6215.xy, uint(rint(_6215.z)));
                    float3 _6221 = _6216.xyz * _1078._m10;
                    float4 _31254;
                    _31254.x = _6221.x;
                    _31254.y = _6221.y;
                    _31254.z = _6221.z;
                    float2 _6248;
                    _6248.x = _1054.calculate_clamped_lod(_1054Smplr, _34907);
                    _6248.y = _1054.calculate_unclamped_lod(_1054Smplr, _34907);
                    float _6270 = powr(1.0 + (_1078._m11 * _6216.w), 4.0);
                    _36019 = fast::normalize(float3x3(_4828._m4, _4828._m5, _4828._m3) * (((_1054.sample(_1054Smplr, _6179.xy, uint(rint(_6179.z))).xyz * 2.0) - float3(1.0)) * _6190));
                    _36018 = float4(_31254.xyz * powr((_6270 + 8.0) / (powr(1.0 + _1078._m11, 4.0) + 8.0), 0.4545454680919647216796875), _6270 * fast::min(1.0 / (1.0 + (_6270 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _6179.xy, uint(rint(_6179.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6190), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6270 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _6179.xy, uint(rint(_6179.z)), level(fast::max(1.0, _6248.x))).xyz * 2.0) - float3(1.0)) * _6190), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6341 = powr(fast::max(_36018.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _31269 = _36018;
                _31269.x = _6341.x;
                _31269.y = _6341.y;
                _31269.z = _6341.z;
                float _6349 = fract(sin(dot(_4828._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6059 = sin(_6349);
                float _6061 = cos(_6349);
                float3 _6464 = fast::normalize(_4828._m1);
                float _6485 = 0.5 * _6464.z;
                float4 _6523 = _1512.sample(_1512Smplr, _4828._m7);
                float4 _6530 = _1512.sample(_1512Smplr, _4828._m7);
                float _6495 = fast::max(0.25, _6523.y) * (1.0 - (_6530.x * _377._m16));
                float3 _36021;
                _36021 = float3(0.0);
                for (int _36020 = 0; _36020 < _377._m27; )
                {
                    float3 _6583 = (_377._m29[_36020]._m1.xyz * _377._m29[_36020]._m1.w) * _377._m13;
                    _36021 += (powr(fast::max(mix(float3(dot(_6583, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6583, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_36020]._m0.z, 0.0));
                    _36020++;
                    continue;
                }
                float3 _6518 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _6464, level(6.0)).xyz, float3(2.0)) * float3(_377._m12)) * _6495, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6485)) + (((_36021 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6495), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6485));
                float3 _36033;
                float3 _36036;
                if (_377._m23 == 0)
                {
                    int3 _6624 = clamp(int3(floor(((_4828._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _6645 = ((((_6624.z * int(_377._m5._m3.y)) + _6624.y) * int(_377._m5._m3.x)) + _6624.x) * 2;
                    int _6651 = _6645 + 1;
                    float3 _36034;
                    float3 _36037;
                    _36037 = float3(0.0);
                    _36034 = float3(0.0);
                    float3 _36828;
                    float3 _36829;
                    for (int _36022 = 0; _36022 < _1423._m0[_6651]; _36037 = _36829, _36034 = _36828, _36022++)
                    {
                        int _6394 = _1423._m0[_6645] + _36022;
                        do
                        {
                            float3 _6691 = _3958._m1[_1440._m0[_6394]]._m0.xyz - _4828._m0;
                            float _6700 = fast::clamp(1.0 - (length(_6691) / _3958._m1[_1440._m0[_6394]]._m0.w), 0.0, 1.0);
                            if (_6700 <= 0.0)
                            {
                                _36829 = _36037;
                                _36828 = _36034;
                                break;
                            }
                            float3 _6714 = fast::normalize(_377._m2 * float4(_6691, 0.0)).xyz;
                            bool _6725 = _1078._m14 != 0;
                            float _6729 = dot(_6714, _36019);
                            float _36644;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _6725)
                            {
                                _36644 = abs(_6729);
                            }
                            else
                            {
                                _36644 = fast::max(0.0, _6729);
                            }
                            if ((_6700 * _36644) <= 0.0)
                            {
                                _36829 = _36037;
                                _36828 = _36034;
                                break;
                            }
                            float3 _6821 = (_3958._m1[_1440._m0[_6394]]._m1.xyz * _3958._m1[_1440._m0[_6394]]._m1.w) * _377._m13;
                            float3 _6834 = powr(fast::max(mix(float3(dot(_6821, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6821, float3(_377._m14)) * _6700, float3(0.0)), float3(2.2000000476837158203125));
                            float _36702;
                            do
                            {
                                if (_3958._m1[_1440._m0[_6394]]._m2.x < 0.0)
                                {
                                    _36702 = 1.0;
                                    break;
                                }
                                float2 _6897 = float2(int2(_3142.get_width(), _3142.get_height()));
                                float2 _6904 = _3958._m1[_1440._m0[_6394]]._m2 / _6897;
                                float3 _6914 = _4828._m0 - _3958._m1[_1440._m0[_6394]]._m0.xyz;
                                float _6926 = ((_3958._m1[_1440._m0[_6394]]._m0.w * 3.0) * (length(_6914) / _3958._m1[_1440._m0[_6394]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6948 = (_4828._m0 + ((_4828._m1 * _6926) * (1.0 - fast::max(dot(_4828._m1, fast::normalize(-_6914)), 0.0)))) - _3958._m1[_1440._m0[_6394]]._m0.xyz;
                                float _6954 = length(_6948) / _3958._m1[_1440._m0[_6394]]._m0.w;
                                float3 _7085 = abs(_6948);
                                float _7087 = _7085.x;
                                float _7089 = _7085.y;
                                bool _7090 = _7087 >= _7089;
                                bool _7098;
                                if (_7090)
                                {
                                    _7098 = _7087 >= _7085.z;
                                }
                                else
                                {
                                    _7098 = _7090;
                                }
                                int _36647;
                                if (_7098)
                                {
                                    _36647 = (_6948.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7124 = _7089 >= _7087;
                                    bool _7132;
                                    if (_7124)
                                    {
                                        _7132 = _7089 >= _7085.z;
                                    }
                                    else
                                    {
                                        _7132 = _7124;
                                    }
                                    int _36649;
                                    if (_7132)
                                    {
                                        _36649 = (_6948.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36649 = (_6948.z > 0.0) ? 4 : 5;
                                    }
                                    _36647 = _36649;
                                }
                                float3 _36652;
                                float3 _36657;
                                if (_36647 == 0)
                                {
                                    _36657 = float3(0.0, -1.0, 0.0);
                                    _36652 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36653;
                                    float3 _36658;
                                    if (_36647 == 1)
                                    {
                                        _36658 = float3(0.0, -1.0, 0.0);
                                        _36653 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36654;
                                        float3 _36659;
                                        if (_36647 == 2)
                                        {
                                            _36659 = float3(0.0, 0.0, 1.0);
                                            _36654 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7196 = _36647 == 3;
                                            float3 _36655;
                                            if (_7196)
                                            {
                                                _36655 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36655 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36647 == 4));
                                            }
                                            _36659 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7196));
                                            _36654 = _36655;
                                        }
                                        _36658 = _36659;
                                        _36653 = _36654;
                                    }
                                    _36657 = _36658;
                                    _36652 = _36653;
                                }
                                float2 _6966 = float2(0.5) / _6897;
                                float2 _6969 = _6904 + _6966;
                                float2 _6975 = (_6904 + float2(0.03125)) - _6966;
                                float _6982 = _6700 * fast::clamp(1.0 - (_5085 * 0.00048828125), 0.0, 1.0);
                                int _36662;
                                if (_6982 > 0.300000011920928955078125)
                                {
                                    _36662 = 1;
                                }
                                else
                                {
                                    _36662 = (_6982 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6995 = max(1, (_377._m18 / _36662));
                                float _36664;
                                _36664 = 0.0;
                                float _7069;
                                for (int _36663 = 0; _36663 < _6995; _36664 = _7069, _36663++)
                                {
                                    float3 _7041 = _6948 + (((_36652 * ((_6061 * _3407[_36663].x) - (_6059 * _3407[_36663].y))) - (_36657 * ((_6059 * _3407[_36663].x) + (_6061 * _3407[_36663].y)))) * _6926);
                                    float3 _7213 = abs(_7041);
                                    float _7215 = _7213.x;
                                    float _7217 = _7213.y;
                                    bool _7218 = _7215 >= _7217;
                                    bool _7226;
                                    if (_7218)
                                    {
                                        _7226 = _7215 >= _7213.z;
                                    }
                                    else
                                    {
                                        _7226 = _7218;
                                    }
                                    float _36665;
                                    float _36670;
                                    float _36675;
                                    int _36680;
                                    if (_7226)
                                    {
                                        bool _7232 = _7041.x > 0.0;
                                        float _36666;
                                        if (_7232)
                                        {
                                            _36666 = -_7041.z;
                                        }
                                        else
                                        {
                                            _36666 = _7041.z;
                                        }
                                        _36680 = _7232 ? 0 : 1;
                                        _36675 = _7215;
                                        _36670 = -_7041.y;
                                        _36665 = _36666;
                                    }
                                    else
                                    {
                                        bool _7252 = _7217 >= _7215;
                                        bool _7260;
                                        if (_7252)
                                        {
                                            _7260 = _7217 >= _7213.z;
                                        }
                                        else
                                        {
                                            _7260 = _7252;
                                        }
                                        float _36667;
                                        float _36672;
                                        float _36677;
                                        int _36682;
                                        if (_7260)
                                        {
                                            bool _7266 = _7041.y > 0.0;
                                            float _36673;
                                            if (_7266)
                                            {
                                                _36673 = _7041.z;
                                            }
                                            else
                                            {
                                                _36673 = -_7041.z;
                                            }
                                            _36682 = _7266 ? 2 : 3;
                                            _36677 = _7217;
                                            _36672 = _36673;
                                            _36667 = _7041.x;
                                        }
                                        else
                                        {
                                            bool _7284 = _7041.z > 0.0;
                                            float _36669;
                                            if (_7284)
                                            {
                                                _36669 = _7041.x;
                                            }
                                            else
                                            {
                                                _36669 = -_7041.x;
                                            }
                                            _36682 = _7284 ? 4 : 5;
                                            _36677 = _7213.z;
                                            _36672 = -_7041.y;
                                            _36667 = _36669;
                                        }
                                        _36680 = _36682;
                                        _36675 = _36677;
                                        _36670 = _36672;
                                        _36665 = _36667;
                                    }
                                    float2 _7309 = (float2(_36665, _36670) / float2(2.0 * _36675)) + float2(0.5);
                                    _7309.y = 1.0 - _7309.y;
                                    float3 _7065 = float3(fast::clamp(_6904 + (_7309 * float2(0.03125)), _6969, _6975), _6954);
                                    float _36685;
                                    do
                                    {
                                        if (_36680 == 0)
                                        {
                                            _36685 = _3142.sample_compare(_3142Smplr, _7065.xy, _6954);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36680 == 1)
                                            {
                                                _36685 = _3153.sample_compare(_3153Smplr, _7065.xy, _6954);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36680 == 2)
                                                {
                                                    _36685 = _3164.sample_compare(_3164Smplr, _7065.xy, _6954);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36680 == 3)
                                                    {
                                                        _36685 = _3175.sample_compare(_3175Smplr, _7065.xy, _6954);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36680 == 4)
                                                        {
                                                            _36685 = _3186.sample_compare(_3186Smplr, _7065.xy, _6954);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36685 = _3193.sample_compare(_3193Smplr, _7065.xy, _6954);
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
                                    _7069 = _36664 + _36685;
                                }
                                _36702 = _36664 / float(_6995);
                                break;
                            } while(false);
                            if (_36702 <= 0.0)
                            {
                                _36829 = _36037;
                                _36828 = _36034;
                                break;
                            }
                            bool _6762 = !_6725;
                            bool _6768;
                            if (_6762)
                            {
                                _6768 = _377._m19 != 0;
                            }
                            else
                            {
                                _6768 = _6762;
                            }
                            float _36815;
                            if (_6768)
                            {
                                float _36782;
                                do
                                {
                                    float3 _7403 = fast::normalize(float3(dot(_6714, _4828._m4), dot(_6714, _4828._m5), dot(_6714, _4828._m3)));
                                    float2 _7416 = ((_7403.xy / float2(fast::max(_7403.z, 0.100000001490116119384765625))) * _5668) * _5668;
                                    float _7422 = length(_7416) / exp2(_5090.y);
                                    float _7524 = fast::clamp((_7422 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7524 <= 0.0)
                                    {
                                        _36782 = 1.0;
                                        break;
                                    }
                                    float3 _7531 = float3(_34907, 1.0);
                                    float4 _7533 = _1054.sample(_1054Smplr, _7531.xy, uint(rint(_7531.z)), level(_5090.y));
                                    float _7534 = _7533.w;
                                    float _7435 = 1.0 - _7534;
                                    float _7438 = _7524 * _7435;
                                    float _7455 = fast::clamp(ceil(((_7422 * _7438) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                    float3 _7472 = float3((_7416 * _7438) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _7435) / float3(_7455);
                                    float _36777;
                                    float3 _36780;
                                    _36780 = float3(_34907, _7534);
                                    _36777 = 0.0;
                                    int _36776 = 0;
                                    for (;;)
                                    {
                                        bool _7484 = _36776 < int(_7455);
                                        bool _7490;
                                        if (_7484)
                                        {
                                            _7490 = (_36777 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7490 = _7484;
                                        }
                                        if (_7490)
                                        {
                                            float3 _7494 = _36780 + _7472;
                                            float3 _7541 = float3(_7494.xy, 1.0);
                                            _36780 = _7494;
                                            _36777 = fast::max(_36777, _1054.sample(_1054Smplr, _7541.xy, uint(rint(_7541.z)), level(_5090.y)).w - _7494.z);
                                            _36776++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36782 = fast::clamp(1.0 - (_36777 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6775 = _36702 * _36782;
                                if (_6775 <= 0.0)
                                {
                                    _36829 = _36037;
                                    _36828 = _36034;
                                    break;
                                }
                                _36815 = _6775;
                            }
                            else
                            {
                                _36815 = _36702;
                            }
                            _36829 = _36037 + ((_6834 * _36644) * _36815);
                            _36828 = _36034 + (((_6834 * _36815) * _31269.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6714 + _5081), _36019)), _36018.w));
                            break;
                        } while(false);
                    }
                    _36036 = _36037;
                    _36033 = _36034;
                }
                else
                {
                    _36036 = float3(0.0);
                    _36033 = float3(0.0);
                }
                float3 _36032;
                float3 _36035;
                _36035 = _36036;
                _36032 = _36033;
                spvUnsafeArray<uint4, 4> _6362;
                float3 _37049;
                float3 _37050;
                for (int _36023 = 0; _36023 < _3988._m0; _36035 = _37050, _36032 = _37049, _36023++)
                {
                    _6362[0] = _3995._m1[0u];
                    _6362[1] = _3995._m1[1u];
                    _6362[2] = _3995._m1[2u];
                    _6362[3] = _3995._m1[3u];
                    if ((_6362[_36023 >> 7][(_36023 >> 5) & 3] & (1u << uint(_36023 & 31))) != 0u)
                    {
                        float3 _36611;
                        float3 _36612;
                        do
                        {
                            float3 _7617 = _3988._m1[_36023]._m0.xyz - _4828._m0;
                            float _7626 = fast::clamp(1.0 - (length(_7617) / _3988._m1[_36023]._m0.w), 0.0, 1.0);
                            if (_7626 <= 0.0)
                            {
                                _36612 = _36035;
                                _36611 = _36032;
                                break;
                            }
                            float3 _7640 = fast::normalize(_377._m2 * float4(_7617, 0.0)).xyz;
                            bool _7651 = _1078._m14 != 0;
                            float _7655 = dot(_7640, _36019);
                            float _36427;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _7651)
                            {
                                _36427 = abs(_7655);
                            }
                            else
                            {
                                _36427 = fast::max(0.0, _7655);
                            }
                            if ((_7626 * _36427) <= 0.0)
                            {
                                _36612 = _36035;
                                _36611 = _36032;
                                break;
                            }
                            float3 _7747 = (_3988._m1[_36023]._m1.xyz * _3988._m1[_36023]._m1.w) * _377._m13;
                            float3 _7760 = powr(fast::max(mix(float3(dot(_7747, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7747, float3(_377._m14)) * _7626, float3(0.0)), float3(2.2000000476837158203125));
                            float _36485;
                            do
                            {
                                if (_3988._m1[_36023]._m2.x < 0.0)
                                {
                                    _36485 = 1.0;
                                    break;
                                }
                                float2 _7823 = float2(int2(_3142.get_width(), _3142.get_height()));
                                float2 _7830 = _3988._m1[_36023]._m2 / _7823;
                                float3 _7840 = _4828._m0 - _3988._m1[_36023]._m0.xyz;
                                float _7852 = ((_3988._m1[_36023]._m0.w * 3.0) * (length(_7840) / _3988._m1[_36023]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7874 = (_4828._m0 + ((_4828._m1 * _7852) * (1.0 - fast::max(dot(_4828._m1, fast::normalize(-_7840)), 0.0)))) - _3988._m1[_36023]._m0.xyz;
                                float _7880 = length(_7874) / _3988._m1[_36023]._m0.w;
                                float3 _8011 = abs(_7874);
                                float _8013 = _8011.x;
                                float _8015 = _8011.y;
                                bool _8016 = _8013 >= _8015;
                                bool _8024;
                                if (_8016)
                                {
                                    _8024 = _8013 >= _8011.z;
                                }
                                else
                                {
                                    _8024 = _8016;
                                }
                                int _36430;
                                if (_8024)
                                {
                                    _36430 = (_7874.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8050 = _8015 >= _8013;
                                    bool _8058;
                                    if (_8050)
                                    {
                                        _8058 = _8015 >= _8011.z;
                                    }
                                    else
                                    {
                                        _8058 = _8050;
                                    }
                                    int _36432;
                                    if (_8058)
                                    {
                                        _36432 = (_7874.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36432 = (_7874.z > 0.0) ? 4 : 5;
                                    }
                                    _36430 = _36432;
                                }
                                float3 _36435;
                                float3 _36440;
                                if (_36430 == 0)
                                {
                                    _36440 = float3(0.0, -1.0, 0.0);
                                    _36435 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36436;
                                    float3 _36441;
                                    if (_36430 == 1)
                                    {
                                        _36441 = float3(0.0, -1.0, 0.0);
                                        _36436 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36437;
                                        float3 _36442;
                                        if (_36430 == 2)
                                        {
                                            _36442 = float3(0.0, 0.0, 1.0);
                                            _36437 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8122 = _36430 == 3;
                                            float3 _36438;
                                            if (_8122)
                                            {
                                                _36438 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36438 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36430 == 4));
                                            }
                                            _36442 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8122));
                                            _36437 = _36438;
                                        }
                                        _36441 = _36442;
                                        _36436 = _36437;
                                    }
                                    _36440 = _36441;
                                    _36435 = _36436;
                                }
                                float2 _7892 = float2(0.5) / _7823;
                                float2 _7895 = _7830 + _7892;
                                float2 _7901 = (_7830 + float2(0.03125)) - _7892;
                                float _7908 = _7626 * fast::clamp(1.0 - (_5085 * 0.00048828125), 0.0, 1.0);
                                int _36445;
                                if (_7908 > 0.300000011920928955078125)
                                {
                                    _36445 = 1;
                                }
                                else
                                {
                                    _36445 = (_7908 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7921 = max(1, (_377._m18 / _36445));
                                float _36447;
                                _36447 = 0.0;
                                float _7995;
                                for (int _36446 = 0; _36446 < _7921; _36447 = _7995, _36446++)
                                {
                                    float3 _7967 = _7874 + (((_36435 * ((_6061 * _3407[_36446].x) - (_6059 * _3407[_36446].y))) - (_36440 * ((_6059 * _3407[_36446].x) + (_6061 * _3407[_36446].y)))) * _7852);
                                    float3 _8139 = abs(_7967);
                                    float _8141 = _8139.x;
                                    float _8143 = _8139.y;
                                    bool _8144 = _8141 >= _8143;
                                    bool _8152;
                                    if (_8144)
                                    {
                                        _8152 = _8141 >= _8139.z;
                                    }
                                    else
                                    {
                                        _8152 = _8144;
                                    }
                                    float _36448;
                                    float _36453;
                                    float _36458;
                                    int _36463;
                                    if (_8152)
                                    {
                                        bool _8158 = _7967.x > 0.0;
                                        float _36449;
                                        if (_8158)
                                        {
                                            _36449 = -_7967.z;
                                        }
                                        else
                                        {
                                            _36449 = _7967.z;
                                        }
                                        _36463 = _8158 ? 0 : 1;
                                        _36458 = _8141;
                                        _36453 = -_7967.y;
                                        _36448 = _36449;
                                    }
                                    else
                                    {
                                        bool _8178 = _8143 >= _8141;
                                        bool _8186;
                                        if (_8178)
                                        {
                                            _8186 = _8143 >= _8139.z;
                                        }
                                        else
                                        {
                                            _8186 = _8178;
                                        }
                                        float _36450;
                                        float _36455;
                                        float _36460;
                                        int _36465;
                                        if (_8186)
                                        {
                                            bool _8192 = _7967.y > 0.0;
                                            float _36456;
                                            if (_8192)
                                            {
                                                _36456 = _7967.z;
                                            }
                                            else
                                            {
                                                _36456 = -_7967.z;
                                            }
                                            _36465 = _8192 ? 2 : 3;
                                            _36460 = _8143;
                                            _36455 = _36456;
                                            _36450 = _7967.x;
                                        }
                                        else
                                        {
                                            bool _8210 = _7967.z > 0.0;
                                            float _36452;
                                            if (_8210)
                                            {
                                                _36452 = _7967.x;
                                            }
                                            else
                                            {
                                                _36452 = -_7967.x;
                                            }
                                            _36465 = _8210 ? 4 : 5;
                                            _36460 = _8139.z;
                                            _36455 = -_7967.y;
                                            _36450 = _36452;
                                        }
                                        _36463 = _36465;
                                        _36458 = _36460;
                                        _36453 = _36455;
                                        _36448 = _36450;
                                    }
                                    float2 _8235 = (float2(_36448, _36453) / float2(2.0 * _36458)) + float2(0.5);
                                    _8235.y = 1.0 - _8235.y;
                                    float3 _7991 = float3(fast::clamp(_7830 + (_8235 * float2(0.03125)), _7895, _7901), _7880);
                                    float _36468;
                                    do
                                    {
                                        if (_36463 == 0)
                                        {
                                            _36468 = _3142.sample_compare(_3142Smplr, _7991.xy, _7880);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36463 == 1)
                                            {
                                                _36468 = _3153.sample_compare(_3153Smplr, _7991.xy, _7880);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36463 == 2)
                                                {
                                                    _36468 = _3164.sample_compare(_3164Smplr, _7991.xy, _7880);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36463 == 3)
                                                    {
                                                        _36468 = _3175.sample_compare(_3175Smplr, _7991.xy, _7880);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36463 == 4)
                                                        {
                                                            _36468 = _3186.sample_compare(_3186Smplr, _7991.xy, _7880);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36468 = _3193.sample_compare(_3193Smplr, _7991.xy, _7880);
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
                                    _7995 = _36447 + _36468;
                                }
                                _36485 = _36447 / float(_7921);
                                break;
                            } while(false);
                            if (_36485 <= 0.0)
                            {
                                _36612 = _36035;
                                _36611 = _36032;
                                break;
                            }
                            bool _7688 = !_7651;
                            bool _7694;
                            if (_7688)
                            {
                                _7694 = _377._m19 != 0;
                            }
                            else
                            {
                                _7694 = _7688;
                            }
                            float _36598;
                            if (_7694)
                            {
                                float _36565;
                                do
                                {
                                    float3 _8329 = fast::normalize(float3(dot(_7640, _4828._m4), dot(_7640, _4828._m5), dot(_7640, _4828._m3)));
                                    float2 _8342 = ((_8329.xy / float2(fast::max(_8329.z, 0.100000001490116119384765625))) * _5668) * _5668;
                                    float _8348 = length(_8342) / exp2(_5090.y);
                                    float _8450 = fast::clamp((_8348 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8450 <= 0.0)
                                    {
                                        _36565 = 1.0;
                                        break;
                                    }
                                    float3 _8457 = float3(_34907, 1.0);
                                    float4 _8459 = _1054.sample(_1054Smplr, _8457.xy, uint(rint(_8457.z)), level(_5090.y));
                                    float _8460 = _8459.w;
                                    float _8361 = 1.0 - _8460;
                                    float _8364 = _8450 * _8361;
                                    float _8381 = fast::clamp(ceil(((_8348 * _8364) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                    float3 _8398 = float3((_8342 * _8364) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _8361) / float3(_8381);
                                    float _36560;
                                    float3 _36563;
                                    _36563 = float3(_34907, _8460);
                                    _36560 = 0.0;
                                    int _36559 = 0;
                                    for (;;)
                                    {
                                        bool _8410 = _36559 < int(_8381);
                                        bool _8416;
                                        if (_8410)
                                        {
                                            _8416 = (_36560 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8416 = _8410;
                                        }
                                        if (_8416)
                                        {
                                            float3 _8420 = _36563 + _8398;
                                            float3 _8467 = float3(_8420.xy, 1.0);
                                            _36563 = _8420;
                                            _36560 = fast::max(_36560, _1054.sample(_1054Smplr, _8467.xy, uint(rint(_8467.z)), level(_5090.y)).w - _8420.z);
                                            _36559++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36565 = fast::clamp(1.0 - (_36560 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7701 = _36485 * _36565;
                                if (_7701 <= 0.0)
                                {
                                    _36612 = _36035;
                                    _36611 = _36032;
                                    break;
                                }
                                _36598 = _7701;
                            }
                            else
                            {
                                _36598 = _36485;
                            }
                            _36612 = _36035 + ((_7760 * _36427) * _36598);
                            _36611 = _36032 + (((_7760 * _36598) * _31269.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7640 + _5081), _36019)), _36018.w));
                            break;
                        } while(false);
                        _37050 = _36612;
                        _37049 = _36611;
                    }
                    else
                    {
                        _37050 = _36035;
                        _37049 = _36032;
                    }
                }
                float3 _36086;
                do
                {
                    float4 _8590 = _1497.sample(_1497Smplr, _4828._m7);
                    float3 _8598 = ((_8590.xyz * 2.0) - float3(1.0)) * _377._m15;
                    float _8516 = length(_8598);
                    if (_8516 == 0.0)
                    {
                        _36086 = _36035;
                        break;
                    }
                    float _8542 = _8516 * ((dot(_4828._m3, fast::normalize(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz) * _8598)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8542 == 0.0)
                    {
                        _36086 = _36035;
                        break;
                    }
                    float3 _8558 = (_4828._m0 * 0.0500000007450580596923828125) + float3(float(_377._m11) * 0.0005000000237487256526947021484375);
                    float3 _8613 = floor(_8558);
                    float3 _8616 = _8558 - _8613;
                    float3 _8624 = (_8616 * _8616) * (float3(3.0) - (_8616 * 2.0));
                    float3 _8698 = fract(_8613 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8707 = _8698 + float3(dot(_8698, _8698.yxz + float3(19.1900005340576171875)));
                    float _8709 = _8707.x;
                    float _8711 = _8707.y;
                    float _8714 = _8707.z;
                    float3 _8741 = fract((_8613 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8750 = _8741 + float3(dot(_8741, _8741.yxz + float3(19.1900005340576171875)));
                    float _8752 = _8750.x;
                    float _8754 = _8750.y;
                    float _8757 = _8750.z;
                    float _8638 = _8624.x;
                    float3 _8784 = fract((_8613 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8793 = _8784 + float3(dot(_8784, _8784.yxz + float3(19.1900005340576171875)));
                    float _8795 = _8793.x;
                    float _8797 = _8793.y;
                    float _8800 = _8793.z;
                    float3 _8827 = fract((_8613 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8836 = _8827 + float3(dot(_8827, _8827.yxz + float3(19.1900005340576171875)));
                    float _8838 = _8836.x;
                    float _8840 = _8836.y;
                    float _8843 = _8836.z;
                    float _8656 = _8624.z;
                    float3 _8870 = fract((_8613 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8879 = _8870 + float3(dot(_8870, _8870.yxz + float3(19.1900005340576171875)));
                    float _8881 = _8879.x;
                    float _8883 = _8879.y;
                    float _8886 = _8879.z;
                    float3 _8913 = fract((_8613 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8922 = _8913 + float3(dot(_8913, _8913.yxz + float3(19.1900005340576171875)));
                    float _8924 = _8922.x;
                    float _8926 = _8922.y;
                    float _8929 = _8922.z;
                    float3 _8956 = fract((_8613 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8965 = _8956 + float3(dot(_8956, _8956.yxz + float3(19.1900005340576171875)));
                    float _8967 = _8965.x;
                    float _8969 = _8965.y;
                    float _8972 = _8965.z;
                    float3 _8999 = fract((_8613 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9008 = _8999 + float3(dot(_8999, _8999.yxz + float3(19.1900005340576171875)));
                    float _9010 = _9008.x;
                    float _9012 = _9008.y;
                    float _9015 = _9008.z;
                    float _8693 = mix(mix(mix(dot(_8616, float3(-1.0) + (fract(float3((_8709 + _8711) * _8714, (_8709 + _8714) * _8711, (_8711 + _8714) * _8709)) * 2.0)), dot(_8616 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8752 + _8754) * _8757, (_8752 + _8757) * _8754, (_8754 + _8757) * _8752)) * 2.0)), _8638), mix(dot(_8616 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8795 + _8797) * _8800, (_8795 + _8800) * _8797, (_8797 + _8800) * _8795)) * 2.0)), dot(_8616 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8838 + _8840) * _8843, (_8838 + _8843) * _8840, (_8840 + _8843) * _8838)) * 2.0)), _8638), _8656), mix(mix(dot(_8616 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8881 + _8883) * _8886, (_8881 + _8886) * _8883, (_8883 + _8886) * _8881)) * 2.0)), dot(_8616 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8924 + _8926) * _8929, (_8924 + _8929) * _8926, (_8926 + _8929) * _8924)) * 2.0)), _8638), mix(dot(_8616 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8967 + _8969) * _8972, (_8967 + _8972) * _8969, (_8969 + _8972) * _8967)) * 2.0)), dot(_8616 - float3(1.0), float3(-1.0) + (fract(float3((_9010 + _9012) * _9015, (_9010 + _9015) * _9012, (_9012 + _9015) * _9010)) * 2.0)), _8638), _8656), _8624.y);
                    _36086 = _36035 + fast::max(float3(0.0), ((_6518 + _36035) * _8542) * fast::clamp(powr(1.019999980926513671875 - abs(_8693), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9065 = (_1078._m7 & 112) != int(0u);
                bool _9069 = (_1078._m7 & 8) != int(0u);
                bool _9072 = _1078._m14 != 0;
                float _9210 = 1.0 - fast::clamp(_6045 * 0.001953125, 0.0, 1.0);
                float3 _36088;
                float3 _36089;
                _36089 = _36086;
                _36088 = _36032;
                float3 _37063;
                float3 _37064;
                float _37227;
                float _36302;
                for (int _36087 = 0; _36087 < _377._m27; _36302 = _37227, _36089 = _37064, _36088 = _37063, _36087++)
                {
                    float3 _9094 = fast::normalize(_377._m2 * float4(_377._m29[_36087]._m0.xyz, 0.0)).xyz;
                    float _9098 = dot(_9094, _36019);
                    float _36270;
                    if ((_9065 || _9069) || _9072)
                    {
                        _36270 = abs(_9098);
                    }
                    else
                    {
                        _36270 = fast::max(0.0, _9098);
                    }
                    if (_36270 <= 0.0)
                    {
                        _37227 = _36302;
                        _37064 = _36089;
                        _37063 = _36088;
                        continue;
                    }
                    float _36319;
                    if (_377._m29[_36087]._m5 > 0.0)
                    {
                        float _9254 = mix(1.0, _2586.sample(_2586Smplr, (((_4828._m0.xy + (_377._m41.xy * (_377._m41.z - _4828._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_36087]._m5 * fast::clamp(1.0 - ((_4828._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                        if (_9254 <= 0.0)
                        {
                            _37227 = _36302;
                            _37064 = _36089;
                            _37063 = _36088;
                            continue;
                        }
                        _36319 = _9254;
                    }
                    else
                    {
                        _36319 = 1.0;
                    }
                    float _36297;
                    do
                    {
                        if (_377._m29[_36087]._m3 == 0)
                        {
                            _36297 = 1.0;
                            break;
                        }
                        float2 _9306 = float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy);
                        bool _36289;
                        float _36298;
                        int _36273 = 0;
                        for (;;)
                        {
                            if (_36273 < _377._m29[_36087]._m3)
                            {
                                int _9389 = _36273 / 4;
                                int _9391 = spvSMod(_36273, 4);
                                float4 _9407 = _377._m29[_36087]._m7[_36273] * float4(_4828._m0 + (_6464 * _377._m29[_36087]._m2[_9389][_9391]), 1.0);
                                float _9410 = _9407.x * 0.5;
                                float _9411 = _9410 + 0.5;
                                float _9414 = _9407.y * 0.5;
                                float _9415 = 0.5 - _9414;
                                float _9417 = _9407.z;
                                float3 _9418 = float3(_9411, _9415, _9417);
                                float _9434 = _9306.x * 2.0;
                                float _9435 = fast::min(fast::min(_9411, _9415), fast::min(0.5 - _9410, _9414 + 0.5)) - _9434;
                                if ((isunordered(_9435, 0.0) || _9435 < 0.0))
                                {
                                    _36273++;
                                    continue;
                                }
                                float _9483 = float(_377._m29[_36087]._m4 + _36273);
                                int _36274;
                                float _36275;
                                _36275 = 0.0;
                                _36274 = -1;
                                float _36296;
                                for (; _36274 <= 1; _36275 = _36296, _36274++)
                                {
                                    _36296 = _36275;
                                    for (int _36294 = -1; _36294 <= 1; )
                                    {
                                        float4 _9510 = float4(_9418.xy + (float2(float(_36274), float(_36294)) * _9306), _9483, _9417);
                                        _36296 += _2702.sample_compare(_2702Smplr, _9510.xy, uint(rint(_9510.z)), _9417);
                                        _36294++;
                                        continue;
                                    }
                                }
                                float _9524 = _36275 * 0.111111111938953399658203125;
                                int _9455 = _36273 + 1;
                                bool _9461 = _377._m29[_36087]._m6 > 0.0;
                                float _36276;
                                if ((_9455 == _377._m29[_36087]._m3) && _9461)
                                {
                                    _36276 = mix(1.0, _9524, fast::clamp(_9435 / _377._m29[_36087]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _36276 = _9524;
                                }
                                float _9331 = _9435 * 10.0;
                                bool _9333 = _9331 < 1.0;
                                bool _9340;
                                if (_9333)
                                {
                                    _9340 = _9455 < _377._m29[_36087]._m3;
                                }
                                else
                                {
                                    _9340 = _9333;
                                }
                                float _36286;
                                if (_9340)
                                {
                                    float4 _9549 = _377._m29[_36087]._m7[_9455] * float4(_4828._m0 + (_6464 * _377._m29[_36087]._m2[_9455 / 4][spvSMod(_9455, 4)]), 1.0);
                                    float _9552 = _9549.x * 0.5;
                                    float _9553 = _9552 + 0.5;
                                    float _9556 = _9549.y * 0.5;
                                    float _9557 = 0.5 - _9556;
                                    float _9559 = _9549.z;
                                    float3 _9560 = float3(_9553, _9557, _9559);
                                    float _9577 = fast::min(fast::min(_9553, _9557), fast::min(0.5 - _9552, _9556 + 0.5)) - _9434;
                                    float _36287;
                                    if (_9577 >= 0.0)
                                    {
                                        float _9625 = float(_377._m29[_36087]._m4 + _9455);
                                        int _36281;
                                        float _36282;
                                        _36282 = 0.0;
                                        _36281 = -1;
                                        float _36293;
                                        for (; _36281 <= 1; _36282 = _36293, _36281++)
                                        {
                                            _36293 = _36282;
                                            for (int _36291 = -1; _36291 <= 1; )
                                            {
                                                float4 _9652 = float4(_9560.xy + (float2(float(_36281), float(_36291)) * _9306), _9625, _9559);
                                                _36293 += _2702.sample_compare(_2702Smplr, _9652.xy, uint(rint(_9652.z)), _9559);
                                                _36291++;
                                                continue;
                                            }
                                        }
                                        float _9666 = _36282 * 0.111111111938953399658203125;
                                        float _36283;
                                        if (((_36273 + 2) == _377._m29[_36087]._m3) && _9461)
                                        {
                                            _36283 = mix(1.0, _9666, fast::clamp(_9577 / _377._m29[_36087]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _36283 = _9666;
                                        }
                                        _36287 = mix(_36283, _36276, _9331);
                                    }
                                    else
                                    {
                                        float _36288;
                                        if (_9461)
                                        {
                                            _36288 = mix(1.0, _36276, _9331);
                                        }
                                        else
                                        {
                                            _36288 = _36276;
                                        }
                                        _36287 = _36288;
                                    }
                                    _36286 = _36287;
                                }
                                else
                                {
                                    _36286 = _36276;
                                }
                                _36298 = _36286;
                                _36289 = true;
                                break;
                            }
                            else
                            {
                                _36298 = _36302;
                                _36289 = false;
                                break;
                            }
                        }
                        if (_36289)
                        {
                            _36297 = _36298;
                            break;
                        }
                        _36297 = 1.0;
                        break;
                    } while(false);
                    float _9140 = _36319 * _36297;
                    if (_9140 <= 0.0)
                    {
                        _37227 = _36297;
                        _37064 = _36089;
                        _37063 = _36088;
                        continue;
                    }
                    bool _9146 = !_9072;
                    bool _9152;
                    if (_9146)
                    {
                        _9152 = _377._m19 != 0;
                    }
                    else
                    {
                        _9152 = _9146;
                    }
                    bool _9158;
                    if (_9152)
                    {
                        _9158 = _5668 != 0.0;
                    }
                    else
                    {
                        _9158 = _9152;
                    }
                    float _36417;
                    if (_9158 && (_9210 > 0.0))
                    {
                        float _36372;
                        do
                        {
                            float3 _9704 = fast::normalize(float3(dot(_9094, _4828._m4), dot(_9094, _4828._m5), dot(_9094, _4828._m3)));
                            float2 _9717 = ((_9704.xy / float2(fast::max(_9704.z, 0.100000001490116119384765625))) * _5668) * _5668;
                            float _9723 = length(_9717) / exp2(_5090.y);
                            float _9825 = fast::clamp((_9723 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9825 <= 0.0)
                            {
                                _36372 = 1.0;
                                break;
                            }
                            float3 _9832 = float3(_34907, 1.0);
                            float4 _9834 = _1054.sample(_1054Smplr, _9832.xy, uint(rint(_9832.z)), level(_5090.y));
                            float _9835 = _9834.w;
                            float _9736 = 1.0 - _9835;
                            float _9739 = _9825 * _9736;
                            float _9756 = fast::clamp(ceil(((_9723 * _9739) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                            float3 _9773 = float3((_9717 * _9739) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _9736) / float3(_9756);
                            float _36367;
                            float3 _36370;
                            _36370 = float3(_34907, _9835);
                            _36367 = 0.0;
                            int _36366 = 0;
                            for (;;)
                            {
                                bool _9785 = _36366 < int(_9756);
                                bool _9791;
                                if (_9785)
                                {
                                    _9791 = (_36367 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9791 = _9785;
                                }
                                if (_9791)
                                {
                                    float3 _9795 = _36370 + _9773;
                                    float3 _9842 = float3(_9795.xy, 1.0);
                                    _36370 = _9795;
                                    _36367 = fast::max(_36367, _1054.sample(_1054Smplr, _9842.xy, uint(rint(_9842.z)), level(_5090.y)).w - _9795.z);
                                    _36366++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _36372 = fast::clamp(1.0 - (_36367 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9170 = _9140 * mix(1.0, _36372, _9210);
                        if (_9170 <= 0.0)
                        {
                            _37227 = _36297;
                            _37064 = _36089;
                            _37063 = _36088;
                            continue;
                        }
                        _36417 = _9170;
                    }
                    else
                    {
                        _36417 = _9140;
                    }
                    float3 _9865 = (_377._m29[_36087]._m1.xyz * _377._m29[_36087]._m1.w) * _377._m13;
                    float3 _9878 = powr(fast::max(mix(float3(dot(_9865, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9865, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _37227 = _36297;
                    _37064 = _36089 + ((_9878 * _36270) * _36417);
                    _37063 = _36088 + (((_9878 * _36417) * _31269.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9094 + _5081), _36019)), _36018.w));
                }
                _36115 = _36019;
                _36111 = _31269;
                _36096 = _36088;
                _36091 = _36089;
                _36090 = _6518;
            }
            else
            {
                _36115 = _34859;
                _36111 = _34869;
                _36096 = float3(0.0);
                _36091 = float3(0.0);
                _36090 = float3(0.0);
            }
            float3 _36105;
            float3 _36106;
            float3 _36107;
            if (_6047 > 0.0)
            {
                float3 _6085 = float3(_6047);
                bool _9930;
                if (_5020)
                {
                    _9930 = (_1078._m7 & 120) == 0;
                }
                else
                {
                    _9930 = _5020;
                }
                float3 _9933 = fast::normalize(_4828._m1);
                float3 _36093;
                _36093 = float3(0.0);
                float3 _37065;
                for (int _36092 = 0; _36092 < _377._m27; _36093 = _37065, _36092++)
                {
                    float _9946 = dot(_377._m29[_36092]._m0.xyz, _9933);
                    float _36248;
                    if (_9930)
                    {
                        _36248 = fast::max(0.0, _9946);
                    }
                    else
                    {
                        _36248 = abs(_9946);
                    }
                    if (_36248 <= 0.0)
                    {
                        _37065 = _36093;
                        continue;
                    }
                    float _36250;
                    if (_377._m29[_36092]._m5 > 0.0)
                    {
                        _36250 = mix(1.0, _2586.sample(_2586Smplr, (((_4828._m0.xy + (_377._m41.xy * (_377._m41.z - _4828._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_36092]._m5 * fast::clamp(1.0 - ((_4828._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _36250 = 1.0;
                    }
                    float _36263;
                    if (_36250 > 0.0)
                    {
                        float _36253;
                        do
                        {
                            int _10062 = _377._m29[_36092]._m3 - 1;
                            if (_10062 < 0)
                            {
                                _36253 = 1.0;
                                break;
                            }
                            float4 _10143 = _377._m29[_36092]._m7[_10062] * float4(_4828._m0 + (_9933 * _377._m29[_36092]._m2[_10062 / 4][spvSMod(_10062, 4)]), 1.0);
                            float _10146 = _10143.x * 0.5;
                            float _10147 = _10146 + 0.5;
                            float _10150 = _10143.y * 0.5;
                            float _10151 = 0.5 - _10150;
                            float _10153 = _10143.z;
                            float _10171 = fast::min(fast::min(_10147, _10151), fast::min(0.5 - _10146, _10150 + 0.5)) - ((float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10171, 0.0) || _10171 < 0.0))
                            {
                                _36253 = 1.0;
                                break;
                            }
                            float4 _10098 = float4(_10147, _10151, float(_377._m29[_36092]._m4 + _10062), _10153);
                            float _10100 = _2702.sample_compare(_2702Smplr, _10098.xy, uint(rint(_10098.z)), _10153);
                            float _36252;
                            if (_377._m29[_36092]._m6 > 0.0)
                            {
                                _36252 = mix(1.0, _10100, fast::clamp(_10171 / _377._m29[_36092]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _36252 = _10100;
                            }
                            _36253 = _36252;
                            break;
                        } while(false);
                        _36263 = _36250 * _36253;
                    }
                    else
                    {
                        _36263 = _36250;
                    }
                    float3 _10193 = (_377._m29[_36092]._m1.xyz * _377._m29[_36092]._m1.w) * _377._m13;
                    _37065 = _36093 + ((powr(fast::max(mix(float3(dot(_10193, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10193, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _36248) * _36263);
                }
                _36107 = mix(_36090, _4828._m9, _6085);
                _36106 = mix(_36091, _4828._m10 + _36093, _6085);
                _36105 = _36096 * (1.0 - _6047);
            }
            else
            {
                _36107 = _36090;
                _36106 = _36091;
                _36105 = _36096;
            }
            float3 _5146 = _36107 + _36106;
            float4 _5148 = out.m_4860;
            float3 _10227 = powr(fast::max((powr(fast::max(_5148.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5146) + _36105, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4860.x = _10227.x;
            out.m_4860.y = _10227.y;
            out.m_4860.z = _10227.z;
            if ((_1078._m7 & 65536) != int(0u))
            {
                float4 _10232 = _1512.sample(_1512Smplr, _4828._m7);
                float3 _36158;
                do
                {
                    float _10264 = 1.0 - _6047;
                    if (_10264 <= 0.0)
                    {
                        _36158 = out.m_4860.xyz;
                        break;
                    }
                    float3 _10275 = float3(_34907, 2.0);
                    float4 _10276 = _1054.sample(_1054Smplr, _10275.xy, uint(rint(_10275.z)));
                    float3x3 _10289 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz));
                    float3 _10296 = _10289 * reflect(-_5081, _36115);
                    float _10378 = _10296.z;
                    float _10404 = fast::max(dot(_10296, _377._m31.xyz), 0.0);
                    float _10408 = 1.0 - abs(_10378);
                    float _36155;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _36155 = 0.0;
                            break;
                        }
                        float3 _10463 = fast::normalize(_10296);
                        float _10465 = _10463.z;
                        float _36154;
                        if (_10465 > 0.0)
                        {
                            float3 _10529 = -(_10289 * _377._m2[3].xyz);
                            float _10469 = _10529.z;
                            _36154 = fast::clamp((fast::max(_377._m35 - _10469, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10469, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_10465 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36154 = 1.0;
                        }
                        _36155 = ((_377._m6.w * _377._m34) * (1.0 - smoothstep(0.0, _377._m7.z, _10465))) * mix(_36154, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _36157;
                    _36157 = float3(0.0);
                    for (int _36156 = 0; _36156 < _377._m27; )
                    {
                        float3 _10593 = (_377._m29[_36156]._m1.xyz * _377._m29[_36156]._m1.w) * _377._m13;
                        _36157 += (powr(fast::max(mix(float3(dot(_10593, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10593, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_36156]._m0.z, 0.0));
                        _36156++;
                        continue;
                    }
                    float3 _10313 = mix(_36157 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_949.sample(_949Smplr, float3(-_10296.x, _10296.y, _10378), level(fast::clamp(7.0 - log2(_36111.w + 1.0), 0.0, 6.0))).xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_10404 * _10404) * _10404) * _10404) * _10408) * _10408) + (0.5 * powr(_10404, 64.0)))), _377._m6.xyz, float3(fast::max(_36155, _377._m6.w * _377._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10378)));
                    float _10326 = 1.0 - fast::clamp(dot(_36115, _5081), 0.0, 1.0);
                    float _10329 = _10326 * _10326;
                    float3 _10334 = fast::clamp(powr(fast::max(_10276.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _36158 = powr(fast::max(powr(fast::max(out.m_4860.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_10334 + ((float3(1.0) - _10334) * ((_10329 * _10329) * _10326))) * mix(float3(dot(_10313, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10313, float3(0.1500000059604644775390625))) * powr(_10276.w, 4.0)) * (1.0 - (_10232.x * _377._m16))) * _10264), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_4860.x = _36158.x;
                out.m_4860.y = _36158.y;
                out.m_4860.z = _36158.z;
            }
            float _10629 = _377._m6.w * _377._m34;
            float3 _10703 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
            float3 _10704 = -_10703;
            float _10656 = _10704.z;
            float _10660 = fast::min(_10656, _4828._m0.z);
            float _10664 = fast::max(_10656, _4828._m0.z);
            float _10667 = _10664 - _10660;
            float _36164;
            if (_10667 > 1.0)
            {
                _36164 = ((fast::min(_10664, _377._m35) - fast::min(_10660, _377._m35)) + (_377._m37 * (exp((-fast::max(fast::max(_10660, _377._m35) - _377._m35, 0.0)) / _377._m37) - exp((-fast::max(fast::max(_10664, _377._m35) - _377._m35, 0.0)) / _377._m37)))) / _10667;
            }
            else
            {
                _36164 = exp((-fast::max((0.5 * (_10660 + _10664)) - _377._m35, 0.0)) / _377._m37);
            }
            float _10643 = _10629 * smoothstep(_377._m7.x, fast::max(_377._m7.y, _377._m7.x + 1.0), _5085 * mix(_36164, 1.0, _377._m36));
            float4 _5193 = out.m_4860;
            float3 _5199 = float3(_10643);
            float3 _5200 = mix(_5193.xyz, _377._m6.xyz, _5199);
            out.m_4860.x = _5200.x;
            out.m_4860.y = _5200.y;
            out.m_4860.z = _5200.z;
            float _36169;
            do
            {
                if (_377._m6.w <= 0.0)
                {
                    _36169 = 0.0;
                    break;
                }
                float _36165;
                do
                {
                    if (_377._m28.y <= 0.0)
                    {
                        _36165 = 0.0;
                        break;
                    }
                    _36165 = smoothstep(_377._m28.x, fast::max(_377._m28.y, _377._m28.x + 1.0), distance(_10704, _4828._m0));
                    break;
                } while(false);
                float _36168;
                do
                {
                    if (_377._m7.w <= 0.0)
                    {
                        _36168 = 0.0;
                        break;
                    }
                    float _36167;
                    _36167 = 0.0;
                    for (int _36166 = 0; _36166 < 16; )
                    {
                        float2 _10871 = mix(_10704.xy, _4828._m0.xy, float2((float(_36166) + 0.5) * 0.0625));
                        float2 _10882 = fast::min(_10871 - _377._m8.xy, _377._m8.zw - _10871);
                        _36167 += (1.0 - smoothstep(0.0, _377._m7.w, fast::min(_10882.x, _10882.y)));
                        _36166++;
                        continue;
                    }
                    _36168 = 1.0 - exp(-(((_36167 * 0.375) * distance(_10704.xy, _4828._m0.xy)) / _377._m7.w));
                    break;
                } while(false);
                _36169 = _377._m6.w * fast::max(_36165, _36168);
                break;
            } while(false);
            bool _5213 = _36169 > 0.0;
            if (_5213)
            {
                float4 _5216 = out.m_4860;
                float3 _10922 = fast::normalize(_4828._m0 + _10703);
                float4 _10956 = _949.sample(_949Smplr, float3(-_10922.x, _10922.yz));
                float _10979 = fast::max(dot(_10922, _377._m31.xyz), 0.0);
                float _10983 = 1.0 - abs(_10922.z);
                float _36171;
                do
                {
                    if (_377._m7.z <= 0.0)
                    {
                        _36171 = 0.0;
                        break;
                    }
                    float3 _11038 = fast::normalize(_10922);
                    float _11040 = _11038.z;
                    float _36170;
                    if (_11040 > 0.0)
                    {
                        _36170 = fast::clamp((fast::max(_377._m35 - _10656, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10656, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_11040 * _377._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _36170 = 1.0;
                    }
                    _36171 = (_10629 * (1.0 - smoothstep(0.0, _377._m7.z, _11040))) * mix(_36170, 1.0, _377._m36);
                    break;
                } while(false);
                float3 _5224 = mix(_5216.xyz, mix((_10956.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_10979 * _10979) * _10979) * _10979) * _10983) * _10983) + (0.5 * powr(_10979, 64.0)))), _377._m6.xyz, float3(fast::max(_36171, _377._m6.w * _377._m30.w))), float3(_36169));
                out.m_4860.x = _5224.x;
                out.m_4860.y = _5224.y;
                out.m_4860.z = _5224.z;
            }
            if (_1078._m31 != 0)
            {
                do
                {
                    float _11139 = (1.0 - _10643) * (1.0 - _36169);
                    for (int _36172 = 0; _36172 < 2; _36172++)
                    {
                        if ((_1078._m31 & (1 << _36172)) == 0)
                        {
                            continue;
                        }
                        float4 _11162 = _4825.sample(_4825Smplr, (_4828._m6 * _1078._m32[_36172].xy));
                        float _36245;
                        if (_1078._m32[_36172].w > 0.0)
                        {
                            _36245 = 1.0 - smoothstep(_1078._m32[_36172].z, _1078._m32[_36172].w, _5085);
                        }
                        else
                        {
                            _36245 = 1.0;
                        }
                        float4 _11188 = out.m_4860;
                        float3 _11190 = _11188.xyz * (float3(1.0) - ((_11162.xyz * _4828._m8.xyz) * (_11139 * _36245)));
                        out.m_4860.x = _11190.x;
                        out.m_4860.y = _11190.y;
                        out.m_4860.z = _11190.z;
                    }
                    if ((_1078._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _11209 = _1078._m25 > 0.0;
                    bool _11217;
                    if (_11209)
                    {
                        _11217 = _5085 >= _1078._m25;
                    }
                    else
                    {
                        _11217 = _11209;
                    }
                    if (_11217)
                    {
                        break;
                    }
                    float2 _11412 = float2(_4828._m0.x - _1078._m28, _1078._m29 - _4828._m0.y) * _1078._m30;
                    float2 _11416 = fast::clamp(_11412, float2(0.0), float2(1.0));
                    float4 _11419 = _1237.sample(_1237Smplr, _11416);
                    float2 _11421 = _4828._m0.xy * 1.7000000476837158203125;
                    float2 _11970 = fract(_11421);
                    int2 _11973 = int2(floor(_11421));
                    float2 _11981 = (_11970 * _11970) * (float2(3.0) - (_11970 * 2.0));
                    uint2 _12026 = (uint2(_11973) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12028 = _12026.y;
                    uint _12032 = _12026.x + (_12028 * 1664525u);
                    uint2 _37493 = uint2(_12032, _12028 + (_12032 * 1664525u));
                    uint2 _12045 = _37493 ^ (_37493 >> uint2(16u));
                    uint _12047 = _12045.y;
                    uint _12051 = _12045.x + (_12047 * 1664525u);
                    uint2 _37494 = uint2(_12051, _12047 + (_12051 * 1664525u));
                    uint2 _12064 = _37494 ^ (_37494 >> uint2(16u));
                    uint2 _12078 = (uint2(_11973 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12080 = _12078.y;
                    uint _12084 = _12078.x + (_12080 * 1664525u);
                    uint2 _37495 = uint2(_12084, _12080 + (_12084 * 1664525u));
                    uint2 _12097 = _37495 ^ (_37495 >> uint2(16u));
                    uint _12099 = _12097.y;
                    uint _12103 = _12097.x + (_12099 * 1664525u);
                    uint2 _37496 = uint2(_12103, _12099 + (_12103 * 1664525u));
                    uint2 _12116 = _37496 ^ (_37496 >> uint2(16u));
                    uint2 _12130 = (uint2(_11973 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12132 = _12130.y;
                    uint _12136 = _12130.x + (_12132 * 1664525u);
                    uint2 _37497 = uint2(_12136, _12132 + (_12136 * 1664525u));
                    uint2 _12149 = _37497 ^ (_37497 >> uint2(16u));
                    uint _12151 = _12149.y;
                    uint _12155 = _12149.x + (_12151 * 1664525u);
                    uint2 _37498 = uint2(_12155, _12151 + (_12155 * 1664525u));
                    uint2 _12168 = _37498 ^ (_37498 >> uint2(16u));
                    uint2 _12182 = (uint2(_11973 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12184 = _12182.y;
                    uint _12188 = _12182.x + (_12184 * 1664525u);
                    uint2 _37499 = uint2(_12188, _12184 + (_12188 * 1664525u));
                    uint2 _12201 = _37499 ^ (_37499 >> uint2(16u));
                    uint _12203 = _12201.y;
                    uint _12207 = _12201.x + (_12203 * 1664525u);
                    uint2 _37500 = uint2(_12207, _12203 + (_12207 * 1664525u));
                    uint2 _12220 = _37500 ^ (_37500 >> uint2(16u));
                    float _12008 = _11981.x;
                    float2 _11428 = (_4828._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12240 = fract(_11428);
                    int2 _12243 = int2(floor(_11428));
                    float2 _12251 = (_12240 * _12240) * (float2(3.0) - (_12240 * 2.0));
                    uint2 _12296 = (uint2(_12243) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12298 = _12296.y;
                    uint _12302 = _12296.x + (_12298 * 1664525u);
                    uint2 _37501 = uint2(_12302, _12298 + (_12302 * 1664525u));
                    uint2 _12315 = _37501 ^ (_37501 >> uint2(16u));
                    uint _12317 = _12315.y;
                    uint _12321 = _12315.x + (_12317 * 1664525u);
                    uint2 _37502 = uint2(_12321, _12317 + (_12321 * 1664525u));
                    uint2 _12334 = _37502 ^ (_37502 >> uint2(16u));
                    uint2 _12348 = (uint2(_12243 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12350 = _12348.y;
                    uint _12354 = _12348.x + (_12350 * 1664525u);
                    uint2 _37503 = uint2(_12354, _12350 + (_12354 * 1664525u));
                    uint2 _12367 = _37503 ^ (_37503 >> uint2(16u));
                    uint _12369 = _12367.y;
                    uint _12373 = _12367.x + (_12369 * 1664525u);
                    uint2 _37504 = uint2(_12373, _12369 + (_12373 * 1664525u));
                    uint2 _12386 = _37504 ^ (_37504 >> uint2(16u));
                    uint2 _12400 = (uint2(_12243 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12402 = _12400.y;
                    uint _12406 = _12400.x + (_12402 * 1664525u);
                    uint2 _37505 = uint2(_12406, _12402 + (_12406 * 1664525u));
                    uint2 _12419 = _37505 ^ (_37505 >> uint2(16u));
                    uint _12421 = _12419.y;
                    uint _12425 = _12419.x + (_12421 * 1664525u);
                    uint2 _37506 = uint2(_12425, _12421 + (_12425 * 1664525u));
                    uint2 _12438 = _37506 ^ (_37506 >> uint2(16u));
                    uint2 _12452 = (uint2(_12243 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12454 = _12452.y;
                    uint _12458 = _12452.x + (_12454 * 1664525u);
                    uint2 _37507 = uint2(_12458, _12454 + (_12458 * 1664525u));
                    uint2 _12471 = _37507 ^ (_37507 >> uint2(16u));
                    uint _12473 = _12471.y;
                    uint _12477 = _12471.x + (_12473 * 1664525u);
                    uint2 _37508 = uint2(_12477, _12473 + (_12477 * 1664525u));
                    uint2 _12490 = _37508 ^ (_37508 >> uint2(16u));
                    float _12278 = _12251.x;
                    float _11437 = ((_11419.z * 255.0) - 128.0) * 0.25;
                    float _11440 = _11437 + (((mix(mix(float((_12064.x ^ _12064.y) >> 8u) * 5.9604644775390625e-08, float((_12116.x ^ _12116.y) >> 8u) * 5.9604644775390625e-08, _12008), mix(float((_12168.x ^ _12168.y) >> 8u) * 5.9604644775390625e-08, float((_12220.x ^ _12220.y) >> 8u) * 5.9604644775390625e-08, _12008), _11981.y) - 0.5) * 0.5) + ((mix(mix(float((_12334.x ^ _12334.y) >> 8u) * 5.9604644775390625e-08, float((_12386.x ^ _12386.y) >> 8u) * 5.9604644775390625e-08, _12278), mix(float((_12438.x ^ _12438.y) >> 8u) * 5.9604644775390625e-08, float((_12490.x ^ _12490.y) >> 8u) * 5.9604644775390625e-08, _12278), _12251.y) - 0.5) * 0.89999997615814208984375));
                    float _11443 = fast::max(fwidth(_11440), 0.0199999995529651641845703125);
                    float _11447 = _11419.x * 15.9375;
                    float _11452 = smoothstep(-_11443, _11443, _11440);
                    float2 _11456 = (_4828._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _12510 = fract(_11456);
                    int2 _12513 = int2(floor(_11456));
                    float2 _12521 = (_12510 * _12510) * (float2(3.0) - (_12510 * 2.0));
                    uint2 _12566 = (uint2(_12513) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12568 = _12566.y;
                    uint _12572 = _12566.x + (_12568 * 1664525u);
                    uint2 _37509 = uint2(_12572, _12568 + (_12572 * 1664525u));
                    uint2 _12585 = _37509 ^ (_37509 >> uint2(16u));
                    uint _12587 = _12585.y;
                    uint _12591 = _12585.x + (_12587 * 1664525u);
                    uint2 _37510 = uint2(_12591, _12587 + (_12591 * 1664525u));
                    uint2 _12604 = _37510 ^ (_37510 >> uint2(16u));
                    uint2 _12618 = (uint2(_12513 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12620 = _12618.y;
                    uint _12624 = _12618.x + (_12620 * 1664525u);
                    uint2 _37511 = uint2(_12624, _12620 + (_12624 * 1664525u));
                    uint2 _12637 = _37511 ^ (_37511 >> uint2(16u));
                    uint _12639 = _12637.y;
                    uint _12643 = _12637.x + (_12639 * 1664525u);
                    uint2 _37512 = uint2(_12643, _12639 + (_12643 * 1664525u));
                    uint2 _12656 = _37512 ^ (_37512 >> uint2(16u));
                    uint2 _12670 = (uint2(_12513 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12672 = _12670.y;
                    uint _12676 = _12670.x + (_12672 * 1664525u);
                    uint2 _37513 = uint2(_12676, _12672 + (_12676 * 1664525u));
                    uint2 _12689 = _37513 ^ (_37513 >> uint2(16u));
                    uint _12691 = _12689.y;
                    uint _12695 = _12689.x + (_12691 * 1664525u);
                    uint2 _37514 = uint2(_12695, _12691 + (_12695 * 1664525u));
                    uint2 _12708 = _37514 ^ (_37514 >> uint2(16u));
                    uint2 _12722 = (uint2(_12513 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12724 = _12722.y;
                    uint _12728 = _12722.x + (_12724 * 1664525u);
                    uint2 _37515 = uint2(_12728, _12724 + (_12728 * 1664525u));
                    uint2 _12741 = _37515 ^ (_37515 >> uint2(16u));
                    uint _12743 = _12741.y;
                    uint _12747 = _12741.x + (_12743 * 1664525u);
                    uint2 _37516 = uint2(_12747, _12743 + (_12747 * 1664525u));
                    uint2 _12760 = _37516 ^ (_37516 >> uint2(16u));
                    float _12548 = _12521.x;
                    float _12557 = mix(mix(float((_12604.x ^ _12604.y) >> 8u) * 5.9604644775390625e-08, float((_12656.x ^ _12656.y) >> 8u) * 5.9604644775390625e-08, _12548), mix(float((_12708.x ^ _12708.y) >> 8u) * 5.9604644775390625e-08, float((_12760.x ^ _12760.y) >> 8u) * 5.9604644775390625e-08, _12548), _12521.y);
                    float2 _11472 = (_4828._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12780 = fract(_11472);
                    int2 _12783 = int2(floor(_11472));
                    float2 _12791 = (_12780 * _12780) * (float2(3.0) - (_12780 * 2.0));
                    uint2 _12836 = (uint2(_12783) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12838 = _12836.y;
                    uint _12842 = _12836.x + (_12838 * 1664525u);
                    uint2 _37517 = uint2(_12842, _12838 + (_12842 * 1664525u));
                    uint2 _12855 = _37517 ^ (_37517 >> uint2(16u));
                    uint _12857 = _12855.y;
                    uint _12861 = _12855.x + (_12857 * 1664525u);
                    uint2 _37518 = uint2(_12861, _12857 + (_12861 * 1664525u));
                    uint2 _12874 = _37518 ^ (_37518 >> uint2(16u));
                    uint2 _12888 = (uint2(_12783 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12890 = _12888.y;
                    uint _12894 = _12888.x + (_12890 * 1664525u);
                    uint2 _37519 = uint2(_12894, _12890 + (_12894 * 1664525u));
                    uint2 _12907 = _37519 ^ (_37519 >> uint2(16u));
                    uint _12909 = _12907.y;
                    uint _12913 = _12907.x + (_12909 * 1664525u);
                    uint2 _37520 = uint2(_12913, _12909 + (_12913 * 1664525u));
                    uint2 _12926 = _37520 ^ (_37520 >> uint2(16u));
                    uint2 _12940 = (uint2(_12783 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12942 = _12940.y;
                    uint _12946 = _12940.x + (_12942 * 1664525u);
                    uint2 _37521 = uint2(_12946, _12942 + (_12946 * 1664525u));
                    uint2 _12959 = _37521 ^ (_37521 >> uint2(16u));
                    uint _12961 = _12959.y;
                    uint _12965 = _12959.x + (_12961 * 1664525u);
                    uint2 _37522 = uint2(_12965, _12961 + (_12965 * 1664525u));
                    uint2 _12978 = _37522 ^ (_37522 >> uint2(16u));
                    uint2 _12992 = (uint2(_12783 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12994 = _12992.y;
                    uint _12998 = _12992.x + (_12994 * 1664525u);
                    uint2 _37523 = uint2(_12998, _12994 + (_12998 * 1664525u));
                    uint2 _13011 = _37523 ^ (_37523 >> uint2(16u));
                    uint _13013 = _13011.y;
                    uint _13017 = _13011.x + (_13013 * 1664525u);
                    uint2 _37524 = uint2(_13017, _13013 + (_13017 * 1664525u));
                    uint2 _13030 = _37524 ^ (_37524 >> uint2(16u));
                    float _12818 = _12791.x;
                    float _11476 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _12557), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _12557), _11440) * (1.0 - _11452)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12874.x ^ _12874.y) >> 8u) * 5.9604644775390625e-08, float((_12926.x ^ _12926.y) >> 8u) * 5.9604644775390625e-08, _12818), mix(float((_12978.x ^ _12978.y) >> 8u) * 5.9604644775390625e-08, float((_13030.x ^ _13030.y) >> 8u) * 5.9604644775390625e-08, _12818), _12791.y)));
                    float2 _11478 = _4828._m0.xy * 0.23299999535083770751953125;
                    float2 _13045 = dfdx(_11478);
                    float2 _13047 = dfdy(_11478);
                    float _13052 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _13066 = (0.5 * exp2(log2(fast::max(fast::max(length(_13045), length(_13047)) * _13052, 1.0)))) / _13052;
                    float2 _13074 = fast::clamp(fract(_11478), float2(_13066), float2(1.0 - _13066));
                    float3 _13089 = _1233.sample(_1233Smplr, float2(_13074.x, _13074.y * 0.5), gradient2d(_13045 * float2(1.0, 0.5), _13047 * float2(1.0, 0.5))).xyz;
                    float2 _11488 = (float2(_4828._m0.y, -_4828._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13099 = dfdx(_11488);
                    float2 _13101 = dfdy(_11488);
                    float _13106 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _13120 = (0.5 * exp2(log2(fast::max(fast::max(length(_13099), length(_13101)) * _13106, 1.0)))) / _13106;
                    float2 _13128 = fast::clamp(fract(_11488), float2(_13120), float2(1.0 - _13120));
                    float2 _11502 = float2(1.0) / float2(int2(_1237.get_width(), _1237.get_height()));
                    float2 _11507 = float2(_11502.x, 0.0);
                    float2 _11524 = float2(0.0, _11502.y);
                    float _11542 = floor((_11419.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11563 = (_4828._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13158 = fract(_11563);
                    int2 _13161 = int2(floor(_11563));
                    float2 _13169 = (_13158 * _13158) * (float2(3.0) - (_13158 * 2.0));
                    uint2 _13214 = (uint2(_13161) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13216 = _13214.y;
                    uint _13220 = _13214.x + (_13216 * 1664525u);
                    uint2 _37525 = uint2(_13220, _13216 + (_13220 * 1664525u));
                    uint2 _13233 = _37525 ^ (_37525 >> uint2(16u));
                    uint _13235 = _13233.y;
                    uint _13239 = _13233.x + (_13235 * 1664525u);
                    uint2 _37526 = uint2(_13239, _13235 + (_13239 * 1664525u));
                    uint2 _13252 = _37526 ^ (_37526 >> uint2(16u));
                    uint2 _13266 = (uint2(_13161 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13268 = _13266.y;
                    uint _13272 = _13266.x + (_13268 * 1664525u);
                    uint2 _37527 = uint2(_13272, _13268 + (_13272 * 1664525u));
                    uint2 _13285 = _37527 ^ (_37527 >> uint2(16u));
                    uint _13287 = _13285.y;
                    uint _13291 = _13285.x + (_13287 * 1664525u);
                    uint2 _37528 = uint2(_13291, _13287 + (_13291 * 1664525u));
                    uint2 _13304 = _37528 ^ (_37528 >> uint2(16u));
                    uint2 _13318 = (uint2(_13161 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13320 = _13318.y;
                    uint _13324 = _13318.x + (_13320 * 1664525u);
                    uint2 _37529 = uint2(_13324, _13320 + (_13324 * 1664525u));
                    uint2 _13337 = _37529 ^ (_37529 >> uint2(16u));
                    uint _13339 = _13337.y;
                    uint _13343 = _13337.x + (_13339 * 1664525u);
                    uint2 _37530 = uint2(_13343, _13339 + (_13343 * 1664525u));
                    uint2 _13356 = _37530 ^ (_37530 >> uint2(16u));
                    uint2 _13370 = (uint2(_13161 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13372 = _13370.y;
                    uint _13376 = _13370.x + (_13372 * 1664525u);
                    uint2 _37531 = uint2(_13376, _13372 + (_13376 * 1664525u));
                    uint2 _13389 = _37531 ^ (_37531 >> uint2(16u));
                    uint _13391 = _13389.y;
                    uint _13395 = _13389.x + (_13391 * 1664525u);
                    uint2 _37532 = uint2(_13395, _13391 + (_13395 * 1664525u));
                    uint2 _13408 = _37532 ^ (_37532 >> uint2(16u));
                    float _13196 = _13169.x;
                    float _11567 = ((_11447 - _11437) * ((dot(float2(_1237.sample(_1237Smplr, (_11416 + _11507)).z - _1237.sample(_1237Smplr, (_11416 - _11507)).z, _1237.sample(_1237Smplr, (_11416 - _11524)).z - _1237.sample(_1237Smplr, (_11416 + _11524)).z), float2(-sin(_11542), cos(_11542))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13252.x ^ _13252.y) >> 8u) * 5.9604644775390625e-08, float((_13304.x ^ _13304.y) >> 8u) * 5.9604644775390625e-08, _13196), mix(float((_13356.x ^ _13356.y) >> 8u) * 5.9604644775390625e-08, float((_13408.x ^ _13408.y) >> 8u) * 5.9604644775390625e-08, _13196), _13169.y) - 0.5));
                    float _11570 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11447);
                    float2 _11584 = (_4828._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _13428 = fract(_11584);
                    int2 _13431 = int2(floor(_11584));
                    float2 _13439 = (_13428 * _13428) * (float2(3.0) - (_13428 * 2.0));
                    uint2 _13484 = (uint2(_13431) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13486 = _13484.y;
                    uint _13490 = _13484.x + (_13486 * 1664525u);
                    uint2 _37533 = uint2(_13490, _13486 + (_13490 * 1664525u));
                    uint2 _13503 = _37533 ^ (_37533 >> uint2(16u));
                    uint _13505 = _13503.y;
                    uint _13509 = _13503.x + (_13505 * 1664525u);
                    uint2 _37534 = uint2(_13509, _13505 + (_13509 * 1664525u));
                    uint2 _13522 = _37534 ^ (_37534 >> uint2(16u));
                    uint2 _13536 = (uint2(_13431 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13538 = _13536.y;
                    uint _13542 = _13536.x + (_13538 * 1664525u);
                    uint2 _37535 = uint2(_13542, _13538 + (_13542 * 1664525u));
                    uint2 _13555 = _37535 ^ (_37535 >> uint2(16u));
                    uint _13557 = _13555.y;
                    uint _13561 = _13555.x + (_13557 * 1664525u);
                    uint2 _37536 = uint2(_13561, _13557 + (_13561 * 1664525u));
                    uint2 _13574 = _37536 ^ (_37536 >> uint2(16u));
                    uint2 _13588 = (uint2(_13431 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13590 = _13588.y;
                    uint _13594 = _13588.x + (_13590 * 1664525u);
                    uint2 _37537 = uint2(_13594, _13590 + (_13594 * 1664525u));
                    uint2 _13607 = _37537 ^ (_37537 >> uint2(16u));
                    uint _13609 = _13607.y;
                    uint _13613 = _13607.x + (_13609 * 1664525u);
                    uint2 _37538 = uint2(_13613, _13609 + (_13613 * 1664525u));
                    uint2 _13626 = _37538 ^ (_37538 >> uint2(16u));
                    uint2 _13640 = (uint2(_13431 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13642 = _13640.y;
                    uint _13646 = _13640.x + (_13642 * 1664525u);
                    uint2 _37539 = uint2(_13646, _13642 + (_13646 * 1664525u));
                    uint2 _13659 = _37539 ^ (_37539 >> uint2(16u));
                    uint _13661 = _13659.y;
                    uint _13665 = _13659.x + (_13661 * 1664525u);
                    uint2 _37540 = uint2(_13665, _13661 + (_13665 * 1664525u));
                    uint2 _13678 = _37540 ^ (_37540 >> uint2(16u));
                    float _13466 = _13439.x;
                    float2 _11599 = (_4828._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13698 = fract(_11599);
                    int2 _13701 = int2(floor(_11599));
                    float2 _13709 = (_13698 * _13698) * (float2(3.0) - (_13698 * 2.0));
                    uint2 _13754 = (uint2(_13701) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13756 = _13754.y;
                    uint _13760 = _13754.x + (_13756 * 1664525u);
                    uint2 _37541 = uint2(_13760, _13756 + (_13760 * 1664525u));
                    uint2 _13773 = _37541 ^ (_37541 >> uint2(16u));
                    uint _13775 = _13773.y;
                    uint _13779 = _13773.x + (_13775 * 1664525u);
                    uint2 _37542 = uint2(_13779, _13775 + (_13779 * 1664525u));
                    uint2 _13792 = _37542 ^ (_37542 >> uint2(16u));
                    uint2 _13806 = (uint2(_13701 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13808 = _13806.y;
                    uint _13812 = _13806.x + (_13808 * 1664525u);
                    uint2 _37543 = uint2(_13812, _13808 + (_13812 * 1664525u));
                    uint2 _13825 = _37543 ^ (_37543 >> uint2(16u));
                    uint _13827 = _13825.y;
                    uint _13831 = _13825.x + (_13827 * 1664525u);
                    uint2 _37544 = uint2(_13831, _13827 + (_13831 * 1664525u));
                    uint2 _13844 = _37544 ^ (_37544 >> uint2(16u));
                    uint2 _13858 = (uint2(_13701 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13860 = _13858.y;
                    uint _13864 = _13858.x + (_13860 * 1664525u);
                    uint2 _37545 = uint2(_13864, _13860 + (_13864 * 1664525u));
                    uint2 _13877 = _37545 ^ (_37545 >> uint2(16u));
                    uint _13879 = _13877.y;
                    uint _13883 = _13877.x + (_13879 * 1664525u);
                    uint2 _37546 = uint2(_13883, _13879 + (_13883 * 1664525u));
                    uint2 _13896 = _37546 ^ (_37546 >> uint2(16u));
                    uint2 _13910 = (uint2(_13701 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13912 = _13910.y;
                    uint _13916 = _13910.x + (_13912 * 1664525u);
                    uint2 _37547 = uint2(_13916, _13912 + (_13916 * 1664525u));
                    uint2 _13929 = _37547 ^ (_37547 >> uint2(16u));
                    uint _13931 = _13929.y;
                    uint _13935 = _13929.x + (_13931 * 1664525u);
                    uint2 _37548 = uint2(_13935, _13931 + (_13935 * 1664525u));
                    uint2 _13948 = _37548 ^ (_37548 >> uint2(16u));
                    float _13736 = _13709.x;
                    float2 _11605 = (_4828._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _13968 = fract(_11605);
                    int2 _13971 = int2(floor(_11605));
                    float2 _13979 = (_13968 * _13968) * (float2(3.0) - (_13968 * 2.0));
                    uint2 _14024 = (uint2(_13971) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14026 = _14024.y;
                    uint _14030 = _14024.x + (_14026 * 1664525u);
                    uint2 _37549 = uint2(_14030, _14026 + (_14030 * 1664525u));
                    uint2 _14043 = _37549 ^ (_37549 >> uint2(16u));
                    uint _14045 = _14043.y;
                    uint _14049 = _14043.x + (_14045 * 1664525u);
                    uint2 _37550 = uint2(_14049, _14045 + (_14049 * 1664525u));
                    uint2 _14062 = _37550 ^ (_37550 >> uint2(16u));
                    uint2 _14076 = (uint2(_13971 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14078 = _14076.y;
                    uint _14082 = _14076.x + (_14078 * 1664525u);
                    uint2 _37551 = uint2(_14082, _14078 + (_14082 * 1664525u));
                    uint2 _14095 = _37551 ^ (_37551 >> uint2(16u));
                    uint _14097 = _14095.y;
                    uint _14101 = _14095.x + (_14097 * 1664525u);
                    uint2 _37552 = uint2(_14101, _14097 + (_14101 * 1664525u));
                    uint2 _14114 = _37552 ^ (_37552 >> uint2(16u));
                    uint2 _14128 = (uint2(_13971 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14130 = _14128.y;
                    uint _14134 = _14128.x + (_14130 * 1664525u);
                    uint2 _37553 = uint2(_14134, _14130 + (_14134 * 1664525u));
                    uint2 _14147 = _37553 ^ (_37553 >> uint2(16u));
                    uint _14149 = _14147.y;
                    uint _14153 = _14147.x + (_14149 * 1664525u);
                    uint2 _37554 = uint2(_14153, _14149 + (_14153 * 1664525u));
                    uint2 _14166 = _37554 ^ (_37554 >> uint2(16u));
                    uint2 _14180 = (uint2(_13971 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14182 = _14180.y;
                    uint _14186 = _14180.x + (_14182 * 1664525u);
                    uint2 _37555 = uint2(_14186, _14182 + (_14186 * 1664525u));
                    uint2 _14199 = _37555 ^ (_37555 >> uint2(16u));
                    uint _14201 = _14199.y;
                    uint _14205 = _14199.x + (_14201 * 1664525u);
                    uint2 _37556 = uint2(_14205, _14201 + (_14205 * 1664525u));
                    uint2 _14218 = _37556 ^ (_37556 >> uint2(16u));
                    float _14006 = _13979.x;
                    float _11622 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11567))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11447))) * _11570) * _11452) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13792.x ^ _13792.y) >> 8u) * 5.9604644775390625e-08, float((_13844.x ^ _13844.y) >> 8u) * 5.9604644775390625e-08, _13736), mix(float((_13896.x ^ _13896.y) >> 8u) * 5.9604644775390625e-08, float((_13948.x ^ _13948.y) >> 8u) * 5.9604644775390625e-08, _13736), _13709.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14062.x ^ _14062.y) >> 8u) * 5.9604644775390625e-08, float((_14114.x ^ _14114.y) >> 8u) * 5.9604644775390625e-08, _14006), mix(float((_14166.x ^ _14166.y) >> 8u) * 5.9604644775390625e-08, float((_14218.x ^ _14218.y) >> 8u) * 5.9604644775390625e-08, _14006), _13979.y)));
                    float3 _11627 = (_13089 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1233.sample(_1233Smplr, float2(_13128.x, _13128.y * 0.5), gradient2d(_13099 * float2(1.0, 0.5), _13101 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11567 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11567 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_13522.x ^ _13522.y) >> 8u) * 5.9604644775390625e-08, float((_13574.x ^ _13574.y) >> 8u) * 5.9604644775390625e-08, _13466), mix(float((_13626.x ^ _13626.y) >> 8u) * 5.9604644775390625e-08, float((_13678.x ^ _13678.y) >> 8u) * 5.9604644775390625e-08, _13466), _13439.y))) * _11570) * _11452)));
                    float3 _11634 = mix(_11627, _11627 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _11622));
                    float _11648 = _11412.x;
                    float _11655 = _11412.y;
                    float _11667 = _11419.w * 63.75;
                    float2 _11671 = (_4828._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _14238 = fract(_11671);
                    int2 _14241 = int2(floor(_11671));
                    float2 _14249 = (_14238 * _14238) * (float2(3.0) - (_14238 * 2.0));
                    uint2 _14294 = (uint2(_14241) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14296 = _14294.y;
                    uint _14300 = _14294.x + (_14296 * 1664525u);
                    uint2 _37557 = uint2(_14300, _14296 + (_14300 * 1664525u));
                    uint2 _14313 = _37557 ^ (_37557 >> uint2(16u));
                    uint _14315 = _14313.y;
                    uint _14319 = _14313.x + (_14315 * 1664525u);
                    uint2 _37558 = uint2(_14319, _14315 + (_14319 * 1664525u));
                    uint2 _14332 = _37558 ^ (_37558 >> uint2(16u));
                    uint2 _14346 = (uint2(_14241 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14348 = _14346.y;
                    uint _14352 = _14346.x + (_14348 * 1664525u);
                    uint2 _37559 = uint2(_14352, _14348 + (_14352 * 1664525u));
                    uint2 _14365 = _37559 ^ (_37559 >> uint2(16u));
                    uint _14367 = _14365.y;
                    uint _14371 = _14365.x + (_14367 * 1664525u);
                    uint2 _37560 = uint2(_14371, _14367 + (_14371 * 1664525u));
                    uint2 _14384 = _37560 ^ (_37560 >> uint2(16u));
                    uint2 _14398 = (uint2(_14241 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14400 = _14398.y;
                    uint _14404 = _14398.x + (_14400 * 1664525u);
                    uint2 _37561 = uint2(_14404, _14400 + (_14404 * 1664525u));
                    uint2 _14417 = _37561 ^ (_37561 >> uint2(16u));
                    uint _14419 = _14417.y;
                    uint _14423 = _14417.x + (_14419 * 1664525u);
                    uint2 _37562 = uint2(_14423, _14419 + (_14423 * 1664525u));
                    uint2 _14436 = _37562 ^ (_37562 >> uint2(16u));
                    uint2 _14450 = (uint2(_14241 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14452 = _14450.y;
                    uint _14456 = _14450.x + (_14452 * 1664525u);
                    uint2 _37563 = uint2(_14456, _14452 + (_14456 * 1664525u));
                    uint2 _14469 = _37563 ^ (_37563 >> uint2(16u));
                    uint _14471 = _14469.y;
                    uint _14475 = _14469.x + (_14471 * 1664525u);
                    uint2 _37564 = uint2(_14475, _14471 + (_14475 * 1664525u));
                    uint2 _14488 = _37564 ^ (_37564 >> uint2(16u));
                    float _14276 = _14249.x;
                    float _11674 = (mix(mix(float((_14332.x ^ _14332.y) >> 8u) * 5.9604644775390625e-08, float((_14384.x ^ _14384.y) >> 8u) * 5.9604644775390625e-08, _14276), mix(float((_14436.x ^ _14436.y) >> 8u) * 5.9604644775390625e-08, float((_14488.x ^ _14488.y) >> 8u) * 5.9604644775390625e-08, _14276), _14249.y) - 0.5) * 1.60000002384185791015625;
                    float _11685 = (1.0 - smoothstep(1.0 + _11674, 3.0 + _11674, _11667)) * (1.0 - step(60.0, _11667));
                    float3 _11697 = fast::normalize(_4828._m1);
                    float2 _11701 = (_4828._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _14508 = fract(_11701);
                    int2 _14511 = int2(floor(_11701));
                    float2 _14519 = (_14508 * _14508) * (float2(3.0) - (_14508 * 2.0));
                    uint2 _14564 = (uint2(_14511) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14566 = _14564.y;
                    uint _14570 = _14564.x + (_14566 * 1664525u);
                    uint2 _37565 = uint2(_14570, _14566 + (_14570 * 1664525u));
                    uint2 _14583 = _37565 ^ (_37565 >> uint2(16u));
                    uint _14585 = _14583.y;
                    uint _14589 = _14583.x + (_14585 * 1664525u);
                    uint2 _37566 = uint2(_14589, _14585 + (_14589 * 1664525u));
                    uint2 _14602 = _37566 ^ (_37566 >> uint2(16u));
                    uint2 _14616 = (uint2(_14511 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14618 = _14616.y;
                    uint _14622 = _14616.x + (_14618 * 1664525u);
                    uint2 _37567 = uint2(_14622, _14618 + (_14622 * 1664525u));
                    uint2 _14635 = _37567 ^ (_37567 >> uint2(16u));
                    uint _14637 = _14635.y;
                    uint _14641 = _14635.x + (_14637 * 1664525u);
                    uint2 _37568 = uint2(_14641, _14637 + (_14641 * 1664525u));
                    uint2 _14654 = _37568 ^ (_37568 >> uint2(16u));
                    uint2 _14668 = (uint2(_14511 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14670 = _14668.y;
                    uint _14674 = _14668.x + (_14670 * 1664525u);
                    uint2 _37569 = uint2(_14674, _14670 + (_14674 * 1664525u));
                    uint2 _14687 = _37569 ^ (_37569 >> uint2(16u));
                    uint _14689 = _14687.y;
                    uint _14693 = _14687.x + (_14689 * 1664525u);
                    uint2 _37570 = uint2(_14693, _14689 + (_14693 * 1664525u));
                    uint2 _14706 = _37570 ^ (_37570 >> uint2(16u));
                    uint2 _14720 = (uint2(_14511 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14722 = _14720.y;
                    uint _14726 = _14720.x + (_14722 * 1664525u);
                    uint2 _37571 = uint2(_14726, _14722 + (_14726 * 1664525u));
                    uint2 _14739 = _37571 ^ (_37571 >> uint2(16u));
                    uint _14741 = _14739.y;
                    uint _14745 = _14739.x + (_14741 * 1664525u);
                    uint2 _37572 = uint2(_14745, _14741 + (_14745 * 1664525u));
                    uint2 _14758 = _37572 ^ (_37572 >> uint2(16u));
                    float _14546 = _14519.x;
                    float2 _11708 = (_4828._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14778 = fract(_11708);
                    int2 _14781 = int2(floor(_11708));
                    float2 _14789 = (_14778 * _14778) * (float2(3.0) - (_14778 * 2.0));
                    uint2 _14834 = (uint2(_14781) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14836 = _14834.y;
                    uint _14840 = _14834.x + (_14836 * 1664525u);
                    uint2 _37573 = uint2(_14840, _14836 + (_14840 * 1664525u));
                    uint2 _14853 = _37573 ^ (_37573 >> uint2(16u));
                    uint _14855 = _14853.y;
                    uint _14859 = _14853.x + (_14855 * 1664525u);
                    uint2 _37574 = uint2(_14859, _14855 + (_14859 * 1664525u));
                    uint2 _14872 = _37574 ^ (_37574 >> uint2(16u));
                    uint2 _14886 = (uint2(_14781 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14888 = _14886.y;
                    uint _14892 = _14886.x + (_14888 * 1664525u);
                    uint2 _37575 = uint2(_14892, _14888 + (_14892 * 1664525u));
                    uint2 _14905 = _37575 ^ (_37575 >> uint2(16u));
                    uint _14907 = _14905.y;
                    uint _14911 = _14905.x + (_14907 * 1664525u);
                    uint2 _37576 = uint2(_14911, _14907 + (_14911 * 1664525u));
                    uint2 _14924 = _37576 ^ (_37576 >> uint2(16u));
                    uint2 _14938 = (uint2(_14781 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14940 = _14938.y;
                    uint _14944 = _14938.x + (_14940 * 1664525u);
                    uint2 _37577 = uint2(_14944, _14940 + (_14944 * 1664525u));
                    uint2 _14957 = _37577 ^ (_37577 >> uint2(16u));
                    uint _14959 = _14957.y;
                    uint _14963 = _14957.x + (_14959 * 1664525u);
                    uint2 _37578 = uint2(_14963, _14959 + (_14963 * 1664525u));
                    uint2 _14976 = _37578 ^ (_37578 >> uint2(16u));
                    uint2 _14990 = (uint2(_14781 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14992 = _14990.y;
                    uint _14996 = _14990.x + (_14992 * 1664525u);
                    uint2 _37579 = uint2(_14996, _14992 + (_14996 * 1664525u));
                    uint2 _15009 = _37579 ^ (_37579 >> uint2(16u));
                    uint _15011 = _15009.y;
                    uint _15015 = _15009.x + (_15011 * 1664525u);
                    uint2 _37580 = uint2(_15015, _15011 + (_15015 * 1664525u));
                    uint2 _15028 = _37580 ^ (_37580 >> uint2(16u));
                    float _14816 = _14789.x;
                    float2 _11716 = (_4828._m0.xy * 9.0) + float2(71.0);
                    float2 _15048 = fract(_11716);
                    int2 _15051 = int2(floor(_11716));
                    float2 _15059 = (_15048 * _15048) * (float2(3.0) - (_15048 * 2.0));
                    uint2 _15104 = (uint2(_15051) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15106 = _15104.y;
                    uint _15110 = _15104.x + (_15106 * 1664525u);
                    uint2 _37581 = uint2(_15110, _15106 + (_15110 * 1664525u));
                    uint2 _15123 = _37581 ^ (_37581 >> uint2(16u));
                    uint _15125 = _15123.y;
                    uint _15129 = _15123.x + (_15125 * 1664525u);
                    uint2 _37582 = uint2(_15129, _15125 + (_15129 * 1664525u));
                    uint2 _15142 = _37582 ^ (_37582 >> uint2(16u));
                    uint2 _15156 = (uint2(_15051 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15158 = _15156.y;
                    uint _15162 = _15156.x + (_15158 * 1664525u);
                    uint2 _37583 = uint2(_15162, _15158 + (_15162 * 1664525u));
                    uint2 _15175 = _37583 ^ (_37583 >> uint2(16u));
                    uint _15177 = _15175.y;
                    uint _15181 = _15175.x + (_15177 * 1664525u);
                    uint2 _37584 = uint2(_15181, _15177 + (_15181 * 1664525u));
                    uint2 _15194 = _37584 ^ (_37584 >> uint2(16u));
                    uint2 _15208 = (uint2(_15051 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15210 = _15208.y;
                    uint _15214 = _15208.x + (_15210 * 1664525u);
                    uint2 _37585 = uint2(_15214, _15210 + (_15214 * 1664525u));
                    uint2 _15227 = _37585 ^ (_37585 >> uint2(16u));
                    uint _15229 = _15227.y;
                    uint _15233 = _15227.x + (_15229 * 1664525u);
                    uint2 _37586 = uint2(_15233, _15229 + (_15233 * 1664525u));
                    uint2 _15246 = _37586 ^ (_37586 >> uint2(16u));
                    uint2 _15260 = (uint2(_15051 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15262 = _15260.y;
                    uint _15266 = _15260.x + (_15262 * 1664525u);
                    uint2 _37587 = uint2(_15266, _15262 + (_15266 * 1664525u));
                    uint2 _15279 = _37587 ^ (_37587 >> uint2(16u));
                    uint _15281 = _15279.y;
                    uint _15285 = _15279.x + (_15281 * 1664525u);
                    uint2 _37588 = uint2(_15285, _15281 + (_15285 * 1664525u));
                    uint2 _15298 = _37588 ^ (_37588 >> uint2(16u));
                    float _15086 = _15059.x;
                    float _11720 = (((mix(mix(float((_14602.x ^ _14602.y) >> 8u) * 5.9604644775390625e-08, float((_14654.x ^ _14654.y) >> 8u) * 5.9604644775390625e-08, _14546), mix(float((_14706.x ^ _14706.y) >> 8u) * 5.9604644775390625e-08, float((_14758.x ^ _14758.y) >> 8u) * 5.9604644775390625e-08, _14546), _14519.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14872.x ^ _14872.y) >> 8u) * 5.9604644775390625e-08, float((_14924.x ^ _14924.y) >> 8u) * 5.9604644775390625e-08, _14816), mix(float((_14976.x ^ _14976.y) >> 8u) * 5.9604644775390625e-08, float((_15028.x ^ _15028.y) >> 8u) * 5.9604644775390625e-08, _14816), _14789.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_15142.x ^ _15142.y) >> 8u) * 5.9604644775390625e-08, float((_15194.x ^ _15194.y) >> 8u) * 5.9604644775390625e-08, _15086), mix(float((_15246.x ^ _15246.y) >> 8u) * 5.9604644775390625e-08, float((_15298.x ^ _15298.y) >> 8u) * 5.9604644775390625e-08, _15086), _15059.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11723 = _11697.z;
                    float _11726 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11723 + fast::clamp(_11720, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11730 = powr(abs(_11697.xy), float2(4.0));
                    float2 _11739 = _11730 / float2((_11730.x + _11730.y) + 9.9999997473787516355514526367188e-05);
                    float _11745 = _11739.x;
                    float _11746 = mix(_4828._m0.y, _4828._m0.x, _11745);
                    float2 _11757 = float2(_4828._m0.xz);
                    float2 _11758 = _11757 * 0.20000000298023223876953125;
                    float2 _15313 = dfdx(_11758);
                    float2 _15315 = dfdy(_11758);
                    float _15320 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15334 = (0.5 * exp2(log2(fast::max(fast::max(length(_15313), length(_15315)) * _15320, 1.0)))) / _15320;
                    float2 _15342 = fast::clamp(fract(_11758), float2(_15334), float2(1.0 - _15334));
                    float2 _11764 = float2(_4828._m0.yz);
                    float2 _11765 = _11764 * 0.20000000298023223876953125;
                    float2 _15367 = dfdx(_11765);
                    float2 _15369 = dfdy(_11765);
                    float _15374 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15388 = (0.5 * exp2(log2(fast::max(fast::max(length(_15367), length(_15369)) * _15374, 1.0)))) / _15374;
                    float2 _15396 = fast::clamp(fract(_11765), float2(_15388), float2(1.0 - _15388));
                    float3 _11769 = float3(_11745);
                    float2 _11772 = _4828._m0.xy * 0.20000000298023223876953125;
                    float2 _15421 = dfdx(_11772);
                    float2 _15423 = dfdy(_11772);
                    float _15428 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15442 = (0.5 * exp2(log2(fast::max(fast::max(length(_15421), length(_15423)) * _15428, 1.0)))) / _15428;
                    float2 _15450 = fast::clamp(fract(_11772), float2(_15442), float2(1.0 - _15442));
                    float3 _11775 = float3(smoothstep(0.5, 0.800000011920928955078125, _11723));
                    float2 _11784 = (_11757 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15475 = dfdx(_11784);
                    float2 _15477 = dfdy(_11784);
                    float _15482 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15496 = (0.5 * exp2(log2(fast::max(fast::max(length(_15475), length(_15477)) * _15482, 1.0)))) / _15482;
                    float2 _15504 = fast::clamp(fract(_11784), float2(_15496), float2(1.0 - _15496));
                    float2 _11793 = (_11764 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15529 = dfdx(_11793);
                    float2 _15531 = dfdy(_11793);
                    float _15536 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15550 = (0.5 * exp2(log2(fast::max(fast::max(length(_15529), length(_15531)) * _15536, 1.0)))) / _15536;
                    float2 _15558 = fast::clamp(fract(_11793), float2(_15550), float2(1.0 - _15550));
                    float2 _11802 = (_4828._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15583 = dfdx(_11802);
                    float2 _15585 = dfdy(_11802);
                    float _15590 = float(int2(_1233.get_width(), _1233.get_height()).x);
                    float _15604 = (0.5 * exp2(log2(fast::max(fast::max(length(_15583), length(_15585)) * _15590, 1.0)))) / _15590;
                    float2 _15612 = fast::clamp(fract(_11802), float2(_15604), float2(1.0 - _15604));
                    float2 _11810 = (_4828._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15642 = fract(_11810);
                    int2 _15645 = int2(floor(_11810));
                    float2 _15653 = (_15642 * _15642) * (float2(3.0) - (_15642 * 2.0));
                    uint2 _15698 = (uint2(_15645) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15700 = _15698.y;
                    uint _15704 = _15698.x + (_15700 * 1664525u);
                    uint2 _37589 = uint2(_15704, _15700 + (_15704 * 1664525u));
                    uint2 _15717 = _37589 ^ (_37589 >> uint2(16u));
                    uint _15719 = _15717.y;
                    uint _15723 = _15717.x + (_15719 * 1664525u);
                    uint2 _37590 = uint2(_15723, _15719 + (_15723 * 1664525u));
                    uint2 _15736 = _37590 ^ (_37590 >> uint2(16u));
                    uint2 _15750 = (uint2(_15645 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15752 = _15750.y;
                    uint _15756 = _15750.x + (_15752 * 1664525u);
                    uint2 _37591 = uint2(_15756, _15752 + (_15756 * 1664525u));
                    uint2 _15769 = _37591 ^ (_37591 >> uint2(16u));
                    uint _15771 = _15769.y;
                    uint _15775 = _15769.x + (_15771 * 1664525u);
                    uint2 _37592 = uint2(_15775, _15771 + (_15775 * 1664525u));
                    uint2 _15788 = _37592 ^ (_37592 >> uint2(16u));
                    uint2 _15802 = (uint2(_15645 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15804 = _15802.y;
                    uint _15808 = _15802.x + (_15804 * 1664525u);
                    uint2 _37593 = uint2(_15808, _15804 + (_15808 * 1664525u));
                    uint2 _15821 = _37593 ^ (_37593 >> uint2(16u));
                    uint _15823 = _15821.y;
                    uint _15827 = _15821.x + (_15823 * 1664525u);
                    uint2 _37594 = uint2(_15827, _15823 + (_15827 * 1664525u));
                    uint2 _15840 = _37594 ^ (_37594 >> uint2(16u));
                    uint2 _15854 = (uint2(_15645 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15856 = _15854.y;
                    uint _15860 = _15854.x + (_15856 * 1664525u);
                    uint2 _37595 = uint2(_15860, _15856 + (_15860 * 1664525u));
                    uint2 _15873 = _37595 ^ (_37595 >> uint2(16u));
                    uint _15875 = _15873.y;
                    uint _15879 = _15873.x + (_15875 * 1664525u);
                    uint2 _37596 = uint2(_15879, _15875 + (_15879 * 1664525u));
                    uint2 _15892 = _37596 ^ (_37596 >> uint2(16u));
                    float _15680 = _15653.x;
                    float2 _11823 = (float2(_4828._m0.x + _4828._m0.y, _4828._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _15912 = fract(_11823);
                    int2 _15915 = int2(floor(_11823));
                    float2 _15923 = (_15912 * _15912) * (float2(3.0) - (_15912 * 2.0));
                    uint2 _15968 = (uint2(_15915) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15970 = _15968.y;
                    uint _15974 = _15968.x + (_15970 * 1664525u);
                    uint2 _37597 = uint2(_15974, _15970 + (_15974 * 1664525u));
                    uint2 _15987 = _37597 ^ (_37597 >> uint2(16u));
                    uint _15989 = _15987.y;
                    uint _15993 = _15987.x + (_15989 * 1664525u);
                    uint2 _37598 = uint2(_15993, _15989 + (_15993 * 1664525u));
                    uint2 _16006 = _37598 ^ (_37598 >> uint2(16u));
                    uint2 _16020 = (uint2(_15915 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16022 = _16020.y;
                    uint _16026 = _16020.x + (_16022 * 1664525u);
                    uint2 _37599 = uint2(_16026, _16022 + (_16026 * 1664525u));
                    uint2 _16039 = _37599 ^ (_37599 >> uint2(16u));
                    uint _16041 = _16039.y;
                    uint _16045 = _16039.x + (_16041 * 1664525u);
                    uint2 _37600 = uint2(_16045, _16041 + (_16045 * 1664525u));
                    uint2 _16058 = _37600 ^ (_37600 >> uint2(16u));
                    uint2 _16072 = (uint2(_15915 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16074 = _16072.y;
                    uint _16078 = _16072.x + (_16074 * 1664525u);
                    uint2 _37601 = uint2(_16078, _16074 + (_16078 * 1664525u));
                    uint2 _16091 = _37601 ^ (_37601 >> uint2(16u));
                    uint _16093 = _16091.y;
                    uint _16097 = _16091.x + (_16093 * 1664525u);
                    uint2 _37602 = uint2(_16097, _16093 + (_16097 * 1664525u));
                    uint2 _16110 = _37602 ^ (_37602 >> uint2(16u));
                    uint2 _16124 = (uint2(_15915 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16126 = _16124.y;
                    uint _16130 = _16124.x + (_16126 * 1664525u);
                    uint2 _37603 = uint2(_16130, _16126 + (_16130 * 1664525u));
                    uint2 _16143 = _37603 ^ (_37603 >> uint2(16u));
                    uint _16145 = _16143.y;
                    uint _16149 = _16143.x + (_16145 * 1664525u);
                    uint2 _37604 = uint2(_16149, _16145 + (_16149 * 1664525u));
                    uint2 _16162 = _37604 ^ (_37604 >> uint2(16u));
                    float _15950 = _15923.x;
                    float2 _11846 = float2(_11746 * 0.17000000178813934326171875, _4828._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _16182 = fract(_11846);
                    int2 _16185 = int2(floor(_11846));
                    float2 _16193 = (_16182 * _16182) * (float2(3.0) - (_16182 * 2.0));
                    uint2 _16238 = (uint2(_16185) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16240 = _16238.y;
                    uint _16244 = _16238.x + (_16240 * 1664525u);
                    uint2 _37605 = uint2(_16244, _16240 + (_16244 * 1664525u));
                    uint2 _16257 = _37605 ^ (_37605 >> uint2(16u));
                    uint _16259 = _16257.y;
                    uint _16263 = _16257.x + (_16259 * 1664525u);
                    uint2 _37606 = uint2(_16263, _16259 + (_16263 * 1664525u));
                    uint2 _16276 = _37606 ^ (_37606 >> uint2(16u));
                    uint2 _16290 = (uint2(_16185 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16292 = _16290.y;
                    uint _16296 = _16290.x + (_16292 * 1664525u);
                    uint2 _37607 = uint2(_16296, _16292 + (_16296 * 1664525u));
                    uint2 _16309 = _37607 ^ (_37607 >> uint2(16u));
                    uint _16311 = _16309.y;
                    uint _16315 = _16309.x + (_16311 * 1664525u);
                    uint2 _37608 = uint2(_16315, _16311 + (_16315 * 1664525u));
                    uint2 _16328 = _37608 ^ (_37608 >> uint2(16u));
                    uint2 _16342 = (uint2(_16185 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16344 = _16342.y;
                    uint _16348 = _16342.x + (_16344 * 1664525u);
                    uint2 _37609 = uint2(_16348, _16344 + (_16348 * 1664525u));
                    uint2 _16361 = _37609 ^ (_37609 >> uint2(16u));
                    uint _16363 = _16361.y;
                    uint _16367 = _16361.x + (_16363 * 1664525u);
                    uint2 _37610 = uint2(_16367, _16363 + (_16367 * 1664525u));
                    uint2 _16380 = _37610 ^ (_37610 >> uint2(16u));
                    uint2 _16394 = (uint2(_16185 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16396 = _16394.y;
                    uint _16400 = _16394.x + (_16396 * 1664525u);
                    uint2 _37611 = uint2(_16400, _16396 + (_16400 * 1664525u));
                    uint2 _16413 = _37611 ^ (_37611 >> uint2(16u));
                    uint _16415 = _16413.y;
                    uint _16419 = _16413.x + (_16415 * 1664525u);
                    uint2 _37612 = uint2(_16419, _16415 + (_16419 * 1664525u));
                    uint2 _16432 = _37612 ^ (_37612 >> uint2(16u));
                    float _16220 = _16193.x;
                    float2 _11857 = float2(_11746 * 0.300000011920928955078125, 3.0);
                    float2 _16452 = fract(_11857);
                    int2 _16455 = int2(floor(_11857));
                    float2 _16463 = (_16452 * _16452) * (float2(3.0) - (_16452 * 2.0));
                    uint2 _16508 = (uint2(_16455) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16510 = _16508.y;
                    uint _16514 = _16508.x + (_16510 * 1664525u);
                    uint2 _37613 = uint2(_16514, _16510 + (_16514 * 1664525u));
                    uint2 _16527 = _37613 ^ (_37613 >> uint2(16u));
                    uint _16529 = _16527.y;
                    uint _16533 = _16527.x + (_16529 * 1664525u);
                    uint2 _37614 = uint2(_16533, _16529 + (_16533 * 1664525u));
                    uint2 _16546 = _37614 ^ (_37614 >> uint2(16u));
                    uint2 _16560 = (uint2(_16455 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16562 = _16560.y;
                    uint _16566 = _16560.x + (_16562 * 1664525u);
                    uint2 _37615 = uint2(_16566, _16562 + (_16566 * 1664525u));
                    uint2 _16579 = _37615 ^ (_37615 >> uint2(16u));
                    uint _16581 = _16579.y;
                    uint _16585 = _16579.x + (_16581 * 1664525u);
                    uint2 _37616 = uint2(_16585, _16581 + (_16585 * 1664525u));
                    uint2 _16598 = _37616 ^ (_37616 >> uint2(16u));
                    uint2 _16612 = (uint2(_16455 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16614 = _16612.y;
                    uint _16618 = _16612.x + (_16614 * 1664525u);
                    uint2 _37617 = uint2(_16618, _16614 + (_16618 * 1664525u));
                    uint2 _16631 = _37617 ^ (_37617 >> uint2(16u));
                    uint _16633 = _16631.y;
                    uint _16637 = _16631.x + (_16633 * 1664525u);
                    uint2 _37618 = uint2(_16637, _16633 + (_16637 * 1664525u));
                    uint2 _16650 = _37618 ^ (_37618 >> uint2(16u));
                    uint2 _16664 = (uint2(_16455 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16666 = _16664.y;
                    uint _16670 = _16664.x + (_16666 * 1664525u);
                    uint2 _37619 = uint2(_16670, _16666 + (_16670 * 1664525u));
                    uint2 _16683 = _37619 ^ (_37619 >> uint2(16u));
                    uint _16685 = _16683.y;
                    uint _16689 = _16683.x + (_16685 * 1664525u);
                    uint2 _37620 = uint2(_16689, _16685 + (_16689 * 1664525u));
                    uint2 _16702 = _37620 ^ (_37620 >> uint2(16u));
                    float _16490 = _16463.x;
                    float _11861 = fract(((_4828._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_16276.x ^ _16276.y) >> 8u) * 5.9604644775390625e-08, float((_16328.x ^ _16328.y) >> 8u) * 5.9604644775390625e-08, _16220), mix(float((_16380.x ^ _16380.y) >> 8u) * 5.9604644775390625e-08, float((_16432.x ^ _16432.y) >> 8u) * 5.9604644775390625e-08, _16220), _16193.y))) + (0.5 * mix(mix(float((_16546.x ^ _16546.y) >> 8u) * 5.9604644775390625e-08, float((_16598.x ^ _16598.y) >> 8u) * 5.9604644775390625e-08, _16490), mix(float((_16650.x ^ _16650.y) >> 8u) * 5.9604644775390625e-08, float((_16702.x ^ _16702.y) >> 8u) * 5.9604644775390625e-08, _16490), _16463.y)));
                    float2 _11870 = float2(_11746 * 0.3300000131130218505859375, _4828._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16722 = fract(_11870);
                    int2 _16725 = int2(floor(_11870));
                    float2 _16733 = (_16722 * _16722) * (float2(3.0) - (_16722 * 2.0));
                    uint2 _16778 = (uint2(_16725) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16780 = _16778.y;
                    uint _16784 = _16778.x + (_16780 * 1664525u);
                    uint2 _37621 = uint2(_16784, _16780 + (_16784 * 1664525u));
                    uint2 _16797 = _37621 ^ (_37621 >> uint2(16u));
                    uint _16799 = _16797.y;
                    uint _16803 = _16797.x + (_16799 * 1664525u);
                    uint2 _37622 = uint2(_16803, _16799 + (_16803 * 1664525u));
                    uint2 _16816 = _37622 ^ (_37622 >> uint2(16u));
                    uint2 _16830 = (uint2(_16725 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16832 = _16830.y;
                    uint _16836 = _16830.x + (_16832 * 1664525u);
                    uint2 _37623 = uint2(_16836, _16832 + (_16836 * 1664525u));
                    uint2 _16849 = _37623 ^ (_37623 >> uint2(16u));
                    uint _16851 = _16849.y;
                    uint _16855 = _16849.x + (_16851 * 1664525u);
                    uint2 _37624 = uint2(_16855, _16851 + (_16855 * 1664525u));
                    uint2 _16868 = _37624 ^ (_37624 >> uint2(16u));
                    uint2 _16882 = (uint2(_16725 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16884 = _16882.y;
                    uint _16888 = _16882.x + (_16884 * 1664525u);
                    uint2 _37625 = uint2(_16888, _16884 + (_16888 * 1664525u));
                    uint2 _16901 = _37625 ^ (_37625 >> uint2(16u));
                    uint _16903 = _16901.y;
                    uint _16907 = _16901.x + (_16903 * 1664525u);
                    uint2 _37626 = uint2(_16907, _16903 + (_16907 * 1664525u));
                    uint2 _16920 = _37626 ^ (_37626 >> uint2(16u));
                    uint2 _16934 = (uint2(_16725 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16936 = _16934.y;
                    uint _16940 = _16934.x + (_16936 * 1664525u);
                    uint2 _37627 = uint2(_16940, _16936 + (_16940 * 1664525u));
                    uint2 _16953 = _37627 ^ (_37627 >> uint2(16u));
                    uint _16955 = _16953.y;
                    uint _16959 = _16953.x + (_16955 * 1664525u);
                    uint2 _37628 = uint2(_16959, _16955 + (_16959 * 1664525u));
                    uint2 _16972 = _37628 ^ (_37628 >> uint2(16u));
                    float _16760 = _16733.x;
                    float2 _11898 = float2((_11746 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4828._m0.z), _4828._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _16992 = fract(_11898);
                    int2 _16995 = int2(floor(_11898));
                    float2 _17003 = (_16992 * _16992) * (float2(3.0) - (_16992 * 2.0));
                    uint2 _17048 = (uint2(_16995) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17050 = _17048.y;
                    uint _17054 = _17048.x + (_17050 * 1664525u);
                    uint2 _37629 = uint2(_17054, _17050 + (_17054 * 1664525u));
                    uint2 _17067 = _37629 ^ (_37629 >> uint2(16u));
                    uint _17069 = _17067.y;
                    uint _17073 = _17067.x + (_17069 * 1664525u);
                    uint2 _37630 = uint2(_17073, _17069 + (_17073 * 1664525u));
                    uint2 _17086 = _37630 ^ (_37630 >> uint2(16u));
                    uint2 _17100 = (uint2(_16995 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17102 = _17100.y;
                    uint _17106 = _17100.x + (_17102 * 1664525u);
                    uint2 _37631 = uint2(_17106, _17102 + (_17106 * 1664525u));
                    uint2 _17119 = _37631 ^ (_37631 >> uint2(16u));
                    uint _17121 = _17119.y;
                    uint _17125 = _17119.x + (_17121 * 1664525u);
                    uint2 _37632 = uint2(_17125, _17121 + (_17125 * 1664525u));
                    uint2 _17138 = _37632 ^ (_37632 >> uint2(16u));
                    uint2 _17152 = (uint2(_16995 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17154 = _17152.y;
                    uint _17158 = _17152.x + (_17154 * 1664525u);
                    uint2 _37633 = uint2(_17158, _17154 + (_17158 * 1664525u));
                    uint2 _17171 = _37633 ^ (_37633 >> uint2(16u));
                    uint _17173 = _17171.y;
                    uint _17177 = _17171.x + (_17173 * 1664525u);
                    uint2 _37634 = uint2(_17177, _17173 + (_17177 * 1664525u));
                    uint2 _17190 = _37634 ^ (_37634 >> uint2(16u));
                    uint2 _17204 = (uint2(_16995 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17206 = _17204.y;
                    uint _17210 = _17204.x + (_17206 * 1664525u);
                    uint2 _37635 = uint2(_17210, _17206 + (_17210 * 1664525u));
                    uint2 _17223 = _37635 ^ (_37635 >> uint2(16u));
                    uint _17225 = _17223.y;
                    uint _17229 = _17223.x + (_17225 * 1664525u);
                    uint2 _37636 = uint2(_17229, _17225 + (_17229 * 1664525u));
                    uint2 _17242 = _37636 ^ (_37636 >> uint2(16u));
                    float _17030 = _17003.x;
                    float2 _11912 = float2(_11746 * 2.099999904632568359375, _4828._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _17262 = fract(_11912);
                    int2 _17265 = int2(floor(_11912));
                    float2 _17273 = (_17262 * _17262) * (float2(3.0) - (_17262 * 2.0));
                    uint2 _17318 = (uint2(_17265) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17320 = _17318.y;
                    uint _17324 = _17318.x + (_17320 * 1664525u);
                    uint2 _37637 = uint2(_17324, _17320 + (_17324 * 1664525u));
                    uint2 _17337 = _37637 ^ (_37637 >> uint2(16u));
                    uint _17339 = _17337.y;
                    uint _17343 = _17337.x + (_17339 * 1664525u);
                    uint2 _37638 = uint2(_17343, _17339 + (_17343 * 1664525u));
                    uint2 _17356 = _37638 ^ (_37638 >> uint2(16u));
                    uint2 _17370 = (uint2(_17265 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17372 = _17370.y;
                    uint _17376 = _17370.x + (_17372 * 1664525u);
                    uint2 _37639 = uint2(_17376, _17372 + (_17376 * 1664525u));
                    uint2 _17389 = _37639 ^ (_37639 >> uint2(16u));
                    uint _17391 = _17389.y;
                    uint _17395 = _17389.x + (_17391 * 1664525u);
                    uint2 _37640 = uint2(_17395, _17391 + (_17395 * 1664525u));
                    uint2 _17408 = _37640 ^ (_37640 >> uint2(16u));
                    uint2 _17422 = (uint2(_17265 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17424 = _17422.y;
                    uint _17428 = _17422.x + (_17424 * 1664525u);
                    uint2 _37641 = uint2(_17428, _17424 + (_17428 * 1664525u));
                    uint2 _17441 = _37641 ^ (_37641 >> uint2(16u));
                    uint _17443 = _17441.y;
                    uint _17447 = _17441.x + (_17443 * 1664525u);
                    uint2 _37642 = uint2(_17447, _17443 + (_17447 * 1664525u));
                    uint2 _17460 = _37642 ^ (_37642 >> uint2(16u));
                    uint2 _17474 = (uint2(_17265 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17476 = _17474.y;
                    uint _17480 = _17474.x + (_17476 * 1664525u);
                    uint2 _37643 = uint2(_17480, _17476 + (_17480 * 1664525u));
                    uint2 _17493 = _37643 ^ (_37643 >> uint2(16u));
                    uint _17495 = _17493.y;
                    uint _17499 = _17493.x + (_17495 * 1664525u);
                    uint2 _37644 = uint2(_17499, _17495 + (_17499 * 1664525u));
                    uint2 _17512 = _37644 ^ (_37644 >> uint2(16u));
                    float _17300 = _17273.x;
                    float3 _11922 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_15342.x, (_15342.y + 1.0) * 0.5), gradient2d(_15313 * float2(1.0, 0.5), _15315 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_15396.x, (_15396.y + 1.0) * 0.5), gradient2d(_15367 * float2(1.0, 0.5), _15369 * float2(1.0, 0.5))).xyz, _11769), _1233.sample(_1233Smplr, float2(_15450.x, (_15450.y + 1.0) * 0.5), gradient2d(_15421 * float2(1.0, 0.5), _15423 * float2(1.0, 0.5))).xyz, _11775), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_15504.x, (_15504.y + 1.0) * 0.5), gradient2d(_15475 * float2(1.0, 0.5), _15477 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_15558.x, (_15558.y + 1.0) * 0.5), gradient2d(_15529 * float2(1.0, 0.5), _15531 * float2(1.0, 0.5))).xyz, _11769), _1233.sample(_1233Smplr, float2(_15612.x, (_15612.y + 1.0) * 0.5), gradient2d(_15583 * float2(1.0, 0.5), _15585 * float2(1.0, 0.5))).xyz, _11775), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11861) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11861))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11861) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16816.x ^ _16816.y) >> 8u) * 5.9604644775390625e-08, float((_16868.x ^ _16868.y) >> 8u) * 5.9604644775390625e-08, _16760), mix(float((_16920.x ^ _16920.y) >> 8u) * 5.9604644775390625e-08, float((_16972.x ^ _16972.y) >> 8u) * 5.9604644775390625e-08, _16760), _16733.y)))));
                    float _11927 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_17086.x ^ _17086.y) >> 8u) * 5.9604644775390625e-08, float((_17138.x ^ _17138.y) >> 8u) * 5.9604644775390625e-08, _17030), mix(float((_17190.x ^ _17190.y) >> 8u) * 5.9604644775390625e-08, float((_17242.x ^ _17242.y) >> 8u) * 5.9604644775390625e-08, _17030), _17003.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_17356.x ^ _17356.y) >> 8u) * 5.9604644775390625e-08, float((_17408.x ^ _17408.y) >> 8u) * 5.9604644775390625e-08, _17300), mix(float((_17460.x ^ _17460.y) >> 8u) * 5.9604644775390625e-08, float((_17512.x ^ _17512.y) >> 8u) * 5.9604644775390625e-08, _17300), _17273.y) - 0.5))));
                    float _11932 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15736.x ^ _15736.y) >> 8u) * 5.9604644775390625e-08, float((_15788.x ^ _15788.y) >> 8u) * 5.9604644775390625e-08, _15680), mix(float((_15840.x ^ _15840.y) >> 8u) * 5.9604644775390625e-08, float((_15892.x ^ _15892.y) >> 8u) * 5.9604644775390625e-08, _15680), _15653.y)) + (0.4000000059604644775390625 * mix(mix(float((_16006.x ^ _16006.y) >> 8u) * 5.9604644775390625e-08, float((_16058.x ^ _16058.y) >> 8u) * 5.9604644775390625e-08, _15950), mix(float((_16110.x ^ _16110.y) >> 8u) * 5.9604644775390625e-08, float((_16162.x ^ _16162.y) >> 8u) * 5.9604644775390625e-08, _15950), _15923.y)));
                    float3 _11945 = mix(mix(mix(_11634, _11634 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11476 * 0.89999997615814208984375)), _13089 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11685)), ((_11922 * (1.0 - _11927)) * (0.800000011920928955078125 + _11932)) / fast::max(_1078._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11726));
                    float4 _11238 = float4(_11945, fast::max(fast::max(fast::max(_11452 * 0.949999988079071044921875, _11476 * 0.550000011920928955078125) * (((step(0.0, _11648) * step(_11648, 1.0)) * step(0.0, _11655)) * step(_11655, 1.0)), _11685 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11726))) * select(_4828._m8, _1078._m0, bool4((_1078._m31 & 8) != 0));
                    float4 _36186;
                    if (_11209)
                    {
                        float4 _33022 = _11238;
                        _33022.w = _11238.w * (1.0 - smoothstep(_1078._m24, _1078._m25, _5085));
                        _36186 = _33022;
                    }
                    else
                    {
                        _36186 = _11238;
                    }
                    if ((isunordered(_36186.w, 0.0040000001899898052215576171875) || _36186.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11286 = mix(powr(fast::max((powr(fast::max(_36186.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5146, float3(_1078._m19))) + (_36105 * _1078._m19), float3(0.0)), float3(0.4545454680919647216796875)), _377._m6.xyz, _5199);
                    float3 _36240;
                    if (_5213)
                    {
                        float3 _17545 = fast::normalize(_4828._m0 + _10703);
                        float4 _17579 = _949.sample(_949Smplr, float3(-_17545.x, _17545.yz));
                        float _17602 = fast::max(dot(_17545, _377._m31.xyz), 0.0);
                        float _17606 = 1.0 - abs(_17545.z);
                        float _36239;
                        do
                        {
                            if (_377._m7.z <= 0.0)
                            {
                                _36239 = 0.0;
                                break;
                            }
                            float3 _17661 = fast::normalize(_17545);
                            float _17663 = _17661.z;
                            float _36238;
                            if (_17663 > 0.0)
                            {
                                _36238 = fast::clamp((fast::max(_377._m35 - _10656, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10656, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_17663 * _377._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _36238 = 1.0;
                            }
                            _36239 = (_10629 * (1.0 - smoothstep(0.0, _377._m7.z, _17663))) * mix(_36238, 1.0, _377._m36);
                            break;
                        } while(false);
                        _36240 = mix(_11286, mix((_17579.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_17602 * _17602) * _17602) * _17602) * _17606) * _17606) + (0.5 * powr(_17602, 64.0)))), _377._m6.xyz, float3(fast::max(_36239, _377._m6.w * _377._m30.w))), float3(_36169));
                    }
                    else
                    {
                        _36240 = _11286;
                    }
                    float4 _11298 = out.m_4860;
                    float3 _11304 = mix(_11298.xyz, _36240, float3(_36186.w));
                    out.m_4860.x = _11304.x;
                    out.m_4860.y = _11304.y;
                    out.m_4860.z = _11304.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5247 = (_1078._m14 & 6291456) != 0;
            bool _5253;
            if (_5247)
            {
                _5253 = _3995._m2 >= 0;
            }
            else
            {
                _5253 = _5247;
            }
            bool _5261;
            if (_5253)
            {
                _5261 = _3995._m3 != 0;
            }
            else
            {
                _5261 = _5253;
            }
            float2 _34910;
            if (_5253)
            {
                _34910 = gl_FragCoord.xy / float2(_377._m0.zw);
            }
            else
            {
                _34910 = _34907;
            }
            float2 _34917;
            if (_5261)
            {
                float2 _33034 = _34910;
                _33034.x = 1.0 - _34910.x;
                _34917 = _33034;
            }
            else
            {
                _34917 = _34910;
            }
            bool _5293;
            if (_5253)
            {
                _5293 = (_1078._m14 & 16384) == 16384;
            }
            else
            {
                _5293 = _5253;
            }
            float2 _34918;
            if (_5293)
            {
                float3 _5299 = fast::normalize(_4828._m3);
                float3 _17748 = float3(_34907, 1.0);
                float4 _17749 = _1054.sample(_1054Smplr, _17748.xy, uint(rint(_17748.z)));
                float2 _5331 = (fast::normalize(float3x3(_4828._m4, _4828._m5, _5299) * (((_17749.xyz * 2.0) - float3(1.0)) * float3(_1078._m9, _1078._m9, 1.0))) - _5299).xy * _1078._m23;
                float _5334 = -_5331.y;
                float2 _33037 = _5331;
                _33037.y = _5334;
                float2 _34914;
                if (_5261)
                {
                    _34914 = float2(-_5331.x, _5334);
                }
                else
                {
                    _34914 = _33037;
                }
                _34918 = _34917 + _34914;
            }
            else
            {
                _34918 = _34917;
            }
            float4 _34929;
            if (_5253)
            {
                float3 _5356 = float3(_34918, float(_3995._m2));
                _34929 = float4(_5062.sample(_5062Smplr, _5356.xy, uint(rint(_5356.z))).xyz, 1.0);
            }
            else
            {
                float4 _34930;
                if ((_1078._m14 & 33554432) == 33554432)
                {
                    float3 _17819 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
                    float3 _17820 = -_17819;
                    float3 _17775 = fast::normalize(_4828._m0 + _17819);
                    float3 _17780 = faceforward(fast::normalize(_4828._m1), _17775, _4828._m1);
                    float _17785 = fast::clamp(1.0 + dot(_17780, _17775), 0.0, 1.0);
                    float3 _17788 = reflect(_17775, _17780);
                    float4 _17836 = _949.sample(_949Smplr, float3(-_17788.x, _17788.yz));
                    float _17859 = fast::max(dot(_17788, _377._m31.xyz), 0.0);
                    float _17863 = 1.0 - abs(_17788.z);
                    float _34928;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _34928 = 0.0;
                            break;
                        }
                        float3 _17918 = fast::normalize(_17788);
                        float _17920 = _17918.z;
                        float _34927;
                        if (_17920 > 0.0)
                        {
                            float _17924 = _17820.z;
                            _34927 = fast::clamp((fast::max(_377._m35 - _17924, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_17924, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_17920 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34927 = 1.0;
                        }
                        _34928 = ((_377._m6.w * _377._m34) * (1.0 - smoothstep(0.0, _377._m7.z, _17920))) * mix(_34927, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _17847 = mix((_17836.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_17859 * _17859) * _17859) * _17859) * _17863) * _17863) + (0.5 * powr(_17859, 64.0)))), _377._m6.xyz, float3(fast::max(_34928, _377._m6.w * _377._m30.w)));
                    _34930 = float4(_17847, mix(0.07999999821186065673828125, 1.0, (((_17785 * _17785) * _17785) * _17785) * _17785));
                }
                else
                {
                    float4 _34931;
                    if ((_1078._m14 & 67108864) == 67108864)
                    {
                        bool _5390 = (_1078._m14 & 16777216) == 16777216;
                        bool _5398;
                        if (_5390)
                        {
                            _5398 = _5085 >= _1078._m25;
                        }
                        else
                        {
                            _5398 = _5390;
                        }
                        if (_5398)
                        {
                            out.m_4860 = float4(0.0);
                            break;
                        }
                        float2 _18097 = float2(_4828._m0.x - _1078._m28, _1078._m29 - _4828._m0.y) * _1078._m30;
                        float2 _18101 = fast::clamp(_18097, float2(0.0), float2(1.0));
                        float4 _18104 = _1237.sample(_1237Smplr, _18101);
                        float2 _18106 = _4828._m0.xy * 1.7000000476837158203125;
                        float2 _18655 = fract(_18106);
                        int2 _18658 = int2(floor(_18106));
                        float2 _18666 = (_18655 * _18655) * (float2(3.0) - (_18655 * 2.0));
                        uint2 _18711 = (uint2(_18658) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18713 = _18711.y;
                        uint _18717 = _18711.x + (_18713 * 1664525u);
                        uint2 _37276 = uint2(_18717, _18713 + (_18717 * 1664525u));
                        uint2 _18730 = _37276 ^ (_37276 >> uint2(16u));
                        uint _18732 = _18730.y;
                        uint _18736 = _18730.x + (_18732 * 1664525u);
                        uint2 _37277 = uint2(_18736, _18732 + (_18736 * 1664525u));
                        uint2 _18749 = _37277 ^ (_37277 >> uint2(16u));
                        uint2 _18763 = (uint2(_18658 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18765 = _18763.y;
                        uint _18769 = _18763.x + (_18765 * 1664525u);
                        uint2 _37278 = uint2(_18769, _18765 + (_18769 * 1664525u));
                        uint2 _18782 = _37278 ^ (_37278 >> uint2(16u));
                        uint _18784 = _18782.y;
                        uint _18788 = _18782.x + (_18784 * 1664525u);
                        uint2 _37279 = uint2(_18788, _18784 + (_18788 * 1664525u));
                        uint2 _18801 = _37279 ^ (_37279 >> uint2(16u));
                        uint2 _18815 = (uint2(_18658 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18817 = _18815.y;
                        uint _18821 = _18815.x + (_18817 * 1664525u);
                        uint2 _37280 = uint2(_18821, _18817 + (_18821 * 1664525u));
                        uint2 _18834 = _37280 ^ (_37280 >> uint2(16u));
                        uint _18836 = _18834.y;
                        uint _18840 = _18834.x + (_18836 * 1664525u);
                        uint2 _37281 = uint2(_18840, _18836 + (_18840 * 1664525u));
                        uint2 _18853 = _37281 ^ (_37281 >> uint2(16u));
                        uint2 _18867 = (uint2(_18658 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18869 = _18867.y;
                        uint _18873 = _18867.x + (_18869 * 1664525u);
                        uint2 _37282 = uint2(_18873, _18869 + (_18873 * 1664525u));
                        uint2 _18886 = _37282 ^ (_37282 >> uint2(16u));
                        uint _18888 = _18886.y;
                        uint _18892 = _18886.x + (_18888 * 1664525u);
                        uint2 _37283 = uint2(_18892, _18888 + (_18892 * 1664525u));
                        uint2 _18905 = _37283 ^ (_37283 >> uint2(16u));
                        float _18693 = _18666.x;
                        float2 _18113 = (_4828._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _18925 = fract(_18113);
                        int2 _18928 = int2(floor(_18113));
                        float2 _18936 = (_18925 * _18925) * (float2(3.0) - (_18925 * 2.0));
                        uint2 _18981 = (uint2(_18928) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18983 = _18981.y;
                        uint _18987 = _18981.x + (_18983 * 1664525u);
                        uint2 _37284 = uint2(_18987, _18983 + (_18987 * 1664525u));
                        uint2 _19000 = _37284 ^ (_37284 >> uint2(16u));
                        uint _19002 = _19000.y;
                        uint _19006 = _19000.x + (_19002 * 1664525u);
                        uint2 _37285 = uint2(_19006, _19002 + (_19006 * 1664525u));
                        uint2 _19019 = _37285 ^ (_37285 >> uint2(16u));
                        uint2 _19033 = (uint2(_18928 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19035 = _19033.y;
                        uint _19039 = _19033.x + (_19035 * 1664525u);
                        uint2 _37286 = uint2(_19039, _19035 + (_19039 * 1664525u));
                        uint2 _19052 = _37286 ^ (_37286 >> uint2(16u));
                        uint _19054 = _19052.y;
                        uint _19058 = _19052.x + (_19054 * 1664525u);
                        uint2 _37287 = uint2(_19058, _19054 + (_19058 * 1664525u));
                        uint2 _19071 = _37287 ^ (_37287 >> uint2(16u));
                        uint2 _19085 = (uint2(_18928 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19087 = _19085.y;
                        uint _19091 = _19085.x + (_19087 * 1664525u);
                        uint2 _37288 = uint2(_19091, _19087 + (_19091 * 1664525u));
                        uint2 _19104 = _37288 ^ (_37288 >> uint2(16u));
                        uint _19106 = _19104.y;
                        uint _19110 = _19104.x + (_19106 * 1664525u);
                        uint2 _37289 = uint2(_19110, _19106 + (_19110 * 1664525u));
                        uint2 _19123 = _37289 ^ (_37289 >> uint2(16u));
                        uint2 _19137 = (uint2(_18928 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19139 = _19137.y;
                        uint _19143 = _19137.x + (_19139 * 1664525u);
                        uint2 _37290 = uint2(_19143, _19139 + (_19143 * 1664525u));
                        uint2 _19156 = _37290 ^ (_37290 >> uint2(16u));
                        uint _19158 = _19156.y;
                        uint _19162 = _19156.x + (_19158 * 1664525u);
                        uint2 _37291 = uint2(_19162, _19158 + (_19162 * 1664525u));
                        uint2 _19175 = _37291 ^ (_37291 >> uint2(16u));
                        float _18963 = _18936.x;
                        float _18122 = ((_18104.z * 255.0) - 128.0) * 0.25;
                        float _18125 = _18122 + (((mix(mix(float((_18749.x ^ _18749.y) >> 8u) * 5.9604644775390625e-08, float((_18801.x ^ _18801.y) >> 8u) * 5.9604644775390625e-08, _18693), mix(float((_18853.x ^ _18853.y) >> 8u) * 5.9604644775390625e-08, float((_18905.x ^ _18905.y) >> 8u) * 5.9604644775390625e-08, _18693), _18666.y) - 0.5) * 0.5) + ((mix(mix(float((_19019.x ^ _19019.y) >> 8u) * 5.9604644775390625e-08, float((_19071.x ^ _19071.y) >> 8u) * 5.9604644775390625e-08, _18963), mix(float((_19123.x ^ _19123.y) >> 8u) * 5.9604644775390625e-08, float((_19175.x ^ _19175.y) >> 8u) * 5.9604644775390625e-08, _18963), _18936.y) - 0.5) * 0.89999997615814208984375));
                        float _18128 = fast::max(fwidth(_18125), 0.0199999995529651641845703125);
                        float _18132 = _18104.x * 15.9375;
                        float _18137 = smoothstep(-_18128, _18128, _18125);
                        float2 _18141 = (_4828._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _19195 = fract(_18141);
                        int2 _19198 = int2(floor(_18141));
                        float2 _19206 = (_19195 * _19195) * (float2(3.0) - (_19195 * 2.0));
                        uint2 _19251 = (uint2(_19198) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19253 = _19251.y;
                        uint _19257 = _19251.x + (_19253 * 1664525u);
                        uint2 _37294 = uint2(_19257, _19253 + (_19257 * 1664525u));
                        uint2 _19270 = _37294 ^ (_37294 >> uint2(16u));
                        uint _19272 = _19270.y;
                        uint _19276 = _19270.x + (_19272 * 1664525u);
                        uint2 _37295 = uint2(_19276, _19272 + (_19276 * 1664525u));
                        uint2 _19289 = _37295 ^ (_37295 >> uint2(16u));
                        uint2 _19303 = (uint2(_19198 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19305 = _19303.y;
                        uint _19309 = _19303.x + (_19305 * 1664525u);
                        uint2 _37296 = uint2(_19309, _19305 + (_19309 * 1664525u));
                        uint2 _19322 = _37296 ^ (_37296 >> uint2(16u));
                        uint _19324 = _19322.y;
                        uint _19328 = _19322.x + (_19324 * 1664525u);
                        uint2 _37297 = uint2(_19328, _19324 + (_19328 * 1664525u));
                        uint2 _19341 = _37297 ^ (_37297 >> uint2(16u));
                        uint2 _19355 = (uint2(_19198 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19357 = _19355.y;
                        uint _19361 = _19355.x + (_19357 * 1664525u);
                        uint2 _37298 = uint2(_19361, _19357 + (_19361 * 1664525u));
                        uint2 _19374 = _37298 ^ (_37298 >> uint2(16u));
                        uint _19376 = _19374.y;
                        uint _19380 = _19374.x + (_19376 * 1664525u);
                        uint2 _37299 = uint2(_19380, _19376 + (_19380 * 1664525u));
                        uint2 _19393 = _37299 ^ (_37299 >> uint2(16u));
                        uint2 _19407 = (uint2(_19198 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19409 = _19407.y;
                        uint _19413 = _19407.x + (_19409 * 1664525u);
                        uint2 _37300 = uint2(_19413, _19409 + (_19413 * 1664525u));
                        uint2 _19426 = _37300 ^ (_37300 >> uint2(16u));
                        uint _19428 = _19426.y;
                        uint _19432 = _19426.x + (_19428 * 1664525u);
                        uint2 _37301 = uint2(_19432, _19428 + (_19432 * 1664525u));
                        uint2 _19445 = _37301 ^ (_37301 >> uint2(16u));
                        float _19233 = _19206.x;
                        float _19242 = mix(mix(float((_19289.x ^ _19289.y) >> 8u) * 5.9604644775390625e-08, float((_19341.x ^ _19341.y) >> 8u) * 5.9604644775390625e-08, _19233), mix(float((_19393.x ^ _19393.y) >> 8u) * 5.9604644775390625e-08, float((_19445.x ^ _19445.y) >> 8u) * 5.9604644775390625e-08, _19233), _19206.y);
                        float2 _18157 = (_4828._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _19465 = fract(_18157);
                        int2 _19468 = int2(floor(_18157));
                        float2 _19476 = (_19465 * _19465) * (float2(3.0) - (_19465 * 2.0));
                        uint2 _19521 = (uint2(_19468) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19523 = _19521.y;
                        uint _19527 = _19521.x + (_19523 * 1664525u);
                        uint2 _37302 = uint2(_19527, _19523 + (_19527 * 1664525u));
                        uint2 _19540 = _37302 ^ (_37302 >> uint2(16u));
                        uint _19542 = _19540.y;
                        uint _19546 = _19540.x + (_19542 * 1664525u);
                        uint2 _37303 = uint2(_19546, _19542 + (_19546 * 1664525u));
                        uint2 _19559 = _37303 ^ (_37303 >> uint2(16u));
                        uint2 _19573 = (uint2(_19468 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19575 = _19573.y;
                        uint _19579 = _19573.x + (_19575 * 1664525u);
                        uint2 _37304 = uint2(_19579, _19575 + (_19579 * 1664525u));
                        uint2 _19592 = _37304 ^ (_37304 >> uint2(16u));
                        uint _19594 = _19592.y;
                        uint _19598 = _19592.x + (_19594 * 1664525u);
                        uint2 _37305 = uint2(_19598, _19594 + (_19598 * 1664525u));
                        uint2 _19611 = _37305 ^ (_37305 >> uint2(16u));
                        uint2 _19625 = (uint2(_19468 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19627 = _19625.y;
                        uint _19631 = _19625.x + (_19627 * 1664525u);
                        uint2 _37306 = uint2(_19631, _19627 + (_19631 * 1664525u));
                        uint2 _19644 = _37306 ^ (_37306 >> uint2(16u));
                        uint _19646 = _19644.y;
                        uint _19650 = _19644.x + (_19646 * 1664525u);
                        uint2 _37307 = uint2(_19650, _19646 + (_19650 * 1664525u));
                        uint2 _19663 = _37307 ^ (_37307 >> uint2(16u));
                        uint2 _19677 = (uint2(_19468 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19679 = _19677.y;
                        uint _19683 = _19677.x + (_19679 * 1664525u);
                        uint2 _37308 = uint2(_19683, _19679 + (_19683 * 1664525u));
                        uint2 _19696 = _37308 ^ (_37308 >> uint2(16u));
                        uint _19698 = _19696.y;
                        uint _19702 = _19696.x + (_19698 * 1664525u);
                        uint2 _37309 = uint2(_19702, _19698 + (_19702 * 1664525u));
                        uint2 _19715 = _37309 ^ (_37309 >> uint2(16u));
                        float _19503 = _19476.x;
                        float _18161 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _19242), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _19242), _18125) * (1.0 - _18137)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_19559.x ^ _19559.y) >> 8u) * 5.9604644775390625e-08, float((_19611.x ^ _19611.y) >> 8u) * 5.9604644775390625e-08, _19503), mix(float((_19663.x ^ _19663.y) >> 8u) * 5.9604644775390625e-08, float((_19715.x ^ _19715.y) >> 8u) * 5.9604644775390625e-08, _19503), _19476.y)));
                        float2 _18163 = _4828._m0.xy * 0.23299999535083770751953125;
                        float2 _19730 = dfdx(_18163);
                        float2 _19732 = dfdy(_18163);
                        float _19737 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _19751 = (0.5 * exp2(log2(fast::max(fast::max(length(_19730), length(_19732)) * _19737, 1.0)))) / _19737;
                        float2 _19759 = fast::clamp(fract(_18163), float2(_19751), float2(1.0 - _19751));
                        float3 _19774 = _1233.sample(_1233Smplr, float2(_19759.x, _19759.y * 0.5), gradient2d(_19730 * float2(1.0, 0.5), _19732 * float2(1.0, 0.5))).xyz;
                        float2 _18173 = (float2(_4828._m0.y, -_4828._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19784 = dfdx(_18173);
                        float2 _19786 = dfdy(_18173);
                        float _19791 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _19805 = (0.5 * exp2(log2(fast::max(fast::max(length(_19784), length(_19786)) * _19791, 1.0)))) / _19791;
                        float2 _19813 = fast::clamp(fract(_18173), float2(_19805), float2(1.0 - _19805));
                        float2 _18187 = float2(1.0) / float2(int2(_1237.get_width(), _1237.get_height()));
                        float2 _18192 = float2(_18187.x, 0.0);
                        float2 _18209 = float2(0.0, _18187.y);
                        float _18227 = floor((_18104.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _18248 = (_4828._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19843 = fract(_18248);
                        int2 _19846 = int2(floor(_18248));
                        float2 _19854 = (_19843 * _19843) * (float2(3.0) - (_19843 * 2.0));
                        uint2 _19899 = (uint2(_19846) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19901 = _19899.y;
                        uint _19905 = _19899.x + (_19901 * 1664525u);
                        uint2 _37310 = uint2(_19905, _19901 + (_19905 * 1664525u));
                        uint2 _19918 = _37310 ^ (_37310 >> uint2(16u));
                        uint _19920 = _19918.y;
                        uint _19924 = _19918.x + (_19920 * 1664525u);
                        uint2 _37311 = uint2(_19924, _19920 + (_19924 * 1664525u));
                        uint2 _19937 = _37311 ^ (_37311 >> uint2(16u));
                        uint2 _19951 = (uint2(_19846 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19953 = _19951.y;
                        uint _19957 = _19951.x + (_19953 * 1664525u);
                        uint2 _37312 = uint2(_19957, _19953 + (_19957 * 1664525u));
                        uint2 _19970 = _37312 ^ (_37312 >> uint2(16u));
                        uint _19972 = _19970.y;
                        uint _19976 = _19970.x + (_19972 * 1664525u);
                        uint2 _37313 = uint2(_19976, _19972 + (_19976 * 1664525u));
                        uint2 _19989 = _37313 ^ (_37313 >> uint2(16u));
                        uint2 _20003 = (uint2(_19846 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20005 = _20003.y;
                        uint _20009 = _20003.x + (_20005 * 1664525u);
                        uint2 _37314 = uint2(_20009, _20005 + (_20009 * 1664525u));
                        uint2 _20022 = _37314 ^ (_37314 >> uint2(16u));
                        uint _20024 = _20022.y;
                        uint _20028 = _20022.x + (_20024 * 1664525u);
                        uint2 _37315 = uint2(_20028, _20024 + (_20028 * 1664525u));
                        uint2 _20041 = _37315 ^ (_37315 >> uint2(16u));
                        uint2 _20055 = (uint2(_19846 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20057 = _20055.y;
                        uint _20061 = _20055.x + (_20057 * 1664525u);
                        uint2 _37316 = uint2(_20061, _20057 + (_20061 * 1664525u));
                        uint2 _20074 = _37316 ^ (_37316 >> uint2(16u));
                        uint _20076 = _20074.y;
                        uint _20080 = _20074.x + (_20076 * 1664525u);
                        uint2 _37317 = uint2(_20080, _20076 + (_20080 * 1664525u));
                        uint2 _20093 = _37317 ^ (_37317 >> uint2(16u));
                        float _19881 = _19854.x;
                        float _18252 = ((_18132 - _18122) * ((dot(float2(_1237.sample(_1237Smplr, (_18101 + _18192)).z - _1237.sample(_1237Smplr, (_18101 - _18192)).z, _1237.sample(_1237Smplr, (_18101 - _18209)).z - _1237.sample(_1237Smplr, (_18101 + _18209)).z), float2(-sin(_18227), cos(_18227))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_19937.x ^ _19937.y) >> 8u) * 5.9604644775390625e-08, float((_19989.x ^ _19989.y) >> 8u) * 5.9604644775390625e-08, _19881), mix(float((_20041.x ^ _20041.y) >> 8u) * 5.9604644775390625e-08, float((_20093.x ^ _20093.y) >> 8u) * 5.9604644775390625e-08, _19881), _19854.y) - 0.5));
                        float _18255 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _18132);
                        float2 _18269 = (_4828._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _20113 = fract(_18269);
                        int2 _20116 = int2(floor(_18269));
                        float2 _20124 = (_20113 * _20113) * (float2(3.0) - (_20113 * 2.0));
                        uint2 _20169 = (uint2(_20116) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20171 = _20169.y;
                        uint _20175 = _20169.x + (_20171 * 1664525u);
                        uint2 _37318 = uint2(_20175, _20171 + (_20175 * 1664525u));
                        uint2 _20188 = _37318 ^ (_37318 >> uint2(16u));
                        uint _20190 = _20188.y;
                        uint _20194 = _20188.x + (_20190 * 1664525u);
                        uint2 _37319 = uint2(_20194, _20190 + (_20194 * 1664525u));
                        uint2 _20207 = _37319 ^ (_37319 >> uint2(16u));
                        uint2 _20221 = (uint2(_20116 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20223 = _20221.y;
                        uint _20227 = _20221.x + (_20223 * 1664525u);
                        uint2 _37320 = uint2(_20227, _20223 + (_20227 * 1664525u));
                        uint2 _20240 = _37320 ^ (_37320 >> uint2(16u));
                        uint _20242 = _20240.y;
                        uint _20246 = _20240.x + (_20242 * 1664525u);
                        uint2 _37321 = uint2(_20246, _20242 + (_20246 * 1664525u));
                        uint2 _20259 = _37321 ^ (_37321 >> uint2(16u));
                        uint2 _20273 = (uint2(_20116 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20275 = _20273.y;
                        uint _20279 = _20273.x + (_20275 * 1664525u);
                        uint2 _37322 = uint2(_20279, _20275 + (_20279 * 1664525u));
                        uint2 _20292 = _37322 ^ (_37322 >> uint2(16u));
                        uint _20294 = _20292.y;
                        uint _20298 = _20292.x + (_20294 * 1664525u);
                        uint2 _37323 = uint2(_20298, _20294 + (_20298 * 1664525u));
                        uint2 _20311 = _37323 ^ (_37323 >> uint2(16u));
                        uint2 _20325 = (uint2(_20116 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20327 = _20325.y;
                        uint _20331 = _20325.x + (_20327 * 1664525u);
                        uint2 _37324 = uint2(_20331, _20327 + (_20331 * 1664525u));
                        uint2 _20344 = _37324 ^ (_37324 >> uint2(16u));
                        uint _20346 = _20344.y;
                        uint _20350 = _20344.x + (_20346 * 1664525u);
                        uint2 _37325 = uint2(_20350, _20346 + (_20350 * 1664525u));
                        uint2 _20363 = _37325 ^ (_37325 >> uint2(16u));
                        float _20151 = _20124.x;
                        float2 _18284 = (_4828._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _20383 = fract(_18284);
                        int2 _20386 = int2(floor(_18284));
                        float2 _20394 = (_20383 * _20383) * (float2(3.0) - (_20383 * 2.0));
                        uint2 _20439 = (uint2(_20386) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20441 = _20439.y;
                        uint _20445 = _20439.x + (_20441 * 1664525u);
                        uint2 _37326 = uint2(_20445, _20441 + (_20445 * 1664525u));
                        uint2 _20458 = _37326 ^ (_37326 >> uint2(16u));
                        uint _20460 = _20458.y;
                        uint _20464 = _20458.x + (_20460 * 1664525u);
                        uint2 _37327 = uint2(_20464, _20460 + (_20464 * 1664525u));
                        uint2 _20477 = _37327 ^ (_37327 >> uint2(16u));
                        uint2 _20491 = (uint2(_20386 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20493 = _20491.y;
                        uint _20497 = _20491.x + (_20493 * 1664525u);
                        uint2 _37328 = uint2(_20497, _20493 + (_20497 * 1664525u));
                        uint2 _20510 = _37328 ^ (_37328 >> uint2(16u));
                        uint _20512 = _20510.y;
                        uint _20516 = _20510.x + (_20512 * 1664525u);
                        uint2 _37329 = uint2(_20516, _20512 + (_20516 * 1664525u));
                        uint2 _20529 = _37329 ^ (_37329 >> uint2(16u));
                        uint2 _20543 = (uint2(_20386 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20545 = _20543.y;
                        uint _20549 = _20543.x + (_20545 * 1664525u);
                        uint2 _37330 = uint2(_20549, _20545 + (_20549 * 1664525u));
                        uint2 _20562 = _37330 ^ (_37330 >> uint2(16u));
                        uint _20564 = _20562.y;
                        uint _20568 = _20562.x + (_20564 * 1664525u);
                        uint2 _37331 = uint2(_20568, _20564 + (_20568 * 1664525u));
                        uint2 _20581 = _37331 ^ (_37331 >> uint2(16u));
                        uint2 _20595 = (uint2(_20386 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20597 = _20595.y;
                        uint _20601 = _20595.x + (_20597 * 1664525u);
                        uint2 _37332 = uint2(_20601, _20597 + (_20601 * 1664525u));
                        uint2 _20614 = _37332 ^ (_37332 >> uint2(16u));
                        uint _20616 = _20614.y;
                        uint _20620 = _20614.x + (_20616 * 1664525u);
                        uint2 _37333 = uint2(_20620, _20616 + (_20620 * 1664525u));
                        uint2 _20633 = _37333 ^ (_37333 >> uint2(16u));
                        float _20421 = _20394.x;
                        float2 _18290 = (_4828._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20653 = fract(_18290);
                        int2 _20656 = int2(floor(_18290));
                        float2 _20664 = (_20653 * _20653) * (float2(3.0) - (_20653 * 2.0));
                        uint2 _20709 = (uint2(_20656) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20711 = _20709.y;
                        uint _20715 = _20709.x + (_20711 * 1664525u);
                        uint2 _37334 = uint2(_20715, _20711 + (_20715 * 1664525u));
                        uint2 _20728 = _37334 ^ (_37334 >> uint2(16u));
                        uint _20730 = _20728.y;
                        uint _20734 = _20728.x + (_20730 * 1664525u);
                        uint2 _37335 = uint2(_20734, _20730 + (_20734 * 1664525u));
                        uint2 _20747 = _37335 ^ (_37335 >> uint2(16u));
                        uint2 _20761 = (uint2(_20656 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20763 = _20761.y;
                        uint _20767 = _20761.x + (_20763 * 1664525u);
                        uint2 _37336 = uint2(_20767, _20763 + (_20767 * 1664525u));
                        uint2 _20780 = _37336 ^ (_37336 >> uint2(16u));
                        uint _20782 = _20780.y;
                        uint _20786 = _20780.x + (_20782 * 1664525u);
                        uint2 _37337 = uint2(_20786, _20782 + (_20786 * 1664525u));
                        uint2 _20799 = _37337 ^ (_37337 >> uint2(16u));
                        uint2 _20813 = (uint2(_20656 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20815 = _20813.y;
                        uint _20819 = _20813.x + (_20815 * 1664525u);
                        uint2 _37338 = uint2(_20819, _20815 + (_20819 * 1664525u));
                        uint2 _20832 = _37338 ^ (_37338 >> uint2(16u));
                        uint _20834 = _20832.y;
                        uint _20838 = _20832.x + (_20834 * 1664525u);
                        uint2 _37339 = uint2(_20838, _20834 + (_20838 * 1664525u));
                        uint2 _20851 = _37339 ^ (_37339 >> uint2(16u));
                        uint2 _20865 = (uint2(_20656 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20867 = _20865.y;
                        uint _20871 = _20865.x + (_20867 * 1664525u);
                        uint2 _37340 = uint2(_20871, _20867 + (_20871 * 1664525u));
                        uint2 _20884 = _37340 ^ (_37340 >> uint2(16u));
                        uint _20886 = _20884.y;
                        uint _20890 = _20884.x + (_20886 * 1664525u);
                        uint2 _37341 = uint2(_20890, _20886 + (_20890 * 1664525u));
                        uint2 _20903 = _37341 ^ (_37341 >> uint2(16u));
                        float _20691 = _20664.x;
                        float _18307 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_18252))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _18132))) * _18255) * _18137) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_20477.x ^ _20477.y) >> 8u) * 5.9604644775390625e-08, float((_20529.x ^ _20529.y) >> 8u) * 5.9604644775390625e-08, _20421), mix(float((_20581.x ^ _20581.y) >> 8u) * 5.9604644775390625e-08, float((_20633.x ^ _20633.y) >> 8u) * 5.9604644775390625e-08, _20421), _20394.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20747.x ^ _20747.y) >> 8u) * 5.9604644775390625e-08, float((_20799.x ^ _20799.y) >> 8u) * 5.9604644775390625e-08, _20691), mix(float((_20851.x ^ _20851.y) >> 8u) * 5.9604644775390625e-08, float((_20903.x ^ _20903.y) >> 8u) * 5.9604644775390625e-08, _20691), _20664.y)));
                        float3 _18312 = (_19774 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1233.sample(_1233Smplr, float2(_19813.x, _19813.y * 0.5), gradient2d(_19784 * float2(1.0, 0.5), _19786 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18252 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18252 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_20207.x ^ _20207.y) >> 8u) * 5.9604644775390625e-08, float((_20259.x ^ _20259.y) >> 8u) * 5.9604644775390625e-08, _20151), mix(float((_20311.x ^ _20311.y) >> 8u) * 5.9604644775390625e-08, float((_20363.x ^ _20363.y) >> 8u) * 5.9604644775390625e-08, _20151), _20124.y))) * _18255) * _18137)));
                        float3 _18319 = mix(_18312, _18312 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _18307));
                        float _18333 = _18097.x;
                        float _18340 = _18097.y;
                        float _18352 = _18104.w * 63.75;
                        float2 _18356 = (_4828._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _20923 = fract(_18356);
                        int2 _20926 = int2(floor(_18356));
                        float2 _20934 = (_20923 * _20923) * (float2(3.0) - (_20923 * 2.0));
                        uint2 _20979 = (uint2(_20926) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20981 = _20979.y;
                        uint _20985 = _20979.x + (_20981 * 1664525u);
                        uint2 _37343 = uint2(_20985, _20981 + (_20985 * 1664525u));
                        uint2 _20998 = _37343 ^ (_37343 >> uint2(16u));
                        uint _21000 = _20998.y;
                        uint _21004 = _20998.x + (_21000 * 1664525u);
                        uint2 _37344 = uint2(_21004, _21000 + (_21004 * 1664525u));
                        uint2 _21017 = _37344 ^ (_37344 >> uint2(16u));
                        uint2 _21031 = (uint2(_20926 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21033 = _21031.y;
                        uint _21037 = _21031.x + (_21033 * 1664525u);
                        uint2 _37345 = uint2(_21037, _21033 + (_21037 * 1664525u));
                        uint2 _21050 = _37345 ^ (_37345 >> uint2(16u));
                        uint _21052 = _21050.y;
                        uint _21056 = _21050.x + (_21052 * 1664525u);
                        uint2 _37346 = uint2(_21056, _21052 + (_21056 * 1664525u));
                        uint2 _21069 = _37346 ^ (_37346 >> uint2(16u));
                        uint2 _21083 = (uint2(_20926 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21085 = _21083.y;
                        uint _21089 = _21083.x + (_21085 * 1664525u);
                        uint2 _37347 = uint2(_21089, _21085 + (_21089 * 1664525u));
                        uint2 _21102 = _37347 ^ (_37347 >> uint2(16u));
                        uint _21104 = _21102.y;
                        uint _21108 = _21102.x + (_21104 * 1664525u);
                        uint2 _37348 = uint2(_21108, _21104 + (_21108 * 1664525u));
                        uint2 _21121 = _37348 ^ (_37348 >> uint2(16u));
                        uint2 _21135 = (uint2(_20926 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21137 = _21135.y;
                        uint _21141 = _21135.x + (_21137 * 1664525u);
                        uint2 _37349 = uint2(_21141, _21137 + (_21141 * 1664525u));
                        uint2 _21154 = _37349 ^ (_37349 >> uint2(16u));
                        uint _21156 = _21154.y;
                        uint _21160 = _21154.x + (_21156 * 1664525u);
                        uint2 _37350 = uint2(_21160, _21156 + (_21160 * 1664525u));
                        uint2 _21173 = _37350 ^ (_37350 >> uint2(16u));
                        float _20961 = _20934.x;
                        float _18359 = (mix(mix(float((_21017.x ^ _21017.y) >> 8u) * 5.9604644775390625e-08, float((_21069.x ^ _21069.y) >> 8u) * 5.9604644775390625e-08, _20961), mix(float((_21121.x ^ _21121.y) >> 8u) * 5.9604644775390625e-08, float((_21173.x ^ _21173.y) >> 8u) * 5.9604644775390625e-08, _20961), _20934.y) - 0.5) * 1.60000002384185791015625;
                        float _18370 = (1.0 - smoothstep(1.0 + _18359, 3.0 + _18359, _18352)) * (1.0 - step(60.0, _18352));
                        float3 _18382 = fast::normalize(_4828._m1);
                        float2 _18386 = (_4828._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _21193 = fract(_18386);
                        int2 _21196 = int2(floor(_18386));
                        float2 _21204 = (_21193 * _21193) * (float2(3.0) - (_21193 * 2.0));
                        uint2 _21249 = (uint2(_21196) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21251 = _21249.y;
                        uint _21255 = _21249.x + (_21251 * 1664525u);
                        uint2 _37351 = uint2(_21255, _21251 + (_21255 * 1664525u));
                        uint2 _21268 = _37351 ^ (_37351 >> uint2(16u));
                        uint _21270 = _21268.y;
                        uint _21274 = _21268.x + (_21270 * 1664525u);
                        uint2 _37352 = uint2(_21274, _21270 + (_21274 * 1664525u));
                        uint2 _21287 = _37352 ^ (_37352 >> uint2(16u));
                        uint2 _21301 = (uint2(_21196 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21303 = _21301.y;
                        uint _21307 = _21301.x + (_21303 * 1664525u);
                        uint2 _37353 = uint2(_21307, _21303 + (_21307 * 1664525u));
                        uint2 _21320 = _37353 ^ (_37353 >> uint2(16u));
                        uint _21322 = _21320.y;
                        uint _21326 = _21320.x + (_21322 * 1664525u);
                        uint2 _37354 = uint2(_21326, _21322 + (_21326 * 1664525u));
                        uint2 _21339 = _37354 ^ (_37354 >> uint2(16u));
                        uint2 _21353 = (uint2(_21196 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21355 = _21353.y;
                        uint _21359 = _21353.x + (_21355 * 1664525u);
                        uint2 _37355 = uint2(_21359, _21355 + (_21359 * 1664525u));
                        uint2 _21372 = _37355 ^ (_37355 >> uint2(16u));
                        uint _21374 = _21372.y;
                        uint _21378 = _21372.x + (_21374 * 1664525u);
                        uint2 _37356 = uint2(_21378, _21374 + (_21378 * 1664525u));
                        uint2 _21391 = _37356 ^ (_37356 >> uint2(16u));
                        uint2 _21405 = (uint2(_21196 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21407 = _21405.y;
                        uint _21411 = _21405.x + (_21407 * 1664525u);
                        uint2 _37357 = uint2(_21411, _21407 + (_21411 * 1664525u));
                        uint2 _21424 = _37357 ^ (_37357 >> uint2(16u));
                        uint _21426 = _21424.y;
                        uint _21430 = _21424.x + (_21426 * 1664525u);
                        uint2 _37358 = uint2(_21430, _21426 + (_21430 * 1664525u));
                        uint2 _21443 = _37358 ^ (_37358 >> uint2(16u));
                        float _21231 = _21204.x;
                        float2 _18393 = (_4828._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _21463 = fract(_18393);
                        int2 _21466 = int2(floor(_18393));
                        float2 _21474 = (_21463 * _21463) * (float2(3.0) - (_21463 * 2.0));
                        uint2 _21519 = (uint2(_21466) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21521 = _21519.y;
                        uint _21525 = _21519.x + (_21521 * 1664525u);
                        uint2 _37359 = uint2(_21525, _21521 + (_21525 * 1664525u));
                        uint2 _21538 = _37359 ^ (_37359 >> uint2(16u));
                        uint _21540 = _21538.y;
                        uint _21544 = _21538.x + (_21540 * 1664525u);
                        uint2 _37360 = uint2(_21544, _21540 + (_21544 * 1664525u));
                        uint2 _21557 = _37360 ^ (_37360 >> uint2(16u));
                        uint2 _21571 = (uint2(_21466 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21573 = _21571.y;
                        uint _21577 = _21571.x + (_21573 * 1664525u);
                        uint2 _37361 = uint2(_21577, _21573 + (_21577 * 1664525u));
                        uint2 _21590 = _37361 ^ (_37361 >> uint2(16u));
                        uint _21592 = _21590.y;
                        uint _21596 = _21590.x + (_21592 * 1664525u);
                        uint2 _37362 = uint2(_21596, _21592 + (_21596 * 1664525u));
                        uint2 _21609 = _37362 ^ (_37362 >> uint2(16u));
                        uint2 _21623 = (uint2(_21466 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21625 = _21623.y;
                        uint _21629 = _21623.x + (_21625 * 1664525u);
                        uint2 _37363 = uint2(_21629, _21625 + (_21629 * 1664525u));
                        uint2 _21642 = _37363 ^ (_37363 >> uint2(16u));
                        uint _21644 = _21642.y;
                        uint _21648 = _21642.x + (_21644 * 1664525u);
                        uint2 _37364 = uint2(_21648, _21644 + (_21648 * 1664525u));
                        uint2 _21661 = _37364 ^ (_37364 >> uint2(16u));
                        uint2 _21675 = (uint2(_21466 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21677 = _21675.y;
                        uint _21681 = _21675.x + (_21677 * 1664525u);
                        uint2 _37365 = uint2(_21681, _21677 + (_21681 * 1664525u));
                        uint2 _21694 = _37365 ^ (_37365 >> uint2(16u));
                        uint _21696 = _21694.y;
                        uint _21700 = _21694.x + (_21696 * 1664525u);
                        uint2 _37366 = uint2(_21700, _21696 + (_21700 * 1664525u));
                        uint2 _21713 = _37366 ^ (_37366 >> uint2(16u));
                        float _21501 = _21474.x;
                        float2 _18401 = (_4828._m0.xy * 9.0) + float2(71.0);
                        float2 _21733 = fract(_18401);
                        int2 _21736 = int2(floor(_18401));
                        float2 _21744 = (_21733 * _21733) * (float2(3.0) - (_21733 * 2.0));
                        uint2 _21789 = (uint2(_21736) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21791 = _21789.y;
                        uint _21795 = _21789.x + (_21791 * 1664525u);
                        uint2 _37367 = uint2(_21795, _21791 + (_21795 * 1664525u));
                        uint2 _21808 = _37367 ^ (_37367 >> uint2(16u));
                        uint _21810 = _21808.y;
                        uint _21814 = _21808.x + (_21810 * 1664525u);
                        uint2 _37368 = uint2(_21814, _21810 + (_21814 * 1664525u));
                        uint2 _21827 = _37368 ^ (_37368 >> uint2(16u));
                        uint2 _21841 = (uint2(_21736 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21843 = _21841.y;
                        uint _21847 = _21841.x + (_21843 * 1664525u);
                        uint2 _37369 = uint2(_21847, _21843 + (_21847 * 1664525u));
                        uint2 _21860 = _37369 ^ (_37369 >> uint2(16u));
                        uint _21862 = _21860.y;
                        uint _21866 = _21860.x + (_21862 * 1664525u);
                        uint2 _37370 = uint2(_21866, _21862 + (_21866 * 1664525u));
                        uint2 _21879 = _37370 ^ (_37370 >> uint2(16u));
                        uint2 _21893 = (uint2(_21736 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21895 = _21893.y;
                        uint _21899 = _21893.x + (_21895 * 1664525u);
                        uint2 _37371 = uint2(_21899, _21895 + (_21899 * 1664525u));
                        uint2 _21912 = _37371 ^ (_37371 >> uint2(16u));
                        uint _21914 = _21912.y;
                        uint _21918 = _21912.x + (_21914 * 1664525u);
                        uint2 _37372 = uint2(_21918, _21914 + (_21918 * 1664525u));
                        uint2 _21931 = _37372 ^ (_37372 >> uint2(16u));
                        uint2 _21945 = (uint2(_21736 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21947 = _21945.y;
                        uint _21951 = _21945.x + (_21947 * 1664525u);
                        uint2 _37373 = uint2(_21951, _21947 + (_21951 * 1664525u));
                        uint2 _21964 = _37373 ^ (_37373 >> uint2(16u));
                        uint _21966 = _21964.y;
                        uint _21970 = _21964.x + (_21966 * 1664525u);
                        uint2 _37374 = uint2(_21970, _21966 + (_21970 * 1664525u));
                        uint2 _21983 = _37374 ^ (_37374 >> uint2(16u));
                        float _21771 = _21744.x;
                        float _18405 = (((mix(mix(float((_21287.x ^ _21287.y) >> 8u) * 5.9604644775390625e-08, float((_21339.x ^ _21339.y) >> 8u) * 5.9604644775390625e-08, _21231), mix(float((_21391.x ^ _21391.y) >> 8u) * 5.9604644775390625e-08, float((_21443.x ^ _21443.y) >> 8u) * 5.9604644775390625e-08, _21231), _21204.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_21557.x ^ _21557.y) >> 8u) * 5.9604644775390625e-08, float((_21609.x ^ _21609.y) >> 8u) * 5.9604644775390625e-08, _21501), mix(float((_21661.x ^ _21661.y) >> 8u) * 5.9604644775390625e-08, float((_21713.x ^ _21713.y) >> 8u) * 5.9604644775390625e-08, _21501), _21474.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21827.x ^ _21827.y) >> 8u) * 5.9604644775390625e-08, float((_21879.x ^ _21879.y) >> 8u) * 5.9604644775390625e-08, _21771), mix(float((_21931.x ^ _21931.y) >> 8u) * 5.9604644775390625e-08, float((_21983.x ^ _21983.y) >> 8u) * 5.9604644775390625e-08, _21771), _21744.y) - 0.5) * 0.02999999932944774627685546875);
                        float _18408 = _18382.z;
                        float _18411 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _18408 + fast::clamp(_18405, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _18415 = powr(abs(_18382.xy), float2(4.0));
                        float2 _18424 = _18415 / float2((_18415.x + _18415.y) + 9.9999997473787516355514526367188e-05);
                        float _18430 = _18424.x;
                        float _18431 = mix(_4828._m0.y, _4828._m0.x, _18430);
                        float2 _18442 = float2(_4828._m0.xz);
                        float2 _18443 = _18442 * 0.20000000298023223876953125;
                        float2 _21998 = dfdx(_18443);
                        float2 _22000 = dfdy(_18443);
                        float _22005 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22019 = (0.5 * exp2(log2(fast::max(fast::max(length(_21998), length(_22000)) * _22005, 1.0)))) / _22005;
                        float2 _22027 = fast::clamp(fract(_18443), float2(_22019), float2(1.0 - _22019));
                        float2 _18449 = float2(_4828._m0.yz);
                        float2 _18450 = _18449 * 0.20000000298023223876953125;
                        float2 _22052 = dfdx(_18450);
                        float2 _22054 = dfdy(_18450);
                        float _22059 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22073 = (0.5 * exp2(log2(fast::max(fast::max(length(_22052), length(_22054)) * _22059, 1.0)))) / _22059;
                        float2 _22081 = fast::clamp(fract(_18450), float2(_22073), float2(1.0 - _22073));
                        float3 _18454 = float3(_18430);
                        float2 _18457 = _4828._m0.xy * 0.20000000298023223876953125;
                        float2 _22106 = dfdx(_18457);
                        float2 _22108 = dfdy(_18457);
                        float _22113 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22127 = (0.5 * exp2(log2(fast::max(fast::max(length(_22106), length(_22108)) * _22113, 1.0)))) / _22113;
                        float2 _22135 = fast::clamp(fract(_18457), float2(_22127), float2(1.0 - _22127));
                        float3 _18460 = float3(smoothstep(0.5, 0.800000011920928955078125, _18408));
                        float2 _18469 = (_18442 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22160 = dfdx(_18469);
                        float2 _22162 = dfdy(_18469);
                        float _22167 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22181 = (0.5 * exp2(log2(fast::max(fast::max(length(_22160), length(_22162)) * _22167, 1.0)))) / _22167;
                        float2 _22189 = fast::clamp(fract(_18469), float2(_22181), float2(1.0 - _22181));
                        float2 _18478 = (_18449 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22214 = dfdx(_18478);
                        float2 _22216 = dfdy(_18478);
                        float _22221 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22235 = (0.5 * exp2(log2(fast::max(fast::max(length(_22214), length(_22216)) * _22221, 1.0)))) / _22221;
                        float2 _22243 = fast::clamp(fract(_18478), float2(_22235), float2(1.0 - _22235));
                        float2 _18487 = (_4828._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22268 = dfdx(_18487);
                        float2 _22270 = dfdy(_18487);
                        float _22275 = float(int2(_1233.get_width(), _1233.get_height()).x);
                        float _22289 = (0.5 * exp2(log2(fast::max(fast::max(length(_22268), length(_22270)) * _22275, 1.0)))) / _22275;
                        float2 _22297 = fast::clamp(fract(_18487), float2(_22289), float2(1.0 - _22289));
                        float2 _18495 = (_4828._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _22327 = fract(_18495);
                        int2 _22330 = int2(floor(_18495));
                        float2 _22338 = (_22327 * _22327) * (float2(3.0) - (_22327 * 2.0));
                        uint2 _22383 = (uint2(_22330) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22385 = _22383.y;
                        uint _22389 = _22383.x + (_22385 * 1664525u);
                        uint2 _37375 = uint2(_22389, _22385 + (_22389 * 1664525u));
                        uint2 _22402 = _37375 ^ (_37375 >> uint2(16u));
                        uint _22404 = _22402.y;
                        uint _22408 = _22402.x + (_22404 * 1664525u);
                        uint2 _37376 = uint2(_22408, _22404 + (_22408 * 1664525u));
                        uint2 _22421 = _37376 ^ (_37376 >> uint2(16u));
                        uint2 _22435 = (uint2(_22330 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22437 = _22435.y;
                        uint _22441 = _22435.x + (_22437 * 1664525u);
                        uint2 _37377 = uint2(_22441, _22437 + (_22441 * 1664525u));
                        uint2 _22454 = _37377 ^ (_37377 >> uint2(16u));
                        uint _22456 = _22454.y;
                        uint _22460 = _22454.x + (_22456 * 1664525u);
                        uint2 _37378 = uint2(_22460, _22456 + (_22460 * 1664525u));
                        uint2 _22473 = _37378 ^ (_37378 >> uint2(16u));
                        uint2 _22487 = (uint2(_22330 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22489 = _22487.y;
                        uint _22493 = _22487.x + (_22489 * 1664525u);
                        uint2 _37379 = uint2(_22493, _22489 + (_22493 * 1664525u));
                        uint2 _22506 = _37379 ^ (_37379 >> uint2(16u));
                        uint _22508 = _22506.y;
                        uint _22512 = _22506.x + (_22508 * 1664525u);
                        uint2 _37380 = uint2(_22512, _22508 + (_22512 * 1664525u));
                        uint2 _22525 = _37380 ^ (_37380 >> uint2(16u));
                        uint2 _22539 = (uint2(_22330 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22541 = _22539.y;
                        uint _22545 = _22539.x + (_22541 * 1664525u);
                        uint2 _37381 = uint2(_22545, _22541 + (_22545 * 1664525u));
                        uint2 _22558 = _37381 ^ (_37381 >> uint2(16u));
                        uint _22560 = _22558.y;
                        uint _22564 = _22558.x + (_22560 * 1664525u);
                        uint2 _37382 = uint2(_22564, _22560 + (_22564 * 1664525u));
                        uint2 _22577 = _37382 ^ (_37382 >> uint2(16u));
                        float _22365 = _22338.x;
                        float2 _18508 = (float2(_4828._m0.x + _4828._m0.y, _4828._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _22597 = fract(_18508);
                        int2 _22600 = int2(floor(_18508));
                        float2 _22608 = (_22597 * _22597) * (float2(3.0) - (_22597 * 2.0));
                        uint2 _22653 = (uint2(_22600) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22655 = _22653.y;
                        uint _22659 = _22653.x + (_22655 * 1664525u);
                        uint2 _37383 = uint2(_22659, _22655 + (_22659 * 1664525u));
                        uint2 _22672 = _37383 ^ (_37383 >> uint2(16u));
                        uint _22674 = _22672.y;
                        uint _22678 = _22672.x + (_22674 * 1664525u);
                        uint2 _37384 = uint2(_22678, _22674 + (_22678 * 1664525u));
                        uint2 _22691 = _37384 ^ (_37384 >> uint2(16u));
                        uint2 _22705 = (uint2(_22600 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22707 = _22705.y;
                        uint _22711 = _22705.x + (_22707 * 1664525u);
                        uint2 _37385 = uint2(_22711, _22707 + (_22711 * 1664525u));
                        uint2 _22724 = _37385 ^ (_37385 >> uint2(16u));
                        uint _22726 = _22724.y;
                        uint _22730 = _22724.x + (_22726 * 1664525u);
                        uint2 _37386 = uint2(_22730, _22726 + (_22730 * 1664525u));
                        uint2 _22743 = _37386 ^ (_37386 >> uint2(16u));
                        uint2 _22757 = (uint2(_22600 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22759 = _22757.y;
                        uint _22763 = _22757.x + (_22759 * 1664525u);
                        uint2 _37387 = uint2(_22763, _22759 + (_22763 * 1664525u));
                        uint2 _22776 = _37387 ^ (_37387 >> uint2(16u));
                        uint _22778 = _22776.y;
                        uint _22782 = _22776.x + (_22778 * 1664525u);
                        uint2 _37388 = uint2(_22782, _22778 + (_22782 * 1664525u));
                        uint2 _22795 = _37388 ^ (_37388 >> uint2(16u));
                        uint2 _22809 = (uint2(_22600 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22811 = _22809.y;
                        uint _22815 = _22809.x + (_22811 * 1664525u);
                        uint2 _37389 = uint2(_22815, _22811 + (_22815 * 1664525u));
                        uint2 _22828 = _37389 ^ (_37389 >> uint2(16u));
                        uint _22830 = _22828.y;
                        uint _22834 = _22828.x + (_22830 * 1664525u);
                        uint2 _37390 = uint2(_22834, _22830 + (_22834 * 1664525u));
                        uint2 _22847 = _37390 ^ (_37390 >> uint2(16u));
                        float _22635 = _22608.x;
                        float2 _18531 = float2(_18431 * 0.17000000178813934326171875, _4828._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22867 = fract(_18531);
                        int2 _22870 = int2(floor(_18531));
                        float2 _22878 = (_22867 * _22867) * (float2(3.0) - (_22867 * 2.0));
                        uint2 _22923 = (uint2(_22870) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22925 = _22923.y;
                        uint _22929 = _22923.x + (_22925 * 1664525u);
                        uint2 _37391 = uint2(_22929, _22925 + (_22929 * 1664525u));
                        uint2 _22942 = _37391 ^ (_37391 >> uint2(16u));
                        uint _22944 = _22942.y;
                        uint _22948 = _22942.x + (_22944 * 1664525u);
                        uint2 _37392 = uint2(_22948, _22944 + (_22948 * 1664525u));
                        uint2 _22961 = _37392 ^ (_37392 >> uint2(16u));
                        uint2 _22975 = (uint2(_22870 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22977 = _22975.y;
                        uint _22981 = _22975.x + (_22977 * 1664525u);
                        uint2 _37393 = uint2(_22981, _22977 + (_22981 * 1664525u));
                        uint2 _22994 = _37393 ^ (_37393 >> uint2(16u));
                        uint _22996 = _22994.y;
                        uint _23000 = _22994.x + (_22996 * 1664525u);
                        uint2 _37394 = uint2(_23000, _22996 + (_23000 * 1664525u));
                        uint2 _23013 = _37394 ^ (_37394 >> uint2(16u));
                        uint2 _23027 = (uint2(_22870 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23029 = _23027.y;
                        uint _23033 = _23027.x + (_23029 * 1664525u);
                        uint2 _37395 = uint2(_23033, _23029 + (_23033 * 1664525u));
                        uint2 _23046 = _37395 ^ (_37395 >> uint2(16u));
                        uint _23048 = _23046.y;
                        uint _23052 = _23046.x + (_23048 * 1664525u);
                        uint2 _37396 = uint2(_23052, _23048 + (_23052 * 1664525u));
                        uint2 _23065 = _37396 ^ (_37396 >> uint2(16u));
                        uint2 _23079 = (uint2(_22870 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23081 = _23079.y;
                        uint _23085 = _23079.x + (_23081 * 1664525u);
                        uint2 _37397 = uint2(_23085, _23081 + (_23085 * 1664525u));
                        uint2 _23098 = _37397 ^ (_37397 >> uint2(16u));
                        uint _23100 = _23098.y;
                        uint _23104 = _23098.x + (_23100 * 1664525u);
                        uint2 _37398 = uint2(_23104, _23100 + (_23104 * 1664525u));
                        uint2 _23117 = _37398 ^ (_37398 >> uint2(16u));
                        float _22905 = _22878.x;
                        float2 _18542 = float2(_18431 * 0.300000011920928955078125, 3.0);
                        float2 _23137 = fract(_18542);
                        int2 _23140 = int2(floor(_18542));
                        float2 _23148 = (_23137 * _23137) * (float2(3.0) - (_23137 * 2.0));
                        uint2 _23193 = (uint2(_23140) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23195 = _23193.y;
                        uint _23199 = _23193.x + (_23195 * 1664525u);
                        uint2 _37399 = uint2(_23199, _23195 + (_23199 * 1664525u));
                        uint2 _23212 = _37399 ^ (_37399 >> uint2(16u));
                        uint _23214 = _23212.y;
                        uint _23218 = _23212.x + (_23214 * 1664525u);
                        uint2 _37400 = uint2(_23218, _23214 + (_23218 * 1664525u));
                        uint2 _23231 = _37400 ^ (_37400 >> uint2(16u));
                        uint2 _23245 = (uint2(_23140 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23247 = _23245.y;
                        uint _23251 = _23245.x + (_23247 * 1664525u);
                        uint2 _37401 = uint2(_23251, _23247 + (_23251 * 1664525u));
                        uint2 _23264 = _37401 ^ (_37401 >> uint2(16u));
                        uint _23266 = _23264.y;
                        uint _23270 = _23264.x + (_23266 * 1664525u);
                        uint2 _37402 = uint2(_23270, _23266 + (_23270 * 1664525u));
                        uint2 _23283 = _37402 ^ (_37402 >> uint2(16u));
                        uint2 _23297 = (uint2(_23140 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23299 = _23297.y;
                        uint _23303 = _23297.x + (_23299 * 1664525u);
                        uint2 _37403 = uint2(_23303, _23299 + (_23303 * 1664525u));
                        uint2 _23316 = _37403 ^ (_37403 >> uint2(16u));
                        uint _23318 = _23316.y;
                        uint _23322 = _23316.x + (_23318 * 1664525u);
                        uint2 _37404 = uint2(_23322, _23318 + (_23322 * 1664525u));
                        uint2 _23335 = _37404 ^ (_37404 >> uint2(16u));
                        uint2 _23349 = (uint2(_23140 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23351 = _23349.y;
                        uint _23355 = _23349.x + (_23351 * 1664525u);
                        uint2 _37405 = uint2(_23355, _23351 + (_23355 * 1664525u));
                        uint2 _23368 = _37405 ^ (_37405 >> uint2(16u));
                        uint _23370 = _23368.y;
                        uint _23374 = _23368.x + (_23370 * 1664525u);
                        uint2 _37406 = uint2(_23374, _23370 + (_23374 * 1664525u));
                        uint2 _23387 = _37406 ^ (_37406 >> uint2(16u));
                        float _23175 = _23148.x;
                        float _18546 = fract(((_4828._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_22961.x ^ _22961.y) >> 8u) * 5.9604644775390625e-08, float((_23013.x ^ _23013.y) >> 8u) * 5.9604644775390625e-08, _22905), mix(float((_23065.x ^ _23065.y) >> 8u) * 5.9604644775390625e-08, float((_23117.x ^ _23117.y) >> 8u) * 5.9604644775390625e-08, _22905), _22878.y))) + (0.5 * mix(mix(float((_23231.x ^ _23231.y) >> 8u) * 5.9604644775390625e-08, float((_23283.x ^ _23283.y) >> 8u) * 5.9604644775390625e-08, _23175), mix(float((_23335.x ^ _23335.y) >> 8u) * 5.9604644775390625e-08, float((_23387.x ^ _23387.y) >> 8u) * 5.9604644775390625e-08, _23175), _23148.y)));
                        float2 _18555 = float2(_18431 * 0.3300000131130218505859375, _4828._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _23407 = fract(_18555);
                        int2 _23410 = int2(floor(_18555));
                        float2 _23418 = (_23407 * _23407) * (float2(3.0) - (_23407 * 2.0));
                        uint2 _23463 = (uint2(_23410) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23465 = _23463.y;
                        uint _23469 = _23463.x + (_23465 * 1664525u);
                        uint2 _37407 = uint2(_23469, _23465 + (_23469 * 1664525u));
                        uint2 _23482 = _37407 ^ (_37407 >> uint2(16u));
                        uint _23484 = _23482.y;
                        uint _23488 = _23482.x + (_23484 * 1664525u);
                        uint2 _37408 = uint2(_23488, _23484 + (_23488 * 1664525u));
                        uint2 _23501 = _37408 ^ (_37408 >> uint2(16u));
                        uint2 _23515 = (uint2(_23410 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23517 = _23515.y;
                        uint _23521 = _23515.x + (_23517 * 1664525u);
                        uint2 _37409 = uint2(_23521, _23517 + (_23521 * 1664525u));
                        uint2 _23534 = _37409 ^ (_37409 >> uint2(16u));
                        uint _23536 = _23534.y;
                        uint _23540 = _23534.x + (_23536 * 1664525u);
                        uint2 _37410 = uint2(_23540, _23536 + (_23540 * 1664525u));
                        uint2 _23553 = _37410 ^ (_37410 >> uint2(16u));
                        uint2 _23567 = (uint2(_23410 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23569 = _23567.y;
                        uint _23573 = _23567.x + (_23569 * 1664525u);
                        uint2 _37411 = uint2(_23573, _23569 + (_23573 * 1664525u));
                        uint2 _23586 = _37411 ^ (_37411 >> uint2(16u));
                        uint _23588 = _23586.y;
                        uint _23592 = _23586.x + (_23588 * 1664525u);
                        uint2 _37412 = uint2(_23592, _23588 + (_23592 * 1664525u));
                        uint2 _23605 = _37412 ^ (_37412 >> uint2(16u));
                        uint2 _23619 = (uint2(_23410 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23621 = _23619.y;
                        uint _23625 = _23619.x + (_23621 * 1664525u);
                        uint2 _37413 = uint2(_23625, _23621 + (_23625 * 1664525u));
                        uint2 _23638 = _37413 ^ (_37413 >> uint2(16u));
                        uint _23640 = _23638.y;
                        uint _23644 = _23638.x + (_23640 * 1664525u);
                        uint2 _37414 = uint2(_23644, _23640 + (_23644 * 1664525u));
                        uint2 _23657 = _37414 ^ (_37414 >> uint2(16u));
                        float _23445 = _23418.x;
                        float2 _18583 = float2((_18431 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4828._m0.z), _4828._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23677 = fract(_18583);
                        int2 _23680 = int2(floor(_18583));
                        float2 _23688 = (_23677 * _23677) * (float2(3.0) - (_23677 * 2.0));
                        uint2 _23733 = (uint2(_23680) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23735 = _23733.y;
                        uint _23739 = _23733.x + (_23735 * 1664525u);
                        uint2 _37415 = uint2(_23739, _23735 + (_23739 * 1664525u));
                        uint2 _23752 = _37415 ^ (_37415 >> uint2(16u));
                        uint _23754 = _23752.y;
                        uint _23758 = _23752.x + (_23754 * 1664525u);
                        uint2 _37416 = uint2(_23758, _23754 + (_23758 * 1664525u));
                        uint2 _23771 = _37416 ^ (_37416 >> uint2(16u));
                        uint2 _23785 = (uint2(_23680 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23787 = _23785.y;
                        uint _23791 = _23785.x + (_23787 * 1664525u);
                        uint2 _37417 = uint2(_23791, _23787 + (_23791 * 1664525u));
                        uint2 _23804 = _37417 ^ (_37417 >> uint2(16u));
                        uint _23806 = _23804.y;
                        uint _23810 = _23804.x + (_23806 * 1664525u);
                        uint2 _37418 = uint2(_23810, _23806 + (_23810 * 1664525u));
                        uint2 _23823 = _37418 ^ (_37418 >> uint2(16u));
                        uint2 _23837 = (uint2(_23680 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23839 = _23837.y;
                        uint _23843 = _23837.x + (_23839 * 1664525u);
                        uint2 _37419 = uint2(_23843, _23839 + (_23843 * 1664525u));
                        uint2 _23856 = _37419 ^ (_37419 >> uint2(16u));
                        uint _23858 = _23856.y;
                        uint _23862 = _23856.x + (_23858 * 1664525u);
                        uint2 _37420 = uint2(_23862, _23858 + (_23862 * 1664525u));
                        uint2 _23875 = _37420 ^ (_37420 >> uint2(16u));
                        uint2 _23889 = (uint2(_23680 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23891 = _23889.y;
                        uint _23895 = _23889.x + (_23891 * 1664525u);
                        uint2 _37421 = uint2(_23895, _23891 + (_23895 * 1664525u));
                        uint2 _23908 = _37421 ^ (_37421 >> uint2(16u));
                        uint _23910 = _23908.y;
                        uint _23914 = _23908.x + (_23910 * 1664525u);
                        uint2 _37422 = uint2(_23914, _23910 + (_23914 * 1664525u));
                        uint2 _23927 = _37422 ^ (_37422 >> uint2(16u));
                        float _23715 = _23688.x;
                        float2 _18597 = float2(_18431 * 2.099999904632568359375, _4828._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _23947 = fract(_18597);
                        int2 _23950 = int2(floor(_18597));
                        float2 _23958 = (_23947 * _23947) * (float2(3.0) - (_23947 * 2.0));
                        uint2 _24003 = (uint2(_23950) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24005 = _24003.y;
                        uint _24009 = _24003.x + (_24005 * 1664525u);
                        uint2 _37423 = uint2(_24009, _24005 + (_24009 * 1664525u));
                        uint2 _24022 = _37423 ^ (_37423 >> uint2(16u));
                        uint _24024 = _24022.y;
                        uint _24028 = _24022.x + (_24024 * 1664525u);
                        uint2 _37424 = uint2(_24028, _24024 + (_24028 * 1664525u));
                        uint2 _24041 = _37424 ^ (_37424 >> uint2(16u));
                        uint2 _24055 = (uint2(_23950 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24057 = _24055.y;
                        uint _24061 = _24055.x + (_24057 * 1664525u);
                        uint2 _37425 = uint2(_24061, _24057 + (_24061 * 1664525u));
                        uint2 _24074 = _37425 ^ (_37425 >> uint2(16u));
                        uint _24076 = _24074.y;
                        uint _24080 = _24074.x + (_24076 * 1664525u);
                        uint2 _37426 = uint2(_24080, _24076 + (_24080 * 1664525u));
                        uint2 _24093 = _37426 ^ (_37426 >> uint2(16u));
                        uint2 _24107 = (uint2(_23950 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24109 = _24107.y;
                        uint _24113 = _24107.x + (_24109 * 1664525u);
                        uint2 _37427 = uint2(_24113, _24109 + (_24113 * 1664525u));
                        uint2 _24126 = _37427 ^ (_37427 >> uint2(16u));
                        uint _24128 = _24126.y;
                        uint _24132 = _24126.x + (_24128 * 1664525u);
                        uint2 _37428 = uint2(_24132, _24128 + (_24132 * 1664525u));
                        uint2 _24145 = _37428 ^ (_37428 >> uint2(16u));
                        uint2 _24159 = (uint2(_23950 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24161 = _24159.y;
                        uint _24165 = _24159.x + (_24161 * 1664525u);
                        uint2 _37429 = uint2(_24165, _24161 + (_24165 * 1664525u));
                        uint2 _24178 = _37429 ^ (_37429 >> uint2(16u));
                        uint _24180 = _24178.y;
                        uint _24184 = _24178.x + (_24180 * 1664525u);
                        uint2 _37430 = uint2(_24184, _24180 + (_24184 * 1664525u));
                        uint2 _24197 = _37430 ^ (_37430 >> uint2(16u));
                        float _23985 = _23958.x;
                        float3 _18607 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_22027.x, (_22027.y + 1.0) * 0.5), gradient2d(_21998 * float2(1.0, 0.5), _22000 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_22081.x, (_22081.y + 1.0) * 0.5), gradient2d(_22052 * float2(1.0, 0.5), _22054 * float2(1.0, 0.5))).xyz, _18454), _1233.sample(_1233Smplr, float2(_22135.x, (_22135.y + 1.0) * 0.5), gradient2d(_22106 * float2(1.0, 0.5), _22108 * float2(1.0, 0.5))).xyz, _18460), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1233.sample(_1233Smplr, float2(_22189.x, (_22189.y + 1.0) * 0.5), gradient2d(_22160 * float2(1.0, 0.5), _22162 * float2(1.0, 0.5))).xyz, _1233.sample(_1233Smplr, float2(_22243.x, (_22243.y + 1.0) * 0.5), gradient2d(_22214 * float2(1.0, 0.5), _22216 * float2(1.0, 0.5))).xyz, _18454), _1233.sample(_1233Smplr, float2(_22297.x, (_22297.y + 1.0) * 0.5), gradient2d(_22268 * float2(1.0, 0.5), _22270 * float2(1.0, 0.5))).xyz, _18460), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _18546) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _18546))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _18546) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_23501.x ^ _23501.y) >> 8u) * 5.9604644775390625e-08, float((_23553.x ^ _23553.y) >> 8u) * 5.9604644775390625e-08, _23445), mix(float((_23605.x ^ _23605.y) >> 8u) * 5.9604644775390625e-08, float((_23657.x ^ _23657.y) >> 8u) * 5.9604644775390625e-08, _23445), _23418.y)))));
                        float _18612 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23771.x ^ _23771.y) >> 8u) * 5.9604644775390625e-08, float((_23823.x ^ _23823.y) >> 8u) * 5.9604644775390625e-08, _23715), mix(float((_23875.x ^ _23875.y) >> 8u) * 5.9604644775390625e-08, float((_23927.x ^ _23927.y) >> 8u) * 5.9604644775390625e-08, _23715), _23688.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_24041.x ^ _24041.y) >> 8u) * 5.9604644775390625e-08, float((_24093.x ^ _24093.y) >> 8u) * 5.9604644775390625e-08, _23985), mix(float((_24145.x ^ _24145.y) >> 8u) * 5.9604644775390625e-08, float((_24197.x ^ _24197.y) >> 8u) * 5.9604644775390625e-08, _23985), _23958.y) - 0.5))));
                        float _18617 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_22421.x ^ _22421.y) >> 8u) * 5.9604644775390625e-08, float((_22473.x ^ _22473.y) >> 8u) * 5.9604644775390625e-08, _22365), mix(float((_22525.x ^ _22525.y) >> 8u) * 5.9604644775390625e-08, float((_22577.x ^ _22577.y) >> 8u) * 5.9604644775390625e-08, _22365), _22338.y)) + (0.4000000059604644775390625 * mix(mix(float((_22691.x ^ _22691.y) >> 8u) * 5.9604644775390625e-08, float((_22743.x ^ _22743.y) >> 8u) * 5.9604644775390625e-08, _22635), mix(float((_22795.x ^ _22795.y) >> 8u) * 5.9604644775390625e-08, float((_22847.x ^ _22847.y) >> 8u) * 5.9604644775390625e-08, _22635), _22608.y)));
                        float3 _18630 = mix(mix(mix(_18319, _18319 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_18161 * 0.89999997615814208984375)), _19774 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_18370)), ((_18607 * (1.0 - _18612)) * (0.800000011920928955078125 + _18617)) / fast::max(_1078._m0.xyz, float3(0.0500000007450580596923828125)), float3(_18411));
                        float _18634 = fast::max(fast::max(fast::max(_18137 * 0.949999988079071044921875, _18161 * 0.550000011920928955078125) * (((step(0.0, _18333) * step(_18333, 1.0)) * step(0.0, _18340)) * step(_18340, 1.0)), _18370 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _18411));
                        if ((_18634 * _4828._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_4860 = float4(0.0);
                            break;
                        }
                        _34931 = float4(_18630, _18634);
                    }
                    else
                    {
                        float4 _34919;
                        do
                        {
                            if ((_1078._m14 & 2048) == 2048)
                            {
                                _34919 = mix(_1233.sample(_1233Smplr, _34918), _1237.sample(_1237Smplr, _34918), float4(_1078._m21));
                                break;
                            }
                            _34919 = _1233.sample(_1233Smplr, _34918);
                            break;
                        } while(false);
                        _34931 = _34919;
                    }
                    _34930 = _34931;
                }
                _34929 = _34930;
            }
            float4 _5429 = _34929 * _4828._m8;
            float4 _34934;
            if (_377._m26 == 2)
            {
                float3 _34932;
                do
                {
                    int3 _24288 = clamp(int3(floor(((_4828._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _24315 = (((((_24288.z * int(_377._m5._m3.y)) + _24288.y) * int(_377._m5._m3.x)) + _24288.x) * 2) + 1;
                    if (_1423._m0[_24315] < 3)
                    {
                        _34932 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1423._m0[_24315] < 6)
                        {
                            _34932 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1423._m0[_24315] < 9)
                            {
                                _34932 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _34932 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _24237 = _34932 * (0.5 + dot(_5429.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _34542 = _5429;
                _34542.x = _24237.x;
                _34542.y = _24237.y;
                _34542.z = _24237.z;
                _34934 = _34542;
            }
            else
            {
                _34934 = _5429;
            }
            out.m_4860 = _34934;
            if ((_1078._m14 & 65536) == 65536)
            {
                float _24334 = _5085 - _377._m17;
                float _24336 = fast::clamp(_24334 * 0.0078125, 0.0, 1.0);
                float3 _35258;
                float3 _35259;
                float3 _35264;
                if (_24336 < 1.0)
                {
                    float4 _35186;
                    float3 _35187;
                    if ((_1078._m14 & 131072) == 131072)
                    {
                        _35187 = fast::normalize(_4828._m3);
                        _35186 = float4(_34934.xyz, powr(1.0 + _1078._m11, 4.0));
                    }
                    else
                    {
                        float3 _24468 = float3(_34907, 1.0);
                        float3 _24479 = float3(_1078._m9, _1078._m9, 1.0);
                        float3 _24504 = float3(_34907, 2.0);
                        float4 _24505 = _1054.sample(_1054Smplr, _24504.xy, uint(rint(_24504.z)));
                        float3 _24510 = _24505.xyz * _1078._m10;
                        float4 _34548;
                        _34548.x = _24510.x;
                        _34548.y = _24510.y;
                        _34548.z = _24510.z;
                        float2 _24537;
                        _24537.x = _1054.calculate_clamped_lod(_1054Smplr, _34907);
                        _24537.y = _1054.calculate_unclamped_lod(_1054Smplr, _34907);
                        float _24559 = powr(1.0 + (_1078._m11 * _24505.w), 4.0);
                        _35187 = fast::normalize(float3x3(_4828._m4, _4828._m5, _4828._m3) * (((_1054.sample(_1054Smplr, _24468.xy, uint(rint(_24468.z))).xyz * 2.0) - float3(1.0)) * _24479));
                        _35186 = float4(_34548.xyz * powr((_24559 + 8.0) / (powr(1.0 + _1078._m11, 4.0) + 8.0), 0.4545454680919647216796875), _24559 * fast::min(1.0 / (1.0 + (_24559 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _24468.xy, uint(rint(_24468.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _24479), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_24559 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _24468.xy, uint(rint(_24468.z)), level(fast::max(1.0, _24537.x))).xyz * 2.0) - float3(1.0)) * _24479), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _24630 = powr(fast::max(_35186.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _34563;
                    _34563.x = _24630.x;
                    _34563.y = _24630.y;
                    _34563.z = _24630.z;
                    float _24638 = fract(sin(dot(_4828._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _24348 = sin(_24638);
                    float _24350 = cos(_24638);
                    float3 _24753 = fast::normalize(_4828._m1);
                    float _24774 = 0.5 * _24753.z;
                    float4 _24812 = _1512.sample(_1512Smplr, _4828._m7);
                    float4 _24819 = _1512.sample(_1512Smplr, _4828._m7);
                    float _24784 = fast::max(0.25, _24812.y) * (1.0 - (_24819.x * _377._m16));
                    float3 _35189;
                    _35189 = float3(0.0);
                    for (int _35188 = 0; _35188 < _377._m27; )
                    {
                        float3 _24872 = (_377._m29[_35188]._m1.xyz * _377._m29[_35188]._m1.w) * _377._m13;
                        _35189 += (powr(fast::max(mix(float3(dot(_24872, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24872, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_35188]._m0.z, 0.0));
                        _35188++;
                        continue;
                    }
                    float3 _24807 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _24753, level(6.0)).xyz, float3(2.0)) * float3(_377._m12)) * _24784, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24774)) + (((_35189 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24784), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24774));
                    float3 _35201;
                    float3 _35204;
                    if (_377._m23 == 0)
                    {
                        int3 _24913 = clamp(int3(floor(((_4828._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                        int _24934 = ((((_24913.z * int(_377._m5._m3.y)) + _24913.y) * int(_377._m5._m3.x)) + _24913.x) * 2;
                        int _24940 = _24934 + 1;
                        float3 _35202;
                        float3 _35205;
                        _35205 = float3(0.0);
                        _35202 = float3(0.0);
                        float3 _35944;
                        float3 _35945;
                        for (int _35190 = 0; _35190 < _1423._m0[_24940]; _35205 = _35945, _35202 = _35944, _35190++)
                        {
                            int _24683 = _1423._m0[_24934] + _35190;
                            do
                            {
                                float3 _24980 = _3958._m1[_1440._m0[_24683]]._m0.xyz - _4828._m0;
                                float _24989 = fast::clamp(1.0 - (length(_24980) / _3958._m1[_1440._m0[_24683]]._m0.w), 0.0, 1.0);
                                if (_24989 <= 0.0)
                                {
                                    _35945 = _35205;
                                    _35944 = _35202;
                                    break;
                                }
                                float3 _25003 = fast::normalize(_377._m2 * float4(_24980, 0.0)).xyz;
                                bool _25014 = _1078._m14 != 0;
                                float _25018 = dot(_25003, _35187);
                                float _35760;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _25014)
                                {
                                    _35760 = abs(_25018);
                                }
                                else
                                {
                                    _35760 = fast::max(0.0, _25018);
                                }
                                if ((_24989 * _35760) <= 0.0)
                                {
                                    _35945 = _35205;
                                    _35944 = _35202;
                                    break;
                                }
                                float3 _25110 = (_3958._m1[_1440._m0[_24683]]._m1.xyz * _3958._m1[_1440._m0[_24683]]._m1.w) * _377._m13;
                                float3 _25123 = powr(fast::max(mix(float3(dot(_25110, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25110, float3(_377._m14)) * _24989, float3(0.0)), float3(2.2000000476837158203125));
                                float _35818;
                                do
                                {
                                    if (_3958._m1[_1440._m0[_24683]]._m2.x < 0.0)
                                    {
                                        _35818 = 1.0;
                                        break;
                                    }
                                    float2 _25186 = float2(int2(_3142.get_width(), _3142.get_height()));
                                    float2 _25193 = _3958._m1[_1440._m0[_24683]]._m2 / _25186;
                                    float3 _25203 = _4828._m0 - _3958._m1[_1440._m0[_24683]]._m0.xyz;
                                    float _25215 = ((_3958._m1[_1440._m0[_24683]]._m0.w * 3.0) * (length(_25203) / _3958._m1[_1440._m0[_24683]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25237 = (_4828._m0 + ((_4828._m1 * _25215) * (1.0 - fast::max(dot(_4828._m1, fast::normalize(-_25203)), 0.0)))) - _3958._m1[_1440._m0[_24683]]._m0.xyz;
                                    float _25243 = length(_25237) / _3958._m1[_1440._m0[_24683]]._m0.w;
                                    float3 _25374 = abs(_25237);
                                    float _25376 = _25374.x;
                                    float _25378 = _25374.y;
                                    bool _25379 = _25376 >= _25378;
                                    bool _25387;
                                    if (_25379)
                                    {
                                        _25387 = _25376 >= _25374.z;
                                    }
                                    else
                                    {
                                        _25387 = _25379;
                                    }
                                    int _35763;
                                    if (_25387)
                                    {
                                        _35763 = (_25237.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25413 = _25378 >= _25376;
                                        bool _25421;
                                        if (_25413)
                                        {
                                            _25421 = _25378 >= _25374.z;
                                        }
                                        else
                                        {
                                            _25421 = _25413;
                                        }
                                        int _35765;
                                        if (_25421)
                                        {
                                            _35765 = (_25237.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35765 = (_25237.z > 0.0) ? 4 : 5;
                                        }
                                        _35763 = _35765;
                                    }
                                    float3 _35768;
                                    float3 _35773;
                                    if (_35763 == 0)
                                    {
                                        _35773 = float3(0.0, -1.0, 0.0);
                                        _35768 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35769;
                                        float3 _35774;
                                        if (_35763 == 1)
                                        {
                                            _35774 = float3(0.0, -1.0, 0.0);
                                            _35769 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35770;
                                            float3 _35775;
                                            if (_35763 == 2)
                                            {
                                                _35775 = float3(0.0, 0.0, 1.0);
                                                _35770 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25485 = _35763 == 3;
                                                float3 _35771;
                                                if (_25485)
                                                {
                                                    _35771 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35771 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35763 == 4));
                                                }
                                                _35775 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25485));
                                                _35770 = _35771;
                                            }
                                            _35774 = _35775;
                                            _35769 = _35770;
                                        }
                                        _35773 = _35774;
                                        _35768 = _35769;
                                    }
                                    float2 _25255 = float2(0.5) / _25186;
                                    float2 _25258 = _25193 + _25255;
                                    float2 _25264 = (_25193 + float2(0.03125)) - _25255;
                                    float _25271 = _24989 * fast::clamp(1.0 - (_5085 * 0.00048828125), 0.0, 1.0);
                                    int _35778;
                                    if (_25271 > 0.300000011920928955078125)
                                    {
                                        _35778 = 1;
                                    }
                                    else
                                    {
                                        _35778 = (_25271 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25284 = max(1, (_377._m18 / _35778));
                                    float _35780;
                                    _35780 = 0.0;
                                    float _25358;
                                    for (int _35779 = 0; _35779 < _25284; _35780 = _25358, _35779++)
                                    {
                                        float3 _25330 = _25237 + (((_35768 * ((_24350 * _3407[_35779].x) - (_24348 * _3407[_35779].y))) - (_35773 * ((_24348 * _3407[_35779].x) + (_24350 * _3407[_35779].y)))) * _25215);
                                        float3 _25502 = abs(_25330);
                                        float _25504 = _25502.x;
                                        float _25506 = _25502.y;
                                        bool _25507 = _25504 >= _25506;
                                        bool _25515;
                                        if (_25507)
                                        {
                                            _25515 = _25504 >= _25502.z;
                                        }
                                        else
                                        {
                                            _25515 = _25507;
                                        }
                                        float _35781;
                                        float _35786;
                                        float _35791;
                                        int _35796;
                                        if (_25515)
                                        {
                                            bool _25521 = _25330.x > 0.0;
                                            float _35782;
                                            if (_25521)
                                            {
                                                _35782 = -_25330.z;
                                            }
                                            else
                                            {
                                                _35782 = _25330.z;
                                            }
                                            _35796 = _25521 ? 0 : 1;
                                            _35791 = _25504;
                                            _35786 = -_25330.y;
                                            _35781 = _35782;
                                        }
                                        else
                                        {
                                            bool _25541 = _25506 >= _25504;
                                            bool _25549;
                                            if (_25541)
                                            {
                                                _25549 = _25506 >= _25502.z;
                                            }
                                            else
                                            {
                                                _25549 = _25541;
                                            }
                                            float _35783;
                                            float _35788;
                                            float _35793;
                                            int _35798;
                                            if (_25549)
                                            {
                                                bool _25555 = _25330.y > 0.0;
                                                float _35789;
                                                if (_25555)
                                                {
                                                    _35789 = _25330.z;
                                                }
                                                else
                                                {
                                                    _35789 = -_25330.z;
                                                }
                                                _35798 = _25555 ? 2 : 3;
                                                _35793 = _25506;
                                                _35788 = _35789;
                                                _35783 = _25330.x;
                                            }
                                            else
                                            {
                                                bool _25573 = _25330.z > 0.0;
                                                float _35785;
                                                if (_25573)
                                                {
                                                    _35785 = _25330.x;
                                                }
                                                else
                                                {
                                                    _35785 = -_25330.x;
                                                }
                                                _35798 = _25573 ? 4 : 5;
                                                _35793 = _25502.z;
                                                _35788 = -_25330.y;
                                                _35783 = _35785;
                                            }
                                            _35796 = _35798;
                                            _35791 = _35793;
                                            _35786 = _35788;
                                            _35781 = _35783;
                                        }
                                        float2 _25598 = (float2(_35781, _35786) / float2(2.0 * _35791)) + float2(0.5);
                                        _25598.y = 1.0 - _25598.y;
                                        float3 _25354 = float3(fast::clamp(_25193 + (_25598 * float2(0.03125)), _25258, _25264), _25243);
                                        float _35801;
                                        do
                                        {
                                            if (_35796 == 0)
                                            {
                                                _35801 = _3142.sample_compare(_3142Smplr, _25354.xy, _25243);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35796 == 1)
                                                {
                                                    _35801 = _3153.sample_compare(_3153Smplr, _25354.xy, _25243);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35796 == 2)
                                                    {
                                                        _35801 = _3164.sample_compare(_3164Smplr, _25354.xy, _25243);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35796 == 3)
                                                        {
                                                            _35801 = _3175.sample_compare(_3175Smplr, _25354.xy, _25243);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35796 == 4)
                                                            {
                                                                _35801 = _3186.sample_compare(_3186Smplr, _25354.xy, _25243);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35801 = _3193.sample_compare(_3193Smplr, _25354.xy, _25243);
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
                                        _25358 = _35780 + _35801;
                                    }
                                    _35818 = _35780 / float(_25284);
                                    break;
                                } while(false);
                                if (_35818 <= 0.0)
                                {
                                    _35945 = _35205;
                                    _35944 = _35202;
                                    break;
                                }
                                bool _25051 = !_25014;
                                bool _25057;
                                if (_25051)
                                {
                                    _25057 = _377._m19 != 0;
                                }
                                else
                                {
                                    _25057 = _25051;
                                }
                                float _35931;
                                if (_25057)
                                {
                                    float _35898;
                                    do
                                    {
                                        float3 _25692 = fast::normalize(float3(dot(_25003, _4828._m4), dot(_25003, _4828._m5), dot(_25003, _4828._m3)));
                                        float2 _25705 = ((_25692.xy / float2(fast::max(_25692.z, 0.100000001490116119384765625))) * _5668) * _5668;
                                        float _25711 = length(_25705) / exp2(_5090.y);
                                        float _25813 = fast::clamp((_25711 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25813 <= 0.0)
                                        {
                                            _35898 = 1.0;
                                            break;
                                        }
                                        float3 _25820 = float3(_34907, 1.0);
                                        float4 _25822 = _1054.sample(_1054Smplr, _25820.xy, uint(rint(_25820.z)), level(_5090.y));
                                        float _25823 = _25822.w;
                                        float _25724 = 1.0 - _25823;
                                        float _25727 = _25813 * _25724;
                                        float _25744 = fast::clamp(ceil(((_25711 * _25727) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                        float3 _25761 = float3((_25705 * _25727) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _25724) / float3(_25744);
                                        float _35893;
                                        float3 _35896;
                                        _35896 = float3(_34907, _25823);
                                        _35893 = 0.0;
                                        int _35892 = 0;
                                        for (;;)
                                        {
                                            bool _25773 = _35892 < int(_25744);
                                            bool _25779;
                                            if (_25773)
                                            {
                                                _25779 = (_35893 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25779 = _25773;
                                            }
                                            if (_25779)
                                            {
                                                float3 _25783 = _35896 + _25761;
                                                float3 _25830 = float3(_25783.xy, 1.0);
                                                _35896 = _25783;
                                                _35893 = fast::max(_35893, _1054.sample(_1054Smplr, _25830.xy, uint(rint(_25830.z)), level(_5090.y)).w - _25783.z);
                                                _35892++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35898 = fast::clamp(1.0 - (_35893 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25064 = _35818 * _35898;
                                    if (_25064 <= 0.0)
                                    {
                                        _35945 = _35205;
                                        _35944 = _35202;
                                        break;
                                    }
                                    _35931 = _25064;
                                }
                                else
                                {
                                    _35931 = _35818;
                                }
                                _35945 = _35205 + ((_25123 * _35760) * _35931);
                                _35944 = _35202 + (((_25123 * _35931) * _34563.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25003 + _5081), _35187)), _35186.w));
                                break;
                            } while(false);
                        }
                        _35204 = _35205;
                        _35201 = _35202;
                    }
                    else
                    {
                        _35204 = float3(0.0);
                        _35201 = float3(0.0);
                    }
                    float3 _35200;
                    float3 _35203;
                    _35203 = _35204;
                    _35200 = _35201;
                    spvUnsafeArray<uint4, 4> _24651;
                    float3 _36869;
                    float3 _36870;
                    for (int _35191 = 0; _35191 < _3988._m0; _35203 = _36870, _35200 = _36869, _35191++)
                    {
                        _24651[0] = _3995._m1[0u];
                        _24651[1] = _3995._m1[1u];
                        _24651[2] = _3995._m1[2u];
                        _24651[3] = _3995._m1[3u];
                        if ((_24651[_35191 >> 7][(_35191 >> 5) & 3] & (1u << uint(_35191 & 31))) != 0u)
                        {
                            float3 _35727;
                            float3 _35728;
                            do
                            {
                                float3 _25906 = _3988._m1[_35191]._m0.xyz - _4828._m0;
                                float _25915 = fast::clamp(1.0 - (length(_25906) / _3988._m1[_35191]._m0.w), 0.0, 1.0);
                                if (_25915 <= 0.0)
                                {
                                    _35728 = _35203;
                                    _35727 = _35200;
                                    break;
                                }
                                float3 _25929 = fast::normalize(_377._m2 * float4(_25906, 0.0)).xyz;
                                bool _25940 = _1078._m14 != 0;
                                float _25944 = dot(_25929, _35187);
                                float _35543;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _25940)
                                {
                                    _35543 = abs(_25944);
                                }
                                else
                                {
                                    _35543 = fast::max(0.0, _25944);
                                }
                                if ((_25915 * _35543) <= 0.0)
                                {
                                    _35728 = _35203;
                                    _35727 = _35200;
                                    break;
                                }
                                float3 _26036 = (_3988._m1[_35191]._m1.xyz * _3988._m1[_35191]._m1.w) * _377._m13;
                                float3 _26049 = powr(fast::max(mix(float3(dot(_26036, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26036, float3(_377._m14)) * _25915, float3(0.0)), float3(2.2000000476837158203125));
                                float _35601;
                                do
                                {
                                    if (_3988._m1[_35191]._m2.x < 0.0)
                                    {
                                        _35601 = 1.0;
                                        break;
                                    }
                                    float2 _26112 = float2(int2(_3142.get_width(), _3142.get_height()));
                                    float2 _26119 = _3988._m1[_35191]._m2 / _26112;
                                    float3 _26129 = _4828._m0 - _3988._m1[_35191]._m0.xyz;
                                    float _26141 = ((_3988._m1[_35191]._m0.w * 3.0) * (length(_26129) / _3988._m1[_35191]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26163 = (_4828._m0 + ((_4828._m1 * _26141) * (1.0 - fast::max(dot(_4828._m1, fast::normalize(-_26129)), 0.0)))) - _3988._m1[_35191]._m0.xyz;
                                    float _26169 = length(_26163) / _3988._m1[_35191]._m0.w;
                                    float3 _26300 = abs(_26163);
                                    float _26302 = _26300.x;
                                    float _26304 = _26300.y;
                                    bool _26305 = _26302 >= _26304;
                                    bool _26313;
                                    if (_26305)
                                    {
                                        _26313 = _26302 >= _26300.z;
                                    }
                                    else
                                    {
                                        _26313 = _26305;
                                    }
                                    int _35546;
                                    if (_26313)
                                    {
                                        _35546 = (_26163.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _26339 = _26304 >= _26302;
                                        bool _26347;
                                        if (_26339)
                                        {
                                            _26347 = _26304 >= _26300.z;
                                        }
                                        else
                                        {
                                            _26347 = _26339;
                                        }
                                        int _35548;
                                        if (_26347)
                                        {
                                            _35548 = (_26163.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35548 = (_26163.z > 0.0) ? 4 : 5;
                                        }
                                        _35546 = _35548;
                                    }
                                    float3 _35551;
                                    float3 _35556;
                                    if (_35546 == 0)
                                    {
                                        _35556 = float3(0.0, -1.0, 0.0);
                                        _35551 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35552;
                                        float3 _35557;
                                        if (_35546 == 1)
                                        {
                                            _35557 = float3(0.0, -1.0, 0.0);
                                            _35552 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35553;
                                            float3 _35558;
                                            if (_35546 == 2)
                                            {
                                                _35558 = float3(0.0, 0.0, 1.0);
                                                _35553 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _26411 = _35546 == 3;
                                                float3 _35554;
                                                if (_26411)
                                                {
                                                    _35554 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35554 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35546 == 4));
                                                }
                                                _35558 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_26411));
                                                _35553 = _35554;
                                            }
                                            _35557 = _35558;
                                            _35552 = _35553;
                                        }
                                        _35556 = _35557;
                                        _35551 = _35552;
                                    }
                                    float2 _26181 = float2(0.5) / _26112;
                                    float2 _26184 = _26119 + _26181;
                                    float2 _26190 = (_26119 + float2(0.03125)) - _26181;
                                    float _26197 = _25915 * fast::clamp(1.0 - (_5085 * 0.00048828125), 0.0, 1.0);
                                    int _35561;
                                    if (_26197 > 0.300000011920928955078125)
                                    {
                                        _35561 = 1;
                                    }
                                    else
                                    {
                                        _35561 = (_26197 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26210 = max(1, (_377._m18 / _35561));
                                    float _35563;
                                    _35563 = 0.0;
                                    float _26284;
                                    for (int _35562 = 0; _35562 < _26210; _35563 = _26284, _35562++)
                                    {
                                        float3 _26256 = _26163 + (((_35551 * ((_24350 * _3407[_35562].x) - (_24348 * _3407[_35562].y))) - (_35556 * ((_24348 * _3407[_35562].x) + (_24350 * _3407[_35562].y)))) * _26141);
                                        float3 _26428 = abs(_26256);
                                        float _26430 = _26428.x;
                                        float _26432 = _26428.y;
                                        bool _26433 = _26430 >= _26432;
                                        bool _26441;
                                        if (_26433)
                                        {
                                            _26441 = _26430 >= _26428.z;
                                        }
                                        else
                                        {
                                            _26441 = _26433;
                                        }
                                        float _35564;
                                        float _35569;
                                        float _35574;
                                        int _35579;
                                        if (_26441)
                                        {
                                            bool _26447 = _26256.x > 0.0;
                                            float _35565;
                                            if (_26447)
                                            {
                                                _35565 = -_26256.z;
                                            }
                                            else
                                            {
                                                _35565 = _26256.z;
                                            }
                                            _35579 = _26447 ? 0 : 1;
                                            _35574 = _26430;
                                            _35569 = -_26256.y;
                                            _35564 = _35565;
                                        }
                                        else
                                        {
                                            bool _26467 = _26432 >= _26430;
                                            bool _26475;
                                            if (_26467)
                                            {
                                                _26475 = _26432 >= _26428.z;
                                            }
                                            else
                                            {
                                                _26475 = _26467;
                                            }
                                            float _35566;
                                            float _35571;
                                            float _35576;
                                            int _35581;
                                            if (_26475)
                                            {
                                                bool _26481 = _26256.y > 0.0;
                                                float _35572;
                                                if (_26481)
                                                {
                                                    _35572 = _26256.z;
                                                }
                                                else
                                                {
                                                    _35572 = -_26256.z;
                                                }
                                                _35581 = _26481 ? 2 : 3;
                                                _35576 = _26432;
                                                _35571 = _35572;
                                                _35566 = _26256.x;
                                            }
                                            else
                                            {
                                                bool _26499 = _26256.z > 0.0;
                                                float _35568;
                                                if (_26499)
                                                {
                                                    _35568 = _26256.x;
                                                }
                                                else
                                                {
                                                    _35568 = -_26256.x;
                                                }
                                                _35581 = _26499 ? 4 : 5;
                                                _35576 = _26428.z;
                                                _35571 = -_26256.y;
                                                _35566 = _35568;
                                            }
                                            _35579 = _35581;
                                            _35574 = _35576;
                                            _35569 = _35571;
                                            _35564 = _35566;
                                        }
                                        float2 _26524 = (float2(_35564, _35569) / float2(2.0 * _35574)) + float2(0.5);
                                        _26524.y = 1.0 - _26524.y;
                                        float3 _26280 = float3(fast::clamp(_26119 + (_26524 * float2(0.03125)), _26184, _26190), _26169);
                                        float _35584;
                                        do
                                        {
                                            if (_35579 == 0)
                                            {
                                                _35584 = _3142.sample_compare(_3142Smplr, _26280.xy, _26169);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35579 == 1)
                                                {
                                                    _35584 = _3153.sample_compare(_3153Smplr, _26280.xy, _26169);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35579 == 2)
                                                    {
                                                        _35584 = _3164.sample_compare(_3164Smplr, _26280.xy, _26169);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35579 == 3)
                                                        {
                                                            _35584 = _3175.sample_compare(_3175Smplr, _26280.xy, _26169);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35579 == 4)
                                                            {
                                                                _35584 = _3186.sample_compare(_3186Smplr, _26280.xy, _26169);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35584 = _3193.sample_compare(_3193Smplr, _26280.xy, _26169);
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
                                        _26284 = _35563 + _35584;
                                    }
                                    _35601 = _35563 / float(_26210);
                                    break;
                                } while(false);
                                if (_35601 <= 0.0)
                                {
                                    _35728 = _35203;
                                    _35727 = _35200;
                                    break;
                                }
                                bool _25977 = !_25940;
                                bool _25983;
                                if (_25977)
                                {
                                    _25983 = _377._m19 != 0;
                                }
                                else
                                {
                                    _25983 = _25977;
                                }
                                float _35714;
                                if (_25983)
                                {
                                    float _35681;
                                    do
                                    {
                                        float3 _26618 = fast::normalize(float3(dot(_25929, _4828._m4), dot(_25929, _4828._m5), dot(_25929, _4828._m3)));
                                        float2 _26631 = ((_26618.xy / float2(fast::max(_26618.z, 0.100000001490116119384765625))) * _5668) * _5668;
                                        float _26637 = length(_26631) / exp2(_5090.y);
                                        float _26739 = fast::clamp((_26637 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26739 <= 0.0)
                                        {
                                            _35681 = 1.0;
                                            break;
                                        }
                                        float3 _26746 = float3(_34907, 1.0);
                                        float4 _26748 = _1054.sample(_1054Smplr, _26746.xy, uint(rint(_26746.z)), level(_5090.y));
                                        float _26749 = _26748.w;
                                        float _26650 = 1.0 - _26749;
                                        float _26653 = _26739 * _26650;
                                        float _26670 = fast::clamp(ceil(((_26637 * _26653) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                        float3 _26687 = float3((_26631 * _26653) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _26650) / float3(_26670);
                                        float _35676;
                                        float3 _35679;
                                        _35679 = float3(_34907, _26749);
                                        _35676 = 0.0;
                                        int _35675 = 0;
                                        for (;;)
                                        {
                                            bool _26699 = _35675 < int(_26670);
                                            bool _26705;
                                            if (_26699)
                                            {
                                                _26705 = (_35676 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26705 = _26699;
                                            }
                                            if (_26705)
                                            {
                                                float3 _26709 = _35679 + _26687;
                                                float3 _26756 = float3(_26709.xy, 1.0);
                                                _35679 = _26709;
                                                _35676 = fast::max(_35676, _1054.sample(_1054Smplr, _26756.xy, uint(rint(_26756.z)), level(_5090.y)).w - _26709.z);
                                                _35675++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35681 = fast::clamp(1.0 - (_35676 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25990 = _35601 * _35681;
                                    if (_25990 <= 0.0)
                                    {
                                        _35728 = _35203;
                                        _35727 = _35200;
                                        break;
                                    }
                                    _35714 = _25990;
                                }
                                else
                                {
                                    _35714 = _35601;
                                }
                                _35728 = _35203 + ((_26049 * _35543) * _35714);
                                _35727 = _35200 + (((_26049 * _35714) * _34563.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25929 + _5081), _35187)), _35186.w));
                                break;
                            } while(false);
                            _36870 = _35728;
                            _36869 = _35727;
                        }
                        else
                        {
                            _36870 = _35203;
                            _36869 = _35200;
                        }
                    }
                    float3 _35254;
                    do
                    {
                        float4 _26879 = _1497.sample(_1497Smplr, _4828._m7);
                        float3 _26887 = ((_26879.xyz * 2.0) - float3(1.0)) * _377._m15;
                        float _26805 = length(_26887);
                        if (_26805 == 0.0)
                        {
                            _35254 = _35203;
                            break;
                        }
                        float _26831 = _26805 * ((dot(_4828._m3, fast::normalize(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz) * _26887)) < (-0.25)) ? 0.25 : 1.0);
                        if (_26831 == 0.0)
                        {
                            _35254 = _35203;
                            break;
                        }
                        float3 _26847 = (_4828._m0 * 0.0500000007450580596923828125) + float3(float(_377._m11) * 0.0005000000237487256526947021484375);
                        float3 _26902 = floor(_26847);
                        float3 _26905 = _26847 - _26902;
                        float3 _26913 = (_26905 * _26905) * (float3(3.0) - (_26905 * 2.0));
                        float3 _26987 = fract(_26902 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _26996 = _26987 + float3(dot(_26987, _26987.yxz + float3(19.1900005340576171875)));
                        float _26998 = _26996.x;
                        float _27000 = _26996.y;
                        float _27003 = _26996.z;
                        float3 _27030 = fract((_26902 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27039 = _27030 + float3(dot(_27030, _27030.yxz + float3(19.1900005340576171875)));
                        float _27041 = _27039.x;
                        float _27043 = _27039.y;
                        float _27046 = _27039.z;
                        float _26927 = _26913.x;
                        float3 _27073 = fract((_26902 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27082 = _27073 + float3(dot(_27073, _27073.yxz + float3(19.1900005340576171875)));
                        float _27084 = _27082.x;
                        float _27086 = _27082.y;
                        float _27089 = _27082.z;
                        float3 _27116 = fract((_26902 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27125 = _27116 + float3(dot(_27116, _27116.yxz + float3(19.1900005340576171875)));
                        float _27127 = _27125.x;
                        float _27129 = _27125.y;
                        float _27132 = _27125.z;
                        float _26945 = _26913.z;
                        float3 _27159 = fract((_26902 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27168 = _27159 + float3(dot(_27159, _27159.yxz + float3(19.1900005340576171875)));
                        float _27170 = _27168.x;
                        float _27172 = _27168.y;
                        float _27175 = _27168.z;
                        float3 _27202 = fract((_26902 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27211 = _27202 + float3(dot(_27202, _27202.yxz + float3(19.1900005340576171875)));
                        float _27213 = _27211.x;
                        float _27215 = _27211.y;
                        float _27218 = _27211.z;
                        float3 _27245 = fract((_26902 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27254 = _27245 + float3(dot(_27245, _27245.yxz + float3(19.1900005340576171875)));
                        float _27256 = _27254.x;
                        float _27258 = _27254.y;
                        float _27261 = _27254.z;
                        float3 _27288 = fract((_26902 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27297 = _27288 + float3(dot(_27288, _27288.yxz + float3(19.1900005340576171875)));
                        float _27299 = _27297.x;
                        float _27301 = _27297.y;
                        float _27304 = _27297.z;
                        float _26982 = mix(mix(mix(dot(_26905, float3(-1.0) + (fract(float3((_26998 + _27000) * _27003, (_26998 + _27003) * _27000, (_27000 + _27003) * _26998)) * 2.0)), dot(_26905 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_27041 + _27043) * _27046, (_27041 + _27046) * _27043, (_27043 + _27046) * _27041)) * 2.0)), _26927), mix(dot(_26905 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27084 + _27086) * _27089, (_27084 + _27089) * _27086, (_27086 + _27089) * _27084)) * 2.0)), dot(_26905 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27127 + _27129) * _27132, (_27127 + _27132) * _27129, (_27129 + _27132) * _27127)) * 2.0)), _26927), _26945), mix(mix(dot(_26905 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27170 + _27172) * _27175, (_27170 + _27175) * _27172, (_27172 + _27175) * _27170)) * 2.0)), dot(_26905 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27213 + _27215) * _27218, (_27213 + _27218) * _27215, (_27215 + _27218) * _27213)) * 2.0)), _26927), mix(dot(_26905 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_27256 + _27258) * _27261, (_27256 + _27261) * _27258, (_27258 + _27261) * _27256)) * 2.0)), dot(_26905 - float3(1.0), float3(-1.0) + (fract(float3((_27299 + _27301) * _27304, (_27299 + _27304) * _27301, (_27301 + _27304) * _27299)) * 2.0)), _26927), _26945), _26913.y);
                        _35254 = _35203 + fast::max(float3(0.0), ((_24807 + _35203) * _26831) * fast::clamp(powr(1.019999980926513671875 - abs(_26982), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _27354 = (_1078._m7 & 112) != int(0u);
                    bool _27358 = (_1078._m7 & 8) != int(0u);
                    bool _27361 = _1078._m14 != 0;
                    float _27499 = 1.0 - fast::clamp(_24334 * 0.001953125, 0.0, 1.0);
                    float3 _35256;
                    float3 _35257;
                    _35257 = _35254;
                    _35256 = _35200;
                    float3 _36883;
                    float3 _36884;
                    float _37039;
                    float _35404;
                    for (int _35255 = 0; _35255 < _377._m27; _35404 = _37039, _35257 = _36884, _35256 = _36883, _35255++)
                    {
                        float3 _27383 = fast::normalize(_377._m2 * float4(_377._m29[_35255]._m0.xyz, 0.0)).xyz;
                        float _27387 = dot(_27383, _35187);
                        float _35372;
                        if ((_27354 || _27358) || _27361)
                        {
                            _35372 = abs(_27387);
                        }
                        else
                        {
                            _35372 = fast::max(0.0, _27387);
                        }
                        if (_35372 <= 0.0)
                        {
                            _37039 = _35404;
                            _36884 = _35257;
                            _36883 = _35256;
                            continue;
                        }
                        float _35435;
                        if (_377._m29[_35255]._m5 > 0.0)
                        {
                            float _27543 = mix(1.0, _2586.sample(_2586Smplr, (((_4828._m0.xy + (_377._m41.xy * (_377._m41.z - _4828._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_35255]._m5 * fast::clamp(1.0 - ((_4828._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                            if (_27543 <= 0.0)
                            {
                                _37039 = _35404;
                                _36884 = _35257;
                                _36883 = _35256;
                                continue;
                            }
                            _35435 = _27543;
                        }
                        else
                        {
                            _35435 = 1.0;
                        }
                        float _35399;
                        do
                        {
                            if (_377._m29[_35255]._m3 == 0)
                            {
                                _35399 = 1.0;
                                break;
                            }
                            float2 _27595 = float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy);
                            bool _35391;
                            float _35400;
                            int _35375 = 0;
                            for (;;)
                            {
                                if (_35375 < _377._m29[_35255]._m3)
                                {
                                    int _27678 = _35375 / 4;
                                    int _27680 = spvSMod(_35375, 4);
                                    float4 _27696 = _377._m29[_35255]._m7[_35375] * float4(_4828._m0 + (_24753 * _377._m29[_35255]._m2[_27678][_27680]), 1.0);
                                    float _27699 = _27696.x * 0.5;
                                    float _27700 = _27699 + 0.5;
                                    float _27703 = _27696.y * 0.5;
                                    float _27704 = 0.5 - _27703;
                                    float _27706 = _27696.z;
                                    float3 _27707 = float3(_27700, _27704, _27706);
                                    float _27723 = _27595.x * 2.0;
                                    float _27724 = fast::min(fast::min(_27700, _27704), fast::min(0.5 - _27699, _27703 + 0.5)) - _27723;
                                    if ((isunordered(_27724, 0.0) || _27724 < 0.0))
                                    {
                                        _35375++;
                                        continue;
                                    }
                                    float _27772 = float(_377._m29[_35255]._m4 + _35375);
                                    int _35376;
                                    float _35377;
                                    _35377 = 0.0;
                                    _35376 = -1;
                                    float _35398;
                                    for (; _35376 <= 1; _35377 = _35398, _35376++)
                                    {
                                        _35398 = _35377;
                                        for (int _35396 = -1; _35396 <= 1; )
                                        {
                                            float4 _27799 = float4(_27707.xy + (float2(float(_35376), float(_35396)) * _27595), _27772, _27706);
                                            _35398 += _2702.sample_compare(_2702Smplr, _27799.xy, uint(rint(_27799.z)), _27706);
                                            _35396++;
                                            continue;
                                        }
                                    }
                                    float _27813 = _35377 * 0.111111111938953399658203125;
                                    int _27744 = _35375 + 1;
                                    bool _27750 = _377._m29[_35255]._m6 > 0.0;
                                    float _35378;
                                    if ((_27744 == _377._m29[_35255]._m3) && _27750)
                                    {
                                        _35378 = mix(1.0, _27813, fast::clamp(_27724 / _377._m29[_35255]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _35378 = _27813;
                                    }
                                    float _27620 = _27724 * 10.0;
                                    bool _27622 = _27620 < 1.0;
                                    bool _27629;
                                    if (_27622)
                                    {
                                        _27629 = _27744 < _377._m29[_35255]._m3;
                                    }
                                    else
                                    {
                                        _27629 = _27622;
                                    }
                                    float _35388;
                                    if (_27629)
                                    {
                                        float4 _27838 = _377._m29[_35255]._m7[_27744] * float4(_4828._m0 + (_24753 * _377._m29[_35255]._m2[_27744 / 4][spvSMod(_27744, 4)]), 1.0);
                                        float _27841 = _27838.x * 0.5;
                                        float _27842 = _27841 + 0.5;
                                        float _27845 = _27838.y * 0.5;
                                        float _27846 = 0.5 - _27845;
                                        float _27848 = _27838.z;
                                        float3 _27849 = float3(_27842, _27846, _27848);
                                        float _27866 = fast::min(fast::min(_27842, _27846), fast::min(0.5 - _27841, _27845 + 0.5)) - _27723;
                                        float _35389;
                                        if (_27866 >= 0.0)
                                        {
                                            float _27914 = float(_377._m29[_35255]._m4 + _27744);
                                            int _35383;
                                            float _35384;
                                            _35384 = 0.0;
                                            _35383 = -1;
                                            float _35395;
                                            for (; _35383 <= 1; _35384 = _35395, _35383++)
                                            {
                                                _35395 = _35384;
                                                for (int _35393 = -1; _35393 <= 1; )
                                                {
                                                    float4 _27941 = float4(_27849.xy + (float2(float(_35383), float(_35393)) * _27595), _27914, _27848);
                                                    _35395 += _2702.sample_compare(_2702Smplr, _27941.xy, uint(rint(_27941.z)), _27848);
                                                    _35393++;
                                                    continue;
                                                }
                                            }
                                            float _27955 = _35384 * 0.111111111938953399658203125;
                                            float _35385;
                                            if (((_35375 + 2) == _377._m29[_35255]._m3) && _27750)
                                            {
                                                _35385 = mix(1.0, _27955, fast::clamp(_27866 / _377._m29[_35255]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _35385 = _27955;
                                            }
                                            _35389 = mix(_35385, _35378, _27620);
                                        }
                                        else
                                        {
                                            float _35390;
                                            if (_27750)
                                            {
                                                _35390 = mix(1.0, _35378, _27620);
                                            }
                                            else
                                            {
                                                _35390 = _35378;
                                            }
                                            _35389 = _35390;
                                        }
                                        _35388 = _35389;
                                    }
                                    else
                                    {
                                        _35388 = _35378;
                                    }
                                    _35400 = _35388;
                                    _35391 = true;
                                    break;
                                }
                                else
                                {
                                    _35400 = _35404;
                                    _35391 = false;
                                    break;
                                }
                            }
                            if (_35391)
                            {
                                _35399 = _35400;
                                break;
                            }
                            _35399 = 1.0;
                            break;
                        } while(false);
                        float _27429 = _35435 * _35399;
                        if (_27429 <= 0.0)
                        {
                            _37039 = _35399;
                            _36884 = _35257;
                            _36883 = _35256;
                            continue;
                        }
                        bool _27435 = !_27361;
                        bool _27441;
                        if (_27435)
                        {
                            _27441 = _377._m19 != 0;
                        }
                        else
                        {
                            _27441 = _27435;
                        }
                        bool _27447;
                        if (_27441)
                        {
                            _27447 = _5668 != 0.0;
                        }
                        else
                        {
                            _27447 = _27441;
                        }
                        float _35533;
                        if (_27447 && (_27499 > 0.0))
                        {
                            float _35488;
                            do
                            {
                                float3 _27993 = fast::normalize(float3(dot(_27383, _4828._m4), dot(_27383, _4828._m5), dot(_27383, _4828._m3)));
                                float2 _28006 = ((_27993.xy / float2(fast::max(_27993.z, 0.100000001490116119384765625))) * _5668) * _5668;
                                float _28012 = length(_28006) / exp2(_5090.y);
                                float _28114 = fast::clamp((_28012 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_28114 <= 0.0)
                                {
                                    _35488 = 1.0;
                                    break;
                                }
                                float3 _28121 = float3(_34907, 1.0);
                                float4 _28123 = _1054.sample(_1054Smplr, _28121.xy, uint(rint(_28121.z)), level(_5090.y));
                                float _28124 = _28123.w;
                                float _28025 = 1.0 - _28124;
                                float _28028 = _28114 * _28025;
                                float _28045 = fast::clamp(ceil(((_28012 * _28028) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                float3 _28062 = float3((_28006 * _28028) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _28025) / float3(_28045);
                                float _35483;
                                float3 _35486;
                                _35486 = float3(_34907, _28124);
                                _35483 = 0.0;
                                int _35482 = 0;
                                for (;;)
                                {
                                    bool _28074 = _35482 < int(_28045);
                                    bool _28080;
                                    if (_28074)
                                    {
                                        _28080 = (_35483 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _28080 = _28074;
                                    }
                                    if (_28080)
                                    {
                                        float3 _28084 = _35486 + _28062;
                                        float3 _28131 = float3(_28084.xy, 1.0);
                                        _35486 = _28084;
                                        _35483 = fast::max(_35483, _1054.sample(_1054Smplr, _28131.xy, uint(rint(_28131.z)), level(_5090.y)).w - _28084.z);
                                        _35482++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _35488 = fast::clamp(1.0 - (_35483 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _27459 = _27429 * mix(1.0, _35488, _27499);
                            if (_27459 <= 0.0)
                            {
                                _37039 = _35399;
                                _36884 = _35257;
                                _36883 = _35256;
                                continue;
                            }
                            _35533 = _27459;
                        }
                        else
                        {
                            _35533 = _27429;
                        }
                        float3 _28154 = (_377._m29[_35255]._m1.xyz * _377._m29[_35255]._m1.w) * _377._m13;
                        float3 _28167 = powr(fast::max(mix(float3(dot(_28154, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28154, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _37039 = _35399;
                        _36884 = _35257 + ((_28167 * _35372) * _35533);
                        _36883 = _35256 + (((_28167 * _35533) * _34563.xyz) * powr(fast::max(0.0, dot(fast::normalize(_27383 + _5081), _35187)), _35186.w));
                    }
                    _35264 = _35256;
                    _35259 = _35257;
                    _35258 = _24807;
                }
                else
                {
                    _35264 = float3(0.0);
                    _35259 = float3(0.0);
                    _35258 = float3(0.0);
                }
                float3 _35273;
                float3 _35274;
                float3 _35275;
                if (_24336 > 0.0)
                {
                    float3 _24374 = float3(_24336);
                    bool _28219;
                    if (_5020)
                    {
                        _28219 = (_1078._m7 & 120) == 0;
                    }
                    else
                    {
                        _28219 = _5020;
                    }
                    float3 _28222 = fast::normalize(_4828._m1);
                    float3 _35261;
                    _35261 = float3(0.0);
                    float3 _36885;
                    for (int _35260 = 0; _35260 < _377._m27; _35261 = _36885, _35260++)
                    {
                        float _28235 = dot(_377._m29[_35260]._m0.xyz, _28222);
                        float _35350;
                        if (_28219)
                        {
                            _35350 = fast::max(0.0, _28235);
                        }
                        else
                        {
                            _35350 = abs(_28235);
                        }
                        if (_35350 <= 0.0)
                        {
                            _36885 = _35261;
                            continue;
                        }
                        float _35352;
                        if (_377._m29[_35260]._m5 > 0.0)
                        {
                            _35352 = mix(1.0, _2586.sample(_2586Smplr, (((_4828._m0.xy + (_377._m41.xy * (_377._m41.z - _4828._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_35260]._m5 * fast::clamp(1.0 - ((_4828._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _35352 = 1.0;
                        }
                        float _35365;
                        if (_35352 > 0.0)
                        {
                            float _35355;
                            do
                            {
                                int _28351 = _377._m29[_35260]._m3 - 1;
                                if (_28351 < 0)
                                {
                                    _35355 = 1.0;
                                    break;
                                }
                                float4 _28432 = _377._m29[_35260]._m7[_28351] * float4(_4828._m0 + (_28222 * _377._m29[_35260]._m2[_28351 / 4][spvSMod(_28351, 4)]), 1.0);
                                float _28435 = _28432.x * 0.5;
                                float _28436 = _28435 + 0.5;
                                float _28439 = _28432.y * 0.5;
                                float _28440 = 0.5 - _28439;
                                float _28442 = _28432.z;
                                float _28460 = fast::min(fast::min(_28436, _28440), fast::min(0.5 - _28435, _28439 + 0.5)) - ((float2(1.0) / float2(int3(_2702.get_width(), _2702.get_height(), _2702.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_28460, 0.0) || _28460 < 0.0))
                                {
                                    _35355 = 1.0;
                                    break;
                                }
                                float4 _28387 = float4(_28436, _28440, float(_377._m29[_35260]._m4 + _28351), _28442);
                                float _28389 = _2702.sample_compare(_2702Smplr, _28387.xy, uint(rint(_28387.z)), _28442);
                                float _35354;
                                if (_377._m29[_35260]._m6 > 0.0)
                                {
                                    _35354 = mix(1.0, _28389, fast::clamp(_28460 / _377._m29[_35260]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35354 = _28389;
                                }
                                _35355 = _35354;
                                break;
                            } while(false);
                            _35365 = _35352 * _35355;
                        }
                        else
                        {
                            _35365 = _35352;
                        }
                        float3 _28482 = (_377._m29[_35260]._m1.xyz * _377._m29[_35260]._m1.w) * _377._m13;
                        _36885 = _35261 + ((powr(fast::max(mix(float3(dot(_28482, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28482, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35350) * _35365);
                    }
                    _35275 = mix(_35258, _4828._m9, _24374);
                    _35274 = mix(_35259, _4828._m10 + _35261, _24374);
                    _35273 = _35264 * (1.0 - _24336);
                }
                else
                {
                    _35275 = _35258;
                    _35274 = _35259;
                    _35273 = _35264;
                }
                float4 _5480 = out.m_4860;
                float3 _28516 = powr(fast::max((powr(fast::max(_5480.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _35275 + _35274, float3(_1078._m19))) + (_35273 * _1078._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4860.x = _28516.x;
                out.m_4860.y = _28516.y;
                out.m_4860.z = _28516.z;
            }
            if ((_1078._m14 & 262144) == 262144)
            {
                float4 _5505 = out.m_4860;
                float3 _5507 = _5505.xyz + (_34934.xyz * _1078._m20);
                out.m_4860.x = _5507.x;
                out.m_4860.y = _5507.y;
                out.m_4860.z = _5507.z;
            }
            float4 _5515 = out.m_4860;
            float4 _35348;
            do
            {
                float _28644 = _377._m6.w * _377._m34;
                float3 _28718 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
                float3 _28719 = -_28718;
                float _28671 = _28719.z;
                float _28675 = fast::min(_28671, _4828._m0.z);
                float _28679 = fast::max(_28671, _4828._m0.z);
                float _28682 = _28679 - _28675;
                float _35325;
                if (_28682 > 1.0)
                {
                    _35325 = ((fast::min(_28679, _377._m35) - fast::min(_28675, _377._m35)) + (_377._m37 * (exp((-fast::max(fast::max(_28675, _377._m35) - _377._m35, 0.0)) / _377._m37) - exp((-fast::max(fast::max(_28679, _377._m35) - _377._m35, 0.0)) / _377._m37)))) / _28682;
                }
                else
                {
                    _35325 = exp((-fast::max((0.5 * (_28675 + _28679)) - _377._m35, 0.0)) / _377._m37);
                }
                float _28658 = _28644 * smoothstep(_377._m7.x, fast::max(_377._m7.y, _377._m7.x + 1.0), _5085 * mix(_35325, 1.0, _377._m36));
                float _35330;
                do
                {
                    if (_377._m6.w <= 0.0)
                    {
                        _35330 = 0.0;
                        break;
                    }
                    float _35326;
                    do
                    {
                        if (_377._m28.y <= 0.0)
                        {
                            _35326 = 0.0;
                            break;
                        }
                        _35326 = smoothstep(_377._m28.x, fast::max(_377._m28.y, _377._m28.x + 1.0), distance(_28719, _4828._m0));
                        break;
                    } while(false);
                    float _35329;
                    do
                    {
                        if (_377._m7.w <= 0.0)
                        {
                            _35329 = 0.0;
                            break;
                        }
                        float _35328;
                        _35328 = 0.0;
                        for (int _35327 = 0; _35327 < 16; )
                        {
                            float2 _28886 = mix(_28719.xy, _4828._m0.xy, float2((float(_35327) + 0.5) * 0.0625));
                            float2 _28897 = fast::min(_28886 - _377._m8.xy, _377._m8.zw - _28886);
                            _35328 += (1.0 - smoothstep(0.0, _377._m7.w, fast::min(_28897.x, _28897.y)));
                            _35327++;
                            continue;
                        }
                        _35329 = 1.0 - exp(-(((_35328 * 0.375) * distance(_28719.xy, _4828._m0.xy)) / _377._m7.w));
                        break;
                    } while(false);
                    _35330 = _377._m6.w * fast::max(_35326, _35329);
                    break;
                } while(false);
                float _35337;
                if ((_1078._m14 & 16777216) == 16777216)
                {
                    _35337 = 1.0 - smoothstep(_1078._m24, _1078._m25, _5085);
                }
                else
                {
                    _35337 = 1.0;
                }
                if ((_1078._m14 & 67108864) == 67108864)
                {
                    float3 _28558 = mix(_5515.xyz, _377._m6.xyz, float3(_28658));
                    float4 _34805;
                    _34805.x = _28558.x;
                    _34805.y = _28558.y;
                    _34805.z = _28558.z;
                    float3 _28937 = fast::normalize(_4828._m0 + _28718);
                    float4 _28971 = _949.sample(_949Smplr, float3(-_28937.x, _28937.yz));
                    float _28994 = fast::max(dot(_28937, _377._m31.xyz), 0.0);
                    float _28998 = 1.0 - abs(_28937.z);
                    float _35343;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _35343 = 0.0;
                            break;
                        }
                        float3 _29053 = fast::normalize(_28937);
                        float _29055 = _29053.z;
                        float _35342;
                        if (_29055 > 0.0)
                        {
                            _35342 = fast::clamp((fast::max(_377._m35 - _28671, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_28671, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_29055 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35342 = 1.0;
                        }
                        _35343 = (_28644 * (1.0 - smoothstep(0.0, _377._m7.z, _29055))) * mix(_35342, 1.0, _377._m36);
                        break;
                    } while(false);
                    _35348 = float4(mix(_34805.xyz, mix((_28971.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_28994 * _28994) * _28994) * _28994) * _28998) * _28998) + (0.5 * powr(_28994, 64.0)))), _377._m6.xyz, float3(fast::max(_35343, _377._m6.w * _377._m30.w))), float3(_35330)), _5515.w * _35337);
                    break;
                }
                float4 _35349;
                if (_1078._m26 < 0.0)
                {
                    float3 _28595 = mix(_5515.xyz, _377._m6.xyz, float3(_28658));
                    float4 _34827 = _5515;
                    _34827.x = _28595.x;
                    _34827.y = _28595.y;
                    _34827.z = _28595.z;
                    float3 _29138 = fast::normalize(_4828._m0 + _28718);
                    float4 _29172 = _949.sample(_949Smplr, float3(-_29138.x, _29138.yz));
                    float _29195 = fast::max(dot(_29138, _377._m31.xyz), 0.0);
                    float _29199 = 1.0 - abs(_29138.z);
                    float _35339;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _35339 = 0.0;
                            break;
                        }
                        float3 _29254 = fast::normalize(_29138);
                        float _29256 = _29254.z;
                        float _35338;
                        if (_29256 > 0.0)
                        {
                            _35338 = fast::clamp((fast::max(_377._m35 - _28671, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_28671, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_29256 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35338 = 1.0;
                        }
                        _35339 = (_28644 * (1.0 - smoothstep(0.0, _377._m7.z, _29256))) * mix(_35338, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _28608 = mix(_34827.xyz, mix((_29172.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_29195 * _29195) * _29195) * _29195) * _29199) * _29199) + (0.5 * powr(_29195, 64.0)))), _377._m6.xyz, float3(fast::max(_35339, _377._m6.w * _377._m30.w))), float3(_35330));
                    float4 _34840 = _34827;
                    _34840.x = _28608.x;
                    _34840.y = _28608.y;
                    _34840.z = _28608.z;
                    _35349 = _34840;
                }
                else
                {
                    _35349 = mix(float4(_1078._m26, _1078._m26, _1078._m26, _1078._m27), _5515, float4(((1.0 - _28658) * (1.0 - _35330)) * _35337));
                }
                _35348 = _35349;
                break;
            } while(false);
            out.m_4860 = _35348;
        }
        if (_377._m26 == 1)
        {
            float3 _36244;
            do
            {
                int3 _29383 = clamp(int3(floor(((_4828._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                int _29410 = (((((_29383.z * int(_377._m5._m3.y)) + _29383.y) * int(_377._m5._m3.x)) + _29383.x) * 2) + 1;
                if (_1423._m0[_29410] < 3)
                {
                    _36244 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1423._m0[_29410] < 6)
                    {
                        _36244 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1423._m0[_29410] < 9)
                        {
                            _36244 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _36244 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4860.x = _36244.x;
            out.m_4860.y = _36244.y;
            out.m_4860.z = _36244.z;
        }
        break;
    } while(false);
    return out;
}


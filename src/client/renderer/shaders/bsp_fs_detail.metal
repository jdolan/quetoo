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

struct _1428
{
    int _m0[1];
};

struct _1445
{
    int _m0[1];
};

struct _3961
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3963
{
    int _m0;
    _3961 _m1[1];
};

struct _3993
{
    int _m0;
    _3961 _m1[1];
};

struct _4000
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _34873 = {};
constant float3 _34877 = {};
constant float4 _34887 = {};
constant float4 _37687 = {};

constant spvUnsafeArray<float2, 16> _3414 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_4867 [[color(0)]];
    float m_5013 [[color(1)]];
};

struct main0_in
{
    float3 m_4835_m0 [[user(locn0)]];
    float3 m_4835_m1 [[user(locn1)]];
    float3 m_4835_m2 [[user(locn2)]];
    float3 m_4835_m3 [[user(locn3)]];
    float3 m_4835_m4 [[user(locn4)]];
    float3 m_4835_m5 [[user(locn5)]];
    float2 m_4835_m6 [[user(locn6)]];
    float3 m_4835_m7 [[user(locn7)]];
    float4 m_4835_m8 [[user(locn8)]];
    float3 m_4835_m9 [[user(locn9)]];
    float3 m_4835_m10 [[user(locn10)]];
    float m_4835_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _375& _377 [[buffer(0)]], constant _4000& _4002 [[buffer(1)]], constant _1076& _1078 [[buffer(2)]], const device _3963& _3965 [[buffer(3)]], const device _3993& _3995 [[buffer(4)]], const device _1428& _1430 [[buffer(5)]], const device _1445& _1447 [[buffer(6)]], texture2d_array<float> _1054 [[texture(0)]], depth2d<float> _3149 [[texture(1)]], depth2d<float> _3160 [[texture(2)]], depth2d<float> _3171 [[texture(3)]], depth2d<float> _3182 [[texture(4)]], depth2d<float> _3193 [[texture(5)]], depth2d<float> _3200 [[texture(6)]], texture3d<float> _1504 [[texture(7)]], texture3d<float> _1519 [[texture(8)]], texturecube<float> _949 [[texture(9)]], texture2d<float> _1240 [[texture(10)]], texture2d<float> _1244 [[texture(11)]], texture2d<float> _4832 [[texture(12)]], texture2d_array<float> _5069 [[texture(13)]], depth2d_array<float> _2709 [[texture(14)]], texture2d<float> _2593 [[texture(15)]], sampler _1054Smplr [[sampler(0)]], sampler _3149Smplr [[sampler(1)]], sampler _3160Smplr [[sampler(2)]], sampler _3171Smplr [[sampler(3)]], sampler _3182Smplr [[sampler(4)]], sampler _3193Smplr [[sampler(5)]], sampler _3200Smplr [[sampler(6)]], sampler _1504Smplr [[sampler(7)]], sampler _1519Smplr [[sampler(8)]], sampler _949Smplr [[sampler(9)]], sampler _1240Smplr [[sampler(10)]], sampler _1244Smplr [[sampler(11)]], sampler _4832Smplr [[sampler(12)]], sampler _5069Smplr [[sampler(13)]], sampler _2709Smplr [[sampler(14)]], sampler _2593Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _291 _4835 = {};
    _4835._m0 = in.m_4835_m0;
    _4835._m1 = in.m_4835_m1;
    _4835._m2 = in.m_4835_m2;
    _4835._m3 = in.m_4835_m3;
    _4835._m4 = in.m_4835_m4;
    _4835._m5 = in.m_4835_m5;
    _4835._m6 = in.m_4835_m6;
    _4835._m7 = in.m_4835_m7;
    _4835._m8 = in.m_4835_m8;
    _4835._m9 = in.m_4835_m9;
    _4835._m10 = in.m_4835_m10;
    _4835._m11 = in.m_4835_m11;
    do
    {
        out.m_5013 = gl_FragCoord.z;
        if (_377._m25 != 0)
        {
            out.m_4867 = float4(1.0);
            break;
        }
        bool _5027 = _1078._m14 == 0;
        bool _5035;
        if (_5027)
        {
            _5035 = (_1078._m7 & 24576) != 0;
        }
        else
        {
            _5035 = _5027;
        }
        bool _5042;
        if (_5035)
        {
            _5042 = (_1078._m7 & 112) == 0;
        }
        else
        {
            _5042 = _5035;
        }
        bool _5048;
        if (_5042)
        {
            _5048 = _4002._m2 >= 0;
        }
        else
        {
            _5048 = _5042;
        }
        if (_5048)
        {
            float2 _5059 = gl_FragCoord.xy / float2(_377._m0.zw);
            float2 _36884;
            if (_4002._m3 != 0)
            {
                float2 _31260 = _5059;
                _31260.x = 1.0 - _5059.x;
                _36884 = _31260;
            }
            else
            {
                _36884 = _5059;
            }
            float3 _5077 = float3(_36884, float(_4002._m2));
            out.m_4867 = float4(_5069.sample(_5069Smplr, _5077.xy, uint(rint(_5077.z))).xyz, 1.0);
            break;
        }
        float _5674;
        float3 _5088 = fast::normalize(-_4835._m2);
        float _5092 = length(_4835._m2);
        float2 _5097;
        _5097.x = _1054.calculate_clamped_lod(_1054Smplr, _4835._m6);
        _5097.y = _1054.calculate_unclamped_lod(_1054Smplr, _4835._m6);
        float2 _34925;
        do
        {
            _5674 = _1078._m12;
            if (_5674 == 0.0)
            {
                _34925 = _4835._m6;
                break;
            }
            float _5873 = 1.0 - fast::clamp((_5092 - _377._m17) * 0.001953125, 0.0, 1.0);
            if (_5873 <= 0.0)
            {
                _34925 = _4835._m6;
                break;
            }
            float3 _5706 = fast::normalize(_5088 * float3x3(_4835._m4, _4835._m5, _4835._m3));
            float2 _5719 = ((_5706.xy / float2(fast::max(_5706.z, 0.100000001490116119384765625))) * _5674) * _5674;
            float _5725 = length(_5719) / exp2(_5097.y);
            float _5729 = fast::clamp((_5725 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _5873;
            if (_5729 <= 0.0)
            {
                _34925 = _4835._m6;
                break;
            }
            float _5749 = fast::clamp(ceil(((_5725 * _5729) * 2.0) * _377._m20), 1.0, 64.0 * _377._m20);
            float2 _5759 = (_5719 * _5729) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy));
            float2 _5762 = _5759 / float2(_5749);
            float _5764 = 1.0 / _5749;
            float2 _5774 = _4835._m6 + (_5759 * (1.0 - _1078._m13));
            float3 _5898 = float3(_5774, 1.0);
            float _5891 = 1.0 - _1054.sample(_1054Smplr, _5898.xy, uint(rint(_5898.z)), level(_5097.y)).w;
            float _34911;
            float _34912;
            float _34915;
            float _34917;
            float2 _34921;
            float2 _34923;
            float2 _34923_copy;
            _34923 = _5774;
            _34921 = _5774;
            _34917 = 0.0;
            _34915 = _5891;
            _34912 = _5891;
            _34911 = 0.0;
            for (int _34910 = 0; (_34910 < int(_5749)) && (_34911 < _34912); )
            {
                float2 _5798 = _34923 - _5762;
                float3 _5916 = float3(_5798, 1.0);
                _34923_copy = _34923;
                _34923 = _5798;
                _34921 = _34923_copy;
                _34917 = _34911;
                _34915 = _34912;
                _34912 = 1.0 - _1054.sample(_1054Smplr, _5916.xy, uint(rint(_5916.z)), level(_5097.y)).w;
                _34911 += _5764;
                _34910++;
                continue;
            }
            float _34914;
            float _34916;
            float _34918;
            float _34919;
            float2 _34920;
            float2 _34922;
            _34922 = _34923;
            _34920 = _34921;
            _34919 = _34911;
            _34918 = _34912;
            _34916 = _34917;
            _34914 = _34915;
            for (int _34913 = 0; _34913 < _377._m22; )
            {
                float2 _5819 = _34920 + _34922;
                float2 _5820 = _5819 * 0.5;
                float _5823 = _34916 + _34919;
                float _5824 = _5823 * 0.5;
                float3 _5934 = float3(_5820, 1.0);
                float _5927 = 1.0 - _1054.sample(_1054Smplr, _5934.xy, uint(rint(_5934.z)), level(_5097.y)).w;
                bool _5831 = _5824 < _5927;
                bool2 _37689 = bool2(_5831);
                _34922 = select(_5820, _34922, _37689);
                _34920 = select(_34920, _5820, _37689);
                _34919 = _5831 ? _34919 : _5824;
                _34918 = _5831 ? _34918 : _5927;
                _34916 = _5831 ? _5824 : _34916;
                _34914 = _5831 ? _5927 : _34914;
                _34913++;
                continue;
            }
            float _5847 = _34914 - _34916;
            _34925 = mix(_34920, _34922, float2(fast::clamp(_5847 / fast::max(_5847 - (_34918 - _34919), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5027)
        {
            float3 _5944 = float3(_34925, 0.0);
            float4 _5945 = _1054.sample(_1054Smplr, _5944.xy, uint(rint(_5944.z)));
            float4 _35999;
            if (_377._m26 == 2)
            {
                float3 _35997;
                do
                {
                    int3 _6005 = clamp(int3(floor(((_4835._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _6032 = (((((_6005.z * int(_377._m5._m3.y)) + _6005.y) * int(_377._m5._m3.x)) + _6005.x) * 2) + 1;
                    if (_1430._m0[_6032] < 3)
                    {
                        _35997 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1430._m0[_6032] < 6)
                        {
                            _35997 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1430._m0[_6032] < 9)
                            {
                                _35997 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _35997 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5954 = _35997 * (0.5 + dot(_5945.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _31266 = _5945;
                _31266.x = _5954.x;
                _31266.y = _5954.y;
                _31266.z = _5954.z;
                _35999 = _31266;
            }
            else
            {
                _35999 = _5945;
            }
            out.m_4867 = _35999;
            out.m_4867 *= _4835._m8;
            float _6051 = _5092 - _377._m17;
            float _6053 = fast::clamp(_6051 * 0.0078125, 0.0, 1.0);
            float3 _36113;
            float3 _36114;
            float3 _36119;
            float4 _36134;
            float3 _36138;
            if (_6053 < 1.0)
            {
                float4 _36040;
                float3 _36041;
                if ((_1078._m14 & 131072) == 131072)
                {
                    _36041 = fast::normalize(_4835._m3);
                    _36040 = float4(_35999.xyz, powr(1.0 + _1078._m11, 4.0));
                }
                else
                {
                    float3 _6185 = float3(_34925, 1.0);
                    float4 _6186 = _1054.sample(_1054Smplr, _6185.xy, uint(rint(_6185.z)));
                    float3 _6196 = float3(_1078._m9, _1078._m9, 1.0);
                    float3 _6221 = float3(_34925, 2.0);
                    float4 _6222 = _1054.sample(_1054Smplr, _6221.xy, uint(rint(_6221.z)));
                    float3 _6227 = _6222.xyz * _1078._m10;
                    float4 _31272;
                    _31272.x = _6227.x;
                    _31272.y = _6227.y;
                    _31272.z = _6227.z;
                    float2 _6254;
                    _6254.x = _1054.calculate_clamped_lod(_1054Smplr, _34925);
                    _6254.y = _1054.calculate_unclamped_lod(_1054Smplr, _34925);
                    float _6276 = powr(1.0 + (_1078._m11 * _6222.w), 4.0);
                    float4 _36039;
                    if ((_1078._m7 & 65536) != int(0u))
                    {
                        float3 _6294 = _31272.xyz * powr((_6276 + 8.0) / (powr(1.0 + _1078._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _31279;
                        _31279.x = _6294.x;
                        _31279.y = _6294.y;
                        _31279.z = _6294.z;
                        _36039 = _31279;
                    }
                    else
                    {
                        _36039 = _31272;
                    }
                    float4 _31285 = _36039;
                    _31285.w = _6276 * fast::min(1.0 / (1.0 + (_6276 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _6185.xy, uint(rint(_6185.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6196), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6276 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _6185.xy, uint(rint(_6185.z)), level(fast::max(1.0, _6254.x))).xyz * 2.0) - float3(1.0)) * _6196), 0.0, 1.0)) - 1.0))));
                    _36041 = fast::normalize(float3x3(_4835._m4, _4835._m5, _4835._m3) * (((_6186.xyz * 2.0) - float3(1.0)) * _6196));
                    _36040 = _31285;
                }
                float3 _6353 = powr(fast::max(_36040.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _31287 = _36040;
                _31287.x = _6353.x;
                _31287.y = _6353.y;
                _31287.z = _6353.z;
                float _6361 = fract(sin(dot(_4835._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6065 = sin(_6361);
                float _6067 = cos(_6361);
                float3 _6476 = fast::normalize(_4835._m1);
                float _6497 = 0.5 * _6476.z;
                float4 _6535 = _1519.sample(_1519Smplr, _4835._m7);
                float4 _6542 = _1519.sample(_1519Smplr, _4835._m7);
                float _6507 = fast::max(0.25, _6535.y) * (1.0 - (_6542.x * _377._m16));
                float3 _36044;
                _36044 = float3(0.0);
                for (int _36043 = 0; _36043 < _377._m27; )
                {
                    float3 _6595 = (_377._m29[_36043]._m1.xyz * _377._m29[_36043]._m1.w) * _377._m13;
                    _36044 += (powr(fast::max(mix(float3(dot(_6595, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6595, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_36043]._m0.z, 0.0));
                    _36043++;
                    continue;
                }
                float3 _6530 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _6476, level(6.0)).xyz, float3(2.0)) * float3(_377._m12)) * _6507, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6497)) + (((_36044 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6507), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6497));
                float3 _36056;
                float3 _36059;
                if (_377._m23 == 0)
                {
                    int3 _6636 = clamp(int3(floor(((_4835._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _6657 = ((((_6636.z * int(_377._m5._m3.y)) + _6636.y) * int(_377._m5._m3.x)) + _6636.x) * 2;
                    int _6663 = _6657 + 1;
                    float3 _36057;
                    float3 _36060;
                    _36060 = float3(0.0);
                    _36057 = float3(0.0);
                    float3 _36852;
                    float3 _36853;
                    for (int _36045 = 0; _36045 < _1430._m0[_6663]; _36060 = _36853, _36057 = _36852, _36045++)
                    {
                        int _6406 = _1430._m0[_6657] + _36045;
                        do
                        {
                            float3 _6703 = _3965._m1[_1447._m0[_6406]]._m0.xyz - _4835._m0;
                            float _6712 = fast::clamp(1.0 - (length(_6703) / _3965._m1[_1447._m0[_6406]]._m0.w), 0.0, 1.0);
                            if (_6712 <= 0.0)
                            {
                                _36853 = _36060;
                                _36852 = _36057;
                                break;
                            }
                            float3 _6726 = fast::normalize(_377._m2 * float4(_6703, 0.0)).xyz;
                            bool _6737 = _1078._m14 != 0;
                            float _6741 = dot(_6726, _36041);
                            float _36668;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _6737)
                            {
                                _36668 = abs(_6741);
                            }
                            else
                            {
                                _36668 = fast::max(0.0, _6741);
                            }
                            if ((_6712 * _36668) <= 0.0)
                            {
                                _36853 = _36060;
                                _36852 = _36057;
                                break;
                            }
                            float3 _6833 = (_3965._m1[_1447._m0[_6406]]._m1.xyz * _3965._m1[_1447._m0[_6406]]._m1.w) * _377._m13;
                            float3 _6846 = powr(fast::max(mix(float3(dot(_6833, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6833, float3(_377._m14)) * _6712, float3(0.0)), float3(2.2000000476837158203125));
                            float _36726;
                            do
                            {
                                if (_3965._m1[_1447._m0[_6406]]._m2.x < 0.0)
                                {
                                    _36726 = 1.0;
                                    break;
                                }
                                float2 _6909 = float2(int2(_3149.get_width(), _3149.get_height()));
                                float2 _6916 = _3965._m1[_1447._m0[_6406]]._m2 / _6909;
                                float3 _6926 = _4835._m0 - _3965._m1[_1447._m0[_6406]]._m0.xyz;
                                float _6938 = ((_3965._m1[_1447._m0[_6406]]._m0.w * 3.0) * (length(_6926) / _3965._m1[_1447._m0[_6406]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6960 = (_4835._m0 + ((_4835._m1 * _6938) * (1.0 - fast::max(dot(_4835._m1, fast::normalize(-_6926)), 0.0)))) - _3965._m1[_1447._m0[_6406]]._m0.xyz;
                                float _6966 = length(_6960) / _3965._m1[_1447._m0[_6406]]._m0.w;
                                float3 _7097 = abs(_6960);
                                float _7099 = _7097.x;
                                float _7101 = _7097.y;
                                bool _7102 = _7099 >= _7101;
                                bool _7110;
                                if (_7102)
                                {
                                    _7110 = _7099 >= _7097.z;
                                }
                                else
                                {
                                    _7110 = _7102;
                                }
                                int _36671;
                                if (_7110)
                                {
                                    _36671 = (_6960.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7136 = _7101 >= _7099;
                                    bool _7144;
                                    if (_7136)
                                    {
                                        _7144 = _7101 >= _7097.z;
                                    }
                                    else
                                    {
                                        _7144 = _7136;
                                    }
                                    int _36673;
                                    if (_7144)
                                    {
                                        _36673 = (_6960.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36673 = (_6960.z > 0.0) ? 4 : 5;
                                    }
                                    _36671 = _36673;
                                }
                                float3 _36676;
                                float3 _36681;
                                if (_36671 == 0)
                                {
                                    _36681 = float3(0.0, -1.0, 0.0);
                                    _36676 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36677;
                                    float3 _36682;
                                    if (_36671 == 1)
                                    {
                                        _36682 = float3(0.0, -1.0, 0.0);
                                        _36677 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36678;
                                        float3 _36683;
                                        if (_36671 == 2)
                                        {
                                            _36683 = float3(0.0, 0.0, 1.0);
                                            _36678 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7208 = _36671 == 3;
                                            float3 _36679;
                                            if (_7208)
                                            {
                                                _36679 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36679 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36671 == 4));
                                            }
                                            _36683 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7208));
                                            _36678 = _36679;
                                        }
                                        _36682 = _36683;
                                        _36677 = _36678;
                                    }
                                    _36681 = _36682;
                                    _36676 = _36677;
                                }
                                float2 _6978 = float2(0.5) / _6909;
                                float2 _6981 = _6916 + _6978;
                                float2 _6987 = (_6916 + float2(0.03125)) - _6978;
                                float _6994 = _6712 * fast::clamp(1.0 - (_5092 * 0.00048828125), 0.0, 1.0);
                                int _36686;
                                if (_6994 > 0.300000011920928955078125)
                                {
                                    _36686 = 1;
                                }
                                else
                                {
                                    _36686 = (_6994 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7007 = max(1, (_377._m18 / _36686));
                                float _36688;
                                _36688 = 0.0;
                                float _7081;
                                for (int _36687 = 0; _36687 < _7007; _36688 = _7081, _36687++)
                                {
                                    float3 _7053 = _6960 + (((_36676 * ((_6067 * _3414[_36687].x) - (_6065 * _3414[_36687].y))) - (_36681 * ((_6065 * _3414[_36687].x) + (_6067 * _3414[_36687].y)))) * _6938);
                                    float3 _7225 = abs(_7053);
                                    float _7227 = _7225.x;
                                    float _7229 = _7225.y;
                                    bool _7230 = _7227 >= _7229;
                                    bool _7238;
                                    if (_7230)
                                    {
                                        _7238 = _7227 >= _7225.z;
                                    }
                                    else
                                    {
                                        _7238 = _7230;
                                    }
                                    float _36689;
                                    float _36694;
                                    float _36699;
                                    int _36704;
                                    if (_7238)
                                    {
                                        bool _7244 = _7053.x > 0.0;
                                        float _36690;
                                        if (_7244)
                                        {
                                            _36690 = -_7053.z;
                                        }
                                        else
                                        {
                                            _36690 = _7053.z;
                                        }
                                        _36704 = _7244 ? 0 : 1;
                                        _36699 = _7227;
                                        _36694 = -_7053.y;
                                        _36689 = _36690;
                                    }
                                    else
                                    {
                                        bool _7264 = _7229 >= _7227;
                                        bool _7272;
                                        if (_7264)
                                        {
                                            _7272 = _7229 >= _7225.z;
                                        }
                                        else
                                        {
                                            _7272 = _7264;
                                        }
                                        float _36691;
                                        float _36696;
                                        float _36701;
                                        int _36706;
                                        if (_7272)
                                        {
                                            bool _7278 = _7053.y > 0.0;
                                            float _36697;
                                            if (_7278)
                                            {
                                                _36697 = _7053.z;
                                            }
                                            else
                                            {
                                                _36697 = -_7053.z;
                                            }
                                            _36706 = _7278 ? 2 : 3;
                                            _36701 = _7229;
                                            _36696 = _36697;
                                            _36691 = _7053.x;
                                        }
                                        else
                                        {
                                            bool _7296 = _7053.z > 0.0;
                                            float _36693;
                                            if (_7296)
                                            {
                                                _36693 = _7053.x;
                                            }
                                            else
                                            {
                                                _36693 = -_7053.x;
                                            }
                                            _36706 = _7296 ? 4 : 5;
                                            _36701 = _7225.z;
                                            _36696 = -_7053.y;
                                            _36691 = _36693;
                                        }
                                        _36704 = _36706;
                                        _36699 = _36701;
                                        _36694 = _36696;
                                        _36689 = _36691;
                                    }
                                    float2 _7321 = (float2(_36689, _36694) / float2(2.0 * _36699)) + float2(0.5);
                                    _7321.y = 1.0 - _7321.y;
                                    float3 _7077 = float3(fast::clamp(_6916 + (_7321 * float2(0.03125)), _6981, _6987), _6966);
                                    float _36709;
                                    do
                                    {
                                        if (_36704 == 0)
                                        {
                                            _36709 = _3149.sample_compare(_3149Smplr, _7077.xy, _6966);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36704 == 1)
                                            {
                                                _36709 = _3160.sample_compare(_3160Smplr, _7077.xy, _6966);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36704 == 2)
                                                {
                                                    _36709 = _3171.sample_compare(_3171Smplr, _7077.xy, _6966);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36704 == 3)
                                                    {
                                                        _36709 = _3182.sample_compare(_3182Smplr, _7077.xy, _6966);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36704 == 4)
                                                        {
                                                            _36709 = _3193.sample_compare(_3193Smplr, _7077.xy, _6966);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36709 = _3200.sample_compare(_3200Smplr, _7077.xy, _6966);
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
                                    _7081 = _36688 + _36709;
                                }
                                _36726 = _36688 / float(_7007);
                                break;
                            } while(false);
                            if (_36726 <= 0.0)
                            {
                                _36853 = _36060;
                                _36852 = _36057;
                                break;
                            }
                            bool _6774 = !_6737;
                            bool _6780;
                            if (_6774)
                            {
                                _6780 = _377._m19 != 0;
                            }
                            else
                            {
                                _6780 = _6774;
                            }
                            float _36839;
                            if (_6780)
                            {
                                float _36806;
                                do
                                {
                                    float3 _7415 = fast::normalize(float3(dot(_6726, _4835._m4), dot(_6726, _4835._m5), dot(_6726, _4835._m3)));
                                    float2 _7428 = ((_7415.xy / float2(fast::max(_7415.z, 0.100000001490116119384765625))) * _5674) * _5674;
                                    float _7434 = length(_7428) / exp2(_5097.y);
                                    float _7536 = fast::clamp((_7434 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7536 <= 0.0)
                                    {
                                        _36806 = 1.0;
                                        break;
                                    }
                                    float3 _7543 = float3(_34925, 1.0);
                                    float4 _7545 = _1054.sample(_1054Smplr, _7543.xy, uint(rint(_7543.z)), level(_5097.y));
                                    float _7546 = _7545.w;
                                    float _7447 = 1.0 - _7546;
                                    float _7450 = _7536 * _7447;
                                    float _7467 = fast::clamp(ceil(((_7434 * _7450) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                    float3 _7484 = float3((_7428 * _7450) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _7447) / float3(_7467);
                                    float _36801;
                                    float3 _36804;
                                    _36804 = float3(_34925, _7546);
                                    _36801 = 0.0;
                                    int _36800 = 0;
                                    for (;;)
                                    {
                                        bool _7496 = _36800 < int(_7467);
                                        bool _7502;
                                        if (_7496)
                                        {
                                            _7502 = (_36801 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7502 = _7496;
                                        }
                                        if (_7502)
                                        {
                                            float3 _7506 = _36804 + _7484;
                                            float3 _7553 = float3(_7506.xy, 1.0);
                                            _36804 = _7506;
                                            _36801 = fast::max(_36801, _1054.sample(_1054Smplr, _7553.xy, uint(rint(_7553.z)), level(_5097.y)).w - _7506.z);
                                            _36800++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36806 = fast::clamp(1.0 - (_36801 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6787 = _36726 * _36806;
                                if (_6787 <= 0.0)
                                {
                                    _36853 = _36060;
                                    _36852 = _36057;
                                    break;
                                }
                                _36839 = _6787;
                            }
                            else
                            {
                                _36839 = _36726;
                            }
                            _36853 = _36060 + ((_6846 * _36668) * _36839);
                            _36852 = _36057 + (((_6846 * _36839) * _31287.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6726 + _5088), _36041)), _36040.w));
                            break;
                        } while(false);
                    }
                    _36059 = _36060;
                    _36056 = _36057;
                }
                else
                {
                    _36059 = float3(0.0);
                    _36056 = float3(0.0);
                }
                float3 _36055;
                float3 _36058;
                _36058 = _36059;
                _36055 = _36056;
                spvUnsafeArray<uint4, 4> _6374;
                float3 _37073;
                float3 _37074;
                for (int _36046 = 0; _36046 < _3995._m0; _36058 = _37074, _36055 = _37073, _36046++)
                {
                    _6374[0] = _4002._m1[0u];
                    _6374[1] = _4002._m1[1u];
                    _6374[2] = _4002._m1[2u];
                    _6374[3] = _4002._m1[3u];
                    if ((_6374[_36046 >> 7][(_36046 >> 5) & 3] & (1u << uint(_36046 & 31))) != 0u)
                    {
                        float3 _36635;
                        float3 _36636;
                        do
                        {
                            float3 _7629 = _3995._m1[_36046]._m0.xyz - _4835._m0;
                            float _7638 = fast::clamp(1.0 - (length(_7629) / _3995._m1[_36046]._m0.w), 0.0, 1.0);
                            if (_7638 <= 0.0)
                            {
                                _36636 = _36058;
                                _36635 = _36055;
                                break;
                            }
                            float3 _7652 = fast::normalize(_377._m2 * float4(_7629, 0.0)).xyz;
                            bool _7663 = _1078._m14 != 0;
                            float _7667 = dot(_7652, _36041);
                            float _36451;
                            if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _7663)
                            {
                                _36451 = abs(_7667);
                            }
                            else
                            {
                                _36451 = fast::max(0.0, _7667);
                            }
                            if ((_7638 * _36451) <= 0.0)
                            {
                                _36636 = _36058;
                                _36635 = _36055;
                                break;
                            }
                            float3 _7759 = (_3995._m1[_36046]._m1.xyz * _3995._m1[_36046]._m1.w) * _377._m13;
                            float3 _7772 = powr(fast::max(mix(float3(dot(_7759, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7759, float3(_377._m14)) * _7638, float3(0.0)), float3(2.2000000476837158203125));
                            float _36509;
                            do
                            {
                                if (_3995._m1[_36046]._m2.x < 0.0)
                                {
                                    _36509 = 1.0;
                                    break;
                                }
                                float2 _7835 = float2(int2(_3149.get_width(), _3149.get_height()));
                                float2 _7842 = _3995._m1[_36046]._m2 / _7835;
                                float3 _7852 = _4835._m0 - _3995._m1[_36046]._m0.xyz;
                                float _7864 = ((_3995._m1[_36046]._m0.w * 3.0) * (length(_7852) / _3995._m1[_36046]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7886 = (_4835._m0 + ((_4835._m1 * _7864) * (1.0 - fast::max(dot(_4835._m1, fast::normalize(-_7852)), 0.0)))) - _3995._m1[_36046]._m0.xyz;
                                float _7892 = length(_7886) / _3995._m1[_36046]._m0.w;
                                float3 _8023 = abs(_7886);
                                float _8025 = _8023.x;
                                float _8027 = _8023.y;
                                bool _8028 = _8025 >= _8027;
                                bool _8036;
                                if (_8028)
                                {
                                    _8036 = _8025 >= _8023.z;
                                }
                                else
                                {
                                    _8036 = _8028;
                                }
                                int _36454;
                                if (_8036)
                                {
                                    _36454 = (_7886.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8062 = _8027 >= _8025;
                                    bool _8070;
                                    if (_8062)
                                    {
                                        _8070 = _8027 >= _8023.z;
                                    }
                                    else
                                    {
                                        _8070 = _8062;
                                    }
                                    int _36456;
                                    if (_8070)
                                    {
                                        _36456 = (_7886.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _36456 = (_7886.z > 0.0) ? 4 : 5;
                                    }
                                    _36454 = _36456;
                                }
                                float3 _36459;
                                float3 _36464;
                                if (_36454 == 0)
                                {
                                    _36464 = float3(0.0, -1.0, 0.0);
                                    _36459 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _36460;
                                    float3 _36465;
                                    if (_36454 == 1)
                                    {
                                        _36465 = float3(0.0, -1.0, 0.0);
                                        _36460 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _36461;
                                        float3 _36466;
                                        if (_36454 == 2)
                                        {
                                            _36466 = float3(0.0, 0.0, 1.0);
                                            _36461 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8134 = _36454 == 3;
                                            float3 _36462;
                                            if (_8134)
                                            {
                                                _36462 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _36462 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_36454 == 4));
                                            }
                                            _36466 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8134));
                                            _36461 = _36462;
                                        }
                                        _36465 = _36466;
                                        _36460 = _36461;
                                    }
                                    _36464 = _36465;
                                    _36459 = _36460;
                                }
                                float2 _7904 = float2(0.5) / _7835;
                                float2 _7907 = _7842 + _7904;
                                float2 _7913 = (_7842 + float2(0.03125)) - _7904;
                                float _7920 = _7638 * fast::clamp(1.0 - (_5092 * 0.00048828125), 0.0, 1.0);
                                int _36469;
                                if (_7920 > 0.300000011920928955078125)
                                {
                                    _36469 = 1;
                                }
                                else
                                {
                                    _36469 = (_7920 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7933 = max(1, (_377._m18 / _36469));
                                float _36471;
                                _36471 = 0.0;
                                float _8007;
                                for (int _36470 = 0; _36470 < _7933; _36471 = _8007, _36470++)
                                {
                                    float3 _7979 = _7886 + (((_36459 * ((_6067 * _3414[_36470].x) - (_6065 * _3414[_36470].y))) - (_36464 * ((_6065 * _3414[_36470].x) + (_6067 * _3414[_36470].y)))) * _7864);
                                    float3 _8151 = abs(_7979);
                                    float _8153 = _8151.x;
                                    float _8155 = _8151.y;
                                    bool _8156 = _8153 >= _8155;
                                    bool _8164;
                                    if (_8156)
                                    {
                                        _8164 = _8153 >= _8151.z;
                                    }
                                    else
                                    {
                                        _8164 = _8156;
                                    }
                                    float _36472;
                                    float _36477;
                                    float _36482;
                                    int _36487;
                                    if (_8164)
                                    {
                                        bool _8170 = _7979.x > 0.0;
                                        float _36473;
                                        if (_8170)
                                        {
                                            _36473 = -_7979.z;
                                        }
                                        else
                                        {
                                            _36473 = _7979.z;
                                        }
                                        _36487 = _8170 ? 0 : 1;
                                        _36482 = _8153;
                                        _36477 = -_7979.y;
                                        _36472 = _36473;
                                    }
                                    else
                                    {
                                        bool _8190 = _8155 >= _8153;
                                        bool _8198;
                                        if (_8190)
                                        {
                                            _8198 = _8155 >= _8151.z;
                                        }
                                        else
                                        {
                                            _8198 = _8190;
                                        }
                                        float _36474;
                                        float _36479;
                                        float _36484;
                                        int _36489;
                                        if (_8198)
                                        {
                                            bool _8204 = _7979.y > 0.0;
                                            float _36480;
                                            if (_8204)
                                            {
                                                _36480 = _7979.z;
                                            }
                                            else
                                            {
                                                _36480 = -_7979.z;
                                            }
                                            _36489 = _8204 ? 2 : 3;
                                            _36484 = _8155;
                                            _36479 = _36480;
                                            _36474 = _7979.x;
                                        }
                                        else
                                        {
                                            bool _8222 = _7979.z > 0.0;
                                            float _36476;
                                            if (_8222)
                                            {
                                                _36476 = _7979.x;
                                            }
                                            else
                                            {
                                                _36476 = -_7979.x;
                                            }
                                            _36489 = _8222 ? 4 : 5;
                                            _36484 = _8151.z;
                                            _36479 = -_7979.y;
                                            _36474 = _36476;
                                        }
                                        _36487 = _36489;
                                        _36482 = _36484;
                                        _36477 = _36479;
                                        _36472 = _36474;
                                    }
                                    float2 _8247 = (float2(_36472, _36477) / float2(2.0 * _36482)) + float2(0.5);
                                    _8247.y = 1.0 - _8247.y;
                                    float3 _8003 = float3(fast::clamp(_7842 + (_8247 * float2(0.03125)), _7907, _7913), _7892);
                                    float _36492;
                                    do
                                    {
                                        if (_36487 == 0)
                                        {
                                            _36492 = _3149.sample_compare(_3149Smplr, _8003.xy, _7892);
                                            break;
                                        }
                                        else
                                        {
                                            if (_36487 == 1)
                                            {
                                                _36492 = _3160.sample_compare(_3160Smplr, _8003.xy, _7892);
                                                break;
                                            }
                                            else
                                            {
                                                if (_36487 == 2)
                                                {
                                                    _36492 = _3171.sample_compare(_3171Smplr, _8003.xy, _7892);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_36487 == 3)
                                                    {
                                                        _36492 = _3182.sample_compare(_3182Smplr, _8003.xy, _7892);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_36487 == 4)
                                                        {
                                                            _36492 = _3193.sample_compare(_3193Smplr, _8003.xy, _7892);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _36492 = _3200.sample_compare(_3200Smplr, _8003.xy, _7892);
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
                                    _8007 = _36471 + _36492;
                                }
                                _36509 = _36471 / float(_7933);
                                break;
                            } while(false);
                            if (_36509 <= 0.0)
                            {
                                _36636 = _36058;
                                _36635 = _36055;
                                break;
                            }
                            bool _7700 = !_7663;
                            bool _7706;
                            if (_7700)
                            {
                                _7706 = _377._m19 != 0;
                            }
                            else
                            {
                                _7706 = _7700;
                            }
                            float _36622;
                            if (_7706)
                            {
                                float _36589;
                                do
                                {
                                    float3 _8341 = fast::normalize(float3(dot(_7652, _4835._m4), dot(_7652, _4835._m5), dot(_7652, _4835._m3)));
                                    float2 _8354 = ((_8341.xy / float2(fast::max(_8341.z, 0.100000001490116119384765625))) * _5674) * _5674;
                                    float _8360 = length(_8354) / exp2(_5097.y);
                                    float _8462 = fast::clamp((_8360 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8462 <= 0.0)
                                    {
                                        _36589 = 1.0;
                                        break;
                                    }
                                    float3 _8469 = float3(_34925, 1.0);
                                    float4 _8471 = _1054.sample(_1054Smplr, _8469.xy, uint(rint(_8469.z)), level(_5097.y));
                                    float _8472 = _8471.w;
                                    float _8373 = 1.0 - _8472;
                                    float _8376 = _8462 * _8373;
                                    float _8393 = fast::clamp(ceil(((_8360 * _8376) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                    float3 _8410 = float3((_8354 * _8376) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _8373) / float3(_8393);
                                    float _36584;
                                    float3 _36587;
                                    _36587 = float3(_34925, _8472);
                                    _36584 = 0.0;
                                    int _36583 = 0;
                                    for (;;)
                                    {
                                        bool _8422 = _36583 < int(_8393);
                                        bool _8428;
                                        if (_8422)
                                        {
                                            _8428 = (_36584 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8428 = _8422;
                                        }
                                        if (_8428)
                                        {
                                            float3 _8432 = _36587 + _8410;
                                            float3 _8479 = float3(_8432.xy, 1.0);
                                            _36587 = _8432;
                                            _36584 = fast::max(_36584, _1054.sample(_1054Smplr, _8479.xy, uint(rint(_8479.z)), level(_5097.y)).w - _8432.z);
                                            _36583++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _36589 = fast::clamp(1.0 - (_36584 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7713 = _36509 * _36589;
                                if (_7713 <= 0.0)
                                {
                                    _36636 = _36058;
                                    _36635 = _36055;
                                    break;
                                }
                                _36622 = _7713;
                            }
                            else
                            {
                                _36622 = _36509;
                            }
                            _36636 = _36058 + ((_7772 * _36451) * _36622);
                            _36635 = _36055 + (((_7772 * _36622) * _31287.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7652 + _5088), _36041)), _36040.w));
                            break;
                        } while(false);
                        _37074 = _36636;
                        _37073 = _36635;
                    }
                    else
                    {
                        _37074 = _36058;
                        _37073 = _36055;
                    }
                }
                float3 _36109;
                do
                {
                    float4 _8602 = _1504.sample(_1504Smplr, _4835._m7);
                    float3 _8610 = ((_8602.xyz * 2.0) - float3(1.0)) * _377._m15;
                    float _8528 = length(_8610);
                    if (_8528 == 0.0)
                    {
                        _36109 = _36058;
                        break;
                    }
                    float _8554 = _8528 * ((dot(_4835._m3, fast::normalize(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz) * _8610)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8554 == 0.0)
                    {
                        _36109 = _36058;
                        break;
                    }
                    float3 _8570 = (_4835._m0 * 0.0500000007450580596923828125) + float3(float(_377._m11) * 0.0005000000237487256526947021484375);
                    float3 _8625 = floor(_8570);
                    float3 _8628 = _8570 - _8625;
                    float3 _8636 = (_8628 * _8628) * (float3(3.0) - (_8628 * 2.0));
                    float3 _8710 = fract(_8625 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8719 = _8710 + float3(dot(_8710, _8710.yxz + float3(19.1900005340576171875)));
                    float _8721 = _8719.x;
                    float _8723 = _8719.y;
                    float _8726 = _8719.z;
                    float3 _8753 = fract((_8625 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8762 = _8753 + float3(dot(_8753, _8753.yxz + float3(19.1900005340576171875)));
                    float _8764 = _8762.x;
                    float _8766 = _8762.y;
                    float _8769 = _8762.z;
                    float _8650 = _8636.x;
                    float3 _8796 = fract((_8625 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8805 = _8796 + float3(dot(_8796, _8796.yxz + float3(19.1900005340576171875)));
                    float _8807 = _8805.x;
                    float _8809 = _8805.y;
                    float _8812 = _8805.z;
                    float3 _8839 = fract((_8625 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8848 = _8839 + float3(dot(_8839, _8839.yxz + float3(19.1900005340576171875)));
                    float _8850 = _8848.x;
                    float _8852 = _8848.y;
                    float _8855 = _8848.z;
                    float _8668 = _8636.z;
                    float3 _8882 = fract((_8625 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8891 = _8882 + float3(dot(_8882, _8882.yxz + float3(19.1900005340576171875)));
                    float _8893 = _8891.x;
                    float _8895 = _8891.y;
                    float _8898 = _8891.z;
                    float3 _8925 = fract((_8625 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8934 = _8925 + float3(dot(_8925, _8925.yxz + float3(19.1900005340576171875)));
                    float _8936 = _8934.x;
                    float _8938 = _8934.y;
                    float _8941 = _8934.z;
                    float3 _8968 = fract((_8625 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8977 = _8968 + float3(dot(_8968, _8968.yxz + float3(19.1900005340576171875)));
                    float _8979 = _8977.x;
                    float _8981 = _8977.y;
                    float _8984 = _8977.z;
                    float3 _9011 = fract((_8625 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9020 = _9011 + float3(dot(_9011, _9011.yxz + float3(19.1900005340576171875)));
                    float _9022 = _9020.x;
                    float _9024 = _9020.y;
                    float _9027 = _9020.z;
                    float _8705 = mix(mix(mix(dot(_8628, float3(-1.0) + (fract(float3((_8721 + _8723) * _8726, (_8721 + _8726) * _8723, (_8723 + _8726) * _8721)) * 2.0)), dot(_8628 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8764 + _8766) * _8769, (_8764 + _8769) * _8766, (_8766 + _8769) * _8764)) * 2.0)), _8650), mix(dot(_8628 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8807 + _8809) * _8812, (_8807 + _8812) * _8809, (_8809 + _8812) * _8807)) * 2.0)), dot(_8628 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8850 + _8852) * _8855, (_8850 + _8855) * _8852, (_8852 + _8855) * _8850)) * 2.0)), _8650), _8668), mix(mix(dot(_8628 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8893 + _8895) * _8898, (_8893 + _8898) * _8895, (_8895 + _8898) * _8893)) * 2.0)), dot(_8628 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8936 + _8938) * _8941, (_8936 + _8941) * _8938, (_8938 + _8941) * _8936)) * 2.0)), _8650), mix(dot(_8628 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8979 + _8981) * _8984, (_8979 + _8984) * _8981, (_8981 + _8984) * _8979)) * 2.0)), dot(_8628 - float3(1.0), float3(-1.0) + (fract(float3((_9022 + _9024) * _9027, (_9022 + _9027) * _9024, (_9024 + _9027) * _9022)) * 2.0)), _8650), _8668), _8636.y);
                    _36109 = _36058 + fast::max(float3(0.0), ((_6530 + _36058) * _8554) * fast::clamp(powr(1.019999980926513671875 - abs(_8705), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9077 = (_1078._m7 & 112) != int(0u);
                bool _9081 = (_1078._m7 & 8) != int(0u);
                bool _9084 = _1078._m14 != 0;
                float _9222 = 1.0 - fast::clamp(_6051 * 0.001953125, 0.0, 1.0);
                float3 _36111;
                float3 _36112;
                _36112 = _36109;
                _36111 = _36055;
                float3 _37087;
                float3 _37088;
                float _37251;
                float _36325;
                for (int _36110 = 0; _36110 < _377._m27; _36325 = _37251, _36112 = _37088, _36111 = _37087, _36110++)
                {
                    float3 _9106 = fast::normalize(_377._m2 * float4(_377._m29[_36110]._m0.xyz, 0.0)).xyz;
                    float _9110 = dot(_9106, _36041);
                    float _36293;
                    if ((_9077 || _9081) || _9084)
                    {
                        _36293 = abs(_9110);
                    }
                    else
                    {
                        _36293 = fast::max(0.0, _9110);
                    }
                    if (_36293 <= 0.0)
                    {
                        _37251 = _36325;
                        _37088 = _36112;
                        _37087 = _36111;
                        continue;
                    }
                    float _36343;
                    if (_377._m29[_36110]._m5 > 0.0)
                    {
                        float _9266 = mix(1.0, _2593.sample(_2593Smplr, (((_4835._m0.xy + (_377._m41.xy * (_377._m41.z - _4835._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_36110]._m5 * fast::clamp(1.0 - ((_4835._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                        if (_9266 <= 0.0)
                        {
                            _37251 = _36325;
                            _37088 = _36112;
                            _37087 = _36111;
                            continue;
                        }
                        _36343 = _9266;
                    }
                    else
                    {
                        _36343 = 1.0;
                    }
                    float _36320;
                    do
                    {
                        if (_377._m29[_36110]._m3 == 0)
                        {
                            _36320 = 1.0;
                            break;
                        }
                        float2 _9318 = float2(1.0) / float2(int3(_2709.get_width(), _2709.get_height(), _2709.get_array_size()).xy);
                        bool _36312;
                        float _36321;
                        int _36296 = 0;
                        for (;;)
                        {
                            if (_36296 < _377._m29[_36110]._m3)
                            {
                                int _9401 = _36296 / 4;
                                int _9403 = spvSMod(_36296, 4);
                                float4 _9419 = _377._m29[_36110]._m7[_36296] * float4(_4835._m0 + (_6476 * _377._m29[_36110]._m2[_9401][_9403]), 1.0);
                                float _9422 = _9419.x * 0.5;
                                float _9423 = _9422 + 0.5;
                                float _9426 = _9419.y * 0.5;
                                float _9427 = 0.5 - _9426;
                                float _9429 = _9419.z;
                                float3 _9430 = float3(_9423, _9427, _9429);
                                float _9446 = _9318.x * 2.0;
                                float _9447 = fast::min(fast::min(_9423, _9427), fast::min(0.5 - _9422, _9426 + 0.5)) - _9446;
                                if ((isunordered(_9447, 0.0) || _9447 < 0.0))
                                {
                                    _36296++;
                                    continue;
                                }
                                float _9495 = float(_377._m29[_36110]._m4 + _36296);
                                int _36297;
                                float _36298;
                                _36298 = 0.0;
                                _36297 = -1;
                                float _36319;
                                for (; _36297 <= 1; _36298 = _36319, _36297++)
                                {
                                    _36319 = _36298;
                                    for (int _36317 = -1; _36317 <= 1; )
                                    {
                                        float4 _9522 = float4(_9430.xy + (float2(float(_36297), float(_36317)) * _9318), _9495, _9429);
                                        _36319 += _2709.sample_compare(_2709Smplr, _9522.xy, uint(rint(_9522.z)), _9429);
                                        _36317++;
                                        continue;
                                    }
                                }
                                float _9536 = _36298 * 0.111111111938953399658203125;
                                int _9467 = _36296 + 1;
                                bool _9473 = _377._m29[_36110]._m6 > 0.0;
                                float _36299;
                                if ((_9467 == _377._m29[_36110]._m3) && _9473)
                                {
                                    _36299 = mix(1.0, _9536, fast::clamp(_9447 / _377._m29[_36110]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _36299 = _9536;
                                }
                                float _9343 = _9447 * 10.0;
                                bool _9345 = _9343 < 1.0;
                                bool _9352;
                                if (_9345)
                                {
                                    _9352 = _9467 < _377._m29[_36110]._m3;
                                }
                                else
                                {
                                    _9352 = _9345;
                                }
                                float _36309;
                                if (_9352)
                                {
                                    float4 _9561 = _377._m29[_36110]._m7[_9467] * float4(_4835._m0 + (_6476 * _377._m29[_36110]._m2[_9467 / 4][spvSMod(_9467, 4)]), 1.0);
                                    float _9564 = _9561.x * 0.5;
                                    float _9565 = _9564 + 0.5;
                                    float _9568 = _9561.y * 0.5;
                                    float _9569 = 0.5 - _9568;
                                    float _9571 = _9561.z;
                                    float3 _9572 = float3(_9565, _9569, _9571);
                                    float _9589 = fast::min(fast::min(_9565, _9569), fast::min(0.5 - _9564, _9568 + 0.5)) - _9446;
                                    float _36310;
                                    if (_9589 >= 0.0)
                                    {
                                        float _9637 = float(_377._m29[_36110]._m4 + _9467);
                                        int _36304;
                                        float _36305;
                                        _36305 = 0.0;
                                        _36304 = -1;
                                        float _36316;
                                        for (; _36304 <= 1; _36305 = _36316, _36304++)
                                        {
                                            _36316 = _36305;
                                            for (int _36314 = -1; _36314 <= 1; )
                                            {
                                                float4 _9664 = float4(_9572.xy + (float2(float(_36304), float(_36314)) * _9318), _9637, _9571);
                                                _36316 += _2709.sample_compare(_2709Smplr, _9664.xy, uint(rint(_9664.z)), _9571);
                                                _36314++;
                                                continue;
                                            }
                                        }
                                        float _9678 = _36305 * 0.111111111938953399658203125;
                                        float _36306;
                                        if (((_36296 + 2) == _377._m29[_36110]._m3) && _9473)
                                        {
                                            _36306 = mix(1.0, _9678, fast::clamp(_9589 / _377._m29[_36110]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _36306 = _9678;
                                        }
                                        _36310 = mix(_36306, _36299, _9343);
                                    }
                                    else
                                    {
                                        float _36311;
                                        if (_9473)
                                        {
                                            _36311 = mix(1.0, _36299, _9343);
                                        }
                                        else
                                        {
                                            _36311 = _36299;
                                        }
                                        _36310 = _36311;
                                    }
                                    _36309 = _36310;
                                }
                                else
                                {
                                    _36309 = _36299;
                                }
                                _36321 = _36309;
                                _36312 = true;
                                break;
                            }
                            else
                            {
                                _36321 = _36325;
                                _36312 = false;
                                break;
                            }
                        }
                        if (_36312)
                        {
                            _36320 = _36321;
                            break;
                        }
                        _36320 = 1.0;
                        break;
                    } while(false);
                    float _9152 = _36343 * _36320;
                    if (_9152 <= 0.0)
                    {
                        _37251 = _36320;
                        _37088 = _36112;
                        _37087 = _36111;
                        continue;
                    }
                    bool _9158 = !_9084;
                    bool _9164;
                    if (_9158)
                    {
                        _9164 = _377._m19 != 0;
                    }
                    else
                    {
                        _9164 = _9158;
                    }
                    bool _9170;
                    if (_9164)
                    {
                        _9170 = _5674 != 0.0;
                    }
                    else
                    {
                        _9170 = _9164;
                    }
                    float _36441;
                    if (_9170 && (_9222 > 0.0))
                    {
                        float _36396;
                        do
                        {
                            float3 _9716 = fast::normalize(float3(dot(_9106, _4835._m4), dot(_9106, _4835._m5), dot(_9106, _4835._m3)));
                            float2 _9729 = ((_9716.xy / float2(fast::max(_9716.z, 0.100000001490116119384765625))) * _5674) * _5674;
                            float _9735 = length(_9729) / exp2(_5097.y);
                            float _9837 = fast::clamp((_9735 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9837 <= 0.0)
                            {
                                _36396 = 1.0;
                                break;
                            }
                            float3 _9844 = float3(_34925, 1.0);
                            float4 _9846 = _1054.sample(_1054Smplr, _9844.xy, uint(rint(_9844.z)), level(_5097.y));
                            float _9847 = _9846.w;
                            float _9748 = 1.0 - _9847;
                            float _9751 = _9837 * _9748;
                            float _9768 = fast::clamp(ceil(((_9735 * _9751) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                            float3 _9785 = float3((_9729 * _9751) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _9748) / float3(_9768);
                            float _36391;
                            float3 _36394;
                            _36394 = float3(_34925, _9847);
                            _36391 = 0.0;
                            int _36390 = 0;
                            for (;;)
                            {
                                bool _9797 = _36390 < int(_9768);
                                bool _9803;
                                if (_9797)
                                {
                                    _9803 = (_36391 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9803 = _9797;
                                }
                                if (_9803)
                                {
                                    float3 _9807 = _36394 + _9785;
                                    float3 _9854 = float3(_9807.xy, 1.0);
                                    _36394 = _9807;
                                    _36391 = fast::max(_36391, _1054.sample(_1054Smplr, _9854.xy, uint(rint(_9854.z)), level(_5097.y)).w - _9807.z);
                                    _36390++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _36396 = fast::clamp(1.0 - (_36391 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9182 = _9152 * mix(1.0, _36396, _9222);
                        if (_9182 <= 0.0)
                        {
                            _37251 = _36320;
                            _37088 = _36112;
                            _37087 = _36111;
                            continue;
                        }
                        _36441 = _9182;
                    }
                    else
                    {
                        _36441 = _9152;
                    }
                    float3 _9877 = (_377._m29[_36110]._m1.xyz * _377._m29[_36110]._m1.w) * _377._m13;
                    float3 _9890 = powr(fast::max(mix(float3(dot(_9877, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9877, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _37251 = _36320;
                    _37088 = _36112 + ((_9890 * _36293) * _36441);
                    _37087 = _36111 + (((_9890 * _36441) * _31287.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9106 + _5088), _36041)), _36040.w));
                }
                _36138 = _36041;
                _36134 = _31287;
                _36119 = _36111;
                _36114 = _36112;
                _36113 = _6530;
            }
            else
            {
                _36138 = _34877;
                _36134 = _34887;
                _36119 = float3(0.0);
                _36114 = float3(0.0);
                _36113 = float3(0.0);
            }
            float3 _36128;
            float3 _36129;
            float3 _36130;
            if (_6053 > 0.0)
            {
                float3 _6091 = float3(_6053);
                bool _9942;
                if (_5027)
                {
                    _9942 = (_1078._m7 & 120) == 0;
                }
                else
                {
                    _9942 = _5027;
                }
                float3 _9945 = fast::normalize(_4835._m1);
                float3 _36116;
                _36116 = float3(0.0);
                float3 _37089;
                for (int _36115 = 0; _36115 < _377._m27; _36116 = _37089, _36115++)
                {
                    float _9958 = dot(_377._m29[_36115]._m0.xyz, _9945);
                    float _36271;
                    if (_9942)
                    {
                        _36271 = fast::max(0.0, _9958);
                    }
                    else
                    {
                        _36271 = abs(_9958);
                    }
                    if (_36271 <= 0.0)
                    {
                        _37089 = _36116;
                        continue;
                    }
                    float _36273;
                    if (_377._m29[_36115]._m5 > 0.0)
                    {
                        _36273 = mix(1.0, _2593.sample(_2593Smplr, (((_4835._m0.xy + (_377._m41.xy * (_377._m41.z - _4835._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_36115]._m5 * fast::clamp(1.0 - ((_4835._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _36273 = 1.0;
                    }
                    float _36286;
                    if (_36273 > 0.0)
                    {
                        float _36276;
                        do
                        {
                            int _10074 = _377._m29[_36115]._m3 - 1;
                            if (_10074 < 0)
                            {
                                _36276 = 1.0;
                                break;
                            }
                            float4 _10155 = _377._m29[_36115]._m7[_10074] * float4(_4835._m0 + (_9945 * _377._m29[_36115]._m2[_10074 / 4][spvSMod(_10074, 4)]), 1.0);
                            float _10158 = _10155.x * 0.5;
                            float _10159 = _10158 + 0.5;
                            float _10162 = _10155.y * 0.5;
                            float _10163 = 0.5 - _10162;
                            float _10165 = _10155.z;
                            float _10183 = fast::min(fast::min(_10159, _10163), fast::min(0.5 - _10158, _10162 + 0.5)) - ((float2(1.0) / float2(int3(_2709.get_width(), _2709.get_height(), _2709.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10183, 0.0) || _10183 < 0.0))
                            {
                                _36276 = 1.0;
                                break;
                            }
                            float4 _10110 = float4(_10159, _10163, float(_377._m29[_36115]._m4 + _10074), _10165);
                            float _10112 = _2709.sample_compare(_2709Smplr, _10110.xy, uint(rint(_10110.z)), _10165);
                            float _36275;
                            if (_377._m29[_36115]._m6 > 0.0)
                            {
                                _36275 = mix(1.0, _10112, fast::clamp(_10183 / _377._m29[_36115]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _36275 = _10112;
                            }
                            _36276 = _36275;
                            break;
                        } while(false);
                        _36286 = _36273 * _36276;
                    }
                    else
                    {
                        _36286 = _36273;
                    }
                    float3 _10205 = (_377._m29[_36115]._m1.xyz * _377._m29[_36115]._m1.w) * _377._m13;
                    _37089 = _36116 + ((powr(fast::max(mix(float3(dot(_10205, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10205, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _36271) * _36286);
                }
                _36130 = mix(_36113, _4835._m9, _6091);
                _36129 = mix(_36114, _4835._m10 + _36116, _6091);
                _36128 = _36119 * (1.0 - _6053);
            }
            else
            {
                _36130 = _36113;
                _36129 = _36114;
                _36128 = _36119;
            }
            float3 _5153 = _36130 + _36129;
            float4 _5155 = out.m_4867;
            float3 _10239 = powr(fast::max((powr(fast::max(_5155.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5153) + _36128, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_4867.x = _10239.x;
            out.m_4867.y = _10239.y;
            out.m_4867.z = _10239.z;
            if ((_1078._m7 & 65536) != int(0u))
            {
                float4 _10244 = _1519.sample(_1519Smplr, _4835._m7);
                float3 _36181;
                do
                {
                    float _10276 = 1.0 - _6053;
                    if (_10276 <= 0.0)
                    {
                        _36181 = out.m_4867.xyz;
                        break;
                    }
                    float3 _10287 = float3(_34925, 2.0);
                    float4 _10288 = _1054.sample(_1054Smplr, _10287.xy, uint(rint(_10287.z)));
                    float3x3 _10301 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz));
                    float3 _10308 = _10301 * reflect(-_5088, _36138);
                    float _10390 = _10308.z;
                    float _10416 = fast::max(dot(_10308, _377._m31.xyz), 0.0);
                    float _10420 = 1.0 - abs(_10390);
                    float _36178;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _36178 = 0.0;
                            break;
                        }
                        float3 _10475 = fast::normalize(_10308);
                        float _10477 = _10475.z;
                        float _36177;
                        if (_10477 > 0.0)
                        {
                            float3 _10541 = -(_10301 * _377._m2[3].xyz);
                            float _10481 = _10541.z;
                            _36177 = fast::clamp((fast::max(_377._m35 - _10481, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10481, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_10477 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36177 = 1.0;
                        }
                        _36178 = ((_377._m6.w * _377._m34) * (1.0 - smoothstep(0.0, _377._m7.z, _10477))) * mix(_36177, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _36180;
                    _36180 = float3(0.0);
                    for (int _36179 = 0; _36179 < _377._m27; )
                    {
                        float3 _10605 = (_377._m29[_36179]._m1.xyz * _377._m29[_36179]._m1.w) * _377._m13;
                        _36180 += (powr(fast::max(mix(float3(dot(_10605, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10605, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_36179]._m0.z, 0.0));
                        _36179++;
                        continue;
                    }
                    float3 _10325 = mix(_36180 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_949.sample(_949Smplr, float3(-_10308.x, _10308.y, _10390), level(fast::clamp(7.0 - log2(_36134.w + 1.0), 0.0, 6.0))).xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_10416 * _10416) * _10416) * _10416) * _10420) * _10420) + (0.5 * powr(_10416, 64.0)))), _377._m6.xyz, float3(fast::max(_36178, _377._m6.w * _377._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10390)));
                    float _10338 = 1.0 - fast::clamp(dot(_36138, _5088), 0.0, 1.0);
                    float _10341 = _10338 * _10338;
                    float3 _10346 = fast::clamp(powr(fast::max(_10288.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _36181 = powr(fast::max(powr(fast::max(out.m_4867.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_10346 + ((float3(1.0) - _10346) * ((_10341 * _10341) * _10338))) * mix(float3(dot(_10325, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10325, float3(0.1500000059604644775390625))) * powr(_10288.w, 4.0)) * (1.0 - (_10244.x * _377._m16))) * _10276), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_4867.x = _36181.x;
                out.m_4867.y = _36181.y;
                out.m_4867.z = _36181.z;
            }
            float _10641 = _377._m6.w * _377._m34;
            float3 _10715 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
            float3 _10716 = -_10715;
            float _10668 = _10716.z;
            float _10672 = fast::min(_10668, _4835._m0.z);
            float _10676 = fast::max(_10668, _4835._m0.z);
            float _10679 = _10676 - _10672;
            float _36187;
            if (_10679 > 1.0)
            {
                _36187 = ((fast::min(_10676, _377._m35) - fast::min(_10672, _377._m35)) + (_377._m37 * (exp((-fast::max(fast::max(_10672, _377._m35) - _377._m35, 0.0)) / _377._m37) - exp((-fast::max(fast::max(_10676, _377._m35) - _377._m35, 0.0)) / _377._m37)))) / _10679;
            }
            else
            {
                _36187 = exp((-fast::max((0.5 * (_10672 + _10676)) - _377._m35, 0.0)) / _377._m37);
            }
            float _10655 = _10641 * smoothstep(_377._m7.x, fast::max(_377._m7.y, _377._m7.x + 1.0), _5092 * mix(_36187, 1.0, _377._m36));
            float4 _5199 = out.m_4867;
            float3 _5205 = float3(_10655);
            float3 _5206 = mix(_5199.xyz, _377._m6.xyz, _5205);
            out.m_4867.x = _5206.x;
            out.m_4867.y = _5206.y;
            out.m_4867.z = _5206.z;
            float _36192;
            do
            {
                if (_377._m6.w <= 0.0)
                {
                    _36192 = 0.0;
                    break;
                }
                float _36188;
                do
                {
                    if (_377._m28.y <= 0.0)
                    {
                        _36188 = 0.0;
                        break;
                    }
                    _36188 = smoothstep(_377._m28.x, fast::max(_377._m28.y, _377._m28.x + 1.0), distance(_10716, _4835._m0));
                    break;
                } while(false);
                float _36191;
                do
                {
                    if (_377._m7.w <= 0.0)
                    {
                        _36191 = 0.0;
                        break;
                    }
                    float _36190;
                    _36190 = 0.0;
                    for (int _36189 = 0; _36189 < 16; )
                    {
                        float2 _10883 = mix(_10716.xy, _4835._m0.xy, float2((float(_36189) + 0.5) * 0.0625));
                        float2 _10894 = fast::min(_10883 - _377._m8.xy, _377._m8.zw - _10883);
                        _36190 += (1.0 - smoothstep(0.0, _377._m7.w, fast::min(_10894.x, _10894.y)));
                        _36189++;
                        continue;
                    }
                    _36191 = 1.0 - exp(-(((_36190 * 0.375) * distance(_10716.xy, _4835._m0.xy)) / _377._m7.w));
                    break;
                } while(false);
                _36192 = _377._m6.w * fast::max(_36188, _36191);
                break;
            } while(false);
            bool _5219 = _36192 > 0.0;
            if (_5219)
            {
                float4 _5222 = out.m_4867;
                float3 _10934 = fast::normalize(_4835._m0 + _10715);
                float4 _10968 = _949.sample(_949Smplr, float3(-_10934.x, _10934.yz));
                float _10991 = fast::max(dot(_10934, _377._m31.xyz), 0.0);
                float _10995 = 1.0 - abs(_10934.z);
                float _36194;
                do
                {
                    if (_377._m7.z <= 0.0)
                    {
                        _36194 = 0.0;
                        break;
                    }
                    float3 _11050 = fast::normalize(_10934);
                    float _11052 = _11050.z;
                    float _36193;
                    if (_11052 > 0.0)
                    {
                        _36193 = fast::clamp((fast::max(_377._m35 - _10668, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10668, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_11052 * _377._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _36193 = 1.0;
                    }
                    _36194 = (_10641 * (1.0 - smoothstep(0.0, _377._m7.z, _11052))) * mix(_36193, 1.0, _377._m36);
                    break;
                } while(false);
                float3 _5230 = mix(_5222.xyz, mix((_10968.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_10991 * _10991) * _10991) * _10991) * _10995) * _10995) + (0.5 * powr(_10991, 64.0)))), _377._m6.xyz, float3(fast::max(_36194, _377._m6.w * _377._m30.w))), float3(_36192));
                out.m_4867.x = _5230.x;
                out.m_4867.y = _5230.y;
                out.m_4867.z = _5230.z;
            }
            if (_1078._m31 != 0)
            {
                do
                {
                    float _11151 = (1.0 - _10655) * (1.0 - _36192);
                    for (int _36195 = 0; _36195 < 2; _36195++)
                    {
                        if ((_1078._m31 & (1 << _36195)) == 0)
                        {
                            continue;
                        }
                        float4 _11174 = _4832.sample(_4832Smplr, (_4835._m6 * _1078._m32[_36195].xy));
                        float _36268;
                        if (_1078._m32[_36195].w > 0.0)
                        {
                            _36268 = 1.0 - smoothstep(_1078._m32[_36195].z, _1078._m32[_36195].w, _5092);
                        }
                        else
                        {
                            _36268 = 1.0;
                        }
                        float4 _11200 = out.m_4867;
                        float3 _11202 = _11200.xyz * (float3(1.0) - ((_11174.xyz * _4835._m8.xyz) * (_11151 * _36268)));
                        out.m_4867.x = _11202.x;
                        out.m_4867.y = _11202.y;
                        out.m_4867.z = _11202.z;
                    }
                    if ((_1078._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _11221 = _1078._m25 > 0.0;
                    bool _11229;
                    if (_11221)
                    {
                        _11229 = _5092 >= _1078._m25;
                    }
                    else
                    {
                        _11229 = _11221;
                    }
                    if (_11229)
                    {
                        break;
                    }
                    float2 _11424 = float2(_4835._m0.x - _1078._m28, _1078._m29 - _4835._m0.y) * _1078._m30;
                    float2 _11428 = fast::clamp(_11424, float2(0.0), float2(1.0));
                    float4 _11431 = _1244.sample(_1244Smplr, _11428);
                    float2 _11433 = _4835._m0.xy * 1.7000000476837158203125;
                    float2 _11982 = fract(_11433);
                    int2 _11985 = int2(floor(_11433));
                    float2 _11993 = (_11982 * _11982) * (float2(3.0) - (_11982 * 2.0));
                    uint2 _12038 = (uint2(_11985) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12040 = _12038.y;
                    uint _12044 = _12038.x + (_12040 * 1664525u);
                    uint2 _37515 = uint2(_12044, _12040 + (_12044 * 1664525u));
                    uint2 _12057 = _37515 ^ (_37515 >> uint2(16u));
                    uint _12059 = _12057.y;
                    uint _12063 = _12057.x + (_12059 * 1664525u);
                    uint2 _37516 = uint2(_12063, _12059 + (_12063 * 1664525u));
                    uint2 _12076 = _37516 ^ (_37516 >> uint2(16u));
                    uint2 _12090 = (uint2(_11985 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12092 = _12090.y;
                    uint _12096 = _12090.x + (_12092 * 1664525u);
                    uint2 _37517 = uint2(_12096, _12092 + (_12096 * 1664525u));
                    uint2 _12109 = _37517 ^ (_37517 >> uint2(16u));
                    uint _12111 = _12109.y;
                    uint _12115 = _12109.x + (_12111 * 1664525u);
                    uint2 _37518 = uint2(_12115, _12111 + (_12115 * 1664525u));
                    uint2 _12128 = _37518 ^ (_37518 >> uint2(16u));
                    uint2 _12142 = (uint2(_11985 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12144 = _12142.y;
                    uint _12148 = _12142.x + (_12144 * 1664525u);
                    uint2 _37519 = uint2(_12148, _12144 + (_12148 * 1664525u));
                    uint2 _12161 = _37519 ^ (_37519 >> uint2(16u));
                    uint _12163 = _12161.y;
                    uint _12167 = _12161.x + (_12163 * 1664525u);
                    uint2 _37520 = uint2(_12167, _12163 + (_12167 * 1664525u));
                    uint2 _12180 = _37520 ^ (_37520 >> uint2(16u));
                    uint2 _12194 = (uint2(_11985 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12196 = _12194.y;
                    uint _12200 = _12194.x + (_12196 * 1664525u);
                    uint2 _37521 = uint2(_12200, _12196 + (_12200 * 1664525u));
                    uint2 _12213 = _37521 ^ (_37521 >> uint2(16u));
                    uint _12215 = _12213.y;
                    uint _12219 = _12213.x + (_12215 * 1664525u);
                    uint2 _37522 = uint2(_12219, _12215 + (_12219 * 1664525u));
                    uint2 _12232 = _37522 ^ (_37522 >> uint2(16u));
                    float _12020 = _11993.x;
                    float2 _11440 = (_4835._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12252 = fract(_11440);
                    int2 _12255 = int2(floor(_11440));
                    float2 _12263 = (_12252 * _12252) * (float2(3.0) - (_12252 * 2.0));
                    uint2 _12308 = (uint2(_12255) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12310 = _12308.y;
                    uint _12314 = _12308.x + (_12310 * 1664525u);
                    uint2 _37523 = uint2(_12314, _12310 + (_12314 * 1664525u));
                    uint2 _12327 = _37523 ^ (_37523 >> uint2(16u));
                    uint _12329 = _12327.y;
                    uint _12333 = _12327.x + (_12329 * 1664525u);
                    uint2 _37524 = uint2(_12333, _12329 + (_12333 * 1664525u));
                    uint2 _12346 = _37524 ^ (_37524 >> uint2(16u));
                    uint2 _12360 = (uint2(_12255 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12362 = _12360.y;
                    uint _12366 = _12360.x + (_12362 * 1664525u);
                    uint2 _37525 = uint2(_12366, _12362 + (_12366 * 1664525u));
                    uint2 _12379 = _37525 ^ (_37525 >> uint2(16u));
                    uint _12381 = _12379.y;
                    uint _12385 = _12379.x + (_12381 * 1664525u);
                    uint2 _37526 = uint2(_12385, _12381 + (_12385 * 1664525u));
                    uint2 _12398 = _37526 ^ (_37526 >> uint2(16u));
                    uint2 _12412 = (uint2(_12255 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12414 = _12412.y;
                    uint _12418 = _12412.x + (_12414 * 1664525u);
                    uint2 _37527 = uint2(_12418, _12414 + (_12418 * 1664525u));
                    uint2 _12431 = _37527 ^ (_37527 >> uint2(16u));
                    uint _12433 = _12431.y;
                    uint _12437 = _12431.x + (_12433 * 1664525u);
                    uint2 _37528 = uint2(_12437, _12433 + (_12437 * 1664525u));
                    uint2 _12450 = _37528 ^ (_37528 >> uint2(16u));
                    uint2 _12464 = (uint2(_12255 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12466 = _12464.y;
                    uint _12470 = _12464.x + (_12466 * 1664525u);
                    uint2 _37529 = uint2(_12470, _12466 + (_12470 * 1664525u));
                    uint2 _12483 = _37529 ^ (_37529 >> uint2(16u));
                    uint _12485 = _12483.y;
                    uint _12489 = _12483.x + (_12485 * 1664525u);
                    uint2 _37530 = uint2(_12489, _12485 + (_12489 * 1664525u));
                    uint2 _12502 = _37530 ^ (_37530 >> uint2(16u));
                    float _12290 = _12263.x;
                    float _11449 = ((_11431.z * 255.0) - 128.0) * 0.25;
                    float _11452 = _11449 + (((mix(mix(float((_12076.x ^ _12076.y) >> 8u) * 5.9604644775390625e-08, float((_12128.x ^ _12128.y) >> 8u) * 5.9604644775390625e-08, _12020), mix(float((_12180.x ^ _12180.y) >> 8u) * 5.9604644775390625e-08, float((_12232.x ^ _12232.y) >> 8u) * 5.9604644775390625e-08, _12020), _11993.y) - 0.5) * 0.5) + ((mix(mix(float((_12346.x ^ _12346.y) >> 8u) * 5.9604644775390625e-08, float((_12398.x ^ _12398.y) >> 8u) * 5.9604644775390625e-08, _12290), mix(float((_12450.x ^ _12450.y) >> 8u) * 5.9604644775390625e-08, float((_12502.x ^ _12502.y) >> 8u) * 5.9604644775390625e-08, _12290), _12263.y) - 0.5) * 0.89999997615814208984375));
                    float _11455 = fast::max(fwidth(_11452), 0.0199999995529651641845703125);
                    float _11459 = _11431.x * 15.9375;
                    float _11464 = smoothstep(-_11455, _11455, _11452);
                    float2 _11468 = (_4835._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _12522 = fract(_11468);
                    int2 _12525 = int2(floor(_11468));
                    float2 _12533 = (_12522 * _12522) * (float2(3.0) - (_12522 * 2.0));
                    uint2 _12578 = (uint2(_12525) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12580 = _12578.y;
                    uint _12584 = _12578.x + (_12580 * 1664525u);
                    uint2 _37531 = uint2(_12584, _12580 + (_12584 * 1664525u));
                    uint2 _12597 = _37531 ^ (_37531 >> uint2(16u));
                    uint _12599 = _12597.y;
                    uint _12603 = _12597.x + (_12599 * 1664525u);
                    uint2 _37532 = uint2(_12603, _12599 + (_12603 * 1664525u));
                    uint2 _12616 = _37532 ^ (_37532 >> uint2(16u));
                    uint2 _12630 = (uint2(_12525 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12632 = _12630.y;
                    uint _12636 = _12630.x + (_12632 * 1664525u);
                    uint2 _37533 = uint2(_12636, _12632 + (_12636 * 1664525u));
                    uint2 _12649 = _37533 ^ (_37533 >> uint2(16u));
                    uint _12651 = _12649.y;
                    uint _12655 = _12649.x + (_12651 * 1664525u);
                    uint2 _37534 = uint2(_12655, _12651 + (_12655 * 1664525u));
                    uint2 _12668 = _37534 ^ (_37534 >> uint2(16u));
                    uint2 _12682 = (uint2(_12525 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12684 = _12682.y;
                    uint _12688 = _12682.x + (_12684 * 1664525u);
                    uint2 _37535 = uint2(_12688, _12684 + (_12688 * 1664525u));
                    uint2 _12701 = _37535 ^ (_37535 >> uint2(16u));
                    uint _12703 = _12701.y;
                    uint _12707 = _12701.x + (_12703 * 1664525u);
                    uint2 _37536 = uint2(_12707, _12703 + (_12707 * 1664525u));
                    uint2 _12720 = _37536 ^ (_37536 >> uint2(16u));
                    uint2 _12734 = (uint2(_12525 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12736 = _12734.y;
                    uint _12740 = _12734.x + (_12736 * 1664525u);
                    uint2 _37537 = uint2(_12740, _12736 + (_12740 * 1664525u));
                    uint2 _12753 = _37537 ^ (_37537 >> uint2(16u));
                    uint _12755 = _12753.y;
                    uint _12759 = _12753.x + (_12755 * 1664525u);
                    uint2 _37538 = uint2(_12759, _12755 + (_12759 * 1664525u));
                    uint2 _12772 = _37538 ^ (_37538 >> uint2(16u));
                    float _12560 = _12533.x;
                    float _12569 = mix(mix(float((_12616.x ^ _12616.y) >> 8u) * 5.9604644775390625e-08, float((_12668.x ^ _12668.y) >> 8u) * 5.9604644775390625e-08, _12560), mix(float((_12720.x ^ _12720.y) >> 8u) * 5.9604644775390625e-08, float((_12772.x ^ _12772.y) >> 8u) * 5.9604644775390625e-08, _12560), _12533.y);
                    float2 _11484 = (_4835._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _12792 = fract(_11484);
                    int2 _12795 = int2(floor(_11484));
                    float2 _12803 = (_12792 * _12792) * (float2(3.0) - (_12792 * 2.0));
                    uint2 _12848 = (uint2(_12795) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12850 = _12848.y;
                    uint _12854 = _12848.x + (_12850 * 1664525u);
                    uint2 _37539 = uint2(_12854, _12850 + (_12854 * 1664525u));
                    uint2 _12867 = _37539 ^ (_37539 >> uint2(16u));
                    uint _12869 = _12867.y;
                    uint _12873 = _12867.x + (_12869 * 1664525u);
                    uint2 _37540 = uint2(_12873, _12869 + (_12873 * 1664525u));
                    uint2 _12886 = _37540 ^ (_37540 >> uint2(16u));
                    uint2 _12900 = (uint2(_12795 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12902 = _12900.y;
                    uint _12906 = _12900.x + (_12902 * 1664525u);
                    uint2 _37541 = uint2(_12906, _12902 + (_12906 * 1664525u));
                    uint2 _12919 = _37541 ^ (_37541 >> uint2(16u));
                    uint _12921 = _12919.y;
                    uint _12925 = _12919.x + (_12921 * 1664525u);
                    uint2 _37542 = uint2(_12925, _12921 + (_12925 * 1664525u));
                    uint2 _12938 = _37542 ^ (_37542 >> uint2(16u));
                    uint2 _12952 = (uint2(_12795 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12954 = _12952.y;
                    uint _12958 = _12952.x + (_12954 * 1664525u);
                    uint2 _37543 = uint2(_12958, _12954 + (_12958 * 1664525u));
                    uint2 _12971 = _37543 ^ (_37543 >> uint2(16u));
                    uint _12973 = _12971.y;
                    uint _12977 = _12971.x + (_12973 * 1664525u);
                    uint2 _37544 = uint2(_12977, _12973 + (_12977 * 1664525u));
                    uint2 _12990 = _37544 ^ (_37544 >> uint2(16u));
                    uint2 _13004 = (uint2(_12795 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13006 = _13004.y;
                    uint _13010 = _13004.x + (_13006 * 1664525u);
                    uint2 _37545 = uint2(_13010, _13006 + (_13010 * 1664525u));
                    uint2 _13023 = _37545 ^ (_37545 >> uint2(16u));
                    uint _13025 = _13023.y;
                    uint _13029 = _13023.x + (_13025 * 1664525u);
                    uint2 _37546 = uint2(_13029, _13025 + (_13029 * 1664525u));
                    uint2 _13042 = _37546 ^ (_37546 >> uint2(16u));
                    float _12830 = _12803.x;
                    float _11488 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _12569), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _12569), _11452) * (1.0 - _11464)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_12886.x ^ _12886.y) >> 8u) * 5.9604644775390625e-08, float((_12938.x ^ _12938.y) >> 8u) * 5.9604644775390625e-08, _12830), mix(float((_12990.x ^ _12990.y) >> 8u) * 5.9604644775390625e-08, float((_13042.x ^ _13042.y) >> 8u) * 5.9604644775390625e-08, _12830), _12803.y)));
                    float2 _11490 = _4835._m0.xy * 0.23299999535083770751953125;
                    float2 _13057 = dfdx(_11490);
                    float2 _13059 = dfdy(_11490);
                    float _13064 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _13078 = (0.5 * exp2(log2(fast::max(fast::max(length(_13057), length(_13059)) * _13064, 1.0)))) / _13064;
                    float2 _13086 = fast::clamp(fract(_11490), float2(_13078), float2(1.0 - _13078));
                    float3 _13101 = _1240.sample(_1240Smplr, float2(_13086.x, _13086.y * 0.5), gradient2d(_13057 * float2(1.0, 0.5), _13059 * float2(1.0, 0.5))).xyz;
                    float2 _11500 = (float2(_4835._m0.y, -_4835._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13111 = dfdx(_11500);
                    float2 _13113 = dfdy(_11500);
                    float _13118 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _13132 = (0.5 * exp2(log2(fast::max(fast::max(length(_13111), length(_13113)) * _13118, 1.0)))) / _13118;
                    float2 _13140 = fast::clamp(fract(_11500), float2(_13132), float2(1.0 - _13132));
                    float2 _11514 = float2(1.0) / float2(int2(_1244.get_width(), _1244.get_height()));
                    float2 _11519 = float2(_11514.x, 0.0);
                    float2 _11536 = float2(0.0, _11514.y);
                    float _11554 = floor((_11431.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11575 = (_4835._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13170 = fract(_11575);
                    int2 _13173 = int2(floor(_11575));
                    float2 _13181 = (_13170 * _13170) * (float2(3.0) - (_13170 * 2.0));
                    uint2 _13226 = (uint2(_13173) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13228 = _13226.y;
                    uint _13232 = _13226.x + (_13228 * 1664525u);
                    uint2 _37547 = uint2(_13232, _13228 + (_13232 * 1664525u));
                    uint2 _13245 = _37547 ^ (_37547 >> uint2(16u));
                    uint _13247 = _13245.y;
                    uint _13251 = _13245.x + (_13247 * 1664525u);
                    uint2 _37548 = uint2(_13251, _13247 + (_13251 * 1664525u));
                    uint2 _13264 = _37548 ^ (_37548 >> uint2(16u));
                    uint2 _13278 = (uint2(_13173 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13280 = _13278.y;
                    uint _13284 = _13278.x + (_13280 * 1664525u);
                    uint2 _37549 = uint2(_13284, _13280 + (_13284 * 1664525u));
                    uint2 _13297 = _37549 ^ (_37549 >> uint2(16u));
                    uint _13299 = _13297.y;
                    uint _13303 = _13297.x + (_13299 * 1664525u);
                    uint2 _37550 = uint2(_13303, _13299 + (_13303 * 1664525u));
                    uint2 _13316 = _37550 ^ (_37550 >> uint2(16u));
                    uint2 _13330 = (uint2(_13173 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13332 = _13330.y;
                    uint _13336 = _13330.x + (_13332 * 1664525u);
                    uint2 _37551 = uint2(_13336, _13332 + (_13336 * 1664525u));
                    uint2 _13349 = _37551 ^ (_37551 >> uint2(16u));
                    uint _13351 = _13349.y;
                    uint _13355 = _13349.x + (_13351 * 1664525u);
                    uint2 _37552 = uint2(_13355, _13351 + (_13355 * 1664525u));
                    uint2 _13368 = _37552 ^ (_37552 >> uint2(16u));
                    uint2 _13382 = (uint2(_13173 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13384 = _13382.y;
                    uint _13388 = _13382.x + (_13384 * 1664525u);
                    uint2 _37553 = uint2(_13388, _13384 + (_13388 * 1664525u));
                    uint2 _13401 = _37553 ^ (_37553 >> uint2(16u));
                    uint _13403 = _13401.y;
                    uint _13407 = _13401.x + (_13403 * 1664525u);
                    uint2 _37554 = uint2(_13407, _13403 + (_13407 * 1664525u));
                    uint2 _13420 = _37554 ^ (_37554 >> uint2(16u));
                    float _13208 = _13181.x;
                    float _11579 = ((_11459 - _11449) * ((dot(float2(_1244.sample(_1244Smplr, (_11428 + _11519)).z - _1244.sample(_1244Smplr, (_11428 - _11519)).z, _1244.sample(_1244Smplr, (_11428 - _11536)).z - _1244.sample(_1244Smplr, (_11428 + _11536)).z), float2(-sin(_11554), cos(_11554))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13264.x ^ _13264.y) >> 8u) * 5.9604644775390625e-08, float((_13316.x ^ _13316.y) >> 8u) * 5.9604644775390625e-08, _13208), mix(float((_13368.x ^ _13368.y) >> 8u) * 5.9604644775390625e-08, float((_13420.x ^ _13420.y) >> 8u) * 5.9604644775390625e-08, _13208), _13181.y) - 0.5));
                    float _11582 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11459);
                    float2 _11596 = (_4835._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _13440 = fract(_11596);
                    int2 _13443 = int2(floor(_11596));
                    float2 _13451 = (_13440 * _13440) * (float2(3.0) - (_13440 * 2.0));
                    uint2 _13496 = (uint2(_13443) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13498 = _13496.y;
                    uint _13502 = _13496.x + (_13498 * 1664525u);
                    uint2 _37555 = uint2(_13502, _13498 + (_13502 * 1664525u));
                    uint2 _13515 = _37555 ^ (_37555 >> uint2(16u));
                    uint _13517 = _13515.y;
                    uint _13521 = _13515.x + (_13517 * 1664525u);
                    uint2 _37556 = uint2(_13521, _13517 + (_13521 * 1664525u));
                    uint2 _13534 = _37556 ^ (_37556 >> uint2(16u));
                    uint2 _13548 = (uint2(_13443 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13550 = _13548.y;
                    uint _13554 = _13548.x + (_13550 * 1664525u);
                    uint2 _37557 = uint2(_13554, _13550 + (_13554 * 1664525u));
                    uint2 _13567 = _37557 ^ (_37557 >> uint2(16u));
                    uint _13569 = _13567.y;
                    uint _13573 = _13567.x + (_13569 * 1664525u);
                    uint2 _37558 = uint2(_13573, _13569 + (_13573 * 1664525u));
                    uint2 _13586 = _37558 ^ (_37558 >> uint2(16u));
                    uint2 _13600 = (uint2(_13443 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13602 = _13600.y;
                    uint _13606 = _13600.x + (_13602 * 1664525u);
                    uint2 _37559 = uint2(_13606, _13602 + (_13606 * 1664525u));
                    uint2 _13619 = _37559 ^ (_37559 >> uint2(16u));
                    uint _13621 = _13619.y;
                    uint _13625 = _13619.x + (_13621 * 1664525u);
                    uint2 _37560 = uint2(_13625, _13621 + (_13625 * 1664525u));
                    uint2 _13638 = _37560 ^ (_37560 >> uint2(16u));
                    uint2 _13652 = (uint2(_13443 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13654 = _13652.y;
                    uint _13658 = _13652.x + (_13654 * 1664525u);
                    uint2 _37561 = uint2(_13658, _13654 + (_13658 * 1664525u));
                    uint2 _13671 = _37561 ^ (_37561 >> uint2(16u));
                    uint _13673 = _13671.y;
                    uint _13677 = _13671.x + (_13673 * 1664525u);
                    uint2 _37562 = uint2(_13677, _13673 + (_13677 * 1664525u));
                    uint2 _13690 = _37562 ^ (_37562 >> uint2(16u));
                    float _13478 = _13451.x;
                    float2 _11611 = (_4835._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _13710 = fract(_11611);
                    int2 _13713 = int2(floor(_11611));
                    float2 _13721 = (_13710 * _13710) * (float2(3.0) - (_13710 * 2.0));
                    uint2 _13766 = (uint2(_13713) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13768 = _13766.y;
                    uint _13772 = _13766.x + (_13768 * 1664525u);
                    uint2 _37563 = uint2(_13772, _13768 + (_13772 * 1664525u));
                    uint2 _13785 = _37563 ^ (_37563 >> uint2(16u));
                    uint _13787 = _13785.y;
                    uint _13791 = _13785.x + (_13787 * 1664525u);
                    uint2 _37564 = uint2(_13791, _13787 + (_13791 * 1664525u));
                    uint2 _13804 = _37564 ^ (_37564 >> uint2(16u));
                    uint2 _13818 = (uint2(_13713 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13820 = _13818.y;
                    uint _13824 = _13818.x + (_13820 * 1664525u);
                    uint2 _37565 = uint2(_13824, _13820 + (_13824 * 1664525u));
                    uint2 _13837 = _37565 ^ (_37565 >> uint2(16u));
                    uint _13839 = _13837.y;
                    uint _13843 = _13837.x + (_13839 * 1664525u);
                    uint2 _37566 = uint2(_13843, _13839 + (_13843 * 1664525u));
                    uint2 _13856 = _37566 ^ (_37566 >> uint2(16u));
                    uint2 _13870 = (uint2(_13713 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13872 = _13870.y;
                    uint _13876 = _13870.x + (_13872 * 1664525u);
                    uint2 _37567 = uint2(_13876, _13872 + (_13876 * 1664525u));
                    uint2 _13889 = _37567 ^ (_37567 >> uint2(16u));
                    uint _13891 = _13889.y;
                    uint _13895 = _13889.x + (_13891 * 1664525u);
                    uint2 _37568 = uint2(_13895, _13891 + (_13895 * 1664525u));
                    uint2 _13908 = _37568 ^ (_37568 >> uint2(16u));
                    uint2 _13922 = (uint2(_13713 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13924 = _13922.y;
                    uint _13928 = _13922.x + (_13924 * 1664525u);
                    uint2 _37569 = uint2(_13928, _13924 + (_13928 * 1664525u));
                    uint2 _13941 = _37569 ^ (_37569 >> uint2(16u));
                    uint _13943 = _13941.y;
                    uint _13947 = _13941.x + (_13943 * 1664525u);
                    uint2 _37570 = uint2(_13947, _13943 + (_13947 * 1664525u));
                    uint2 _13960 = _37570 ^ (_37570 >> uint2(16u));
                    float _13748 = _13721.x;
                    float2 _11617 = (_4835._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _13980 = fract(_11617);
                    int2 _13983 = int2(floor(_11617));
                    float2 _13991 = (_13980 * _13980) * (float2(3.0) - (_13980 * 2.0));
                    uint2 _14036 = (uint2(_13983) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14038 = _14036.y;
                    uint _14042 = _14036.x + (_14038 * 1664525u);
                    uint2 _37571 = uint2(_14042, _14038 + (_14042 * 1664525u));
                    uint2 _14055 = _37571 ^ (_37571 >> uint2(16u));
                    uint _14057 = _14055.y;
                    uint _14061 = _14055.x + (_14057 * 1664525u);
                    uint2 _37572 = uint2(_14061, _14057 + (_14061 * 1664525u));
                    uint2 _14074 = _37572 ^ (_37572 >> uint2(16u));
                    uint2 _14088 = (uint2(_13983 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14090 = _14088.y;
                    uint _14094 = _14088.x + (_14090 * 1664525u);
                    uint2 _37573 = uint2(_14094, _14090 + (_14094 * 1664525u));
                    uint2 _14107 = _37573 ^ (_37573 >> uint2(16u));
                    uint _14109 = _14107.y;
                    uint _14113 = _14107.x + (_14109 * 1664525u);
                    uint2 _37574 = uint2(_14113, _14109 + (_14113 * 1664525u));
                    uint2 _14126 = _37574 ^ (_37574 >> uint2(16u));
                    uint2 _14140 = (uint2(_13983 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14142 = _14140.y;
                    uint _14146 = _14140.x + (_14142 * 1664525u);
                    uint2 _37575 = uint2(_14146, _14142 + (_14146 * 1664525u));
                    uint2 _14159 = _37575 ^ (_37575 >> uint2(16u));
                    uint _14161 = _14159.y;
                    uint _14165 = _14159.x + (_14161 * 1664525u);
                    uint2 _37576 = uint2(_14165, _14161 + (_14165 * 1664525u));
                    uint2 _14178 = _37576 ^ (_37576 >> uint2(16u));
                    uint2 _14192 = (uint2(_13983 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14194 = _14192.y;
                    uint _14198 = _14192.x + (_14194 * 1664525u);
                    uint2 _37577 = uint2(_14198, _14194 + (_14198 * 1664525u));
                    uint2 _14211 = _37577 ^ (_37577 >> uint2(16u));
                    uint _14213 = _14211.y;
                    uint _14217 = _14211.x + (_14213 * 1664525u);
                    uint2 _37578 = uint2(_14217, _14213 + (_14217 * 1664525u));
                    uint2 _14230 = _37578 ^ (_37578 >> uint2(16u));
                    float _14018 = _13991.x;
                    float _11634 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11579))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11459))) * _11582) * _11464) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_13804.x ^ _13804.y) >> 8u) * 5.9604644775390625e-08, float((_13856.x ^ _13856.y) >> 8u) * 5.9604644775390625e-08, _13748), mix(float((_13908.x ^ _13908.y) >> 8u) * 5.9604644775390625e-08, float((_13960.x ^ _13960.y) >> 8u) * 5.9604644775390625e-08, _13748), _13721.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14074.x ^ _14074.y) >> 8u) * 5.9604644775390625e-08, float((_14126.x ^ _14126.y) >> 8u) * 5.9604644775390625e-08, _14018), mix(float((_14178.x ^ _14178.y) >> 8u) * 5.9604644775390625e-08, float((_14230.x ^ _14230.y) >> 8u) * 5.9604644775390625e-08, _14018), _13991.y)));
                    float3 _11639 = (_13101 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1240.sample(_1240Smplr, float2(_13140.x, _13140.y * 0.5), gradient2d(_13111 * float2(1.0, 0.5), _13113 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11579 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11579 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_13534.x ^ _13534.y) >> 8u) * 5.9604644775390625e-08, float((_13586.x ^ _13586.y) >> 8u) * 5.9604644775390625e-08, _13478), mix(float((_13638.x ^ _13638.y) >> 8u) * 5.9604644775390625e-08, float((_13690.x ^ _13690.y) >> 8u) * 5.9604644775390625e-08, _13478), _13451.y))) * _11582) * _11464)));
                    float3 _11646 = mix(_11639, _11639 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _11634));
                    float _11660 = _11424.x;
                    float _11667 = _11424.y;
                    float _11679 = _11431.w * 63.75;
                    float2 _11683 = (_4835._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _14250 = fract(_11683);
                    int2 _14253 = int2(floor(_11683));
                    float2 _14261 = (_14250 * _14250) * (float2(3.0) - (_14250 * 2.0));
                    uint2 _14306 = (uint2(_14253) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14308 = _14306.y;
                    uint _14312 = _14306.x + (_14308 * 1664525u);
                    uint2 _37579 = uint2(_14312, _14308 + (_14312 * 1664525u));
                    uint2 _14325 = _37579 ^ (_37579 >> uint2(16u));
                    uint _14327 = _14325.y;
                    uint _14331 = _14325.x + (_14327 * 1664525u);
                    uint2 _37580 = uint2(_14331, _14327 + (_14331 * 1664525u));
                    uint2 _14344 = _37580 ^ (_37580 >> uint2(16u));
                    uint2 _14358 = (uint2(_14253 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14360 = _14358.y;
                    uint _14364 = _14358.x + (_14360 * 1664525u);
                    uint2 _37581 = uint2(_14364, _14360 + (_14364 * 1664525u));
                    uint2 _14377 = _37581 ^ (_37581 >> uint2(16u));
                    uint _14379 = _14377.y;
                    uint _14383 = _14377.x + (_14379 * 1664525u);
                    uint2 _37582 = uint2(_14383, _14379 + (_14383 * 1664525u));
                    uint2 _14396 = _37582 ^ (_37582 >> uint2(16u));
                    uint2 _14410 = (uint2(_14253 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14412 = _14410.y;
                    uint _14416 = _14410.x + (_14412 * 1664525u);
                    uint2 _37583 = uint2(_14416, _14412 + (_14416 * 1664525u));
                    uint2 _14429 = _37583 ^ (_37583 >> uint2(16u));
                    uint _14431 = _14429.y;
                    uint _14435 = _14429.x + (_14431 * 1664525u);
                    uint2 _37584 = uint2(_14435, _14431 + (_14435 * 1664525u));
                    uint2 _14448 = _37584 ^ (_37584 >> uint2(16u));
                    uint2 _14462 = (uint2(_14253 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14464 = _14462.y;
                    uint _14468 = _14462.x + (_14464 * 1664525u);
                    uint2 _37585 = uint2(_14468, _14464 + (_14468 * 1664525u));
                    uint2 _14481 = _37585 ^ (_37585 >> uint2(16u));
                    uint _14483 = _14481.y;
                    uint _14487 = _14481.x + (_14483 * 1664525u);
                    uint2 _37586 = uint2(_14487, _14483 + (_14487 * 1664525u));
                    uint2 _14500 = _37586 ^ (_37586 >> uint2(16u));
                    float _14288 = _14261.x;
                    float _11686 = (mix(mix(float((_14344.x ^ _14344.y) >> 8u) * 5.9604644775390625e-08, float((_14396.x ^ _14396.y) >> 8u) * 5.9604644775390625e-08, _14288), mix(float((_14448.x ^ _14448.y) >> 8u) * 5.9604644775390625e-08, float((_14500.x ^ _14500.y) >> 8u) * 5.9604644775390625e-08, _14288), _14261.y) - 0.5) * 1.60000002384185791015625;
                    float _11697 = (1.0 - smoothstep(1.0 + _11686, 3.0 + _11686, _11679)) * (1.0 - step(60.0, _11679));
                    float3 _11709 = fast::normalize(_4835._m1);
                    float2 _11713 = (_4835._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _14520 = fract(_11713);
                    int2 _14523 = int2(floor(_11713));
                    float2 _14531 = (_14520 * _14520) * (float2(3.0) - (_14520 * 2.0));
                    uint2 _14576 = (uint2(_14523) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14578 = _14576.y;
                    uint _14582 = _14576.x + (_14578 * 1664525u);
                    uint2 _37587 = uint2(_14582, _14578 + (_14582 * 1664525u));
                    uint2 _14595 = _37587 ^ (_37587 >> uint2(16u));
                    uint _14597 = _14595.y;
                    uint _14601 = _14595.x + (_14597 * 1664525u);
                    uint2 _37588 = uint2(_14601, _14597 + (_14601 * 1664525u));
                    uint2 _14614 = _37588 ^ (_37588 >> uint2(16u));
                    uint2 _14628 = (uint2(_14523 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14630 = _14628.y;
                    uint _14634 = _14628.x + (_14630 * 1664525u);
                    uint2 _37589 = uint2(_14634, _14630 + (_14634 * 1664525u));
                    uint2 _14647 = _37589 ^ (_37589 >> uint2(16u));
                    uint _14649 = _14647.y;
                    uint _14653 = _14647.x + (_14649 * 1664525u);
                    uint2 _37590 = uint2(_14653, _14649 + (_14653 * 1664525u));
                    uint2 _14666 = _37590 ^ (_37590 >> uint2(16u));
                    uint2 _14680 = (uint2(_14523 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14682 = _14680.y;
                    uint _14686 = _14680.x + (_14682 * 1664525u);
                    uint2 _37591 = uint2(_14686, _14682 + (_14686 * 1664525u));
                    uint2 _14699 = _37591 ^ (_37591 >> uint2(16u));
                    uint _14701 = _14699.y;
                    uint _14705 = _14699.x + (_14701 * 1664525u);
                    uint2 _37592 = uint2(_14705, _14701 + (_14705 * 1664525u));
                    uint2 _14718 = _37592 ^ (_37592 >> uint2(16u));
                    uint2 _14732 = (uint2(_14523 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14734 = _14732.y;
                    uint _14738 = _14732.x + (_14734 * 1664525u);
                    uint2 _37593 = uint2(_14738, _14734 + (_14738 * 1664525u));
                    uint2 _14751 = _37593 ^ (_37593 >> uint2(16u));
                    uint _14753 = _14751.y;
                    uint _14757 = _14751.x + (_14753 * 1664525u);
                    uint2 _37594 = uint2(_14757, _14753 + (_14757 * 1664525u));
                    uint2 _14770 = _37594 ^ (_37594 >> uint2(16u));
                    float _14558 = _14531.x;
                    float2 _11720 = (_4835._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _14790 = fract(_11720);
                    int2 _14793 = int2(floor(_11720));
                    float2 _14801 = (_14790 * _14790) * (float2(3.0) - (_14790 * 2.0));
                    uint2 _14846 = (uint2(_14793) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14848 = _14846.y;
                    uint _14852 = _14846.x + (_14848 * 1664525u);
                    uint2 _37595 = uint2(_14852, _14848 + (_14852 * 1664525u));
                    uint2 _14865 = _37595 ^ (_37595 >> uint2(16u));
                    uint _14867 = _14865.y;
                    uint _14871 = _14865.x + (_14867 * 1664525u);
                    uint2 _37596 = uint2(_14871, _14867 + (_14871 * 1664525u));
                    uint2 _14884 = _37596 ^ (_37596 >> uint2(16u));
                    uint2 _14898 = (uint2(_14793 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14900 = _14898.y;
                    uint _14904 = _14898.x + (_14900 * 1664525u);
                    uint2 _37597 = uint2(_14904, _14900 + (_14904 * 1664525u));
                    uint2 _14917 = _37597 ^ (_37597 >> uint2(16u));
                    uint _14919 = _14917.y;
                    uint _14923 = _14917.x + (_14919 * 1664525u);
                    uint2 _37598 = uint2(_14923, _14919 + (_14923 * 1664525u));
                    uint2 _14936 = _37598 ^ (_37598 >> uint2(16u));
                    uint2 _14950 = (uint2(_14793 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14952 = _14950.y;
                    uint _14956 = _14950.x + (_14952 * 1664525u);
                    uint2 _37599 = uint2(_14956, _14952 + (_14956 * 1664525u));
                    uint2 _14969 = _37599 ^ (_37599 >> uint2(16u));
                    uint _14971 = _14969.y;
                    uint _14975 = _14969.x + (_14971 * 1664525u);
                    uint2 _37600 = uint2(_14975, _14971 + (_14975 * 1664525u));
                    uint2 _14988 = _37600 ^ (_37600 >> uint2(16u));
                    uint2 _15002 = (uint2(_14793 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15004 = _15002.y;
                    uint _15008 = _15002.x + (_15004 * 1664525u);
                    uint2 _37601 = uint2(_15008, _15004 + (_15008 * 1664525u));
                    uint2 _15021 = _37601 ^ (_37601 >> uint2(16u));
                    uint _15023 = _15021.y;
                    uint _15027 = _15021.x + (_15023 * 1664525u);
                    uint2 _37602 = uint2(_15027, _15023 + (_15027 * 1664525u));
                    uint2 _15040 = _37602 ^ (_37602 >> uint2(16u));
                    float _14828 = _14801.x;
                    float2 _11728 = (_4835._m0.xy * 9.0) + float2(71.0);
                    float2 _15060 = fract(_11728);
                    int2 _15063 = int2(floor(_11728));
                    float2 _15071 = (_15060 * _15060) * (float2(3.0) - (_15060 * 2.0));
                    uint2 _15116 = (uint2(_15063) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15118 = _15116.y;
                    uint _15122 = _15116.x + (_15118 * 1664525u);
                    uint2 _37603 = uint2(_15122, _15118 + (_15122 * 1664525u));
                    uint2 _15135 = _37603 ^ (_37603 >> uint2(16u));
                    uint _15137 = _15135.y;
                    uint _15141 = _15135.x + (_15137 * 1664525u);
                    uint2 _37604 = uint2(_15141, _15137 + (_15141 * 1664525u));
                    uint2 _15154 = _37604 ^ (_37604 >> uint2(16u));
                    uint2 _15168 = (uint2(_15063 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15170 = _15168.y;
                    uint _15174 = _15168.x + (_15170 * 1664525u);
                    uint2 _37605 = uint2(_15174, _15170 + (_15174 * 1664525u));
                    uint2 _15187 = _37605 ^ (_37605 >> uint2(16u));
                    uint _15189 = _15187.y;
                    uint _15193 = _15187.x + (_15189 * 1664525u);
                    uint2 _37606 = uint2(_15193, _15189 + (_15193 * 1664525u));
                    uint2 _15206 = _37606 ^ (_37606 >> uint2(16u));
                    uint2 _15220 = (uint2(_15063 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15222 = _15220.y;
                    uint _15226 = _15220.x + (_15222 * 1664525u);
                    uint2 _37607 = uint2(_15226, _15222 + (_15226 * 1664525u));
                    uint2 _15239 = _37607 ^ (_37607 >> uint2(16u));
                    uint _15241 = _15239.y;
                    uint _15245 = _15239.x + (_15241 * 1664525u);
                    uint2 _37608 = uint2(_15245, _15241 + (_15245 * 1664525u));
                    uint2 _15258 = _37608 ^ (_37608 >> uint2(16u));
                    uint2 _15272 = (uint2(_15063 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15274 = _15272.y;
                    uint _15278 = _15272.x + (_15274 * 1664525u);
                    uint2 _37609 = uint2(_15278, _15274 + (_15278 * 1664525u));
                    uint2 _15291 = _37609 ^ (_37609 >> uint2(16u));
                    uint _15293 = _15291.y;
                    uint _15297 = _15291.x + (_15293 * 1664525u);
                    uint2 _37610 = uint2(_15297, _15293 + (_15297 * 1664525u));
                    uint2 _15310 = _37610 ^ (_37610 >> uint2(16u));
                    float _15098 = _15071.x;
                    float _11732 = (((mix(mix(float((_14614.x ^ _14614.y) >> 8u) * 5.9604644775390625e-08, float((_14666.x ^ _14666.y) >> 8u) * 5.9604644775390625e-08, _14558), mix(float((_14718.x ^ _14718.y) >> 8u) * 5.9604644775390625e-08, float((_14770.x ^ _14770.y) >> 8u) * 5.9604644775390625e-08, _14558), _14531.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_14884.x ^ _14884.y) >> 8u) * 5.9604644775390625e-08, float((_14936.x ^ _14936.y) >> 8u) * 5.9604644775390625e-08, _14828), mix(float((_14988.x ^ _14988.y) >> 8u) * 5.9604644775390625e-08, float((_15040.x ^ _15040.y) >> 8u) * 5.9604644775390625e-08, _14828), _14801.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_15154.x ^ _15154.y) >> 8u) * 5.9604644775390625e-08, float((_15206.x ^ _15206.y) >> 8u) * 5.9604644775390625e-08, _15098), mix(float((_15258.x ^ _15258.y) >> 8u) * 5.9604644775390625e-08, float((_15310.x ^ _15310.y) >> 8u) * 5.9604644775390625e-08, _15098), _15071.y) - 0.5) * 0.02999999932944774627685546875);
                    float _11735 = _11709.z;
                    float _11738 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _11735 + fast::clamp(_11732, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _11742 = powr(abs(_11709.xy), float2(4.0));
                    float2 _11751 = _11742 / float2((_11742.x + _11742.y) + 9.9999997473787516355514526367188e-05);
                    float _11757 = _11751.x;
                    float _11758 = mix(_4835._m0.y, _4835._m0.x, _11757);
                    float2 _11769 = float2(_4835._m0.xz);
                    float2 _11770 = _11769 * 0.20000000298023223876953125;
                    float2 _15325 = dfdx(_11770);
                    float2 _15327 = dfdy(_11770);
                    float _15332 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _15346 = (0.5 * exp2(log2(fast::max(fast::max(length(_15325), length(_15327)) * _15332, 1.0)))) / _15332;
                    float2 _15354 = fast::clamp(fract(_11770), float2(_15346), float2(1.0 - _15346));
                    float2 _11776 = float2(_4835._m0.yz);
                    float2 _11777 = _11776 * 0.20000000298023223876953125;
                    float2 _15379 = dfdx(_11777);
                    float2 _15381 = dfdy(_11777);
                    float _15386 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _15400 = (0.5 * exp2(log2(fast::max(fast::max(length(_15379), length(_15381)) * _15386, 1.0)))) / _15386;
                    float2 _15408 = fast::clamp(fract(_11777), float2(_15400), float2(1.0 - _15400));
                    float3 _11781 = float3(_11757);
                    float2 _11784 = _4835._m0.xy * 0.20000000298023223876953125;
                    float2 _15433 = dfdx(_11784);
                    float2 _15435 = dfdy(_11784);
                    float _15440 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _15454 = (0.5 * exp2(log2(fast::max(fast::max(length(_15433), length(_15435)) * _15440, 1.0)))) / _15440;
                    float2 _15462 = fast::clamp(fract(_11784), float2(_15454), float2(1.0 - _15454));
                    float3 _11787 = float3(smoothstep(0.5, 0.800000011920928955078125, _11735));
                    float2 _11796 = (_11769 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15487 = dfdx(_11796);
                    float2 _15489 = dfdy(_11796);
                    float _15494 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _15508 = (0.5 * exp2(log2(fast::max(fast::max(length(_15487), length(_15489)) * _15494, 1.0)))) / _15494;
                    float2 _15516 = fast::clamp(fract(_11796), float2(_15508), float2(1.0 - _15508));
                    float2 _11805 = (_11776 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15541 = dfdx(_11805);
                    float2 _15543 = dfdy(_11805);
                    float _15548 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _15562 = (0.5 * exp2(log2(fast::max(fast::max(length(_15541), length(_15543)) * _15548, 1.0)))) / _15548;
                    float2 _15570 = fast::clamp(fract(_11805), float2(_15562), float2(1.0 - _15562));
                    float2 _11814 = (_4835._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _15595 = dfdx(_11814);
                    float2 _15597 = dfdy(_11814);
                    float _15602 = float(int2(_1240.get_width(), _1240.get_height()).x);
                    float _15616 = (0.5 * exp2(log2(fast::max(fast::max(length(_15595), length(_15597)) * _15602, 1.0)))) / _15602;
                    float2 _15624 = fast::clamp(fract(_11814), float2(_15616), float2(1.0 - _15616));
                    float2 _11822 = (_4835._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _15654 = fract(_11822);
                    int2 _15657 = int2(floor(_11822));
                    float2 _15665 = (_15654 * _15654) * (float2(3.0) - (_15654 * 2.0));
                    uint2 _15710 = (uint2(_15657) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15712 = _15710.y;
                    uint _15716 = _15710.x + (_15712 * 1664525u);
                    uint2 _37611 = uint2(_15716, _15712 + (_15716 * 1664525u));
                    uint2 _15729 = _37611 ^ (_37611 >> uint2(16u));
                    uint _15731 = _15729.y;
                    uint _15735 = _15729.x + (_15731 * 1664525u);
                    uint2 _37612 = uint2(_15735, _15731 + (_15735 * 1664525u));
                    uint2 _15748 = _37612 ^ (_37612 >> uint2(16u));
                    uint2 _15762 = (uint2(_15657 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15764 = _15762.y;
                    uint _15768 = _15762.x + (_15764 * 1664525u);
                    uint2 _37613 = uint2(_15768, _15764 + (_15768 * 1664525u));
                    uint2 _15781 = _37613 ^ (_37613 >> uint2(16u));
                    uint _15783 = _15781.y;
                    uint _15787 = _15781.x + (_15783 * 1664525u);
                    uint2 _37614 = uint2(_15787, _15783 + (_15787 * 1664525u));
                    uint2 _15800 = _37614 ^ (_37614 >> uint2(16u));
                    uint2 _15814 = (uint2(_15657 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15816 = _15814.y;
                    uint _15820 = _15814.x + (_15816 * 1664525u);
                    uint2 _37615 = uint2(_15820, _15816 + (_15820 * 1664525u));
                    uint2 _15833 = _37615 ^ (_37615 >> uint2(16u));
                    uint _15835 = _15833.y;
                    uint _15839 = _15833.x + (_15835 * 1664525u);
                    uint2 _37616 = uint2(_15839, _15835 + (_15839 * 1664525u));
                    uint2 _15852 = _37616 ^ (_37616 >> uint2(16u));
                    uint2 _15866 = (uint2(_15657 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15868 = _15866.y;
                    uint _15872 = _15866.x + (_15868 * 1664525u);
                    uint2 _37617 = uint2(_15872, _15868 + (_15872 * 1664525u));
                    uint2 _15885 = _37617 ^ (_37617 >> uint2(16u));
                    uint _15887 = _15885.y;
                    uint _15891 = _15885.x + (_15887 * 1664525u);
                    uint2 _37618 = uint2(_15891, _15887 + (_15891 * 1664525u));
                    uint2 _15904 = _37618 ^ (_37618 >> uint2(16u));
                    float _15692 = _15665.x;
                    float2 _11835 = (float2(_4835._m0.x + _4835._m0.y, _4835._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _15924 = fract(_11835);
                    int2 _15927 = int2(floor(_11835));
                    float2 _15935 = (_15924 * _15924) * (float2(3.0) - (_15924 * 2.0));
                    uint2 _15980 = (uint2(_15927) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15982 = _15980.y;
                    uint _15986 = _15980.x + (_15982 * 1664525u);
                    uint2 _37619 = uint2(_15986, _15982 + (_15986 * 1664525u));
                    uint2 _15999 = _37619 ^ (_37619 >> uint2(16u));
                    uint _16001 = _15999.y;
                    uint _16005 = _15999.x + (_16001 * 1664525u);
                    uint2 _37620 = uint2(_16005, _16001 + (_16005 * 1664525u));
                    uint2 _16018 = _37620 ^ (_37620 >> uint2(16u));
                    uint2 _16032 = (uint2(_15927 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16034 = _16032.y;
                    uint _16038 = _16032.x + (_16034 * 1664525u);
                    uint2 _37621 = uint2(_16038, _16034 + (_16038 * 1664525u));
                    uint2 _16051 = _37621 ^ (_37621 >> uint2(16u));
                    uint _16053 = _16051.y;
                    uint _16057 = _16051.x + (_16053 * 1664525u);
                    uint2 _37622 = uint2(_16057, _16053 + (_16057 * 1664525u));
                    uint2 _16070 = _37622 ^ (_37622 >> uint2(16u));
                    uint2 _16084 = (uint2(_15927 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16086 = _16084.y;
                    uint _16090 = _16084.x + (_16086 * 1664525u);
                    uint2 _37623 = uint2(_16090, _16086 + (_16090 * 1664525u));
                    uint2 _16103 = _37623 ^ (_37623 >> uint2(16u));
                    uint _16105 = _16103.y;
                    uint _16109 = _16103.x + (_16105 * 1664525u);
                    uint2 _37624 = uint2(_16109, _16105 + (_16109 * 1664525u));
                    uint2 _16122 = _37624 ^ (_37624 >> uint2(16u));
                    uint2 _16136 = (uint2(_15927 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16138 = _16136.y;
                    uint _16142 = _16136.x + (_16138 * 1664525u);
                    uint2 _37625 = uint2(_16142, _16138 + (_16142 * 1664525u));
                    uint2 _16155 = _37625 ^ (_37625 >> uint2(16u));
                    uint _16157 = _16155.y;
                    uint _16161 = _16155.x + (_16157 * 1664525u);
                    uint2 _37626 = uint2(_16161, _16157 + (_16161 * 1664525u));
                    uint2 _16174 = _37626 ^ (_37626 >> uint2(16u));
                    float _15962 = _15935.x;
                    float2 _11858 = float2(_11758 * 0.17000000178813934326171875, _4835._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _16194 = fract(_11858);
                    int2 _16197 = int2(floor(_11858));
                    float2 _16205 = (_16194 * _16194) * (float2(3.0) - (_16194 * 2.0));
                    uint2 _16250 = (uint2(_16197) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16252 = _16250.y;
                    uint _16256 = _16250.x + (_16252 * 1664525u);
                    uint2 _37627 = uint2(_16256, _16252 + (_16256 * 1664525u));
                    uint2 _16269 = _37627 ^ (_37627 >> uint2(16u));
                    uint _16271 = _16269.y;
                    uint _16275 = _16269.x + (_16271 * 1664525u);
                    uint2 _37628 = uint2(_16275, _16271 + (_16275 * 1664525u));
                    uint2 _16288 = _37628 ^ (_37628 >> uint2(16u));
                    uint2 _16302 = (uint2(_16197 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16304 = _16302.y;
                    uint _16308 = _16302.x + (_16304 * 1664525u);
                    uint2 _37629 = uint2(_16308, _16304 + (_16308 * 1664525u));
                    uint2 _16321 = _37629 ^ (_37629 >> uint2(16u));
                    uint _16323 = _16321.y;
                    uint _16327 = _16321.x + (_16323 * 1664525u);
                    uint2 _37630 = uint2(_16327, _16323 + (_16327 * 1664525u));
                    uint2 _16340 = _37630 ^ (_37630 >> uint2(16u));
                    uint2 _16354 = (uint2(_16197 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16356 = _16354.y;
                    uint _16360 = _16354.x + (_16356 * 1664525u);
                    uint2 _37631 = uint2(_16360, _16356 + (_16360 * 1664525u));
                    uint2 _16373 = _37631 ^ (_37631 >> uint2(16u));
                    uint _16375 = _16373.y;
                    uint _16379 = _16373.x + (_16375 * 1664525u);
                    uint2 _37632 = uint2(_16379, _16375 + (_16379 * 1664525u));
                    uint2 _16392 = _37632 ^ (_37632 >> uint2(16u));
                    uint2 _16406 = (uint2(_16197 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16408 = _16406.y;
                    uint _16412 = _16406.x + (_16408 * 1664525u);
                    uint2 _37633 = uint2(_16412, _16408 + (_16412 * 1664525u));
                    uint2 _16425 = _37633 ^ (_37633 >> uint2(16u));
                    uint _16427 = _16425.y;
                    uint _16431 = _16425.x + (_16427 * 1664525u);
                    uint2 _37634 = uint2(_16431, _16427 + (_16431 * 1664525u));
                    uint2 _16444 = _37634 ^ (_37634 >> uint2(16u));
                    float _16232 = _16205.x;
                    float2 _11869 = float2(_11758 * 0.300000011920928955078125, 3.0);
                    float2 _16464 = fract(_11869);
                    int2 _16467 = int2(floor(_11869));
                    float2 _16475 = (_16464 * _16464) * (float2(3.0) - (_16464 * 2.0));
                    uint2 _16520 = (uint2(_16467) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16522 = _16520.y;
                    uint _16526 = _16520.x + (_16522 * 1664525u);
                    uint2 _37635 = uint2(_16526, _16522 + (_16526 * 1664525u));
                    uint2 _16539 = _37635 ^ (_37635 >> uint2(16u));
                    uint _16541 = _16539.y;
                    uint _16545 = _16539.x + (_16541 * 1664525u);
                    uint2 _37636 = uint2(_16545, _16541 + (_16545 * 1664525u));
                    uint2 _16558 = _37636 ^ (_37636 >> uint2(16u));
                    uint2 _16572 = (uint2(_16467 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16574 = _16572.y;
                    uint _16578 = _16572.x + (_16574 * 1664525u);
                    uint2 _37637 = uint2(_16578, _16574 + (_16578 * 1664525u));
                    uint2 _16591 = _37637 ^ (_37637 >> uint2(16u));
                    uint _16593 = _16591.y;
                    uint _16597 = _16591.x + (_16593 * 1664525u);
                    uint2 _37638 = uint2(_16597, _16593 + (_16597 * 1664525u));
                    uint2 _16610 = _37638 ^ (_37638 >> uint2(16u));
                    uint2 _16624 = (uint2(_16467 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16626 = _16624.y;
                    uint _16630 = _16624.x + (_16626 * 1664525u);
                    uint2 _37639 = uint2(_16630, _16626 + (_16630 * 1664525u));
                    uint2 _16643 = _37639 ^ (_37639 >> uint2(16u));
                    uint _16645 = _16643.y;
                    uint _16649 = _16643.x + (_16645 * 1664525u);
                    uint2 _37640 = uint2(_16649, _16645 + (_16649 * 1664525u));
                    uint2 _16662 = _37640 ^ (_37640 >> uint2(16u));
                    uint2 _16676 = (uint2(_16467 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16678 = _16676.y;
                    uint _16682 = _16676.x + (_16678 * 1664525u);
                    uint2 _37641 = uint2(_16682, _16678 + (_16682 * 1664525u));
                    uint2 _16695 = _37641 ^ (_37641 >> uint2(16u));
                    uint _16697 = _16695.y;
                    uint _16701 = _16695.x + (_16697 * 1664525u);
                    uint2 _37642 = uint2(_16701, _16697 + (_16701 * 1664525u));
                    uint2 _16714 = _37642 ^ (_37642 >> uint2(16u));
                    float _16502 = _16475.x;
                    float _11873 = fract(((_4835._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_16288.x ^ _16288.y) >> 8u) * 5.9604644775390625e-08, float((_16340.x ^ _16340.y) >> 8u) * 5.9604644775390625e-08, _16232), mix(float((_16392.x ^ _16392.y) >> 8u) * 5.9604644775390625e-08, float((_16444.x ^ _16444.y) >> 8u) * 5.9604644775390625e-08, _16232), _16205.y))) + (0.5 * mix(mix(float((_16558.x ^ _16558.y) >> 8u) * 5.9604644775390625e-08, float((_16610.x ^ _16610.y) >> 8u) * 5.9604644775390625e-08, _16502), mix(float((_16662.x ^ _16662.y) >> 8u) * 5.9604644775390625e-08, float((_16714.x ^ _16714.y) >> 8u) * 5.9604644775390625e-08, _16502), _16475.y)));
                    float2 _11882 = float2(_11758 * 0.3300000131130218505859375, _4835._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _16734 = fract(_11882);
                    int2 _16737 = int2(floor(_11882));
                    float2 _16745 = (_16734 * _16734) * (float2(3.0) - (_16734 * 2.0));
                    uint2 _16790 = (uint2(_16737) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16792 = _16790.y;
                    uint _16796 = _16790.x + (_16792 * 1664525u);
                    uint2 _37643 = uint2(_16796, _16792 + (_16796 * 1664525u));
                    uint2 _16809 = _37643 ^ (_37643 >> uint2(16u));
                    uint _16811 = _16809.y;
                    uint _16815 = _16809.x + (_16811 * 1664525u);
                    uint2 _37644 = uint2(_16815, _16811 + (_16815 * 1664525u));
                    uint2 _16828 = _37644 ^ (_37644 >> uint2(16u));
                    uint2 _16842 = (uint2(_16737 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16844 = _16842.y;
                    uint _16848 = _16842.x + (_16844 * 1664525u);
                    uint2 _37645 = uint2(_16848, _16844 + (_16848 * 1664525u));
                    uint2 _16861 = _37645 ^ (_37645 >> uint2(16u));
                    uint _16863 = _16861.y;
                    uint _16867 = _16861.x + (_16863 * 1664525u);
                    uint2 _37646 = uint2(_16867, _16863 + (_16867 * 1664525u));
                    uint2 _16880 = _37646 ^ (_37646 >> uint2(16u));
                    uint2 _16894 = (uint2(_16737 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16896 = _16894.y;
                    uint _16900 = _16894.x + (_16896 * 1664525u);
                    uint2 _37647 = uint2(_16900, _16896 + (_16900 * 1664525u));
                    uint2 _16913 = _37647 ^ (_37647 >> uint2(16u));
                    uint _16915 = _16913.y;
                    uint _16919 = _16913.x + (_16915 * 1664525u);
                    uint2 _37648 = uint2(_16919, _16915 + (_16919 * 1664525u));
                    uint2 _16932 = _37648 ^ (_37648 >> uint2(16u));
                    uint2 _16946 = (uint2(_16737 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16948 = _16946.y;
                    uint _16952 = _16946.x + (_16948 * 1664525u);
                    uint2 _37649 = uint2(_16952, _16948 + (_16952 * 1664525u));
                    uint2 _16965 = _37649 ^ (_37649 >> uint2(16u));
                    uint _16967 = _16965.y;
                    uint _16971 = _16965.x + (_16967 * 1664525u);
                    uint2 _37650 = uint2(_16971, _16967 + (_16971 * 1664525u));
                    uint2 _16984 = _37650 ^ (_37650 >> uint2(16u));
                    float _16772 = _16745.x;
                    float2 _11910 = float2((_11758 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4835._m0.z), _4835._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _17004 = fract(_11910);
                    int2 _17007 = int2(floor(_11910));
                    float2 _17015 = (_17004 * _17004) * (float2(3.0) - (_17004 * 2.0));
                    uint2 _17060 = (uint2(_17007) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17062 = _17060.y;
                    uint _17066 = _17060.x + (_17062 * 1664525u);
                    uint2 _37651 = uint2(_17066, _17062 + (_17066 * 1664525u));
                    uint2 _17079 = _37651 ^ (_37651 >> uint2(16u));
                    uint _17081 = _17079.y;
                    uint _17085 = _17079.x + (_17081 * 1664525u);
                    uint2 _37652 = uint2(_17085, _17081 + (_17085 * 1664525u));
                    uint2 _17098 = _37652 ^ (_37652 >> uint2(16u));
                    uint2 _17112 = (uint2(_17007 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17114 = _17112.y;
                    uint _17118 = _17112.x + (_17114 * 1664525u);
                    uint2 _37653 = uint2(_17118, _17114 + (_17118 * 1664525u));
                    uint2 _17131 = _37653 ^ (_37653 >> uint2(16u));
                    uint _17133 = _17131.y;
                    uint _17137 = _17131.x + (_17133 * 1664525u);
                    uint2 _37654 = uint2(_17137, _17133 + (_17137 * 1664525u));
                    uint2 _17150 = _37654 ^ (_37654 >> uint2(16u));
                    uint2 _17164 = (uint2(_17007 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17166 = _17164.y;
                    uint _17170 = _17164.x + (_17166 * 1664525u);
                    uint2 _37655 = uint2(_17170, _17166 + (_17170 * 1664525u));
                    uint2 _17183 = _37655 ^ (_37655 >> uint2(16u));
                    uint _17185 = _17183.y;
                    uint _17189 = _17183.x + (_17185 * 1664525u);
                    uint2 _37656 = uint2(_17189, _17185 + (_17189 * 1664525u));
                    uint2 _17202 = _37656 ^ (_37656 >> uint2(16u));
                    uint2 _17216 = (uint2(_17007 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17218 = _17216.y;
                    uint _17222 = _17216.x + (_17218 * 1664525u);
                    uint2 _37657 = uint2(_17222, _17218 + (_17222 * 1664525u));
                    uint2 _17235 = _37657 ^ (_37657 >> uint2(16u));
                    uint _17237 = _17235.y;
                    uint _17241 = _17235.x + (_17237 * 1664525u);
                    uint2 _37658 = uint2(_17241, _17237 + (_17241 * 1664525u));
                    uint2 _17254 = _37658 ^ (_37658 >> uint2(16u));
                    float _17042 = _17015.x;
                    float2 _11924 = float2(_11758 * 2.099999904632568359375, _4835._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _17274 = fract(_11924);
                    int2 _17277 = int2(floor(_11924));
                    float2 _17285 = (_17274 * _17274) * (float2(3.0) - (_17274 * 2.0));
                    uint2 _17330 = (uint2(_17277) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17332 = _17330.y;
                    uint _17336 = _17330.x + (_17332 * 1664525u);
                    uint2 _37659 = uint2(_17336, _17332 + (_17336 * 1664525u));
                    uint2 _17349 = _37659 ^ (_37659 >> uint2(16u));
                    uint _17351 = _17349.y;
                    uint _17355 = _17349.x + (_17351 * 1664525u);
                    uint2 _37660 = uint2(_17355, _17351 + (_17355 * 1664525u));
                    uint2 _17368 = _37660 ^ (_37660 >> uint2(16u));
                    uint2 _17382 = (uint2(_17277 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17384 = _17382.y;
                    uint _17388 = _17382.x + (_17384 * 1664525u);
                    uint2 _37661 = uint2(_17388, _17384 + (_17388 * 1664525u));
                    uint2 _17401 = _37661 ^ (_37661 >> uint2(16u));
                    uint _17403 = _17401.y;
                    uint _17407 = _17401.x + (_17403 * 1664525u);
                    uint2 _37662 = uint2(_17407, _17403 + (_17407 * 1664525u));
                    uint2 _17420 = _37662 ^ (_37662 >> uint2(16u));
                    uint2 _17434 = (uint2(_17277 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17436 = _17434.y;
                    uint _17440 = _17434.x + (_17436 * 1664525u);
                    uint2 _37663 = uint2(_17440, _17436 + (_17440 * 1664525u));
                    uint2 _17453 = _37663 ^ (_37663 >> uint2(16u));
                    uint _17455 = _17453.y;
                    uint _17459 = _17453.x + (_17455 * 1664525u);
                    uint2 _37664 = uint2(_17459, _17455 + (_17459 * 1664525u));
                    uint2 _17472 = _37664 ^ (_37664 >> uint2(16u));
                    uint2 _17486 = (uint2(_17277 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17488 = _17486.y;
                    uint _17492 = _17486.x + (_17488 * 1664525u);
                    uint2 _37665 = uint2(_17492, _17488 + (_17492 * 1664525u));
                    uint2 _17505 = _37665 ^ (_37665 >> uint2(16u));
                    uint _17507 = _17505.y;
                    uint _17511 = _17505.x + (_17507 * 1664525u);
                    uint2 _37666 = uint2(_17511, _17507 + (_17511 * 1664525u));
                    uint2 _17524 = _37666 ^ (_37666 >> uint2(16u));
                    float _17312 = _17285.x;
                    float3 _11934 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1240.sample(_1240Smplr, float2(_15354.x, (_15354.y + 1.0) * 0.5), gradient2d(_15325 * float2(1.0, 0.5), _15327 * float2(1.0, 0.5))).xyz, _1240.sample(_1240Smplr, float2(_15408.x, (_15408.y + 1.0) * 0.5), gradient2d(_15379 * float2(1.0, 0.5), _15381 * float2(1.0, 0.5))).xyz, _11781), _1240.sample(_1240Smplr, float2(_15462.x, (_15462.y + 1.0) * 0.5), gradient2d(_15433 * float2(1.0, 0.5), _15435 * float2(1.0, 0.5))).xyz, _11787), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1240.sample(_1240Smplr, float2(_15516.x, (_15516.y + 1.0) * 0.5), gradient2d(_15487 * float2(1.0, 0.5), _15489 * float2(1.0, 0.5))).xyz, _1240.sample(_1240Smplr, float2(_15570.x, (_15570.y + 1.0) * 0.5), gradient2d(_15541 * float2(1.0, 0.5), _15543 * float2(1.0, 0.5))).xyz, _11781), _1240.sample(_1240Smplr, float2(_15624.x, (_15624.y + 1.0) * 0.5), gradient2d(_15595 * float2(1.0, 0.5), _15597 * float2(1.0, 0.5))).xyz, _11787), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _11873) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _11873))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _11873) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_16828.x ^ _16828.y) >> 8u) * 5.9604644775390625e-08, float((_16880.x ^ _16880.y) >> 8u) * 5.9604644775390625e-08, _16772), mix(float((_16932.x ^ _16932.y) >> 8u) * 5.9604644775390625e-08, float((_16984.x ^ _16984.y) >> 8u) * 5.9604644775390625e-08, _16772), _16745.y)))));
                    float _11939 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_17098.x ^ _17098.y) >> 8u) * 5.9604644775390625e-08, float((_17150.x ^ _17150.y) >> 8u) * 5.9604644775390625e-08, _17042), mix(float((_17202.x ^ _17202.y) >> 8u) * 5.9604644775390625e-08, float((_17254.x ^ _17254.y) >> 8u) * 5.9604644775390625e-08, _17042), _17015.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_17368.x ^ _17368.y) >> 8u) * 5.9604644775390625e-08, float((_17420.x ^ _17420.y) >> 8u) * 5.9604644775390625e-08, _17312), mix(float((_17472.x ^ _17472.y) >> 8u) * 5.9604644775390625e-08, float((_17524.x ^ _17524.y) >> 8u) * 5.9604644775390625e-08, _17312), _17285.y) - 0.5))));
                    float _11944 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_15748.x ^ _15748.y) >> 8u) * 5.9604644775390625e-08, float((_15800.x ^ _15800.y) >> 8u) * 5.9604644775390625e-08, _15692), mix(float((_15852.x ^ _15852.y) >> 8u) * 5.9604644775390625e-08, float((_15904.x ^ _15904.y) >> 8u) * 5.9604644775390625e-08, _15692), _15665.y)) + (0.4000000059604644775390625 * mix(mix(float((_16018.x ^ _16018.y) >> 8u) * 5.9604644775390625e-08, float((_16070.x ^ _16070.y) >> 8u) * 5.9604644775390625e-08, _15962), mix(float((_16122.x ^ _16122.y) >> 8u) * 5.9604644775390625e-08, float((_16174.x ^ _16174.y) >> 8u) * 5.9604644775390625e-08, _15962), _15935.y)));
                    float3 _11957 = mix(mix(mix(_11646, _11646 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11488 * 0.89999997615814208984375)), _13101 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_11697)), ((_11934 * (1.0 - _11939)) * (0.800000011920928955078125 + _11944)) / fast::max(_1078._m0.xyz, float3(0.0500000007450580596923828125)), float3(_11738));
                    float4 _11250 = float4(_11957, fast::max(fast::max(fast::max(_11464 * 0.949999988079071044921875, _11488 * 0.550000011920928955078125) * (((step(0.0, _11660) * step(_11660, 1.0)) * step(0.0, _11667)) * step(_11667, 1.0)), _11697 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _11738))) * select(_4835._m8, _1078._m0, bool4((_1078._m31 & 8) != 0));
                    float4 _36209;
                    if (_11221)
                    {
                        float4 _33040 = _11250;
                        _33040.w = _11250.w * (1.0 - smoothstep(_1078._m24, _1078._m25, _5092));
                        _36209 = _33040;
                    }
                    else
                    {
                        _36209 = _11250;
                    }
                    if ((isunordered(_36209.w, 0.0040000001899898052215576171875) || _36209.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11298 = mix(powr(fast::max((powr(fast::max(_36209.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5153, float3(_1078._m19))) + (_36128 * _1078._m19), float3(0.0)), float3(0.4545454680919647216796875)), _377._m6.xyz, _5205);
                    float3 _36263;
                    if (_5219)
                    {
                        float3 _17557 = fast::normalize(_4835._m0 + _10715);
                        float4 _17591 = _949.sample(_949Smplr, float3(-_17557.x, _17557.yz));
                        float _17614 = fast::max(dot(_17557, _377._m31.xyz), 0.0);
                        float _17618 = 1.0 - abs(_17557.z);
                        float _36262;
                        do
                        {
                            if (_377._m7.z <= 0.0)
                            {
                                _36262 = 0.0;
                                break;
                            }
                            float3 _17673 = fast::normalize(_17557);
                            float _17675 = _17673.z;
                            float _36261;
                            if (_17675 > 0.0)
                            {
                                _36261 = fast::clamp((fast::max(_377._m35 - _10668, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_10668, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_17675 * _377._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _36261 = 1.0;
                            }
                            _36262 = (_10641 * (1.0 - smoothstep(0.0, _377._m7.z, _17675))) * mix(_36261, 1.0, _377._m36);
                            break;
                        } while(false);
                        _36263 = mix(_11298, mix((_17591.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_17614 * _17614) * _17614) * _17614) * _17618) * _17618) + (0.5 * powr(_17614, 64.0)))), _377._m6.xyz, float3(fast::max(_36262, _377._m6.w * _377._m30.w))), float3(_36192));
                    }
                    else
                    {
                        _36263 = _11298;
                    }
                    float4 _11310 = out.m_4867;
                    float3 _11316 = mix(_11310.xyz, _36263, float3(_36209.w));
                    out.m_4867.x = _11316.x;
                    out.m_4867.y = _11316.y;
                    out.m_4867.z = _11316.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5253 = (_1078._m14 & 6291456) != 0;
            bool _5259;
            if (_5253)
            {
                _5259 = _4002._m2 >= 0;
            }
            else
            {
                _5259 = _5253;
            }
            bool _5267;
            if (_5259)
            {
                _5267 = _4002._m3 != 0;
            }
            else
            {
                _5267 = _5259;
            }
            float2 _34928;
            if (_5259)
            {
                _34928 = gl_FragCoord.xy / float2(_377._m0.zw);
            }
            else
            {
                _34928 = _34925;
            }
            float2 _34935;
            if (_5267)
            {
                float2 _33052 = _34928;
                _33052.x = 1.0 - _34928.x;
                _34935 = _33052;
            }
            else
            {
                _34935 = _34928;
            }
            bool _5299;
            if (_5259)
            {
                _5299 = (_1078._m14 & 16384) == 16384;
            }
            else
            {
                _5299 = _5259;
            }
            float2 _34936;
            if (_5299)
            {
                float3 _5305 = fast::normalize(_4835._m3);
                float3 _17760 = float3(_34925, 1.0);
                float4 _17761 = _1054.sample(_1054Smplr, _17760.xy, uint(rint(_17760.z)));
                float2 _5337 = (fast::normalize(float3x3(_4835._m4, _4835._m5, _5305) * (((_17761.xyz * 2.0) - float3(1.0)) * float3(_1078._m9, _1078._m9, 1.0))) - _5305).xy * _1078._m23;
                float _5340 = -_5337.y;
                float2 _33055 = _5337;
                _33055.y = _5340;
                float2 _34932;
                if (_5267)
                {
                    _34932 = float2(-_5337.x, _5340);
                }
                else
                {
                    _34932 = _33055;
                }
                _34936 = _34935 + _34932;
            }
            else
            {
                _34936 = _34935;
            }
            float4 _34947;
            if (_5259)
            {
                float3 _5362 = float3(_34936, float(_4002._m2));
                _34947 = float4(_5069.sample(_5069Smplr, _5362.xy, uint(rint(_5362.z))).xyz, 1.0);
            }
            else
            {
                float4 _34948;
                if ((_1078._m14 & 33554432) == 33554432)
                {
                    float3 _17831 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
                    float3 _17832 = -_17831;
                    float3 _17787 = fast::normalize(_4835._m0 + _17831);
                    float3 _17792 = faceforward(fast::normalize(_4835._m1), _17787, _4835._m1);
                    float _17797 = fast::clamp(1.0 + dot(_17792, _17787), 0.0, 1.0);
                    float3 _17800 = reflect(_17787, _17792);
                    float4 _17848 = _949.sample(_949Smplr, float3(-_17800.x, _17800.yz));
                    float _17871 = fast::max(dot(_17800, _377._m31.xyz), 0.0);
                    float _17875 = 1.0 - abs(_17800.z);
                    float _34946;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _34946 = 0.0;
                            break;
                        }
                        float3 _17930 = fast::normalize(_17800);
                        float _17932 = _17930.z;
                        float _34945;
                        if (_17932 > 0.0)
                        {
                            float _17936 = _17832.z;
                            _34945 = fast::clamp((fast::max(_377._m35 - _17936, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_17936, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_17932 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _34945 = 1.0;
                        }
                        _34946 = ((_377._m6.w * _377._m34) * (1.0 - smoothstep(0.0, _377._m7.z, _17932))) * mix(_34945, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _17859 = mix((_17848.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_17871 * _17871) * _17871) * _17871) * _17875) * _17875) + (0.5 * powr(_17871, 64.0)))), _377._m6.xyz, float3(fast::max(_34946, _377._m6.w * _377._m30.w)));
                    _34948 = float4(_17859, mix(0.07999999821186065673828125, 1.0, (((_17797 * _17797) * _17797) * _17797) * _17797));
                }
                else
                {
                    float4 _34949;
                    if ((_1078._m14 & 67108864) == 67108864)
                    {
                        bool _5396 = (_1078._m14 & 16777216) == 16777216;
                        bool _5404;
                        if (_5396)
                        {
                            _5404 = _5092 >= _1078._m25;
                        }
                        else
                        {
                            _5404 = _5396;
                        }
                        if (_5404)
                        {
                            out.m_4867 = float4(0.0);
                            break;
                        }
                        float2 _18109 = float2(_4835._m0.x - _1078._m28, _1078._m29 - _4835._m0.y) * _1078._m30;
                        float2 _18113 = fast::clamp(_18109, float2(0.0), float2(1.0));
                        float4 _18116 = _1244.sample(_1244Smplr, _18113);
                        float2 _18118 = _4835._m0.xy * 1.7000000476837158203125;
                        float2 _18667 = fract(_18118);
                        int2 _18670 = int2(floor(_18118));
                        float2 _18678 = (_18667 * _18667) * (float2(3.0) - (_18667 * 2.0));
                        uint2 _18723 = (uint2(_18670) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18725 = _18723.y;
                        uint _18729 = _18723.x + (_18725 * 1664525u);
                        uint2 _37300 = uint2(_18729, _18725 + (_18729 * 1664525u));
                        uint2 _18742 = _37300 ^ (_37300 >> uint2(16u));
                        uint _18744 = _18742.y;
                        uint _18748 = _18742.x + (_18744 * 1664525u);
                        uint2 _37301 = uint2(_18748, _18744 + (_18748 * 1664525u));
                        uint2 _18761 = _37301 ^ (_37301 >> uint2(16u));
                        uint2 _18775 = (uint2(_18670 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18777 = _18775.y;
                        uint _18781 = _18775.x + (_18777 * 1664525u);
                        uint2 _37302 = uint2(_18781, _18777 + (_18781 * 1664525u));
                        uint2 _18794 = _37302 ^ (_37302 >> uint2(16u));
                        uint _18796 = _18794.y;
                        uint _18800 = _18794.x + (_18796 * 1664525u);
                        uint2 _37303 = uint2(_18800, _18796 + (_18800 * 1664525u));
                        uint2 _18813 = _37303 ^ (_37303 >> uint2(16u));
                        uint2 _18827 = (uint2(_18670 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18829 = _18827.y;
                        uint _18833 = _18827.x + (_18829 * 1664525u);
                        uint2 _37304 = uint2(_18833, _18829 + (_18833 * 1664525u));
                        uint2 _18846 = _37304 ^ (_37304 >> uint2(16u));
                        uint _18848 = _18846.y;
                        uint _18852 = _18846.x + (_18848 * 1664525u);
                        uint2 _37305 = uint2(_18852, _18848 + (_18852 * 1664525u));
                        uint2 _18865 = _37305 ^ (_37305 >> uint2(16u));
                        uint2 _18879 = (uint2(_18670 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18881 = _18879.y;
                        uint _18885 = _18879.x + (_18881 * 1664525u);
                        uint2 _37306 = uint2(_18885, _18881 + (_18885 * 1664525u));
                        uint2 _18898 = _37306 ^ (_37306 >> uint2(16u));
                        uint _18900 = _18898.y;
                        uint _18904 = _18898.x + (_18900 * 1664525u);
                        uint2 _37307 = uint2(_18904, _18900 + (_18904 * 1664525u));
                        uint2 _18917 = _37307 ^ (_37307 >> uint2(16u));
                        float _18705 = _18678.x;
                        float2 _18125 = (_4835._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _18937 = fract(_18125);
                        int2 _18940 = int2(floor(_18125));
                        float2 _18948 = (_18937 * _18937) * (float2(3.0) - (_18937 * 2.0));
                        uint2 _18993 = (uint2(_18940) * uint2(1664525u)) + uint2(1013904223u);
                        uint _18995 = _18993.y;
                        uint _18999 = _18993.x + (_18995 * 1664525u);
                        uint2 _37308 = uint2(_18999, _18995 + (_18999 * 1664525u));
                        uint2 _19012 = _37308 ^ (_37308 >> uint2(16u));
                        uint _19014 = _19012.y;
                        uint _19018 = _19012.x + (_19014 * 1664525u);
                        uint2 _37309 = uint2(_19018, _19014 + (_19018 * 1664525u));
                        uint2 _19031 = _37309 ^ (_37309 >> uint2(16u));
                        uint2 _19045 = (uint2(_18940 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19047 = _19045.y;
                        uint _19051 = _19045.x + (_19047 * 1664525u);
                        uint2 _37310 = uint2(_19051, _19047 + (_19051 * 1664525u));
                        uint2 _19064 = _37310 ^ (_37310 >> uint2(16u));
                        uint _19066 = _19064.y;
                        uint _19070 = _19064.x + (_19066 * 1664525u);
                        uint2 _37311 = uint2(_19070, _19066 + (_19070 * 1664525u));
                        uint2 _19083 = _37311 ^ (_37311 >> uint2(16u));
                        uint2 _19097 = (uint2(_18940 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19099 = _19097.y;
                        uint _19103 = _19097.x + (_19099 * 1664525u);
                        uint2 _37312 = uint2(_19103, _19099 + (_19103 * 1664525u));
                        uint2 _19116 = _37312 ^ (_37312 >> uint2(16u));
                        uint _19118 = _19116.y;
                        uint _19122 = _19116.x + (_19118 * 1664525u);
                        uint2 _37313 = uint2(_19122, _19118 + (_19122 * 1664525u));
                        uint2 _19135 = _37313 ^ (_37313 >> uint2(16u));
                        uint2 _19149 = (uint2(_18940 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19151 = _19149.y;
                        uint _19155 = _19149.x + (_19151 * 1664525u);
                        uint2 _37314 = uint2(_19155, _19151 + (_19155 * 1664525u));
                        uint2 _19168 = _37314 ^ (_37314 >> uint2(16u));
                        uint _19170 = _19168.y;
                        uint _19174 = _19168.x + (_19170 * 1664525u);
                        uint2 _37315 = uint2(_19174, _19170 + (_19174 * 1664525u));
                        uint2 _19187 = _37315 ^ (_37315 >> uint2(16u));
                        float _18975 = _18948.x;
                        float _18134 = ((_18116.z * 255.0) - 128.0) * 0.25;
                        float _18137 = _18134 + (((mix(mix(float((_18761.x ^ _18761.y) >> 8u) * 5.9604644775390625e-08, float((_18813.x ^ _18813.y) >> 8u) * 5.9604644775390625e-08, _18705), mix(float((_18865.x ^ _18865.y) >> 8u) * 5.9604644775390625e-08, float((_18917.x ^ _18917.y) >> 8u) * 5.9604644775390625e-08, _18705), _18678.y) - 0.5) * 0.5) + ((mix(mix(float((_19031.x ^ _19031.y) >> 8u) * 5.9604644775390625e-08, float((_19083.x ^ _19083.y) >> 8u) * 5.9604644775390625e-08, _18975), mix(float((_19135.x ^ _19135.y) >> 8u) * 5.9604644775390625e-08, float((_19187.x ^ _19187.y) >> 8u) * 5.9604644775390625e-08, _18975), _18948.y) - 0.5) * 0.89999997615814208984375));
                        float _18140 = fast::max(fwidth(_18137), 0.0199999995529651641845703125);
                        float _18144 = _18116.x * 15.9375;
                        float _18149 = smoothstep(-_18140, _18140, _18137);
                        float2 _18153 = (_4835._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _19207 = fract(_18153);
                        int2 _19210 = int2(floor(_18153));
                        float2 _19218 = (_19207 * _19207) * (float2(3.0) - (_19207 * 2.0));
                        uint2 _19263 = (uint2(_19210) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19265 = _19263.y;
                        uint _19269 = _19263.x + (_19265 * 1664525u);
                        uint2 _37318 = uint2(_19269, _19265 + (_19269 * 1664525u));
                        uint2 _19282 = _37318 ^ (_37318 >> uint2(16u));
                        uint _19284 = _19282.y;
                        uint _19288 = _19282.x + (_19284 * 1664525u);
                        uint2 _37319 = uint2(_19288, _19284 + (_19288 * 1664525u));
                        uint2 _19301 = _37319 ^ (_37319 >> uint2(16u));
                        uint2 _19315 = (uint2(_19210 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19317 = _19315.y;
                        uint _19321 = _19315.x + (_19317 * 1664525u);
                        uint2 _37320 = uint2(_19321, _19317 + (_19321 * 1664525u));
                        uint2 _19334 = _37320 ^ (_37320 >> uint2(16u));
                        uint _19336 = _19334.y;
                        uint _19340 = _19334.x + (_19336 * 1664525u);
                        uint2 _37321 = uint2(_19340, _19336 + (_19340 * 1664525u));
                        uint2 _19353 = _37321 ^ (_37321 >> uint2(16u));
                        uint2 _19367 = (uint2(_19210 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19369 = _19367.y;
                        uint _19373 = _19367.x + (_19369 * 1664525u);
                        uint2 _37322 = uint2(_19373, _19369 + (_19373 * 1664525u));
                        uint2 _19386 = _37322 ^ (_37322 >> uint2(16u));
                        uint _19388 = _19386.y;
                        uint _19392 = _19386.x + (_19388 * 1664525u);
                        uint2 _37323 = uint2(_19392, _19388 + (_19392 * 1664525u));
                        uint2 _19405 = _37323 ^ (_37323 >> uint2(16u));
                        uint2 _19419 = (uint2(_19210 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19421 = _19419.y;
                        uint _19425 = _19419.x + (_19421 * 1664525u);
                        uint2 _37324 = uint2(_19425, _19421 + (_19425 * 1664525u));
                        uint2 _19438 = _37324 ^ (_37324 >> uint2(16u));
                        uint _19440 = _19438.y;
                        uint _19444 = _19438.x + (_19440 * 1664525u);
                        uint2 _37325 = uint2(_19444, _19440 + (_19444 * 1664525u));
                        uint2 _19457 = _37325 ^ (_37325 >> uint2(16u));
                        float _19245 = _19218.x;
                        float _19254 = mix(mix(float((_19301.x ^ _19301.y) >> 8u) * 5.9604644775390625e-08, float((_19353.x ^ _19353.y) >> 8u) * 5.9604644775390625e-08, _19245), mix(float((_19405.x ^ _19405.y) >> 8u) * 5.9604644775390625e-08, float((_19457.x ^ _19457.y) >> 8u) * 5.9604644775390625e-08, _19245), _19218.y);
                        float2 _18169 = (_4835._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _19477 = fract(_18169);
                        int2 _19480 = int2(floor(_18169));
                        float2 _19488 = (_19477 * _19477) * (float2(3.0) - (_19477 * 2.0));
                        uint2 _19533 = (uint2(_19480) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19535 = _19533.y;
                        uint _19539 = _19533.x + (_19535 * 1664525u);
                        uint2 _37326 = uint2(_19539, _19535 + (_19539 * 1664525u));
                        uint2 _19552 = _37326 ^ (_37326 >> uint2(16u));
                        uint _19554 = _19552.y;
                        uint _19558 = _19552.x + (_19554 * 1664525u);
                        uint2 _37327 = uint2(_19558, _19554 + (_19558 * 1664525u));
                        uint2 _19571 = _37327 ^ (_37327 >> uint2(16u));
                        uint2 _19585 = (uint2(_19480 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19587 = _19585.y;
                        uint _19591 = _19585.x + (_19587 * 1664525u);
                        uint2 _37328 = uint2(_19591, _19587 + (_19591 * 1664525u));
                        uint2 _19604 = _37328 ^ (_37328 >> uint2(16u));
                        uint _19606 = _19604.y;
                        uint _19610 = _19604.x + (_19606 * 1664525u);
                        uint2 _37329 = uint2(_19610, _19606 + (_19610 * 1664525u));
                        uint2 _19623 = _37329 ^ (_37329 >> uint2(16u));
                        uint2 _19637 = (uint2(_19480 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19639 = _19637.y;
                        uint _19643 = _19637.x + (_19639 * 1664525u);
                        uint2 _37330 = uint2(_19643, _19639 + (_19643 * 1664525u));
                        uint2 _19656 = _37330 ^ (_37330 >> uint2(16u));
                        uint _19658 = _19656.y;
                        uint _19662 = _19656.x + (_19658 * 1664525u);
                        uint2 _37331 = uint2(_19662, _19658 + (_19662 * 1664525u));
                        uint2 _19675 = _37331 ^ (_37331 >> uint2(16u));
                        uint2 _19689 = (uint2(_19480 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19691 = _19689.y;
                        uint _19695 = _19689.x + (_19691 * 1664525u);
                        uint2 _37332 = uint2(_19695, _19691 + (_19695 * 1664525u));
                        uint2 _19708 = _37332 ^ (_37332 >> uint2(16u));
                        uint _19710 = _19708.y;
                        uint _19714 = _19708.x + (_19710 * 1664525u);
                        uint2 _37333 = uint2(_19714, _19710 + (_19714 * 1664525u));
                        uint2 _19727 = _37333 ^ (_37333 >> uint2(16u));
                        float _19515 = _19488.x;
                        float _18173 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _19254), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _19254), _18137) * (1.0 - _18149)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_19571.x ^ _19571.y) >> 8u) * 5.9604644775390625e-08, float((_19623.x ^ _19623.y) >> 8u) * 5.9604644775390625e-08, _19515), mix(float((_19675.x ^ _19675.y) >> 8u) * 5.9604644775390625e-08, float((_19727.x ^ _19727.y) >> 8u) * 5.9604644775390625e-08, _19515), _19488.y)));
                        float2 _18175 = _4835._m0.xy * 0.23299999535083770751953125;
                        float2 _19742 = dfdx(_18175);
                        float2 _19744 = dfdy(_18175);
                        float _19749 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _19763 = (0.5 * exp2(log2(fast::max(fast::max(length(_19742), length(_19744)) * _19749, 1.0)))) / _19749;
                        float2 _19771 = fast::clamp(fract(_18175), float2(_19763), float2(1.0 - _19763));
                        float3 _19786 = _1240.sample(_1240Smplr, float2(_19771.x, _19771.y * 0.5), gradient2d(_19742 * float2(1.0, 0.5), _19744 * float2(1.0, 0.5))).xyz;
                        float2 _18185 = (float2(_4835._m0.y, -_4835._m0.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _19796 = dfdx(_18185);
                        float2 _19798 = dfdy(_18185);
                        float _19803 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _19817 = (0.5 * exp2(log2(fast::max(fast::max(length(_19796), length(_19798)) * _19803, 1.0)))) / _19803;
                        float2 _19825 = fast::clamp(fract(_18185), float2(_19817), float2(1.0 - _19817));
                        float2 _18199 = float2(1.0) / float2(int2(_1244.get_width(), _1244.get_height()));
                        float2 _18204 = float2(_18199.x, 0.0);
                        float2 _18221 = float2(0.0, _18199.y);
                        float _18239 = floor((_18116.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _18260 = (_4835._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _19855 = fract(_18260);
                        int2 _19858 = int2(floor(_18260));
                        float2 _19866 = (_19855 * _19855) * (float2(3.0) - (_19855 * 2.0));
                        uint2 _19911 = (uint2(_19858) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19913 = _19911.y;
                        uint _19917 = _19911.x + (_19913 * 1664525u);
                        uint2 _37334 = uint2(_19917, _19913 + (_19917 * 1664525u));
                        uint2 _19930 = _37334 ^ (_37334 >> uint2(16u));
                        uint _19932 = _19930.y;
                        uint _19936 = _19930.x + (_19932 * 1664525u);
                        uint2 _37335 = uint2(_19936, _19932 + (_19936 * 1664525u));
                        uint2 _19949 = _37335 ^ (_37335 >> uint2(16u));
                        uint2 _19963 = (uint2(_19858 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _19965 = _19963.y;
                        uint _19969 = _19963.x + (_19965 * 1664525u);
                        uint2 _37336 = uint2(_19969, _19965 + (_19969 * 1664525u));
                        uint2 _19982 = _37336 ^ (_37336 >> uint2(16u));
                        uint _19984 = _19982.y;
                        uint _19988 = _19982.x + (_19984 * 1664525u);
                        uint2 _37337 = uint2(_19988, _19984 + (_19988 * 1664525u));
                        uint2 _20001 = _37337 ^ (_37337 >> uint2(16u));
                        uint2 _20015 = (uint2(_19858 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20017 = _20015.y;
                        uint _20021 = _20015.x + (_20017 * 1664525u);
                        uint2 _37338 = uint2(_20021, _20017 + (_20021 * 1664525u));
                        uint2 _20034 = _37338 ^ (_37338 >> uint2(16u));
                        uint _20036 = _20034.y;
                        uint _20040 = _20034.x + (_20036 * 1664525u);
                        uint2 _37339 = uint2(_20040, _20036 + (_20040 * 1664525u));
                        uint2 _20053 = _37339 ^ (_37339 >> uint2(16u));
                        uint2 _20067 = (uint2(_19858 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20069 = _20067.y;
                        uint _20073 = _20067.x + (_20069 * 1664525u);
                        uint2 _37340 = uint2(_20073, _20069 + (_20073 * 1664525u));
                        uint2 _20086 = _37340 ^ (_37340 >> uint2(16u));
                        uint _20088 = _20086.y;
                        uint _20092 = _20086.x + (_20088 * 1664525u);
                        uint2 _37341 = uint2(_20092, _20088 + (_20092 * 1664525u));
                        uint2 _20105 = _37341 ^ (_37341 >> uint2(16u));
                        float _19893 = _19866.x;
                        float _18264 = ((_18144 - _18134) * ((dot(float2(_1244.sample(_1244Smplr, (_18113 + _18204)).z - _1244.sample(_1244Smplr, (_18113 - _18204)).z, _1244.sample(_1244Smplr, (_18113 - _18221)).z - _1244.sample(_1244Smplr, (_18113 + _18221)).z), float2(-sin(_18239), cos(_18239))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_19949.x ^ _19949.y) >> 8u) * 5.9604644775390625e-08, float((_20001.x ^ _20001.y) >> 8u) * 5.9604644775390625e-08, _19893), mix(float((_20053.x ^ _20053.y) >> 8u) * 5.9604644775390625e-08, float((_20105.x ^ _20105.y) >> 8u) * 5.9604644775390625e-08, _19893), _19866.y) - 0.5));
                        float _18267 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _18144);
                        float2 _18281 = (_4835._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _20125 = fract(_18281);
                        int2 _20128 = int2(floor(_18281));
                        float2 _20136 = (_20125 * _20125) * (float2(3.0) - (_20125 * 2.0));
                        uint2 _20181 = (uint2(_20128) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20183 = _20181.y;
                        uint _20187 = _20181.x + (_20183 * 1664525u);
                        uint2 _37342 = uint2(_20187, _20183 + (_20187 * 1664525u));
                        uint2 _20200 = _37342 ^ (_37342 >> uint2(16u));
                        uint _20202 = _20200.y;
                        uint _20206 = _20200.x + (_20202 * 1664525u);
                        uint2 _37343 = uint2(_20206, _20202 + (_20206 * 1664525u));
                        uint2 _20219 = _37343 ^ (_37343 >> uint2(16u));
                        uint2 _20233 = (uint2(_20128 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20235 = _20233.y;
                        uint _20239 = _20233.x + (_20235 * 1664525u);
                        uint2 _37344 = uint2(_20239, _20235 + (_20239 * 1664525u));
                        uint2 _20252 = _37344 ^ (_37344 >> uint2(16u));
                        uint _20254 = _20252.y;
                        uint _20258 = _20252.x + (_20254 * 1664525u);
                        uint2 _37345 = uint2(_20258, _20254 + (_20258 * 1664525u));
                        uint2 _20271 = _37345 ^ (_37345 >> uint2(16u));
                        uint2 _20285 = (uint2(_20128 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20287 = _20285.y;
                        uint _20291 = _20285.x + (_20287 * 1664525u);
                        uint2 _37346 = uint2(_20291, _20287 + (_20291 * 1664525u));
                        uint2 _20304 = _37346 ^ (_37346 >> uint2(16u));
                        uint _20306 = _20304.y;
                        uint _20310 = _20304.x + (_20306 * 1664525u);
                        uint2 _37347 = uint2(_20310, _20306 + (_20310 * 1664525u));
                        uint2 _20323 = _37347 ^ (_37347 >> uint2(16u));
                        uint2 _20337 = (uint2(_20128 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20339 = _20337.y;
                        uint _20343 = _20337.x + (_20339 * 1664525u);
                        uint2 _37348 = uint2(_20343, _20339 + (_20343 * 1664525u));
                        uint2 _20356 = _37348 ^ (_37348 >> uint2(16u));
                        uint _20358 = _20356.y;
                        uint _20362 = _20356.x + (_20358 * 1664525u);
                        uint2 _37349 = uint2(_20362, _20358 + (_20362 * 1664525u));
                        uint2 _20375 = _37349 ^ (_37349 >> uint2(16u));
                        float _20163 = _20136.x;
                        float2 _18296 = (_4835._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _20395 = fract(_18296);
                        int2 _20398 = int2(floor(_18296));
                        float2 _20406 = (_20395 * _20395) * (float2(3.0) - (_20395 * 2.0));
                        uint2 _20451 = (uint2(_20398) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20453 = _20451.y;
                        uint _20457 = _20451.x + (_20453 * 1664525u);
                        uint2 _37350 = uint2(_20457, _20453 + (_20457 * 1664525u));
                        uint2 _20470 = _37350 ^ (_37350 >> uint2(16u));
                        uint _20472 = _20470.y;
                        uint _20476 = _20470.x + (_20472 * 1664525u);
                        uint2 _37351 = uint2(_20476, _20472 + (_20476 * 1664525u));
                        uint2 _20489 = _37351 ^ (_37351 >> uint2(16u));
                        uint2 _20503 = (uint2(_20398 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20505 = _20503.y;
                        uint _20509 = _20503.x + (_20505 * 1664525u);
                        uint2 _37352 = uint2(_20509, _20505 + (_20509 * 1664525u));
                        uint2 _20522 = _37352 ^ (_37352 >> uint2(16u));
                        uint _20524 = _20522.y;
                        uint _20528 = _20522.x + (_20524 * 1664525u);
                        uint2 _37353 = uint2(_20528, _20524 + (_20528 * 1664525u));
                        uint2 _20541 = _37353 ^ (_37353 >> uint2(16u));
                        uint2 _20555 = (uint2(_20398 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20557 = _20555.y;
                        uint _20561 = _20555.x + (_20557 * 1664525u);
                        uint2 _37354 = uint2(_20561, _20557 + (_20561 * 1664525u));
                        uint2 _20574 = _37354 ^ (_37354 >> uint2(16u));
                        uint _20576 = _20574.y;
                        uint _20580 = _20574.x + (_20576 * 1664525u);
                        uint2 _37355 = uint2(_20580, _20576 + (_20580 * 1664525u));
                        uint2 _20593 = _37355 ^ (_37355 >> uint2(16u));
                        uint2 _20607 = (uint2(_20398 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20609 = _20607.y;
                        uint _20613 = _20607.x + (_20609 * 1664525u);
                        uint2 _37356 = uint2(_20613, _20609 + (_20613 * 1664525u));
                        uint2 _20626 = _37356 ^ (_37356 >> uint2(16u));
                        uint _20628 = _20626.y;
                        uint _20632 = _20626.x + (_20628 * 1664525u);
                        uint2 _37357 = uint2(_20632, _20628 + (_20632 * 1664525u));
                        uint2 _20645 = _37357 ^ (_37357 >> uint2(16u));
                        float _20433 = _20406.x;
                        float2 _18302 = (_4835._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _20665 = fract(_18302);
                        int2 _20668 = int2(floor(_18302));
                        float2 _20676 = (_20665 * _20665) * (float2(3.0) - (_20665 * 2.0));
                        uint2 _20721 = (uint2(_20668) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20723 = _20721.y;
                        uint _20727 = _20721.x + (_20723 * 1664525u);
                        uint2 _37358 = uint2(_20727, _20723 + (_20727 * 1664525u));
                        uint2 _20740 = _37358 ^ (_37358 >> uint2(16u));
                        uint _20742 = _20740.y;
                        uint _20746 = _20740.x + (_20742 * 1664525u);
                        uint2 _37359 = uint2(_20746, _20742 + (_20746 * 1664525u));
                        uint2 _20759 = _37359 ^ (_37359 >> uint2(16u));
                        uint2 _20773 = (uint2(_20668 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20775 = _20773.y;
                        uint _20779 = _20773.x + (_20775 * 1664525u);
                        uint2 _37360 = uint2(_20779, _20775 + (_20779 * 1664525u));
                        uint2 _20792 = _37360 ^ (_37360 >> uint2(16u));
                        uint _20794 = _20792.y;
                        uint _20798 = _20792.x + (_20794 * 1664525u);
                        uint2 _37361 = uint2(_20798, _20794 + (_20798 * 1664525u));
                        uint2 _20811 = _37361 ^ (_37361 >> uint2(16u));
                        uint2 _20825 = (uint2(_20668 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20827 = _20825.y;
                        uint _20831 = _20825.x + (_20827 * 1664525u);
                        uint2 _37362 = uint2(_20831, _20827 + (_20831 * 1664525u));
                        uint2 _20844 = _37362 ^ (_37362 >> uint2(16u));
                        uint _20846 = _20844.y;
                        uint _20850 = _20844.x + (_20846 * 1664525u);
                        uint2 _37363 = uint2(_20850, _20846 + (_20850 * 1664525u));
                        uint2 _20863 = _37363 ^ (_37363 >> uint2(16u));
                        uint2 _20877 = (uint2(_20668 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20879 = _20877.y;
                        uint _20883 = _20877.x + (_20879 * 1664525u);
                        uint2 _37364 = uint2(_20883, _20879 + (_20883 * 1664525u));
                        uint2 _20896 = _37364 ^ (_37364 >> uint2(16u));
                        uint _20898 = _20896.y;
                        uint _20902 = _20896.x + (_20898 * 1664525u);
                        uint2 _37365 = uint2(_20902, _20898 + (_20902 * 1664525u));
                        uint2 _20915 = _37365 ^ (_37365 >> uint2(16u));
                        float _20703 = _20676.x;
                        float _18319 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_18264))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _18144))) * _18267) * _18149) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_20489.x ^ _20489.y) >> 8u) * 5.9604644775390625e-08, float((_20541.x ^ _20541.y) >> 8u) * 5.9604644775390625e-08, _20433), mix(float((_20593.x ^ _20593.y) >> 8u) * 5.9604644775390625e-08, float((_20645.x ^ _20645.y) >> 8u) * 5.9604644775390625e-08, _20433), _20406.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_20759.x ^ _20759.y) >> 8u) * 5.9604644775390625e-08, float((_20811.x ^ _20811.y) >> 8u) * 5.9604644775390625e-08, _20703), mix(float((_20863.x ^ _20863.y) >> 8u) * 5.9604644775390625e-08, float((_20915.x ^ _20915.y) >> 8u) * 5.9604644775390625e-08, _20703), _20676.y)));
                        float3 _18324 = (_19786 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1240.sample(_1240Smplr, float2(_19825.x, _19825.y * 0.5), gradient2d(_19796 * float2(1.0, 0.5), _19798 * float2(1.0, 0.5))).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18264 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_18264 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_20219.x ^ _20219.y) >> 8u) * 5.9604644775390625e-08, float((_20271.x ^ _20271.y) >> 8u) * 5.9604644775390625e-08, _20163), mix(float((_20323.x ^ _20323.y) >> 8u) * 5.9604644775390625e-08, float((_20375.x ^ _20375.y) >> 8u) * 5.9604644775390625e-08, _20163), _20136.y))) * _18267) * _18149)));
                        float3 _18331 = mix(_18324, _18324 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _18319));
                        float _18345 = _18109.x;
                        float _18352 = _18109.y;
                        float _18364 = _18116.w * 63.75;
                        float2 _18368 = (_4835._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _20935 = fract(_18368);
                        int2 _20938 = int2(floor(_18368));
                        float2 _20946 = (_20935 * _20935) * (float2(3.0) - (_20935 * 2.0));
                        uint2 _20991 = (uint2(_20938) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20993 = _20991.y;
                        uint _20997 = _20991.x + (_20993 * 1664525u);
                        uint2 _37367 = uint2(_20997, _20993 + (_20997 * 1664525u));
                        uint2 _21010 = _37367 ^ (_37367 >> uint2(16u));
                        uint _21012 = _21010.y;
                        uint _21016 = _21010.x + (_21012 * 1664525u);
                        uint2 _37368 = uint2(_21016, _21012 + (_21016 * 1664525u));
                        uint2 _21029 = _37368 ^ (_37368 >> uint2(16u));
                        uint2 _21043 = (uint2(_20938 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21045 = _21043.y;
                        uint _21049 = _21043.x + (_21045 * 1664525u);
                        uint2 _37369 = uint2(_21049, _21045 + (_21049 * 1664525u));
                        uint2 _21062 = _37369 ^ (_37369 >> uint2(16u));
                        uint _21064 = _21062.y;
                        uint _21068 = _21062.x + (_21064 * 1664525u);
                        uint2 _37370 = uint2(_21068, _21064 + (_21068 * 1664525u));
                        uint2 _21081 = _37370 ^ (_37370 >> uint2(16u));
                        uint2 _21095 = (uint2(_20938 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21097 = _21095.y;
                        uint _21101 = _21095.x + (_21097 * 1664525u);
                        uint2 _37371 = uint2(_21101, _21097 + (_21101 * 1664525u));
                        uint2 _21114 = _37371 ^ (_37371 >> uint2(16u));
                        uint _21116 = _21114.y;
                        uint _21120 = _21114.x + (_21116 * 1664525u);
                        uint2 _37372 = uint2(_21120, _21116 + (_21120 * 1664525u));
                        uint2 _21133 = _37372 ^ (_37372 >> uint2(16u));
                        uint2 _21147 = (uint2(_20938 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21149 = _21147.y;
                        uint _21153 = _21147.x + (_21149 * 1664525u);
                        uint2 _37373 = uint2(_21153, _21149 + (_21153 * 1664525u));
                        uint2 _21166 = _37373 ^ (_37373 >> uint2(16u));
                        uint _21168 = _21166.y;
                        uint _21172 = _21166.x + (_21168 * 1664525u);
                        uint2 _37374 = uint2(_21172, _21168 + (_21172 * 1664525u));
                        uint2 _21185 = _37374 ^ (_37374 >> uint2(16u));
                        float _20973 = _20946.x;
                        float _18371 = (mix(mix(float((_21029.x ^ _21029.y) >> 8u) * 5.9604644775390625e-08, float((_21081.x ^ _21081.y) >> 8u) * 5.9604644775390625e-08, _20973), mix(float((_21133.x ^ _21133.y) >> 8u) * 5.9604644775390625e-08, float((_21185.x ^ _21185.y) >> 8u) * 5.9604644775390625e-08, _20973), _20946.y) - 0.5) * 1.60000002384185791015625;
                        float _18382 = (1.0 - smoothstep(1.0 + _18371, 3.0 + _18371, _18364)) * (1.0 - step(60.0, _18364));
                        float3 _18394 = fast::normalize(_4835._m1);
                        float2 _18398 = (_4835._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _21205 = fract(_18398);
                        int2 _21208 = int2(floor(_18398));
                        float2 _21216 = (_21205 * _21205) * (float2(3.0) - (_21205 * 2.0));
                        uint2 _21261 = (uint2(_21208) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21263 = _21261.y;
                        uint _21267 = _21261.x + (_21263 * 1664525u);
                        uint2 _37375 = uint2(_21267, _21263 + (_21267 * 1664525u));
                        uint2 _21280 = _37375 ^ (_37375 >> uint2(16u));
                        uint _21282 = _21280.y;
                        uint _21286 = _21280.x + (_21282 * 1664525u);
                        uint2 _37376 = uint2(_21286, _21282 + (_21286 * 1664525u));
                        uint2 _21299 = _37376 ^ (_37376 >> uint2(16u));
                        uint2 _21313 = (uint2(_21208 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21315 = _21313.y;
                        uint _21319 = _21313.x + (_21315 * 1664525u);
                        uint2 _37377 = uint2(_21319, _21315 + (_21319 * 1664525u));
                        uint2 _21332 = _37377 ^ (_37377 >> uint2(16u));
                        uint _21334 = _21332.y;
                        uint _21338 = _21332.x + (_21334 * 1664525u);
                        uint2 _37378 = uint2(_21338, _21334 + (_21338 * 1664525u));
                        uint2 _21351 = _37378 ^ (_37378 >> uint2(16u));
                        uint2 _21365 = (uint2(_21208 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21367 = _21365.y;
                        uint _21371 = _21365.x + (_21367 * 1664525u);
                        uint2 _37379 = uint2(_21371, _21367 + (_21371 * 1664525u));
                        uint2 _21384 = _37379 ^ (_37379 >> uint2(16u));
                        uint _21386 = _21384.y;
                        uint _21390 = _21384.x + (_21386 * 1664525u);
                        uint2 _37380 = uint2(_21390, _21386 + (_21390 * 1664525u));
                        uint2 _21403 = _37380 ^ (_37380 >> uint2(16u));
                        uint2 _21417 = (uint2(_21208 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21419 = _21417.y;
                        uint _21423 = _21417.x + (_21419 * 1664525u);
                        uint2 _37381 = uint2(_21423, _21419 + (_21423 * 1664525u));
                        uint2 _21436 = _37381 ^ (_37381 >> uint2(16u));
                        uint _21438 = _21436.y;
                        uint _21442 = _21436.x + (_21438 * 1664525u);
                        uint2 _37382 = uint2(_21442, _21438 + (_21442 * 1664525u));
                        uint2 _21455 = _37382 ^ (_37382 >> uint2(16u));
                        float _21243 = _21216.x;
                        float2 _18405 = (_4835._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _21475 = fract(_18405);
                        int2 _21478 = int2(floor(_18405));
                        float2 _21486 = (_21475 * _21475) * (float2(3.0) - (_21475 * 2.0));
                        uint2 _21531 = (uint2(_21478) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21533 = _21531.y;
                        uint _21537 = _21531.x + (_21533 * 1664525u);
                        uint2 _37383 = uint2(_21537, _21533 + (_21537 * 1664525u));
                        uint2 _21550 = _37383 ^ (_37383 >> uint2(16u));
                        uint _21552 = _21550.y;
                        uint _21556 = _21550.x + (_21552 * 1664525u);
                        uint2 _37384 = uint2(_21556, _21552 + (_21556 * 1664525u));
                        uint2 _21569 = _37384 ^ (_37384 >> uint2(16u));
                        uint2 _21583 = (uint2(_21478 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21585 = _21583.y;
                        uint _21589 = _21583.x + (_21585 * 1664525u);
                        uint2 _37385 = uint2(_21589, _21585 + (_21589 * 1664525u));
                        uint2 _21602 = _37385 ^ (_37385 >> uint2(16u));
                        uint _21604 = _21602.y;
                        uint _21608 = _21602.x + (_21604 * 1664525u);
                        uint2 _37386 = uint2(_21608, _21604 + (_21608 * 1664525u));
                        uint2 _21621 = _37386 ^ (_37386 >> uint2(16u));
                        uint2 _21635 = (uint2(_21478 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21637 = _21635.y;
                        uint _21641 = _21635.x + (_21637 * 1664525u);
                        uint2 _37387 = uint2(_21641, _21637 + (_21641 * 1664525u));
                        uint2 _21654 = _37387 ^ (_37387 >> uint2(16u));
                        uint _21656 = _21654.y;
                        uint _21660 = _21654.x + (_21656 * 1664525u);
                        uint2 _37388 = uint2(_21660, _21656 + (_21660 * 1664525u));
                        uint2 _21673 = _37388 ^ (_37388 >> uint2(16u));
                        uint2 _21687 = (uint2(_21478 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21689 = _21687.y;
                        uint _21693 = _21687.x + (_21689 * 1664525u);
                        uint2 _37389 = uint2(_21693, _21689 + (_21693 * 1664525u));
                        uint2 _21706 = _37389 ^ (_37389 >> uint2(16u));
                        uint _21708 = _21706.y;
                        uint _21712 = _21706.x + (_21708 * 1664525u);
                        uint2 _37390 = uint2(_21712, _21708 + (_21712 * 1664525u));
                        uint2 _21725 = _37390 ^ (_37390 >> uint2(16u));
                        float _21513 = _21486.x;
                        float2 _18413 = (_4835._m0.xy * 9.0) + float2(71.0);
                        float2 _21745 = fract(_18413);
                        int2 _21748 = int2(floor(_18413));
                        float2 _21756 = (_21745 * _21745) * (float2(3.0) - (_21745 * 2.0));
                        uint2 _21801 = (uint2(_21748) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21803 = _21801.y;
                        uint _21807 = _21801.x + (_21803 * 1664525u);
                        uint2 _37391 = uint2(_21807, _21803 + (_21807 * 1664525u));
                        uint2 _21820 = _37391 ^ (_37391 >> uint2(16u));
                        uint _21822 = _21820.y;
                        uint _21826 = _21820.x + (_21822 * 1664525u);
                        uint2 _37392 = uint2(_21826, _21822 + (_21826 * 1664525u));
                        uint2 _21839 = _37392 ^ (_37392 >> uint2(16u));
                        uint2 _21853 = (uint2(_21748 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21855 = _21853.y;
                        uint _21859 = _21853.x + (_21855 * 1664525u);
                        uint2 _37393 = uint2(_21859, _21855 + (_21859 * 1664525u));
                        uint2 _21872 = _37393 ^ (_37393 >> uint2(16u));
                        uint _21874 = _21872.y;
                        uint _21878 = _21872.x + (_21874 * 1664525u);
                        uint2 _37394 = uint2(_21878, _21874 + (_21878 * 1664525u));
                        uint2 _21891 = _37394 ^ (_37394 >> uint2(16u));
                        uint2 _21905 = (uint2(_21748 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21907 = _21905.y;
                        uint _21911 = _21905.x + (_21907 * 1664525u);
                        uint2 _37395 = uint2(_21911, _21907 + (_21911 * 1664525u));
                        uint2 _21924 = _37395 ^ (_37395 >> uint2(16u));
                        uint _21926 = _21924.y;
                        uint _21930 = _21924.x + (_21926 * 1664525u);
                        uint2 _37396 = uint2(_21930, _21926 + (_21930 * 1664525u));
                        uint2 _21943 = _37396 ^ (_37396 >> uint2(16u));
                        uint2 _21957 = (uint2(_21748 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21959 = _21957.y;
                        uint _21963 = _21957.x + (_21959 * 1664525u);
                        uint2 _37397 = uint2(_21963, _21959 + (_21963 * 1664525u));
                        uint2 _21976 = _37397 ^ (_37397 >> uint2(16u));
                        uint _21978 = _21976.y;
                        uint _21982 = _21976.x + (_21978 * 1664525u);
                        uint2 _37398 = uint2(_21982, _21978 + (_21982 * 1664525u));
                        uint2 _21995 = _37398 ^ (_37398 >> uint2(16u));
                        float _21783 = _21756.x;
                        float _18417 = (((mix(mix(float((_21299.x ^ _21299.y) >> 8u) * 5.9604644775390625e-08, float((_21351.x ^ _21351.y) >> 8u) * 5.9604644775390625e-08, _21243), mix(float((_21403.x ^ _21403.y) >> 8u) * 5.9604644775390625e-08, float((_21455.x ^ _21455.y) >> 8u) * 5.9604644775390625e-08, _21243), _21216.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_21569.x ^ _21569.y) >> 8u) * 5.9604644775390625e-08, float((_21621.x ^ _21621.y) >> 8u) * 5.9604644775390625e-08, _21513), mix(float((_21673.x ^ _21673.y) >> 8u) * 5.9604644775390625e-08, float((_21725.x ^ _21725.y) >> 8u) * 5.9604644775390625e-08, _21513), _21486.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_21839.x ^ _21839.y) >> 8u) * 5.9604644775390625e-08, float((_21891.x ^ _21891.y) >> 8u) * 5.9604644775390625e-08, _21783), mix(float((_21943.x ^ _21943.y) >> 8u) * 5.9604644775390625e-08, float((_21995.x ^ _21995.y) >> 8u) * 5.9604644775390625e-08, _21783), _21756.y) - 0.5) * 0.02999999932944774627685546875);
                        float _18420 = _18394.z;
                        float _18423 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _18420 + fast::clamp(_18417, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _18427 = powr(abs(_18394.xy), float2(4.0));
                        float2 _18436 = _18427 / float2((_18427.x + _18427.y) + 9.9999997473787516355514526367188e-05);
                        float _18442 = _18436.x;
                        float _18443 = mix(_4835._m0.y, _4835._m0.x, _18442);
                        float2 _18454 = float2(_4835._m0.xz);
                        float2 _18455 = _18454 * 0.20000000298023223876953125;
                        float2 _22010 = dfdx(_18455);
                        float2 _22012 = dfdy(_18455);
                        float _22017 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _22031 = (0.5 * exp2(log2(fast::max(fast::max(length(_22010), length(_22012)) * _22017, 1.0)))) / _22017;
                        float2 _22039 = fast::clamp(fract(_18455), float2(_22031), float2(1.0 - _22031));
                        float2 _18461 = float2(_4835._m0.yz);
                        float2 _18462 = _18461 * 0.20000000298023223876953125;
                        float2 _22064 = dfdx(_18462);
                        float2 _22066 = dfdy(_18462);
                        float _22071 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _22085 = (0.5 * exp2(log2(fast::max(fast::max(length(_22064), length(_22066)) * _22071, 1.0)))) / _22071;
                        float2 _22093 = fast::clamp(fract(_18462), float2(_22085), float2(1.0 - _22085));
                        float3 _18466 = float3(_18442);
                        float2 _18469 = _4835._m0.xy * 0.20000000298023223876953125;
                        float2 _22118 = dfdx(_18469);
                        float2 _22120 = dfdy(_18469);
                        float _22125 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _22139 = (0.5 * exp2(log2(fast::max(fast::max(length(_22118), length(_22120)) * _22125, 1.0)))) / _22125;
                        float2 _22147 = fast::clamp(fract(_18469), float2(_22139), float2(1.0 - _22139));
                        float3 _18472 = float3(smoothstep(0.5, 0.800000011920928955078125, _18420));
                        float2 _18481 = (_18454 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22172 = dfdx(_18481);
                        float2 _22174 = dfdy(_18481);
                        float _22179 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _22193 = (0.5 * exp2(log2(fast::max(fast::max(length(_22172), length(_22174)) * _22179, 1.0)))) / _22179;
                        float2 _22201 = fast::clamp(fract(_18481), float2(_22193), float2(1.0 - _22193));
                        float2 _18490 = (_18461 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22226 = dfdx(_18490);
                        float2 _22228 = dfdy(_18490);
                        float _22233 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _22247 = (0.5 * exp2(log2(fast::max(fast::max(length(_22226), length(_22228)) * _22233, 1.0)))) / _22233;
                        float2 _22255 = fast::clamp(fract(_18490), float2(_22247), float2(1.0 - _22247));
                        float2 _18499 = (_4835._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _22280 = dfdx(_18499);
                        float2 _22282 = dfdy(_18499);
                        float _22287 = float(int2(_1240.get_width(), _1240.get_height()).x);
                        float _22301 = (0.5 * exp2(log2(fast::max(fast::max(length(_22280), length(_22282)) * _22287, 1.0)))) / _22287;
                        float2 _22309 = fast::clamp(fract(_18499), float2(_22301), float2(1.0 - _22301));
                        float2 _18507 = (_4835._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _22339 = fract(_18507);
                        int2 _22342 = int2(floor(_18507));
                        float2 _22350 = (_22339 * _22339) * (float2(3.0) - (_22339 * 2.0));
                        uint2 _22395 = (uint2(_22342) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22397 = _22395.y;
                        uint _22401 = _22395.x + (_22397 * 1664525u);
                        uint2 _37399 = uint2(_22401, _22397 + (_22401 * 1664525u));
                        uint2 _22414 = _37399 ^ (_37399 >> uint2(16u));
                        uint _22416 = _22414.y;
                        uint _22420 = _22414.x + (_22416 * 1664525u);
                        uint2 _37400 = uint2(_22420, _22416 + (_22420 * 1664525u));
                        uint2 _22433 = _37400 ^ (_37400 >> uint2(16u));
                        uint2 _22447 = (uint2(_22342 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22449 = _22447.y;
                        uint _22453 = _22447.x + (_22449 * 1664525u);
                        uint2 _37401 = uint2(_22453, _22449 + (_22453 * 1664525u));
                        uint2 _22466 = _37401 ^ (_37401 >> uint2(16u));
                        uint _22468 = _22466.y;
                        uint _22472 = _22466.x + (_22468 * 1664525u);
                        uint2 _37402 = uint2(_22472, _22468 + (_22472 * 1664525u));
                        uint2 _22485 = _37402 ^ (_37402 >> uint2(16u));
                        uint2 _22499 = (uint2(_22342 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22501 = _22499.y;
                        uint _22505 = _22499.x + (_22501 * 1664525u);
                        uint2 _37403 = uint2(_22505, _22501 + (_22505 * 1664525u));
                        uint2 _22518 = _37403 ^ (_37403 >> uint2(16u));
                        uint _22520 = _22518.y;
                        uint _22524 = _22518.x + (_22520 * 1664525u);
                        uint2 _37404 = uint2(_22524, _22520 + (_22524 * 1664525u));
                        uint2 _22537 = _37404 ^ (_37404 >> uint2(16u));
                        uint2 _22551 = (uint2(_22342 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22553 = _22551.y;
                        uint _22557 = _22551.x + (_22553 * 1664525u);
                        uint2 _37405 = uint2(_22557, _22553 + (_22557 * 1664525u));
                        uint2 _22570 = _37405 ^ (_37405 >> uint2(16u));
                        uint _22572 = _22570.y;
                        uint _22576 = _22570.x + (_22572 * 1664525u);
                        uint2 _37406 = uint2(_22576, _22572 + (_22576 * 1664525u));
                        uint2 _22589 = _37406 ^ (_37406 >> uint2(16u));
                        float _22377 = _22350.x;
                        float2 _18520 = (float2(_4835._m0.x + _4835._m0.y, _4835._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _22609 = fract(_18520);
                        int2 _22612 = int2(floor(_18520));
                        float2 _22620 = (_22609 * _22609) * (float2(3.0) - (_22609 * 2.0));
                        uint2 _22665 = (uint2(_22612) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22667 = _22665.y;
                        uint _22671 = _22665.x + (_22667 * 1664525u);
                        uint2 _37407 = uint2(_22671, _22667 + (_22671 * 1664525u));
                        uint2 _22684 = _37407 ^ (_37407 >> uint2(16u));
                        uint _22686 = _22684.y;
                        uint _22690 = _22684.x + (_22686 * 1664525u);
                        uint2 _37408 = uint2(_22690, _22686 + (_22690 * 1664525u));
                        uint2 _22703 = _37408 ^ (_37408 >> uint2(16u));
                        uint2 _22717 = (uint2(_22612 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22719 = _22717.y;
                        uint _22723 = _22717.x + (_22719 * 1664525u);
                        uint2 _37409 = uint2(_22723, _22719 + (_22723 * 1664525u));
                        uint2 _22736 = _37409 ^ (_37409 >> uint2(16u));
                        uint _22738 = _22736.y;
                        uint _22742 = _22736.x + (_22738 * 1664525u);
                        uint2 _37410 = uint2(_22742, _22738 + (_22742 * 1664525u));
                        uint2 _22755 = _37410 ^ (_37410 >> uint2(16u));
                        uint2 _22769 = (uint2(_22612 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22771 = _22769.y;
                        uint _22775 = _22769.x + (_22771 * 1664525u);
                        uint2 _37411 = uint2(_22775, _22771 + (_22775 * 1664525u));
                        uint2 _22788 = _37411 ^ (_37411 >> uint2(16u));
                        uint _22790 = _22788.y;
                        uint _22794 = _22788.x + (_22790 * 1664525u);
                        uint2 _37412 = uint2(_22794, _22790 + (_22794 * 1664525u));
                        uint2 _22807 = _37412 ^ (_37412 >> uint2(16u));
                        uint2 _22821 = (uint2(_22612 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22823 = _22821.y;
                        uint _22827 = _22821.x + (_22823 * 1664525u);
                        uint2 _37413 = uint2(_22827, _22823 + (_22827 * 1664525u));
                        uint2 _22840 = _37413 ^ (_37413 >> uint2(16u));
                        uint _22842 = _22840.y;
                        uint _22846 = _22840.x + (_22842 * 1664525u);
                        uint2 _37414 = uint2(_22846, _22842 + (_22846 * 1664525u));
                        uint2 _22859 = _37414 ^ (_37414 >> uint2(16u));
                        float _22647 = _22620.x;
                        float2 _18543 = float2(_18443 * 0.17000000178813934326171875, _4835._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _22879 = fract(_18543);
                        int2 _22882 = int2(floor(_18543));
                        float2 _22890 = (_22879 * _22879) * (float2(3.0) - (_22879 * 2.0));
                        uint2 _22935 = (uint2(_22882) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22937 = _22935.y;
                        uint _22941 = _22935.x + (_22937 * 1664525u);
                        uint2 _37415 = uint2(_22941, _22937 + (_22941 * 1664525u));
                        uint2 _22954 = _37415 ^ (_37415 >> uint2(16u));
                        uint _22956 = _22954.y;
                        uint _22960 = _22954.x + (_22956 * 1664525u);
                        uint2 _37416 = uint2(_22960, _22956 + (_22960 * 1664525u));
                        uint2 _22973 = _37416 ^ (_37416 >> uint2(16u));
                        uint2 _22987 = (uint2(_22882 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22989 = _22987.y;
                        uint _22993 = _22987.x + (_22989 * 1664525u);
                        uint2 _37417 = uint2(_22993, _22989 + (_22993 * 1664525u));
                        uint2 _23006 = _37417 ^ (_37417 >> uint2(16u));
                        uint _23008 = _23006.y;
                        uint _23012 = _23006.x + (_23008 * 1664525u);
                        uint2 _37418 = uint2(_23012, _23008 + (_23012 * 1664525u));
                        uint2 _23025 = _37418 ^ (_37418 >> uint2(16u));
                        uint2 _23039 = (uint2(_22882 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23041 = _23039.y;
                        uint _23045 = _23039.x + (_23041 * 1664525u);
                        uint2 _37419 = uint2(_23045, _23041 + (_23045 * 1664525u));
                        uint2 _23058 = _37419 ^ (_37419 >> uint2(16u));
                        uint _23060 = _23058.y;
                        uint _23064 = _23058.x + (_23060 * 1664525u);
                        uint2 _37420 = uint2(_23064, _23060 + (_23064 * 1664525u));
                        uint2 _23077 = _37420 ^ (_37420 >> uint2(16u));
                        uint2 _23091 = (uint2(_22882 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23093 = _23091.y;
                        uint _23097 = _23091.x + (_23093 * 1664525u);
                        uint2 _37421 = uint2(_23097, _23093 + (_23097 * 1664525u));
                        uint2 _23110 = _37421 ^ (_37421 >> uint2(16u));
                        uint _23112 = _23110.y;
                        uint _23116 = _23110.x + (_23112 * 1664525u);
                        uint2 _37422 = uint2(_23116, _23112 + (_23116 * 1664525u));
                        uint2 _23129 = _37422 ^ (_37422 >> uint2(16u));
                        float _22917 = _22890.x;
                        float2 _18554 = float2(_18443 * 0.300000011920928955078125, 3.0);
                        float2 _23149 = fract(_18554);
                        int2 _23152 = int2(floor(_18554));
                        float2 _23160 = (_23149 * _23149) * (float2(3.0) - (_23149 * 2.0));
                        uint2 _23205 = (uint2(_23152) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23207 = _23205.y;
                        uint _23211 = _23205.x + (_23207 * 1664525u);
                        uint2 _37423 = uint2(_23211, _23207 + (_23211 * 1664525u));
                        uint2 _23224 = _37423 ^ (_37423 >> uint2(16u));
                        uint _23226 = _23224.y;
                        uint _23230 = _23224.x + (_23226 * 1664525u);
                        uint2 _37424 = uint2(_23230, _23226 + (_23230 * 1664525u));
                        uint2 _23243 = _37424 ^ (_37424 >> uint2(16u));
                        uint2 _23257 = (uint2(_23152 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23259 = _23257.y;
                        uint _23263 = _23257.x + (_23259 * 1664525u);
                        uint2 _37425 = uint2(_23263, _23259 + (_23263 * 1664525u));
                        uint2 _23276 = _37425 ^ (_37425 >> uint2(16u));
                        uint _23278 = _23276.y;
                        uint _23282 = _23276.x + (_23278 * 1664525u);
                        uint2 _37426 = uint2(_23282, _23278 + (_23282 * 1664525u));
                        uint2 _23295 = _37426 ^ (_37426 >> uint2(16u));
                        uint2 _23309 = (uint2(_23152 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23311 = _23309.y;
                        uint _23315 = _23309.x + (_23311 * 1664525u);
                        uint2 _37427 = uint2(_23315, _23311 + (_23315 * 1664525u));
                        uint2 _23328 = _37427 ^ (_37427 >> uint2(16u));
                        uint _23330 = _23328.y;
                        uint _23334 = _23328.x + (_23330 * 1664525u);
                        uint2 _37428 = uint2(_23334, _23330 + (_23334 * 1664525u));
                        uint2 _23347 = _37428 ^ (_37428 >> uint2(16u));
                        uint2 _23361 = (uint2(_23152 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23363 = _23361.y;
                        uint _23367 = _23361.x + (_23363 * 1664525u);
                        uint2 _37429 = uint2(_23367, _23363 + (_23367 * 1664525u));
                        uint2 _23380 = _37429 ^ (_37429 >> uint2(16u));
                        uint _23382 = _23380.y;
                        uint _23386 = _23380.x + (_23382 * 1664525u);
                        uint2 _37430 = uint2(_23386, _23382 + (_23386 * 1664525u));
                        uint2 _23399 = _37430 ^ (_37430 >> uint2(16u));
                        float _23187 = _23160.x;
                        float _18558 = fract(((_4835._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_22973.x ^ _22973.y) >> 8u) * 5.9604644775390625e-08, float((_23025.x ^ _23025.y) >> 8u) * 5.9604644775390625e-08, _22917), mix(float((_23077.x ^ _23077.y) >> 8u) * 5.9604644775390625e-08, float((_23129.x ^ _23129.y) >> 8u) * 5.9604644775390625e-08, _22917), _22890.y))) + (0.5 * mix(mix(float((_23243.x ^ _23243.y) >> 8u) * 5.9604644775390625e-08, float((_23295.x ^ _23295.y) >> 8u) * 5.9604644775390625e-08, _23187), mix(float((_23347.x ^ _23347.y) >> 8u) * 5.9604644775390625e-08, float((_23399.x ^ _23399.y) >> 8u) * 5.9604644775390625e-08, _23187), _23160.y)));
                        float2 _18567 = float2(_18443 * 0.3300000131130218505859375, _4835._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _23419 = fract(_18567);
                        int2 _23422 = int2(floor(_18567));
                        float2 _23430 = (_23419 * _23419) * (float2(3.0) - (_23419 * 2.0));
                        uint2 _23475 = (uint2(_23422) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23477 = _23475.y;
                        uint _23481 = _23475.x + (_23477 * 1664525u);
                        uint2 _37431 = uint2(_23481, _23477 + (_23481 * 1664525u));
                        uint2 _23494 = _37431 ^ (_37431 >> uint2(16u));
                        uint _23496 = _23494.y;
                        uint _23500 = _23494.x + (_23496 * 1664525u);
                        uint2 _37432 = uint2(_23500, _23496 + (_23500 * 1664525u));
                        uint2 _23513 = _37432 ^ (_37432 >> uint2(16u));
                        uint2 _23527 = (uint2(_23422 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23529 = _23527.y;
                        uint _23533 = _23527.x + (_23529 * 1664525u);
                        uint2 _37433 = uint2(_23533, _23529 + (_23533 * 1664525u));
                        uint2 _23546 = _37433 ^ (_37433 >> uint2(16u));
                        uint _23548 = _23546.y;
                        uint _23552 = _23546.x + (_23548 * 1664525u);
                        uint2 _37434 = uint2(_23552, _23548 + (_23552 * 1664525u));
                        uint2 _23565 = _37434 ^ (_37434 >> uint2(16u));
                        uint2 _23579 = (uint2(_23422 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23581 = _23579.y;
                        uint _23585 = _23579.x + (_23581 * 1664525u);
                        uint2 _37435 = uint2(_23585, _23581 + (_23585 * 1664525u));
                        uint2 _23598 = _37435 ^ (_37435 >> uint2(16u));
                        uint _23600 = _23598.y;
                        uint _23604 = _23598.x + (_23600 * 1664525u);
                        uint2 _37436 = uint2(_23604, _23600 + (_23604 * 1664525u));
                        uint2 _23617 = _37436 ^ (_37436 >> uint2(16u));
                        uint2 _23631 = (uint2(_23422 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23633 = _23631.y;
                        uint _23637 = _23631.x + (_23633 * 1664525u);
                        uint2 _37437 = uint2(_23637, _23633 + (_23637 * 1664525u));
                        uint2 _23650 = _37437 ^ (_37437 >> uint2(16u));
                        uint _23652 = _23650.y;
                        uint _23656 = _23650.x + (_23652 * 1664525u);
                        uint2 _37438 = uint2(_23656, _23652 + (_23656 * 1664525u));
                        uint2 _23669 = _37438 ^ (_37438 >> uint2(16u));
                        float _23457 = _23430.x;
                        float2 _18595 = float2((_18443 * 0.800000011920928955078125) + (0.300000011920928955078125 * _4835._m0.z), _4835._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _23689 = fract(_18595);
                        int2 _23692 = int2(floor(_18595));
                        float2 _23700 = (_23689 * _23689) * (float2(3.0) - (_23689 * 2.0));
                        uint2 _23745 = (uint2(_23692) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23747 = _23745.y;
                        uint _23751 = _23745.x + (_23747 * 1664525u);
                        uint2 _37439 = uint2(_23751, _23747 + (_23751 * 1664525u));
                        uint2 _23764 = _37439 ^ (_37439 >> uint2(16u));
                        uint _23766 = _23764.y;
                        uint _23770 = _23764.x + (_23766 * 1664525u);
                        uint2 _37440 = uint2(_23770, _23766 + (_23770 * 1664525u));
                        uint2 _23783 = _37440 ^ (_37440 >> uint2(16u));
                        uint2 _23797 = (uint2(_23692 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23799 = _23797.y;
                        uint _23803 = _23797.x + (_23799 * 1664525u);
                        uint2 _37441 = uint2(_23803, _23799 + (_23803 * 1664525u));
                        uint2 _23816 = _37441 ^ (_37441 >> uint2(16u));
                        uint _23818 = _23816.y;
                        uint _23822 = _23816.x + (_23818 * 1664525u);
                        uint2 _37442 = uint2(_23822, _23818 + (_23822 * 1664525u));
                        uint2 _23835 = _37442 ^ (_37442 >> uint2(16u));
                        uint2 _23849 = (uint2(_23692 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23851 = _23849.y;
                        uint _23855 = _23849.x + (_23851 * 1664525u);
                        uint2 _37443 = uint2(_23855, _23851 + (_23855 * 1664525u));
                        uint2 _23868 = _37443 ^ (_37443 >> uint2(16u));
                        uint _23870 = _23868.y;
                        uint _23874 = _23868.x + (_23870 * 1664525u);
                        uint2 _37444 = uint2(_23874, _23870 + (_23874 * 1664525u));
                        uint2 _23887 = _37444 ^ (_37444 >> uint2(16u));
                        uint2 _23901 = (uint2(_23692 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23903 = _23901.y;
                        uint _23907 = _23901.x + (_23903 * 1664525u);
                        uint2 _37445 = uint2(_23907, _23903 + (_23907 * 1664525u));
                        uint2 _23920 = _37445 ^ (_37445 >> uint2(16u));
                        uint _23922 = _23920.y;
                        uint _23926 = _23920.x + (_23922 * 1664525u);
                        uint2 _37446 = uint2(_23926, _23922 + (_23926 * 1664525u));
                        uint2 _23939 = _37446 ^ (_37446 >> uint2(16u));
                        float _23727 = _23700.x;
                        float2 _18609 = float2(_18443 * 2.099999904632568359375, _4835._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _23959 = fract(_18609);
                        int2 _23962 = int2(floor(_18609));
                        float2 _23970 = (_23959 * _23959) * (float2(3.0) - (_23959 * 2.0));
                        uint2 _24015 = (uint2(_23962) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24017 = _24015.y;
                        uint _24021 = _24015.x + (_24017 * 1664525u);
                        uint2 _37447 = uint2(_24021, _24017 + (_24021 * 1664525u));
                        uint2 _24034 = _37447 ^ (_37447 >> uint2(16u));
                        uint _24036 = _24034.y;
                        uint _24040 = _24034.x + (_24036 * 1664525u);
                        uint2 _37448 = uint2(_24040, _24036 + (_24040 * 1664525u));
                        uint2 _24053 = _37448 ^ (_37448 >> uint2(16u));
                        uint2 _24067 = (uint2(_23962 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24069 = _24067.y;
                        uint _24073 = _24067.x + (_24069 * 1664525u);
                        uint2 _37449 = uint2(_24073, _24069 + (_24073 * 1664525u));
                        uint2 _24086 = _37449 ^ (_37449 >> uint2(16u));
                        uint _24088 = _24086.y;
                        uint _24092 = _24086.x + (_24088 * 1664525u);
                        uint2 _37450 = uint2(_24092, _24088 + (_24092 * 1664525u));
                        uint2 _24105 = _37450 ^ (_37450 >> uint2(16u));
                        uint2 _24119 = (uint2(_23962 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24121 = _24119.y;
                        uint _24125 = _24119.x + (_24121 * 1664525u);
                        uint2 _37451 = uint2(_24125, _24121 + (_24125 * 1664525u));
                        uint2 _24138 = _37451 ^ (_37451 >> uint2(16u));
                        uint _24140 = _24138.y;
                        uint _24144 = _24138.x + (_24140 * 1664525u);
                        uint2 _37452 = uint2(_24144, _24140 + (_24144 * 1664525u));
                        uint2 _24157 = _37452 ^ (_37452 >> uint2(16u));
                        uint2 _24171 = (uint2(_23962 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24173 = _24171.y;
                        uint _24177 = _24171.x + (_24173 * 1664525u);
                        uint2 _37453 = uint2(_24177, _24173 + (_24177 * 1664525u));
                        uint2 _24190 = _37453 ^ (_37453 >> uint2(16u));
                        uint _24192 = _24190.y;
                        uint _24196 = _24190.x + (_24192 * 1664525u);
                        uint2 _37454 = uint2(_24196, _24192 + (_24196 * 1664525u));
                        uint2 _24209 = _37454 ^ (_37454 >> uint2(16u));
                        float _23997 = _23970.x;
                        float3 _18619 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1240.sample(_1240Smplr, float2(_22039.x, (_22039.y + 1.0) * 0.5), gradient2d(_22010 * float2(1.0, 0.5), _22012 * float2(1.0, 0.5))).xyz, _1240.sample(_1240Smplr, float2(_22093.x, (_22093.y + 1.0) * 0.5), gradient2d(_22064 * float2(1.0, 0.5), _22066 * float2(1.0, 0.5))).xyz, _18466), _1240.sample(_1240Smplr, float2(_22147.x, (_22147.y + 1.0) * 0.5), gradient2d(_22118 * float2(1.0, 0.5), _22120 * float2(1.0, 0.5))).xyz, _18472), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1240.sample(_1240Smplr, float2(_22201.x, (_22201.y + 1.0) * 0.5), gradient2d(_22172 * float2(1.0, 0.5), _22174 * float2(1.0, 0.5))).xyz, _1240.sample(_1240Smplr, float2(_22255.x, (_22255.y + 1.0) * 0.5), gradient2d(_22226 * float2(1.0, 0.5), _22228 * float2(1.0, 0.5))).xyz, _18466), _1240.sample(_1240Smplr, float2(_22309.x, (_22309.y + 1.0) * 0.5), gradient2d(_22280 * float2(1.0, 0.5), _22282 * float2(1.0, 0.5))).xyz, _18472), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _18558) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _18558))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _18558) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_23513.x ^ _23513.y) >> 8u) * 5.9604644775390625e-08, float((_23565.x ^ _23565.y) >> 8u) * 5.9604644775390625e-08, _23457), mix(float((_23617.x ^ _23617.y) >> 8u) * 5.9604644775390625e-08, float((_23669.x ^ _23669.y) >> 8u) * 5.9604644775390625e-08, _23457), _23430.y)))));
                        float _18624 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_23783.x ^ _23783.y) >> 8u) * 5.9604644775390625e-08, float((_23835.x ^ _23835.y) >> 8u) * 5.9604644775390625e-08, _23727), mix(float((_23887.x ^ _23887.y) >> 8u) * 5.9604644775390625e-08, float((_23939.x ^ _23939.y) >> 8u) * 5.9604644775390625e-08, _23727), _23700.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_24053.x ^ _24053.y) >> 8u) * 5.9604644775390625e-08, float((_24105.x ^ _24105.y) >> 8u) * 5.9604644775390625e-08, _23997), mix(float((_24157.x ^ _24157.y) >> 8u) * 5.9604644775390625e-08, float((_24209.x ^ _24209.y) >> 8u) * 5.9604644775390625e-08, _23997), _23970.y) - 0.5))));
                        float _18629 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_22433.x ^ _22433.y) >> 8u) * 5.9604644775390625e-08, float((_22485.x ^ _22485.y) >> 8u) * 5.9604644775390625e-08, _22377), mix(float((_22537.x ^ _22537.y) >> 8u) * 5.9604644775390625e-08, float((_22589.x ^ _22589.y) >> 8u) * 5.9604644775390625e-08, _22377), _22350.y)) + (0.4000000059604644775390625 * mix(mix(float((_22703.x ^ _22703.y) >> 8u) * 5.9604644775390625e-08, float((_22755.x ^ _22755.y) >> 8u) * 5.9604644775390625e-08, _22647), mix(float((_22807.x ^ _22807.y) >> 8u) * 5.9604644775390625e-08, float((_22859.x ^ _22859.y) >> 8u) * 5.9604644775390625e-08, _22647), _22620.y)));
                        float3 _18642 = mix(mix(mix(_18331, _18331 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_18173 * 0.89999997615814208984375)), _19786 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_18382)), ((_18619 * (1.0 - _18624)) * (0.800000011920928955078125 + _18629)) / fast::max(_1078._m0.xyz, float3(0.0500000007450580596923828125)), float3(_18423));
                        float _18646 = fast::max(fast::max(fast::max(_18149 * 0.949999988079071044921875, _18173 * 0.550000011920928955078125) * (((step(0.0, _18345) * step(_18345, 1.0)) * step(0.0, _18352)) * step(_18352, 1.0)), _18382 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _18423));
                        if ((_18646 * _4835._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_4867 = float4(0.0);
                            break;
                        }
                        _34949 = float4(_18642, _18646);
                    }
                    else
                    {
                        float4 _34937;
                        do
                        {
                            if ((_1078._m14 & 2048) == 2048)
                            {
                                _34937 = mix(_1240.sample(_1240Smplr, _34936), _1244.sample(_1244Smplr, _34936), float4(_1078._m21));
                                break;
                            }
                            _34937 = _1240.sample(_1240Smplr, _34936);
                            break;
                        } while(false);
                        _34949 = _34937;
                    }
                    _34948 = _34949;
                }
                _34947 = _34948;
            }
            float4 _5435 = _34947 * _4835._m8;
            float4 _34952;
            if (_377._m26 == 2)
            {
                float3 _34950;
                do
                {
                    int3 _24300 = clamp(int3(floor(((_4835._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                    int _24327 = (((((_24300.z * int(_377._m5._m3.y)) + _24300.y) * int(_377._m5._m3.x)) + _24300.x) * 2) + 1;
                    if (_1430._m0[_24327] < 3)
                    {
                        _34950 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1430._m0[_24327] < 6)
                        {
                            _34950 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1430._m0[_24327] < 9)
                            {
                                _34950 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _34950 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _24249 = _34950 * (0.5 + dot(_5435.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _34560 = _5435;
                _34560.x = _24249.x;
                _34560.y = _24249.y;
                _34560.z = _24249.z;
                _34952 = _34560;
            }
            else
            {
                _34952 = _5435;
            }
            out.m_4867 = _34952;
            if ((_1078._m14 & 65536) == 65536)
            {
                float _24346 = _5092 - _377._m17;
                float _24348 = fast::clamp(_24346 * 0.0078125, 0.0, 1.0);
                float3 _35278;
                float3 _35279;
                float3 _35284;
                if (_24348 < 1.0)
                {
                    float4 _35205;
                    float3 _35206;
                    if ((_1078._m14 & 131072) == 131072)
                    {
                        _35206 = fast::normalize(_4835._m3);
                        _35205 = float4(_34952.xyz, powr(1.0 + _1078._m11, 4.0));
                    }
                    else
                    {
                        float3 _24480 = float3(_34925, 1.0);
                        float4 _24481 = _1054.sample(_1054Smplr, _24480.xy, uint(rint(_24480.z)));
                        float3 _24491 = float3(_1078._m9, _1078._m9, 1.0);
                        float3 _24516 = float3(_34925, 2.0);
                        float4 _24517 = _1054.sample(_1054Smplr, _24516.xy, uint(rint(_24516.z)));
                        float3 _24522 = _24517.xyz * _1078._m10;
                        float4 _34566;
                        _34566.x = _24522.x;
                        _34566.y = _24522.y;
                        _34566.z = _24522.z;
                        float2 _24549;
                        _24549.x = _1054.calculate_clamped_lod(_1054Smplr, _34925);
                        _24549.y = _1054.calculate_unclamped_lod(_1054Smplr, _34925);
                        float _24571 = powr(1.0 + (_1078._m11 * _24517.w), 4.0);
                        float4 _35204;
                        if ((_1078._m7 & 65536) != int(0u))
                        {
                            float3 _24589 = _34566.xyz * powr((_24571 + 8.0) / (powr(1.0 + _1078._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _34573;
                            _34573.x = _24589.x;
                            _34573.y = _24589.y;
                            _34573.z = _24589.z;
                            _35204 = _34573;
                        }
                        else
                        {
                            _35204 = _34566;
                        }
                        float4 _34579 = _35204;
                        _34579.w = _24571 * fast::min(1.0 / (1.0 + (_24571 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _24480.xy, uint(rint(_24480.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _24491), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_24571 * ((1.0 / fast::clamp(length(((_1054.sample(_1054Smplr, _24480.xy, uint(rint(_24480.z)), level(fast::max(1.0, _24549.x))).xyz * 2.0) - float3(1.0)) * _24491), 0.0, 1.0)) - 1.0))));
                        _35206 = fast::normalize(float3x3(_4835._m4, _4835._m5, _4835._m3) * (((_24481.xyz * 2.0) - float3(1.0)) * _24491));
                        _35205 = _34579;
                    }
                    float3 _24648 = powr(fast::max(_35205.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _34581;
                    _34581.x = _24648.x;
                    _34581.y = _24648.y;
                    _34581.z = _24648.z;
                    float _24656 = fract(sin(dot(_4835._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _24360 = sin(_24656);
                    float _24362 = cos(_24656);
                    float3 _24771 = fast::normalize(_4835._m1);
                    float _24792 = 0.5 * _24771.z;
                    float4 _24830 = _1519.sample(_1519Smplr, _4835._m7);
                    float4 _24837 = _1519.sample(_1519Smplr, _4835._m7);
                    float _24802 = fast::max(0.25, _24830.y) * (1.0 - (_24837.x * _377._m16));
                    float3 _35209;
                    _35209 = float3(0.0);
                    for (int _35208 = 0; _35208 < _377._m27; )
                    {
                        float3 _24890 = (_377._m29[_35208]._m1.xyz * _377._m29[_35208]._m1.w) * _377._m13;
                        _35209 += (powr(fast::max(mix(float3(dot(_24890, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _24890, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_377._m29[_35208]._m0.z, 0.0));
                        _35208++;
                        continue;
                    }
                    float3 _24825 = (powr(fast::max((powr(float3(2.0) + _949.sample(_949Smplr, _24771, level(6.0)).xyz, float3(2.0)) * float3(_377._m12)) * _24802, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _24792)) + (((_35209 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_24802), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _24792));
                    float3 _35221;
                    float3 _35224;
                    if (_377._m23 == 0)
                    {
                        int3 _24931 = clamp(int3(floor(((_4835._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                        int _24952 = ((((_24931.z * int(_377._m5._m3.y)) + _24931.y) * int(_377._m5._m3.x)) + _24931.x) * 2;
                        int _24958 = _24952 + 1;
                        float3 _35222;
                        float3 _35225;
                        _35225 = float3(0.0);
                        _35222 = float3(0.0);
                        float3 _35965;
                        float3 _35966;
                        for (int _35210 = 0; _35210 < _1430._m0[_24958]; _35225 = _35966, _35222 = _35965, _35210++)
                        {
                            int _24701 = _1430._m0[_24952] + _35210;
                            do
                            {
                                float3 _24998 = _3965._m1[_1447._m0[_24701]]._m0.xyz - _4835._m0;
                                float _25007 = fast::clamp(1.0 - (length(_24998) / _3965._m1[_1447._m0[_24701]]._m0.w), 0.0, 1.0);
                                if (_25007 <= 0.0)
                                {
                                    _35966 = _35225;
                                    _35965 = _35222;
                                    break;
                                }
                                float3 _25021 = fast::normalize(_377._m2 * float4(_24998, 0.0)).xyz;
                                bool _25032 = _1078._m14 != 0;
                                float _25036 = dot(_25021, _35206);
                                float _35781;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _25032)
                                {
                                    _35781 = abs(_25036);
                                }
                                else
                                {
                                    _35781 = fast::max(0.0, _25036);
                                }
                                if ((_25007 * _35781) <= 0.0)
                                {
                                    _35966 = _35225;
                                    _35965 = _35222;
                                    break;
                                }
                                float3 _25128 = (_3965._m1[_1447._m0[_24701]]._m1.xyz * _3965._m1[_1447._m0[_24701]]._m1.w) * _377._m13;
                                float3 _25141 = powr(fast::max(mix(float3(dot(_25128, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _25128, float3(_377._m14)) * _25007, float3(0.0)), float3(2.2000000476837158203125));
                                float _35839;
                                do
                                {
                                    if (_3965._m1[_1447._m0[_24701]]._m2.x < 0.0)
                                    {
                                        _35839 = 1.0;
                                        break;
                                    }
                                    float2 _25204 = float2(int2(_3149.get_width(), _3149.get_height()));
                                    float2 _25211 = _3965._m1[_1447._m0[_24701]]._m2 / _25204;
                                    float3 _25221 = _4835._m0 - _3965._m1[_1447._m0[_24701]]._m0.xyz;
                                    float _25233 = ((_3965._m1[_1447._m0[_24701]]._m0.w * 3.0) * (length(_25221) / _3965._m1[_1447._m0[_24701]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _25255 = (_4835._m0 + ((_4835._m1 * _25233) * (1.0 - fast::max(dot(_4835._m1, fast::normalize(-_25221)), 0.0)))) - _3965._m1[_1447._m0[_24701]]._m0.xyz;
                                    float _25261 = length(_25255) / _3965._m1[_1447._m0[_24701]]._m0.w;
                                    float3 _25392 = abs(_25255);
                                    float _25394 = _25392.x;
                                    float _25396 = _25392.y;
                                    bool _25397 = _25394 >= _25396;
                                    bool _25405;
                                    if (_25397)
                                    {
                                        _25405 = _25394 >= _25392.z;
                                    }
                                    else
                                    {
                                        _25405 = _25397;
                                    }
                                    int _35784;
                                    if (_25405)
                                    {
                                        _35784 = (_25255.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _25431 = _25396 >= _25394;
                                        bool _25439;
                                        if (_25431)
                                        {
                                            _25439 = _25396 >= _25392.z;
                                        }
                                        else
                                        {
                                            _25439 = _25431;
                                        }
                                        int _35786;
                                        if (_25439)
                                        {
                                            _35786 = (_25255.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35786 = (_25255.z > 0.0) ? 4 : 5;
                                        }
                                        _35784 = _35786;
                                    }
                                    float3 _35789;
                                    float3 _35794;
                                    if (_35784 == 0)
                                    {
                                        _35794 = float3(0.0, -1.0, 0.0);
                                        _35789 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35790;
                                        float3 _35795;
                                        if (_35784 == 1)
                                        {
                                            _35795 = float3(0.0, -1.0, 0.0);
                                            _35790 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35791;
                                            float3 _35796;
                                            if (_35784 == 2)
                                            {
                                                _35796 = float3(0.0, 0.0, 1.0);
                                                _35791 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _25503 = _35784 == 3;
                                                float3 _35792;
                                                if (_25503)
                                                {
                                                    _35792 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35792 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35784 == 4));
                                                }
                                                _35796 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_25503));
                                                _35791 = _35792;
                                            }
                                            _35795 = _35796;
                                            _35790 = _35791;
                                        }
                                        _35794 = _35795;
                                        _35789 = _35790;
                                    }
                                    float2 _25273 = float2(0.5) / _25204;
                                    float2 _25276 = _25211 + _25273;
                                    float2 _25282 = (_25211 + float2(0.03125)) - _25273;
                                    float _25289 = _25007 * fast::clamp(1.0 - (_5092 * 0.00048828125), 0.0, 1.0);
                                    int _35799;
                                    if (_25289 > 0.300000011920928955078125)
                                    {
                                        _35799 = 1;
                                    }
                                    else
                                    {
                                        _35799 = (_25289 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _25302 = max(1, (_377._m18 / _35799));
                                    float _35801;
                                    _35801 = 0.0;
                                    float _25376;
                                    for (int _35800 = 0; _35800 < _25302; _35801 = _25376, _35800++)
                                    {
                                        float3 _25348 = _25255 + (((_35789 * ((_24362 * _3414[_35800].x) - (_24360 * _3414[_35800].y))) - (_35794 * ((_24360 * _3414[_35800].x) + (_24362 * _3414[_35800].y)))) * _25233);
                                        float3 _25520 = abs(_25348);
                                        float _25522 = _25520.x;
                                        float _25524 = _25520.y;
                                        bool _25525 = _25522 >= _25524;
                                        bool _25533;
                                        if (_25525)
                                        {
                                            _25533 = _25522 >= _25520.z;
                                        }
                                        else
                                        {
                                            _25533 = _25525;
                                        }
                                        float _35802;
                                        float _35807;
                                        float _35812;
                                        int _35817;
                                        if (_25533)
                                        {
                                            bool _25539 = _25348.x > 0.0;
                                            float _35803;
                                            if (_25539)
                                            {
                                                _35803 = -_25348.z;
                                            }
                                            else
                                            {
                                                _35803 = _25348.z;
                                            }
                                            _35817 = _25539 ? 0 : 1;
                                            _35812 = _25522;
                                            _35807 = -_25348.y;
                                            _35802 = _35803;
                                        }
                                        else
                                        {
                                            bool _25559 = _25524 >= _25522;
                                            bool _25567;
                                            if (_25559)
                                            {
                                                _25567 = _25524 >= _25520.z;
                                            }
                                            else
                                            {
                                                _25567 = _25559;
                                            }
                                            float _35804;
                                            float _35809;
                                            float _35814;
                                            int _35819;
                                            if (_25567)
                                            {
                                                bool _25573 = _25348.y > 0.0;
                                                float _35810;
                                                if (_25573)
                                                {
                                                    _35810 = _25348.z;
                                                }
                                                else
                                                {
                                                    _35810 = -_25348.z;
                                                }
                                                _35819 = _25573 ? 2 : 3;
                                                _35814 = _25524;
                                                _35809 = _35810;
                                                _35804 = _25348.x;
                                            }
                                            else
                                            {
                                                bool _25591 = _25348.z > 0.0;
                                                float _35806;
                                                if (_25591)
                                                {
                                                    _35806 = _25348.x;
                                                }
                                                else
                                                {
                                                    _35806 = -_25348.x;
                                                }
                                                _35819 = _25591 ? 4 : 5;
                                                _35814 = _25520.z;
                                                _35809 = -_25348.y;
                                                _35804 = _35806;
                                            }
                                            _35817 = _35819;
                                            _35812 = _35814;
                                            _35807 = _35809;
                                            _35802 = _35804;
                                        }
                                        float2 _25616 = (float2(_35802, _35807) / float2(2.0 * _35812)) + float2(0.5);
                                        _25616.y = 1.0 - _25616.y;
                                        float3 _25372 = float3(fast::clamp(_25211 + (_25616 * float2(0.03125)), _25276, _25282), _25261);
                                        float _35822;
                                        do
                                        {
                                            if (_35817 == 0)
                                            {
                                                _35822 = _3149.sample_compare(_3149Smplr, _25372.xy, _25261);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35817 == 1)
                                                {
                                                    _35822 = _3160.sample_compare(_3160Smplr, _25372.xy, _25261);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35817 == 2)
                                                    {
                                                        _35822 = _3171.sample_compare(_3171Smplr, _25372.xy, _25261);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35817 == 3)
                                                        {
                                                            _35822 = _3182.sample_compare(_3182Smplr, _25372.xy, _25261);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35817 == 4)
                                                            {
                                                                _35822 = _3193.sample_compare(_3193Smplr, _25372.xy, _25261);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35822 = _3200.sample_compare(_3200Smplr, _25372.xy, _25261);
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
                                        _25376 = _35801 + _35822;
                                    }
                                    _35839 = _35801 / float(_25302);
                                    break;
                                } while(false);
                                if (_35839 <= 0.0)
                                {
                                    _35966 = _35225;
                                    _35965 = _35222;
                                    break;
                                }
                                bool _25069 = !_25032;
                                bool _25075;
                                if (_25069)
                                {
                                    _25075 = _377._m19 != 0;
                                }
                                else
                                {
                                    _25075 = _25069;
                                }
                                float _35952;
                                if (_25075)
                                {
                                    float _35919;
                                    do
                                    {
                                        float3 _25710 = fast::normalize(float3(dot(_25021, _4835._m4), dot(_25021, _4835._m5), dot(_25021, _4835._m3)));
                                        float2 _25723 = ((_25710.xy / float2(fast::max(_25710.z, 0.100000001490116119384765625))) * _5674) * _5674;
                                        float _25729 = length(_25723) / exp2(_5097.y);
                                        float _25831 = fast::clamp((_25729 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_25831 <= 0.0)
                                        {
                                            _35919 = 1.0;
                                            break;
                                        }
                                        float3 _25838 = float3(_34925, 1.0);
                                        float4 _25840 = _1054.sample(_1054Smplr, _25838.xy, uint(rint(_25838.z)), level(_5097.y));
                                        float _25841 = _25840.w;
                                        float _25742 = 1.0 - _25841;
                                        float _25745 = _25831 * _25742;
                                        float _25762 = fast::clamp(ceil(((_25729 * _25745) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                        float3 _25779 = float3((_25723 * _25745) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _25742) / float3(_25762);
                                        float _35914;
                                        float3 _35917;
                                        _35917 = float3(_34925, _25841);
                                        _35914 = 0.0;
                                        int _35913 = 0;
                                        for (;;)
                                        {
                                            bool _25791 = _35913 < int(_25762);
                                            bool _25797;
                                            if (_25791)
                                            {
                                                _25797 = (_35914 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _25797 = _25791;
                                            }
                                            if (_25797)
                                            {
                                                float3 _25801 = _35917 + _25779;
                                                float3 _25848 = float3(_25801.xy, 1.0);
                                                _35917 = _25801;
                                                _35914 = fast::max(_35914, _1054.sample(_1054Smplr, _25848.xy, uint(rint(_25848.z)), level(_5097.y)).w - _25801.z);
                                                _35913++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35919 = fast::clamp(1.0 - (_35914 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _25082 = _35839 * _35919;
                                    if (_25082 <= 0.0)
                                    {
                                        _35966 = _35225;
                                        _35965 = _35222;
                                        break;
                                    }
                                    _35952 = _25082;
                                }
                                else
                                {
                                    _35952 = _35839;
                                }
                                _35966 = _35225 + ((_25141 * _35781) * _35952);
                                _35965 = _35222 + (((_25141 * _35952) * _34581.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25021 + _5088), _35206)), _35205.w));
                                break;
                            } while(false);
                        }
                        _35224 = _35225;
                        _35221 = _35222;
                    }
                    else
                    {
                        _35224 = float3(0.0);
                        _35221 = float3(0.0);
                    }
                    float3 _35220;
                    float3 _35223;
                    _35223 = _35224;
                    _35220 = _35221;
                    spvUnsafeArray<uint4, 4> _24669;
                    float3 _36893;
                    float3 _36894;
                    for (int _35211 = 0; _35211 < _3995._m0; _35223 = _36894, _35220 = _36893, _35211++)
                    {
                        _24669[0] = _4002._m1[0u];
                        _24669[1] = _4002._m1[1u];
                        _24669[2] = _4002._m1[2u];
                        _24669[3] = _4002._m1[3u];
                        if ((_24669[_35211 >> 7][(_35211 >> 5) & 3] & (1u << uint(_35211 & 31))) != 0u)
                        {
                            float3 _35748;
                            float3 _35749;
                            do
                            {
                                float3 _25924 = _3995._m1[_35211]._m0.xyz - _4835._m0;
                                float _25933 = fast::clamp(1.0 - (length(_25924) / _3995._m1[_35211]._m0.w), 0.0, 1.0);
                                if (_25933 <= 0.0)
                                {
                                    _35749 = _35223;
                                    _35748 = _35220;
                                    break;
                                }
                                float3 _25947 = fast::normalize(_377._m2 * float4(_25924, 0.0)).xyz;
                                bool _25958 = _1078._m14 != 0;
                                float _25962 = dot(_25947, _35206);
                                float _35564;
                                if ((((_1078._m7 & 112) != int(0u)) || ((_1078._m7 & 8) != int(0u))) || _25958)
                                {
                                    _35564 = abs(_25962);
                                }
                                else
                                {
                                    _35564 = fast::max(0.0, _25962);
                                }
                                if ((_25933 * _35564) <= 0.0)
                                {
                                    _35749 = _35223;
                                    _35748 = _35220;
                                    break;
                                }
                                float3 _26054 = (_3995._m1[_35211]._m1.xyz * _3995._m1[_35211]._m1.w) * _377._m13;
                                float3 _26067 = powr(fast::max(mix(float3(dot(_26054, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26054, float3(_377._m14)) * _25933, float3(0.0)), float3(2.2000000476837158203125));
                                float _35622;
                                do
                                {
                                    if (_3995._m1[_35211]._m2.x < 0.0)
                                    {
                                        _35622 = 1.0;
                                        break;
                                    }
                                    float2 _26130 = float2(int2(_3149.get_width(), _3149.get_height()));
                                    float2 _26137 = _3995._m1[_35211]._m2 / _26130;
                                    float3 _26147 = _4835._m0 - _3995._m1[_35211]._m0.xyz;
                                    float _26159 = ((_3995._m1[_35211]._m0.w * 3.0) * (length(_26147) / _3995._m1[_35211]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26181 = (_4835._m0 + ((_4835._m1 * _26159) * (1.0 - fast::max(dot(_4835._m1, fast::normalize(-_26147)), 0.0)))) - _3995._m1[_35211]._m0.xyz;
                                    float _26187 = length(_26181) / _3995._m1[_35211]._m0.w;
                                    float3 _26318 = abs(_26181);
                                    float _26320 = _26318.x;
                                    float _26322 = _26318.y;
                                    bool _26323 = _26320 >= _26322;
                                    bool _26331;
                                    if (_26323)
                                    {
                                        _26331 = _26320 >= _26318.z;
                                    }
                                    else
                                    {
                                        _26331 = _26323;
                                    }
                                    int _35567;
                                    if (_26331)
                                    {
                                        _35567 = (_26181.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _26357 = _26322 >= _26320;
                                        bool _26365;
                                        if (_26357)
                                        {
                                            _26365 = _26322 >= _26318.z;
                                        }
                                        else
                                        {
                                            _26365 = _26357;
                                        }
                                        int _35569;
                                        if (_26365)
                                        {
                                            _35569 = (_26181.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _35569 = (_26181.z > 0.0) ? 4 : 5;
                                        }
                                        _35567 = _35569;
                                    }
                                    float3 _35572;
                                    float3 _35577;
                                    if (_35567 == 0)
                                    {
                                        _35577 = float3(0.0, -1.0, 0.0);
                                        _35572 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _35573;
                                        float3 _35578;
                                        if (_35567 == 1)
                                        {
                                            _35578 = float3(0.0, -1.0, 0.0);
                                            _35573 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _35574;
                                            float3 _35579;
                                            if (_35567 == 2)
                                            {
                                                _35579 = float3(0.0, 0.0, 1.0);
                                                _35574 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _26429 = _35567 == 3;
                                                float3 _35575;
                                                if (_26429)
                                                {
                                                    _35575 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _35575 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_35567 == 4));
                                                }
                                                _35579 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_26429));
                                                _35574 = _35575;
                                            }
                                            _35578 = _35579;
                                            _35573 = _35574;
                                        }
                                        _35577 = _35578;
                                        _35572 = _35573;
                                    }
                                    float2 _26199 = float2(0.5) / _26130;
                                    float2 _26202 = _26137 + _26199;
                                    float2 _26208 = (_26137 + float2(0.03125)) - _26199;
                                    float _26215 = _25933 * fast::clamp(1.0 - (_5092 * 0.00048828125), 0.0, 1.0);
                                    int _35582;
                                    if (_26215 > 0.300000011920928955078125)
                                    {
                                        _35582 = 1;
                                    }
                                    else
                                    {
                                        _35582 = (_26215 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26228 = max(1, (_377._m18 / _35582));
                                    float _35584;
                                    _35584 = 0.0;
                                    float _26302;
                                    for (int _35583 = 0; _35583 < _26228; _35584 = _26302, _35583++)
                                    {
                                        float3 _26274 = _26181 + (((_35572 * ((_24362 * _3414[_35583].x) - (_24360 * _3414[_35583].y))) - (_35577 * ((_24360 * _3414[_35583].x) + (_24362 * _3414[_35583].y)))) * _26159);
                                        float3 _26446 = abs(_26274);
                                        float _26448 = _26446.x;
                                        float _26450 = _26446.y;
                                        bool _26451 = _26448 >= _26450;
                                        bool _26459;
                                        if (_26451)
                                        {
                                            _26459 = _26448 >= _26446.z;
                                        }
                                        else
                                        {
                                            _26459 = _26451;
                                        }
                                        float _35585;
                                        float _35590;
                                        float _35595;
                                        int _35600;
                                        if (_26459)
                                        {
                                            bool _26465 = _26274.x > 0.0;
                                            float _35586;
                                            if (_26465)
                                            {
                                                _35586 = -_26274.z;
                                            }
                                            else
                                            {
                                                _35586 = _26274.z;
                                            }
                                            _35600 = _26465 ? 0 : 1;
                                            _35595 = _26448;
                                            _35590 = -_26274.y;
                                            _35585 = _35586;
                                        }
                                        else
                                        {
                                            bool _26485 = _26450 >= _26448;
                                            bool _26493;
                                            if (_26485)
                                            {
                                                _26493 = _26450 >= _26446.z;
                                            }
                                            else
                                            {
                                                _26493 = _26485;
                                            }
                                            float _35587;
                                            float _35592;
                                            float _35597;
                                            int _35602;
                                            if (_26493)
                                            {
                                                bool _26499 = _26274.y > 0.0;
                                                float _35593;
                                                if (_26499)
                                                {
                                                    _35593 = _26274.z;
                                                }
                                                else
                                                {
                                                    _35593 = -_26274.z;
                                                }
                                                _35602 = _26499 ? 2 : 3;
                                                _35597 = _26450;
                                                _35592 = _35593;
                                                _35587 = _26274.x;
                                            }
                                            else
                                            {
                                                bool _26517 = _26274.z > 0.0;
                                                float _35589;
                                                if (_26517)
                                                {
                                                    _35589 = _26274.x;
                                                }
                                                else
                                                {
                                                    _35589 = -_26274.x;
                                                }
                                                _35602 = _26517 ? 4 : 5;
                                                _35597 = _26446.z;
                                                _35592 = -_26274.y;
                                                _35587 = _35589;
                                            }
                                            _35600 = _35602;
                                            _35595 = _35597;
                                            _35590 = _35592;
                                            _35585 = _35587;
                                        }
                                        float2 _26542 = (float2(_35585, _35590) / float2(2.0 * _35595)) + float2(0.5);
                                        _26542.y = 1.0 - _26542.y;
                                        float3 _26298 = float3(fast::clamp(_26137 + (_26542 * float2(0.03125)), _26202, _26208), _26187);
                                        float _35605;
                                        do
                                        {
                                            if (_35600 == 0)
                                            {
                                                _35605 = _3149.sample_compare(_3149Smplr, _26298.xy, _26187);
                                                break;
                                            }
                                            else
                                            {
                                                if (_35600 == 1)
                                                {
                                                    _35605 = _3160.sample_compare(_3160Smplr, _26298.xy, _26187);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_35600 == 2)
                                                    {
                                                        _35605 = _3171.sample_compare(_3171Smplr, _26298.xy, _26187);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_35600 == 3)
                                                        {
                                                            _35605 = _3182.sample_compare(_3182Smplr, _26298.xy, _26187);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_35600 == 4)
                                                            {
                                                                _35605 = _3193.sample_compare(_3193Smplr, _26298.xy, _26187);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _35605 = _3200.sample_compare(_3200Smplr, _26298.xy, _26187);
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
                                        _26302 = _35584 + _35605;
                                    }
                                    _35622 = _35584 / float(_26228);
                                    break;
                                } while(false);
                                if (_35622 <= 0.0)
                                {
                                    _35749 = _35223;
                                    _35748 = _35220;
                                    break;
                                }
                                bool _25995 = !_25958;
                                bool _26001;
                                if (_25995)
                                {
                                    _26001 = _377._m19 != 0;
                                }
                                else
                                {
                                    _26001 = _25995;
                                }
                                float _35735;
                                if (_26001)
                                {
                                    float _35702;
                                    do
                                    {
                                        float3 _26636 = fast::normalize(float3(dot(_25947, _4835._m4), dot(_25947, _4835._m5), dot(_25947, _4835._m3)));
                                        float2 _26649 = ((_26636.xy / float2(fast::max(_26636.z, 0.100000001490116119384765625))) * _5674) * _5674;
                                        float _26655 = length(_26649) / exp2(_5097.y);
                                        float _26757 = fast::clamp((_26655 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_26757 <= 0.0)
                                        {
                                            _35702 = 1.0;
                                            break;
                                        }
                                        float3 _26764 = float3(_34925, 1.0);
                                        float4 _26766 = _1054.sample(_1054Smplr, _26764.xy, uint(rint(_26764.z)), level(_5097.y));
                                        float _26767 = _26766.w;
                                        float _26668 = 1.0 - _26767;
                                        float _26671 = _26757 * _26668;
                                        float _26688 = fast::clamp(ceil(((_26655 * _26671) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                        float3 _26705 = float3((_26649 * _26671) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _26668) / float3(_26688);
                                        float _35697;
                                        float3 _35700;
                                        _35700 = float3(_34925, _26767);
                                        _35697 = 0.0;
                                        int _35696 = 0;
                                        for (;;)
                                        {
                                            bool _26717 = _35696 < int(_26688);
                                            bool _26723;
                                            if (_26717)
                                            {
                                                _26723 = (_35697 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _26723 = _26717;
                                            }
                                            if (_26723)
                                            {
                                                float3 _26727 = _35700 + _26705;
                                                float3 _26774 = float3(_26727.xy, 1.0);
                                                _35700 = _26727;
                                                _35697 = fast::max(_35697, _1054.sample(_1054Smplr, _26774.xy, uint(rint(_26774.z)), level(_5097.y)).w - _26727.z);
                                                _35696++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _35702 = fast::clamp(1.0 - (_35697 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26008 = _35622 * _35702;
                                    if (_26008 <= 0.0)
                                    {
                                        _35749 = _35223;
                                        _35748 = _35220;
                                        break;
                                    }
                                    _35735 = _26008;
                                }
                                else
                                {
                                    _35735 = _35622;
                                }
                                _35749 = _35223 + ((_26067 * _35564) * _35735);
                                _35748 = _35220 + (((_26067 * _35735) * _34581.xyz) * powr(fast::max(0.0, dot(fast::normalize(_25947 + _5088), _35206)), _35205.w));
                                break;
                            } while(false);
                            _36894 = _35749;
                            _36893 = _35748;
                        }
                        else
                        {
                            _36894 = _35223;
                            _36893 = _35220;
                        }
                    }
                    float3 _35274;
                    do
                    {
                        float4 _26897 = _1504.sample(_1504Smplr, _4835._m7);
                        float3 _26905 = ((_26897.xyz * 2.0) - float3(1.0)) * _377._m15;
                        float _26823 = length(_26905);
                        if (_26823 == 0.0)
                        {
                            _35274 = _35223;
                            break;
                        }
                        float _26849 = _26823 * ((dot(_4835._m3, fast::normalize(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz) * _26905)) < (-0.25)) ? 0.25 : 1.0);
                        if (_26849 == 0.0)
                        {
                            _35274 = _35223;
                            break;
                        }
                        float3 _26865 = (_4835._m0 * 0.0500000007450580596923828125) + float3(float(_377._m11) * 0.0005000000237487256526947021484375);
                        float3 _26920 = floor(_26865);
                        float3 _26923 = _26865 - _26920;
                        float3 _26931 = (_26923 * _26923) * (float3(3.0) - (_26923 * 2.0));
                        float3 _27005 = fract(_26920 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27014 = _27005 + float3(dot(_27005, _27005.yxz + float3(19.1900005340576171875)));
                        float _27016 = _27014.x;
                        float _27018 = _27014.y;
                        float _27021 = _27014.z;
                        float3 _27048 = fract((_26920 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27057 = _27048 + float3(dot(_27048, _27048.yxz + float3(19.1900005340576171875)));
                        float _27059 = _27057.x;
                        float _27061 = _27057.y;
                        float _27064 = _27057.z;
                        float _26945 = _26931.x;
                        float3 _27091 = fract((_26920 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27100 = _27091 + float3(dot(_27091, _27091.yxz + float3(19.1900005340576171875)));
                        float _27102 = _27100.x;
                        float _27104 = _27100.y;
                        float _27107 = _27100.z;
                        float3 _27134 = fract((_26920 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27143 = _27134 + float3(dot(_27134, _27134.yxz + float3(19.1900005340576171875)));
                        float _27145 = _27143.x;
                        float _27147 = _27143.y;
                        float _27150 = _27143.z;
                        float _26963 = _26931.z;
                        float3 _27177 = fract((_26920 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27186 = _27177 + float3(dot(_27177, _27177.yxz + float3(19.1900005340576171875)));
                        float _27188 = _27186.x;
                        float _27190 = _27186.y;
                        float _27193 = _27186.z;
                        float3 _27220 = fract((_26920 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27229 = _27220 + float3(dot(_27220, _27220.yxz + float3(19.1900005340576171875)));
                        float _27231 = _27229.x;
                        float _27233 = _27229.y;
                        float _27236 = _27229.z;
                        float3 _27263 = fract((_26920 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27272 = _27263 + float3(dot(_27263, _27263.yxz + float3(19.1900005340576171875)));
                        float _27274 = _27272.x;
                        float _27276 = _27272.y;
                        float _27279 = _27272.z;
                        float3 _27306 = fract((_26920 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _27315 = _27306 + float3(dot(_27306, _27306.yxz + float3(19.1900005340576171875)));
                        float _27317 = _27315.x;
                        float _27319 = _27315.y;
                        float _27322 = _27315.z;
                        float _27000 = mix(mix(mix(dot(_26923, float3(-1.0) + (fract(float3((_27016 + _27018) * _27021, (_27016 + _27021) * _27018, (_27018 + _27021) * _27016)) * 2.0)), dot(_26923 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_27059 + _27061) * _27064, (_27059 + _27064) * _27061, (_27061 + _27064) * _27059)) * 2.0)), _26945), mix(dot(_26923 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27102 + _27104) * _27107, (_27102 + _27107) * _27104, (_27104 + _27107) * _27102)) * 2.0)), dot(_26923 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_27145 + _27147) * _27150, (_27145 + _27150) * _27147, (_27147 + _27150) * _27145)) * 2.0)), _26945), _26963), mix(mix(dot(_26923 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27188 + _27190) * _27193, (_27188 + _27193) * _27190, (_27190 + _27193) * _27188)) * 2.0)), dot(_26923 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_27231 + _27233) * _27236, (_27231 + _27236) * _27233, (_27233 + _27236) * _27231)) * 2.0)), _26945), mix(dot(_26923 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_27274 + _27276) * _27279, (_27274 + _27279) * _27276, (_27276 + _27279) * _27274)) * 2.0)), dot(_26923 - float3(1.0), float3(-1.0) + (fract(float3((_27317 + _27319) * _27322, (_27317 + _27322) * _27319, (_27319 + _27322) * _27317)) * 2.0)), _26945), _26963), _26931.y);
                        _35274 = _35223 + fast::max(float3(0.0), ((_24825 + _35223) * _26849) * fast::clamp(powr(1.019999980926513671875 - abs(_27000), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _27372 = (_1078._m7 & 112) != int(0u);
                    bool _27376 = (_1078._m7 & 8) != int(0u);
                    bool _27379 = _1078._m14 != 0;
                    float _27517 = 1.0 - fast::clamp(_24346 * 0.001953125, 0.0, 1.0);
                    float3 _35276;
                    float3 _35277;
                    _35277 = _35274;
                    _35276 = _35220;
                    float3 _36907;
                    float3 _36908;
                    float _37063;
                    float _35424;
                    for (int _35275 = 0; _35275 < _377._m27; _35424 = _37063, _35277 = _36908, _35276 = _36907, _35275++)
                    {
                        float3 _27401 = fast::normalize(_377._m2 * float4(_377._m29[_35275]._m0.xyz, 0.0)).xyz;
                        float _27405 = dot(_27401, _35206);
                        float _35392;
                        if ((_27372 || _27376) || _27379)
                        {
                            _35392 = abs(_27405);
                        }
                        else
                        {
                            _35392 = fast::max(0.0, _27405);
                        }
                        if (_35392 <= 0.0)
                        {
                            _37063 = _35424;
                            _36908 = _35277;
                            _36907 = _35276;
                            continue;
                        }
                        float _35456;
                        if (_377._m29[_35275]._m5 > 0.0)
                        {
                            float _27561 = mix(1.0, _2593.sample(_2593Smplr, (((_4835._m0.xy + (_377._m41.xy * (_377._m41.z - _4835._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_35275]._m5 * fast::clamp(1.0 - ((_4835._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                            if (_27561 <= 0.0)
                            {
                                _37063 = _35424;
                                _36908 = _35277;
                                _36907 = _35276;
                                continue;
                            }
                            _35456 = _27561;
                        }
                        else
                        {
                            _35456 = 1.0;
                        }
                        float _35419;
                        do
                        {
                            if (_377._m29[_35275]._m3 == 0)
                            {
                                _35419 = 1.0;
                                break;
                            }
                            float2 _27613 = float2(1.0) / float2(int3(_2709.get_width(), _2709.get_height(), _2709.get_array_size()).xy);
                            bool _35411;
                            float _35420;
                            int _35395 = 0;
                            for (;;)
                            {
                                if (_35395 < _377._m29[_35275]._m3)
                                {
                                    int _27696 = _35395 / 4;
                                    int _27698 = spvSMod(_35395, 4);
                                    float4 _27714 = _377._m29[_35275]._m7[_35395] * float4(_4835._m0 + (_24771 * _377._m29[_35275]._m2[_27696][_27698]), 1.0);
                                    float _27717 = _27714.x * 0.5;
                                    float _27718 = _27717 + 0.5;
                                    float _27721 = _27714.y * 0.5;
                                    float _27722 = 0.5 - _27721;
                                    float _27724 = _27714.z;
                                    float3 _27725 = float3(_27718, _27722, _27724);
                                    float _27741 = _27613.x * 2.0;
                                    float _27742 = fast::min(fast::min(_27718, _27722), fast::min(0.5 - _27717, _27721 + 0.5)) - _27741;
                                    if ((isunordered(_27742, 0.0) || _27742 < 0.0))
                                    {
                                        _35395++;
                                        continue;
                                    }
                                    float _27790 = float(_377._m29[_35275]._m4 + _35395);
                                    int _35396;
                                    float _35397;
                                    _35397 = 0.0;
                                    _35396 = -1;
                                    float _35418;
                                    for (; _35396 <= 1; _35397 = _35418, _35396++)
                                    {
                                        _35418 = _35397;
                                        for (int _35416 = -1; _35416 <= 1; )
                                        {
                                            float4 _27817 = float4(_27725.xy + (float2(float(_35396), float(_35416)) * _27613), _27790, _27724);
                                            _35418 += _2709.sample_compare(_2709Smplr, _27817.xy, uint(rint(_27817.z)), _27724);
                                            _35416++;
                                            continue;
                                        }
                                    }
                                    float _27831 = _35397 * 0.111111111938953399658203125;
                                    int _27762 = _35395 + 1;
                                    bool _27768 = _377._m29[_35275]._m6 > 0.0;
                                    float _35398;
                                    if ((_27762 == _377._m29[_35275]._m3) && _27768)
                                    {
                                        _35398 = mix(1.0, _27831, fast::clamp(_27742 / _377._m29[_35275]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _35398 = _27831;
                                    }
                                    float _27638 = _27742 * 10.0;
                                    bool _27640 = _27638 < 1.0;
                                    bool _27647;
                                    if (_27640)
                                    {
                                        _27647 = _27762 < _377._m29[_35275]._m3;
                                    }
                                    else
                                    {
                                        _27647 = _27640;
                                    }
                                    float _35408;
                                    if (_27647)
                                    {
                                        float4 _27856 = _377._m29[_35275]._m7[_27762] * float4(_4835._m0 + (_24771 * _377._m29[_35275]._m2[_27762 / 4][spvSMod(_27762, 4)]), 1.0);
                                        float _27859 = _27856.x * 0.5;
                                        float _27860 = _27859 + 0.5;
                                        float _27863 = _27856.y * 0.5;
                                        float _27864 = 0.5 - _27863;
                                        float _27866 = _27856.z;
                                        float3 _27867 = float3(_27860, _27864, _27866);
                                        float _27884 = fast::min(fast::min(_27860, _27864), fast::min(0.5 - _27859, _27863 + 0.5)) - _27741;
                                        float _35409;
                                        if (_27884 >= 0.0)
                                        {
                                            float _27932 = float(_377._m29[_35275]._m4 + _27762);
                                            int _35403;
                                            float _35404;
                                            _35404 = 0.0;
                                            _35403 = -1;
                                            float _35415;
                                            for (; _35403 <= 1; _35404 = _35415, _35403++)
                                            {
                                                _35415 = _35404;
                                                for (int _35413 = -1; _35413 <= 1; )
                                                {
                                                    float4 _27959 = float4(_27867.xy + (float2(float(_35403), float(_35413)) * _27613), _27932, _27866);
                                                    _35415 += _2709.sample_compare(_2709Smplr, _27959.xy, uint(rint(_27959.z)), _27866);
                                                    _35413++;
                                                    continue;
                                                }
                                            }
                                            float _27973 = _35404 * 0.111111111938953399658203125;
                                            float _35405;
                                            if (((_35395 + 2) == _377._m29[_35275]._m3) && _27768)
                                            {
                                                _35405 = mix(1.0, _27973, fast::clamp(_27884 / _377._m29[_35275]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _35405 = _27973;
                                            }
                                            _35409 = mix(_35405, _35398, _27638);
                                        }
                                        else
                                        {
                                            float _35410;
                                            if (_27768)
                                            {
                                                _35410 = mix(1.0, _35398, _27638);
                                            }
                                            else
                                            {
                                                _35410 = _35398;
                                            }
                                            _35409 = _35410;
                                        }
                                        _35408 = _35409;
                                    }
                                    else
                                    {
                                        _35408 = _35398;
                                    }
                                    _35420 = _35408;
                                    _35411 = true;
                                    break;
                                }
                                else
                                {
                                    _35420 = _35424;
                                    _35411 = false;
                                    break;
                                }
                            }
                            if (_35411)
                            {
                                _35419 = _35420;
                                break;
                            }
                            _35419 = 1.0;
                            break;
                        } while(false);
                        float _27447 = _35456 * _35419;
                        if (_27447 <= 0.0)
                        {
                            _37063 = _35419;
                            _36908 = _35277;
                            _36907 = _35276;
                            continue;
                        }
                        bool _27453 = !_27379;
                        bool _27459;
                        if (_27453)
                        {
                            _27459 = _377._m19 != 0;
                        }
                        else
                        {
                            _27459 = _27453;
                        }
                        bool _27465;
                        if (_27459)
                        {
                            _27465 = _5674 != 0.0;
                        }
                        else
                        {
                            _27465 = _27459;
                        }
                        float _35554;
                        if (_27465 && (_27517 > 0.0))
                        {
                            float _35509;
                            do
                            {
                                float3 _28011 = fast::normalize(float3(dot(_27401, _4835._m4), dot(_27401, _4835._m5), dot(_27401, _4835._m3)));
                                float2 _28024 = ((_28011.xy / float2(fast::max(_28011.z, 0.100000001490116119384765625))) * _5674) * _5674;
                                float _28030 = length(_28024) / exp2(_5097.y);
                                float _28132 = fast::clamp((_28030 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_28132 <= 0.0)
                                {
                                    _35509 = 1.0;
                                    break;
                                }
                                float3 _28139 = float3(_34925, 1.0);
                                float4 _28141 = _1054.sample(_1054Smplr, _28139.xy, uint(rint(_28139.z)), level(_5097.y));
                                float _28142 = _28141.w;
                                float _28043 = 1.0 - _28142;
                                float _28046 = _28132 * _28043;
                                float _28063 = fast::clamp(ceil(((_28030 * _28046) * 2.0) * _377._m21), 1.0, 16.0 * _377._m21);
                                float3 _28080 = float3((_28024 * _28046) * (float2(1.0) / float2(int3(_1054.get_width(), _1054.get_height(), _1054.get_array_size()).xy)), _28043) / float3(_28063);
                                float _35504;
                                float3 _35507;
                                _35507 = float3(_34925, _28142);
                                _35504 = 0.0;
                                int _35503 = 0;
                                for (;;)
                                {
                                    bool _28092 = _35503 < int(_28063);
                                    bool _28098;
                                    if (_28092)
                                    {
                                        _28098 = (_35504 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _28098 = _28092;
                                    }
                                    if (_28098)
                                    {
                                        float3 _28102 = _35507 + _28080;
                                        float3 _28149 = float3(_28102.xy, 1.0);
                                        _35507 = _28102;
                                        _35504 = fast::max(_35504, _1054.sample(_1054Smplr, _28149.xy, uint(rint(_28149.z)), level(_5097.y)).w - _28102.z);
                                        _35503++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _35509 = fast::clamp(1.0 - (_35504 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _27477 = _27447 * mix(1.0, _35509, _27517);
                            if (_27477 <= 0.0)
                            {
                                _37063 = _35419;
                                _36908 = _35277;
                                _36907 = _35276;
                                continue;
                            }
                            _35554 = _27477;
                        }
                        else
                        {
                            _35554 = _27447;
                        }
                        float3 _28172 = (_377._m29[_35275]._m1.xyz * _377._m29[_35275]._m1.w) * _377._m13;
                        float3 _28185 = powr(fast::max(mix(float3(dot(_28172, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28172, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _37063 = _35419;
                        _36908 = _35277 + ((_28185 * _35392) * _35554);
                        _36907 = _35276 + (((_28185 * _35554) * _34581.xyz) * powr(fast::max(0.0, dot(fast::normalize(_27401 + _5088), _35206)), _35205.w));
                    }
                    _35284 = _35276;
                    _35279 = _35277;
                    _35278 = _24825;
                }
                else
                {
                    _35284 = float3(0.0);
                    _35279 = float3(0.0);
                    _35278 = float3(0.0);
                }
                float3 _35293;
                float3 _35294;
                float3 _35295;
                if (_24348 > 0.0)
                {
                    float3 _24386 = float3(_24348);
                    bool _28237;
                    if (_5027)
                    {
                        _28237 = (_1078._m7 & 120) == 0;
                    }
                    else
                    {
                        _28237 = _5027;
                    }
                    float3 _28240 = fast::normalize(_4835._m1);
                    float3 _35281;
                    _35281 = float3(0.0);
                    float3 _36909;
                    for (int _35280 = 0; _35280 < _377._m27; _35281 = _36909, _35280++)
                    {
                        float _28253 = dot(_377._m29[_35280]._m0.xyz, _28240);
                        float _35370;
                        if (_28237)
                        {
                            _35370 = fast::max(0.0, _28253);
                        }
                        else
                        {
                            _35370 = abs(_28253);
                        }
                        if (_35370 <= 0.0)
                        {
                            _36909 = _35281;
                            continue;
                        }
                        float _35372;
                        if (_377._m29[_35280]._m5 > 0.0)
                        {
                            _35372 = mix(1.0, _2593.sample(_2593Smplr, (((_4835._m0.xy + (_377._m41.xy * (_377._m41.z - _4835._m0.z))) - _377._m40.xy) * _377._m40.zw), level(0.0)).x, _377._m29[_35280]._m5 * fast::clamp(1.0 - ((_4835._m0.z - _377._m41.z) * _377._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _35372 = 1.0;
                        }
                        float _35385;
                        if (_35372 > 0.0)
                        {
                            float _35375;
                            do
                            {
                                int _28369 = _377._m29[_35280]._m3 - 1;
                                if (_28369 < 0)
                                {
                                    _35375 = 1.0;
                                    break;
                                }
                                float4 _28450 = _377._m29[_35280]._m7[_28369] * float4(_4835._m0 + (_28240 * _377._m29[_35280]._m2[_28369 / 4][spvSMod(_28369, 4)]), 1.0);
                                float _28453 = _28450.x * 0.5;
                                float _28454 = _28453 + 0.5;
                                float _28457 = _28450.y * 0.5;
                                float _28458 = 0.5 - _28457;
                                float _28460 = _28450.z;
                                float _28478 = fast::min(fast::min(_28454, _28458), fast::min(0.5 - _28453, _28457 + 0.5)) - ((float2(1.0) / float2(int3(_2709.get_width(), _2709.get_height(), _2709.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_28478, 0.0) || _28478 < 0.0))
                                {
                                    _35375 = 1.0;
                                    break;
                                }
                                float4 _28405 = float4(_28454, _28458, float(_377._m29[_35280]._m4 + _28369), _28460);
                                float _28407 = _2709.sample_compare(_2709Smplr, _28405.xy, uint(rint(_28405.z)), _28460);
                                float _35374;
                                if (_377._m29[_35280]._m6 > 0.0)
                                {
                                    _35374 = mix(1.0, _28407, fast::clamp(_28478 / _377._m29[_35280]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _35374 = _28407;
                                }
                                _35375 = _35374;
                                break;
                            } while(false);
                            _35385 = _35372 * _35375;
                        }
                        else
                        {
                            _35385 = _35372;
                        }
                        float3 _28500 = (_377._m29[_35280]._m1.xyz * _377._m29[_35280]._m1.w) * _377._m13;
                        _36909 = _35281 + ((powr(fast::max(mix(float3(dot(_28500, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28500, float3(_377._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _35370) * _35385);
                    }
                    _35295 = mix(_35278, _4835._m9, _24386);
                    _35294 = mix(_35279, _4835._m10 + _35281, _24386);
                    _35293 = _35284 * (1.0 - _24348);
                }
                else
                {
                    _35295 = _35278;
                    _35294 = _35279;
                    _35293 = _35284;
                }
                float4 _5486 = out.m_4867;
                float3 _28534 = powr(fast::max((powr(fast::max(_5486.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _35295 + _35294, float3(_1078._m19))) + (_35293 * _1078._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_4867.x = _28534.x;
                out.m_4867.y = _28534.y;
                out.m_4867.z = _28534.z;
            }
            if ((_1078._m14 & 262144) == 262144)
            {
                float4 _5511 = out.m_4867;
                float3 _5513 = _5511.xyz + (_34952.xyz * _1078._m20);
                out.m_4867.x = _5513.x;
                out.m_4867.y = _5513.y;
                out.m_4867.z = _5513.z;
            }
            float4 _5521 = out.m_4867;
            float4 _35368;
            do
            {
                float _28662 = _377._m6.w * _377._m34;
                float3 _28736 = transpose(float3x3(_377._m2[0].xyz, _377._m2[1].xyz, _377._m2[2].xyz)) * _377._m2[3].xyz;
                float3 _28737 = -_28736;
                float _28689 = _28737.z;
                float _28693 = fast::min(_28689, _4835._m0.z);
                float _28697 = fast::max(_28689, _4835._m0.z);
                float _28700 = _28697 - _28693;
                float _35345;
                if (_28700 > 1.0)
                {
                    _35345 = ((fast::min(_28697, _377._m35) - fast::min(_28693, _377._m35)) + (_377._m37 * (exp((-fast::max(fast::max(_28693, _377._m35) - _377._m35, 0.0)) / _377._m37) - exp((-fast::max(fast::max(_28697, _377._m35) - _377._m35, 0.0)) / _377._m37)))) / _28700;
                }
                else
                {
                    _35345 = exp((-fast::max((0.5 * (_28693 + _28697)) - _377._m35, 0.0)) / _377._m37);
                }
                float _28676 = _28662 * smoothstep(_377._m7.x, fast::max(_377._m7.y, _377._m7.x + 1.0), _5092 * mix(_35345, 1.0, _377._m36));
                float _35350;
                do
                {
                    if (_377._m6.w <= 0.0)
                    {
                        _35350 = 0.0;
                        break;
                    }
                    float _35346;
                    do
                    {
                        if (_377._m28.y <= 0.0)
                        {
                            _35346 = 0.0;
                            break;
                        }
                        _35346 = smoothstep(_377._m28.x, fast::max(_377._m28.y, _377._m28.x + 1.0), distance(_28737, _4835._m0));
                        break;
                    } while(false);
                    float _35349;
                    do
                    {
                        if (_377._m7.w <= 0.0)
                        {
                            _35349 = 0.0;
                            break;
                        }
                        float _35348;
                        _35348 = 0.0;
                        for (int _35347 = 0; _35347 < 16; )
                        {
                            float2 _28904 = mix(_28737.xy, _4835._m0.xy, float2((float(_35347) + 0.5) * 0.0625));
                            float2 _28915 = fast::min(_28904 - _377._m8.xy, _377._m8.zw - _28904);
                            _35348 += (1.0 - smoothstep(0.0, _377._m7.w, fast::min(_28915.x, _28915.y)));
                            _35347++;
                            continue;
                        }
                        _35349 = 1.0 - exp(-(((_35348 * 0.375) * distance(_28737.xy, _4835._m0.xy)) / _377._m7.w));
                        break;
                    } while(false);
                    _35350 = _377._m6.w * fast::max(_35346, _35349);
                    break;
                } while(false);
                float _35357;
                if ((_1078._m14 & 16777216) == 16777216)
                {
                    _35357 = 1.0 - smoothstep(_1078._m24, _1078._m25, _5092);
                }
                else
                {
                    _35357 = 1.0;
                }
                if ((_1078._m14 & 67108864) == 67108864)
                {
                    float3 _28576 = mix(_5521.xyz, _377._m6.xyz, float3(_28676));
                    float4 _34823;
                    _34823.x = _28576.x;
                    _34823.y = _28576.y;
                    _34823.z = _28576.z;
                    float3 _28955 = fast::normalize(_4835._m0 + _28736);
                    float4 _28989 = _949.sample(_949Smplr, float3(-_28955.x, _28955.yz));
                    float _29012 = fast::max(dot(_28955, _377._m31.xyz), 0.0);
                    float _29016 = 1.0 - abs(_28955.z);
                    float _35363;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _35363 = 0.0;
                            break;
                        }
                        float3 _29071 = fast::normalize(_28955);
                        float _29073 = _29071.z;
                        float _35362;
                        if (_29073 > 0.0)
                        {
                            _35362 = fast::clamp((fast::max(_377._m35 - _28689, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_28689, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_29073 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35362 = 1.0;
                        }
                        _35363 = (_28662 * (1.0 - smoothstep(0.0, _377._m7.z, _29073))) * mix(_35362, 1.0, _377._m36);
                        break;
                    } while(false);
                    _35368 = float4(mix(_34823.xyz, mix((_28989.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_29012 * _29012) * _29012) * _29012) * _29016) * _29016) + (0.5 * powr(_29012, 64.0)))), _377._m6.xyz, float3(fast::max(_35363, _377._m6.w * _377._m30.w))), float3(_35350)), _5521.w * _35357);
                    break;
                }
                float4 _35369;
                if (_1078._m26 < 0.0)
                {
                    float3 _28613 = mix(_5521.xyz, _377._m6.xyz, float3(_28676));
                    float4 _34845 = _5521;
                    _34845.x = _28613.x;
                    _34845.y = _28613.y;
                    _34845.z = _28613.z;
                    float3 _29156 = fast::normalize(_4835._m0 + _28736);
                    float4 _29190 = _949.sample(_949Smplr, float3(-_29156.x, _29156.yz));
                    float _29213 = fast::max(dot(_29156, _377._m31.xyz), 0.0);
                    float _29217 = 1.0 - abs(_29156.z);
                    float _35359;
                    do
                    {
                        if (_377._m7.z <= 0.0)
                        {
                            _35359 = 0.0;
                            break;
                        }
                        float3 _29272 = fast::normalize(_29156);
                        float _29274 = _29272.z;
                        float _35358;
                        if (_29274 > 0.0)
                        {
                            _35358 = fast::clamp((fast::max(_377._m35 - _28689, 0.0) + (_377._m37 * exp((-fast::max(fast::max(_28689, _377._m35) - _377._m35, 0.0)) / _377._m37))) / (_29274 * _377._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _35358 = 1.0;
                        }
                        _35359 = (_28662 * (1.0 - smoothstep(0.0, _377._m7.z, _29274))) * mix(_35358, 1.0, _377._m36);
                        break;
                    } while(false);
                    float3 _28626 = mix(_34845.xyz, mix((_29190.xyz * _377._m30.xyz) + (_377._m33.xyz * ((((((_29213 * _29213) * _29213) * _29213) * _29217) * _29217) + (0.5 * powr(_29213, 64.0)))), _377._m6.xyz, float3(fast::max(_35359, _377._m6.w * _377._m30.w))), float3(_35350));
                    float4 _34858 = _34845;
                    _34858.x = _28626.x;
                    _34858.y = _28626.y;
                    _34858.z = _28626.z;
                    _35369 = _34858;
                }
                else
                {
                    _35369 = mix(float4(_1078._m26, _1078._m26, _1078._m26, _1078._m27), _5521, float4(((1.0 - _28676) * (1.0 - _35350)) * _35357));
                }
                _35368 = _35369;
                break;
            } while(false);
            out.m_4867 = _35368;
        }
        if (_377._m26 == 1)
        {
            float3 _36267;
            do
            {
                int3 _29401 = clamp(int3(floor(((_4835._m0 - _377._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_377._m5._m3.xyz) - int3(1));
                int _29428 = (((((_29401.z * int(_377._m5._m3.y)) + _29401.y) * int(_377._m5._m3.x)) + _29401.x) * 2) + 1;
                if (_1430._m0[_29428] < 3)
                {
                    _36267 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1430._m0[_29428] < 6)
                    {
                        _36267 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1430._m0[_29428] < 9)
                        {
                            _36267 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _36267 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_4867.x = _36267.x;
            out.m_4867.y = _36267.y;
            out.m_4867.z = _36267.z;
        }
        break;
    } while(false);
    return out;
}


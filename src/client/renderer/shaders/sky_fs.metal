#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _55
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _61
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

struct _63
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _55 _m5;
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
    _61 _m29[2];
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

struct _234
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

struct main0_out
{
    float4 m_646 [[color(0)]];
};

struct main0_in
{
    float3 m_660 [[user(locn0)]];
    float4 m_815 [[user(locn1)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _63& _65 [[buffer(0)]], constant _234& _236 [[buffer(1)]], texturecube<float> _657 [[texture(9)]], texture2d<float> _249 [[texture(10)]], texture2d<float> _253 [[texture(11)]], sampler _657Smplr [[sampler(9)]], sampler _249Smplr [[sampler(10)]], sampler _253Smplr [[sampler(11)]])
{
    main0_out out = {};
    do
    {
        if (_65._m25 != 0)
        {
            out.m_646 = float4(1.0);
            break;
        }
        if (_236._m13 == 0)
        {
            float3 _662 = fast::normalize(in.m_660);
            out.m_646 = _657.sample(_657Smplr, _662);
            float3 _668 = _662 * float3(-1.0, 1.0, 1.0);
            float4 _670 = out.m_646;
            float _919 = dot(_668, _65._m31.xyz);
            float _920 = fast::max(_919, 0.0);
            float _922 = _668.z;
            float _924 = 1.0 - abs(_922);
            float3 _951 = (_670.xyz * _65._m30.xyz) + (_65._m33.xyz * ((((((_920 * _920) * _920) * _920) * _924) * _924) + (0.5 * powr(_920, 64.0))));
            out.m_646.x = _951.x;
            out.m_646.y = _951.y;
            out.m_646.z = _951.z;
            float _687 = fwidth(_922);
            float _692 = fast::clamp((_922 / fast::max(_687, 9.9999999747524270787835121154785e-07)) + 0.5, 0.0, 1.0);
            float _703 = (1.0 - _65._m31.w) * 0.1500000059604644775390625;
            float4 _729 = out.m_646;
            float3 _731 = _729.xyz + ((_65._m32.xyz * (smoothstep(_65._m31.w - _703, _65._m31.w + _703, _919) + (0.0199999995529651641845703125 * powr(_920, 4096.0)))) * _692);
            out.m_646.x = _731.x;
            out.m_646.y = _731.y;
            out.m_646.z = _731.z;
            if (((_65._m39.x + _65._m39.y) + _65._m39.z) > 0.0)
            {
                float _975;
                float _977;
                float3 _1540;
                do
                {
                    _975 = dot(_668, _65._m38.xyz);
                    _977 = _65._m38.w;
                    float _983 = sqrt(fast::max(1.0 - (_977 * _977), 9.9999999392252902907785028219223e-09));
                    if (_975 < (_977 - ((_983 * _983) * 0.20000000298023223876953125)))
                    {
                        _1540 = float3(0.0);
                        break;
                    }
                    float3 _1005 = (_668 - (_65._m38.xyz * _975)) / float3(_983);
                    float _1007 = length(_1005);
                    float3 _1035 = float3(0.0, 0.0, 1.0) - (_65._m38.xyz * _65._m38.z);
                    float3 _1539;
                    if (length(_1035) > 9.9999997473787516355514526367188e-05)
                    {
                        _1539 = fast::normalize(_1035);
                    }
                    else
                    {
                        _1539 = float3(1.0, 0.0, 0.0);
                    }
                    float2 _1056 = float2(dot(_1005, cross(_65._m38.xyz, _1539)), dot(_1005, _1539));
                    _1540 = ((_65._m39.xyz * (1.0 - (0.300000011920928955078125 * fast::min(((3.0 - ((smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(_1056, float2(-0.25, 0.300000011920928955078125))) + smoothstep(0.119999997317790985107421875, 0.319999992847442626953125, distance(_1056, float2(0.0500000007450580596923828125, 0.1500000059604644775390625)))) + smoothstep(0.07999999821186065673828125, 0.25, distance(_1056, float2(-0.3499999940395355224609375, -0.1500000059604644775390625))))) + (0.699999988079071044921875 * (1.0 - smoothstep(0.0599999986588954925537109375, 0.20000000298023223876953125, distance(_1056, float2(0.300000011920928955078125, 0.3499999940395355224609375)))))) + (0.5 * (1.0 - smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(_1056, float2(0.100000001490116119384765625, -0.3499999940395355224609375))))), 1.0)))) * (1.0 - smoothstep(0.89999997615814208984375, 1.0499999523162841796875, _1007))) * (smoothstep(-0.039999999105930328369140625, 0.039999999105930328369140625, dot(_1005 - (_65._m38.xyz * sqrt(fast::max(1.0 - (_1007 * _1007), 0.0))), _65._m31.xyz)) + 0.02500000037252902984619140625);
                    break;
                } while(false);
                float4 _754 = out.m_646;
                float3 _756 = _754.xyz + (_1540 * _692);
                out.m_646.x = _756.x;
                out.m_646.y = _756.y;
                out.m_646.z = _756.z;
                if (_65._m39.w > 0.0)
                {
                    float3 _1541;
                    do
                    {
                        float _1119 = acos(fast::clamp(_975, -1.0, 1.0)) - acos(_977);
                        if (_1119 <= 0.0)
                        {
                            _1541 = float3(0.0);
                            break;
                        }
                        _1541 = (_65._m39.xyz * _65._m39.w) * ((0.5 * exp(_1119 * (-62.499996185302734375))) + (0.1500000059604644775390625 * exp(_1119 * (-10.0))));
                        break;
                    } while(false);
                    float4 _777 = out.m_646;
                    float3 _779 = _777.xyz + (_1541 * _692);
                    out.m_646.x = _779.x;
                    out.m_646.y = _779.y;
                    out.m_646.z = _779.z;
                }
            }
            float4 _786 = out.m_646;
            float _1543;
            do
            {
                if (_65._m7.z <= 0.0)
                {
                    _1543 = 0.0;
                    break;
                }
                float _1175 = _662.z;
                float _1542;
                if (_1175 > 0.0)
                {
                    float3 _1239 = -(transpose(float3x3(_65._m2[0].xyz, _65._m2[1].xyz, _65._m2[2].xyz)) * _65._m2[3].xyz);
                    float _1179 = _1239.z;
                    _1542 = fast::clamp((fast::max(_65._m35 - _1179, 0.0) + (_65._m37 * exp((-fast::max(fast::max(_1179, _65._m35) - _65._m35, 0.0)) / _65._m37))) / (_1175 * _65._m7.y), 0.0, 1.0);
                }
                else
                {
                    _1542 = 1.0;
                }
                _1543 = ((_65._m6.w * _65._m34) * (1.0 - smoothstep(0.0, _65._m7.z, _1175))) * mix(_1542, 1.0, _65._m36);
                break;
            } while(false);
            float3 _795 = mix(_786.xyz, _65._m6.xyz, float3(fast::max(_1543, _65._m6.w * _65._m30.w)));
            out.m_646.x = _795.x;
            out.m_646.y = _795.y;
            out.m_646.z = _795.z;
        }
        else
        {
            float3 _805 = fast::normalize(in.m_660);
            float _1258 = _805.z;
            float _1265 = precise::atan2(_805.y, _805.x);
            float2 _1275 = (float2(cos(_1265), sin(_1265)) * (acos(fast::clamp(_1258, -1.0, 1.0)) * 0.3183098733425140380859375)) * 0.5;
            float2 _1528;
            if ((_236._m13 & 128) == 128)
            {
                float _1300 = ((float(_65._m11) * 0.001000000047497451305389404296875) * _236._m16) * 6.283185482025146484375;
                float _1302 = cos(_1300);
                float _1304 = sin(_1300);
                _1528 = (float2x2(float2(_1302, -_1304), float2(_1304, _1302)) * _1275) + float2(0.5);
            }
            else
            {
                _1528 = float2(0.5) + _1275;
            }
            float2 _1529;
            if ((_236._m13 & 8) == 8)
            {
                float2 _1521 = _1528;
                _1521.x = _1528.x + ((_236._m3.x * float(_65._m11)) * 0.001000000047497451305389404296875);
                _1529 = _1521;
            }
            else
            {
                _1529 = _1528;
            }
            float2 _1530;
            if ((_236._m13 & 16) == 16)
            {
                float2 _1524 = _1529;
                _1524.y = _1529.y + ((_236._m3.y * float(_65._m11)) * 0.001000000047497451305389404296875);
                _1530 = _1524;
            }
            else
            {
                _1530 = _1529;
            }
            float2 _1535;
            if ((_236._m13 & 96) != 0)
            {
                float _1531;
                if ((_236._m13 & 32) == 32)
                {
                    _1531 = _236._m4.x;
                }
                else
                {
                    _1531 = 1.0;
                }
                float _1532;
                if ((_236._m13 & 64) == 64)
                {
                    _1532 = _236._m4.y;
                }
                else
                {
                    _1532 = 1.0;
                }
                _1535 = ((_1530 - float2(0.5)) / float2(_1531, _1532)) + float2(0.5);
            }
            else
            {
                _1535 = _1530;
            }
            float4 _1536;
            do
            {
                if ((_236._m13 & 2048) == 2048)
                {
                    _1536 = mix(_249.sample(_249Smplr, _1535), _253.sample(_253Smplr, _1535), float4(_236._m20));
                    break;
                }
                _1536 = _249.sample(_249Smplr, _1535);
                break;
            } while(false);
            out.m_646 = _1536 * in.m_815;
            float _1538;
            do
            {
                if (_65._m7.z <= 0.0)
                {
                    _1538 = 0.0;
                    break;
                }
                float _1537;
                if (_1258 > 0.0)
                {
                    float3 _1497 = -(transpose(float3x3(_65._m2[0].xyz, _65._m2[1].xyz, _65._m2[2].xyz)) * _65._m2[3].xyz);
                    float _1437 = _1497.z;
                    _1537 = fast::clamp((fast::max(_65._m35 - _1437, 0.0) + (_65._m37 * exp((-fast::max(fast::max(_1437, _65._m35) - _65._m35, 0.0)) / _65._m37))) / (_1258 * _65._m7.y), 0.0, 1.0);
                }
                else
                {
                    _1537 = 1.0;
                }
                _1538 = ((_65._m6.w * _65._m34) * (1.0 - smoothstep(0.0, _65._m7.z, _1258))) * mix(_1537, 1.0, _65._m36);
                break;
            } while(false);
            if (_236._m25 < 0.0)
            {
                float4 _827 = out.m_646;
                float3 _834 = mix(_827.xyz, _65._m6.xyz, float3(_1538));
                out.m_646.x = _834.x;
                out.m_646.y = _834.y;
                out.m_646.z = _834.z;
            }
            else
            {
                out.m_646 = mix(float4(_236._m25, _236._m25, _236._m25, _236._m26), out.m_646, float4(1.0 - _1538));
            }
        }
        break;
    } while(false);
    return out;
}


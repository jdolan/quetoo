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
    float4x4 _m42;
    float4 _m43;
};

struct _233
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

fragment main0_out main0(main0_in in [[stage_in]], constant _63& _65 [[buffer(0)]], constant _233& _235 [[buffer(1)]], texturecube<float> _657 [[texture(9)]], texture2d<float> _248 [[texture(10)]], texture2d<float> _252 [[texture(11)]], sampler _657Smplr [[sampler(9)]], sampler _248Smplr [[sampler(10)]], sampler _252Smplr [[sampler(11)]])
{
    main0_out out = {};
    do
    {
        if (_65._m25 != 0)
        {
            out.m_646 = float4(1.0);
            break;
        }
        if (_235._m14 == 0)
        {
            float3 _662 = fast::normalize(in.m_660);
            out.m_646 = _657.sample(_657Smplr, _662);
            float3 _668 = _662 * float3(-1.0, 1.0, 1.0);
            float4 _670 = out.m_646;
            float _920 = dot(_668, _65._m31.xyz);
            float _921 = fast::max(_920, 0.0);
            float _923 = _668.z;
            float _925 = 1.0 - abs(_923);
            float3 _952 = (_670.xyz * _65._m30.xyz) + (_65._m33.xyz * ((((((_921 * _921) * _921) * _921) * _925) * _925) + (0.5 * powr(_921, 64.0))));
            out.m_646.x = _952.x;
            out.m_646.y = _952.y;
            out.m_646.z = _952.z;
            float _687 = fwidth(_923);
            float _692 = fast::clamp((_923 / fast::max(_687, 9.9999999747524270787835121154785e-07)) + 0.5, 0.0, 1.0);
            float _703 = (1.0 - _65._m31.w) * 0.1500000059604644775390625;
            float4 _729 = out.m_646;
            float3 _731 = _729.xyz + ((_65._m32.xyz * (smoothstep(_65._m31.w - _703, _65._m31.w + _703, _920) + (0.0199999995529651641845703125 * powr(_921, 4096.0)))) * _692);
            out.m_646.x = _731.x;
            out.m_646.y = _731.y;
            out.m_646.z = _731.z;
            if (((_65._m39.x + _65._m39.y) + _65._m39.z) > 0.0)
            {
                float _976;
                float _978;
                float3 _1541;
                do
                {
                    _976 = dot(_668, _65._m38.xyz);
                    _978 = _65._m38.w;
                    float _984 = sqrt(fast::max(1.0 - (_978 * _978), 9.9999999392252902907785028219223e-09));
                    if (_976 < (_978 - ((_984 * _984) * 0.20000000298023223876953125)))
                    {
                        _1541 = float3(0.0);
                        break;
                    }
                    float3 _1006 = (_668 - (_65._m38.xyz * _976)) / float3(_984);
                    float _1008 = length(_1006);
                    float3 _1036 = float3(0.0, 0.0, 1.0) - (_65._m38.xyz * _65._m38.z);
                    float3 _1540;
                    if (length(_1036) > 9.9999997473787516355514526367188e-05)
                    {
                        _1540 = fast::normalize(_1036);
                    }
                    else
                    {
                        _1540 = float3(1.0, 0.0, 0.0);
                    }
                    float2 _1057 = float2(dot(_1006, cross(_65._m38.xyz, _1540)), dot(_1006, _1540));
                    _1541 = ((_65._m39.xyz * (1.0 - (0.300000011920928955078125 * fast::min(((3.0 - ((smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(_1057, float2(-0.25, 0.300000011920928955078125))) + smoothstep(0.119999997317790985107421875, 0.319999992847442626953125, distance(_1057, float2(0.0500000007450580596923828125, 0.1500000059604644775390625)))) + smoothstep(0.07999999821186065673828125, 0.25, distance(_1057, float2(-0.3499999940395355224609375, -0.1500000059604644775390625))))) + (0.699999988079071044921875 * (1.0 - smoothstep(0.0599999986588954925537109375, 0.20000000298023223876953125, distance(_1057, float2(0.300000011920928955078125, 0.3499999940395355224609375)))))) + (0.5 * (1.0 - smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(_1057, float2(0.100000001490116119384765625, -0.3499999940395355224609375))))), 1.0)))) * (1.0 - smoothstep(0.89999997615814208984375, 1.0499999523162841796875, _1008))) * (smoothstep(-0.039999999105930328369140625, 0.039999999105930328369140625, dot(_1006 - (_65._m38.xyz * sqrt(fast::max(1.0 - (_1008 * _1008), 0.0))), _65._m31.xyz)) + 0.02500000037252902984619140625);
                    break;
                } while(false);
                float4 _754 = out.m_646;
                float3 _756 = _754.xyz + (_1541 * _692);
                out.m_646.x = _756.x;
                out.m_646.y = _756.y;
                out.m_646.z = _756.z;
                if (_65._m39.w > 0.0)
                {
                    float3 _1542;
                    do
                    {
                        float _1120 = acos(fast::clamp(_976, -1.0, 1.0)) - acos(_978);
                        if (_1120 <= 0.0)
                        {
                            _1542 = float3(0.0);
                            break;
                        }
                        _1542 = (_65._m39.xyz * _65._m39.w) * ((0.5 * exp(_1120 * (-62.499996185302734375))) + (0.1500000059604644775390625 * exp(_1120 * (-10.0))));
                        break;
                    } while(false);
                    float4 _777 = out.m_646;
                    float3 _779 = _777.xyz + (_1542 * _692);
                    out.m_646.x = _779.x;
                    out.m_646.y = _779.y;
                    out.m_646.z = _779.z;
                }
            }
            float4 _786 = out.m_646;
            float _1544;
            do
            {
                if (_65._m7.z <= 0.0)
                {
                    _1544 = 0.0;
                    break;
                }
                float _1176 = _662.z;
                float _1543;
                if (_1176 > 0.0)
                {
                    float3 _1240 = -(transpose(float3x3(_65._m2[0].xyz, _65._m2[1].xyz, _65._m2[2].xyz)) * _65._m2[3].xyz);
                    float _1180 = _1240.z;
                    _1543 = fast::clamp((fast::max(_65._m35 - _1180, 0.0) + (_65._m37 * exp((-fast::max(fast::max(_1180, _65._m35) - _65._m35, 0.0)) / _65._m37))) / (_1176 * _65._m7.y), 0.0, 1.0);
                }
                else
                {
                    _1543 = 1.0;
                }
                _1544 = ((_65._m6.w * _65._m34) * (1.0 - smoothstep(0.0, _65._m7.z, _1176))) * mix(_1543, 1.0, _65._m36);
                break;
            } while(false);
            float3 _795 = mix(_786.xyz, _65._m6.xyz, float3(fast::max(_1544, _65._m6.w * _65._m30.w)));
            out.m_646.x = _795.x;
            out.m_646.y = _795.y;
            out.m_646.z = _795.z;
        }
        else
        {
            float3 _805 = fast::normalize(in.m_660);
            float _1259 = _805.z;
            float _1266 = precise::atan2(_805.y, _805.x);
            float2 _1276 = (float2(cos(_1266), sin(_1266)) * (acos(fast::clamp(_1259, -1.0, 1.0)) * 0.3183098733425140380859375)) * 0.5;
            float2 _1529;
            if ((_235._m14 & 128) == 128)
            {
                float _1301 = ((float(_65._m11) * 0.001000000047497451305389404296875) * _235._m17) * 6.283185482025146484375;
                float _1303 = cos(_1301);
                float _1305 = sin(_1301);
                _1529 = (float2x2(float2(_1303, -_1305), float2(_1305, _1303)) * _1276) + float2(0.5);
            }
            else
            {
                _1529 = float2(0.5) + _1276;
            }
            float2 _1530;
            if ((_235._m14 & 8) == 8)
            {
                float2 _1522 = _1529;
                _1522.x = _1529.x + ((_235._m3.x * float(_65._m11)) * 0.001000000047497451305389404296875);
                _1530 = _1522;
            }
            else
            {
                _1530 = _1529;
            }
            float2 _1531;
            if ((_235._m14 & 16) == 16)
            {
                float2 _1525 = _1530;
                _1525.y = _1530.y + ((_235._m3.y * float(_65._m11)) * 0.001000000047497451305389404296875);
                _1531 = _1525;
            }
            else
            {
                _1531 = _1530;
            }
            float2 _1536;
            if ((_235._m14 & 96) != 0)
            {
                float _1532;
                if ((_235._m14 & 32) == 32)
                {
                    _1532 = _235._m4.x;
                }
                else
                {
                    _1532 = 1.0;
                }
                float _1533;
                if ((_235._m14 & 64) == 64)
                {
                    _1533 = _235._m4.y;
                }
                else
                {
                    _1533 = 1.0;
                }
                _1536 = ((_1531 - float2(0.5)) / float2(_1532, _1533)) + float2(0.5);
            }
            else
            {
                _1536 = _1531;
            }
            float4 _1537;
            do
            {
                if ((_235._m14 & 2048) == 2048)
                {
                    _1537 = mix(_248.sample(_248Smplr, _1536), _252.sample(_252Smplr, _1536), float4(_235._m21));
                    break;
                }
                _1537 = _248.sample(_248Smplr, _1536);
                break;
            } while(false);
            out.m_646 = _1537 * in.m_815;
            float _1539;
            do
            {
                if (_65._m7.z <= 0.0)
                {
                    _1539 = 0.0;
                    break;
                }
                float _1538;
                if (_1259 > 0.0)
                {
                    float3 _1498 = -(transpose(float3x3(_65._m2[0].xyz, _65._m2[1].xyz, _65._m2[2].xyz)) * _65._m2[3].xyz);
                    float _1438 = _1498.z;
                    _1538 = fast::clamp((fast::max(_65._m35 - _1438, 0.0) + (_65._m37 * exp((-fast::max(fast::max(_1438, _65._m35) - _65._m35, 0.0)) / _65._m37))) / (_1259 * _65._m7.y), 0.0, 1.0);
                }
                else
                {
                    _1538 = 1.0;
                }
                _1539 = ((_65._m6.w * _65._m34) * (1.0 - smoothstep(0.0, _65._m7.z, _1259))) * mix(_1538, 1.0, _65._m36);
                break;
            } while(false);
            if (_235._m26 < 0.0)
            {
                float4 _828 = out.m_646;
                float3 _835 = mix(_828.xyz, _65._m6.xyz, float3(_1539));
                out.m_646.x = _835.x;
                out.m_646.y = _835.y;
                out.m_646.z = _835.z;
            }
            else
            {
                out.m_646 = mix(float4(_235._m26, _235._m26, _235._m26, _235._m27), out.m_646, float4(1.0 - _1539));
            }
        }
        break;
    } while(false);
    return out;
}


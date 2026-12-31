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

struct main0_out
{
    float4 m_647 [[color(0)]];
};

struct main0_in
{
    float3 m_661 [[user(locn0)]];
    float4 m_816 [[user(locn1)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _63& _65 [[buffer(0)]], constant _234& _236 [[buffer(1)]], texturecube<float> _658 [[texture(9)]], texture2d<float> _249 [[texture(10)]], texture2d<float> _253 [[texture(11)]], sampler _658Smplr [[sampler(9)]], sampler _249Smplr [[sampler(10)]], sampler _253Smplr [[sampler(11)]])
{
    main0_out out = {};
    do
    {
        if (_65._m25 != 0)
        {
            out.m_647 = float4(1.0);
            break;
        }
        if (_236._m14 == 0)
        {
            float3 _663 = fast::normalize(in.m_661);
            out.m_647 = _658.sample(_658Smplr, _663);
            float3 _669 = _663 * float3(-1.0, 1.0, 1.0);
            float4 _671 = out.m_647;
            float _921 = dot(_669, _65._m31.xyz);
            float _922 = fast::max(_921, 0.0);
            float _924 = _669.z;
            float _926 = 1.0 - abs(_924);
            float3 _953 = (_671.xyz * _65._m30.xyz) + (_65._m33.xyz * ((((((_922 * _922) * _922) * _922) * _926) * _926) + (0.5 * powr(_922, 64.0))));
            out.m_647.x = _953.x;
            out.m_647.y = _953.y;
            out.m_647.z = _953.z;
            float _688 = fwidth(_924);
            float _693 = fast::clamp((_924 / fast::max(_688, 9.9999999747524270787835121154785e-07)) + 0.5, 0.0, 1.0);
            float _704 = (1.0 - _65._m31.w) * 0.1500000059604644775390625;
            float4 _730 = out.m_647;
            float3 _732 = _730.xyz + ((_65._m32.xyz * (smoothstep(_65._m31.w - _704, _65._m31.w + _704, _921) + (0.0199999995529651641845703125 * powr(_922, 4096.0)))) * _693);
            out.m_647.x = _732.x;
            out.m_647.y = _732.y;
            out.m_647.z = _732.z;
            if (((_65._m39.x + _65._m39.y) + _65._m39.z) > 0.0)
            {
                float _977;
                float _979;
                float3 _1542;
                do
                {
                    _977 = dot(_669, _65._m38.xyz);
                    _979 = _65._m38.w;
                    float _985 = sqrt(fast::max(1.0 - (_979 * _979), 9.9999999392252902907785028219223e-09));
                    if (_977 < (_979 - ((_985 * _985) * 0.20000000298023223876953125)))
                    {
                        _1542 = float3(0.0);
                        break;
                    }
                    float3 _1007 = (_669 - (_65._m38.xyz * _977)) / float3(_985);
                    float _1009 = length(_1007);
                    float3 _1037 = float3(0.0, 0.0, 1.0) - (_65._m38.xyz * _65._m38.z);
                    float3 _1541;
                    if (length(_1037) > 9.9999997473787516355514526367188e-05)
                    {
                        _1541 = fast::normalize(_1037);
                    }
                    else
                    {
                        _1541 = float3(1.0, 0.0, 0.0);
                    }
                    float2 _1058 = float2(dot(_1007, cross(_65._m38.xyz, _1541)), dot(_1007, _1541));
                    _1542 = ((_65._m39.xyz * (1.0 - (0.300000011920928955078125 * fast::min(((3.0 - ((smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(_1058, float2(-0.25, 0.300000011920928955078125))) + smoothstep(0.119999997317790985107421875, 0.319999992847442626953125, distance(_1058, float2(0.0500000007450580596923828125, 0.1500000059604644775390625)))) + smoothstep(0.07999999821186065673828125, 0.25, distance(_1058, float2(-0.3499999940395355224609375, -0.1500000059604644775390625))))) + (0.699999988079071044921875 * (1.0 - smoothstep(0.0599999986588954925537109375, 0.20000000298023223876953125, distance(_1058, float2(0.300000011920928955078125, 0.3499999940395355224609375)))))) + (0.5 * (1.0 - smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(_1058, float2(0.100000001490116119384765625, -0.3499999940395355224609375))))), 1.0)))) * (1.0 - smoothstep(0.89999997615814208984375, 1.0499999523162841796875, _1009))) * (smoothstep(-0.039999999105930328369140625, 0.039999999105930328369140625, dot(_1007 - (_65._m38.xyz * sqrt(fast::max(1.0 - (_1009 * _1009), 0.0))), _65._m31.xyz)) + 0.02500000037252902984619140625);
                    break;
                } while(false);
                float4 _755 = out.m_647;
                float3 _757 = _755.xyz + (_1542 * _693);
                out.m_647.x = _757.x;
                out.m_647.y = _757.y;
                out.m_647.z = _757.z;
                if (_65._m39.w > 0.0)
                {
                    float3 _1543;
                    do
                    {
                        float _1121 = acos(fast::clamp(_977, -1.0, 1.0)) - acos(_979);
                        if (_1121 <= 0.0)
                        {
                            _1543 = float3(0.0);
                            break;
                        }
                        _1543 = (_65._m39.xyz * _65._m39.w) * ((0.5 * exp(_1121 * (-62.499996185302734375))) + (0.1500000059604644775390625 * exp(_1121 * (-10.0))));
                        break;
                    } while(false);
                    float4 _778 = out.m_647;
                    float3 _780 = _778.xyz + (_1543 * _693);
                    out.m_647.x = _780.x;
                    out.m_647.y = _780.y;
                    out.m_647.z = _780.z;
                }
            }
            float4 _787 = out.m_647;
            float _1545;
            do
            {
                if (_65._m7.z <= 0.0)
                {
                    _1545 = 0.0;
                    break;
                }
                float _1177 = _663.z;
                float _1544;
                if (_1177 > 0.0)
                {
                    float3 _1241 = -(transpose(float3x3(_65._m2[0].xyz, _65._m2[1].xyz, _65._m2[2].xyz)) * _65._m2[3].xyz);
                    float _1181 = _1241.z;
                    _1544 = fast::clamp((fast::max(_65._m35 - _1181, 0.0) + (_65._m37 * exp((-fast::max(fast::max(_1181, _65._m35) - _65._m35, 0.0)) / _65._m37))) / (_1177 * _65._m7.y), 0.0, 1.0);
                }
                else
                {
                    _1544 = 1.0;
                }
                _1545 = ((_65._m6.w * _65._m34) * (1.0 - smoothstep(0.0, _65._m7.z, _1177))) * mix(_1544, 1.0, _65._m36);
                break;
            } while(false);
            float3 _796 = mix(_787.xyz, _65._m6.xyz, float3(fast::max(_1545, _65._m6.w * _65._m30.w)));
            out.m_647.x = _796.x;
            out.m_647.y = _796.y;
            out.m_647.z = _796.z;
        }
        else
        {
            float3 _806 = fast::normalize(in.m_661);
            float _1260 = _806.z;
            float _1267 = precise::atan2(_806.y, _806.x);
            float2 _1277 = (float2(cos(_1267), sin(_1267)) * (acos(fast::clamp(_1260, -1.0, 1.0)) * 0.3183098733425140380859375)) * 0.5;
            float2 _1530;
            if ((_236._m14 & 128) == 128)
            {
                float _1302 = ((float(_65._m11) * 0.001000000047497451305389404296875) * _236._m17) * 6.283185482025146484375;
                float _1304 = cos(_1302);
                float _1306 = sin(_1302);
                _1530 = (float2x2(float2(_1304, -_1306), float2(_1306, _1304)) * _1277) + float2(0.5);
            }
            else
            {
                _1530 = float2(0.5) + _1277;
            }
            float2 _1531;
            if ((_236._m14 & 8) == 8)
            {
                float2 _1523 = _1530;
                _1523.x = _1530.x + ((_236._m3.x * float(_65._m11)) * 0.001000000047497451305389404296875);
                _1531 = _1523;
            }
            else
            {
                _1531 = _1530;
            }
            float2 _1532;
            if ((_236._m14 & 16) == 16)
            {
                float2 _1526 = _1531;
                _1526.y = _1531.y + ((_236._m3.y * float(_65._m11)) * 0.001000000047497451305389404296875);
                _1532 = _1526;
            }
            else
            {
                _1532 = _1531;
            }
            float2 _1537;
            if ((_236._m14 & 96) != 0)
            {
                float _1533;
                if ((_236._m14 & 32) == 32)
                {
                    _1533 = _236._m4.x;
                }
                else
                {
                    _1533 = 1.0;
                }
                float _1534;
                if ((_236._m14 & 64) == 64)
                {
                    _1534 = _236._m4.y;
                }
                else
                {
                    _1534 = 1.0;
                }
                _1537 = ((_1532 - float2(0.5)) / float2(_1533, _1534)) + float2(0.5);
            }
            else
            {
                _1537 = _1532;
            }
            float4 _1538;
            do
            {
                if ((_236._m14 & 2048) == 2048)
                {
                    _1538 = mix(_249.sample(_249Smplr, _1537), _253.sample(_253Smplr, _1537), float4(_236._m21));
                    break;
                }
                _1538 = _249.sample(_249Smplr, _1537);
                break;
            } while(false);
            out.m_647 = _1538 * in.m_816;
            float _1540;
            do
            {
                if (_65._m7.z <= 0.0)
                {
                    _1540 = 0.0;
                    break;
                }
                float _1539;
                if (_1260 > 0.0)
                {
                    float3 _1499 = -(transpose(float3x3(_65._m2[0].xyz, _65._m2[1].xyz, _65._m2[2].xyz)) * _65._m2[3].xyz);
                    float _1439 = _1499.z;
                    _1539 = fast::clamp((fast::max(_65._m35 - _1439, 0.0) + (_65._m37 * exp((-fast::max(fast::max(_1439, _65._m35) - _65._m35, 0.0)) / _65._m37))) / (_1260 * _65._m7.y), 0.0, 1.0);
                }
                else
                {
                    _1539 = 1.0;
                }
                _1540 = ((_65._m6.w * _65._m34) * (1.0 - smoothstep(0.0, _65._m7.z, _1260))) * mix(_1539, 1.0, _65._m36);
                break;
            } while(false);
            if (_236._m26 < 0.0)
            {
                float4 _829 = out.m_647;
                float3 _836 = mix(_829.xyz, _65._m6.xyz, float3(_1540));
                out.m_647.x = _836.x;
                out.m_647.y = _836.y;
                out.m_647.z = _836.z;
            }
            else
            {
                out.m_647 = mix(float4(_236._m26, _236._m26, _236._m26, _236._m27), out.m_647, float4(1.0 - _1540));
            }
        }
        break;
    } while(false);
    return out;
}


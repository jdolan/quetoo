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

struct _64
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
};

struct _617
{
    float2 _m0;
};

constant spvUnsafeArray<int, 16> _202 = spvUnsafeArray<int, 16>({ 0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5 });

struct main0_out
{
    float4 m_616 [[color(0)]];
};

struct main0_in
{
    float2 m_619_m0 [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _64& _66 [[buffer(0)]], texture2d<float> _131 [[texture(0)]], sampler _131Smplr [[sampler(0)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _617 _619 = {};
    _619._m0 = in.m_619_m0;
    int _610 = int(_66._m0.x + 0.5);
    if (_610 == 0)
    {
        float2 _2236;
        do
        {
            int2 _962 = int2(_131.get_width(), _131.get_height());
            float _2211;
            if (_131.read(uint2(clamp(int2(_619._m0 * float2(_962)), int2(0), _962 - int2(1))), 0).x >= 0.89999997615814208984375)
            {
                _2211 = _66._m0.z * 0.125;
            }
            else
            {
                _2211 = _66._m0.z;
            }
            int2 _988 = int2(_131.get_width(), _131.get_height());
            float4 _1000 = _131.read(uint2(clamp(int2(_619._m0 * float2(_988)), int2(0), _988 - int2(1))), 0);
            float _1001 = _1000.x;
            float _1013 = _66._m1.z * _66._m1.w;
            float _2212;
            if (_1001 >= 0.89999997615814208984375)
            {
                _2212 = (_1001 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2212 = _1001;
            }
            float _1018 = _66._m1.w - _66._m1.z;
            float _1022 = _1013 / ((_2212 * _1018) + _66._m1.z);
            if (_1022 >= _66._m0.w)
            {
                _2236 = float2(1.0, fast::min(_1022, 60000.0));
                break;
            }
            float2 _1045 = float2(int2(_131.get_width(), _131.get_height()));
            float2 _1053 = (floor(_619._m0 * _1045) + float2(0.5)) / _1045;
            int2 _1069 = int2(_131.get_width(), _131.get_height());
            float4 _1081 = _131.read(uint2(clamp(int2(_619._m0 * float2(_1069)), int2(0), _1069 - int2(1))), 0);
            float _1082 = _1081.x;
            float _2213;
            if (_1082 >= 0.89999997615814208984375)
            {
                _2213 = (_1082 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2213 = _1082;
            }
            float _1103 = _1013 / ((_2213 * _1018) + _66._m1.z);
            float3 _1144 = float3((((_1053.x * 2.0) - 1.0) * _1103) / _66._m1.x, ((1.0 - (_1053.y * 2.0)) * _1103) / _66._m1.y, _1103);
            float2 _743 = float2(_66._m2.z, 0.0);
            float2 _744 = _619._m0 - _743;
            int2 _1157 = int2(_131.get_width(), _131.get_height());
            float4 _1169 = _131.read(uint2(clamp(int2(_744 * float2(_1157)), int2(0), _1157 - int2(1))), 0);
            float _1170 = _1169.x;
            float _2214;
            if (_1170 >= 0.89999997615814208984375)
            {
                _2214 = (_1170 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2214 = _1170;
            }
            float2 _750 = _619._m0 + _743;
            int2 _1217 = int2(_131.get_width(), _131.get_height());
            float4 _1229 = _131.read(uint2(clamp(int2(_750 * float2(_1217)), int2(0), _1217 - int2(1))), 0);
            float _1230 = _1229.x;
            float _2215;
            if (_1230 >= 0.89999997615814208984375)
            {
                _2215 = (_1230 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2215 = _1230;
            }
            float2 _755 = float2(0.0, _66._m2.w);
            float2 _756 = _619._m0 - _755;
            int2 _1277 = int2(_131.get_width(), _131.get_height());
            float4 _1289 = _131.read(uint2(clamp(int2(_756 * float2(_1277)), int2(0), _1277 - int2(1))), 0);
            float _1290 = _1289.x;
            float _2216;
            if (_1290 >= 0.89999997615814208984375)
            {
                _2216 = (_1290 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2216 = _1290;
            }
            float2 _762 = _619._m0 + _755;
            int2 _1337 = int2(_131.get_width(), _131.get_height());
            float4 _1349 = _131.read(uint2(clamp(int2(_762 * float2(_1337)), int2(0), _1337 - int2(1))), 0);
            float _1350 = _1349.x;
            float _2217;
            if (_1350 >= 0.89999997615814208984375)
            {
                _2217 = (_1350 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2217 = _1350;
            }
            float3 _2220;
            if (abs((_1013 / ((_2214 * _1018) + _66._m1.z)) - _1022) < abs((_1013 / ((_2215 * _1018) + _66._m1.z)) - _1022))
            {
                float2 _1394 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1402 = (floor(_744 * _1394) + float2(0.5)) / _1394;
                int2 _1418 = int2(_131.get_width(), _131.get_height());
                float4 _1430 = _131.read(uint2(clamp(int2(_744 * float2(_1418)), int2(0), _1418 - int2(1))), 0);
                float _1431 = _1430.x;
                float _2219;
                if (_1431 >= 0.89999997615814208984375)
                {
                    _2219 = (_1431 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2219 = _1431;
                }
                float _1452 = _1013 / ((_2219 * _1018) + _66._m1.z);
                _2220 = _1144 - float3((((_1402.x * 2.0) - 1.0) * _1452) / _66._m1.x, ((1.0 - (_1402.y * 2.0)) * _1452) / _66._m1.y, _1452);
            }
            else
            {
                float2 _1503 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1511 = (floor(_750 * _1503) + float2(0.5)) / _1503;
                int2 _1527 = int2(_131.get_width(), _131.get_height());
                float4 _1539 = _131.read(uint2(clamp(int2(_750 * float2(_1527)), int2(0), _1527 - int2(1))), 0);
                float _1540 = _1539.x;
                float _2218;
                if (_1540 >= 0.89999997615814208984375)
                {
                    _2218 = (_1540 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2218 = _1540;
                }
                float _1561 = _1013 / ((_2218 * _1018) + _66._m1.z);
                _2220 = float3((((_1511.x * 2.0) - 1.0) * _1561) / _66._m1.x, ((1.0 - (_1511.y * 2.0)) * _1561) / _66._m1.y, _1561) - _1144;
            }
            float3 _2223;
            if (abs((_1013 / ((_2216 * _1018) + _66._m1.z)) - _1022) < abs((_1013 / ((_2217 * _1018) + _66._m1.z)) - _1022))
            {
                float2 _1612 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1620 = (floor(_756 * _1612) + float2(0.5)) / _1612;
                int2 _1636 = int2(_131.get_width(), _131.get_height());
                float4 _1648 = _131.read(uint2(clamp(int2(_756 * float2(_1636)), int2(0), _1636 - int2(1))), 0);
                float _1649 = _1648.x;
                float _2222;
                if (_1649 >= 0.89999997615814208984375)
                {
                    _2222 = (_1649 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2222 = _1649;
                }
                float _1670 = _1013 / ((_2222 * _1018) + _66._m1.z);
                _2223 = _1144 - float3((((_1620.x * 2.0) - 1.0) * _1670) / _66._m1.x, ((1.0 - (_1620.y * 2.0)) * _1670) / _66._m1.y, _1670);
            }
            else
            {
                float2 _1721 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1729 = (floor(_762 * _1721) + float2(0.5)) / _1721;
                int2 _1745 = int2(_131.get_width(), _131.get_height());
                float4 _1757 = _131.read(uint2(clamp(int2(_762 * float2(_1745)), int2(0), _1745 - int2(1))), 0);
                float _1758 = _1757.x;
                float _2221;
                if (_1758 >= 0.89999997615814208984375)
                {
                    _2221 = (_1758 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2221 = _1758;
                }
                float _1779 = _1013 / ((_2221 * _1018) + _66._m1.z);
                _2223 = float3((((_1729.x * 2.0) - 1.0) * _1779) / _66._m1.x, ((1.0 - (_1729.y * 2.0)) * _1779) / _66._m1.y, _1779) - _1144;
            }
            float3 _824 = cross(_2220, _2223);
            if (dot(_824, _824) < 9.9999999600419720025001879548654e-13)
            {
                _2236 = float2(1.0, fast::min(_1022, 60000.0));
                break;
            }
            float3 _835 = fast::normalize(_824);
            float2 _849 = fast::clamp(((_66._m1.xy * _2211) / float2(_1022)) * 0.5, _66._m2.zw * 2.0, _66._m2.zw * 48.0);
            int2 _1828 = int2(gl_FragCoord.xy) & int2(3);
            float _853 = (float(_202[(_1828.y * 4) + _1828.x]) + 0.5) * 0.3926990926265716552734375;
            float _2225;
            _2225 = 0.0;
            float _2241;
            for (int _2224 = 0; _2224 < 8; _2225 = _2241, _2224++)
            {
                float _861 = float(_2224);
                float _863 = _853 + (_861 * 2.399962902069091796875);
                float2 _879 = _619._m0 + ((float2(cos(_863), sin(_863)) * sqrt((_861 + 0.5) * 0.125)) * _849);
                int2 _1852 = int2(_131.get_width(), _131.get_height());
                float4 _1864 = _131.read(uint2(clamp(int2(_879 * float2(_1852)), int2(0), _1852 - int2(1))), 0);
                float _1865 = _1864.x;
                float _2226;
                if (_1865 >= 0.89999997615814208984375)
                {
                    _2226 = (_1865 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2226 = _1865;
                }
                if ((_1013 / ((_2226 * _1018) + _66._m1.z)) >= (_66._m0.w * 2.0))
                {
                    _2241 = _2225;
                    continue;
                }
                float2 _1909 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1917 = (floor(_879 * _1909) + float2(0.5)) / _1909;
                int2 _1933 = int2(_131.get_width(), _131.get_height());
                float4 _1945 = _131.read(uint2(clamp(int2(_879 * float2(_1933)), int2(0), _1933 - int2(1))), 0);
                float _1946 = _1945.x;
                float _2227;
                if (_1946 >= 0.89999997615814208984375)
                {
                    _2227 = (_1946 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2227 = _1946;
                }
                float _1967 = _1013 / ((_2227 * _1018) + _66._m1.z);
                float3 _892 = float3((((_1917.x * 2.0) - 1.0) * _1967) / _66._m1.x, ((1.0 - (_1917.y * 2.0)) * _1967) / _66._m1.y, _1967) - _1144;
                float _895 = dot(_892, _892);
                float _900 = sqrt(_895);
                _2241 = _2225 + (((fast::max((dot(_835, _892) - (0.100000001490116119384765625 * _900)) - (0.0500000007450580596923828125 * _2211), 0.0) / (_895 + ((0.00999999977648258209228515625 * _2211) * _2211))) * _2211) * (1.0 - smoothstep(_2211, 2.0 * _2211, _900)));
            }
            _2236 = float2(fast::max(1.0 - ((_66._m0.y * fast::clamp(_2225 * 0.25, 0.0, 1.0)) * (1.0 - smoothstep(0.5 * _66._m0.w, _66._m0.w, _1022))), 0.0), fast::min(_1022, 60000.0));
            break;
        } while(false);
        out.m_616 = float4(_2236, 0.0, 1.0);
    }
    else
    {
        if (_610 == 1)
        {
            float2 _635 = float2(_66._m2.z, 0.0);
            float4 _2020 = _131.sample(_131Smplr, _619._m0, level(0.0));
            float _2208;
            float _2209;
            _2209 = 1.0;
            _2208 = _2020.x;
            float _2239;
            float _2240;
            for (int _2207 = -2; _2207 <= 1; _2209 = _2240, _2208 = _2239, _2207++)
            {
                if (_2207 == 0)
                {
                    _2240 = _2209;
                    _2239 = _2208;
                    continue;
                }
                float4 _2040 = _131.sample(_131Smplr, (_619._m0 + (_635 * float(_2207))), level(0.0));
                float _2046 = _2020.y;
                float _2052 = float(abs(_2207)) * ((0.02999999932944774627685546875 * _2046) + (0.25 * _66._m0.z));
                float _2063 = 1.0 - smoothstep(_2052, 2.0 * _2052, abs(_2040.y - _2046));
                _2240 = _2209 + _2063;
                _2239 = _2208 + (_2040.x * _2063);
            }
            out.m_616 = float4(_2208 / _2209, _2020.y, 0.0, 1.0);
        }
        else
        {
            float2 _647 = float2(0.0, _66._m2.w);
            float4 _2094 = _131.sample(_131Smplr, _619._m0, level(0.0));
            float _2204;
            float _2205;
            _2205 = 1.0;
            _2204 = _2094.x;
            float _2237;
            float _2238;
            for (int _2203 = -2; _2203 <= 1; _2205 = _2238, _2204 = _2237, _2203++)
            {
                if (_2203 == 0)
                {
                    _2238 = _2205;
                    _2237 = _2204;
                    continue;
                }
                float4 _2114 = _131.sample(_131Smplr, (_619._m0 + (_647 * float(_2203))), level(0.0));
                float _2120 = _2094.y;
                float _2126 = float(abs(_2203)) * ((0.02999999932944774627685546875 * _2120) + (0.25 * _66._m0.z));
                float _2137 = 1.0 - smoothstep(_2126, 2.0 * _2126, abs(_2114.y - _2120));
                _2238 = _2205 + _2137;
                _2237 = _2204 + (_2114.x * _2137);
            }
            out.m_616 = float4(_2204 / _2205, _2094.y, 0.0, 1.0);
        }
    }
    return out;
}


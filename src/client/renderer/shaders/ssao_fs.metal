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

struct _613
{
    float2 _m0;
};

constant spvUnsafeArray<int, 16> _202 = spvUnsafeArray<int, 16>({ 0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5 });

struct main0_out
{
    float4 m_612 [[color(0)]];
};

struct main0_in
{
    float2 m_615_m0 [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _64& _66 [[buffer(0)]], texture2d<float> _131 [[texture(0)]], sampler _131Smplr [[sampler(0)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _613 _615 = {};
    _615._m0 = in.m_615_m0;
    int _606 = int(_66._m0.x + 0.5);
    if (_606 == 0)
    {
        float2 _2224;
        do
        {
            int2 _958 = int2(_131.get_width(), _131.get_height());
            float _2199;
            if (_131.read(uint2(clamp(int2(_615._m0 * float2(_958)), int2(0), _958 - int2(1))), 0).x >= 0.89999997615814208984375)
            {
                _2199 = _66._m0.z * 0.125;
            }
            else
            {
                _2199 = _66._m0.z;
            }
            int2 _984 = int2(_131.get_width(), _131.get_height());
            float4 _996 = _131.read(uint2(clamp(int2(_615._m0 * float2(_984)), int2(0), _984 - int2(1))), 0);
            float _997 = _996.x;
            float _1009 = _66._m1.z * _66._m1.w;
            float _2200;
            if (_997 >= 0.89999997615814208984375)
            {
                _2200 = (_997 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2200 = _997;
            }
            float _1014 = _66._m1.w - _66._m1.z;
            float _1018 = _1009 / ((_2200 * _1014) + _66._m1.z);
            if (_1018 >= _66._m0.w)
            {
                _2224 = float2(1.0, fast::min(_1018, 60000.0));
                break;
            }
            float2 _1041 = float2(int2(_131.get_width(), _131.get_height()));
            float2 _1049 = (floor(_615._m0 * _1041) + float2(0.5)) / _1041;
            int2 _1065 = int2(_131.get_width(), _131.get_height());
            float4 _1077 = _131.read(uint2(clamp(int2(_615._m0 * float2(_1065)), int2(0), _1065 - int2(1))), 0);
            float _1078 = _1077.x;
            float _2201;
            if (_1078 >= 0.89999997615814208984375)
            {
                _2201 = (_1078 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2201 = _1078;
            }
            float _1099 = _1009 / ((_2201 * _1014) + _66._m1.z);
            float3 _1140 = float3((((_1049.x * 2.0) - 1.0) * _1099) / _66._m1.x, ((1.0 - (_1049.y * 2.0)) * _1099) / _66._m1.y, _1099);
            float2 _739 = float2(_66._m2.z, 0.0);
            float2 _740 = _615._m0 - _739;
            int2 _1153 = int2(_131.get_width(), _131.get_height());
            float4 _1165 = _131.read(uint2(clamp(int2(_740 * float2(_1153)), int2(0), _1153 - int2(1))), 0);
            float _1166 = _1165.x;
            float _2202;
            if (_1166 >= 0.89999997615814208984375)
            {
                _2202 = (_1166 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2202 = _1166;
            }
            float2 _746 = _615._m0 + _739;
            int2 _1213 = int2(_131.get_width(), _131.get_height());
            float4 _1225 = _131.read(uint2(clamp(int2(_746 * float2(_1213)), int2(0), _1213 - int2(1))), 0);
            float _1226 = _1225.x;
            float _2203;
            if (_1226 >= 0.89999997615814208984375)
            {
                _2203 = (_1226 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2203 = _1226;
            }
            float2 _751 = float2(0.0, _66._m2.w);
            float2 _752 = _615._m0 - _751;
            int2 _1273 = int2(_131.get_width(), _131.get_height());
            float4 _1285 = _131.read(uint2(clamp(int2(_752 * float2(_1273)), int2(0), _1273 - int2(1))), 0);
            float _1286 = _1285.x;
            float _2204;
            if (_1286 >= 0.89999997615814208984375)
            {
                _2204 = (_1286 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2204 = _1286;
            }
            float2 _758 = _615._m0 + _751;
            int2 _1333 = int2(_131.get_width(), _131.get_height());
            float4 _1345 = _131.read(uint2(clamp(int2(_758 * float2(_1333)), int2(0), _1333 - int2(1))), 0);
            float _1346 = _1345.x;
            float _2205;
            if (_1346 >= 0.89999997615814208984375)
            {
                _2205 = (_1346 - 0.89999997615814208984375) * 10.0;
            }
            else
            {
                _2205 = _1346;
            }
            float3 _2208;
            if (abs((_1009 / ((_2202 * _1014) + _66._m1.z)) - _1018) < abs((_1009 / ((_2203 * _1014) + _66._m1.z)) - _1018))
            {
                float2 _1390 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1398 = (floor(_740 * _1390) + float2(0.5)) / _1390;
                int2 _1414 = int2(_131.get_width(), _131.get_height());
                float4 _1426 = _131.read(uint2(clamp(int2(_740 * float2(_1414)), int2(0), _1414 - int2(1))), 0);
                float _1427 = _1426.x;
                float _2207;
                if (_1427 >= 0.89999997615814208984375)
                {
                    _2207 = (_1427 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2207 = _1427;
                }
                float _1448 = _1009 / ((_2207 * _1014) + _66._m1.z);
                _2208 = _1140 - float3((((_1398.x * 2.0) - 1.0) * _1448) / _66._m1.x, ((1.0 - (_1398.y * 2.0)) * _1448) / _66._m1.y, _1448);
            }
            else
            {
                float2 _1499 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1507 = (floor(_746 * _1499) + float2(0.5)) / _1499;
                int2 _1523 = int2(_131.get_width(), _131.get_height());
                float4 _1535 = _131.read(uint2(clamp(int2(_746 * float2(_1523)), int2(0), _1523 - int2(1))), 0);
                float _1536 = _1535.x;
                float _2206;
                if (_1536 >= 0.89999997615814208984375)
                {
                    _2206 = (_1536 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2206 = _1536;
                }
                float _1557 = _1009 / ((_2206 * _1014) + _66._m1.z);
                _2208 = float3((((_1507.x * 2.0) - 1.0) * _1557) / _66._m1.x, ((1.0 - (_1507.y * 2.0)) * _1557) / _66._m1.y, _1557) - _1140;
            }
            float3 _2211;
            if (abs((_1009 / ((_2204 * _1014) + _66._m1.z)) - _1018) < abs((_1009 / ((_2205 * _1014) + _66._m1.z)) - _1018))
            {
                float2 _1608 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1616 = (floor(_752 * _1608) + float2(0.5)) / _1608;
                int2 _1632 = int2(_131.get_width(), _131.get_height());
                float4 _1644 = _131.read(uint2(clamp(int2(_752 * float2(_1632)), int2(0), _1632 - int2(1))), 0);
                float _1645 = _1644.x;
                float _2210;
                if (_1645 >= 0.89999997615814208984375)
                {
                    _2210 = (_1645 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2210 = _1645;
                }
                float _1666 = _1009 / ((_2210 * _1014) + _66._m1.z);
                _2211 = _1140 - float3((((_1616.x * 2.0) - 1.0) * _1666) / _66._m1.x, ((1.0 - (_1616.y * 2.0)) * _1666) / _66._m1.y, _1666);
            }
            else
            {
                float2 _1717 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1725 = (floor(_758 * _1717) + float2(0.5)) / _1717;
                int2 _1741 = int2(_131.get_width(), _131.get_height());
                float4 _1753 = _131.read(uint2(clamp(int2(_758 * float2(_1741)), int2(0), _1741 - int2(1))), 0);
                float _1754 = _1753.x;
                float _2209;
                if (_1754 >= 0.89999997615814208984375)
                {
                    _2209 = (_1754 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2209 = _1754;
                }
                float _1775 = _1009 / ((_2209 * _1014) + _66._m1.z);
                _2211 = float3((((_1725.x * 2.0) - 1.0) * _1775) / _66._m1.x, ((1.0 - (_1725.y * 2.0)) * _1775) / _66._m1.y, _1775) - _1140;
            }
            float3 _820 = cross(_2208, _2211);
            if (dot(_820, _820) < 9.9999999600419720025001879548654e-13)
            {
                _2224 = float2(1.0, fast::min(_1018, 60000.0));
                break;
            }
            float3 _831 = fast::normalize(_820);
            float2 _845 = fast::clamp(((_66._m1.xy * _2199) / float2(_1018)) * 0.5, _66._m2.zw * 2.0, _66._m2.zw * 48.0);
            int2 _1824 = int2(gl_FragCoord.xy) & int2(3);
            float _849 = (float(_202[(_1824.y * 4) + _1824.x]) + 0.5) * 0.3926990926265716552734375;
            float _2213;
            _2213 = 0.0;
            float _2229;
            for (int _2212 = 0; _2212 < 8; _2213 = _2229, _2212++)
            {
                float _857 = float(_2212);
                float _859 = _849 + (_857 * 2.399962902069091796875);
                float2 _875 = _615._m0 + ((float2(cos(_859), sin(_859)) * sqrt((_857 + 0.5) * 0.125)) * _845);
                int2 _1848 = int2(_131.get_width(), _131.get_height());
                float4 _1860 = _131.read(uint2(clamp(int2(_875 * float2(_1848)), int2(0), _1848 - int2(1))), 0);
                float _1861 = _1860.x;
                float _2214;
                if (_1861 >= 0.89999997615814208984375)
                {
                    _2214 = (_1861 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2214 = _1861;
                }
                if ((_1009 / ((_2214 * _1014) + _66._m1.z)) >= (_66._m0.w * 2.0))
                {
                    _2229 = _2213;
                    continue;
                }
                float2 _1905 = float2(int2(_131.get_width(), _131.get_height()));
                float2 _1913 = (floor(_875 * _1905) + float2(0.5)) / _1905;
                int2 _1929 = int2(_131.get_width(), _131.get_height());
                float4 _1941 = _131.read(uint2(clamp(int2(_875 * float2(_1929)), int2(0), _1929 - int2(1))), 0);
                float _1942 = _1941.x;
                float _2215;
                if (_1942 >= 0.89999997615814208984375)
                {
                    _2215 = (_1942 - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _2215 = _1942;
                }
                float _1963 = _1009 / ((_2215 * _1014) + _66._m1.z);
                float3 _888 = float3((((_1913.x * 2.0) - 1.0) * _1963) / _66._m1.x, ((1.0 - (_1913.y * 2.0)) * _1963) / _66._m1.y, _1963) - _1140;
                float _891 = dot(_888, _888);
                float _896 = sqrt(_891);
                _2229 = _2213 + (((fast::max((dot(_831, _888) - (0.100000001490116119384765625 * _896)) - (0.0500000007450580596923828125 * _2199), 0.0) / (_891 + ((0.00999999977648258209228515625 * _2199) * _2199))) * _2199) * (1.0 - smoothstep(_2199, 2.0 * _2199, _896)));
            }
            _2224 = float2(fast::max(1.0 - ((_66._m0.y * fast::clamp(_2213 * 0.25, 0.0, 1.0)) * (1.0 - smoothstep(0.5 * _66._m0.w, _66._m0.w, _1018))), 0.0), fast::min(_1018, 60000.0));
            break;
        } while(false);
        out.m_612 = float4(_2224, 0.0, 1.0);
    }
    else
    {
        if (_606 == 1)
        {
            float2 _631 = float2(_66._m2.z, 0.0);
            float4 _2015 = _131.sample(_131Smplr, _615._m0, level(0.0));
            float _2196;
            float _2197;
            _2197 = 1.0;
            _2196 = _2015.x;
            float _2227;
            float _2228;
            for (int _2195 = -2; _2195 <= 1; _2197 = _2228, _2196 = _2227, _2195++)
            {
                if (_2195 == 0)
                {
                    _2228 = _2197;
                    _2227 = _2196;
                    continue;
                }
                float4 _2035 = _131.sample(_131Smplr, (_615._m0 + (_631 * float(_2195))), level(0.0));
                float _2041 = _2015.y;
                float _2055 = 1.0 - smoothstep(0.0, float(abs(_2195)) * ((0.02999999932944774627685546875 * _2041) + (0.25 * _66._m0.z)), abs(_2035.y - _2041));
                _2228 = _2197 + _2055;
                _2227 = _2196 + (_2035.x * _2055);
            }
            out.m_612 = float4(_2196 / _2197, _2015.y, 0.0, 1.0);
        }
        else
        {
            float2 _643 = float2(0.0, _66._m2.w);
            float4 _2085 = _131.sample(_131Smplr, _615._m0, level(0.0));
            float _2192;
            float _2193;
            _2193 = 1.0;
            _2192 = _2085.x;
            float _2225;
            float _2226;
            for (int _2191 = -2; _2191 <= 1; _2193 = _2226, _2192 = _2225, _2191++)
            {
                if (_2191 == 0)
                {
                    _2226 = _2193;
                    _2225 = _2192;
                    continue;
                }
                float4 _2105 = _131.sample(_131Smplr, (_615._m0 + (_643 * float(_2191))), level(0.0));
                float _2111 = _2085.y;
                float _2125 = 1.0 - smoothstep(0.0, float(abs(_2191)) * ((0.02999999932944774627685546875 * _2111) + (0.25 * _66._m0.z)), abs(_2105.y - _2111));
                _2226 = _2193 + _2125;
                _2225 = _2192 + (_2105.x * _2125);
            }
            out.m_612 = float4(_2192 / _2193, _2085.y, 0.0, 1.0);
        }
    }
    return out;
}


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

struct _68
{
    int _m0;
    float _m1;
    float _m2;
    int _m3;
    float _m4;
};

struct _80
{
    float2 _m0;
};

constant spvUnsafeArray<float, 3> _294 = spvUnsafeArray<float, 3>({ 0.0, 1.384615421295166015625, 3.23076915740966796875 });
constant spvUnsafeArray<float, 3> _306 = spvUnsafeArray<float, 3>({ 0.2270270287990570068359375, 0.3162162303924560546875, 0.0702702701091766357421875 });

struct main0_out
{
    float4 m_181 [[color(0)]];
};

struct main0_in
{
    float2 m_82_m0 [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _68& _70 [[buffer(0)]], texture2d<float> _61 [[texture(0)]], texture2d<float> _191 [[texture(1)]], sampler _61Smplr [[sampler(0)]], sampler _191Smplr [[sampler(1)]])
{
    main0_out out = {};
    _80 _82 = {};
    _82._m0 = in.m_82_m0;
    if (_70._m0 == 0)
    {
        float2 _693 = float2(0.5) / float2(int2(_61.get_width(), _61.get_height()));
        float _697 = _693.x;
        float _698 = -_697;
        float _700 = _693.y;
        float _701 = -_700;
        float _779 = exp2(_70._m4 * 0.454545438289642333984375);
        float3 _707 = float3(_70._m2);
        out.m_181 = float4((((fast::max((_61.sample(_61Smplr, (_82._m0 + float2(_698, _701))).xyz * _779) - _707, float3(0.0)) + fast::max((_61.sample(_61Smplr, (_82._m0 + float2(_697, _701))).xyz * _779) - _707, float3(0.0))) + fast::max((_61.sample(_61Smplr, (_82._m0 + float2(_698, _700))).xyz * _779) - _707, float3(0.0))) + fast::max((_61.sample(_61Smplr, (_82._m0 + _693)).xyz * _779) - _707, float3(0.0))) * 0.25, 1.0);
    }
    else
    {
        if (_70._m0 == 4)
        {
            float2 _821 = float2(1.0) / float2(int2(_191.get_width(), _191.get_height()));
            float _826 = _821.x;
            float _827 = -_826;
            float _829 = _821.y;
            float _830 = -_829;
            out.m_181 = float4((((_191.sample(_191Smplr, (_82._m0 + float2(_827, _830))).xyz + _191.sample(_191Smplr, (_82._m0 + float2(_826, _830))).xyz) + _191.sample(_191Smplr, (_82._m0 + float2(_827, _829))).xyz) + _191.sample(_191Smplr, (_82._m0 + _821)).xyz) * 0.25, 1.0);
        }
        else
        {
            bool _660 = _70._m0 == 1;
            bool _667;
            if (!_660)
            {
                _667 = _70._m0 == 2;
            }
            else
            {
                _667 = _660;
            }
            if (_667)
            {
                float2 _895 = float2(1.0) / float2(int2(_191.get_width(), _191.get_height()));
                out.m_181 = _191.sample(_191Smplr, _82._m0) * 0.2270270287990570068359375;
                if (_660)
                {
                    for (int _1267 = 1; _1267 < 3; )
                    {
                        float _914 = _895.x;
                        out.m_181 += (_191.sample(_191Smplr, (_82._m0 + float2(_914 * _294[_1267], 0.0))) * _306[_1267]);
                        out.m_181 += (_191.sample(_191Smplr, (_82._m0 - float2(_914 * _294[_1267], 0.0))) * _306[_1267]);
                        _1267++;
                        continue;
                    }
                }
                else
                {
                    for (int _1266 = 1; _1266 < 3; )
                    {
                        float _960 = _895.y;
                        out.m_181 += (_191.sample(_191Smplr, (_82._m0 + float2(0.0, _960 * _294[_1266]))) * _306[_1266]);
                        out.m_181 += (_191.sample(_191Smplr, (_82._m0 - float2(0.0, _960 * _294[_1266]))) * _306[_1266]);
                        _1266++;
                        continue;
                    }
                }
                out.m_181.w = 1.0;
            }
            else
            {
                float4 _1010 = _191.sample(_191Smplr, _82._m0);
                float4 _1071 = _61.sample(_61Smplr, _82._m0);
                float3 _1019 = fast::max((_1071.xyz * exp2(_70._m4 * 0.454545438289642333984375)) + (_1010.xyz * _70._m1), float3(0.0));
                float3 _1264;
                if (_70._m3 == 0)
                {
                    _1264 = fast::clamp(_1019, float3(0.0), float3(1.0));
                }
                else
                {
                    float3 _1082 = powr(fast::max(_1019, float3(0.0)), float3(2.2000000476837158203125));
                    float3 _1265;
                    if (_70._m3 == 2)
                    {
                        float3 _1097 = fast::clamp(log2(fast::max(float3x3(float3(0.842479050159454345703125, 0.0423282422125339508056640625, 0.0423756539821624755859375), float3(0.0784336030483245849609375, 0.87846863269805908203125, 0.0784336030483245849609375), float3(0.079223744571208953857421875, 0.07916612923145294189453125, 0.8791429996490478515625)) * _1082, float3(1.0000000133514319600180897396058e-10))), float3(-12.47393035888671875), float3(4.026069164276123046875)) - float3(-12.47393035888671875);
                        float3 _1099 = _1097 * float3(0.0606060661375522613525390625);
                        float3 _1285 = _1097 * _1097;
                        float3 _1102 = float3(0.0036730952560901641845703125) * _1285;
                        float3 _1105 = float3(1.3491629033524077385663986206055e-05) * (_1285 * _1285);
                        _1265 = fast::clamp(float3x3(float3(1.19687902927398681640625, -0.0528968535363674163818359375, -0.0529716350138187408447265625), float3(-0.0980208814144134521484375, 1.1519031524658203125, -0.098043449223041534423828125), float3(-0.099029742181301116943359375, -0.098961174488067626953125, 1.1510736942291259765625)) * ((((((((_1105 * 15.5) * _1102) - ((_1105 * 40.1399993896484375) * _1099)) + (_1105 * 31.95999908447265625)) - ((_1102 * 6.868000030517578125) * _1099)) + (_1102 * 0.4298000037670135498046875)) + (_1099 * 0.119099996984004974365234375)) - float3(0.002319999970495700836181640625)), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        float3 _1263;
                        if (_70._m3 == 3)
                        {
                            float3 _1262;
                            do
                            {
                                float _1154 = fast::min(_1082.x, fast::min(_1082.y, _1082.z));
                                float _1260;
                                if (_1154 < 0.07999999821186065673828125)
                                {
                                    _1260 = _1154 - ((6.25 * _1154) * _1154);
                                }
                                else
                                {
                                    _1260 = 0.039999999105930328369140625;
                                }
                                float3 _1170 = _1082 - float3(_1260);
                                float _1178 = fast::max(_1170.x, fast::max(_1170.y, _1170.z));
                                if (_1178 < 0.7599999904632568359375)
                                {
                                    _1262 = _1170;
                                    break;
                                }
                                float _1188 = 1.0 - (0.057599999010562896728515625 / (_1178 + (-0.519999980926513671875)));
                                _1262 = mix(_1170 * (_1188 / _1178), float3(_1188), float3(1.0 - (1.0 / ((0.1500000059604644775390625 * (_1178 - _1188)) + 1.0))));
                                break;
                            } while(false);
                            _1263 = _1262;
                        }
                        else
                        {
                            _1263 = fast::clamp((_1082 * ((_1082 * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((_1082 * ((_1082 * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
                        }
                        _1265 = powr(fast::max(fast::clamp(_1263, float3(0.0), float3(1.0)), float3(0.0)), float3(0.4545454680919647216796875));
                    }
                    _1264 = _1265;
                }
                out.m_181 = float4(_1264, 1.0);
            }
        }
    }
    return out;
}


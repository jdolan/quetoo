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

struct _56
{
    float2 _m0;
};

struct _67
{
    int _m0;
    float _m1;
    float _m2;
    int _m3;
    float _m4;
};

constant spvUnsafeArray<float, 3> _140 = spvUnsafeArray<float, 3>({ 0.0, 1.384615421295166015625, 3.23076915740966796875 });
constant spvUnsafeArray<float, 3> _152 = spvUnsafeArray<float, 3>({ 0.2270270287990570068359375, 0.3162162303924560546875, 0.0702702701091766357421875 });

struct main0_out
{
    float4 m_80 [[color(0)]];
};

struct main0_in
{
    float2 m_58_m0 [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _67& _69 [[buffer(0)]], texture2d<float> _53 [[texture(0)]], texture2d<float> _96 [[texture(1)]], sampler _53Smplr [[sampler(0)]], sampler _96Smplr [[sampler(1)]])
{
    main0_out out = {};
    _56 _58 = {};
    _58._m0 = in.m_58_m0;
    if (_69._m0 == 0)
    {
        out.m_80 = float4(fast::max((_53.sample(_53Smplr, _58._m0).xyz * exp2(_69._m4 * 0.454545438289642333984375)) - float3(_69._m2), float3(0.0)), 1.0);
    }
    else
    {
        bool _500 = _69._m0 == 1;
        bool _507;
        if (!_500)
        {
            _507 = _69._m0 == 2;
        }
        else
        {
            _507 = _500;
        }
        if (_507)
        {
            float2 _562 = float2(1.0) / float2(int2(_96.get_width(), _96.get_height()));
            out.m_80 = _96.sample(_96Smplr, _58._m0) * 0.2270270287990570068359375;
            if (_500)
            {
                for (int _913 = 1; _913 < 3; )
                {
                    float _581 = _562.x;
                    out.m_80 += (_96.sample(_96Smplr, (_58._m0 + float2(_581 * _140[_913], 0.0))) * _152[_913]);
                    out.m_80 += (_96.sample(_96Smplr, (_58._m0 - float2(_581 * _140[_913], 0.0))) * _152[_913]);
                    _913++;
                    continue;
                }
            }
            else
            {
                for (int _912 = 1; _912 < 3; )
                {
                    float _627 = _562.y;
                    out.m_80 += (_96.sample(_96Smplr, (_58._m0 + float2(0.0, _627 * _140[_912]))) * _152[_912]);
                    out.m_80 += (_96.sample(_96Smplr, (_58._m0 - float2(0.0, _627 * _140[_912]))) * _152[_912]);
                    _912++;
                    continue;
                }
            }
            out.m_80.w = 1.0;
        }
        else
        {
            float4 _677 = _96.sample(_96Smplr, _58._m0);
            float4 _733 = _53.sample(_53Smplr, _58._m0);
            float3 _686 = fast::max((_733.xyz * exp2(_69._m4 * 0.454545438289642333984375)) + (_677.xyz * _69._m1), float3(0.0));
            float3 _910;
            if (_69._m3 == 0)
            {
                _910 = fast::clamp(_686, float3(0.0), float3(1.0));
            }
            else
            {
                float3 _744 = powr(fast::max(_686, float3(0.0)), float3(2.2000000476837158203125));
                float3 _911;
                if (_69._m3 == 2)
                {
                    float3 _759 = fast::clamp(log2(fast::max(float3x3(float3(0.842479050159454345703125, 0.0423282422125339508056640625, 0.0423756539821624755859375), float3(0.0784336030483245849609375, 0.87846863269805908203125, 0.0784336030483245849609375), float3(0.079223744571208953857421875, 0.07916612923145294189453125, 0.8791429996490478515625)) * _744, float3(1.0000000133514319600180897396058e-10))), float3(-12.47393035888671875), float3(4.026069164276123046875)) - float3(-12.47393035888671875);
                    float3 _761 = _759 * float3(0.0606060661375522613525390625);
                    float3 _930 = _759 * _759;
                    float3 _764 = float3(0.0036730952560901641845703125) * _930;
                    float3 _767 = float3(1.3491629033524077385663986206055e-05) * (_930 * _930);
                    _911 = fast::clamp(float3x3(float3(1.19687902927398681640625, -0.0528968535363674163818359375, -0.0529716350138187408447265625), float3(-0.0980208814144134521484375, 1.1519031524658203125, -0.098043449223041534423828125), float3(-0.099029742181301116943359375, -0.098961174488067626953125, 1.1510736942291259765625)) * ((((((((_767 * 15.5) * _764) - ((_767 * 40.1399993896484375) * _761)) + (_767 * 31.95999908447265625)) - ((_764 * 6.868000030517578125) * _761)) + (_764 * 0.4298000037670135498046875)) + (_761 * 0.119099996984004974365234375)) - float3(0.002319999970495700836181640625)), float3(0.0), float3(1.0));
                }
                else
                {
                    float3 _909;
                    if (_69._m3 == 3)
                    {
                        float3 _908;
                        do
                        {
                            float _816 = fast::min(_744.x, fast::min(_744.y, _744.z));
                            float _906;
                            if (_816 < 0.07999999821186065673828125)
                            {
                                _906 = _816 - ((6.25 * _816) * _816);
                            }
                            else
                            {
                                _906 = 0.039999999105930328369140625;
                            }
                            float3 _832 = _744 - float3(_906);
                            float _840 = fast::max(_832.x, fast::max(_832.y, _832.z));
                            if (_840 < 0.7599999904632568359375)
                            {
                                _908 = _832;
                                break;
                            }
                            float _850 = 1.0 - (0.057599999010562896728515625 / (_840 + (-0.519999980926513671875)));
                            _908 = mix(_832 * (_850 / _840), float3(_850), float3(1.0 - (1.0 / ((0.1500000059604644775390625 * (_840 - _850)) + 1.0))));
                            break;
                        } while(false);
                        _909 = _908;
                    }
                    else
                    {
                        _909 = fast::clamp((_744 * ((_744 * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((_744 * ((_744 * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
                    }
                    _911 = powr(fast::max(fast::clamp(_909, float3(0.0), float3(1.0)), float3(0.0)), float3(0.4545454680919647216796875));
                }
                _910 = _911;
            }
            out.m_80 = float4(_910, 1.0);
        }
    }
    return out;
}


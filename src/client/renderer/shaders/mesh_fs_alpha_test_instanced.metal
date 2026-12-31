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

struct _254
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

struct _316
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _321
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

struct _323
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _316 _m5;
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
    _321 _m29[2];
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

struct _997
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
    float4 _m31[3];
};

struct _1325
{
    int _m0[1];
};

struct _1342
{
    int _m0[1];
};

struct _2787
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2789
{
    int _m0;
    _2787 _m1[1];
};

struct _2819
{
    int _m0;
    _2787 _m1[1];
};

struct _2826
{
    uint4 _m0[4];
    float _m1;
};

constant float _15014 = {};
constant float4 _16939 = {};

constant spvUnsafeArray<float2, 16> _2406 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3291 [[color(0)]];
    float m_3250 [[color(1)]];
};

struct main0_in
{
    float3 m_3297_m0 [[user(locn0)]];
    float3 m_3297_m1 [[user(locn1)]];
    float3 m_3297_m2 [[user(locn2)]];
    float3 m_3297_m3 [[user(locn3)]];
    float3 m_3297_m4 [[user(locn4)]];
    float3 m_3297_m5 [[user(locn5)]];
    float2 m_3297_m6 [[user(locn6)]];
    float3 m_3297_m7 [[user(locn7)]];
    float4 m_3297_m8 [[user(locn8)]];
    float3 m_3297_m9 [[user(locn9)]];
    float3 m_3297_m10 [[user(locn10)]];
    float m_3297_m11 [[user(locn11)]];
    float m_3255 [[user(locn12), flat]];
    float m_3239 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _323& _325 [[buffer(0)]], constant _2826& _2828 [[buffer(1)]], constant _997& _999 [[buffer(2)]], const device _2789& _2791 [[buffer(3)]], const device _2819& _2821 [[buffer(4)]], const device _1325& _1327 [[buffer(5)]], const device _1342& _1344 [[buffer(6)]], texture2d_array<float> _975 [[texture(0)]], depth2d<float> _2139 [[texture(1)]], depth2d<float> _2150 [[texture(2)]], depth2d<float> _2161 [[texture(3)]], depth2d<float> _2172 [[texture(4)]], depth2d<float> _2183 [[texture(5)]], depth2d<float> _2190 [[texture(6)]], texture3d<float> _1401 [[texture(7)]], texture3d<float> _1416 [[texture(8)]], texturecube<float> _898 [[texture(9)]], texture2d<float> _1114 [[texture(10)]], texture2d<float> _1118 [[texture(11)]], depth2d_array<float> _1709 [[texture(12)]], texture2d<float> _1594 [[texture(13)]], sampler _975Smplr [[sampler(0)]], sampler _2139Smplr [[sampler(1)]], sampler _2150Smplr [[sampler(2)]], sampler _2161Smplr [[sampler(3)]], sampler _2172Smplr [[sampler(4)]], sampler _2183Smplr [[sampler(5)]], sampler _2190Smplr [[sampler(6)]], sampler _1401Smplr [[sampler(7)]], sampler _1416Smplr [[sampler(8)]], sampler _898Smplr [[sampler(9)]], sampler _1114Smplr [[sampler(10)]], sampler _1118Smplr [[sampler(11)]], sampler _1709Smplr [[sampler(12)]], sampler _1594Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _254 _3297 = {};
    _3297._m0 = in.m_3297_m0;
    _3297._m1 = in.m_3297_m1;
    _3297._m2 = in.m_3297_m2;
    _3297._m3 = in.m_3297_m3;
    _3297._m4 = in.m_3297_m4;
    _3297._m5 = in.m_3297_m5;
    _3297._m6 = in.m_3297_m6;
    _3297._m7 = in.m_3297_m7;
    _3297._m8 = in.m_3297_m8;
    _3297._m9 = in.m_3297_m9;
    _3297._m10 = in.m_3297_m10;
    _3297._m11 = in.m_3297_m11;
    do
    {
        out.m_3250 = gl_FragCoord.z;
        bool _3257 = in.m_3255 > 0.0;
        bool _3266;
        if (_3257)
        {
            _3266 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3255;
        }
        else
        {
            _3266 = _3257;
        }
        if (_3266)
        {
            discard_fragment();
        }
        bool _3271 = in.m_3255 < 0.0;
        bool _3281;
        if (_3271)
        {
            _3281 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3255);
        }
        else
        {
            _3281 = _3271;
        }
        if (_3281)
        {
            discard_fragment();
        }
        if (_325._m25 != 0)
        {
            out.m_3291 = float4(1.0);
            break;
        }
        float3 _3302 = fast::normalize(-_3297._m2);
        float _3307 = length(_3297._m2);
        bool _3317 = _999._m14 == 0;
        if (_3317)
        {
            float3 _3748 = float3(_3297._m6, 0.0);
            float4 _3749 = _975.sample(_975Smplr, _3748.xy, uint(rint(_3748.z)));
            if ((_999._m7 & 1024) == 1024)
            {
                if (_3749.w < _999._m8)
                {
                    discard_fragment();
                }
            }
            float4 _15792;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15792 = float4(0.0);
                    break;
                }
                float3 _3766 = float3(_3297._m6, 3.0);
                _15792 = _975.sample(_975Smplr, _3766.xy, uint(rint(_3766.z)));
                break;
            } while(false);
            float3 _3352 = _3749.xyz * (1.0 - _15792.w);
            _3749.x = _3352.x;
            _3749.y = _3352.y;
            _3749.z = _3352.z;
            float3 _3371 = _3749.xyz + ((_999._m31[0] * _15792.x).xyz * _15792.w);
            float4 _14406 = _3749;
            _14406.x = _3371.x;
            _14406.y = _3371.y;
            _14406.z = _3371.z;
            float3 _3390 = _14406.xyz + ((_999._m31[1] * _15792.y).xyz * _15792.w);
            float4 _14414 = _14406;
            _14414.x = _3390.x;
            _14414.y = _3390.y;
            _14414.z = _3390.z;
            float3 _3409 = _14414.xyz + ((_999._m31[2] * _15792.z).xyz * _15792.w);
            float4 _14422 = _14414;
            _14422.x = _3409.x;
            _14422.y = _3409.y;
            _14422.z = _3409.z;
            float4 _15797;
            if (_325._m26 == 2)
            {
                float3 _15795;
                do
                {
                    int3 _3829 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3856 = (((((_3829.z * int(_325._m5._m3.y)) + _3829.y) * int(_325._m5._m3.x)) + _3829.x) * 2) + 1;
                    if (_1327._m0[_3856] < 3)
                    {
                        _15795 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_3856] < 6)
                        {
                            _15795 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_3856] < 9)
                            {
                                _15795 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15795 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3778 = _15795 * (0.5 + dot(_14422.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14431 = _14422;
                _14431.x = _3778.x;
                _14431.y = _3778.y;
                _14431.z = _3778.z;
                _15797 = _14431;
            }
            else
            {
                _15797 = _14422;
            }
            out.m_3291 = _15797 * _3297._m8;
            float _3893 = fast::clamp((_3307 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15935;
            float3 _15936;
            float3 _15941;
            if (_3893 < 1.0)
            {
                float4 _15863;
                float3 _15864;
                if ((_999._m14 & 131072) == 131072)
                {
                    _15864 = fast::normalize(_3297._m3);
                    _15863 = float4(_15797.xyz, powr(1.0 + _999._m11, 4.0));
                }
                else
                {
                    float3 _4025 = float3(_3297._m6, 1.0);
                    float3 _4036 = float3(_999._m9, _999._m9, 1.0);
                    float3 _4060 = float3(_3297._m6, 2.0);
                    float4 _4061 = _975.sample(_975Smplr, _4060.xy, uint(rint(_4060.z)));
                    float2 _4093;
                    _4093.x = _975.calculate_clamped_lod(_975Smplr, _3297._m6);
                    _4093.y = _975.calculate_unclamped_lod(_975Smplr, _3297._m6);
                    float _4115 = powr(1.0 + (_999._m11 * _4061.w), 4.0);
                    _15864 = fast::normalize(float3x3(_3297._m4, _3297._m5, _3297._m3) * (((_975.sample(_975Smplr, _4025.xy, uint(rint(_4025.z))).xyz * 2.0) - float3(1.0)) * _4036));
                    _15863 = float4(_4061.xyz * _999._m10, _4115 * fast::min(1.0 / (1.0 + (_4115 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4025.xy, uint(rint(_4025.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4036), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4115 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4025.xy, uint(rint(_4025.z)), level(fast::max(1.0, _4093.x))).xyz * 2.0) - float3(1.0)) * _4036), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4167 = powr(fast::max(_15863.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14446;
                _14446.x = _4167.x;
                _14446.y = _4167.y;
                _14446.z = _4167.z;
                float _4175 = fract(sin(dot(_3297._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3905 = sin(_4175);
                float _3907 = cos(_4175);
                float3 _4290 = fast::normalize(_3297._m1);
                float _4311 = 0.5 * _4290.z;
                float4 _4349 = _1416.sample(_1416Smplr, _3297._m7);
                float4 _4356 = _1416.sample(_1416Smplr, _3297._m7);
                float _4321 = fast::max(0.25, _4349.y) * (1.0 - (_4356.x * _325._m16));
                float3 _15866;
                _15866 = float3(0.0);
                for (int _15865 = 0; _15865 < _325._m27; )
                {
                    float3 _4409 = (_325._m29[_15865]._m1.xyz * _325._m29[_15865]._m1.w) * _325._m13;
                    _15866 += (powr(fast::max(mix(float3(dot(_4409, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4409, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15865]._m0.z, 0.0));
                    _15865++;
                    continue;
                }
                float3 _4344 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4290, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4321, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4311)) + (((_15866 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4321), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4311));
                float3 _15878;
                float3 _15881;
                if (_325._m23 == 0)
                {
                    int3 _4450 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4471 = ((((_4450.z * int(_325._m5._m3.y)) + _4450.y) * int(_325._m5._m3.x)) + _4450.x) * 2;
                    int _4477 = _4471 + 1;
                    float3 _15879;
                    float3 _15882;
                    _15882 = float3(0.0);
                    _15879 = float3(0.0);
                    float3 _16479;
                    float3 _16480;
                    for (int _15867 = 0; _15867 < _1327._m0[_4477]; _15882 = _16480, _15879 = _16479, _15867++)
                    {
                        int _4220 = _1327._m0[_4471] + _15867;
                        do
                        {
                            float3 _4514 = _2791._m1[_1344._m0[_4220]]._m0.xyz - _3297._m0;
                            float _4523 = fast::clamp(1.0 - (length(_4514) / _2791._m1[_1344._m0[_4220]]._m0.w), 0.0, 1.0);
                            if (_4523 <= 0.0)
                            {
                                _16480 = _15882;
                                _16479 = _15879;
                                break;
                            }
                            float3 _4537 = fast::normalize(_325._m2 * float4(_4514, 0.0)).xyz;
                            float _4552 = dot(_4537, _15864);
                            float _16327;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16327 = abs(_4552);
                            }
                            else
                            {
                                _16327 = fast::max(0.0, _4552);
                            }
                            if ((_4523 * _16327) <= 0.0)
                            {
                                _16480 = _15882;
                                _16479 = _15879;
                                break;
                            }
                            float3 _4624 = (_2791._m1[_1344._m0[_4220]]._m1.xyz * _2791._m1[_1344._m0[_4220]]._m1.w) * _325._m13;
                            float3 _4637 = powr(fast::max(mix(float3(dot(_4624, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4624, float3(_325._m14)) * _4523, float3(0.0)), float3(2.2000000476837158203125));
                            float _16385;
                            do
                            {
                                if (_2791._m1[_1344._m0[_4220]]._m2.x < 0.0)
                                {
                                    _16385 = 1.0;
                                    break;
                                }
                                float2 _4700 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _4707 = _2791._m1[_1344._m0[_4220]]._m2 / _4700;
                                float3 _4717 = _3297._m0 - _2791._m1[_1344._m0[_4220]]._m0.xyz;
                                float _4729 = ((_2791._m1[_1344._m0[_4220]]._m0.w * 3.0) * (length(_4717) / _2791._m1[_1344._m0[_4220]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4751 = (_3297._m0 + ((_3297._m1 * _4729) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_4717)), 0.0)))) - _2791._m1[_1344._m0[_4220]]._m0.xyz;
                                float _4757 = length(_4751) / _2791._m1[_1344._m0[_4220]]._m0.w;
                                float3 _4888 = abs(_4751);
                                float _4890 = _4888.x;
                                float _4892 = _4888.y;
                                bool _4893 = _4890 >= _4892;
                                bool _4901;
                                if (_4893)
                                {
                                    _4901 = _4890 >= _4888.z;
                                }
                                else
                                {
                                    _4901 = _4893;
                                }
                                int _16330;
                                if (_4901)
                                {
                                    _16330 = (_4751.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4927 = _4892 >= _4890;
                                    bool _4935;
                                    if (_4927)
                                    {
                                        _4935 = _4892 >= _4888.z;
                                    }
                                    else
                                    {
                                        _4935 = _4927;
                                    }
                                    int _16332;
                                    if (_4935)
                                    {
                                        _16332 = (_4751.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16332 = (_4751.z > 0.0) ? 4 : 5;
                                    }
                                    _16330 = _16332;
                                }
                                float3 _16335;
                                float3 _16340;
                                if (_16330 == 0)
                                {
                                    _16340 = float3(0.0, -1.0, 0.0);
                                    _16335 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16336;
                                    float3 _16341;
                                    if (_16330 == 1)
                                    {
                                        _16341 = float3(0.0, -1.0, 0.0);
                                        _16336 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16337;
                                        float3 _16342;
                                        if (_16330 == 2)
                                        {
                                            _16342 = float3(0.0, 0.0, 1.0);
                                            _16337 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4999 = _16330 == 3;
                                            float3 _16338;
                                            if (_4999)
                                            {
                                                _16338 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16338 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16330 == 4));
                                            }
                                            _16342 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4999));
                                            _16337 = _16338;
                                        }
                                        _16341 = _16342;
                                        _16336 = _16337;
                                    }
                                    _16340 = _16341;
                                    _16335 = _16336;
                                }
                                float2 _4769 = float2(0.5) / _4700;
                                float2 _4772 = _4707 + _4769;
                                float2 _4778 = (_4707 + float2(0.03125)) - _4769;
                                float _4785 = _4523 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                int _16345;
                                if (_4785 > 0.300000011920928955078125)
                                {
                                    _16345 = 1;
                                }
                                else
                                {
                                    _16345 = (_4785 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4798 = max(1, (_325._m18 / _16345));
                                float _16347;
                                _16347 = 0.0;
                                float _4872;
                                for (int _16346 = 0; _16346 < _4798; _16347 = _4872, _16346++)
                                {
                                    float3 _4844 = _4751 + (((_16335 * ((_3907 * _2406[_16346].x) - (_3905 * _2406[_16346].y))) - (_16340 * ((_3905 * _2406[_16346].x) + (_3907 * _2406[_16346].y)))) * _4729);
                                    float3 _5016 = abs(_4844);
                                    float _5018 = _5016.x;
                                    float _5020 = _5016.y;
                                    bool _5021 = _5018 >= _5020;
                                    bool _5029;
                                    if (_5021)
                                    {
                                        _5029 = _5018 >= _5016.z;
                                    }
                                    else
                                    {
                                        _5029 = _5021;
                                    }
                                    float _16348;
                                    float _16353;
                                    float _16358;
                                    int _16363;
                                    if (_5029)
                                    {
                                        bool _5035 = _4844.x > 0.0;
                                        float _16349;
                                        if (_5035)
                                        {
                                            _16349 = -_4844.z;
                                        }
                                        else
                                        {
                                            _16349 = _4844.z;
                                        }
                                        _16363 = _5035 ? 0 : 1;
                                        _16358 = _5018;
                                        _16353 = -_4844.y;
                                        _16348 = _16349;
                                    }
                                    else
                                    {
                                        bool _5055 = _5020 >= _5018;
                                        bool _5063;
                                        if (_5055)
                                        {
                                            _5063 = _5020 >= _5016.z;
                                        }
                                        else
                                        {
                                            _5063 = _5055;
                                        }
                                        float _16350;
                                        float _16355;
                                        float _16360;
                                        int _16365;
                                        if (_5063)
                                        {
                                            bool _5069 = _4844.y > 0.0;
                                            float _16356;
                                            if (_5069)
                                            {
                                                _16356 = _4844.z;
                                            }
                                            else
                                            {
                                                _16356 = -_4844.z;
                                            }
                                            _16365 = _5069 ? 2 : 3;
                                            _16360 = _5020;
                                            _16355 = _16356;
                                            _16350 = _4844.x;
                                        }
                                        else
                                        {
                                            bool _5087 = _4844.z > 0.0;
                                            float _16352;
                                            if (_5087)
                                            {
                                                _16352 = _4844.x;
                                            }
                                            else
                                            {
                                                _16352 = -_4844.x;
                                            }
                                            _16365 = _5087 ? 4 : 5;
                                            _16360 = _5016.z;
                                            _16355 = -_4844.y;
                                            _16350 = _16352;
                                        }
                                        _16363 = _16365;
                                        _16358 = _16360;
                                        _16353 = _16355;
                                        _16348 = _16350;
                                    }
                                    float2 _5112 = (float2(_16348, _16353) / float2(2.0 * _16358)) + float2(0.5);
                                    _5112.y = 1.0 - _5112.y;
                                    float3 _4868 = float3(fast::clamp(_4707 + (_5112 * float2(0.03125)), _4772, _4778), _4757);
                                    float _16368;
                                    do
                                    {
                                        if (_16363 == 0)
                                        {
                                            _16368 = _2139.sample_compare(_2139Smplr, _4868.xy, _4757);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16363 == 1)
                                            {
                                                _16368 = _2150.sample_compare(_2150Smplr, _4868.xy, _4757);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16363 == 2)
                                                {
                                                    _16368 = _2161.sample_compare(_2161Smplr, _4868.xy, _4757);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16363 == 3)
                                                    {
                                                        _16368 = _2172.sample_compare(_2172Smplr, _4868.xy, _4757);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16363 == 4)
                                                        {
                                                            _16368 = _2183.sample_compare(_2183Smplr, _4868.xy, _4757);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16368 = _2190.sample_compare(_2190Smplr, _4868.xy, _4757);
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
                                    _4872 = _16347 + _16368;
                                }
                                _16385 = _16347 / float(_4798);
                                break;
                            } while(false);
                            if (_16385 <= 0.0)
                            {
                                _16480 = _15882;
                                _16479 = _15879;
                                break;
                            }
                            _16480 = _15882 + ((_4637 * _16327) * _16385);
                            _16479 = _15879 + (((_4637 * _16385) * _14446.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4537 + _3302), _15864)), _15863.w));
                            break;
                        } while(false);
                    }
                    _15881 = _15882;
                    _15878 = _15879;
                }
                else
                {
                    _15881 = float3(0.0);
                    _15878 = float3(0.0);
                }
                float3 _15877;
                float3 _15880;
                _15880 = _15881;
                _15877 = _15878;
                spvUnsafeArray<uint4, 4> _4188;
                float3 _16672;
                float3 _16673;
                for (int _15868 = 0; _15868 < _2821._m0; _15880 = _16673, _15877 = _16672, _15868++)
                {
                    _4188[0] = _2828._m0[0u];
                    _4188[1] = _2828._m0[1u];
                    _4188[2] = _2828._m0[2u];
                    _4188[3] = _2828._m0[3u];
                    if ((_4188[_15868 >> 7][(_15868 >> 5) & 3] & (1u << uint(_15868 & 31))) != 0u)
                    {
                        float3 _16299;
                        float3 _16300;
                        do
                        {
                            float3 _5238 = _2821._m1[_15868]._m0.xyz - _3297._m0;
                            float _5247 = fast::clamp(1.0 - (length(_5238) / _2821._m1[_15868]._m0.w), 0.0, 1.0);
                            if (_5247 <= 0.0)
                            {
                                _16300 = _15880;
                                _16299 = _15877;
                                break;
                            }
                            float3 _5261 = fast::normalize(_325._m2 * float4(_5238, 0.0)).xyz;
                            float _5276 = dot(_5261, _15864);
                            float _16147;
                            if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                            {
                                _16147 = abs(_5276);
                            }
                            else
                            {
                                _16147 = fast::max(0.0, _5276);
                            }
                            if ((_5247 * _16147) <= 0.0)
                            {
                                _16300 = _15880;
                                _16299 = _15877;
                                break;
                            }
                            float3 _5348 = (_2821._m1[_15868]._m1.xyz * _2821._m1[_15868]._m1.w) * _325._m13;
                            float3 _5361 = powr(fast::max(mix(float3(dot(_5348, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5348, float3(_325._m14)) * _5247, float3(0.0)), float3(2.2000000476837158203125));
                            float _16205;
                            do
                            {
                                if (_2821._m1[_15868]._m2.x < 0.0)
                                {
                                    _16205 = 1.0;
                                    break;
                                }
                                float2 _5424 = float2(int2(_2139.get_width(), _2139.get_height()));
                                float2 _5431 = _2821._m1[_15868]._m2 / _5424;
                                float3 _5441 = _3297._m0 - _2821._m1[_15868]._m0.xyz;
                                float _5453 = ((_2821._m1[_15868]._m0.w * 3.0) * (length(_5441) / _2821._m1[_15868]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5475 = (_3297._m0 + ((_3297._m1 * _5453) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_5441)), 0.0)))) - _2821._m1[_15868]._m0.xyz;
                                float _5481 = length(_5475) / _2821._m1[_15868]._m0.w;
                                float3 _5612 = abs(_5475);
                                float _5614 = _5612.x;
                                float _5616 = _5612.y;
                                bool _5617 = _5614 >= _5616;
                                bool _5625;
                                if (_5617)
                                {
                                    _5625 = _5614 >= _5612.z;
                                }
                                else
                                {
                                    _5625 = _5617;
                                }
                                int _16150;
                                if (_5625)
                                {
                                    _16150 = (_5475.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5651 = _5616 >= _5614;
                                    bool _5659;
                                    if (_5651)
                                    {
                                        _5659 = _5616 >= _5612.z;
                                    }
                                    else
                                    {
                                        _5659 = _5651;
                                    }
                                    int _16152;
                                    if (_5659)
                                    {
                                        _16152 = (_5475.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16152 = (_5475.z > 0.0) ? 4 : 5;
                                    }
                                    _16150 = _16152;
                                }
                                float3 _16155;
                                float3 _16160;
                                if (_16150 == 0)
                                {
                                    _16160 = float3(0.0, -1.0, 0.0);
                                    _16155 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16156;
                                    float3 _16161;
                                    if (_16150 == 1)
                                    {
                                        _16161 = float3(0.0, -1.0, 0.0);
                                        _16156 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16157;
                                        float3 _16162;
                                        if (_16150 == 2)
                                        {
                                            _16162 = float3(0.0, 0.0, 1.0);
                                            _16157 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5723 = _16150 == 3;
                                            float3 _16158;
                                            if (_5723)
                                            {
                                                _16158 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16158 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16150 == 4));
                                            }
                                            _16162 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5723));
                                            _16157 = _16158;
                                        }
                                        _16161 = _16162;
                                        _16156 = _16157;
                                    }
                                    _16160 = _16161;
                                    _16155 = _16156;
                                }
                                float2 _5493 = float2(0.5) / _5424;
                                float2 _5496 = _5431 + _5493;
                                float2 _5502 = (_5431 + float2(0.03125)) - _5493;
                                float _5509 = _5247 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                int _16165;
                                if (_5509 > 0.300000011920928955078125)
                                {
                                    _16165 = 1;
                                }
                                else
                                {
                                    _16165 = (_5509 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5522 = max(1, (_325._m18 / _16165));
                                float _16167;
                                _16167 = 0.0;
                                float _5596;
                                for (int _16166 = 0; _16166 < _5522; _16167 = _5596, _16166++)
                                {
                                    float3 _5568 = _5475 + (((_16155 * ((_3907 * _2406[_16166].x) - (_3905 * _2406[_16166].y))) - (_16160 * ((_3905 * _2406[_16166].x) + (_3907 * _2406[_16166].y)))) * _5453);
                                    float3 _5740 = abs(_5568);
                                    float _5742 = _5740.x;
                                    float _5744 = _5740.y;
                                    bool _5745 = _5742 >= _5744;
                                    bool _5753;
                                    if (_5745)
                                    {
                                        _5753 = _5742 >= _5740.z;
                                    }
                                    else
                                    {
                                        _5753 = _5745;
                                    }
                                    float _16168;
                                    float _16173;
                                    float _16178;
                                    int _16183;
                                    if (_5753)
                                    {
                                        bool _5759 = _5568.x > 0.0;
                                        float _16169;
                                        if (_5759)
                                        {
                                            _16169 = -_5568.z;
                                        }
                                        else
                                        {
                                            _16169 = _5568.z;
                                        }
                                        _16183 = _5759 ? 0 : 1;
                                        _16178 = _5742;
                                        _16173 = -_5568.y;
                                        _16168 = _16169;
                                    }
                                    else
                                    {
                                        bool _5779 = _5744 >= _5742;
                                        bool _5787;
                                        if (_5779)
                                        {
                                            _5787 = _5744 >= _5740.z;
                                        }
                                        else
                                        {
                                            _5787 = _5779;
                                        }
                                        float _16170;
                                        float _16175;
                                        float _16180;
                                        int _16185;
                                        if (_5787)
                                        {
                                            bool _5793 = _5568.y > 0.0;
                                            float _16176;
                                            if (_5793)
                                            {
                                                _16176 = _5568.z;
                                            }
                                            else
                                            {
                                                _16176 = -_5568.z;
                                            }
                                            _16185 = _5793 ? 2 : 3;
                                            _16180 = _5744;
                                            _16175 = _16176;
                                            _16170 = _5568.x;
                                        }
                                        else
                                        {
                                            bool _5811 = _5568.z > 0.0;
                                            float _16172;
                                            if (_5811)
                                            {
                                                _16172 = _5568.x;
                                            }
                                            else
                                            {
                                                _16172 = -_5568.x;
                                            }
                                            _16185 = _5811 ? 4 : 5;
                                            _16180 = _5740.z;
                                            _16175 = -_5568.y;
                                            _16170 = _16172;
                                        }
                                        _16183 = _16185;
                                        _16178 = _16180;
                                        _16173 = _16175;
                                        _16168 = _16170;
                                    }
                                    float2 _5836 = (float2(_16168, _16173) / float2(2.0 * _16178)) + float2(0.5);
                                    _5836.y = 1.0 - _5836.y;
                                    float3 _5592 = float3(fast::clamp(_5431 + (_5836 * float2(0.03125)), _5496, _5502), _5481);
                                    float _16188;
                                    do
                                    {
                                        if (_16183 == 0)
                                        {
                                            _16188 = _2139.sample_compare(_2139Smplr, _5592.xy, _5481);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16183 == 1)
                                            {
                                                _16188 = _2150.sample_compare(_2150Smplr, _5592.xy, _5481);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16183 == 2)
                                                {
                                                    _16188 = _2161.sample_compare(_2161Smplr, _5592.xy, _5481);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16183 == 3)
                                                    {
                                                        _16188 = _2172.sample_compare(_2172Smplr, _5592.xy, _5481);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16183 == 4)
                                                        {
                                                            _16188 = _2183.sample_compare(_2183Smplr, _5592.xy, _5481);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16188 = _2190.sample_compare(_2190Smplr, _5592.xy, _5481);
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
                                    _5596 = _16167 + _16188;
                                }
                                _16205 = _16167 / float(_5522);
                                break;
                            } while(false);
                            if (_16205 <= 0.0)
                            {
                                _16300 = _15880;
                                _16299 = _15877;
                                break;
                            }
                            _16300 = _15880 + ((_5361 * _16147) * _16205);
                            _16299 = _15877 + (((_5361 * _16205) * _14446.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5261 + _3302), _15864)), _15863.w));
                            break;
                        } while(false);
                        _16673 = _16300;
                        _16672 = _16299;
                    }
                    else
                    {
                        _16673 = _15880;
                        _16672 = _15877;
                    }
                }
                float3 _15931;
                do
                {
                    float4 _6012 = _1401.sample(_1401Smplr, _3297._m7);
                    float3 _6020 = ((_6012.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5938 = length(_6020);
                    if (_5938 == 0.0)
                    {
                        _15931 = _15880;
                        break;
                    }
                    float _5964 = _5938 * ((dot(_3297._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6020)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5964 == 0.0)
                    {
                        _15931 = _15880;
                        break;
                    }
                    float3 _5980 = (_3297._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6035 = floor(_5980);
                    float3 _6038 = _5980 - _6035;
                    float3 _6046 = (_6038 * _6038) * (float3(3.0) - (_6038 * 2.0));
                    float3 _6120 = fract(_6035 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6129 = _6120 + float3(dot(_6120, _6120.yxz + float3(19.1900005340576171875)));
                    float _6131 = _6129.x;
                    float _6133 = _6129.y;
                    float _6136 = _6129.z;
                    float3 _6163 = fract((_6035 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6172 = _6163 + float3(dot(_6163, _6163.yxz + float3(19.1900005340576171875)));
                    float _6174 = _6172.x;
                    float _6176 = _6172.y;
                    float _6179 = _6172.z;
                    float _6060 = _6046.x;
                    float3 _6206 = fract((_6035 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6215 = _6206 + float3(dot(_6206, _6206.yxz + float3(19.1900005340576171875)));
                    float _6217 = _6215.x;
                    float _6219 = _6215.y;
                    float _6222 = _6215.z;
                    float3 _6249 = fract((_6035 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6258 = _6249 + float3(dot(_6249, _6249.yxz + float3(19.1900005340576171875)));
                    float _6260 = _6258.x;
                    float _6262 = _6258.y;
                    float _6265 = _6258.z;
                    float _6078 = _6046.z;
                    float3 _6292 = fract((_6035 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6301 = _6292 + float3(dot(_6292, _6292.yxz + float3(19.1900005340576171875)));
                    float _6303 = _6301.x;
                    float _6305 = _6301.y;
                    float _6308 = _6301.z;
                    float3 _6335 = fract((_6035 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6344 = _6335 + float3(dot(_6335, _6335.yxz + float3(19.1900005340576171875)));
                    float _6346 = _6344.x;
                    float _6348 = _6344.y;
                    float _6351 = _6344.z;
                    float3 _6378 = fract((_6035 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6387 = _6378 + float3(dot(_6378, _6378.yxz + float3(19.1900005340576171875)));
                    float _6389 = _6387.x;
                    float _6391 = _6387.y;
                    float _6394 = _6387.z;
                    float3 _6421 = fract((_6035 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6430 = _6421 + float3(dot(_6421, _6421.yxz + float3(19.1900005340576171875)));
                    float _6432 = _6430.x;
                    float _6434 = _6430.y;
                    float _6437 = _6430.z;
                    float _6115 = mix(mix(mix(dot(_6038, float3(-1.0) + (fract(float3((_6131 + _6133) * _6136, (_6131 + _6136) * _6133, (_6133 + _6136) * _6131)) * 2.0)), dot(_6038 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6174 + _6176) * _6179, (_6174 + _6179) * _6176, (_6176 + _6179) * _6174)) * 2.0)), _6060), mix(dot(_6038 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6217 + _6219) * _6222, (_6217 + _6222) * _6219, (_6219 + _6222) * _6217)) * 2.0)), dot(_6038 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6260 + _6262) * _6265, (_6260 + _6265) * _6262, (_6262 + _6265) * _6260)) * 2.0)), _6060), _6078), mix(mix(dot(_6038 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6303 + _6305) * _6308, (_6303 + _6308) * _6305, (_6305 + _6308) * _6303)) * 2.0)), dot(_6038 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6346 + _6348) * _6351, (_6346 + _6351) * _6348, (_6348 + _6351) * _6346)) * 2.0)), _6060), mix(dot(_6038 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6389 + _6391) * _6394, (_6389 + _6394) * _6391, (_6391 + _6394) * _6389)) * 2.0)), dot(_6038 - float3(1.0), float3(-1.0) + (fract(float3((_6432 + _6434) * _6437, (_6432 + _6437) * _6434, (_6434 + _6437) * _6432)) * 2.0)), _6060), _6078), _6046.y);
                    _15931 = _15880 + fast::max(float3(0.0), ((_4344 + _15880) * _5964) * fast::clamp(powr(1.019999980926513671875 - abs(_6115), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6482 = (_999._m7 & 112) != int(0u);
                bool _6486 = (_999._m7 & 8) != int(0u);
                bool _6489 = _999._m14 != 0;
                float3 _15933;
                float3 _15934;
                _15934 = _15931;
                _15933 = _15877;
                float3 _16686;
                float3 _16687;
                float _16832;
                float _16062;
                for (int _15932 = 0; _15932 < _325._m27; _16062 = _16832, _15934 = _16687, _15933 = _16686, _15932++)
                {
                    float3 _6509 = fast::normalize(_325._m2 * float4(_325._m29[_15932]._m0.xyz, 0.0)).xyz;
                    float _6513 = dot(_6509, _15864);
                    float _16030;
                    if ((_6482 || _6486) || _6489)
                    {
                        _16030 = abs(_6513);
                    }
                    else
                    {
                        _16030 = fast::max(0.0, _6513);
                    }
                    if (_16030 <= 0.0)
                    {
                        _16832 = _16062;
                        _16687 = _15934;
                        _16686 = _15933;
                        continue;
                    }
                    float _16076;
                    if (_325._m29[_15932]._m5 > 0.0)
                    {
                        float _6628 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15932]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6628 <= 0.0)
                        {
                            _16832 = _16062;
                            _16687 = _15934;
                            _16686 = _15933;
                            continue;
                        }
                        _16076 = _6628;
                    }
                    else
                    {
                        _16076 = 1.0;
                    }
                    float _16057;
                    do
                    {
                        if (_325._m29[_15932]._m3 == 0)
                        {
                            _16057 = 1.0;
                            break;
                        }
                        float2 _6680 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                        bool _16049;
                        float _16058;
                        int _16033 = 0;
                        for (;;)
                        {
                            if (_16033 < _325._m29[_15932]._m3)
                            {
                                int _6763 = _16033 / 4;
                                int _6765 = spvSMod(_16033, 4);
                                float4 _6781 = _325._m29[_15932]._m7[_16033] * float4(_3297._m0 + (_4290 * _325._m29[_15932]._m2[_6763][_6765]), 1.0);
                                float _6784 = _6781.x * 0.5;
                                float _6785 = _6784 + 0.5;
                                float _6788 = _6781.y * 0.5;
                                float _6789 = 0.5 - _6788;
                                float _6791 = _6781.z;
                                float3 _6792 = float3(_6785, _6789, _6791);
                                float _6808 = _6680.x * 2.0;
                                float _6809 = fast::min(fast::min(_6785, _6789), fast::min(0.5 - _6784, _6788 + 0.5)) - _6808;
                                if ((isunordered(_6809, 0.0) || _6809 < 0.0))
                                {
                                    _16033++;
                                    continue;
                                }
                                float _6857 = float(_325._m29[_15932]._m4 + _16033);
                                int _16034;
                                float _16035;
                                _16035 = 0.0;
                                _16034 = -1;
                                float _16056;
                                for (; _16034 <= 1; _16035 = _16056, _16034++)
                                {
                                    _16056 = _16035;
                                    for (int _16054 = -1; _16054 <= 1; )
                                    {
                                        float4 _6884 = float4(_6792.xy + (float2(float(_16034), float(_16054)) * _6680), _6857, _6791);
                                        _16056 += _1709.sample_compare(_1709Smplr, _6884.xy, uint(rint(_6884.z)), _6791);
                                        _16054++;
                                        continue;
                                    }
                                }
                                float _6898 = _16035 * 0.111111111938953399658203125;
                                int _6829 = _16033 + 1;
                                bool _6835 = _325._m29[_15932]._m6 > 0.0;
                                float _16036;
                                if ((_6829 == _325._m29[_15932]._m3) && _6835)
                                {
                                    _16036 = mix(1.0, _6898, fast::clamp(_6809 / _325._m29[_15932]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16036 = _6898;
                                }
                                float _6705 = _6809 * 10.0;
                                bool _6707 = _6705 < 1.0;
                                bool _6714;
                                if (_6707)
                                {
                                    _6714 = _6829 < _325._m29[_15932]._m3;
                                }
                                else
                                {
                                    _6714 = _6707;
                                }
                                float _16046;
                                if (_6714)
                                {
                                    float4 _6923 = _325._m29[_15932]._m7[_6829] * float4(_3297._m0 + (_4290 * _325._m29[_15932]._m2[_6829 / 4][spvSMod(_6829, 4)]), 1.0);
                                    float _6926 = _6923.x * 0.5;
                                    float _6927 = _6926 + 0.5;
                                    float _6930 = _6923.y * 0.5;
                                    float _6931 = 0.5 - _6930;
                                    float _6933 = _6923.z;
                                    float3 _6934 = float3(_6927, _6931, _6933);
                                    float _6951 = fast::min(fast::min(_6927, _6931), fast::min(0.5 - _6926, _6930 + 0.5)) - _6808;
                                    float _16047;
                                    if (_6951 >= 0.0)
                                    {
                                        float _6999 = float(_325._m29[_15932]._m4 + _6829);
                                        int _16041;
                                        float _16042;
                                        _16042 = 0.0;
                                        _16041 = -1;
                                        float _16053;
                                        for (; _16041 <= 1; _16042 = _16053, _16041++)
                                        {
                                            _16053 = _16042;
                                            for (int _16051 = -1; _16051 <= 1; )
                                            {
                                                float4 _7026 = float4(_6934.xy + (float2(float(_16041), float(_16051)) * _6680), _6999, _6933);
                                                _16053 += _1709.sample_compare(_1709Smplr, _7026.xy, uint(rint(_7026.z)), _6933);
                                                _16051++;
                                                continue;
                                            }
                                        }
                                        float _7040 = _16042 * 0.111111111938953399658203125;
                                        float _16043;
                                        if (((_16033 + 2) == _325._m29[_15932]._m3) && _6835)
                                        {
                                            _16043 = mix(1.0, _7040, fast::clamp(_6951 / _325._m29[_15932]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16043 = _7040;
                                        }
                                        _16047 = mix(_16043, _16036, _6705);
                                    }
                                    else
                                    {
                                        float _16048;
                                        if (_6835)
                                        {
                                            _16048 = mix(1.0, _16036, _6705);
                                        }
                                        else
                                        {
                                            _16048 = _16036;
                                        }
                                        _16047 = _16048;
                                    }
                                    _16046 = _16047;
                                }
                                else
                                {
                                    _16046 = _16036;
                                }
                                _16058 = _16046;
                                _16049 = true;
                                break;
                            }
                            else
                            {
                                _16058 = _16062;
                                _16049 = false;
                                break;
                            }
                        }
                        if (_16049)
                        {
                            _16057 = _16058;
                            break;
                        }
                        _16057 = 1.0;
                        break;
                    } while(false);
                    float _6555 = _16076 * _16057;
                    if (_6555 <= 0.0)
                    {
                        _16832 = _16057;
                        _16687 = _15934;
                        _16686 = _15933;
                        continue;
                    }
                    float3 _7060 = (_325._m29[_15932]._m1.xyz * _325._m29[_15932]._m1.w) * _325._m13;
                    float3 _7073 = powr(fast::max(mix(float3(dot(_7060, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7060, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16832 = _16057;
                    _16687 = _15934 + ((_7073 * _16030) * _6555);
                    _16686 = _15933 + (((_7073 * _6555) * _14446.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6509 + _3302), _15864)), _15863.w));
                }
                _15941 = _15933;
                _15936 = _15934;
                _15935 = _4344;
            }
            else
            {
                _15941 = float3(0.0);
                _15936 = float3(0.0);
                _15935 = float3(0.0);
            }
            float3 _15950;
            float3 _15951;
            float3 _15952;
            if (_3893 > 0.0)
            {
                float3 _3931 = float3(_3893);
                bool _7125;
                if (_3317)
                {
                    _7125 = (_999._m7 & 120) == 0;
                }
                else
                {
                    _7125 = _3317;
                }
                float3 _7128 = fast::normalize(_3297._m1);
                float3 _15938;
                _15938 = float3(0.0);
                float3 _16688;
                for (int _15937 = 0; _15937 < _325._m27; _15938 = _16688, _15937++)
                {
                    float _7141 = dot(_325._m29[_15937]._m0.xyz, _7128);
                    float _16008;
                    if (_7125)
                    {
                        _16008 = fast::max(0.0, _7141);
                    }
                    else
                    {
                        _16008 = abs(_7141);
                    }
                    if (_16008 <= 0.0)
                    {
                        _16688 = _15938;
                        continue;
                    }
                    float _16010;
                    if (_325._m29[_15937]._m5 > 0.0)
                    {
                        _16010 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15937]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16010 = 1.0;
                    }
                    float _16023;
                    if (_16010 > 0.0)
                    {
                        float _16013;
                        do
                        {
                            int _7257 = _325._m29[_15937]._m3 - 1;
                            if (_7257 < 0)
                            {
                                _16013 = 1.0;
                                break;
                            }
                            float4 _7338 = _325._m29[_15937]._m7[_7257] * float4(_3297._m0 + (_7128 * _325._m29[_15937]._m2[_7257 / 4][spvSMod(_7257, 4)]), 1.0);
                            float _7341 = _7338.x * 0.5;
                            float _7342 = _7341 + 0.5;
                            float _7345 = _7338.y * 0.5;
                            float _7346 = 0.5 - _7345;
                            float _7348 = _7338.z;
                            float _7366 = fast::min(fast::min(_7342, _7346), fast::min(0.5 - _7341, _7345 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7366, 0.0) || _7366 < 0.0))
                            {
                                _16013 = 1.0;
                                break;
                            }
                            float4 _7293 = float4(_7342, _7346, float(_325._m29[_15937]._m4 + _7257), _7348);
                            float _7295 = _1709.sample_compare(_1709Smplr, _7293.xy, uint(rint(_7293.z)), _7348);
                            float _16012;
                            if (_325._m29[_15937]._m6 > 0.0)
                            {
                                _16012 = mix(1.0, _7295, fast::clamp(_7366 / _325._m29[_15937]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16012 = _7295;
                            }
                            _16013 = _16012;
                            break;
                        } while(false);
                        _16023 = _16010 * _16013;
                    }
                    else
                    {
                        _16023 = _16010;
                    }
                    float3 _7388 = (_325._m29[_15937]._m1.xyz * _325._m29[_15937]._m1.w) * _325._m13;
                    _16688 = _15938 + ((powr(fast::max(mix(float3(dot(_7388, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7388, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16008) * _16023);
                }
                _15952 = mix(_15935, _3297._m9, _3931);
                _15951 = mix(_15936, _3297._m10 + _15938, _3931);
                _15950 = _15941 * (1.0 - _3893);
            }
            else
            {
                _15952 = _15935;
                _15951 = _15936;
                _15950 = _15941;
            }
            float4 _3452 = out.m_3291;
            float3 _7422 = powr(fast::max((powr(fast::max(_3452.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15952 * (1.0 - (in.m_3239 * _325._m16))) + _15951)) + _15950, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3291.x = _7422.x;
            out.m_3291.y = _7422.y;
            out.m_3291.z = _7422.z;
            float4 _3465 = out.m_3291;
            float _7430 = _325._m6.w * _325._m34;
            float3 _7504 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7505 = -_7504;
            float _7457 = _7505.z;
            float _7461 = fast::min(_7457, _3297._m0.z);
            float _7465 = fast::max(_7457, _3297._m0.z);
            float _7468 = _7465 - _7461;
            float _15999;
            if (_7468 > 1.0)
            {
                _15999 = ((fast::min(_7465, _325._m35) - fast::min(_7461, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7461, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7465, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7468;
            }
            else
            {
                _15999 = exp((-fast::max((0.5 * (_7461 + _7465)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3478 = mix(_3465.xyz, _325._m6.xyz, float3(_7430 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3307 * mix(_15999, 1.0, _325._m36))));
            out.m_3291.x = _3478.x;
            out.m_3291.y = _3478.y;
            out.m_3291.z = _3478.z;
            float _16004;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _16004 = 0.0;
                    break;
                }
                float _16000;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _16000 = 0.0;
                        break;
                    }
                    _16000 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7505, _3297._m0));
                    break;
                } while(false);
                float _16003;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _16003 = 0.0;
                        break;
                    }
                    float _16002;
                    _16002 = 0.0;
                    for (int _16001 = 0; _16001 < 16; )
                    {
                        float2 _7672 = mix(_7505.xy, _3297._m0.xy, float2((float(_16001) + 0.5) * 0.0625));
                        float2 _7683 = fast::min(_7672 - _325._m8.xy, _325._m8.zw - _7672);
                        _16002 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7683.x, _7683.y)));
                        _16001++;
                        continue;
                    }
                    _16003 = 1.0 - exp(-(((_16002 * 0.375) * distance(_7505.xy, _3297._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _16004 = _325._m6.w * fast::max(_16000, _16003);
                break;
            } while(false);
            if (_16004 > 0.0)
            {
                float4 _3494 = out.m_3291;
                float3 _7723 = fast::normalize(_3297._m0 + _7504);
                float4 _7757 = _898.sample(_898Smplr, float3(-_7723.x, _7723.yz));
                float _7780 = fast::max(dot(_7723, _325._m31.xyz), 0.0);
                float _7784 = 1.0 - abs(_7723.z);
                float _16006;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _16006 = 0.0;
                        break;
                    }
                    float3 _7839 = fast::normalize(_7723);
                    float _7841 = _7839.z;
                    float _16005;
                    if (_7841 > 0.0)
                    {
                        _16005 = fast::clamp((fast::max(_325._m35 - _7457, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7457, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7841 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16005 = 1.0;
                    }
                    _16006 = (_7430 * (1.0 - smoothstep(0.0, _325._m7.z, _7841))) * mix(_16005, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3502 = mix(_3494.xyz, mix((_7757.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7780 * _7780) * _7780) * _7780) * _7784) * _7784) + (0.5 * powr(_7780, 64.0)))), _325._m6.xyz, float3(fast::max(_16006, _325._m6.w * _325._m30.w))), float3(_16004));
                out.m_3291.x = _3502.x;
                out.m_3291.y = _3502.y;
                out.m_3291.z = _3502.z;
            }
        }
        else
        {
            float4 _14996;
            if ((_999._m14 & 33554432) == 33554432)
            {
                float3 _7971 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7972 = -_7971;
                float3 _7927 = fast::normalize(_3297._m0 + _7971);
                float3 _7932 = faceforward(fast::normalize(_3297._m1), _7927, _3297._m1);
                float _7937 = fast::clamp(1.0 + dot(_7932, _7927), 0.0, 1.0);
                float3 _7940 = reflect(_7927, _7932);
                float4 _7988 = _898.sample(_898Smplr, float3(-_7940.x, _7940.yz));
                float _8011 = fast::max(dot(_7940, _325._m31.xyz), 0.0);
                float _8015 = 1.0 - abs(_7940.z);
                float _14995;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14995 = 0.0;
                        break;
                    }
                    float3 _8070 = fast::normalize(_7940);
                    float _8072 = _8070.z;
                    float _14994;
                    if (_8072 > 0.0)
                    {
                        float _8076 = _7972.z;
                        _14994 = fast::clamp((fast::max(_325._m35 - _8076, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8076, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8072 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14994 = 1.0;
                    }
                    _14995 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8072))) * mix(_14994, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _7999 = mix((_7988.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_8011 * _8011) * _8011) * _8011) * _8015) * _8015) + (0.5 * powr(_8011, 64.0)))), _325._m6.xyz, float3(fast::max(_14995, _325._m6.w * _325._m30.w)));
                _14996 = float4(_7999, mix(0.07999999821186065673828125, 1.0, (((_7937 * _7937) * _7937) * _7937) * _7937)) * _3297._m8;
            }
            else
            {
                float4 _14993;
                do
                {
                    if ((_999._m14 & 2048) == 2048)
                    {
                        _14993 = mix(_1114.sample(_1114Smplr, _3297._m6), _1118.sample(_1118Smplr, _3297._m6), float4(_999._m21));
                        break;
                    }
                    _14993 = _1114.sample(_1114Smplr, _3297._m6);
                    break;
                } while(false);
                _14996 = _14993 * _3297._m8;
            }
            float4 _14999;
            if (_325._m26 == 2)
            {
                float3 _14997;
                do
                {
                    int3 _8234 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8261 = (((((_8234.z * int(_325._m5._m3.y)) + _8234.y) * int(_325._m5._m3.x)) + _8234.x) * 2) + 1;
                    if (_1327._m0[_8261] < 3)
                    {
                        _14997 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_8261] < 6)
                        {
                            _14997 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1327._m0[_8261] < 9)
                            {
                                _14997 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14997 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8183 = _14997 * (0.5 + dot(_14996.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14699 = _14996;
                _14699.x = _8183.x;
                _14699.y = _8183.y;
                _14699.z = _8183.z;
                _14999 = _14699;
            }
            else
            {
                _14999 = _14996;
            }
            out.m_3291 = _14999;
            if ((_999._m14 & 65536) == 65536)
            {
                float _8298 = fast::clamp((_3307 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15199;
                float3 _15200;
                float3 _15205;
                if (_8298 < 1.0)
                {
                    float4 _15127;
                    float3 _15128;
                    if ((_999._m14 & 131072) == 131072)
                    {
                        _15128 = fast::normalize(_3297._m3);
                        _15127 = float4(_14999.xyz, powr(1.0 + _999._m11, 4.0));
                    }
                    else
                    {
                        float3 _8430 = float3(_3297._m6, 1.0);
                        float3 _8441 = float3(_999._m9, _999._m9, 1.0);
                        float3 _8465 = float3(_3297._m6, 2.0);
                        float4 _8466 = _975.sample(_975Smplr, _8465.xy, uint(rint(_8465.z)));
                        float2 _8498;
                        _8498.x = _975.calculate_clamped_lod(_975Smplr, _3297._m6);
                        _8498.y = _975.calculate_unclamped_lod(_975Smplr, _3297._m6);
                        float _8520 = powr(1.0 + (_999._m11 * _8466.w), 4.0);
                        _15128 = fast::normalize(float3x3(_3297._m4, _3297._m5, _3297._m3) * (((_975.sample(_975Smplr, _8430.xy, uint(rint(_8430.z))).xyz * 2.0) - float3(1.0)) * _8441));
                        _15127 = float4(_8466.xyz * _999._m10, _8520 * fast::min(1.0 / (1.0 + (_8520 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8430.xy, uint(rint(_8430.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8441), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8520 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8430.xy, uint(rint(_8430.z)), level(fast::max(1.0, _8498.x))).xyz * 2.0) - float3(1.0)) * _8441), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8572 = powr(fast::max(_15127.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14714;
                    _14714.x = _8572.x;
                    _14714.y = _8572.y;
                    _14714.z = _8572.z;
                    float _8580 = fract(sin(dot(_3297._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8310 = sin(_8580);
                    float _8312 = cos(_8580);
                    float3 _8695 = fast::normalize(_3297._m1);
                    float _8716 = 0.5 * _8695.z;
                    float4 _8754 = _1416.sample(_1416Smplr, _3297._m7);
                    float4 _8761 = _1416.sample(_1416Smplr, _3297._m7);
                    float _8726 = fast::max(0.25, _8754.y) * (1.0 - (_8761.x * _325._m16));
                    float3 _15130;
                    _15130 = float3(0.0);
                    for (int _15129 = 0; _15129 < _325._m27; )
                    {
                        float3 _8814 = (_325._m29[_15129]._m1.xyz * _325._m29[_15129]._m1.w) * _325._m13;
                        _15130 += (powr(fast::max(mix(float3(dot(_8814, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8814, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15129]._m0.z, 0.0));
                        _15129++;
                        continue;
                    }
                    float3 _8749 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8695, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8726, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8716)) + (((_15130 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8726), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8716));
                    float3 _15142;
                    float3 _15145;
                    if (_325._m23 == 0)
                    {
                        int3 _8855 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8876 = ((((_8855.z * int(_325._m5._m3.y)) + _8855.y) * int(_325._m5._m3.x)) + _8855.x) * 2;
                        int _8882 = _8876 + 1;
                        float3 _15143;
                        float3 _15146;
                        _15146 = float3(0.0);
                        _15143 = float3(0.0);
                        float3 _15764;
                        float3 _15765;
                        for (int _15131 = 0; _15131 < _1327._m0[_8882]; _15146 = _15765, _15143 = _15764, _15131++)
                        {
                            int _8625 = _1327._m0[_8876] + _15131;
                            do
                            {
                                float3 _8919 = _2791._m1[_1344._m0[_8625]]._m0.xyz - _3297._m0;
                                float _8928 = fast::clamp(1.0 - (length(_8919) / _2791._m1[_1344._m0[_8625]]._m0.w), 0.0, 1.0);
                                if (_8928 <= 0.0)
                                {
                                    _15765 = _15146;
                                    _15764 = _15143;
                                    break;
                                }
                                float3 _8942 = fast::normalize(_325._m2 * float4(_8919, 0.0)).xyz;
                                float _8957 = dot(_8942, _15128);
                                float _15612;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15612 = abs(_8957);
                                }
                                else
                                {
                                    _15612 = fast::max(0.0, _8957);
                                }
                                if ((_8928 * _15612) <= 0.0)
                                {
                                    _15765 = _15146;
                                    _15764 = _15143;
                                    break;
                                }
                                float3 _9029 = (_2791._m1[_1344._m0[_8625]]._m1.xyz * _2791._m1[_1344._m0[_8625]]._m1.w) * _325._m13;
                                float3 _9042 = powr(fast::max(mix(float3(dot(_9029, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9029, float3(_325._m14)) * _8928, float3(0.0)), float3(2.2000000476837158203125));
                                float _15670;
                                do
                                {
                                    if (_2791._m1[_1344._m0[_8625]]._m2.x < 0.0)
                                    {
                                        _15670 = 1.0;
                                        break;
                                    }
                                    float2 _9105 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9112 = _2791._m1[_1344._m0[_8625]]._m2 / _9105;
                                    float3 _9122 = _3297._m0 - _2791._m1[_1344._m0[_8625]]._m0.xyz;
                                    float _9134 = ((_2791._m1[_1344._m0[_8625]]._m0.w * 3.0) * (length(_9122) / _2791._m1[_1344._m0[_8625]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9156 = (_3297._m0 + ((_3297._m1 * _9134) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_9122)), 0.0)))) - _2791._m1[_1344._m0[_8625]]._m0.xyz;
                                    float _9162 = length(_9156) / _2791._m1[_1344._m0[_8625]]._m0.w;
                                    float3 _9293 = abs(_9156);
                                    float _9295 = _9293.x;
                                    float _9297 = _9293.y;
                                    bool _9298 = _9295 >= _9297;
                                    bool _9306;
                                    if (_9298)
                                    {
                                        _9306 = _9295 >= _9293.z;
                                    }
                                    else
                                    {
                                        _9306 = _9298;
                                    }
                                    int _15615;
                                    if (_9306)
                                    {
                                        _15615 = (_9156.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9332 = _9297 >= _9295;
                                        bool _9340;
                                        if (_9332)
                                        {
                                            _9340 = _9297 >= _9293.z;
                                        }
                                        else
                                        {
                                            _9340 = _9332;
                                        }
                                        int _15617;
                                        if (_9340)
                                        {
                                            _15617 = (_9156.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15617 = (_9156.z > 0.0) ? 4 : 5;
                                        }
                                        _15615 = _15617;
                                    }
                                    float3 _15620;
                                    float3 _15625;
                                    if (_15615 == 0)
                                    {
                                        _15625 = float3(0.0, -1.0, 0.0);
                                        _15620 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15621;
                                        float3 _15626;
                                        if (_15615 == 1)
                                        {
                                            _15626 = float3(0.0, -1.0, 0.0);
                                            _15621 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15622;
                                            float3 _15627;
                                            if (_15615 == 2)
                                            {
                                                _15627 = float3(0.0, 0.0, 1.0);
                                                _15622 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9404 = _15615 == 3;
                                                float3 _15623;
                                                if (_9404)
                                                {
                                                    _15623 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15623 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15615 == 4));
                                                }
                                                _15627 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9404));
                                                _15622 = _15623;
                                            }
                                            _15626 = _15627;
                                            _15621 = _15622;
                                        }
                                        _15625 = _15626;
                                        _15620 = _15621;
                                    }
                                    float2 _9174 = float2(0.5) / _9105;
                                    float2 _9177 = _9112 + _9174;
                                    float2 _9183 = (_9112 + float2(0.03125)) - _9174;
                                    float _9190 = _8928 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                    int _15630;
                                    if (_9190 > 0.300000011920928955078125)
                                    {
                                        _15630 = 1;
                                    }
                                    else
                                    {
                                        _15630 = (_9190 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9203 = max(1, (_325._m18 / _15630));
                                    float _15632;
                                    _15632 = 0.0;
                                    float _9277;
                                    for (int _15631 = 0; _15631 < _9203; _15632 = _9277, _15631++)
                                    {
                                        float3 _9249 = _9156 + (((_15620 * ((_8312 * _2406[_15631].x) - (_8310 * _2406[_15631].y))) - (_15625 * ((_8310 * _2406[_15631].x) + (_8312 * _2406[_15631].y)))) * _9134);
                                        float3 _9421 = abs(_9249);
                                        float _9423 = _9421.x;
                                        float _9425 = _9421.y;
                                        bool _9426 = _9423 >= _9425;
                                        bool _9434;
                                        if (_9426)
                                        {
                                            _9434 = _9423 >= _9421.z;
                                        }
                                        else
                                        {
                                            _9434 = _9426;
                                        }
                                        float _15633;
                                        float _15638;
                                        float _15643;
                                        int _15648;
                                        if (_9434)
                                        {
                                            bool _9440 = _9249.x > 0.0;
                                            float _15634;
                                            if (_9440)
                                            {
                                                _15634 = -_9249.z;
                                            }
                                            else
                                            {
                                                _15634 = _9249.z;
                                            }
                                            _15648 = _9440 ? 0 : 1;
                                            _15643 = _9423;
                                            _15638 = -_9249.y;
                                            _15633 = _15634;
                                        }
                                        else
                                        {
                                            bool _9460 = _9425 >= _9423;
                                            bool _9468;
                                            if (_9460)
                                            {
                                                _9468 = _9425 >= _9421.z;
                                            }
                                            else
                                            {
                                                _9468 = _9460;
                                            }
                                            float _15635;
                                            float _15640;
                                            float _15645;
                                            int _15650;
                                            if (_9468)
                                            {
                                                bool _9474 = _9249.y > 0.0;
                                                float _15641;
                                                if (_9474)
                                                {
                                                    _15641 = _9249.z;
                                                }
                                                else
                                                {
                                                    _15641 = -_9249.z;
                                                }
                                                _15650 = _9474 ? 2 : 3;
                                                _15645 = _9425;
                                                _15640 = _15641;
                                                _15635 = _9249.x;
                                            }
                                            else
                                            {
                                                bool _9492 = _9249.z > 0.0;
                                                float _15637;
                                                if (_9492)
                                                {
                                                    _15637 = _9249.x;
                                                }
                                                else
                                                {
                                                    _15637 = -_9249.x;
                                                }
                                                _15650 = _9492 ? 4 : 5;
                                                _15645 = _9421.z;
                                                _15640 = -_9249.y;
                                                _15635 = _15637;
                                            }
                                            _15648 = _15650;
                                            _15643 = _15645;
                                            _15638 = _15640;
                                            _15633 = _15635;
                                        }
                                        float2 _9517 = (float2(_15633, _15638) / float2(2.0 * _15643)) + float2(0.5);
                                        _9517.y = 1.0 - _9517.y;
                                        float3 _9273 = float3(fast::clamp(_9112 + (_9517 * float2(0.03125)), _9177, _9183), _9162);
                                        float _15653;
                                        do
                                        {
                                            if (_15648 == 0)
                                            {
                                                _15653 = _2139.sample_compare(_2139Smplr, _9273.xy, _9162);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15648 == 1)
                                                {
                                                    _15653 = _2150.sample_compare(_2150Smplr, _9273.xy, _9162);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15648 == 2)
                                                    {
                                                        _15653 = _2161.sample_compare(_2161Smplr, _9273.xy, _9162);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15648 == 3)
                                                        {
                                                            _15653 = _2172.sample_compare(_2172Smplr, _9273.xy, _9162);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15648 == 4)
                                                            {
                                                                _15653 = _2183.sample_compare(_2183Smplr, _9273.xy, _9162);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15653 = _2190.sample_compare(_2190Smplr, _9273.xy, _9162);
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
                                        _9277 = _15632 + _15653;
                                    }
                                    _15670 = _15632 / float(_9203);
                                    break;
                                } while(false);
                                if (_15670 <= 0.0)
                                {
                                    _15765 = _15146;
                                    _15764 = _15143;
                                    break;
                                }
                                _15765 = _15146 + ((_9042 * _15612) * _15670);
                                _15764 = _15143 + (((_9042 * _15670) * _14714.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8942 + _3302), _15128)), _15127.w));
                                break;
                            } while(false);
                        }
                        _15145 = _15146;
                        _15142 = _15143;
                    }
                    else
                    {
                        _15145 = float3(0.0);
                        _15142 = float3(0.0);
                    }
                    float3 _15141;
                    float3 _15144;
                    _15144 = _15145;
                    _15141 = _15142;
                    spvUnsafeArray<uint4, 4> _8593;
                    float3 _16508;
                    float3 _16509;
                    for (int _15132 = 0; _15132 < _2821._m0; _15144 = _16509, _15141 = _16508, _15132++)
                    {
                        _8593[0] = _2828._m0[0u];
                        _8593[1] = _2828._m0[1u];
                        _8593[2] = _2828._m0[2u];
                        _8593[3] = _2828._m0[3u];
                        if ((_8593[_15132 >> 7][(_15132 >> 5) & 3] & (1u << uint(_15132 & 31))) != 0u)
                        {
                            float3 _15584;
                            float3 _15585;
                            do
                            {
                                float3 _9643 = _2821._m1[_15132]._m0.xyz - _3297._m0;
                                float _9652 = fast::clamp(1.0 - (length(_9643) / _2821._m1[_15132]._m0.w), 0.0, 1.0);
                                if (_9652 <= 0.0)
                                {
                                    _15585 = _15144;
                                    _15584 = _15141;
                                    break;
                                }
                                float3 _9666 = fast::normalize(_325._m2 * float4(_9643, 0.0)).xyz;
                                float _9681 = dot(_9666, _15128);
                                float _15432;
                                if ((((_999._m7 & 112) != int(0u)) || ((_999._m7 & 8) != int(0u))) || (_999._m14 != 0))
                                {
                                    _15432 = abs(_9681);
                                }
                                else
                                {
                                    _15432 = fast::max(0.0, _9681);
                                }
                                if ((_9652 * _15432) <= 0.0)
                                {
                                    _15585 = _15144;
                                    _15584 = _15141;
                                    break;
                                }
                                float3 _9753 = (_2821._m1[_15132]._m1.xyz * _2821._m1[_15132]._m1.w) * _325._m13;
                                float3 _9766 = powr(fast::max(mix(float3(dot(_9753, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9753, float3(_325._m14)) * _9652, float3(0.0)), float3(2.2000000476837158203125));
                                float _15490;
                                do
                                {
                                    if (_2821._m1[_15132]._m2.x < 0.0)
                                    {
                                        _15490 = 1.0;
                                        break;
                                    }
                                    float2 _9829 = float2(int2(_2139.get_width(), _2139.get_height()));
                                    float2 _9836 = _2821._m1[_15132]._m2 / _9829;
                                    float3 _9846 = _3297._m0 - _2821._m1[_15132]._m0.xyz;
                                    float _9858 = ((_2821._m1[_15132]._m0.w * 3.0) * (length(_9846) / _2821._m1[_15132]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9880 = (_3297._m0 + ((_3297._m1 * _9858) * (1.0 - fast::max(dot(_3297._m1, fast::normalize(-_9846)), 0.0)))) - _2821._m1[_15132]._m0.xyz;
                                    float _9886 = length(_9880) / _2821._m1[_15132]._m0.w;
                                    float3 _10017 = abs(_9880);
                                    float _10019 = _10017.x;
                                    float _10021 = _10017.y;
                                    bool _10022 = _10019 >= _10021;
                                    bool _10030;
                                    if (_10022)
                                    {
                                        _10030 = _10019 >= _10017.z;
                                    }
                                    else
                                    {
                                        _10030 = _10022;
                                    }
                                    int _15435;
                                    if (_10030)
                                    {
                                        _15435 = (_9880.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10056 = _10021 >= _10019;
                                        bool _10064;
                                        if (_10056)
                                        {
                                            _10064 = _10021 >= _10017.z;
                                        }
                                        else
                                        {
                                            _10064 = _10056;
                                        }
                                        int _15437;
                                        if (_10064)
                                        {
                                            _15437 = (_9880.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15437 = (_9880.z > 0.0) ? 4 : 5;
                                        }
                                        _15435 = _15437;
                                    }
                                    float3 _15440;
                                    float3 _15445;
                                    if (_15435 == 0)
                                    {
                                        _15445 = float3(0.0, -1.0, 0.0);
                                        _15440 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15441;
                                        float3 _15446;
                                        if (_15435 == 1)
                                        {
                                            _15446 = float3(0.0, -1.0, 0.0);
                                            _15441 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15442;
                                            float3 _15447;
                                            if (_15435 == 2)
                                            {
                                                _15447 = float3(0.0, 0.0, 1.0);
                                                _15442 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10128 = _15435 == 3;
                                                float3 _15443;
                                                if (_10128)
                                                {
                                                    _15443 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15443 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15435 == 4));
                                                }
                                                _15447 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10128));
                                                _15442 = _15443;
                                            }
                                            _15446 = _15447;
                                            _15441 = _15442;
                                        }
                                        _15445 = _15446;
                                        _15440 = _15441;
                                    }
                                    float2 _9898 = float2(0.5) / _9829;
                                    float2 _9901 = _9836 + _9898;
                                    float2 _9907 = (_9836 + float2(0.03125)) - _9898;
                                    float _9914 = _9652 * fast::clamp(1.0 - (_3307 * 0.00048828125), 0.0, 1.0);
                                    int _15450;
                                    if (_9914 > 0.300000011920928955078125)
                                    {
                                        _15450 = 1;
                                    }
                                    else
                                    {
                                        _15450 = (_9914 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9927 = max(1, (_325._m18 / _15450));
                                    float _15452;
                                    _15452 = 0.0;
                                    float _10001;
                                    for (int _15451 = 0; _15451 < _9927; _15452 = _10001, _15451++)
                                    {
                                        float3 _9973 = _9880 + (((_15440 * ((_8312 * _2406[_15451].x) - (_8310 * _2406[_15451].y))) - (_15445 * ((_8310 * _2406[_15451].x) + (_8312 * _2406[_15451].y)))) * _9858);
                                        float3 _10145 = abs(_9973);
                                        float _10147 = _10145.x;
                                        float _10149 = _10145.y;
                                        bool _10150 = _10147 >= _10149;
                                        bool _10158;
                                        if (_10150)
                                        {
                                            _10158 = _10147 >= _10145.z;
                                        }
                                        else
                                        {
                                            _10158 = _10150;
                                        }
                                        float _15453;
                                        float _15458;
                                        float _15463;
                                        int _15468;
                                        if (_10158)
                                        {
                                            bool _10164 = _9973.x > 0.0;
                                            float _15454;
                                            if (_10164)
                                            {
                                                _15454 = -_9973.z;
                                            }
                                            else
                                            {
                                                _15454 = _9973.z;
                                            }
                                            _15468 = _10164 ? 0 : 1;
                                            _15463 = _10147;
                                            _15458 = -_9973.y;
                                            _15453 = _15454;
                                        }
                                        else
                                        {
                                            bool _10184 = _10149 >= _10147;
                                            bool _10192;
                                            if (_10184)
                                            {
                                                _10192 = _10149 >= _10145.z;
                                            }
                                            else
                                            {
                                                _10192 = _10184;
                                            }
                                            float _15455;
                                            float _15460;
                                            float _15465;
                                            int _15470;
                                            if (_10192)
                                            {
                                                bool _10198 = _9973.y > 0.0;
                                                float _15461;
                                                if (_10198)
                                                {
                                                    _15461 = _9973.z;
                                                }
                                                else
                                                {
                                                    _15461 = -_9973.z;
                                                }
                                                _15470 = _10198 ? 2 : 3;
                                                _15465 = _10149;
                                                _15460 = _15461;
                                                _15455 = _9973.x;
                                            }
                                            else
                                            {
                                                bool _10216 = _9973.z > 0.0;
                                                float _15457;
                                                if (_10216)
                                                {
                                                    _15457 = _9973.x;
                                                }
                                                else
                                                {
                                                    _15457 = -_9973.x;
                                                }
                                                _15470 = _10216 ? 4 : 5;
                                                _15465 = _10145.z;
                                                _15460 = -_9973.y;
                                                _15455 = _15457;
                                            }
                                            _15468 = _15470;
                                            _15463 = _15465;
                                            _15458 = _15460;
                                            _15453 = _15455;
                                        }
                                        float2 _10241 = (float2(_15453, _15458) / float2(2.0 * _15463)) + float2(0.5);
                                        _10241.y = 1.0 - _10241.y;
                                        float3 _9997 = float3(fast::clamp(_9836 + (_10241 * float2(0.03125)), _9901, _9907), _9886);
                                        float _15473;
                                        do
                                        {
                                            if (_15468 == 0)
                                            {
                                                _15473 = _2139.sample_compare(_2139Smplr, _9997.xy, _9886);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15468 == 1)
                                                {
                                                    _15473 = _2150.sample_compare(_2150Smplr, _9997.xy, _9886);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15468 == 2)
                                                    {
                                                        _15473 = _2161.sample_compare(_2161Smplr, _9997.xy, _9886);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15468 == 3)
                                                        {
                                                            _15473 = _2172.sample_compare(_2172Smplr, _9997.xy, _9886);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15468 == 4)
                                                            {
                                                                _15473 = _2183.sample_compare(_2183Smplr, _9997.xy, _9886);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15473 = _2190.sample_compare(_2190Smplr, _9997.xy, _9886);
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
                                        _10001 = _15452 + _15473;
                                    }
                                    _15490 = _15452 / float(_9927);
                                    break;
                                } while(false);
                                if (_15490 <= 0.0)
                                {
                                    _15585 = _15144;
                                    _15584 = _15141;
                                    break;
                                }
                                _15585 = _15144 + ((_9766 * _15432) * _15490);
                                _15584 = _15141 + (((_9766 * _15490) * _14714.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9666 + _3302), _15128)), _15127.w));
                                break;
                            } while(false);
                            _16509 = _15585;
                            _16508 = _15584;
                        }
                        else
                        {
                            _16509 = _15144;
                            _16508 = _15141;
                        }
                    }
                    float3 _15195;
                    do
                    {
                        float4 _10417 = _1401.sample(_1401Smplr, _3297._m7);
                        float3 _10425 = ((_10417.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10343 = length(_10425);
                        if (_10343 == 0.0)
                        {
                            _15195 = _15144;
                            break;
                        }
                        float _10369 = _10343 * ((dot(_3297._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10425)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10369 == 0.0)
                        {
                            _15195 = _15144;
                            break;
                        }
                        float3 _10385 = (_3297._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10440 = floor(_10385);
                        float3 _10443 = _10385 - _10440;
                        float3 _10451 = (_10443 * _10443) * (float3(3.0) - (_10443 * 2.0));
                        float3 _10525 = fract(_10440 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10534 = _10525 + float3(dot(_10525, _10525.yxz + float3(19.1900005340576171875)));
                        float _10536 = _10534.x;
                        float _10538 = _10534.y;
                        float _10541 = _10534.z;
                        float3 _10568 = fract((_10440 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10577 = _10568 + float3(dot(_10568, _10568.yxz + float3(19.1900005340576171875)));
                        float _10579 = _10577.x;
                        float _10581 = _10577.y;
                        float _10584 = _10577.z;
                        float _10465 = _10451.x;
                        float3 _10611 = fract((_10440 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10620 = _10611 + float3(dot(_10611, _10611.yxz + float3(19.1900005340576171875)));
                        float _10622 = _10620.x;
                        float _10624 = _10620.y;
                        float _10627 = _10620.z;
                        float3 _10654 = fract((_10440 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10663 = _10654 + float3(dot(_10654, _10654.yxz + float3(19.1900005340576171875)));
                        float _10665 = _10663.x;
                        float _10667 = _10663.y;
                        float _10670 = _10663.z;
                        float _10483 = _10451.z;
                        float3 _10697 = fract((_10440 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10706 = _10697 + float3(dot(_10697, _10697.yxz + float3(19.1900005340576171875)));
                        float _10708 = _10706.x;
                        float _10710 = _10706.y;
                        float _10713 = _10706.z;
                        float3 _10740 = fract((_10440 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10749 = _10740 + float3(dot(_10740, _10740.yxz + float3(19.1900005340576171875)));
                        float _10751 = _10749.x;
                        float _10753 = _10749.y;
                        float _10756 = _10749.z;
                        float3 _10783 = fract((_10440 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10792 = _10783 + float3(dot(_10783, _10783.yxz + float3(19.1900005340576171875)));
                        float _10794 = _10792.x;
                        float _10796 = _10792.y;
                        float _10799 = _10792.z;
                        float3 _10826 = fract((_10440 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10835 = _10826 + float3(dot(_10826, _10826.yxz + float3(19.1900005340576171875)));
                        float _10837 = _10835.x;
                        float _10839 = _10835.y;
                        float _10842 = _10835.z;
                        float _10520 = mix(mix(mix(dot(_10443, float3(-1.0) + (fract(float3((_10536 + _10538) * _10541, (_10536 + _10541) * _10538, (_10538 + _10541) * _10536)) * 2.0)), dot(_10443 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10579 + _10581) * _10584, (_10579 + _10584) * _10581, (_10581 + _10584) * _10579)) * 2.0)), _10465), mix(dot(_10443 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10622 + _10624) * _10627, (_10622 + _10627) * _10624, (_10624 + _10627) * _10622)) * 2.0)), dot(_10443 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10665 + _10667) * _10670, (_10665 + _10670) * _10667, (_10667 + _10670) * _10665)) * 2.0)), _10465), _10483), mix(mix(dot(_10443 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10708 + _10710) * _10713, (_10708 + _10713) * _10710, (_10710 + _10713) * _10708)) * 2.0)), dot(_10443 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10751 + _10753) * _10756, (_10751 + _10756) * _10753, (_10753 + _10756) * _10751)) * 2.0)), _10465), mix(dot(_10443 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10794 + _10796) * _10799, (_10794 + _10799) * _10796, (_10796 + _10799) * _10794)) * 2.0)), dot(_10443 - float3(1.0), float3(-1.0) + (fract(float3((_10837 + _10839) * _10842, (_10837 + _10842) * _10839, (_10839 + _10842) * _10837)) * 2.0)), _10465), _10483), _10451.y);
                        _15195 = _15144 + fast::max(float3(0.0), ((_8749 + _15144) * _10369) * fast::clamp(powr(1.019999980926513671875 - abs(_10520), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10887 = (_999._m7 & 112) != int(0u);
                    bool _10891 = (_999._m7 & 8) != int(0u);
                    bool _10894 = _999._m14 != 0;
                    float3 _15197;
                    float3 _15198;
                    _15198 = _15195;
                    _15197 = _15141;
                    float3 _16522;
                    float3 _16523;
                    float _16668;
                    float _15345;
                    for (int _15196 = 0; _15196 < _325._m27; _15345 = _16668, _15198 = _16523, _15197 = _16522, _15196++)
                    {
                        float3 _10914 = fast::normalize(_325._m2 * float4(_325._m29[_15196]._m0.xyz, 0.0)).xyz;
                        float _10918 = dot(_10914, _15128);
                        float _15313;
                        if ((_10887 || _10891) || _10894)
                        {
                            _15313 = abs(_10918);
                        }
                        else
                        {
                            _15313 = fast::max(0.0, _10918);
                        }
                        if (_15313 <= 0.0)
                        {
                            _16668 = _15345;
                            _16523 = _15198;
                            _16522 = _15197;
                            continue;
                        }
                        float _15361;
                        if (_325._m29[_15196]._m5 > 0.0)
                        {
                            float _11033 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15196]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11033 <= 0.0)
                            {
                                _16668 = _15345;
                                _16523 = _15198;
                                _16522 = _15197;
                                continue;
                            }
                            _15361 = _11033;
                        }
                        else
                        {
                            _15361 = 1.0;
                        }
                        float _15340;
                        do
                        {
                            if (_325._m29[_15196]._m3 == 0)
                            {
                                _15340 = 1.0;
                                break;
                            }
                            float2 _11085 = float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy);
                            bool _15332;
                            float _15341;
                            int _15316 = 0;
                            for (;;)
                            {
                                if (_15316 < _325._m29[_15196]._m3)
                                {
                                    int _11168 = _15316 / 4;
                                    int _11170 = spvSMod(_15316, 4);
                                    float4 _11186 = _325._m29[_15196]._m7[_15316] * float4(_3297._m0 + (_8695 * _325._m29[_15196]._m2[_11168][_11170]), 1.0);
                                    float _11189 = _11186.x * 0.5;
                                    float _11190 = _11189 + 0.5;
                                    float _11193 = _11186.y * 0.5;
                                    float _11194 = 0.5 - _11193;
                                    float _11196 = _11186.z;
                                    float3 _11197 = float3(_11190, _11194, _11196);
                                    float _11213 = _11085.x * 2.0;
                                    float _11214 = fast::min(fast::min(_11190, _11194), fast::min(0.5 - _11189, _11193 + 0.5)) - _11213;
                                    if ((isunordered(_11214, 0.0) || _11214 < 0.0))
                                    {
                                        _15316++;
                                        continue;
                                    }
                                    float _11262 = float(_325._m29[_15196]._m4 + _15316);
                                    int _15317;
                                    float _15318;
                                    _15318 = 0.0;
                                    _15317 = -1;
                                    float _15339;
                                    for (; _15317 <= 1; _15318 = _15339, _15317++)
                                    {
                                        _15339 = _15318;
                                        for (int _15337 = -1; _15337 <= 1; )
                                        {
                                            float4 _11289 = float4(_11197.xy + (float2(float(_15317), float(_15337)) * _11085), _11262, _11196);
                                            _15339 += _1709.sample_compare(_1709Smplr, _11289.xy, uint(rint(_11289.z)), _11196);
                                            _15337++;
                                            continue;
                                        }
                                    }
                                    float _11303 = _15318 * 0.111111111938953399658203125;
                                    int _11234 = _15316 + 1;
                                    bool _11240 = _325._m29[_15196]._m6 > 0.0;
                                    float _15319;
                                    if ((_11234 == _325._m29[_15196]._m3) && _11240)
                                    {
                                        _15319 = mix(1.0, _11303, fast::clamp(_11214 / _325._m29[_15196]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15319 = _11303;
                                    }
                                    float _11110 = _11214 * 10.0;
                                    bool _11112 = _11110 < 1.0;
                                    bool _11119;
                                    if (_11112)
                                    {
                                        _11119 = _11234 < _325._m29[_15196]._m3;
                                    }
                                    else
                                    {
                                        _11119 = _11112;
                                    }
                                    float _15329;
                                    if (_11119)
                                    {
                                        float4 _11328 = _325._m29[_15196]._m7[_11234] * float4(_3297._m0 + (_8695 * _325._m29[_15196]._m2[_11234 / 4][spvSMod(_11234, 4)]), 1.0);
                                        float _11331 = _11328.x * 0.5;
                                        float _11332 = _11331 + 0.5;
                                        float _11335 = _11328.y * 0.5;
                                        float _11336 = 0.5 - _11335;
                                        float _11338 = _11328.z;
                                        float3 _11339 = float3(_11332, _11336, _11338);
                                        float _11356 = fast::min(fast::min(_11332, _11336), fast::min(0.5 - _11331, _11335 + 0.5)) - _11213;
                                        float _15330;
                                        if (_11356 >= 0.0)
                                        {
                                            float _11404 = float(_325._m29[_15196]._m4 + _11234);
                                            int _15324;
                                            float _15325;
                                            _15325 = 0.0;
                                            _15324 = -1;
                                            float _15336;
                                            for (; _15324 <= 1; _15325 = _15336, _15324++)
                                            {
                                                _15336 = _15325;
                                                for (int _15334 = -1; _15334 <= 1; )
                                                {
                                                    float4 _11431 = float4(_11339.xy + (float2(float(_15324), float(_15334)) * _11085), _11404, _11338);
                                                    _15336 += _1709.sample_compare(_1709Smplr, _11431.xy, uint(rint(_11431.z)), _11338);
                                                    _15334++;
                                                    continue;
                                                }
                                            }
                                            float _11445 = _15325 * 0.111111111938953399658203125;
                                            float _15326;
                                            if (((_15316 + 2) == _325._m29[_15196]._m3) && _11240)
                                            {
                                                _15326 = mix(1.0, _11445, fast::clamp(_11356 / _325._m29[_15196]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15326 = _11445;
                                            }
                                            _15330 = mix(_15326, _15319, _11110);
                                        }
                                        else
                                        {
                                            float _15331;
                                            if (_11240)
                                            {
                                                _15331 = mix(1.0, _15319, _11110);
                                            }
                                            else
                                            {
                                                _15331 = _15319;
                                            }
                                            _15330 = _15331;
                                        }
                                        _15329 = _15330;
                                    }
                                    else
                                    {
                                        _15329 = _15319;
                                    }
                                    _15341 = _15329;
                                    _15332 = true;
                                    break;
                                }
                                else
                                {
                                    _15341 = _15345;
                                    _15332 = false;
                                    break;
                                }
                            }
                            if (_15332)
                            {
                                _15340 = _15341;
                                break;
                            }
                            _15340 = 1.0;
                            break;
                        } while(false);
                        float _10960 = _15361 * _15340;
                        if (_10960 <= 0.0)
                        {
                            _16668 = _15340;
                            _16523 = _15198;
                            _16522 = _15197;
                            continue;
                        }
                        float3 _11465 = (_325._m29[_15196]._m1.xyz * _325._m29[_15196]._m1.w) * _325._m13;
                        float3 _11478 = powr(fast::max(mix(float3(dot(_11465, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11465, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16668 = _15340;
                        _16523 = _15198 + ((_11478 * _15313) * _10960);
                        _16522 = _15197 + (((_11478 * _10960) * _14714.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10914 + _3302), _15128)), _15127.w));
                    }
                    _15205 = _15197;
                    _15200 = _15198;
                    _15199 = _8749;
                }
                else
                {
                    _15205 = float3(0.0);
                    _15200 = float3(0.0);
                    _15199 = float3(0.0);
                }
                float3 _15214;
                float3 _15215;
                float3 _15216;
                if (_8298 > 0.0)
                {
                    float3 _8336 = float3(_8298);
                    bool _11530;
                    if (_3317)
                    {
                        _11530 = (_999._m7 & 120) == 0;
                    }
                    else
                    {
                        _11530 = _3317;
                    }
                    float3 _11533 = fast::normalize(_3297._m1);
                    float3 _15202;
                    _15202 = float3(0.0);
                    float3 _16524;
                    for (int _15201 = 0; _15201 < _325._m27; _15202 = _16524, _15201++)
                    {
                        float _11546 = dot(_325._m29[_15201]._m0.xyz, _11533);
                        float _15291;
                        if (_11530)
                        {
                            _15291 = fast::max(0.0, _11546);
                        }
                        else
                        {
                            _15291 = abs(_11546);
                        }
                        if (_15291 <= 0.0)
                        {
                            _16524 = _15202;
                            continue;
                        }
                        float _15293;
                        if (_325._m29[_15201]._m5 > 0.0)
                        {
                            _15293 = mix(1.0, _1594.sample(_1594Smplr, (((_3297._m0.xy + (_325._m41.xy * (_325._m41.z - _3297._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15201]._m5 * fast::clamp(1.0 - ((_3297._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15293 = 1.0;
                        }
                        float _15306;
                        if (_15293 > 0.0)
                        {
                            float _15296;
                            do
                            {
                                int _11662 = _325._m29[_15201]._m3 - 1;
                                if (_11662 < 0)
                                {
                                    _15296 = 1.0;
                                    break;
                                }
                                float4 _11743 = _325._m29[_15201]._m7[_11662] * float4(_3297._m0 + (_11533 * _325._m29[_15201]._m2[_11662 / 4][spvSMod(_11662, 4)]), 1.0);
                                float _11746 = _11743.x * 0.5;
                                float _11747 = _11746 + 0.5;
                                float _11750 = _11743.y * 0.5;
                                float _11751 = 0.5 - _11750;
                                float _11753 = _11743.z;
                                float _11771 = fast::min(fast::min(_11747, _11751), fast::min(0.5 - _11746, _11750 + 0.5)) - ((float2(1.0) / float2(int3(_1709.get_width(), _1709.get_height(), _1709.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11771, 0.0) || _11771 < 0.0))
                                {
                                    _15296 = 1.0;
                                    break;
                                }
                                float4 _11698 = float4(_11747, _11751, float(_325._m29[_15201]._m4 + _11662), _11753);
                                float _11700 = _1709.sample_compare(_1709Smplr, _11698.xy, uint(rint(_11698.z)), _11753);
                                float _15295;
                                if (_325._m29[_15201]._m6 > 0.0)
                                {
                                    _15295 = mix(1.0, _11700, fast::clamp(_11771 / _325._m29[_15201]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15295 = _11700;
                                }
                                _15296 = _15295;
                                break;
                            } while(false);
                            _15306 = _15293 * _15296;
                        }
                        else
                        {
                            _15306 = _15293;
                        }
                        float3 _11793 = (_325._m29[_15201]._m1.xyz * _325._m29[_15201]._m1.w) * _325._m13;
                        _16524 = _15202 + ((powr(fast::max(mix(float3(dot(_11793, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11793, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15291) * _15306);
                    }
                    _15216 = mix(_15199, _3297._m9, _8336);
                    _15215 = mix(_15200, _3297._m10 + _15202, _8336);
                    _15214 = _15205 * (1.0 - _8298);
                }
                else
                {
                    _15216 = _15199;
                    _15215 = _15200;
                    _15214 = _15205;
                }
                float4 _3588 = out.m_3291;
                float3 _11827 = powr(fast::max((powr(fast::max(_3588.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15216 * (1.0 - (in.m_3239 * _325._m16))) + _15215, float3(_999._m19))) + (_15214 * _999._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3291.x = _11827.x;
                out.m_3291.y = _11827.y;
                out.m_3291.z = _11827.z;
            }
            if ((_999._m14 & 262144) == 262144)
            {
                float4 _3614 = out.m_3291;
                float3 _3616 = _3614.xyz + (_14999.xyz * _999._m20);
                out.m_3291.x = _3616.x;
                out.m_3291.y = _3616.y;
                out.m_3291.z = _3616.z;
            }
            float4 _3624 = out.m_3291;
            float4 _15289;
            do
            {
                float _11960 = _325._m6.w * _325._m34;
                float3 _12034 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12035 = -_12034;
                float _11987 = _12035.z;
                float _11991 = fast::min(_11987, _3297._m0.z);
                float _11995 = fast::max(_11987, _3297._m0.z);
                float _11998 = _11995 - _11991;
                float _15266;
                if (_11998 > 1.0)
                {
                    _15266 = ((fast::min(_11995, _325._m35) - fast::min(_11991, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11991, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11995, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _11998;
                }
                else
                {
                    _15266 = exp((-fast::max((0.5 * (_11991 + _11995)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11974 = _11960 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3307 * mix(_15266, 1.0, _325._m36));
                float _15271;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15271 = 0.0;
                        break;
                    }
                    float _15267;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15267 = 0.0;
                            break;
                        }
                        _15267 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12035, _3297._m0));
                        break;
                    } while(false);
                    float _15270;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15270 = 0.0;
                            break;
                        }
                        float _15269;
                        _15269 = 0.0;
                        for (int _15268 = 0; _15268 < 16; )
                        {
                            float2 _12202 = mix(_12035.xy, _3297._m0.xy, float2((float(_15268) + 0.5) * 0.0625));
                            float2 _12213 = fast::min(_12202 - _325._m8.xy, _325._m8.zw - _12202);
                            _15269 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12213.x, _12213.y)));
                            _15268++;
                            continue;
                        }
                        _15270 = 1.0 - exp(-(((_15269 * 0.375) * distance(_12035.xy, _3297._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15271 = _325._m6.w * fast::max(_15267, _15270);
                    break;
                } while(false);
                float _15278;
                if ((_999._m14 & 16777216) == 16777216)
                {
                    _15278 = 1.0 - smoothstep(_999._m24, _999._m25, _3307);
                }
                else
                {
                    _15278 = 1.0;
                }
                if ((_999._m14 & 67108864) == 67108864)
                {
                    float3 _11869 = mix(_3624.xyz, _325._m6.xyz, float3(_11974));
                    float4 _14950;
                    _14950.x = _11869.x;
                    _14950.y = _11869.y;
                    _14950.z = _11869.z;
                    float3 _12253 = fast::normalize(_3297._m0 + _12034);
                    float4 _12287 = _898.sample(_898Smplr, float3(-_12253.x, _12253.yz));
                    float _12310 = fast::max(dot(_12253, _325._m31.xyz), 0.0);
                    float _12314 = 1.0 - abs(_12253.z);
                    float _15284;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15284 = 0.0;
                            break;
                        }
                        float3 _12369 = fast::normalize(_12253);
                        float _12371 = _12369.z;
                        float _15283;
                        if (_12371 > 0.0)
                        {
                            _15283 = fast::clamp((fast::max(_325._m35 - _11987, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11987, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12371 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15283 = 1.0;
                        }
                        _15284 = (_11960 * (1.0 - smoothstep(0.0, _325._m7.z, _12371))) * mix(_15283, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15289 = float4(mix(_14950.xyz, mix((_12287.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12310 * _12310) * _12310) * _12310) * _12314) * _12314) + (0.5 * powr(_12310, 64.0)))), _325._m6.xyz, float3(fast::max(_15284, _325._m6.w * _325._m30.w))), float3(_15271)), _3624.w * _15278);
                    break;
                }
                float4 _15290;
                if (_999._m26 < 0.0)
                {
                    if (_15278 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11910 = mix(_3624.xyz, _325._m6.xyz, float3(_11974));
                    float4 _14972 = _3624;
                    _14972.x = _11910.x;
                    _14972.y = _11910.y;
                    _14972.z = _11910.z;
                    float3 _12454 = fast::normalize(_3297._m0 + _12034);
                    float4 _12488 = _898.sample(_898Smplr, float3(-_12454.x, _12454.yz));
                    float _12511 = fast::max(dot(_12454, _325._m31.xyz), 0.0);
                    float _12515 = 1.0 - abs(_12454.z);
                    float _15280;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15280 = 0.0;
                            break;
                        }
                        float3 _12570 = fast::normalize(_12454);
                        float _12572 = _12570.z;
                        float _15279;
                        if (_12572 > 0.0)
                        {
                            _15279 = fast::clamp((fast::max(_325._m35 - _11987, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11987, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12572 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15279 = 1.0;
                        }
                        _15280 = (_11960 * (1.0 - smoothstep(0.0, _325._m7.z, _12572))) * mix(_15279, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11923 = mix(_14972.xyz, mix((_12488.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12511 * _12511) * _12511) * _12511) * _12515) * _12515) + (0.5 * powr(_12511, 64.0)))), _325._m6.xyz, float3(fast::max(_15280, _325._m6.w * _325._m30.w))), float3(_15271));
                    float4 _14985 = _14972;
                    _14985.x = _11923.x;
                    _14985.y = _11923.y;
                    _14985.z = _11923.z;
                    _15290 = _14985;
                }
                else
                {
                    _15290 = mix(float4(_999._m26, _999._m26, _999._m26, _999._m27), _3624, float4(((1.0 - _11974) * (1.0 - _15271)) * _15278));
                }
                _15289 = _15290;
                break;
            } while(false);
            out.m_3291 = _15289;
        }
        if (_325._m26 == 1)
        {
            float3 _16007;
            do
            {
                int3 _12699 = clamp(int3(floor(((_3297._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12726 = (((((_12699.z * int(_325._m5._m3.y)) + _12699.y) * int(_325._m5._m3.x)) + _12699.x) * 2) + 1;
                if (_1327._m0[_12726] < 3)
                {
                    _16007 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1327._m0[_12726] < 6)
                    {
                        _16007 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1327._m0[_12726] < 9)
                        {
                            _16007 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16007 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3291.x = _16007.x;
            out.m_3291.y = _16007.y;
            out.m_3291.z = _16007.z;
        }
        break;
    } while(false);
    return out;
}


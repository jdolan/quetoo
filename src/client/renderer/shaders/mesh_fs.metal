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

struct _257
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

struct _319
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _324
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

struct _326
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _319 _m5;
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
    _324 _m29[2];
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

struct _1000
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

struct _1328
{
    int _m0[1];
};

struct _1345
{
    int _m0[1];
};

struct _2931
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2933
{
    int _m0;
    _2931 _m1[1];
};

struct _2963
{
    int _m0;
    _2931 _m1[1];
};

struct _2970
{
    uint4 _m0[4];
    float _m1;
};

constant float _15613 = {};
constant float4 _17684 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3443 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3449_m0 [[user(locn0)]];
    float3 m_3449_m1 [[user(locn1)]];
    float3 m_3449_m2 [[user(locn2)]];
    float3 m_3449_m3 [[user(locn3)]];
    float3 m_3449_m4 [[user(locn4)]];
    float3 m_3449_m5 [[user(locn5)]];
    float2 m_3449_m6 [[user(locn6)]];
    float3 m_3449_m7 [[user(locn7)]];
    float4 m_3449_m8 [[user(locn8)]];
    float3 m_3449_m9 [[user(locn9)]];
    float3 m_3449_m10 [[user(locn10)]];
    float m_3449_m11 [[user(locn11)]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3449 = {};
    _3449._m0 = in.m_3449_m0;
    _3449._m1 = in.m_3449_m1;
    _3449._m2 = in.m_3449_m2;
    _3449._m3 = in.m_3449_m3;
    _3449._m4 = in.m_3449_m4;
    _3449._m5 = in.m_3449_m5;
    _3449._m6 = in.m_3449_m6;
    _3449._m7 = in.m_3449_m7;
    _3449._m8 = in.m_3449_m8;
    _3449._m9 = in.m_3449_m9;
    _3449._m10 = in.m_3449_m10;
    _3449._m11 = in.m_3449_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = _2972._m1 > 0.0;
        bool _3416;
        if (_3406)
        {
            _3416 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2972._m1;
        }
        else
        {
            _3416 = _3406;
        }
        if (_3416)
        {
            discard_fragment();
        }
        bool _3422 = _2972._m1 < 0.0;
        bool _3433;
        if (_3422)
        {
            _3433 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2972._m1);
        }
        else
        {
            _3433 = _3422;
        }
        if (_3433)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3443 = float4(1.0);
            break;
        }
        float3 _3454 = fast::normalize(-_3449._m2);
        float _3459 = length(_3449._m2);
        bool _3469 = _1002._m14 == 0;
        if (_3469)
        {
            float3 _3906 = float3(_3449._m6, 0.0);
            float4 _3907 = _978.sample(_978Smplr, _3906.xy, uint(rint(_3906.z)));
            float4 _16472;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16472 = float4(0.0);
                    break;
                }
                float3 _3924 = float3(_3449._m6, 3.0);
                _16472 = _978.sample(_978Smplr, _3924.xy, uint(rint(_3924.z)));
                break;
            } while(false);
            float3 _3489 = _3907.xyz * (1.0 - _16472.w);
            _3907.x = _3489.x;
            _3907.y = _3489.y;
            _3907.z = _3489.z;
            float3 _3508 = _3907.xyz + ((_1002._m31[0] * _16472.x).xyz * _16472.w);
            float4 _14972 = _3907;
            _14972.x = _3508.x;
            _14972.y = _3508.y;
            _14972.z = _3508.z;
            float3 _3527 = _14972.xyz + ((_1002._m31[1] * _16472.y).xyz * _16472.w);
            float4 _14980 = _14972;
            _14980.x = _3527.x;
            _14980.y = _3527.y;
            _14980.z = _3527.z;
            float3 _3546 = _14980.xyz + ((_1002._m31[2] * _16472.z).xyz * _16472.w);
            float4 _14988 = _14980;
            _14988.x = _3546.x;
            _14988.y = _3546.y;
            _14988.z = _3546.z;
            float4 _16476;
            if (_328._m26 == 2)
            {
                float3 _16474;
                do
                {
                    int3 _3987 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4014 = (((((_3987.z * int(_328._m5._m3.y)) + _3987.y) * int(_328._m5._m3.x)) + _3987.x) * 2) + 1;
                    if (_1330._m0[_4014] < 3)
                    {
                        _16474 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_4014] < 6)
                        {
                            _16474 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_4014] < 9)
                            {
                                _16474 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16474 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3936 = _16474 * (0.5 + dot(_14988.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14997 = _14988;
                _14997.x = _3936.x;
                _14997.y = _3936.y;
                _14997.z = _3936.z;
                _16476 = _14997;
            }
            else
            {
                _16476 = _14988;
            }
            out.m_3443 = _16476 * _3449._m8;
            float _4059 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16599;
            float3 _16600;
            float3 _16605;
            if (_4059 < 1.0)
            {
                float4 _16527;
                float3 _16528;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16528 = fast::normalize(_3449._m3);
                    _16527 = float4(_16476.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4191 = float3(_3449._m6, 1.0);
                    float3 _4202 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4226 = float3(_3449._m6, 2.0);
                    float4 _4227 = _978.sample(_978Smplr, _4226.xy, uint(rint(_4226.z)));
                    float2 _4259;
                    _4259.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                    _4259.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                    float _4281 = powr(1.0 + (_1002._m11 * _4227.w), 4.0);
                    _16528 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _4191.xy, uint(rint(_4191.z))).xyz * 2.0) - float3(1.0)) * _4202));
                    _16527 = float4(_4227.xyz * _1002._m10, _4281 * fast::min(1.0 / (1.0 + (_4281 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4191.xy, uint(rint(_4191.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4202), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4281 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4191.xy, uint(rint(_4191.z)), level(fast::max(1.0, _4259.x))).xyz * 2.0) - float3(1.0)) * _4202), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4333 = powr(fast::max(_16527.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15012;
                _15012.x = _4333.x;
                _15012.y = _4333.y;
                _15012.z = _4333.z;
                float _4341 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4071 = sin(_4341);
                float _4073 = cos(_4341);
                float3 _4456 = fast::normalize(_3449._m1);
                float _4477 = 0.5 * _4456.z;
                float4 _4515 = _1419.sample(_1419Smplr, _3449._m7);
                float4 _4522 = _1419.sample(_1419Smplr, _3449._m7);
                float _4487 = fast::max(0.25, _4515.y) * (1.0 - (_4522.x * _328._m16));
                float3 _16530;
                _16530 = float3(0.0);
                for (int _16529 = 0; _16529 < _328._m27; )
                {
                    float3 _4575 = (_328._m29[_16529]._m1.xyz * _328._m29[_16529]._m1.w) * _328._m13;
                    _16530 += (powr(fast::max(mix(float3(dot(_4575, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4575, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16529]._m0.z, 0.0));
                    _16529++;
                    continue;
                }
                float3 _4510 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4456, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4487, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4477)) + (((_16530 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4487), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4477));
                float3 _16542;
                float3 _16545;
                if (_328._m23 == 0)
                {
                    int3 _4616 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4637 = ((((_4616.z * int(_328._m5._m3.y)) + _4616.y) * int(_328._m5._m3.x)) + _4616.x) * 2;
                    int _4643 = _4637 + 1;
                    float3 _16543;
                    float3 _16546;
                    _16546 = float3(0.0);
                    _16543 = float3(0.0);
                    float3 _17226;
                    float3 _17227;
                    for (int _16531 = 0; _16531 < _1330._m0[_4643]; _16546 = _17227, _16543 = _17226, _16531++)
                    {
                        int _4386 = _1330._m0[_4637] + _16531;
                        do
                        {
                            float3 _4680 = _2935._m1[_1347._m0[_4386]]._m0.xyz - _3449._m0;
                            float _4689 = fast::clamp(1.0 - (length(_4680) / _2935._m1[_1347._m0[_4386]]._m0.w), 0.0, 1.0);
                            if (_4689 <= 0.0)
                            {
                                _17227 = _16546;
                                _17226 = _16543;
                                break;
                            }
                            float3 _4703 = fast::normalize(_328._m2 * float4(_4680, 0.0)).xyz;
                            float _4718 = dot(_4703, _16528);
                            float _17074;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _17074 = abs(_4718);
                            }
                            else
                            {
                                _17074 = fast::max(0.0, _4718);
                            }
                            if ((_4689 * _17074) <= 0.0)
                            {
                                _17227 = _16546;
                                _17226 = _16543;
                                break;
                            }
                            float3 _4790 = (_2935._m1[_1347._m0[_4386]]._m1.xyz * _2935._m1[_1347._m0[_4386]]._m1.w) * _328._m13;
                            float3 _4803 = powr(fast::max(mix(float3(dot(_4790, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4790, float3(_328._m14)) * _4689, float3(0.0)), float3(2.2000000476837158203125));
                            float _17132;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4386]]._m2.x < 0.0)
                                {
                                    _17132 = 1.0;
                                    break;
                                }
                                float2 _4866 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4873 = _2935._m1[_1347._m0[_4386]]._m2 / _4866;
                                float3 _4883 = _3449._m0 - _2935._m1[_1347._m0[_4386]]._m0.xyz;
                                float _4895 = ((_2935._m1[_1347._m0[_4386]]._m0.w * 3.0) * (length(_4883) / _2935._m1[_1347._m0[_4386]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4917 = (_3449._m0 + ((_3449._m1 * _4895) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_4883)), 0.0)))) - _2935._m1[_1347._m0[_4386]]._m0.xyz;
                                float _4923 = length(_4917) / _2935._m1[_1347._m0[_4386]]._m0.w;
                                float3 _5054 = abs(_4917);
                                float _5056 = _5054.x;
                                float _5058 = _5054.y;
                                bool _5059 = _5056 >= _5058;
                                bool _5067;
                                if (_5059)
                                {
                                    _5067 = _5056 >= _5054.z;
                                }
                                else
                                {
                                    _5067 = _5059;
                                }
                                int _17077;
                                if (_5067)
                                {
                                    _17077 = (_4917.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5093 = _5058 >= _5056;
                                    bool _5101;
                                    if (_5093)
                                    {
                                        _5101 = _5058 >= _5054.z;
                                    }
                                    else
                                    {
                                        _5101 = _5093;
                                    }
                                    int _17079;
                                    if (_5101)
                                    {
                                        _17079 = (_4917.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17079 = (_4917.z > 0.0) ? 4 : 5;
                                    }
                                    _17077 = _17079;
                                }
                                float3 _17082;
                                float3 _17087;
                                if (_17077 == 0)
                                {
                                    _17087 = float3(0.0, -1.0, 0.0);
                                    _17082 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17083;
                                    float3 _17088;
                                    if (_17077 == 1)
                                    {
                                        _17088 = float3(0.0, -1.0, 0.0);
                                        _17083 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17084;
                                        float3 _17089;
                                        if (_17077 == 2)
                                        {
                                            _17089 = float3(0.0, 0.0, 1.0);
                                            _17084 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5165 = _17077 == 3;
                                            float3 _17085;
                                            if (_5165)
                                            {
                                                _17085 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17085 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17077 == 4));
                                            }
                                            _17089 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5165));
                                            _17084 = _17085;
                                        }
                                        _17088 = _17089;
                                        _17083 = _17084;
                                    }
                                    _17087 = _17088;
                                    _17082 = _17083;
                                }
                                float2 _4935 = float2(0.5) / _4866;
                                float2 _4938 = _4873 + _4935;
                                float2 _4944 = (_4873 + float2(0.03125)) - _4935;
                                float _4951 = _4689 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _17092;
                                if (_4951 > 0.300000011920928955078125)
                                {
                                    _17092 = 1;
                                }
                                else
                                {
                                    _17092 = (_4951 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4964 = max(1, (_328._m18 / _17092));
                                float _17094;
                                _17094 = 0.0;
                                float _5038;
                                for (int _17093 = 0; _17093 < _4964; _17094 = _5038, _17093++)
                                {
                                    float3 _5010 = _4917 + (((_17082 * ((_4073 * _2551[_17093].x) - (_4071 * _2551[_17093].y))) - (_17087 * ((_4071 * _2551[_17093].x) + (_4073 * _2551[_17093].y)))) * _4895);
                                    float3 _5182 = abs(_5010);
                                    float _5184 = _5182.x;
                                    float _5186 = _5182.y;
                                    bool _5187 = _5184 >= _5186;
                                    bool _5195;
                                    if (_5187)
                                    {
                                        _5195 = _5184 >= _5182.z;
                                    }
                                    else
                                    {
                                        _5195 = _5187;
                                    }
                                    float _17095;
                                    float _17100;
                                    float _17105;
                                    int _17110;
                                    if (_5195)
                                    {
                                        bool _5201 = _5010.x > 0.0;
                                        float _17096;
                                        if (_5201)
                                        {
                                            _17096 = -_5010.z;
                                        }
                                        else
                                        {
                                            _17096 = _5010.z;
                                        }
                                        _17110 = _5201 ? 0 : 1;
                                        _17105 = _5184;
                                        _17100 = -_5010.y;
                                        _17095 = _17096;
                                    }
                                    else
                                    {
                                        bool _5221 = _5186 >= _5184;
                                        bool _5229;
                                        if (_5221)
                                        {
                                            _5229 = _5186 >= _5182.z;
                                        }
                                        else
                                        {
                                            _5229 = _5221;
                                        }
                                        float _17097;
                                        float _17102;
                                        float _17107;
                                        int _17112;
                                        if (_5229)
                                        {
                                            bool _5235 = _5010.y > 0.0;
                                            float _17103;
                                            if (_5235)
                                            {
                                                _17103 = _5010.z;
                                            }
                                            else
                                            {
                                                _17103 = -_5010.z;
                                            }
                                            _17112 = _5235 ? 2 : 3;
                                            _17107 = _5186;
                                            _17102 = _17103;
                                            _17097 = _5010.x;
                                        }
                                        else
                                        {
                                            bool _5253 = _5010.z > 0.0;
                                            float _17099;
                                            if (_5253)
                                            {
                                                _17099 = _5010.x;
                                            }
                                            else
                                            {
                                                _17099 = -_5010.x;
                                            }
                                            _17112 = _5253 ? 4 : 5;
                                            _17107 = _5182.z;
                                            _17102 = -_5010.y;
                                            _17097 = _17099;
                                        }
                                        _17110 = _17112;
                                        _17105 = _17107;
                                        _17100 = _17102;
                                        _17095 = _17097;
                                    }
                                    float2 _5278 = (float2(_17095, _17100) / float2(2.0 * _17105)) + float2(0.5);
                                    _5278.y = 1.0 - _5278.y;
                                    float3 _5034 = float3(fast::clamp(_4873 + (_5278 * float2(0.03125)), _4938, _4944), _4923);
                                    float _17115;
                                    do
                                    {
                                        if (_17110 == 0)
                                        {
                                            _17115 = _2284.sample_compare(_2284Smplr, _5034.xy, _4923);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17110 == 1)
                                            {
                                                _17115 = _2295.sample_compare(_2295Smplr, _5034.xy, _4923);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17110 == 2)
                                                {
                                                    _17115 = _2306.sample_compare(_2306Smplr, _5034.xy, _4923);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17110 == 3)
                                                    {
                                                        _17115 = _2317.sample_compare(_2317Smplr, _5034.xy, _4923);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17110 == 4)
                                                        {
                                                            _17115 = _2328.sample_compare(_2328Smplr, _5034.xy, _4923);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17115 = _2335.sample_compare(_2335Smplr, _5034.xy, _4923);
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
                                    _5038 = _17094 + _17115;
                                }
                                _17132 = _17094 / float(_4964);
                                break;
                            } while(false);
                            if (_17132 <= 0.0)
                            {
                                _17227 = _16546;
                                _17226 = _16543;
                                break;
                            }
                            _17227 = _16546 + ((_4803 * _17074) * _17132);
                            _17226 = _16543 + (((_4803 * _17132) * _15012.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4703 + _3454), _16528)), _16527.w));
                            break;
                        } while(false);
                    }
                    _16545 = _16546;
                    _16542 = _16543;
                }
                else
                {
                    _16545 = float3(0.0);
                    _16542 = float3(0.0);
                }
                float3 _16541;
                float3 _16544;
                _16544 = _16545;
                _16541 = _16542;
                spvUnsafeArray<uint4, 4> _4354;
                float3 _17419;
                float3 _17420;
                for (int _16532 = 0; _16532 < _2965._m0; _16544 = _17420, _16541 = _17419, _16532++)
                {
                    _4354[0] = _2972._m0[0u];
                    _4354[1] = _2972._m0[1u];
                    _4354[2] = _2972._m0[2u];
                    _4354[3] = _2972._m0[3u];
                    if ((_4354[_16532 >> 7][(_16532 >> 5) & 3] & (1u << uint(_16532 & 31))) != 0u)
                    {
                        float3 _17046;
                        float3 _17047;
                        do
                        {
                            float3 _5404 = _2965._m1[_16532]._m0.xyz - _3449._m0;
                            float _5413 = fast::clamp(1.0 - (length(_5404) / _2965._m1[_16532]._m0.w), 0.0, 1.0);
                            if (_5413 <= 0.0)
                            {
                                _17047 = _16544;
                                _17046 = _16541;
                                break;
                            }
                            float3 _5427 = fast::normalize(_328._m2 * float4(_5404, 0.0)).xyz;
                            float _5442 = dot(_5427, _16528);
                            float _16894;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16894 = abs(_5442);
                            }
                            else
                            {
                                _16894 = fast::max(0.0, _5442);
                            }
                            if ((_5413 * _16894) <= 0.0)
                            {
                                _17047 = _16544;
                                _17046 = _16541;
                                break;
                            }
                            float3 _5514 = (_2965._m1[_16532]._m1.xyz * _2965._m1[_16532]._m1.w) * _328._m13;
                            float3 _5527 = powr(fast::max(mix(float3(dot(_5514, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5514, float3(_328._m14)) * _5413, float3(0.0)), float3(2.2000000476837158203125));
                            float _16952;
                            do
                            {
                                if (_2965._m1[_16532]._m2.x < 0.0)
                                {
                                    _16952 = 1.0;
                                    break;
                                }
                                float2 _5590 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5597 = _2965._m1[_16532]._m2 / _5590;
                                float3 _5607 = _3449._m0 - _2965._m1[_16532]._m0.xyz;
                                float _5619 = ((_2965._m1[_16532]._m0.w * 3.0) * (length(_5607) / _2965._m1[_16532]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5641 = (_3449._m0 + ((_3449._m1 * _5619) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_5607)), 0.0)))) - _2965._m1[_16532]._m0.xyz;
                                float _5647 = length(_5641) / _2965._m1[_16532]._m0.w;
                                float3 _5778 = abs(_5641);
                                float _5780 = _5778.x;
                                float _5782 = _5778.y;
                                bool _5783 = _5780 >= _5782;
                                bool _5791;
                                if (_5783)
                                {
                                    _5791 = _5780 >= _5778.z;
                                }
                                else
                                {
                                    _5791 = _5783;
                                }
                                int _16897;
                                if (_5791)
                                {
                                    _16897 = (_5641.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5817 = _5782 >= _5780;
                                    bool _5825;
                                    if (_5817)
                                    {
                                        _5825 = _5782 >= _5778.z;
                                    }
                                    else
                                    {
                                        _5825 = _5817;
                                    }
                                    int _16899;
                                    if (_5825)
                                    {
                                        _16899 = (_5641.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16899 = (_5641.z > 0.0) ? 4 : 5;
                                    }
                                    _16897 = _16899;
                                }
                                float3 _16902;
                                float3 _16907;
                                if (_16897 == 0)
                                {
                                    _16907 = float3(0.0, -1.0, 0.0);
                                    _16902 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16903;
                                    float3 _16908;
                                    if (_16897 == 1)
                                    {
                                        _16908 = float3(0.0, -1.0, 0.0);
                                        _16903 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16904;
                                        float3 _16909;
                                        if (_16897 == 2)
                                        {
                                            _16909 = float3(0.0, 0.0, 1.0);
                                            _16904 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5889 = _16897 == 3;
                                            float3 _16905;
                                            if (_5889)
                                            {
                                                _16905 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16905 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16897 == 4));
                                            }
                                            _16909 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5889));
                                            _16904 = _16905;
                                        }
                                        _16908 = _16909;
                                        _16903 = _16904;
                                    }
                                    _16907 = _16908;
                                    _16902 = _16903;
                                }
                                float2 _5659 = float2(0.5) / _5590;
                                float2 _5662 = _5597 + _5659;
                                float2 _5668 = (_5597 + float2(0.03125)) - _5659;
                                float _5675 = _5413 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _16912;
                                if (_5675 > 0.300000011920928955078125)
                                {
                                    _16912 = 1;
                                }
                                else
                                {
                                    _16912 = (_5675 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5688 = max(1, (_328._m18 / _16912));
                                float _16914;
                                _16914 = 0.0;
                                float _5762;
                                for (int _16913 = 0; _16913 < _5688; _16914 = _5762, _16913++)
                                {
                                    float3 _5734 = _5641 + (((_16902 * ((_4073 * _2551[_16913].x) - (_4071 * _2551[_16913].y))) - (_16907 * ((_4071 * _2551[_16913].x) + (_4073 * _2551[_16913].y)))) * _5619);
                                    float3 _5906 = abs(_5734);
                                    float _5908 = _5906.x;
                                    float _5910 = _5906.y;
                                    bool _5911 = _5908 >= _5910;
                                    bool _5919;
                                    if (_5911)
                                    {
                                        _5919 = _5908 >= _5906.z;
                                    }
                                    else
                                    {
                                        _5919 = _5911;
                                    }
                                    float _16915;
                                    float _16920;
                                    float _16925;
                                    int _16930;
                                    if (_5919)
                                    {
                                        bool _5925 = _5734.x > 0.0;
                                        float _16916;
                                        if (_5925)
                                        {
                                            _16916 = -_5734.z;
                                        }
                                        else
                                        {
                                            _16916 = _5734.z;
                                        }
                                        _16930 = _5925 ? 0 : 1;
                                        _16925 = _5908;
                                        _16920 = -_5734.y;
                                        _16915 = _16916;
                                    }
                                    else
                                    {
                                        bool _5945 = _5910 >= _5908;
                                        bool _5953;
                                        if (_5945)
                                        {
                                            _5953 = _5910 >= _5906.z;
                                        }
                                        else
                                        {
                                            _5953 = _5945;
                                        }
                                        float _16917;
                                        float _16922;
                                        float _16927;
                                        int _16932;
                                        if (_5953)
                                        {
                                            bool _5959 = _5734.y > 0.0;
                                            float _16923;
                                            if (_5959)
                                            {
                                                _16923 = _5734.z;
                                            }
                                            else
                                            {
                                                _16923 = -_5734.z;
                                            }
                                            _16932 = _5959 ? 2 : 3;
                                            _16927 = _5910;
                                            _16922 = _16923;
                                            _16917 = _5734.x;
                                        }
                                        else
                                        {
                                            bool _5977 = _5734.z > 0.0;
                                            float _16919;
                                            if (_5977)
                                            {
                                                _16919 = _5734.x;
                                            }
                                            else
                                            {
                                                _16919 = -_5734.x;
                                            }
                                            _16932 = _5977 ? 4 : 5;
                                            _16927 = _5906.z;
                                            _16922 = -_5734.y;
                                            _16917 = _16919;
                                        }
                                        _16930 = _16932;
                                        _16925 = _16927;
                                        _16920 = _16922;
                                        _16915 = _16917;
                                    }
                                    float2 _6002 = (float2(_16915, _16920) / float2(2.0 * _16925)) + float2(0.5);
                                    _6002.y = 1.0 - _6002.y;
                                    float3 _5758 = float3(fast::clamp(_5597 + (_6002 * float2(0.03125)), _5662, _5668), _5647);
                                    float _16935;
                                    do
                                    {
                                        if (_16930 == 0)
                                        {
                                            _16935 = _2284.sample_compare(_2284Smplr, _5758.xy, _5647);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16930 == 1)
                                            {
                                                _16935 = _2295.sample_compare(_2295Smplr, _5758.xy, _5647);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16930 == 2)
                                                {
                                                    _16935 = _2306.sample_compare(_2306Smplr, _5758.xy, _5647);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16930 == 3)
                                                    {
                                                        _16935 = _2317.sample_compare(_2317Smplr, _5758.xy, _5647);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16930 == 4)
                                                        {
                                                            _16935 = _2328.sample_compare(_2328Smplr, _5758.xy, _5647);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16935 = _2335.sample_compare(_2335Smplr, _5758.xy, _5647);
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
                                    _5762 = _16914 + _16935;
                                }
                                _16952 = _16914 / float(_5688);
                                break;
                            } while(false);
                            if (_16952 <= 0.0)
                            {
                                _17047 = _16544;
                                _17046 = _16541;
                                break;
                            }
                            _17047 = _16544 + ((_5527 * _16894) * _16952);
                            _17046 = _16541 + (((_5527 * _16952) * _15012.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5427 + _3454), _16528)), _16527.w));
                            break;
                        } while(false);
                        _17420 = _17047;
                        _17419 = _17046;
                    }
                    else
                    {
                        _17420 = _16544;
                        _17419 = _16541;
                    }
                }
                float3 _16595;
                do
                {
                    float4 _6178 = _1404.sample(_1404Smplr, _3449._m7);
                    float3 _6186 = ((_6178.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6104 = length(_6186);
                    if (_6104 == 0.0)
                    {
                        _16595 = _16544;
                        break;
                    }
                    float _6130 = _6104 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6186)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6130 == 0.0)
                    {
                        _16595 = _16544;
                        break;
                    }
                    float3 _6146 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6201 = floor(_6146);
                    float3 _6204 = _6146 - _6201;
                    float3 _6212 = (_6204 * _6204) * (float3(3.0) - (_6204 * 2.0));
                    float3 _6286 = fract(_6201 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6295 = _6286 + float3(dot(_6286, _6286.yxz + float3(19.1900005340576171875)));
                    float _6297 = _6295.x;
                    float _6299 = _6295.y;
                    float _6302 = _6295.z;
                    float3 _6329 = fract((_6201 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6338 = _6329 + float3(dot(_6329, _6329.yxz + float3(19.1900005340576171875)));
                    float _6340 = _6338.x;
                    float _6342 = _6338.y;
                    float _6345 = _6338.z;
                    float _6226 = _6212.x;
                    float3 _6372 = fract((_6201 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6381 = _6372 + float3(dot(_6372, _6372.yxz + float3(19.1900005340576171875)));
                    float _6383 = _6381.x;
                    float _6385 = _6381.y;
                    float _6388 = _6381.z;
                    float3 _6415 = fract((_6201 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6424 = _6415 + float3(dot(_6415, _6415.yxz + float3(19.1900005340576171875)));
                    float _6426 = _6424.x;
                    float _6428 = _6424.y;
                    float _6431 = _6424.z;
                    float _6244 = _6212.z;
                    float3 _6458 = fract((_6201 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6467 = _6458 + float3(dot(_6458, _6458.yxz + float3(19.1900005340576171875)));
                    float _6469 = _6467.x;
                    float _6471 = _6467.y;
                    float _6474 = _6467.z;
                    float3 _6501 = fract((_6201 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6510 = _6501 + float3(dot(_6501, _6501.yxz + float3(19.1900005340576171875)));
                    float _6512 = _6510.x;
                    float _6514 = _6510.y;
                    float _6517 = _6510.z;
                    float3 _6544 = fract((_6201 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6553 = _6544 + float3(dot(_6544, _6544.yxz + float3(19.1900005340576171875)));
                    float _6555 = _6553.x;
                    float _6557 = _6553.y;
                    float _6560 = _6553.z;
                    float3 _6587 = fract((_6201 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6596 = _6587 + float3(dot(_6587, _6587.yxz + float3(19.1900005340576171875)));
                    float _6598 = _6596.x;
                    float _6600 = _6596.y;
                    float _6603 = _6596.z;
                    float _6281 = mix(mix(mix(dot(_6204, float3(-1.0) + (fract(float3((_6297 + _6299) * _6302, (_6297 + _6302) * _6299, (_6299 + _6302) * _6297)) * 2.0)), dot(_6204 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6340 + _6342) * _6345, (_6340 + _6345) * _6342, (_6342 + _6345) * _6340)) * 2.0)), _6226), mix(dot(_6204 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6383 + _6385) * _6388, (_6383 + _6388) * _6385, (_6385 + _6388) * _6383)) * 2.0)), dot(_6204 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6426 + _6428) * _6431, (_6426 + _6431) * _6428, (_6428 + _6431) * _6426)) * 2.0)), _6226), _6244), mix(mix(dot(_6204 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6469 + _6471) * _6474, (_6469 + _6474) * _6471, (_6471 + _6474) * _6469)) * 2.0)), dot(_6204 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6512 + _6514) * _6517, (_6512 + _6517) * _6514, (_6514 + _6517) * _6512)) * 2.0)), _6226), mix(dot(_6204 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6555 + _6557) * _6560, (_6555 + _6560) * _6557, (_6557 + _6560) * _6555)) * 2.0)), dot(_6204 - float3(1.0), float3(-1.0) + (fract(float3((_6598 + _6600) * _6603, (_6598 + _6603) * _6600, (_6600 + _6603) * _6598)) * 2.0)), _6226), _6244), _6212.y);
                    _16595 = _16544 + fast::max(float3(0.0), ((_4510 + _16544) * _6130) * fast::clamp(powr(1.019999980926513671875 - abs(_6281), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6648 = (_1002._m7 & 112) != int(0u);
                bool _6652 = (_1002._m7 & 8) != int(0u);
                bool _6655 = _1002._m14 != 0;
                float3 _16597;
                float3 _16598;
                _16598 = _16595;
                _16597 = _16541;
                float3 _17433;
                float3 _17434;
                float _17579;
                float _16810;
                for (int _16596 = 0; _16596 < _328._m27; _16810 = _17579, _16598 = _17434, _16597 = _17433, _16596++)
                {
                    float3 _6675 = fast::normalize(_328._m2 * float4(_328._m29[_16596]._m0.xyz, 0.0)).xyz;
                    float _6679 = dot(_6675, _16528);
                    float _16778;
                    if ((_6648 || _6652) || _6655)
                    {
                        _16778 = abs(_6679);
                    }
                    else
                    {
                        _16778 = fast::max(0.0, _6679);
                    }
                    if (_16778 <= 0.0)
                    {
                        _17579 = _16810;
                        _17434 = _16598;
                        _17433 = _16597;
                        continue;
                    }
                    float _16823;
                    if (_328._m29[_16596]._m5 > 0.0)
                    {
                        float _6794 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16596]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6794 <= 0.0)
                        {
                            _17579 = _16810;
                            _17434 = _16598;
                            _17433 = _16597;
                            continue;
                        }
                        _16823 = _6794;
                    }
                    else
                    {
                        _16823 = 1.0;
                    }
                    float _16805;
                    do
                    {
                        if (_328._m29[_16596]._m3 == 0)
                        {
                            _16805 = 1.0;
                            break;
                        }
                        float2 _6846 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16797;
                        float _16806;
                        int _16781 = 0;
                        for (;;)
                        {
                            if (_16781 < _328._m29[_16596]._m3)
                            {
                                int _6929 = _16781 / 4;
                                int _6931 = spvSMod(_16781, 4);
                                float4 _6947 = _328._m29[_16596]._m7[_16781] * float4(_3449._m0 + (_4456 * _328._m29[_16596]._m2[_6929][_6931]), 1.0);
                                float _6950 = _6947.x * 0.5;
                                float _6951 = _6950 + 0.5;
                                float _6954 = _6947.y * 0.5;
                                float _6955 = 0.5 - _6954;
                                float _6957 = _6947.z;
                                float3 _6958 = float3(_6951, _6955, _6957);
                                float _6974 = _6846.x * 2.0;
                                float _6975 = fast::min(fast::min(_6951, _6955), fast::min(0.5 - _6950, _6954 + 0.5)) - _6974;
                                if ((isunordered(_6975, 0.0) || _6975 < 0.0))
                                {
                                    _16781++;
                                    continue;
                                }
                                float _7023 = float(_328._m29[_16596]._m4 + _16781);
                                int _16782;
                                float _16783;
                                _16783 = 0.0;
                                _16782 = -1;
                                float _16804;
                                for (; _16782 <= 1; _16783 = _16804, _16782++)
                                {
                                    _16804 = _16783;
                                    for (int _16802 = -1; _16802 <= 1; )
                                    {
                                        float4 _7050 = float4(_6958.xy + (float2(float(_16782), float(_16802)) * _6846), _7023, _6957);
                                        _16804 += _1854.sample_compare(_1854Smplr, _7050.xy, uint(rint(_7050.z)), _6957);
                                        _16802++;
                                        continue;
                                    }
                                }
                                float _7064 = _16783 * 0.111111111938953399658203125;
                                int _6995 = _16781 + 1;
                                bool _7001 = _328._m29[_16596]._m6 > 0.0;
                                float _16784;
                                if ((_6995 == _328._m29[_16596]._m3) && _7001)
                                {
                                    _16784 = mix(1.0, _7064, fast::clamp(_6975 / _328._m29[_16596]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16784 = _7064;
                                }
                                float _6871 = _6975 * 10.0;
                                bool _6873 = _6871 < 1.0;
                                bool _6880;
                                if (_6873)
                                {
                                    _6880 = _6995 < _328._m29[_16596]._m3;
                                }
                                else
                                {
                                    _6880 = _6873;
                                }
                                float _16794;
                                if (_6880)
                                {
                                    float4 _7089 = _328._m29[_16596]._m7[_6995] * float4(_3449._m0 + (_4456 * _328._m29[_16596]._m2[_6995 / 4][spvSMod(_6995, 4)]), 1.0);
                                    float _7092 = _7089.x * 0.5;
                                    float _7093 = _7092 + 0.5;
                                    float _7096 = _7089.y * 0.5;
                                    float _7097 = 0.5 - _7096;
                                    float _7099 = _7089.z;
                                    float3 _7100 = float3(_7093, _7097, _7099);
                                    float _7117 = fast::min(fast::min(_7093, _7097), fast::min(0.5 - _7092, _7096 + 0.5)) - _6974;
                                    float _16795;
                                    if (_7117 >= 0.0)
                                    {
                                        float _7165 = float(_328._m29[_16596]._m4 + _6995);
                                        int _16789;
                                        float _16790;
                                        _16790 = 0.0;
                                        _16789 = -1;
                                        float _16801;
                                        for (; _16789 <= 1; _16790 = _16801, _16789++)
                                        {
                                            _16801 = _16790;
                                            for (int _16799 = -1; _16799 <= 1; )
                                            {
                                                float4 _7192 = float4(_7100.xy + (float2(float(_16789), float(_16799)) * _6846), _7165, _7099);
                                                _16801 += _1854.sample_compare(_1854Smplr, _7192.xy, uint(rint(_7192.z)), _7099);
                                                _16799++;
                                                continue;
                                            }
                                        }
                                        float _7206 = _16790 * 0.111111111938953399658203125;
                                        float _16791;
                                        if (((_16781 + 2) == _328._m29[_16596]._m3) && _7001)
                                        {
                                            _16791 = mix(1.0, _7206, fast::clamp(_7117 / _328._m29[_16596]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16791 = _7206;
                                        }
                                        _16795 = mix(_16791, _16784, _6871);
                                    }
                                    else
                                    {
                                        float _16796;
                                        if (_7001)
                                        {
                                            _16796 = mix(1.0, _16784, _6871);
                                        }
                                        else
                                        {
                                            _16796 = _16784;
                                        }
                                        _16795 = _16796;
                                    }
                                    _16794 = _16795;
                                }
                                else
                                {
                                    _16794 = _16784;
                                }
                                _16806 = _16794;
                                _16797 = true;
                                break;
                            }
                            else
                            {
                                _16806 = _16810;
                                _16797 = false;
                                break;
                            }
                        }
                        if (_16797)
                        {
                            _16805 = _16806;
                            break;
                        }
                        _16805 = 1.0;
                        break;
                    } while(false);
                    float _6721 = _16823 * _16805;
                    if (_6721 <= 0.0)
                    {
                        _17579 = _16805;
                        _17434 = _16598;
                        _17433 = _16597;
                        continue;
                    }
                    float3 _7226 = (_328._m29[_16596]._m1.xyz * _328._m29[_16596]._m1.w) * _328._m13;
                    float3 _7239 = powr(fast::max(mix(float3(dot(_7226, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7226, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17579 = _16805;
                    _17434 = _16598 + ((_7239 * _16778) * _6721);
                    _17433 = _16597 + (((_7239 * _6721) * _15012.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6675 + _3454), _16528)), _16527.w));
                }
                _16605 = _16597;
                _16600 = _16598;
                _16599 = _4510;
            }
            else
            {
                _16605 = float3(0.0);
                _16600 = float3(0.0);
                _16599 = float3(0.0);
            }
            float3 _16614;
            float3 _16615;
            float3 _16616;
            if (_4059 > 0.0)
            {
                float3 _4097 = float3(_4059);
                bool _7291;
                if (_3469)
                {
                    _7291 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7291 = _3469;
                }
                float3 _7294 = fast::normalize(_3449._m1);
                float3 _16602;
                _16602 = float3(0.0);
                float3 _17435;
                for (int _16601 = 0; _16601 < _328._m27; _16602 = _17435, _16601++)
                {
                    float _7307 = dot(_328._m29[_16601]._m0.xyz, _7294);
                    float _16756;
                    if (_7291)
                    {
                        _16756 = fast::max(0.0, _7307);
                    }
                    else
                    {
                        _16756 = abs(_7307);
                    }
                    if (_16756 <= 0.0)
                    {
                        _17435 = _16602;
                        continue;
                    }
                    float _16758;
                    if (_328._m29[_16601]._m5 > 0.0)
                    {
                        _16758 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16601]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16758 = 1.0;
                    }
                    float _16771;
                    if (_16758 > 0.0)
                    {
                        float _16761;
                        do
                        {
                            int _7423 = _328._m29[_16601]._m3 - 1;
                            if (_7423 < 0)
                            {
                                _16761 = 1.0;
                                break;
                            }
                            float4 _7504 = _328._m29[_16601]._m7[_7423] * float4(_3449._m0 + (_7294 * _328._m29[_16601]._m2[_7423 / 4][spvSMod(_7423, 4)]), 1.0);
                            float _7507 = _7504.x * 0.5;
                            float _7508 = _7507 + 0.5;
                            float _7511 = _7504.y * 0.5;
                            float _7512 = 0.5 - _7511;
                            float _7514 = _7504.z;
                            float _7532 = fast::min(fast::min(_7508, _7512), fast::min(0.5 - _7507, _7511 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7532, 0.0) || _7532 < 0.0))
                            {
                                _16761 = 1.0;
                                break;
                            }
                            float4 _7459 = float4(_7508, _7512, float(_328._m29[_16601]._m4 + _7423), _7514);
                            float _7461 = _1854.sample_compare(_1854Smplr, _7459.xy, uint(rint(_7459.z)), _7514);
                            float _16760;
                            if (_328._m29[_16601]._m6 > 0.0)
                            {
                                _16760 = mix(1.0, _7461, fast::clamp(_7532 / _328._m29[_16601]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16760 = _7461;
                            }
                            _16761 = _16760;
                            break;
                        } while(false);
                        _16771 = _16758 * _16761;
                    }
                    else
                    {
                        _16771 = _16758;
                    }
                    float3 _7554 = (_328._m29[_16601]._m1.xyz * _328._m29[_16601]._m1.w) * _328._m13;
                    _17435 = _16602 + ((powr(fast::max(mix(float3(dot(_7554, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7554, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16756) * _16771);
                }
                _16616 = mix(_16599, _3449._m9, _4097);
                _16615 = mix(_16600, _3449._m10 + _16602, _4097);
                _16614 = _16605 * (1.0 - _4059);
            }
            else
            {
                _16616 = _16599;
                _16615 = _16600;
                _16614 = _16605;
            }
            bool _7584;
            float _16664;
            do
            {
                _7584 = _328._m43.x <= 0.0;
                if (_7584)
                {
                    _16664 = 1.0;
                    break;
                }
                float4 _7594 = _328._m42 * float4(_3449._m0, 1.0);
                float _7596 = _7594.w;
                if (_7596 > 0.0)
                {
                    float2 _7613 = float2(((_7594.x / _7596) * 0.5) + 0.5, 0.5 - ((_7594.y / _7596) * 0.5));
                    bool _7616 = all(_7613 >= float2(0.0));
                    bool _7622;
                    if (_7616)
                    {
                        _7622 = all(_7613 <= float2(1.0));
                    }
                    else
                    {
                        _7622 = _7616;
                    }
                    if (_7622)
                    {
                        float4 _7626 = _1487.sample(_1487Smplr, _7613, level(0.0));
                        if (abs(_7626.y - _7596) < ((0.02999999932944774627685546875 * _7596) + 0.0500000007450580596923828125))
                        {
                            _16664 = _7626.x;
                            break;
                        }
                    }
                }
                float _16663;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16663 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16663 = gl_FragCoord.z;
                }
                float _7672 = (_328._m9.x * _328._m9.y) / ((_16663 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7681 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7681.y - _7672) < ((0.02999999932944774627685546875 * _7672) + 0.0500000007450580596923828125))
                {
                    _16664 = _7681.x;
                    break;
                }
                _16664 = 1.0;
                break;
            } while(false);
            float4 _3589 = out.m_3443;
            float3 _7718 = powr(fast::max((powr(fast::max(_3589.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16616 * (1.0 - (in.m_3382 * _328._m16))) * _16664) + _16615)) + _16614, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3443.x = _7718.x;
            out.m_3443.y = _7718.y;
            out.m_3443.z = _7718.z;
            float4 _3602 = out.m_3443;
            float _7726 = _328._m6.w * _328._m34;
            float3 _7800 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7801 = -_7800;
            float _7753 = _7801.z;
            float _7757 = fast::min(_7753, _3449._m0.z);
            float _7761 = fast::max(_7753, _3449._m0.z);
            float _7764 = _7761 - _7757;
            float _16745;
            if (_7764 > 1.0)
            {
                _16745 = ((fast::min(_7761, _328._m35) - fast::min(_7757, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7757, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7761, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7764;
            }
            else
            {
                _16745 = exp((-fast::max((0.5 * (_7757 + _7761)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3615 = mix(_3602.xyz, _328._m6.xyz, float3(_7726 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_16745, 1.0, _328._m36))));
            out.m_3443.x = _3615.x;
            out.m_3443.y = _3615.y;
            out.m_3443.z = _3615.z;
            if (_328._m43.z > 0.0)
            {
                float _16747;
                do
                {
                    if (_7584)
                    {
                        _16747 = 1.0;
                        break;
                    }
                    float4 _7896 = _328._m42 * float4(_3449._m0, 1.0);
                    float _7898 = _7896.w;
                    if (_7898 > 0.0)
                    {
                        float2 _7915 = float2(((_7896.x / _7898) * 0.5) + 0.5, 0.5 - ((_7896.y / _7898) * 0.5));
                        bool _7918 = all(_7915 >= float2(0.0));
                        bool _7924;
                        if (_7918)
                        {
                            _7924 = all(_7915 <= float2(1.0));
                        }
                        else
                        {
                            _7924 = _7918;
                        }
                        if (_7924)
                        {
                            float4 _7928 = _1487.sample(_1487Smplr, _7915, level(0.0));
                            if (abs(_7928.y - _7898) < ((0.02999999932944774627685546875 * _7898) + 0.0500000007450580596923828125))
                            {
                                _16747 = _7928.x;
                                break;
                            }
                        }
                    }
                    float _16746;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16746 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16746 = gl_FragCoord.z;
                    }
                    float _7974 = (_328._m9.x * _328._m9.y) / ((_16746 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7983 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7983.y - _7974) < ((0.02999999932944774627685546875 * _7974) + 0.0500000007450580596923828125))
                    {
                        _16747 = _7983.x;
                        break;
                    }
                    _16747 = 1.0;
                    break;
                } while(false);
                out.m_3443.x = _16747;
                out.m_3443.y = _16747;
                out.m_3443.z = _16747;
            }
            float _16752;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16752 = 0.0;
                    break;
                }
                float _16748;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16748 = 0.0;
                        break;
                    }
                    _16748 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7801, _3449._m0));
                    break;
                } while(false);
                float _16751;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16751 = 0.0;
                        break;
                    }
                    float _16750;
                    _16750 = 0.0;
                    for (int _16749 = 0; _16749 < 16; )
                    {
                        float2 _8098 = mix(_7801.xy, _3449._m0.xy, float2((float(_16749) + 0.5) * 0.0625));
                        float2 _8109 = fast::min(_8098 - _328._m8.xy, _328._m8.zw - _8098);
                        _16750 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8109.x, _8109.y)));
                        _16749++;
                        continue;
                    }
                    _16751 = 1.0 - exp(-(((_16750 * 0.375) * distance(_7801.xy, _3449._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16752 = _328._m6.w * fast::max(_16748, _16751);
                break;
            } while(false);
            if (_16752 > 0.0)
            {
                float4 _3647 = out.m_3443;
                float3 _8149 = fast::normalize(_3449._m0 + _7800);
                float4 _8183 = _901.sample(_901Smplr, float3(-_8149.x, _8149.yz));
                float _8206 = fast::max(dot(_8149, _328._m31.xyz), 0.0);
                float _8210 = 1.0 - abs(_8149.z);
                float _16754;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16754 = 0.0;
                        break;
                    }
                    float3 _8265 = fast::normalize(_8149);
                    float _8267 = _8265.z;
                    float _16753;
                    if (_8267 > 0.0)
                    {
                        _16753 = fast::clamp((fast::max(_328._m35 - _7753, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7753, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8267 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16753 = 1.0;
                    }
                    _16754 = (_7726 * (1.0 - smoothstep(0.0, _328._m7.z, _8267))) * mix(_16753, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3655 = mix(_3647.xyz, mix((_8183.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8206 * _8206) * _8206) * _8206) * _8210) * _8210) + (0.5 * powr(_8206, 64.0)))), _328._m6.xyz, float3(fast::max(_16754, _328._m6.w * _328._m30.w))), float3(_16752));
                out.m_3443.x = _3655.x;
                out.m_3443.y = _3655.y;
                out.m_3443.z = _3655.z;
            }
        }
        else
        {
            float4 _15595;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8397 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8398 = -_8397;
                float3 _8353 = fast::normalize(_3449._m0 + _8397);
                float3 _8358 = faceforward(fast::normalize(_3449._m1), _8353, _3449._m1);
                float _8363 = fast::clamp(1.0 + dot(_8358, _8353), 0.0, 1.0);
                float3 _8366 = reflect(_8353, _8358);
                float4 _8414 = _901.sample(_901Smplr, float3(-_8366.x, _8366.yz));
                float _8437 = fast::max(dot(_8366, _328._m31.xyz), 0.0);
                float _8441 = 1.0 - abs(_8366.z);
                float _15594;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15594 = 0.0;
                        break;
                    }
                    float3 _8496 = fast::normalize(_8366);
                    float _8498 = _8496.z;
                    float _15593;
                    if (_8498 > 0.0)
                    {
                        float _8502 = _8398.z;
                        _15593 = fast::clamp((fast::max(_328._m35 - _8502, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8502, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8498 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15593 = 1.0;
                    }
                    _15594 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8498))) * mix(_15593, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8425 = mix((_8414.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8437 * _8437) * _8437) * _8437) * _8441) * _8441) + (0.5 * powr(_8437, 64.0)))), _328._m6.xyz, float3(fast::max(_15594, _328._m6.w * _328._m30.w)));
                _15595 = float4(_8425, mix(0.07999999821186065673828125, 1.0, (((_8363 * _8363) * _8363) * _8363) * _8363)) * _3449._m8;
            }
            else
            {
                float4 _15592;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15592 = mix(_1117.sample(_1117Smplr, _3449._m6), _1121.sample(_1121Smplr, _3449._m6), float4(_1002._m21));
                        break;
                    }
                    _15592 = _1117.sample(_1117Smplr, _3449._m6);
                    break;
                } while(false);
                _15595 = _15592 * _3449._m8;
            }
            float4 _15598;
            if (_328._m26 == 2)
            {
                float3 _15596;
                do
                {
                    int3 _8660 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8687 = (((((_8660.z * int(_328._m5._m3.y)) + _8660.y) * int(_328._m5._m3.x)) + _8660.x) * 2) + 1;
                    if (_1330._m0[_8687] < 3)
                    {
                        _15596 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8687] < 6)
                        {
                            _15596 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8687] < 9)
                            {
                                _15596 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15596 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8609 = _15596 * (0.5 + dot(_15595.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15287 = _15595;
                _15287.x = _8609.x;
                _15287.y = _8609.y;
                _15287.z = _8609.z;
                _15598 = _15287;
            }
            else
            {
                _15598 = _15595;
            }
            out.m_3443 = _15598;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8732 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15798;
                float3 _15799;
                float3 _15804;
                if (_8732 < 1.0)
                {
                    float4 _15726;
                    float3 _15727;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15727 = fast::normalize(_3449._m3);
                        _15726 = float4(_15598.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8864 = float3(_3449._m6, 1.0);
                        float3 _8875 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8899 = float3(_3449._m6, 2.0);
                        float4 _8900 = _978.sample(_978Smplr, _8899.xy, uint(rint(_8899.z)));
                        float2 _8932;
                        _8932.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                        _8932.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                        float _8954 = powr(1.0 + (_1002._m11 * _8900.w), 4.0);
                        _15727 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _8864.xy, uint(rint(_8864.z))).xyz * 2.0) - float3(1.0)) * _8875));
                        _15726 = float4(_8900.xyz * _1002._m10, _8954 * fast::min(1.0 / (1.0 + (_8954 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8864.xy, uint(rint(_8864.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8875), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8954 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8864.xy, uint(rint(_8864.z)), level(fast::max(1.0, _8932.x))).xyz * 2.0) - float3(1.0)) * _8875), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9006 = powr(fast::max(_15726.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15302;
                    _15302.x = _9006.x;
                    _15302.y = _9006.y;
                    _15302.z = _9006.z;
                    float _9014 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8744 = sin(_9014);
                    float _8746 = cos(_9014);
                    float3 _9129 = fast::normalize(_3449._m1);
                    float _9150 = 0.5 * _9129.z;
                    float4 _9188 = _1419.sample(_1419Smplr, _3449._m7);
                    float4 _9195 = _1419.sample(_1419Smplr, _3449._m7);
                    float _9160 = fast::max(0.25, _9188.y) * (1.0 - (_9195.x * _328._m16));
                    float3 _15729;
                    _15729 = float3(0.0);
                    for (int _15728 = 0; _15728 < _328._m27; )
                    {
                        float3 _9248 = (_328._m29[_15728]._m1.xyz * _328._m29[_15728]._m1.w) * _328._m13;
                        _15729 += (powr(fast::max(mix(float3(dot(_9248, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9248, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15728]._m0.z, 0.0));
                        _15728++;
                        continue;
                    }
                    float3 _9183 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9129, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9160, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9150)) + (((_15729 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9160), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9150));
                    float3 _15741;
                    float3 _15744;
                    if (_328._m23 == 0)
                    {
                        int3 _9289 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9310 = ((((_9289.z * int(_328._m5._m3.y)) + _9289.y) * int(_328._m5._m3.x)) + _9289.x) * 2;
                        int _9316 = _9310 + 1;
                        float3 _15742;
                        float3 _15745;
                        _15745 = float3(0.0);
                        _15742 = float3(0.0);
                        float3 _16445;
                        float3 _16446;
                        for (int _15730 = 0; _15730 < _1330._m0[_9316]; _15745 = _16446, _15742 = _16445, _15730++)
                        {
                            int _9059 = _1330._m0[_9310] + _15730;
                            do
                            {
                                float3 _9353 = _2935._m1[_1347._m0[_9059]]._m0.xyz - _3449._m0;
                                float _9362 = fast::clamp(1.0 - (length(_9353) / _2935._m1[_1347._m0[_9059]]._m0.w), 0.0, 1.0);
                                if (_9362 <= 0.0)
                                {
                                    _16446 = _15745;
                                    _16445 = _15742;
                                    break;
                                }
                                float3 _9376 = fast::normalize(_328._m2 * float4(_9353, 0.0)).xyz;
                                float _9391 = dot(_9376, _15727);
                                float _16293;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16293 = abs(_9391);
                                }
                                else
                                {
                                    _16293 = fast::max(0.0, _9391);
                                }
                                if ((_9362 * _16293) <= 0.0)
                                {
                                    _16446 = _15745;
                                    _16445 = _15742;
                                    break;
                                }
                                float3 _9463 = (_2935._m1[_1347._m0[_9059]]._m1.xyz * _2935._m1[_1347._m0[_9059]]._m1.w) * _328._m13;
                                float3 _9476 = powr(fast::max(mix(float3(dot(_9463, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9463, float3(_328._m14)) * _9362, float3(0.0)), float3(2.2000000476837158203125));
                                float _16351;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_9059]]._m2.x < 0.0)
                                    {
                                        _16351 = 1.0;
                                        break;
                                    }
                                    float2 _9539 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9546 = _2935._m1[_1347._m0[_9059]]._m2 / _9539;
                                    float3 _9556 = _3449._m0 - _2935._m1[_1347._m0[_9059]]._m0.xyz;
                                    float _9568 = ((_2935._m1[_1347._m0[_9059]]._m0.w * 3.0) * (length(_9556) / _2935._m1[_1347._m0[_9059]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9590 = (_3449._m0 + ((_3449._m1 * _9568) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_9556)), 0.0)))) - _2935._m1[_1347._m0[_9059]]._m0.xyz;
                                    float _9596 = length(_9590) / _2935._m1[_1347._m0[_9059]]._m0.w;
                                    float3 _9727 = abs(_9590);
                                    float _9729 = _9727.x;
                                    float _9731 = _9727.y;
                                    bool _9732 = _9729 >= _9731;
                                    bool _9740;
                                    if (_9732)
                                    {
                                        _9740 = _9729 >= _9727.z;
                                    }
                                    else
                                    {
                                        _9740 = _9732;
                                    }
                                    int _16296;
                                    if (_9740)
                                    {
                                        _16296 = (_9590.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9766 = _9731 >= _9729;
                                        bool _9774;
                                        if (_9766)
                                        {
                                            _9774 = _9731 >= _9727.z;
                                        }
                                        else
                                        {
                                            _9774 = _9766;
                                        }
                                        int _16298;
                                        if (_9774)
                                        {
                                            _16298 = (_9590.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16298 = (_9590.z > 0.0) ? 4 : 5;
                                        }
                                        _16296 = _16298;
                                    }
                                    float3 _16301;
                                    float3 _16306;
                                    if (_16296 == 0)
                                    {
                                        _16306 = float3(0.0, -1.0, 0.0);
                                        _16301 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16302;
                                        float3 _16307;
                                        if (_16296 == 1)
                                        {
                                            _16307 = float3(0.0, -1.0, 0.0);
                                            _16302 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16303;
                                            float3 _16308;
                                            if (_16296 == 2)
                                            {
                                                _16308 = float3(0.0, 0.0, 1.0);
                                                _16303 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9838 = _16296 == 3;
                                                float3 _16304;
                                                if (_9838)
                                                {
                                                    _16304 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16304 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16296 == 4));
                                                }
                                                _16308 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9838));
                                                _16303 = _16304;
                                            }
                                            _16307 = _16308;
                                            _16302 = _16303;
                                        }
                                        _16306 = _16307;
                                        _16301 = _16302;
                                    }
                                    float2 _9608 = float2(0.5) / _9539;
                                    float2 _9611 = _9546 + _9608;
                                    float2 _9617 = (_9546 + float2(0.03125)) - _9608;
                                    float _9624 = _9362 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _16311;
                                    if (_9624 > 0.300000011920928955078125)
                                    {
                                        _16311 = 1;
                                    }
                                    else
                                    {
                                        _16311 = (_9624 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9637 = max(1, (_328._m18 / _16311));
                                    float _16313;
                                    _16313 = 0.0;
                                    float _9711;
                                    for (int _16312 = 0; _16312 < _9637; _16313 = _9711, _16312++)
                                    {
                                        float3 _9683 = _9590 + (((_16301 * ((_8746 * _2551[_16312].x) - (_8744 * _2551[_16312].y))) - (_16306 * ((_8744 * _2551[_16312].x) + (_8746 * _2551[_16312].y)))) * _9568);
                                        float3 _9855 = abs(_9683);
                                        float _9857 = _9855.x;
                                        float _9859 = _9855.y;
                                        bool _9860 = _9857 >= _9859;
                                        bool _9868;
                                        if (_9860)
                                        {
                                            _9868 = _9857 >= _9855.z;
                                        }
                                        else
                                        {
                                            _9868 = _9860;
                                        }
                                        float _16314;
                                        float _16319;
                                        float _16324;
                                        int _16329;
                                        if (_9868)
                                        {
                                            bool _9874 = _9683.x > 0.0;
                                            float _16315;
                                            if (_9874)
                                            {
                                                _16315 = -_9683.z;
                                            }
                                            else
                                            {
                                                _16315 = _9683.z;
                                            }
                                            _16329 = _9874 ? 0 : 1;
                                            _16324 = _9857;
                                            _16319 = -_9683.y;
                                            _16314 = _16315;
                                        }
                                        else
                                        {
                                            bool _9894 = _9859 >= _9857;
                                            bool _9902;
                                            if (_9894)
                                            {
                                                _9902 = _9859 >= _9855.z;
                                            }
                                            else
                                            {
                                                _9902 = _9894;
                                            }
                                            float _16316;
                                            float _16321;
                                            float _16326;
                                            int _16331;
                                            if (_9902)
                                            {
                                                bool _9908 = _9683.y > 0.0;
                                                float _16322;
                                                if (_9908)
                                                {
                                                    _16322 = _9683.z;
                                                }
                                                else
                                                {
                                                    _16322 = -_9683.z;
                                                }
                                                _16331 = _9908 ? 2 : 3;
                                                _16326 = _9859;
                                                _16321 = _16322;
                                                _16316 = _9683.x;
                                            }
                                            else
                                            {
                                                bool _9926 = _9683.z > 0.0;
                                                float _16318;
                                                if (_9926)
                                                {
                                                    _16318 = _9683.x;
                                                }
                                                else
                                                {
                                                    _16318 = -_9683.x;
                                                }
                                                _16331 = _9926 ? 4 : 5;
                                                _16326 = _9855.z;
                                                _16321 = -_9683.y;
                                                _16316 = _16318;
                                            }
                                            _16329 = _16331;
                                            _16324 = _16326;
                                            _16319 = _16321;
                                            _16314 = _16316;
                                        }
                                        float2 _9951 = (float2(_16314, _16319) / float2(2.0 * _16324)) + float2(0.5);
                                        _9951.y = 1.0 - _9951.y;
                                        float3 _9707 = float3(fast::clamp(_9546 + (_9951 * float2(0.03125)), _9611, _9617), _9596);
                                        float _16334;
                                        do
                                        {
                                            if (_16329 == 0)
                                            {
                                                _16334 = _2284.sample_compare(_2284Smplr, _9707.xy, _9596);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16329 == 1)
                                                {
                                                    _16334 = _2295.sample_compare(_2295Smplr, _9707.xy, _9596);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16329 == 2)
                                                    {
                                                        _16334 = _2306.sample_compare(_2306Smplr, _9707.xy, _9596);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16329 == 3)
                                                        {
                                                            _16334 = _2317.sample_compare(_2317Smplr, _9707.xy, _9596);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16329 == 4)
                                                            {
                                                                _16334 = _2328.sample_compare(_2328Smplr, _9707.xy, _9596);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16334 = _2335.sample_compare(_2335Smplr, _9707.xy, _9596);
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
                                        _9711 = _16313 + _16334;
                                    }
                                    _16351 = _16313 / float(_9637);
                                    break;
                                } while(false);
                                if (_16351 <= 0.0)
                                {
                                    _16446 = _15745;
                                    _16445 = _15742;
                                    break;
                                }
                                _16446 = _15745 + ((_9476 * _16293) * _16351);
                                _16445 = _15742 + (((_9476 * _16351) * _15302.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9376 + _3454), _15727)), _15726.w));
                                break;
                            } while(false);
                        }
                        _15744 = _15745;
                        _15741 = _15742;
                    }
                    else
                    {
                        _15744 = float3(0.0);
                        _15741 = float3(0.0);
                    }
                    float3 _15740;
                    float3 _15743;
                    _15743 = _15744;
                    _15740 = _15741;
                    spvUnsafeArray<uint4, 4> _9027;
                    float3 _17255;
                    float3 _17256;
                    for (int _15731 = 0; _15731 < _2965._m0; _15743 = _17256, _15740 = _17255, _15731++)
                    {
                        _9027[0] = _2972._m0[0u];
                        _9027[1] = _2972._m0[1u];
                        _9027[2] = _2972._m0[2u];
                        _9027[3] = _2972._m0[3u];
                        if ((_9027[_15731 >> 7][(_15731 >> 5) & 3] & (1u << uint(_15731 & 31))) != 0u)
                        {
                            float3 _16265;
                            float3 _16266;
                            do
                            {
                                float3 _10077 = _2965._m1[_15731]._m0.xyz - _3449._m0;
                                float _10086 = fast::clamp(1.0 - (length(_10077) / _2965._m1[_15731]._m0.w), 0.0, 1.0);
                                if (_10086 <= 0.0)
                                {
                                    _16266 = _15743;
                                    _16265 = _15740;
                                    break;
                                }
                                float3 _10100 = fast::normalize(_328._m2 * float4(_10077, 0.0)).xyz;
                                float _10115 = dot(_10100, _15727);
                                float _16113;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16113 = abs(_10115);
                                }
                                else
                                {
                                    _16113 = fast::max(0.0, _10115);
                                }
                                if ((_10086 * _16113) <= 0.0)
                                {
                                    _16266 = _15743;
                                    _16265 = _15740;
                                    break;
                                }
                                float3 _10187 = (_2965._m1[_15731]._m1.xyz * _2965._m1[_15731]._m1.w) * _328._m13;
                                float3 _10200 = powr(fast::max(mix(float3(dot(_10187, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10187, float3(_328._m14)) * _10086, float3(0.0)), float3(2.2000000476837158203125));
                                float _16171;
                                do
                                {
                                    if (_2965._m1[_15731]._m2.x < 0.0)
                                    {
                                        _16171 = 1.0;
                                        break;
                                    }
                                    float2 _10263 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10270 = _2965._m1[_15731]._m2 / _10263;
                                    float3 _10280 = _3449._m0 - _2965._m1[_15731]._m0.xyz;
                                    float _10292 = ((_2965._m1[_15731]._m0.w * 3.0) * (length(_10280) / _2965._m1[_15731]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10314 = (_3449._m0 + ((_3449._m1 * _10292) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_10280)), 0.0)))) - _2965._m1[_15731]._m0.xyz;
                                    float _10320 = length(_10314) / _2965._m1[_15731]._m0.w;
                                    float3 _10451 = abs(_10314);
                                    float _10453 = _10451.x;
                                    float _10455 = _10451.y;
                                    bool _10456 = _10453 >= _10455;
                                    bool _10464;
                                    if (_10456)
                                    {
                                        _10464 = _10453 >= _10451.z;
                                    }
                                    else
                                    {
                                        _10464 = _10456;
                                    }
                                    int _16116;
                                    if (_10464)
                                    {
                                        _16116 = (_10314.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10490 = _10455 >= _10453;
                                        bool _10498;
                                        if (_10490)
                                        {
                                            _10498 = _10455 >= _10451.z;
                                        }
                                        else
                                        {
                                            _10498 = _10490;
                                        }
                                        int _16118;
                                        if (_10498)
                                        {
                                            _16118 = (_10314.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16118 = (_10314.z > 0.0) ? 4 : 5;
                                        }
                                        _16116 = _16118;
                                    }
                                    float3 _16121;
                                    float3 _16126;
                                    if (_16116 == 0)
                                    {
                                        _16126 = float3(0.0, -1.0, 0.0);
                                        _16121 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16122;
                                        float3 _16127;
                                        if (_16116 == 1)
                                        {
                                            _16127 = float3(0.0, -1.0, 0.0);
                                            _16122 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16123;
                                            float3 _16128;
                                            if (_16116 == 2)
                                            {
                                                _16128 = float3(0.0, 0.0, 1.0);
                                                _16123 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10562 = _16116 == 3;
                                                float3 _16124;
                                                if (_10562)
                                                {
                                                    _16124 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16124 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16116 == 4));
                                                }
                                                _16128 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10562));
                                                _16123 = _16124;
                                            }
                                            _16127 = _16128;
                                            _16122 = _16123;
                                        }
                                        _16126 = _16127;
                                        _16121 = _16122;
                                    }
                                    float2 _10332 = float2(0.5) / _10263;
                                    float2 _10335 = _10270 + _10332;
                                    float2 _10341 = (_10270 + float2(0.03125)) - _10332;
                                    float _10348 = _10086 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _16131;
                                    if (_10348 > 0.300000011920928955078125)
                                    {
                                        _16131 = 1;
                                    }
                                    else
                                    {
                                        _16131 = (_10348 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10361 = max(1, (_328._m18 / _16131));
                                    float _16133;
                                    _16133 = 0.0;
                                    float _10435;
                                    for (int _16132 = 0; _16132 < _10361; _16133 = _10435, _16132++)
                                    {
                                        float3 _10407 = _10314 + (((_16121 * ((_8746 * _2551[_16132].x) - (_8744 * _2551[_16132].y))) - (_16126 * ((_8744 * _2551[_16132].x) + (_8746 * _2551[_16132].y)))) * _10292);
                                        float3 _10579 = abs(_10407);
                                        float _10581 = _10579.x;
                                        float _10583 = _10579.y;
                                        bool _10584 = _10581 >= _10583;
                                        bool _10592;
                                        if (_10584)
                                        {
                                            _10592 = _10581 >= _10579.z;
                                        }
                                        else
                                        {
                                            _10592 = _10584;
                                        }
                                        float _16134;
                                        float _16139;
                                        float _16144;
                                        int _16149;
                                        if (_10592)
                                        {
                                            bool _10598 = _10407.x > 0.0;
                                            float _16135;
                                            if (_10598)
                                            {
                                                _16135 = -_10407.z;
                                            }
                                            else
                                            {
                                                _16135 = _10407.z;
                                            }
                                            _16149 = _10598 ? 0 : 1;
                                            _16144 = _10581;
                                            _16139 = -_10407.y;
                                            _16134 = _16135;
                                        }
                                        else
                                        {
                                            bool _10618 = _10583 >= _10581;
                                            bool _10626;
                                            if (_10618)
                                            {
                                                _10626 = _10583 >= _10579.z;
                                            }
                                            else
                                            {
                                                _10626 = _10618;
                                            }
                                            float _16136;
                                            float _16141;
                                            float _16146;
                                            int _16151;
                                            if (_10626)
                                            {
                                                bool _10632 = _10407.y > 0.0;
                                                float _16142;
                                                if (_10632)
                                                {
                                                    _16142 = _10407.z;
                                                }
                                                else
                                                {
                                                    _16142 = -_10407.z;
                                                }
                                                _16151 = _10632 ? 2 : 3;
                                                _16146 = _10583;
                                                _16141 = _16142;
                                                _16136 = _10407.x;
                                            }
                                            else
                                            {
                                                bool _10650 = _10407.z > 0.0;
                                                float _16138;
                                                if (_10650)
                                                {
                                                    _16138 = _10407.x;
                                                }
                                                else
                                                {
                                                    _16138 = -_10407.x;
                                                }
                                                _16151 = _10650 ? 4 : 5;
                                                _16146 = _10579.z;
                                                _16141 = -_10407.y;
                                                _16136 = _16138;
                                            }
                                            _16149 = _16151;
                                            _16144 = _16146;
                                            _16139 = _16141;
                                            _16134 = _16136;
                                        }
                                        float2 _10675 = (float2(_16134, _16139) / float2(2.0 * _16144)) + float2(0.5);
                                        _10675.y = 1.0 - _10675.y;
                                        float3 _10431 = float3(fast::clamp(_10270 + (_10675 * float2(0.03125)), _10335, _10341), _10320);
                                        float _16154;
                                        do
                                        {
                                            if (_16149 == 0)
                                            {
                                                _16154 = _2284.sample_compare(_2284Smplr, _10431.xy, _10320);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16149 == 1)
                                                {
                                                    _16154 = _2295.sample_compare(_2295Smplr, _10431.xy, _10320);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16149 == 2)
                                                    {
                                                        _16154 = _2306.sample_compare(_2306Smplr, _10431.xy, _10320);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16149 == 3)
                                                        {
                                                            _16154 = _2317.sample_compare(_2317Smplr, _10431.xy, _10320);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16149 == 4)
                                                            {
                                                                _16154 = _2328.sample_compare(_2328Smplr, _10431.xy, _10320);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16154 = _2335.sample_compare(_2335Smplr, _10431.xy, _10320);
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
                                        _10435 = _16133 + _16154;
                                    }
                                    _16171 = _16133 / float(_10361);
                                    break;
                                } while(false);
                                if (_16171 <= 0.0)
                                {
                                    _16266 = _15743;
                                    _16265 = _15740;
                                    break;
                                }
                                _16266 = _15743 + ((_10200 * _16113) * _16171);
                                _16265 = _15740 + (((_10200 * _16171) * _15302.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10100 + _3454), _15727)), _15726.w));
                                break;
                            } while(false);
                            _17256 = _16266;
                            _17255 = _16265;
                        }
                        else
                        {
                            _17256 = _15743;
                            _17255 = _15740;
                        }
                    }
                    float3 _15794;
                    do
                    {
                        float4 _10851 = _1404.sample(_1404Smplr, _3449._m7);
                        float3 _10859 = ((_10851.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10777 = length(_10859);
                        if (_10777 == 0.0)
                        {
                            _15794 = _15743;
                            break;
                        }
                        float _10803 = _10777 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10859)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10803 == 0.0)
                        {
                            _15794 = _15743;
                            break;
                        }
                        float3 _10819 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10874 = floor(_10819);
                        float3 _10877 = _10819 - _10874;
                        float3 _10885 = (_10877 * _10877) * (float3(3.0) - (_10877 * 2.0));
                        float3 _10959 = fract(_10874 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10968 = _10959 + float3(dot(_10959, _10959.yxz + float3(19.1900005340576171875)));
                        float _10970 = _10968.x;
                        float _10972 = _10968.y;
                        float _10975 = _10968.z;
                        float3 _11002 = fract((_10874 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11011 = _11002 + float3(dot(_11002, _11002.yxz + float3(19.1900005340576171875)));
                        float _11013 = _11011.x;
                        float _11015 = _11011.y;
                        float _11018 = _11011.z;
                        float _10899 = _10885.x;
                        float3 _11045 = fract((_10874 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11054 = _11045 + float3(dot(_11045, _11045.yxz + float3(19.1900005340576171875)));
                        float _11056 = _11054.x;
                        float _11058 = _11054.y;
                        float _11061 = _11054.z;
                        float3 _11088 = fract((_10874 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11097 = _11088 + float3(dot(_11088, _11088.yxz + float3(19.1900005340576171875)));
                        float _11099 = _11097.x;
                        float _11101 = _11097.y;
                        float _11104 = _11097.z;
                        float _10917 = _10885.z;
                        float3 _11131 = fract((_10874 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11140 = _11131 + float3(dot(_11131, _11131.yxz + float3(19.1900005340576171875)));
                        float _11142 = _11140.x;
                        float _11144 = _11140.y;
                        float _11147 = _11140.z;
                        float3 _11174 = fract((_10874 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11183 = _11174 + float3(dot(_11174, _11174.yxz + float3(19.1900005340576171875)));
                        float _11185 = _11183.x;
                        float _11187 = _11183.y;
                        float _11190 = _11183.z;
                        float3 _11217 = fract((_10874 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11226 = _11217 + float3(dot(_11217, _11217.yxz + float3(19.1900005340576171875)));
                        float _11228 = _11226.x;
                        float _11230 = _11226.y;
                        float _11233 = _11226.z;
                        float3 _11260 = fract((_10874 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11269 = _11260 + float3(dot(_11260, _11260.yxz + float3(19.1900005340576171875)));
                        float _11271 = _11269.x;
                        float _11273 = _11269.y;
                        float _11276 = _11269.z;
                        float _10954 = mix(mix(mix(dot(_10877, float3(-1.0) + (fract(float3((_10970 + _10972) * _10975, (_10970 + _10975) * _10972, (_10972 + _10975) * _10970)) * 2.0)), dot(_10877 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11013 + _11015) * _11018, (_11013 + _11018) * _11015, (_11015 + _11018) * _11013)) * 2.0)), _10899), mix(dot(_10877 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11056 + _11058) * _11061, (_11056 + _11061) * _11058, (_11058 + _11061) * _11056)) * 2.0)), dot(_10877 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11099 + _11101) * _11104, (_11099 + _11104) * _11101, (_11101 + _11104) * _11099)) * 2.0)), _10899), _10917), mix(mix(dot(_10877 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11142 + _11144) * _11147, (_11142 + _11147) * _11144, (_11144 + _11147) * _11142)) * 2.0)), dot(_10877 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11185 + _11187) * _11190, (_11185 + _11190) * _11187, (_11187 + _11190) * _11185)) * 2.0)), _10899), mix(dot(_10877 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11228 + _11230) * _11233, (_11228 + _11233) * _11230, (_11230 + _11233) * _11228)) * 2.0)), dot(_10877 - float3(1.0), float3(-1.0) + (fract(float3((_11271 + _11273) * _11276, (_11271 + _11276) * _11273, (_11273 + _11276) * _11271)) * 2.0)), _10899), _10917), _10885.y);
                        _15794 = _15743 + fast::max(float3(0.0), ((_9183 + _15743) * _10803) * fast::clamp(powr(1.019999980926513671875 - abs(_10954), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11321 = (_1002._m7 & 112) != int(0u);
                    bool _11325 = (_1002._m7 & 8) != int(0u);
                    bool _11328 = _1002._m14 != 0;
                    float3 _15796;
                    float3 _15797;
                    _15797 = _15794;
                    _15796 = _15740;
                    float3 _17269;
                    float3 _17270;
                    float _17415;
                    float _16026;
                    for (int _15795 = 0; _15795 < _328._m27; _16026 = _17415, _15797 = _17270, _15796 = _17269, _15795++)
                    {
                        float3 _11348 = fast::normalize(_328._m2 * float4(_328._m29[_15795]._m0.xyz, 0.0)).xyz;
                        float _11352 = dot(_11348, _15727);
                        float _15994;
                        if ((_11321 || _11325) || _11328)
                        {
                            _15994 = abs(_11352);
                        }
                        else
                        {
                            _15994 = fast::max(0.0, _11352);
                        }
                        if (_15994 <= 0.0)
                        {
                            _17415 = _16026;
                            _17270 = _15797;
                            _17269 = _15796;
                            continue;
                        }
                        float _16042;
                        if (_328._m29[_15795]._m5 > 0.0)
                        {
                            float _11467 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15795]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11467 <= 0.0)
                            {
                                _17415 = _16026;
                                _17270 = _15797;
                                _17269 = _15796;
                                continue;
                            }
                            _16042 = _11467;
                        }
                        else
                        {
                            _16042 = 1.0;
                        }
                        float _16021;
                        do
                        {
                            if (_328._m29[_15795]._m3 == 0)
                            {
                                _16021 = 1.0;
                                break;
                            }
                            float2 _11519 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _16013;
                            float _16022;
                            int _15997 = 0;
                            for (;;)
                            {
                                if (_15997 < _328._m29[_15795]._m3)
                                {
                                    int _11602 = _15997 / 4;
                                    int _11604 = spvSMod(_15997, 4);
                                    float4 _11620 = _328._m29[_15795]._m7[_15997] * float4(_3449._m0 + (_9129 * _328._m29[_15795]._m2[_11602][_11604]), 1.0);
                                    float _11623 = _11620.x * 0.5;
                                    float _11624 = _11623 + 0.5;
                                    float _11627 = _11620.y * 0.5;
                                    float _11628 = 0.5 - _11627;
                                    float _11630 = _11620.z;
                                    float3 _11631 = float3(_11624, _11628, _11630);
                                    float _11647 = _11519.x * 2.0;
                                    float _11648 = fast::min(fast::min(_11624, _11628), fast::min(0.5 - _11623, _11627 + 0.5)) - _11647;
                                    if ((isunordered(_11648, 0.0) || _11648 < 0.0))
                                    {
                                        _15997++;
                                        continue;
                                    }
                                    float _11696 = float(_328._m29[_15795]._m4 + _15997);
                                    int _15998;
                                    float _15999;
                                    _15999 = 0.0;
                                    _15998 = -1;
                                    float _16020;
                                    for (; _15998 <= 1; _15999 = _16020, _15998++)
                                    {
                                        _16020 = _15999;
                                        for (int _16018 = -1; _16018 <= 1; )
                                        {
                                            float4 _11723 = float4(_11631.xy + (float2(float(_15998), float(_16018)) * _11519), _11696, _11630);
                                            _16020 += _1854.sample_compare(_1854Smplr, _11723.xy, uint(rint(_11723.z)), _11630);
                                            _16018++;
                                            continue;
                                        }
                                    }
                                    float _11737 = _15999 * 0.111111111938953399658203125;
                                    int _11668 = _15997 + 1;
                                    bool _11674 = _328._m29[_15795]._m6 > 0.0;
                                    float _16000;
                                    if ((_11668 == _328._m29[_15795]._m3) && _11674)
                                    {
                                        _16000 = mix(1.0, _11737, fast::clamp(_11648 / _328._m29[_15795]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16000 = _11737;
                                    }
                                    float _11544 = _11648 * 10.0;
                                    bool _11546 = _11544 < 1.0;
                                    bool _11553;
                                    if (_11546)
                                    {
                                        _11553 = _11668 < _328._m29[_15795]._m3;
                                    }
                                    else
                                    {
                                        _11553 = _11546;
                                    }
                                    float _16010;
                                    if (_11553)
                                    {
                                        float4 _11762 = _328._m29[_15795]._m7[_11668] * float4(_3449._m0 + (_9129 * _328._m29[_15795]._m2[_11668 / 4][spvSMod(_11668, 4)]), 1.0);
                                        float _11765 = _11762.x * 0.5;
                                        float _11766 = _11765 + 0.5;
                                        float _11769 = _11762.y * 0.5;
                                        float _11770 = 0.5 - _11769;
                                        float _11772 = _11762.z;
                                        float3 _11773 = float3(_11766, _11770, _11772);
                                        float _11790 = fast::min(fast::min(_11766, _11770), fast::min(0.5 - _11765, _11769 + 0.5)) - _11647;
                                        float _16011;
                                        if (_11790 >= 0.0)
                                        {
                                            float _11838 = float(_328._m29[_15795]._m4 + _11668);
                                            int _16005;
                                            float _16006;
                                            _16006 = 0.0;
                                            _16005 = -1;
                                            float _16017;
                                            for (; _16005 <= 1; _16006 = _16017, _16005++)
                                            {
                                                _16017 = _16006;
                                                for (int _16015 = -1; _16015 <= 1; )
                                                {
                                                    float4 _11865 = float4(_11773.xy + (float2(float(_16005), float(_16015)) * _11519), _11838, _11772);
                                                    _16017 += _1854.sample_compare(_1854Smplr, _11865.xy, uint(rint(_11865.z)), _11772);
                                                    _16015++;
                                                    continue;
                                                }
                                            }
                                            float _11879 = _16006 * 0.111111111938953399658203125;
                                            float _16007;
                                            if (((_15997 + 2) == _328._m29[_15795]._m3) && _11674)
                                            {
                                                _16007 = mix(1.0, _11879, fast::clamp(_11790 / _328._m29[_15795]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16007 = _11879;
                                            }
                                            _16011 = mix(_16007, _16000, _11544);
                                        }
                                        else
                                        {
                                            float _16012;
                                            if (_11674)
                                            {
                                                _16012 = mix(1.0, _16000, _11544);
                                            }
                                            else
                                            {
                                                _16012 = _16000;
                                            }
                                            _16011 = _16012;
                                        }
                                        _16010 = _16011;
                                    }
                                    else
                                    {
                                        _16010 = _16000;
                                    }
                                    _16022 = _16010;
                                    _16013 = true;
                                    break;
                                }
                                else
                                {
                                    _16022 = _16026;
                                    _16013 = false;
                                    break;
                                }
                            }
                            if (_16013)
                            {
                                _16021 = _16022;
                                break;
                            }
                            _16021 = 1.0;
                            break;
                        } while(false);
                        float _11394 = _16042 * _16021;
                        if (_11394 <= 0.0)
                        {
                            _17415 = _16021;
                            _17270 = _15797;
                            _17269 = _15796;
                            continue;
                        }
                        float3 _11899 = (_328._m29[_15795]._m1.xyz * _328._m29[_15795]._m1.w) * _328._m13;
                        float3 _11912 = powr(fast::max(mix(float3(dot(_11899, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11899, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17415 = _16021;
                        _17270 = _15797 + ((_11912 * _15994) * _11394);
                        _17269 = _15796 + (((_11912 * _11394) * _15302.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11348 + _3454), _15727)), _15726.w));
                    }
                    _15804 = _15796;
                    _15799 = _15797;
                    _15798 = _9183;
                }
                else
                {
                    _15804 = float3(0.0);
                    _15799 = float3(0.0);
                    _15798 = float3(0.0);
                }
                float3 _15813;
                float3 _15814;
                float3 _15815;
                if (_8732 > 0.0)
                {
                    float3 _8770 = float3(_8732);
                    bool _11964;
                    if (_3469)
                    {
                        _11964 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11964 = _3469;
                    }
                    float3 _11967 = fast::normalize(_3449._m1);
                    float3 _15801;
                    _15801 = float3(0.0);
                    float3 _17271;
                    for (int _15800 = 0; _15800 < _328._m27; _15801 = _17271, _15800++)
                    {
                        float _11980 = dot(_328._m29[_15800]._m0.xyz, _11967);
                        float _15972;
                        if (_11964)
                        {
                            _15972 = fast::max(0.0, _11980);
                        }
                        else
                        {
                            _15972 = abs(_11980);
                        }
                        if (_15972 <= 0.0)
                        {
                            _17271 = _15801;
                            continue;
                        }
                        float _15974;
                        if (_328._m29[_15800]._m5 > 0.0)
                        {
                            _15974 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15800]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15974 = 1.0;
                        }
                        float _15987;
                        if (_15974 > 0.0)
                        {
                            float _15977;
                            do
                            {
                                int _12096 = _328._m29[_15800]._m3 - 1;
                                if (_12096 < 0)
                                {
                                    _15977 = 1.0;
                                    break;
                                }
                                float4 _12177 = _328._m29[_15800]._m7[_12096] * float4(_3449._m0 + (_11967 * _328._m29[_15800]._m2[_12096 / 4][spvSMod(_12096, 4)]), 1.0);
                                float _12180 = _12177.x * 0.5;
                                float _12181 = _12180 + 0.5;
                                float _12184 = _12177.y * 0.5;
                                float _12185 = 0.5 - _12184;
                                float _12187 = _12177.z;
                                float _12205 = fast::min(fast::min(_12181, _12185), fast::min(0.5 - _12180, _12184 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12205, 0.0) || _12205 < 0.0))
                                {
                                    _15977 = 1.0;
                                    break;
                                }
                                float4 _12132 = float4(_12181, _12185, float(_328._m29[_15800]._m4 + _12096), _12187);
                                float _12134 = _1854.sample_compare(_1854Smplr, _12132.xy, uint(rint(_12132.z)), _12187);
                                float _15976;
                                if (_328._m29[_15800]._m6 > 0.0)
                                {
                                    _15976 = mix(1.0, _12134, fast::clamp(_12205 / _328._m29[_15800]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15976 = _12134;
                                }
                                _15977 = _15976;
                                break;
                            } while(false);
                            _15987 = _15974 * _15977;
                        }
                        else
                        {
                            _15987 = _15974;
                        }
                        float3 _12227 = (_328._m29[_15800]._m1.xyz * _328._m29[_15800]._m1.w) * _328._m13;
                        _17271 = _15801 + ((powr(fast::max(mix(float3(dot(_12227, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12227, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15972) * _15987);
                    }
                    _15815 = mix(_15798, _3449._m9, _8770);
                    _15814 = mix(_15799, _3449._m10 + _15801, _8770);
                    _15813 = _15804 * (1.0 - _8732);
                }
                else
                {
                    _15815 = _15798;
                    _15814 = _15799;
                    _15813 = _15804;
                }
                float _15863;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15863 = 1.0;
                        break;
                    }
                    float4 _12267 = _328._m42 * float4(_3449._m0, 1.0);
                    float _12269 = _12267.w;
                    if (_12269 > 0.0)
                    {
                        float2 _12286 = float2(((_12267.x / _12269) * 0.5) + 0.5, 0.5 - ((_12267.y / _12269) * 0.5));
                        bool _12289 = all(_12286 >= float2(0.0));
                        bool _12295;
                        if (_12289)
                        {
                            _12295 = all(_12286 <= float2(1.0));
                        }
                        else
                        {
                            _12295 = _12289;
                        }
                        if (_12295)
                        {
                            float4 _12299 = _1487.sample(_1487Smplr, _12286, level(0.0));
                            if (abs(_12299.y - _12269) < ((0.02999999932944774627685546875 * _12269) + 0.0500000007450580596923828125))
                            {
                                _15863 = _12299.x;
                                break;
                            }
                        }
                    }
                    float _15862;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15862 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15862 = gl_FragCoord.z;
                    }
                    float _12345 = (_328._m9.x * _328._m9.y) / ((_15862 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12354 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12354.y - _12345) < ((0.02999999932944774627685546875 * _12345) + 0.0500000007450580596923828125))
                    {
                        _15863 = _12354.x;
                        break;
                    }
                    _15863 = 1.0;
                    break;
                } while(false);
                float4 _3741 = out.m_3443;
                float3 _12391 = powr(fast::max((powr(fast::max(_3741.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15815 * (1.0 - (in.m_3382 * _328._m16))) * _15863) + _15814, float3(_1002._m19))) + (_15813 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3443.x = _12391.x;
                out.m_3443.y = _12391.y;
                out.m_3443.z = _12391.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3767 = out.m_3443;
                float3 _3769 = _3767.xyz + (_15598.xyz * _1002._m20);
                out.m_3443.x = _3769.x;
                out.m_3443.y = _3769.y;
                out.m_3443.z = _3769.z;
            }
            float4 _3777 = out.m_3443;
            float4 _15970;
            do
            {
                float _12524 = _328._m6.w * _328._m34;
                float3 _12598 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12599 = -_12598;
                float _12551 = _12599.z;
                float _12555 = fast::min(_12551, _3449._m0.z);
                float _12559 = fast::max(_12551, _3449._m0.z);
                float _12562 = _12559 - _12555;
                float _15947;
                if (_12562 > 1.0)
                {
                    _15947 = ((fast::min(_12559, _328._m35) - fast::min(_12555, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12555, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12559, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12562;
                }
                else
                {
                    _15947 = exp((-fast::max((0.5 * (_12555 + _12559)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12538 = _12524 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_15947, 1.0, _328._m36));
                float _15952;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15952 = 0.0;
                        break;
                    }
                    float _15948;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15948 = 0.0;
                            break;
                        }
                        _15948 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12599, _3449._m0));
                        break;
                    } while(false);
                    float _15951;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15951 = 0.0;
                            break;
                        }
                        float _15950;
                        _15950 = 0.0;
                        for (int _15949 = 0; _15949 < 16; )
                        {
                            float2 _12766 = mix(_12599.xy, _3449._m0.xy, float2((float(_15949) + 0.5) * 0.0625));
                            float2 _12777 = fast::min(_12766 - _328._m8.xy, _328._m8.zw - _12766);
                            _15950 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12777.x, _12777.y)));
                            _15949++;
                            continue;
                        }
                        _15951 = 1.0 - exp(-(((_15950 * 0.375) * distance(_12599.xy, _3449._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15952 = _328._m6.w * fast::max(_15948, _15951);
                    break;
                } while(false);
                float _15959;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15959 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3459);
                }
                else
                {
                    _15959 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12433 = mix(_3777.xyz, _328._m6.xyz, float3(_12538));
                    float4 _15549;
                    _15549.x = _12433.x;
                    _15549.y = _12433.y;
                    _15549.z = _12433.z;
                    float3 _12817 = fast::normalize(_3449._m0 + _12598);
                    float4 _12851 = _901.sample(_901Smplr, float3(-_12817.x, _12817.yz));
                    float _12874 = fast::max(dot(_12817, _328._m31.xyz), 0.0);
                    float _12878 = 1.0 - abs(_12817.z);
                    float _15965;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15965 = 0.0;
                            break;
                        }
                        float3 _12933 = fast::normalize(_12817);
                        float _12935 = _12933.z;
                        float _15964;
                        if (_12935 > 0.0)
                        {
                            _15964 = fast::clamp((fast::max(_328._m35 - _12551, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12551, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12935 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15964 = 1.0;
                        }
                        _15965 = (_12524 * (1.0 - smoothstep(0.0, _328._m7.z, _12935))) * mix(_15964, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15970 = float4(mix(_15549.xyz, mix((_12851.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12874 * _12874) * _12874) * _12874) * _12878) * _12878) + (0.5 * powr(_12874, 64.0)))), _328._m6.xyz, float3(fast::max(_15965, _328._m6.w * _328._m30.w))), float3(_15952)), _3777.w * _15959);
                    break;
                }
                float4 _15971;
                if (_1002._m26 < 0.0)
                {
                    if (_15959 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12474 = mix(_3777.xyz, _328._m6.xyz, float3(_12538));
                    float4 _15571 = _3777;
                    _15571.x = _12474.x;
                    _15571.y = _12474.y;
                    _15571.z = _12474.z;
                    float3 _13018 = fast::normalize(_3449._m0 + _12598);
                    float4 _13052 = _901.sample(_901Smplr, float3(-_13018.x, _13018.yz));
                    float _13075 = fast::max(dot(_13018, _328._m31.xyz), 0.0);
                    float _13079 = 1.0 - abs(_13018.z);
                    float _15961;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15961 = 0.0;
                            break;
                        }
                        float3 _13134 = fast::normalize(_13018);
                        float _13136 = _13134.z;
                        float _15960;
                        if (_13136 > 0.0)
                        {
                            _15960 = fast::clamp((fast::max(_328._m35 - _12551, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12551, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13136 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15960 = 1.0;
                        }
                        _15961 = (_12524 * (1.0 - smoothstep(0.0, _328._m7.z, _13136))) * mix(_15960, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12487 = mix(_15571.xyz, mix((_13052.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13075 * _13075) * _13075) * _13075) * _13079) * _13079) + (0.5 * powr(_13075, 64.0)))), _328._m6.xyz, float3(fast::max(_15961, _328._m6.w * _328._m30.w))), float3(_15952));
                    float4 _15584 = _15571;
                    _15584.x = _12487.x;
                    _15584.y = _12487.y;
                    _15584.z = _12487.z;
                    _15971 = _15584;
                }
                else
                {
                    _15971 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3777, float4(((1.0 - _12538) * (1.0 - _15952)) * _15959));
                }
                _15970 = _15971;
                break;
            } while(false);
            out.m_3443 = _15970;
        }
        if (_328._m26 == 1)
        {
            float3 _16755;
            do
            {
                int3 _13263 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13290 = (((((_13263.z * int(_328._m5._m3.y)) + _13263.y) * int(_328._m5._m3.x)) + _13263.x) * 2) + 1;
                if (_1330._m0[_13290] < 3)
                {
                    _16755 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13290] < 6)
                    {
                        _16755 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13290] < 9)
                        {
                            _16755 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16755 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3443.x = _16755.x;
            out.m_3443.y = _16755.y;
            out.m_3443.z = _16755.z;
        }
        break;
    } while(false);
    return out;
}


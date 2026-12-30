// Soft additive sunbeam. Use on a cone: edges fade out, so it reads as volume.
Shader "Underwater/Light Shaft"
{
    Properties
    {
        _Color ("Color", Color) = (0.6, 1, 0.95, 1)
        _Intensity ("Intensity", Range(0, 1)) = 0.4
        _FlickerSpeed ("Flicker Speed", Float) = 0.35
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "IgnoreProjector"="True" }
        Blend One One
        ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            fixed4 _Color;
            float _Intensity, _FlickerSpeed;

            struct v2f
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 worldPos : TEXCOORD1;
                float3 normal : TEXCOORD2;
                float phase : TEXCOORD3;
            };

            v2f vert (appdata_base v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.texcoord.xy;
                o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
                o.normal = UnityObjectToWorldNormal(v.normal);
                o.phase = unity_ObjectToWorld._m03 * 1.3 + unity_ObjectToWorld._m23 * 0.7;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float3 toCamera = _WorldSpaceCameraPos - i.worldPos;
                float distanceMeters = length(toCamera);
                float edge = pow(saturate(dot(normalize(i.normal), toCamera / distanceMeters)), 2.5);
                float vertical = i.uv.y * i.uv.y;
                float flicker = 0.65 + 0.35 * sin(_Time.y * _FlickerSpeed + i.phase);
                float fades = saturate((distanceMeters - 6) / 14) * exp(-distanceMeters * 0.01);
                return _Color * _Intensity * edge * vertical * flicker * fades;
            }
            ENDCG
        }
    }
}

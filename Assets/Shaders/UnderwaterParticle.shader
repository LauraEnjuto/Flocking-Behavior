// Procedural round particle: soft mote (_Bubble = 0) or rimmed bubble (_Bubble = 1).
Shader "Underwater/Particle"
{
    Properties
    {
        _Color ("Color", Color) = (0.85, 1, 1, 1)
        _Bubble ("Bubble Amount", Range(0, 1)) = 0
    }
    SubShader
    {
        Tags { "Queue"="Transparent+10" "RenderType"="Transparent" "IgnoreProjector"="True" }
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off
        Cull Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "UnityCG.cginc"

            fixed4 _Color;
            float _Bubble;

            struct appdata
            {
                float4 vertex : POSITION;
                fixed4 color : COLOR;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float4 pos : SV_POSITION;
                fixed4 color : COLOR;
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.color = v.color * _Color;
                o.uv = v.uv * 2 - 1;
                UNITY_TRANSFER_FOG(o, o.pos);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float radius = length(i.uv);
                float mote = pow(saturate(1 - radius), 2);
                float inside = 1 - smoothstep(0.9, 1, radius);
                float rim = smoothstep(0.55, 0.92, radius);
                float glint = 1 - smoothstep(0.1, 0.24, length(i.uv - float2(-0.35, 0.4)));
                float bubble = inside * saturate(0.12 + rim * 0.75 + glint);

                fixed4 color = i.color;
                color.a *= lerp(mote, bubble, _Bubble);
                UNITY_APPLY_FOG(i.fogCoord, color);
                return color;
            }
            ENDCG
        }
    }
}

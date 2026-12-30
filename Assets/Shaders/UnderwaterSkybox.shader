// Vertical water gradient: bright near the surface, deep blue below.
Shader "Underwater/Skybox"
{
    Properties
    {
        _SurfaceColor ("Surface Color", Color) = (0.55, 0.93, 0.92, 1)
        _MidColor ("Mid Color (match the fog)", Color) = (0.1, 0.5, 0.64, 1)
        _DeepColor ("Deep Color", Color) = (0.02, 0.13, 0.3, 1)
        _SurfaceFalloff ("Surface Falloff", Range(0.2, 4)) = 1.15
    }
    SubShader
    {
        Tags { "Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox" }
        Cull Off ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            fixed4 _SurfaceColor, _MidColor, _DeepColor;
            float _SurfaceFalloff;

            struct v2f
            {
                float4 pos : SV_POSITION;
                float3 dir : TEXCOORD0;
            };

            v2f vert (appdata_base v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.dir = v.vertex.xyz;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float height = normalize(i.dir).y;
                float up = pow(saturate(height), _SurfaceFalloff);
                float down = smoothstep(0, 0.7, -height);
                return lerp(lerp(_MidColor, _SurfaceColor, up), _DeepColor, down);
            }
            ENDCG
        }
    }
}

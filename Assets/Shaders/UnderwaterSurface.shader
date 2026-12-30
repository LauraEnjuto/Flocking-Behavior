// Lit vertex-color shader for the seabed, with animated caustics.
// Vertex alpha is the sway weight (0 = rooted, 1 = moves the most).
Shader "Underwater/Surface"
{
    Properties
    {
        _Color ("Tint", Color) = (1, 1, 1, 1)
        [HDR] _CausticsColor ("Caustics Color", Color) = (0.5, 0.9, 0.85, 1)
        _CausticsScale ("Caustics Scale", Float) = 0.22
        _CausticsSpeed ("Caustics Speed", Float) = 0.7
        _SwayMeters ("Sway Distance (m)", Float) = 0
        _SwaySpeed ("Sway Speed", Float) = 0.9
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        Cull Off

        CGPROGRAM
        #pragma surface surf Lambert vertex:vert addshadow
        #pragma multi_compile_instancing
        #pragma target 3.0

        fixed4 _Color;
        half4 _CausticsColor;
        float _CausticsScale, _CausticsSpeed, _SwayMeters, _SwaySpeed;

        struct Input
        {
            float3 worldPos;
            float3 worldNormal;
            float4 color : COLOR;
        };

        void vert (inout appdata_full v)
        {
            float3 world = mul(unity_ObjectToWorld, v.vertex).xyz;
            float phase = _Time.y * _SwaySpeed + world.x * 0.25 + world.z * 0.2 + world.y * 0.25;
            world.xz += float2(sin(phase), cos(phase * 0.8)) * _SwayMeters * v.color.a * v.color.a;
            v.vertex.xyz = mul(unity_WorldToObject, float4(world, 1)).xyz;
        }

        float2 Hash (float2 p)
        {
            p = float2(dot(p, float2(127.1, 311.7)), dot(p, float2(269.5, 183.3)));
            return frac(sin(p) * 43758.5453);
        }

        // Bright lines along the borders of moving Voronoi cells.
        float Caustics (float2 uv)
        {
            float2 cell = floor(uv);
            float2 local = frac(uv);
            float nearest = 8, second = 8;
            for (int y = -1; y <= 1; y++)
            for (int x = -1; x <= 1; x++)
            {
                float2 offset = float2(x, y);
                float2 jitter = 0.5 + 0.45 * sin(_Time.y * _CausticsSpeed + 6.2831 * Hash(cell + offset));
                float d = length(offset + jitter - local);
                if (d < nearest) { second = nearest; nearest = d; }
                else second = min(second, d);
            }
            return pow(1 - saturate((second - nearest) * 1.6), 4);
        }

        void surf (Input IN, inout SurfaceOutput o)
        {
            o.Albedo = IN.color.rgb * _Color.rgb;
            float2 uv = IN.worldPos.xz * _CausticsScale;
            uv += sin(uv.yx * 1.7 + _Time.y * 0.3) * 0.25;
            float facingUp = saturate(IN.worldNormal.y);
            o.Emission = o.Albedo * _CausticsColor.rgb * Caustics(uv) * facingUp;
        }
        ENDCG
    }
    FallBack "Diffuse"
}

/* INPUT SAMPLER */
sampler2D background_texture : register(s1)  = sampler_state{ AddressU = Wrap; AddressV = Wrap; MipFilter = Point; MinFilter = Linear; MagFilter = Linear; };

/* PIXEL SHADER IO STRUCTURES */
struct PS_INPUT { float4 p : POSITION; float2 v_texcoord0 : TEXCOORD0; };
struct PS_OUTPUT { float4 c : COLOR0; };

/* GLOBALS */
float Separation;

PS_OUTPUT ps_main(PS_INPUT input)
{
	PS_OUTPUT output;

		  // WARP BUBBLE
        float2 dir = input.v_texcoord0 - float2( .5, .5 );
        float d = .7 * length( dir );
        normalize( dir );
        float2 value = d * dir * Separation;

		  // COLOR SHIFT
				float r = tex2D( background_texture, input.v_texcoord0 + value ).x;
				float g = tex2D( background_texture, input.v_texcoord0 - value ).y;
				float b = tex2D( background_texture, input.v_texcoord0 ).z;

				float4 c = float4(r,  g * 0.99, b, 1.0 );

				output.c = c;
				return output;
}

technique tech_main
{
    pass P0
    {
        VertexShader = NULL;
        PixelShader  = compile ps_2_a ps_main();
    }
}

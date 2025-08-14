#version 120

varying vec2 v_texcoord0;
varying vec2 v_texcoord1;
uniform sampler2D background_texture;
uniform vec2 texture_size;

/* GLOBALS */
uniform float Separation;

void main()
{

    // WARP BUBBLE
        vec2 dir = v_texcoord1 - vec2( .5, .5 );
        float d = .7 * length( dir );
        normalize( dir );
        vec2 value = d * dir * Separation;

    // COLOR SHIFT
      float r = texture2D( background_texture, v_texcoord1 + value).x;
      float g = texture2D( background_texture, v_texcoord1 - value).y;
      float b = texture2D( background_texture, v_texcoord1 ).z;

    vec4 c = vec4(r,  g * 0.99, b, 1.0 );

    gl_FragColor.rgba = c;

}

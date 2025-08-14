#version 120

varying vec2 v_texcoord0;
varying vec2 v_texcoord1;

void main()
{
    gl_Position = gl_Vertex;
    gl_FrontColor = gl_Color;
    v_texcoord0 = vec2(gl_MultiTexCoord0);
    v_texcoord1 = vec2(gl_MultiTexCoord1);
}
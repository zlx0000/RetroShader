#version 430

varying vec4 color;
varying vec2 coord0;

#define RND_PRECISION 64.0

float rnd(float n)
{
    return trunc(n * RND_PRECISION) / RND_PRECISION;
}

vec2 rndv2(vec2 v)
{
    return vec2(rnd(v.x), rnd(v.y));
}

vec3 rndv3(vec3 v)
{
    return vec3(rnd(v.x), rnd(v.y), rnd(v.z));
}

vec4 rndv4(vec4 v)
{
    return vec4(rnd(v.x), rnd(v.y), rnd(v.z), rnd(v.w));
}

void main()
{
    gl_Position = rndv4(ftransform());

    color = rndv4(gl_Color);
    coord0 = rndv2((gl_MultiTexCoord0).xy);
}

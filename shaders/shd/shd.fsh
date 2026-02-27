varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec2 uv = v_vTexcoord;
    vec4 color = texture2D(gm_BaseTexture, uv);

    float gray = dot(color.rgb, vec3(0.299, 0.587, 0.114));

    gray = pow(gray, 0.75);


    float x = mod(gl_FragCoord.x, 2.0);
    float y = mod(gl_FragCoord.y, 2.0);

    float threshold = 0.0;

    if (x == 0.0 && y == 0.0) threshold = 0.0;
    if (x == 1.0 && y == 0.0) threshold = 0.5;
    if (x == 0.0 && y == 1.0) threshold = 0.75;
    if (x == 1.0 && y == 1.0) threshold = 0.25;

    gray += (threshold - 0.5) * 0.15;


    vec3 c0 = vec3(15.0/255.0, 56.0/255.0, 15.0/255.0);
    vec3 c1 = vec3(48.0/255.0, 98.0/255.0, 48.0/255.0);
    vec3 c2 = vec3(139.0/255.0, 172.0/255.0, 15.0/255.0);
    vec3 c3 = vec3(155.0/255.0, 188.0/255.0, 15.0/255.0);

    vec3 final_color;

    if (gray < 0.25)
        final_color = c0;
    else if (gray < 0.5)
        final_color = c1;
    else if (gray < 0.75)
        final_color = c2;
    else
        final_color = c3;

    float scan = mod(gl_FragCoord.y, 4.0);

    if (scan < 2.0)
    {
        final_color *= 0.82;  
    }

    gl_FragColor = vec4(final_color, 1.0);
}

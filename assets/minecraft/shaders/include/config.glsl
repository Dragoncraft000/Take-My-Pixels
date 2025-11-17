
// The default resolution of the resource pack you are using
// Minecrafts Default Assets use a resolution of 16

const float baseResolution = 16.;

// The Resolution to use in pixels
// Use 16 for a normal look
// Decimal Values will look broken
// I recommend to use powers of 2 (16,8,4,2,1) but any value is possible
const float resolution = 8;

// Toggles whether entity textures are rescaled too
// Can look weird on some parts like eyes
const bool modifyEntities = true;




// Utility Methods
// You don't need to change these
float getModifierFromResolution() {
    return resolution / baseResolution;
}

vec4 simpleRescaledTexture(sampler2D s,vec2 texCoord) {
    float m = getModifierFromResolution();

    return texture(s, floor(texCoord * textureSize(s,0) * m) / textureSize(s,0) / m);
}

vec4 simpleRescaledEntityTexture(sampler2D s,vec2 texCoord) {

    if (!modifyEntities) {
        return texture(s, texCoord);
    }
    float m = getModifierFromResolution();

    return texture(s, floor(texCoord * textureSize(s,0) * m) / textureSize(s,0) / m);


}
shader_type spatial;
render_mode unshaded;

const float STEP_SIZE = 0.01;
varying vec3 camera;
varying vec3 position;
varying vec2 vuv;

void vertex() {
	camera = (inverse(MODELVIEW_MATRIX) * vec4(0, 0, 0, 1)).xyz;
	position = VERTEX;
}

float calculate_density(vec3 origin, vec3 direction, float start) {
	float density = 0.0;
	float distance_traveled = start;
	
	while (true) {
		vec3 point = origin + direction * distance_traveled;
		if (clamp(point, vec3(-1), vec3(1)) != point) {
			// if the ray has left the confines of our mesh
			// we can stop calculation
			break;
		}
		
		density += 0.0001;
		distance_traveled += STEP_SIZE;
	}
	
	return density;
}

void fragment() {
	vec3 ray_origin = camera;
	vec3 ray_direction = normalize(position - ray_origin);
	float density = calculate_density(ray_origin, ray_direction, length(camera - position));
	ALBEDO = vec3(1);//vec3(UV, 0.);
	ALPHA = density;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}

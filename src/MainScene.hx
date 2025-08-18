package;

import ceramic.TouchInfo;
import ceramic.Color;
import ceramic.Quad;
import ceramic.Scene;

using ceramic.VisualTransition;

class MainScene extends Scene {
	var quad:Quad;

	var quadStartX:Float = 0.0;
	var quadStartY:Float = 0.0;
	var pointerStartX:Float = 0.0;
	var pointerStartY:Float = 0.0;

	override function preload() {
		assets.add(Images.HAXE_LOGO);
	}

	override function create() {
		log.debug("hello from MainScene");

		quad = new Quad();

		quad.texture = assets.texture(Images.HAXE_LOGO);

		quad.anchor(0.5, 0.5);
		quad.color = Color.fromRGBFloat(1, 1, 1);
		quad.pos(screen.width * 0.5, screen.height * 0.5);
		add(quad);

		// Bind pointer down event
		quad.onPointerDown(this, handleLogoClick);
	}

	function handleLogoClick(info:TouchInfo) {
		// Use transition API to move the logo
		// at a random position/scale/rotation
		quad.transition(QUAD_EASE_IN_OUT, 0.4, quad -> {
			quad.x = width * (0.1 + Math.random() * 0.8);
			quad.y = height * (0.1 + Math.random() * 0.8);
			quad.scaleX = 0.5 * (0.25 + 0.75 * Math.random());
			quad.scaleY = quad.scaleX;
			quad.rotation = 360 * Math.random();
			quad.color = Color.fromRGBFloat(0.5 + 0.5 * Math.random(), 0.5 + 0.5 * Math.random(), 0.5 + 0.5 * Math.random());
		});
	}
}

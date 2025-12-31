package com.gamepedia.gamepedia

import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: io.flutter.embedding.engine.FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        window.setFormat(android.graphics.PixelFormat.RGBA_8888)
    }
}

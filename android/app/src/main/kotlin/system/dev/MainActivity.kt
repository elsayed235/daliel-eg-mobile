package ta.daleel.masr.eg

import android.os.Bundle
import androidx.core.view.WindowCompat
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Edge-to-edge: Flutter draws behind the status / navigation bars so
        // they take the app's background instead of a solid black bar.
        WindowCompat.setDecorFitsSystemWindows(window, false)
    }
}

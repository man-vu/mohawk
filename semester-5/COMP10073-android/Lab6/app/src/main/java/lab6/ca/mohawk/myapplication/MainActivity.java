package lab6.ca.mohawk.myapplication;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video Demonstration: https://www.youtube.com/watch?v=4twl0o75yaY

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;

import android.Manifest;
import android.os.Bundle;

public class MainActivity extends AppCompatActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
// Ask for permission (SDK >= 23)
        ActivityCompat.requestPermissions(this,
                new String[]{Manifest.permission.RECEIVE_SMS}, 1);
        finish();
    }
}
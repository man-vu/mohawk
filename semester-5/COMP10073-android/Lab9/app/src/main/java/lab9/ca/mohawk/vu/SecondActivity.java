package lab9.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.os.Bundle;
import android.widget.TextView;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video demonstration: https://www.youtube.com/watch?v=PDdeVlsUMzQ

public class SecondActivity extends AppCompatActivity {
    @Override
    protected void onStart() {
        super.onStart();
        TextView displayTextView = findViewById(R.id.displayedtextView);
        String passcode = getIntent().getStringExtra("passcode");
        displayTextView.setText(passcode);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main2);
    }
}
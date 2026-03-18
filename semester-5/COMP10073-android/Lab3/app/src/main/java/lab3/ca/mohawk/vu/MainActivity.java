/**
 * I, Man Vu, 000801665 certify that this material is my original work.
 * No other person's work has been used without due
 * acknowledgement.
 *
 * Video demonstration: https://www.youtube.com/watch?v=bfu440RmyNU
 */

package lab3.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.widget.Button;
import android.widget.TextView;

public class MainActivity extends AppCompatActivity {
    private TextView counterTextView;
    private SharedPreferences sharedPreferences;
    private Button subtractButton;
    private Button plusButton;

    @Override
    protected void onResume() {
        super.onResume();

        sharedPreferences = this.getSharedPreferences("Week4", Context.MODE_PRIVATE);
        int finalCounter = sharedPreferences.getInt("final_counter", 0);

        counterTextView.setText(String.valueOf(finalCounter));
    }

    @Override
    protected void onStop() {
        super.onStop();

        String finalCounter = counterTextView.getText().toString();

        if (finalCounter != null) {
            int counter = Integer.parseInt(finalCounter);

            SharedPreferences.Editor editor = sharedPreferences.edit();
            editor.putInt("final_counter", counter);
            editor.apply();
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        counterTextView = findViewById(R.id.counterTextView);
        subtractButton = findViewById(R.id.subtractButton);
        plusButton = findViewById(R.id.plusButton);

        Drawable customButton = ContextCompat.getDrawable(getApplicationContext(),R.drawable.custom_button);

        subtractButton.setBackground(customButton);
        plusButton.setBackground(customButton);

        subtractButton.setBackgroundResource(R.drawable.custom_button);
        plusButton.setBackgroundResource(R.drawable.custom_button);

        subtractButton.setOnClickListener(v -> {
            String counter = counterTextView.getText().toString();
            int iCounter = Integer.parseInt(counter);
            iCounter -= 1;
            counterTextView.setText(String.valueOf(iCounter));
        });

        plusButton.setOnClickListener(v -> {
            String counter = counterTextView.getText().toString();
            int iCounter = Integer.parseInt(counter);
            iCounter += 1;
            counterTextView.setText(String.valueOf(iCounter));
        });
    }


}
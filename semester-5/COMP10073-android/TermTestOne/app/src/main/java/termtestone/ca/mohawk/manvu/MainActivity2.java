package termtestone.ca.mohawk.manvu;

//I, Man Vu, 000801665 certify that this material is my original
//        work. No other person's work has been used without due
//        acknowledgement. (Replace with your own name and student number)

import androidx.appcompat.app.AppCompatActivity;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.widget.Button;
import android.widget.TextView;

public class MainActivity2 extends AppCompatActivity {
    private Button operatorButton;
    private TextView outputTextView;
    private SharedPreferences sharedPreferences;

    @Override
    protected void onStop() {
        super.onStop();

        String finalCounter = outputTextView.getText().toString();

        if (finalCounter != null) {
            int counter = Integer.parseInt(finalCounter);

            // This check prevents the application from crashing if sharedPreferences has not been
            // initialize upon stopping
            if (sharedPreferences == null) {
                sharedPreferences = this.getSharedPreferences("Week4", Context.MODE_PRIVATE);
            }

            SharedPreferences.Editor editor = sharedPreferences.edit();
            editor.putInt("final_counter", counter);
            editor.apply();
        }
    }

    @Override
    protected void onStart() {
        super.onStart();

        Intent myIntent = getIntent();
        String selectedOption = myIntent.getStringExtra("selectedOption");
        operatorButton.setText(selectedOption.toLowerCase());


        boolean resetClicked = myIntent.getBooleanExtra("resetClicked", false);

        if (resetClicked) {
            outputTextView.setText("0");
        } else {
            sharedPreferences = this.getSharedPreferences("Week4", Context.MODE_PRIVATE);
            int finalCounter = sharedPreferences.getInt("final_counter", 0);

            outputTextView.setText(String.valueOf(finalCounter));
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main2);

        operatorButton = findViewById(R.id.operatorButton);
        outputTextView = findViewById(R.id.output);

        operatorButton.setOnClickListener(v -> {
            String counter = outputTextView.getText().toString();
            int finalCounter = Integer.parseInt(counter);

            String operator = operatorButton.getText().toString();

            if (operator.compareToIgnoreCase("add 1") == 0) {
                finalCounter++;
            } else if (operator.compareToIgnoreCase("add 2") == 0) {
                finalCounter += 2;
            } else if (operator.compareToIgnoreCase("sub 1") == 0) {
                finalCounter--;
            } else if (operator.compareToIgnoreCase("sub 2") == 0) {
                finalCounter -= 2;
            }

            outputTextView.setText(String.valueOf(finalCounter));
        });
    }
}
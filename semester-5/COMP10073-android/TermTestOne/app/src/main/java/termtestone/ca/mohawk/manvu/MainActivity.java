package termtestone.ca.mohawk.manvu;

//I, Man Vu, 000801665 certify that this material is my original
//        work. No other person's work has been used without due
//        acknowledgement. (Replace with your own name and student number)

import androidx.appcompat.app.AppCompatActivity;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Spinner;
import android.widget.Switch;

public class MainActivity extends AppCompatActivity {
    private Spinner spinner;
    private Switch resetSwitch;
    private boolean resetClicked = false;

    public void onStartPressed(View view) {
        String selectedItem = spinner.getSelectedItem().toString();

        Intent intent = new Intent(this, MainActivity2.class);
        intent.putExtra("selectedOption", selectedItem);
        intent.putExtra("resetClicked", resetClicked);

        startActivity(intent);
    }

    public void onSwitch(View v) {
        // When set to true it
        // should reset the counter in the second activity to zero.
        Switch sv = (Switch) v;
        if (sv.isChecked()) {
            resetClicked = true;
        } else {
            resetClicked = false;
        }
    }

    @Override
    protected void onResume() {
        super.onResume();


    }

    @Override
    protected void onStart() {
        super.onStart();
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        spinner = findViewById(R.id.spinner);
        resetSwitch = findViewById(R.id.switch1);

        // The Reset switch should always be in the false (or off position) when the
        // MainActivity starts
        resetSwitch.setChecked(false);
    }
}
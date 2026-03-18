package lab2.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.Spinner;
import android.widget.TextView;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video demonstration: https://www.youtube.com/watch?v=t5lkYRvMieU

public class MainActivity2 extends AppCompatActivity {
    private Spinner spinner;

    @Override
    protected void onStart() {
        super.onStart();

        Intent myIntent = getIntent();
        String name = myIntent.getStringExtra("name");
        String from = myIntent.getStringExtra("from");

        TextView nameTextView = findViewById(R.id.nameTextView1);
        TextView fromTextView = findViewById(R.id.fromTextView1);

        nameTextView.setText(name);
        fromTextView.setText(from);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main2);

        spinner = findViewById(R.id.spinner2);
        spinner.setSelection(1, false);

        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
                OpenActivity(position);
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent) {
                return;
            }
        });
    }

    public void OpenActivity(int activityId) {
        Intent intent;
        switch (activityId) {
            case 0: {
                intent = new Intent(this, MainActivity.class);
                break;
            }
            case 1: {
                intent = new Intent(this, MainActivity2.class);
                break;
            }
            case 2: {
                intent = new Intent(this, MainActivity3.class);
                break;
            }
            default:
                return;
        }

        startActivity(intent);
    }

}
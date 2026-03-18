package lab2.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.Spinner;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video demonstration: https://www.youtube.com/watch?v=t5lkYRvMieU

public class MainActivity extends AppCompatActivity {
    private Spinner spinner;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        spinner = findViewById(R.id.spinner);
        spinner.setSelection(0, false);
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
                EditText editText = findViewById(R.id.editTextTextPersonName);
                String name = editText.getText().toString();
                intent.putExtra("name", name);
                intent.putExtra("from", "From Activity One");
                break;
            }
            case 2: {
                intent = new Intent(this, MainActivity3.class);
                EditText editText = findViewById(R.id.editTextTextPersonName);
                String name = editText.getText().toString();
                intent.putExtra("name", name);
                intent.putExtra("from", "From Activity One");
                break;
            }
            default:
                return;
        }

        startActivity(intent);
    }

}
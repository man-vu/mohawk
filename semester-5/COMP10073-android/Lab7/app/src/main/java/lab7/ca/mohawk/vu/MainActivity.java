package lab7.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.content.ContentValues;
import android.content.Intent;
import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video demonstration: https://www.youtube.com/watch?v=_AJt7iKMIHw

public class MainActivity extends AppCompatActivity {
    SQLiteHelper database = new SQLiteHelper(this);

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        SQLiteDatabase databaseHelper = database.getWritableDatabase();

        Button addProductButton = findViewById(R.id.addProductButton);
        Button seeListButton = findViewById(R.id.seeListButton);

        addProductButton.setOnClickListener(event -> {
            EditText editTextProductName = findViewById(R.id.editTextProductName);
            EditText editTextSerialNumber = findViewById(R.id.editTextSerialNumber);

            String productName = editTextProductName.getText().toString();
            String serialNumber = editTextSerialNumber.getText().toString();

            if (productName.isEmpty()) {
                return;
            }

            ContentValues values = new ContentValues();

            values.put("ProductName", productName);
            values.put("SerialNumber", serialNumber);

            long newrowID = databaseHelper.insert("product",null, values);

            editTextProductName.setText("");
            editTextSerialNumber.setText("");
        });

        seeListButton.setOnClickListener(event -> {
            Intent intent = new Intent(this, ListActivity.class);
            startActivity(intent);
        });
    }
}
package lab7.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.ArrayAdapter;
import android.widget.ListView;
import android.widget.SimpleCursorAdapter;
import android.widget.Toast;

import java.util.ArrayList;

public class ListActivity extends AppCompatActivity {
    // Create a global instance of our SQL Helper class
    SQLiteHelper mydbhelp = new SQLiteHelper(this);

    /**
     * onCreate - get an instance of our database, use a cursor to display the values
     * @param savedInstanceState (default)
     */
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_list);

        ListView listView = (ListView)findViewById(R.id.listView);
        
        listView.setOnItemClickListener((parent, view, position, id) -> {
            String entry =  (String)parent.getAdapter().getItem(position);

            Toast toast = Toast.makeText(this, entry, Toast.LENGTH_SHORT);
            toast.setGravity(Gravity.CENTER, 0, 0);
            toast.setDuration(Toast.LENGTH_LONG);
            toast.show();
        });


        SQLiteDatabase db = mydbhelp.getReadableDatabase();

        Cursor cursor = db.query("product", null, null,
                null, null, null, null);

        SimpleCursorAdapter adapter = new SimpleCursorAdapter(this,
                android.R.layout.simple_list_item_2,
                cursor,
                new String[] { "ProductName", "SerialNumber" },
                new int[] { android.R.id.text1, android.R.id.text2 });

        listView.setAdapter(adapter);
    }
}
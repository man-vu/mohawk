package finalexam.ca.mohawk.vu;

import android.app.Activity;
import android.content.ContentValues;
import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;

import androidx.fragment.app.Fragment;

import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.

public class DataEntryFragment extends Fragment {
    public final static String TAG = "==DataEntryFragment==";

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        // Inflate the layout for this fragment
        View view = inflater.inflate(R.layout.fragment_data_entry, container, false);

        Log.d(TAG, "onCreateView");

        EditText editGrade = view.findViewById(R.id.editGrade);
        EditText editName = view.findViewById(R.id.editName);
        Button btnAddGrade = view.findViewById(R.id.btnAddGrade);

        // Set up database SQLite
        Activity activity = getActivity();
        MyDBHelper database = new MyDBHelper(activity);
        SQLiteDatabase databaseHelper = database.getWritableDatabase();

        btnAddGrade.setOnClickListener(event -> {
           String grade = editGrade.getText().toString();
           String name = editName.getText().toString();

           Log.d(TAG, "name==" + name + " | grade==" + grade);

           if (grade.equals("") || name.equals("")) {
               Toast toast = Toast.makeText(activity, "Name and Grade must be filled in", Toast.LENGTH_SHORT);
               toast.setGravity(Gravity.CENTER, 0, 200);
               toast.setDuration(Toast.LENGTH_LONG);
               toast.show();
               return;
           }

           int gradeNum = Integer.parseInt(grade);

           if (gradeNum < 0 || gradeNum > 100) {
               Toast toast = Toast.makeText(activity, "Grade must be between 0-100", Toast.LENGTH_SHORT);
               toast.setGravity(Gravity.CENTER, 0, 200);
               toast.setDuration(Toast.LENGTH_LONG);
               toast.show();
               return;
           }

            ContentValues values = new ContentValues();

            values.put("grade", gradeNum);
            values.put("name", name);

            long newrowID = databaseHelper.insert("grades", null, values);

            String result;
            if (newrowID > 0) {
                result = "Successfully inserted";

                // Clear inputs
                editGrade.setText("");
                editName.setText("");
            } else {
                result = "";
            }

            Toast toast = Toast.makeText(activity, result, Toast.LENGTH_SHORT);
            toast.setGravity(Gravity.CENTER, 0, 200);
            toast.setDuration(Toast.LENGTH_LONG);
            toast.show();
        });


        // Inflate the layout for this fragment
        return view;
    }
}
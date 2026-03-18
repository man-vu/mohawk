package finalexam.ca.mohawk.vu;

import android.app.Activity;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteCursor;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.drawable.Drawable;
import android.os.Bundle;

import androidx.fragment.app.Fragment;

import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ListView;
import android.widget.SimpleCursorAdapter;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;
//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.


public class DataDisplayFragment extends Fragment {
    public final static String TAG = "==DataDisplayFragment==";
    MyDBHelper myDBHelper;

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        Log.d(TAG, "onCreateView");
        // Inflate the layout for this fragment
        View view = inflater.inflate(R.layout.fragment_data_display, container, false);

        Spinner queryTypeSpinner = view.findViewById(R.id.spinner);

        // Set up database SQLite
        Activity activity = getActivity();
        myDBHelper = new MyDBHelper(activity);


        ListView listView = view.findViewById(R.id.listView);

        SQLiteDatabase database = myDBHelper.getReadableDatabase();

        refreshListView(listView, database, "", "");

        queryTypeSpinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener()
        {
            @Override
            public void onItemSelected(AdapterView<?> parent, View view, int position, long id)
            {
                switch (position) {
                    case 0:
                        refreshListView(listView, database, "name", "DESC");
                        break;
                    case 1:
                        refreshListView(listView, database, "name", "ASC");
                        break;
                    case 2:
                        refreshListView(listView, database, "grade", "DESC");
                        break;
                    case 3:
                        refreshListView(listView, database, "grade", "ASC");
                        break;
                }
            }

            @Override
            public void onNothingSelected(AdapterView<?> parent)
            {
                // Empty
            }
        });

        listView.setOnItemClickListener((parent, v, position, id) -> {
            SQLiteCursor row = (SQLiteCursor)listView.getAdapter().getItem(position);

            String name = row.getString(1);
            String grade = row.getString(2);

            int gradeNum = Integer.parseInt(grade);

            String message = "";

            if (gradeNum >= 85 && gradeNum <= 100) {
                message = "Honour Roll\n";
            } else if (gradeNum >= 70 && gradeNum <= 84) {
                message = "Good Standing\n";
            } else {
                message = "Work harder!\n";
            }

            message += "Name: " + name + "\n";
            message += "Grade: " + grade + "\n";

            // Display custom toast
            View layout = inflater.inflate(R.layout.custom_toast, null);

            Context context = activity.getApplicationContext();
            int resourceId = context.getResources().getIdentifier("custom_toast_background",
                    "drawable",
                    context.getPackageName());
            Drawable customBorder = context.getResources().getDrawable(resourceId);

            layout.setBackground(customBorder);
            TextView messageTextView = layout.findViewById(R.id.messageTextView);
            messageTextView.setText(message);

            Toast toast = new Toast(activity.getApplicationContext());
            toast.setGravity(Gravity.BOTTOM, 0, 200);
            toast.setDuration(Toast.LENGTH_SHORT);
            toast.setView(layout);
            toast.show();
        });

        // Inflate the layout for this fragment
        return view;
    }

    private void refreshListView(ListView listView, SQLiteDatabase database, String orderByColumn, String order) {
        String orderByClause = null;
        if (!orderByColumn.equals("") && !order.equals("")) {
            orderByClause = orderByColumn + " " + order;
        }
        Cursor cursor = database.query("grades", null, null,
                null, null, null, orderByClause);

        SimpleCursorAdapter adapter = new SimpleCursorAdapter(
                getContext(), R.layout.list_view_item, cursor,
                new String[] { "name", "grade" },
                new int[] { R.id.txtName, R.id.txtGrade }, 0);

        listView.setAdapter(adapter);
    }

}
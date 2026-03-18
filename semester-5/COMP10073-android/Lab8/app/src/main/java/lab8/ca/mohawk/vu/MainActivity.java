package lab8.ca.mohawk.vu;

import androidx.annotation.NonNull;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.view.GravityCompat;
import androidx.drawerlayout.widget.DrawerLayout;

import android.os.Bundle;
import android.util.Log;
import android.view.MenuItem;
import android.widget.TextView;

import com.google.android.material.navigation.NavigationView;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video demonstration: https://www.youtube.com/watch?v=QwchY02Tp9M

public class MainActivity extends AppCompatActivity
        implements NavigationView.OnNavigationItemSelectedListener {
    public static final String TAG = "==MainActivity==";
    private DrawerLayout drawerDialog;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        // Set navigation drawer dialog
        drawerDialog = (DrawerLayout)
                findViewById(R.id.drawer_layout);

        // Set action bar button
        ActionBar myActionBar = getSupportActionBar();
        myActionBar.setDisplayHomeAsUpEnabled(true);

        ActionBarDrawerToggle actionBarDrawerToggle = new
                ActionBarDrawerToggle(this, drawerDialog,
                (R.string.open), (R.string.close));
        drawerDialog.addDrawerListener(actionBarDrawerToggle);
        actionBarDrawerToggle.syncState();

        NavigationView myNavView = (NavigationView)
                findViewById(R.id.nav_view);
        myNavView.setNavigationItemSelectedListener(this);
        Log.d(TAG, "onCreate");
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem item) {
        boolean isOpen = drawerDialog.isDrawerOpen(GravityCompat.START);

        switch (item.getItemId()) {
            case android.R.id.home:
                if (isOpen == true) {
                    drawerDialog.closeDrawer(GravityCompat.START);
                } else {
                    drawerDialog.openDrawer(GravityCompat.START);
                }
                return true;
        }
        return super.onOptionsItemSelected(item);
    }


    @Override
    public boolean onNavigationItemSelected(@NonNull MenuItem item) {
        drawerDialog.closeDrawers();

        String[] courseCodes = getResources().getStringArray(R.array.course_code_list);
        String[] courseDescriptions = getResources().getStringArray(R.array.course_description_list);
        String[] courseNames = getResources().getStringArray(R.array.course_name_list);

        TextView textViewCourseCode = findViewById(R.id.textViewCourseCode);
        TextView textViewCourseName = findViewById(R.id.textViewCourseName);
        TextView textViewCourseDescription = findViewById(R.id.textViewCourseDescription);

        switch (item.getItemId()) {
            case R.id.nav_first_course:
                textViewCourseCode.setText(courseCodes[0]);
                textViewCourseDescription.setText(courseDescriptions[0]);
                textViewCourseName.setText(courseNames[0]);
                break;
            case R.id.nav_second_course:
                textViewCourseCode.setText(courseCodes[1]);
                textViewCourseDescription.setText(courseDescriptions[1]);
                textViewCourseName.setText(courseNames[1]);
                break;
            case R.id.nav_third_course:
                textViewCourseCode.setText(courseCodes[2]);
                textViewCourseDescription.setText(courseDescriptions[2]);
                textViewCourseName.setText(courseNames[2]);
                break;
        }
        return false;
    }
}
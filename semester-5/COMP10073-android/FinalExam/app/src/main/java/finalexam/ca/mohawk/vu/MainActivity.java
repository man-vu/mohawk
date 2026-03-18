package finalexam.ca.mohawk.vu;

import androidx.annotation.NonNull;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.view.GravityCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;

import android.os.Bundle;
import android.util.Log;
import android.view.MenuItem;

import com.google.android.material.navigation.NavigationView;
//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.

public class MainActivity extends AppCompatActivity
        implements NavigationView.OnNavigationItemSelectedListener {
    public static final String TAG = "==MainActivity==";
    private DrawerLayout layoutDrawer;


    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        Log.d(TAG, "onCreate");

        // Set drawer dialog
        layoutDrawer = findViewById(R.id.layoutDrawer);

        // Set action bar button
        ActionBar myActionBar = getSupportActionBar();
        myActionBar.setDisplayHomeAsUpEnabled(true);

        ActionBarDrawerToggle actionBarDrawerToggle = new
                ActionBarDrawerToggle(this, layoutDrawer,
                (R.string.open), (R.string.close));
        layoutDrawer.addDrawerListener(actionBarDrawerToggle);
        actionBarDrawerToggle.syncState();

        NavigationView myNavView = findViewById(R.id.navView);
        myNavView.setNavigationItemSelectedListener(this);

        // Set data entry as the first view
        FragmentManager fm = getSupportFragmentManager();
        FragmentTransaction fragmentTransaction = fm.beginTransaction();
        DataEntryFragment dataEntryFragment = new DataEntryFragment();
        fragmentTransaction.replace(R.id.frmMain, dataEntryFragment);
        fragmentTransaction.commit();
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem item) {
        boolean isOpen = layoutDrawer.isDrawerOpen(GravityCompat.START);

        switch (item.getItemId()) {
            case android.R.id.home:
                if (isOpen == true) {
                    layoutDrawer.closeDrawer(GravityCompat.START);
                } else {
                    layoutDrawer.openDrawer(GravityCompat.START);
                }
                return true;
        }
        return super.onOptionsItemSelected(item);
    }


    @Override
    public boolean onNavigationItemSelected(@NonNull MenuItem item) {
        layoutDrawer.closeDrawers();

        FragmentManager fm = getSupportFragmentManager();
        FragmentTransaction fragmentTransaction = fm.beginTransaction();

        switch (item.getItemId()) {
            case R.id.nav_data_entry:
                DataEntryFragment dataEntryFragment = new DataEntryFragment();
                fragmentTransaction.replace(R.id.frmMain, dataEntryFragment);
                break;
            case R.id.nav_data_display:
                DataDisplayFragment dataDisplayFragment = new DataDisplayFragment();
                fragmentTransaction.replace(R.id.frmMain, dataDisplayFragment);
                break;
        }

        fragmentTransaction.commit();
        return false;
    }
}
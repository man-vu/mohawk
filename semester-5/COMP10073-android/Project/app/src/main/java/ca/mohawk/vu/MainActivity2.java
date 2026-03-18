package ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;

/**
 * onCreate, MainActivity2 will replace detail fragment in its view and data in bundle
 */
public class MainActivity2 extends AppCompatActivity {
    private static final String TAG = "==MainActivity2==";

    /**
     * onCreate method
     * @param savedInstanceState
     */
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main2);
        Log.d(TAG, "onCreate");

        FragmentManager fm = getSupportFragmentManager();
        Fragment detailFragment = new DetailFragment();
        Bundle bundle = new Bundle();

        Intent intent = getIntent();
        String action = intent.getStringExtra("action");
        bundle.putString("action", action);

        if (action.equals("edit")) {
            String imdbID = intent.getStringExtra("imdbID");
            String title = intent.getStringExtra("title");
            String year = intent.getStringExtra ("year");
            String casts = intent.getStringExtra("casts");
            String plot = intent.getStringExtra ("plot");
            String poster = intent.getStringExtra("poster");

            bundle.putString("imdbID", imdbID);
            bundle.putString("title", title);
            bundle.putString("year", year);
            bundle.putString("casts", casts);
            bundle.putString("plot", plot);
            bundle.putString("poster", poster);
        }

        detailFragment.setArguments(bundle);
        FragmentTransaction fragmentTransaction = fm.beginTransaction();
        fragmentTransaction.replace(R.id.detailView, detailFragment);
        fragmentTransaction.commit();
    }
}
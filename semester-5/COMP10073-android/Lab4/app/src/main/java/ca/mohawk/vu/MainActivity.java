package ca.mohawk.vu;
//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.

//Video demonstration: https://www.youtube.com/watch?v=Wnh_hiJw6pk

import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;

import android.os.Bundle;
import android.util.Log;

public class MainActivity extends AppCompatActivity {
    public static String TAG = "==MainActivity==";


    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        FragmentManager fm = getSupportFragmentManager();
        FragmentTransaction fragmentTransaction = fm.beginTransaction();
        fragmentTransaction.replace(R.id.topFrameLayout, new Top());
        fragmentTransaction.commit();
        Log.d(TAG, "onClick");
    }
}
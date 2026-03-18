package ca.mohawk.vu;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;

import android.os.Bundle;

import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;

/**
 * A simple {@link Fragment} subclass.
 * Use the {@link Top#newInstance} factory method to
 * create an instance of this fragment.
 */
public class Top extends Fragment {
    public static String TAG = "==TopFragment==";

    public Top() {
        // Required empty public constructor
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        View v = inflater.inflate(R.layout.fragment_top, container, false);

        // Inflate the layout for this fragment
        Button smallButton = v.findViewById(R.id.smallButton);
        Button mediumButton = v.findViewById(R.id.mediumButton);
        Button largeButton = v.findViewById(R.id.largeButton);

        smallButton.setOnClickListener((event) -> {
            FragmentManager fm = getFragmentManager();
            Fragment small = new Small();
            FragmentTransaction fragmentTransaction = fm.beginTransaction();
            fragmentTransaction.replace(R.id.bottomFrameLayout, small);
            fragmentTransaction.commit();
            Log.d(TAG, " onClick");
        });

        mediumButton.setOnClickListener((event) -> {
            FragmentManager fm = getFragmentManager();
            Fragment medium = new Medium();
            FragmentTransaction fragmentTransaction = fm.beginTransaction();
            fragmentTransaction.replace(R.id.bottomFrameLayout, medium);
            fragmentTransaction.commit();
            Log.d(TAG, " onClick");
        });

        largeButton.setOnClickListener((event) -> {
            FragmentManager fm = getFragmentManager();
            Fragment large = new Large();
            FragmentTransaction fragmentTransaction = fm.beginTransaction();
            fragmentTransaction.replace(R.id.bottomFrameLayout, large);
            fragmentTransaction.commit();
            Log.d(TAG, " onClick");
        });

        return v;
    }
}
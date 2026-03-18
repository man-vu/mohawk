package ca.mohawk.vu;

import android.os.Bundle;

import androidx.fragment.app.Fragment;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;

/**
 * A simple {@link Fragment} subclass.
 * Use the {@link Small#newInstance} factory method to
 * create an instance of this fragment.
 */
public class Small extends Fragment {
    public static String TAG = "==SmallFragment==";

    public Small() {
        // Required empty public constructor
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        View v1 = inflater.inflate(R.layout.fragment_small, container, false);

        EditText editTextInput = getActivity().findViewById(R.id.editTextInput);
        TextView textView = v1.findViewById(R.id.textViewSmall);

        String text = editTextInput.getText().toString();
        textView.setText(text);
        // Inflate the layout for this fragment
        return v1;
    }
}
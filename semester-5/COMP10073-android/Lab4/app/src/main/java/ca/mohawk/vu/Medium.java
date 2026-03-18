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
 * Use the {@link Medium#newInstance} factory method to
 * create an instance of this fragment.
 */
public class Medium extends Fragment {
    public static String TAG = "==MediumFragment==";

    public Medium() {
        // Required empty public constructor
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        View v1 = inflater.inflate(R.layout.fragment_medium, container, false);

        EditText editTextInput = getActivity().findViewById(R.id.editTextInput);
        TextView textView = v1.findViewById(R.id.textViewMedium);

        String text = editTextInput.getText().toString();
        textView.setText(text);
        return v1;
    }
}
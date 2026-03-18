package lab5.ca.mohawk.vu;


import android.app.DialogFragment;
import android.os.Bundle;
import androidx.fragment.app.Fragment;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
//Video demonstration: https://www.youtube.com/watch?v=c5JdAi25pho

/**
 * A simple {@link Fragment} subclass.
 */
public class CustomDialog extends DialogFragment {
    public static String TAG = "==CustomDialog==";

    public CustomDialog() {
        // Required empty public constructor
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        Log.d(TAG, "onClick");
        // Inflate the layout for this fragment
        View myView = inflater.inflate(R.layout.fragment_dialog, container, false);

        EditText userNameEditText = myView.findViewById(R.id.editTextTextPersonName);
        EditText passwordEditText = myView.findViewById(R.id.editTextTextPassword);

        Button cancelButton = myView.findViewById(R.id.negativeButton);
        cancelButton.setOnClickListener(event -> dismiss());

        Button okButton = myView.findViewById(R.id.positiveButton);
        okButton.setOnClickListener(event -> {
            MainActivity main = (MainActivity) getActivity();
            String userName = userNameEditText.getText().toString();
            String password = passwordEditText.getText().toString();

            main.sendInput(userName, password);
            dismiss();
        });

        return myView;
    }
}
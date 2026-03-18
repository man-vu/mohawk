package lab5.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.app.DialogFragment;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
//Video demonstration: https://www.youtube.com/watch?v=c5JdAi25pho

public class MainActivity extends AppCompatActivity {
    private Button loginButton;
    private TextView displayTextView;
    public static String TAG = "==MainActivity==";

    public void sendInput(String userName, String password) {
        Log.d(TAG, "onSendInput");
        System.out.println(userName);
        System.out.println(password);

        displayTextView.setText(String.format("User Name: %s\nPassword: %s", userName, password));

        loginButton.setVisibility(View.GONE);
        displayTextView.setVisibility(View.VISIBLE);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        Log.d(TAG, "onCreate");
        displayTextView = findViewById(R.id.displayTextView);
        loginButton = findViewById(R.id.loginButton);
        loginButton.setOnClickListener(event -> {
            DialogFragment myDialog = new CustomDialog();
            myDialog.show(getFragmentManager(), "CustomDialog");
        });
    }
}
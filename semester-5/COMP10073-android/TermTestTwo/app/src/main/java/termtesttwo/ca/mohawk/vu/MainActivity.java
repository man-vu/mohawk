package termtesttwo.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;

import android.Manifest;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;
import android.widget.EditText;
import android.widget.ImageView;
//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.

public class MainActivity extends AppCompatActivity {
    public static String TAG = "==MainActivity==";
    private EditText phoneAccept;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        Log.d(TAG, "onClick");

        String requiredPermission = android.Manifest.permission.RECEIVE_SMS;
        int checkVal = checkCallingOrSelfPermission(requiredPermission);

        if (checkVal != PackageManager.PERMISSION_GRANTED) {
            Log.d(TAG, "Permission not granted");
            ActivityCompat.requestPermissions(this, new String[]{Manifest.permission.RECEIVE_SMS}, 1);
        }

        ImageView envelope = (ImageView) findViewById(R.id.txtIcon);
        phoneAccept = findViewById(R.id.editTextPhoneAccept);

        envelope.setOnClickListener(event -> OpenActivity());
    }

    public void OpenActivity() {
        Intent intent;
        intent = new Intent(this, MainActivity2.class);

        String filterNumber = phoneAccept.getText().toString();
        intent.putExtra("filter", filterNumber);

        startActivity(intent);
    }
}
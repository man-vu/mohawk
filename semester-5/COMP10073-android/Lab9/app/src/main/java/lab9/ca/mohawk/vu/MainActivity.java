package lab9.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.widget.Button;
import android.widget.EditText;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
// Video demonstration: https://www.youtube.com/watch?v=PDdeVlsUMzQ

public class MainActivity extends AppCompatActivity {
    EditText passcodeEditText;
    Button notifyMeButton;
    String TAG = "==MainActivity==";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        passcodeEditText = findViewById(R.id.passCodeEditText);
        notifyMeButton = findViewById(R.id.notifyButton);


        notifyMeButton.setOnClickListener(event -> {
            String passcode = passcodeEditText.getText().toString();

            Intent resultIntent = new Intent(this, SecondActivity.class);
            resultIntent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            resultIntent.putExtra("passcode", passcode);

            PendingIntent pendingIntent = PendingIntent.getActivity(this, 0, resultIntent, 0);
            Log.d(TAG, "notify button clicked");
            NotificationCompat.Builder builder = new NotificationCompat.Builder(this)
                    .setSmallIcon(android.R.drawable.star_big_on)
                    .setContentTitle("Passcode Notification")
                    .setContentText(passcode)
                    .setPriority(NotificationCompat.PRIORITY_MIN)
                    .setContentIntent(pendingIntent); // PendingIntent can be sent to third-party applications
            NotificationManagerCompat notificationManager = NotificationManagerCompat.from(this);

            notificationManager.notify(5555, builder.build());

            startActivity(resultIntent);
        });
    }
}
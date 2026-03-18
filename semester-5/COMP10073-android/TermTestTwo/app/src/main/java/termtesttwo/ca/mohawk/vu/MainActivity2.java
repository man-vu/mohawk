package termtesttwo.ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Date;

public class MainActivity2 extends AppCompatActivity {
    public static final String TAG = "==MainActivity2==";
    public static ArrayList<MessageItem> messages;
    public static final int[] frameLayouts = {R.id.FirstFrameLayout, R.id.SecondFrameLayout, R.id.ThirdFrameLayout, R.id.FourthFrameLayout};

    @Override
    protected void onStart() {
        super.onStart();

        Intent myIntent = getIntent();
        String filter = myIntent.getStringExtra("filter");
        String from = myIntent.getStringExtra("from");
        String mesg = myIntent.getStringExtra("mesg");
        Date receivedDate = new Date(myIntent.getLongExtra("receivedDate", -1));

        if (from != null && mesg != null) {
            MessageItem messageItem = new MessageItem(from, mesg, receivedDate);
            messages.add(messageItem);
        }

        if (filter == null) {
            // Sort it by date descendingly
            Collections.sort(messages, ((a, b) -> b.getDatetime().compareTo(a.getDatetime())));

            for (int i = 0; i < (messages.size() > 4 ? 4 : messages.size()); i++) {
                FragmentManager fm = getSupportFragmentManager();
                FragmentTransaction fragmentTransaction = fm.beginTransaction();
                fragmentTransaction.replace(frameLayouts[i], new Message(messages.get(i).getFrom(), messages.get(i).getMesg()));
                fragmentTransaction.commit();
                Log.d(TAG, "onClick");
            }
        } else {
            if (messages == null) {
                return;
            }
            ArrayList<MessageItem> filtered = new ArrayList();

            for (int i = 0; i < messages.size(); i++) {
                if (messages.get(i).getFrom().startsWith(filter)) {
                    filtered.add(messages.get(i));
                }
            }

            // Sort it by date descendingly
            Collections.sort(filtered, ((a, b) -> b.getDatetime().compareTo(a.getDatetime())));

            for (int i = 0; i < (filtered.size() > 4 ? 4 : filtered.size()); i++) {
                FragmentManager fm = getSupportFragmentManager();
                FragmentTransaction fragmentTransaction = fm.beginTransaction();
                fragmentTransaction.replace(frameLayouts[i], new Message(messages.get(i).getFrom(), messages.get(i).getMesg()));
                fragmentTransaction.commit();
                Log.d(TAG, "onClick");
            }
        }
    }

    public void onBackPressed() {
        this.startActivity(new Intent(this, MainActivity.class));

        return;
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main2);

        Log.d(TAG, "onClick");

        if (messages == null) {
            messages = new ArrayList<>();
        }
    }
}
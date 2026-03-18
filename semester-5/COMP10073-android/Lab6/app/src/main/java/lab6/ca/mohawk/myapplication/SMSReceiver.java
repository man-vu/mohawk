package lab6.ca.mohawk.myapplication;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.telephony.SmsMessage;
import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

import static android.provider.Telephony.Sms.Intents.getMessagesFromIntent;

public class SMSReceiver extends BroadcastReceiver {
    public static String tag = "==SMSReceiver==";

    @Override
    public void onReceive(Context context, Intent intent) {
        // TODO: This method is called when the BroadcastReceiver is receiving
        // an Intent broadcast.

        Date calendar = Calendar.getInstance().getTime();
        System.out.println("Current time => " + calendar);

        SimpleDateFormat df = new SimpleDateFormat("dd-MMM-yyyy hh:mm:ss", Locale.getDefault());
        String receivedDate = df.format(calendar);

        // Pull the SmsMessage information from the intent
        SmsMessage[] messages = getMessagesFromIntent(intent);

        String sender = messages[0].getOriginatingAddress();
        String msg = messages[0].getMessageBody();

        Log.d(tag, sender + " : " + msg);

        String text = String.format("From: %s\nDate: %s\nMessage: %s", sender, msg, receivedDate);

        // Get inflater from context
        LayoutInflater inflater = LayoutInflater.from(context);
        View layout = inflater.inflate(R.layout.customlayout, null);
        TextView messageTextView = layout.findViewById(R.id.messageTextView);
        messageTextView.setText(text);

        Toast toast = new Toast(context.getApplicationContext());
        toast.setGravity(Gravity.CENTER, 0, 0);
        toast.setDuration(Toast.LENGTH_LONG);
        toast.setView(layout);
        toast.show();
    }
}
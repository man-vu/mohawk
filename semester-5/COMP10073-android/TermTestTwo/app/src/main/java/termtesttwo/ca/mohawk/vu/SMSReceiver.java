package termtesttwo.ca.mohawk.vu;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.telephony.SmsMessage;
import android.util.Log;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

import static android.provider.Telephony.Sms.Intents.getMessagesFromIntent;

public class SMSReceiver extends BroadcastReceiver {
    public static String tag = "==SMSReceiver==";

    @Override
    public void onReceive(Context context, Intent intent) {
        Log.d(tag, "onReceive");

        Date calendar = Calendar.getInstance().getTime();
        System.out.println("Current time => " + calendar);

        SimpleDateFormat df = new SimpleDateFormat("dd-MMM-yyyy hh:mm:ss", Locale.getDefault());
        String receivedDate = df.format(calendar);

        // Pull the SmsMessage information from the intent
        SmsMessage[] messages = getMessagesFromIntent(intent);

        String sender = messages[0].getOriginatingAddress();
        String message = messages[0].getMessageBody();

        Log.d(tag, sender + " : " + message);

        String text = String.format("From: %s\nDate: %s\nMessage: %s", sender, message, receivedDate);

        Intent i = new Intent(context, MainActivity2.class);
        i.putExtra("from", sender);
        i.putExtra("mesg", message);
        i.putExtra("receivedDate", receivedDate);
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        context.startActivity(i);
    }
}

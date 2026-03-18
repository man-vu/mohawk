package termtesttwo.ca.mohawk.vu;

import android.os.Bundle;

import androidx.fragment.app.Fragment;

import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

/**
 * A simple {@link Fragment} subclass.
 * Use the {@link Message#newInstance} factory method to
 * create an instance of this fragment.
 */
public class Message extends Fragment {
    public static String TAG = "==MessageFragment==";
    private String from;
    private String mesg;

    public Message() {
        // Required empty public constructor
    }

    public Message(String from, String mesg) {
        this.from = from;
        this.mesg = mesg;
    }

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
    }

    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        Log.d(TAG, "onClick");
        View v1 = inflater.inflate(R.layout.fragment_message, container, false);

        TextView senderTextView = v1.findViewById(R.id.textViewSender);
        TextView mesgTextView = v1.findViewById(R.id.textViewMesg);

        senderTextView.setText(getResources().getString(R.string.from2, from));
        mesgTextView.setText(getResources().getString(R.string.from2, mesg));

        // Inflate the layout for this fragment
        return v1;
    }
}
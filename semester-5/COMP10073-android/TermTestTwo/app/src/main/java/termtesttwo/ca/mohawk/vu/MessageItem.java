package termtesttwo.ca.mohawk.vu;

import java.util.Date;

public class MessageItem {
    private String from;
    private String mesg;
    private Date datetime;

    public String getFrom() {
        return from;
    }

    public String getMesg() {
        return mesg;
    }

    public Date getDatetime() {
        return datetime;
    }

    public MessageItem(String from, String mesg, Date datetime) {
        this.from = from;
        this.mesg = mesg;
        this.datetime = datetime;
    }
}

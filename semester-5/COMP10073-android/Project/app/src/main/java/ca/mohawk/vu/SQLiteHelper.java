package ca.mohawk.vu;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

public class SQLiteHelper extends SQLiteOpenHelper {
    public static final String DATABASE_NAME = "Project.db";
    public static final int DATABASE_VERSION = 1;

    private static final String SQL_CREATE =
            "CREATE TABLE movie ( _id TEXT PRIMARY KEY, " +
                    "Title TEXT, " +
                    "YearRelease TEXT, " +
                    "Casts TEXT, " +
                    "Plot TEXT, " +
                    "Poster TEXT)";

    /**
     * Constructor for SQLiteHelper
     * @param context
     */
    public SQLiteHelper(Context context) {
        super(context, DATABASE_NAME, null, DATABASE_VERSION);

    }

    /**
     * onCreate gets called only once when the app is installed
     * @param db
     */
    @Override
    public void onCreate(SQLiteDatabase db) {
        db.execSQL(SQL_CREATE);
    }

    /**
     * mandatory override onUpgrade method
     * @param db
     * @param oldVersion
     * @param newVersion
     */
    @Override
    public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {

    }
}

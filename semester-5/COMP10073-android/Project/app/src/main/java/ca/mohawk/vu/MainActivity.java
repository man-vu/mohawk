package ca.mohawk.vu;

import androidx.appcompat.app.AppCompatActivity;

import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.database.sqlite.SQLiteCursor;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.AsyncTask;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.SimpleCursorAdapter;
import android.widget.TextView;

import com.google.android.material.floatingactionbutton.FloatingActionButton;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

//I, Man Vu, 000801665 certify that this material is my original work. No
//        other person's work has been used without due acknowledgement.
//Video demo: https://www.youtube.com/watch?v=LspUwv6va00

/**
 * This MainActivity does not use any fragment
 * The purpose of this activity is to get data from SQLite and download images
 * from the internet based on movie poster URLs
 */
public class MainActivity extends AppCompatActivity {
    SQLiteHelper database = new SQLiteHelper(this);
    SQLiteDatabase databaseHelper;
    FloatingActionButton addButton;
    ListView listView;
    CustomMovieAdapter adapter;
    TextView noMovieTextView;

    /**
     * onCreate method for MainActivity that sets event listeners for
     * add button and OnItemClickListener
     * @param savedInstanceState
     */
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        databaseHelper = database.getWritableDatabase();
        listView = (ListView) findViewById(R.id.listView);
        noMovieTextView = findViewById(R.id.noMovieTextView);

        addButton = findViewById(R.id.addButton);
        addButton.setOnClickListener(event -> {
            Intent intent = new Intent(this, MainActivity2.class);
            intent.putExtra("action", "create");
            startActivity(intent);
        });

        listView.setOnItemClickListener((parent, view, position, id) -> {
            SQLiteCursor row = (SQLiteCursor)listView.getAdapter().getItem(position);

            String imdbID = row.getString(0);
            String title = row.getString(1);
            String year = row.getString(2);
            String casts = row.getString(3);
            String plot = row.getString(4);
            String poster = row.getString(5);

            Intent intent = new Intent(this, MainActivity2.class);
            intent.putExtra("action", "edit");
            intent.putExtra("imdbID", imdbID);
            intent.putExtra("title", title);
            intent.putExtra("year", year);
            intent.putExtra("casts", casts);
            intent.putExtra("plot", plot);
            intent.putExtra("poster", poster);
            startActivity(intent);
        });
    }

    /**
     * The purpose of this onStart lifecycle method is to
     * refresh the list view every time comes back from the MainActivity2
     */
    @Override
    protected void onStart() {
        super.onStart();
        refreshListView();
    }

    /**
     * The purpose of this method is to load all movies from SQLite and populate it
     * to the listView using CustomMovieAdapter which extends SimpleCursorAdapter and
     * download images from the Internet using poster links saved in the SQLite database
     */
    private void refreshListView() {
        SQLiteDatabase db = database.getReadableDatabase();

        Cursor cursor = db.query("movie", null, null,
                null, null, null, null);

        adapter = new CustomMovieAdapter(this,
                R.layout.fragment_movie_list_item,
                cursor,
                new String[]{"Title", "YearRelease", "Poster", "_id", "Casts", "Plot"},
                new int[]{R.id.movieTitle, R.id.movieYear, R.id.moviePoster});

        listView.setAdapter(adapter);

        int count = listView.getAdapter().getCount();
        if (count > 0) {
            noMovieTextView.setVisibility(View.GONE);
        }
    }

    /**
     * Due to the fact that no android layouts support displaying two TextView and an ImageView,
     * it necessitates the implementation of a custom listView item and a 'CustomSimpleCursorAdapter'
     */
    public class CustomMovieAdapter extends SimpleCursorAdapter {
        private Cursor cursor;
        private Context context;
        public static final String TAG = "==CustomMovieAdapter==";

        /**
         * Constructor for the custom SimpleCursorAdapter that takes five parameters like a regular
         * SimpleCursorAdapter
         * @param context
         * @param layout
         * @param cursor
         * @param from
         * @param to
         */
        public CustomMovieAdapter(Context context, int layout, Cursor cursor, String[] from, int[] to) {
            super(context, layout, cursor, from, to);
            this.cursor = cursor;
            this.context = context;
        }

        /**
         * Every time the listView requests a item from SimpleCursorAdapter, getView method is called.
         * The purpose of this method is to create viewHolder, a dynamic view that will be passed
         * down to DownloadImageTask, which will update it when an image has been downloaded
         *
         * @param position
         * @param convertView
         * @param parent
         * @return
         */
        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            this.cursor.moveToPosition(position);
            String title = this.cursor.getString(this.cursor.getColumnIndex("Title"));
            String year = this.cursor.getString(this.cursor.getColumnIndex("YearRelease"));
            String poster = this.cursor.getString(this.cursor.getColumnIndex("Poster"));

            ViewHolder viewHolder;
            if (convertView == null) {
                convertView = LayoutInflater.from(context).inflate(R.layout.fragment_movie_list_item, parent, false);

                viewHolder = new ViewHolder();
                convertView.setTag(viewHolder);
            }
            viewHolder = (ViewHolder) convertView.getTag();

            // Populate fields
            TextView titleTextView = convertView.findViewById(R.id.movieTitle);
            titleTextView.setText(title);
            viewHolder.movieTitle = titleTextView;

            TextView yearTextView = convertView.findViewById(R.id.movieYear);
            yearTextView.setText(year);
            viewHolder.movieYear = yearTextView;

            ImageView moviePoster = convertView.findViewById(R.id.moviePoster);
            viewHolder.moviePoster = moviePoster;

            // Check if poster link exists
            if (!poster.equals("N/A")) {
                // Download image
                viewHolder.posterURL = poster;
                DownloadImageTask dl = new DownloadImageTask();
                AsyncTask<ViewHolder, Void, ViewHolder> response = dl.execute(viewHolder);
            }

            return convertView;
        }

        /**
         * ViewHolder is used for creating a dynamic listView item
         */
        private class ViewHolder {
            public Bitmap downloadImage;
            String posterURL;
            ImageView moviePoster;
            TextView movieTitle;
            TextView movieYear;
        }

        /**
         * This class is used for downloading images from the internet
         */
        private class DownloadImageTask extends AsyncTask<ViewHolder, Void, ViewHolder> {
            /**
             * Download image from the Internet run as a background task
             * @param params
             * @return
             */
            @Override
            protected ViewHolder doInBackground(ViewHolder... params) {
                try {
                    ViewHolder viewHolder = params[0];

                    URL url = new URL(viewHolder.posterURL);
                    HttpURLConnection connection = (HttpURLConnection)
                            url.openConnection();

                    // Read the response
                    int statusCode = connection.getResponseCode();
                    if (statusCode == 200) {
                        InputStream inputStream = connection.getInputStream();
                        if (inputStream != null) {
                            Bitmap downloadImage = BitmapFactory.decodeStream(inputStream);
                            viewHolder.downloadImage = downloadImage;
                        }
                    }

                    return viewHolder;
                } catch (Exception ex) {
                    Log.d(TAG, "Exception: " + ex);
                }
                return null;
            }

            /**
             * After fetching has finished, populate the image result to the viewHolder passed in
             * @param viewHolder
             */
            @Override
            protected void onPostExecute(ViewHolder viewHolder) {
                if (viewHolder.downloadImage == null) {
                    viewHolder.moviePoster.setImageResource(R.drawable.ic_launcher_foreground);

                } else {
                    viewHolder.moviePoster.setImageBitmap(viewHolder.downloadImage);
                }
            }
        }
    }
}
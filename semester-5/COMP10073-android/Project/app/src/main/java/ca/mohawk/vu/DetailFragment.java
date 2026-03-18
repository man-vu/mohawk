package ca.mohawk.vu;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.drawable.Drawable;
import android.os.AsyncTask;
import android.os.Bundle;

import androidx.fragment.app.Fragment;

import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;

import com.google.gson.Gson;

import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * The detail fragment view of a movie that allows user to search a movie
 * based on provided title and year of release or to edit an existing movie.
 */
public class DetailFragment extends Fragment {
    public final static String TAG = "==DetailFragment==";
    public SearchResponse searchResponse;
    EditText titleEditText;
    EditText yearEditText;
    TextView castTextView;
    TextView plotTextView;
    Button searchButton;
    Button saveButton;

    /**
     * onCreateView for this fragment that gets bundle arguments and act accordingly based on
     * action attached.
     * @param inflater
     * @param container
     * @param savedInstanceState
     * @return
     */
    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        // Inflate the layout for this fragment
        View view = inflater.inflate(R.layout.fragment_detail, container, false);

        Log.d(TAG, "onCreateView");

        // Set up database SQLite
        Activity activity = getActivity();
        SQLiteHelper database = new SQLiteHelper(activity);
        SQLiteDatabase databaseHelper = database.getWritableDatabase();

        titleEditText = view.findViewById(R.id.titleEditText);
        yearEditText = view.findViewById(R.id.yearEditText);
        castTextView = view.findViewById(R.id.castTextView);
        plotTextView = view.findViewById(R.id.plotTextView);
        searchButton = view.findViewById(R.id.searchButton);
        saveButton = view.findViewById(R.id.saveButton);

        searchButton.setOnClickListener(event -> {
            String title = titleEditText.getText().toString();
            String year = yearEditText.getText().toString();

            if (!title.equals("") && !year.equals("")) {
                processSearchMoviesRequest(title.trim().replaceAll(" ", "%20"), year);
            } else {
                displayMovieSavedCustomToast(activity,
                        inflater,
                        getResources().getString(R.string.movie_title_and_year_must_be_filled_in),
                        "custom_border_red");
            }
        });

        Bundle bundle = this.getArguments();
        String action = bundle.get("action").toString();

        if (action.equals("create")) {
        } else if (action.equals("edit"))
            handleEditAction(activity, databaseHelper, bundle, inflater);
        else handleSelectMovieAction(activity, databaseHelper, bundle, inflater);

        return view;
    }

    /**
     * This method handles an click event after user has selected an item in the
     * MovieListFragment. The purpose of this method is to populate the selected Movie's
     * information into TextViews and EditTexts and enable Save button. Also, it handles
     * error thrown when there is an existing movie in SQLite database
     * @param activity
     * @param databaseHelper
     * @param bundle
     * @param inflater
     */
    private void handleSelectMovieAction(Activity activity,
                                         SQLiteDatabase databaseHelper,
                                         Bundle bundle,
                                         LayoutInflater inflater) {
        String response = bundle.get("selectedMovieResponse").toString();

        Gson gson = new Gson();
        Movie selectedMovie = gson.fromJson(response, Movie.class);

        String imdbID = selectedMovie.imdbID;
        String title = selectedMovie.Title;
        String year = selectedMovie.Year;
        String cast = selectedMovie.Actors;
        String plot = selectedMovie.Plot;
        String poster = selectedMovie.Poster;

        titleEditText.setText(title);
        yearEditText.setText(year);
        castTextView.setText(cast);
        plotTextView.setText(plot);

        // Enable save button
        saveButton.setEnabled(true);

        // Add event listener to save button
        saveButton.setOnClickListener(event -> {
            ContentValues values = new ContentValues();

            values.put("_id", imdbID);
            values.put("Title", title);
            values.put("YearRelease", year);
            values.put("Casts", cast);
            values.put("Plot", plot);
            values.put("Poster", poster);

            long newrowID = databaseHelper.insert("movie", null, values);

            if (newrowID > 0) {
                displayMovieSavedCustomToast(activity,
                        inflater,
                        getResources().getString(R.string.movie_saved),
                        "custom_border_green");
                saveButton.setEnabled(false);
            } else {
                displayMovieSavedCustomToast(activity,
                        inflater,
                        getResources().getString(R.string.movie_already_exists),
                        "custom_border_red");
            }
        });
    }

    /**
     * This method allows user to edit the movie title and year of release of any existing movie
     * that is passed from the MainActivity
     * @param activity
     * @param databaseHelper
     * @param bundle
     * @param inflater
     */
    private void handleEditAction(Activity activity,
                                  SQLiteDatabase databaseHelper,
                                  Bundle bundle,
                                  LayoutInflater inflater) {
        String imdbID = bundle.get("imdbID").toString();
        String title = bundle.get("title").toString();
        String year = bundle.get("year").toString();
        String casts = bundle.get("casts").toString();
        String plot = bundle.get("plot").toString();

        titleEditText.setText(title);
        yearEditText.setText(year);
        castTextView.setText(casts);
        plotTextView.setText(plot);

        // Disable search button
        searchButton.setEnabled(false);

        // Enable save button
        saveButton.setEnabled(true);

        // Add event listener to save button
        saveButton.setOnClickListener(event -> {
            String editedTitle = titleEditText.getText().toString();
            String editedYear = yearEditText.getText().toString();

            ContentValues values = new ContentValues();

            values.put("Title", editedTitle);
            values.put("YearRelease", editedYear);

            long newrowID = databaseHelper.update("movie", values, "_id = ?",
                    new String[]{imdbID});

            saveButton.setEnabled(false);
            displayMovieSavedCustomToast(activity,
                    inflater,
                    getResources().getString(R.string.movie_saved),
                    "custom_border_green");
        });
    }

    /**
     * This method displays a custom toast with a different background color based off
     * whether the message is good or bad.
     * @param activity
     * @param inflater
     * @param message
     * @param customBorderColor
     */
    private void displayMovieSavedCustomToast(Activity activity, LayoutInflater inflater, String message, String customBorderColor) {
        View layout = inflater.inflate(R.layout.custom_toast, null);

        Context context = activity.getApplicationContext();
        int resourceId = context.getResources().getIdentifier(customBorderColor,
                "drawable",
                context.getPackageName());
        Drawable customBorder = context.getResources().getDrawable(resourceId);

        layout.setBackground(customBorder);
        TextView messageTextView = layout.findViewById(R.id.messageTextView);
        messageTextView.setText(message);

        Toast toast = new Toast(activity.getApplicationContext());
        toast.setGravity(Gravity.TOP, 0, 200);
        toast.setDuration(Toast.LENGTH_SHORT);
        toast.setView(layout);
        toast.show();
    }

    /**
     * This method constructs URI with title and year as query parameters
     * @param title
     * @param year
     */
    public void processSearchMoviesRequest(String title, String year) {
        DownloadWebAPIAsync dl = new DownloadWebAPIAsync();

        String uri = "http://www.omdbapi.com/";

        uri += "?apikey=addedbf1" + String.format("&s=%s", title) + String.format("&y=%s", year);


        Log.d(TAG, "startDownload " + uri);
        AsyncTask<String, Void, String> response = dl.execute(uri);
    }

    /**
     * This class is designed for retrieving the list of movies from the request URL
     */
    private class DownloadWebAPIAsync extends AsyncTask<String, Void, String> {
        public static final String TAG = "==DetailFragment==";

        /**
         * This async task to download a list of movies
         * is done in background
         * @param params
         * @return
         */
        @Override
        protected String doInBackground(String... params) {
            Log.d(TAG, "Starting Downloading");
            StringBuilder results = new StringBuilder();
            try {
                URL url = new URL(params[0]);
                String line;

                HttpURLConnection connection = (HttpURLConnection)
                        url.openConnection();

                int statusCode = connection.getResponseCode();
                if (statusCode == 200) {
                    InputStream inputStream = new BufferedInputStream(
                            connection.getInputStream());
                    BufferedReader bufferedReader =
                            new BufferedReader(new InputStreamReader(inputStream,
                                    "UTF-8"));
                    while ((line = bufferedReader.readLine()) != null) {
                        results.append(line);
                    }
                }
                Log.d(TAG, "Data received = " + results.length());
                Log.d(TAG, "Response Code: " + statusCode);
            } catch (IOException ex) {
                Log.d(TAG, "Caught Exception: " + ex);
            }

            return results.toString();
        }

        /**
         * This method handles different kinds of errors, including
         * Too Many Results and Incorrect IMDB errors,
         * and pop up the movie list fragment
         * if there is no error
         * @param response
         */
        @Override
        protected void onPostExecute(String response) {
            super.onPostExecute(response);

            Gson gson = new Gson();
            searchResponse = gson.fromJson(response, SearchResponse.class);

            if (searchResponse.Response.equals("False")) {
                Activity activity = getActivity();

                Toast toast = Toast.makeText(activity, searchResponse.Error, Toast.LENGTH_SHORT);
                toast.setGravity(Gravity.CENTER, 0, 0);
                toast.setDuration(Toast.LENGTH_LONG);
                toast.show();
            } else {
                Bundle bundle = new Bundle();
                bundle.putString("response", response);

                MovieListFragment movieListFragment = new MovieListFragment();
                movieListFragment.setArguments(bundle);

                getFragmentManager()
                        .beginTransaction()
                        .replace(R.id.detailView, movieListFragment)
                        .commit();
            }
        }
    }
}
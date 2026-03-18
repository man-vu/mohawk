package ca.mohawk.vu;

import android.app.Activity;
import android.content.Context;
import android.os.AsyncTask;
import android.os.Bundle;

import androidx.fragment.app.Fragment;

import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.ListView;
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
import java.util.ArrayList;
import java.util.List;

/**
 * MovieListFragment class populates search results
 */
public class MovieListFragment extends Fragment {
    ListView listView;
    public final static String TAG = "==MovieListFragment==";

    /**
     * onCreateView method that gets response as a argument from the DetailFragment and
     * then parses it into SearchResponse model. Following this, it populates the listView
     * using ArrayAdapter.
     * It also handles setOnItemClickListener, which gets detailed information about
     * a selected movie.
     * @param inflater
     * @param container
     * @param savedInstanceState
     * @return
     */
    @Override
    public View onCreateView(LayoutInflater inflater, ViewGroup container,
                             Bundle savedInstanceState) {
        View v = inflater.inflate(R.layout.fragment_movie_list, container, false);

        Log.d(TAG, "onCreateView");

        listView = v.findViewById(R.id.movieList);

        Bundle bundle = this.getArguments();

        if (bundle != null) {
            String response = bundle.get("response").toString();

            Gson gson = new Gson();
            SearchResponse searchResponse = gson.fromJson(response, SearchResponse.class);

            // Get context for adapter
            Activity activity = getActivity();

            // Create a custom adapter to populate 2 two fields
            ArrayAdapter adapter = new CustomMovieAdapter(activity, searchResponse.Search);
            listView.setAdapter(adapter);

            listView.setOnItemClickListener((parent, view, position, id) -> {
                Movie selectedMovie = (Movie) parent.getAdapter().getItem(position);

                processDownloadRequest(
                        selectedMovie.Title.trim().replaceAll(" ", "%20"),
                        selectedMovie.Year);
            });
        }

        return v;
    }

    /**
     * This method downloads detailed information about a selected movie.
     * Note that: &t is used instead of &s
     * @param title
     * @param year
     */
    public void processDownloadRequest(String title, String year) {
        DownloadWebAPIAsync dl = new DownloadWebAPIAsync();

        String uri = "http://www.omdbapi.com/";

        uri += "?apikey=addedbf1" + String.format("&t=%s", title) + String.format("&y=%s", year);


        Log.d(TAG, "startDownload " + uri);
        AsyncTask<String, Void, String> response = dl.execute(uri);
    }

    /**
     * This class is designed for retrieving detailed information about a selected movie from the request URL
     */
    private class DownloadWebAPIAsync extends AsyncTask<String, Void, String> {
        public static final String TAG = "==MovieListFragment==";

        /**
         * This async task to download detailed information about the selected movie
         * is done in background
         * @param params
         * @return
         */
        @Override
        protected String doInBackground(String... params) {
            Log.d(TAG, "Starting Background Task");
            StringBuilder results = new StringBuilder();
            try {
                URL url = new URL(params[0]);
                String line;

                HttpURLConnection connection = (HttpURLConnection)
                        url.openConnection();

                // Read the response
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
         * This method handles what to do upon async task completion. Essentially,
         * it displays error if there is any. Otherwise, it will send the detailed information
         * back to the DetailFragment.
         * @param response
         */
        @Override
        protected void onPostExecute(String response) {
            super.onPostExecute(response);

            Gson gson = new Gson();
            SearchResponse searchResponse = gson.fromJson(response, SearchResponse.class);

            if (searchResponse.Response.equals("False")) {
                Activity activity = getActivity();

                Toast toast = Toast.makeText(activity, searchResponse.Error, Toast.LENGTH_SHORT);
                toast.setGravity(Gravity.CENTER, 0, 0);
                toast.setDuration(Toast.LENGTH_LONG);
                toast.show();
            } else {
                Bundle bundle = new Bundle();
                bundle.putString("selectedMovieResponse", response);
                bundle.putString("action", "selectMovie");

                DetailFragment detailFragment = new DetailFragment();
                detailFragment.setArguments(bundle);

                getFragmentManager()
                        .beginTransaction()
                        .replace(R.id.detailView, detailFragment)
                        .commit();
            }
        }
    }

    /**
     * Due to the fact that ArrayAdapter do not support displaying two TextView,
     * it necessitates the implementation of a 'CustomArrayAdapter' class
     */
    public class CustomMovieAdapter extends ArrayAdapter<Movie> {
        private Context context;
        private List<Movie> moviesList;

        /**
         * Constructor for this ArrayAdapter
         * @param context
         * @param list
         */
        public CustomMovieAdapter(Context context, ArrayList<Movie> list) {
            super(context, 0, list);
            this.context = context;
            moviesList = list;
        }

        /**
         * Creates an listView item for each movie by setting its title and year of release
         * @param position
         * @param convertView
         * @param parent
         * @return
         */
        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            View entry = convertView;
            if (entry == null)
                entry = LayoutInflater.from(context).inflate(android.R.layout.simple_list_item_2, parent, false);

            Movie movie = moviesList.get(position);

            TextView title = entry.findViewById(android.R.id.text1);
            title.setText(movie.Title);

            TextView year = entry.findViewById(android.R.id.text2);
            year.setText(movie.Year);

            return entry;
        }
    }
}
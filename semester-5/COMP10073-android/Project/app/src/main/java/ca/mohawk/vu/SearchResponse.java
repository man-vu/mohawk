package ca.mohawk.vu;

import java.util.ArrayList;

/**
 * This class is for holding values for search response after a search is performed
 */
public class SearchResponse {
    public String Response;
    public ArrayList<Movie> Search;
    public int totalResults;
    public String Error;

    @Override
    public String toString() {
        return "SearchResponse{" +
                "Response='" + Response + '\'' +
                ", Search=" + Search +
                ", totalResults=" + totalResults +
                ", Error='" + Error + '\'' +
                '}';
    }
}

package ca.mohawk.vu;

/**
 * Movie model
 */
public class Movie {
    public String imdbID;
    public String Title;
    public String Year;
    public String Actors;
    public String Plot;
    public String Poster;


    @Override
    public String toString() {
        return "Movie{" +
                "imdbID='" + imdbID + '\'' +
                ", Title='" + Title + '\'' +
                ", Year=" + Year +
                ", Actors='" + Actors + '\'' +
                ", Plot='" + Plot + '\'' +
                ", Poster='" + Poster + '\'' +
                '}';
    }
}

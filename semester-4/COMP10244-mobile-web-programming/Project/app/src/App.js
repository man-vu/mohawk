import "./App.css";
import RestaurantList from "./components/RestaurantList";
import { BrowserRouter as Router, Switch, Route } from "react-router-dom";
import Header from "./components/Header";
import AboutPage from "./components/AboutPage";
import Footer from "./components/Footer";
import BingMap from "./components/BingMap";

function App() {
  return (
    <Router>
      <div className="App">
        <Header />
      </div>

      <Switch>
        <Route exact path="/">
          <BingMap />
          <RestaurantList />
        </Route>
        <Route path="/about">
          <AboutPage />
        </Route>
        <Route path="/search/:searchValue" component={RestaurantList} />
      </Switch>

      <Footer />
    </Router>
  );
}

export default App;

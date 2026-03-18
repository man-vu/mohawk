import "./App.css";
import { BrowserRouter as Router, Switch, Route } from "react-router-dom";
import Header from './components/Header'
import EditPet from './components/EditPet'
import AboutPage from './components/AboutPage'
import PetList from './components/PetList'
import Footer from './components/Footer'

function App() {
  return (
    <Router>
      <div className="App">
        <Header />
      </div>

      <Switch>
        <Route exact path="/">
          <PetList />
        </Route>
        <Route path="/edit">
          <EditPet />
        </Route>
        <Route path="/about">
          <AboutPage />
        </Route>
        <Route path="/search/:searchValue" component={PetList} />
      </Switch>

      <Footer/>
    </Router>
  );
}

export default App;

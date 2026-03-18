var map;
var directionsManager;
var lat;
var lng;
var searchManager;
var autoSuggestManager;
var currentLocation;
var checkedPinsList = []; // store pushpins that are selected
var isLoaded = false;

function handleImageClicked(data) {
  const title = data.getAttribute("data-title");

  for (let i = 0; i < map.entities.getLength(); i++) {
    if (title === map.entities.get(i).metadata.title) {
      const pin = map.entities.get(i);

      map.setView({
        center: new Microsoft.Maps.Location(pin.geometry.y, pin.geometry.x),
        zoom: 12,
      });
    }
  }
}

function clearAllPushpins() {
  map.entities.clear();
}

function geocodeQuery(query, name) {
  
  //If search manager is not defined, load the search module.
  if (!searchManager) {
    //Create an instance of the search manager and call the geocodeQuery function again.
    Microsoft.Maps.loadModule("Microsoft.Maps.Search", function () {
      searchManager = new Microsoft.Maps.Search.SearchManager(map);
      geocodeQuery(query, name);
    });
  } else {
    var searchRequest = {
      where: query,
      callback: function (r) {
        //Add the first result to the map and zoom into it.
        if (r && r.results && r.results.length > 0) {
          var pin = new Microsoft.Maps.Pushpin(r.results[0].location, {
            title: name,
          });

          const { latitude, longitude } = r.results[0].location;

          pin.metadata = {
            title: name,
            description: `<a href='#/' onclick='return directions(${latitude}, ${longitude})'>directions</a>`,
          };

          Microsoft.Maps.Events.addHandler(pin, "click", pushpinClicked);

          map.entities.push(pin);

          //  map.setView({ bounds: r.results[0].bestView });
        }
      },
      errorCallback: function (e) {
        //If there is an error, alert the user about it.
        alert("No results found.");
      },
    };

    //Make the geocode request.
    searchManager.geocode(searchRequest);
  }
}

function setCurrentPosition() {
  navigator.geolocation.getCurrentPosition(function (position) {
    lat = position.coords.latitude;
    lng = position.coords.longitude;

    currentLocation = { lat, lng };

    addgeopin();
  });

  //Create an infobox at the center of the map but don't show it.
  infobox = new Microsoft.Maps.Infobox(map.getCenter(), {
    title: "Your current location",
    visible: false,
  });

  //Assign the infobox to a map instance.
  infobox.setMap(map);
}

// function that is called when Bing Maps finishes loading
function loadMapScenario() {
  // create a Map, centered in Hamilton
  map = new Microsoft.Maps.Map(document.getElementById("myMap"), {
    center: new Microsoft.Maps.Location(43.2557, -79.871),
  });

  setCurrentPosition()

  //Load the directions module.
  Microsoft.Maps.loadModule("Microsoft.Maps.Directions", function () {
    //Create an instance of the directions manager.
    directionsManager = new Microsoft.Maps.Directions.DirectionsManager(map);
  });

  isLoaded = true;
}

function addgeopin() {
  var location = new Microsoft.Maps.Location(lat, lng);

  // create a pushpin at this location, give it a label with
  // the fire station name
  var pushpin = new Microsoft.Maps.Pushpin(location, {});

  //Store some metadata with the pushpin.
  pushpin.metadata = {
    description: lat + "," + lng,
  };

  Microsoft.Maps.Events.addHandler(pushpin, "click", pushpinClicked);

  // add the pushpin to the map
  map.entities.push(pushpin);
}

function pushpinClicked(e) {
  // This should

  //Make sure the infobox has metadata to display.
  if (e.target.metadata) {
    //Set the infobox options with the metadata of the pushpin.
    infobox.setOptions({
      title: e.target.metadata.title,
      location: e.target.getLocation(),
      description: e.target.metadata.description,
      visible: true,
    });

    // Get the location of the selected pushpin and insert it into the checkedPinsList array
    var location = e.target.getLocation();
    checkedPinsList.push(location);
  }
}

// This function creates a route between selected push pins
function directions(lat, lng) {
  // Clear the existing path on the map if it exists
  if (!directionsManager) {
    Microsoft.Maps.loadModule("Microsoft.Maps.Directions", function () {
      //Create an instance of the directions manager.
      directionsManager = new Microsoft.Maps.Directions.DirectionsManager(map);
      directions(lat, lng);
    });
  } else {
    directionsManager.clearAll();

    var waypoint1 = new Microsoft.Maps.Directions.Waypoint({
      location: new Microsoft.Maps.Location(
        currentLocation.lat,
        currentLocation.lng
      ),
    });

    var waypoint2 = new Microsoft.Maps.Directions.Waypoint({
      location: new Microsoft.Maps.Location(lat, lng),
    });

    directionsManager.addWaypoint(waypoint1);
    directionsManager.addWaypoint(waypoint2);

    //Specify the element in which the itinerary will be rendered.
    directionsManager.setRenderOptions({
      itineraryContainer: "#directionsItinerary",
    });

    //Calculate directions.
    directionsManager.calculateDirections();
  }
}

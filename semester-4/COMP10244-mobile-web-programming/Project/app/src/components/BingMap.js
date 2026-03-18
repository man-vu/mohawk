const BingMap = () => {
  if (window.isLoaded === true) window.clearAllPushpins()
  return <div id="myMap"></div>;
};

export default BingMap;

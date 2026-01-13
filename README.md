            Weather App – iOS


        * Project Overview *

1.This project is a simple iOS weather app written in Swift using UIKit.
2.The app uses the OpenWeatherMap public API to display current weather information for a list of cities.

3.The project was built as part of a technical assignment, with focus on API usage, data handling, navigation between screens, and offline support.



       * App Description *

The app contains two main screens.

1.The first screen displays a list of cities with their current temperature and weather icon.
2.When a city is selected, the user is taken to a details screen with additional weather information.

3.The app supports offline mode and shows the last saved data when there is no internet connection.



           * Screens *

   (1) Weather List Screen

1.TableView showing a list of predefined cities

2.City name and current temperature

3.Weather icon

4.Search bar for filtering cities

5.Works in both online and offline mode

    (2) Weather Details Screen

1.City name

2.Current temperature

3.Minimum and maximum temperature

4.Weather description

5.Wind speed and humidity

6.Last updated time

7.Refresh button to reload data

       * Search *

1.Search is implemented using UISearchController.
2.It allows filtering the list by city name and by country code (for example: IL, US).
3.The search works on already loaded data and does not trigger new API calls.


       * Offline Mode *

1.Offline support is implemented using UserDefaults.

2.When the device has no internet connection:

1-The app loads the last saved weather data

2-A clear message is shown to inform the user

3-The last opened city is restored on the details screen



       * Architecture & Technical Choices *

   (1) Architecture: MVVM
Used to separate UI logic from data and business logic.

   (2) Networking: URLSession
Chosen because it is native, lightweight, and sufficient for the project requirements.

   (3) Data Parsing: Codable
Used for simple and safe JSON decoding.

   (4) Local Storage: UserDefaults
Used for caching weather data and supporting offline mode.

   (5) UI: UIKit with Auto Layout
Supports different screen sizes and devices.



       * Theoretical Questions & Answers *


   (1) Networking

1.What is the difference between URLSession and Alamofire?

1- URLSession is a native Apple API and works well for simple networking tasks.
Alamofire provides more features and convenience but adds an external dependency.
For this project, URLSession was enough.

2.How would you handle network errors with unstable internet?

2- By detecting connection issues, handling request failures, and falling back to cached data when needed.


    (2) Handling Data

1.Why use CoreData instead of UserDefaults?

1- CoreData is better for large or complex data with relationships.
UserDefaults is suitable for small amounts of simple data, which fits this project.

2.How would you manage API data for good performance?

2- By decoding data efficiently, caching results locally, and avoiding unnecessary network calls.


   (3) Architectural Patterns

1.Why use MVVM in complex projects?

1- MVVM helps keep the code organized and easier to maintain by separating UI from business logic.

2.How do you keep business logic independent from the UI?

2- Business logic is placed in ViewModels, while ViewControllers only handle UI updates and navigation.


    (4)Offline Mode

1.How do you ensure good offline behavior?

1- By saving the latest successful data locally and clearly informing the user when the app is offline.

2.How do you update data when the app is back online?

2-By fetching fresh data from the API and updating the local cache automatically.


    * Notes *

(1)The main focus of this project was:

1.Clean and readable code
2.Proper error handling
3.Clear and simple user experience
4.Meeting all assignment requirements

       ** Author  **

       ( Ayham Shaqildi )

# README
Jonathan Lee - Weather Report App

## Project Design
The main class doing the heavy listing is the `OpenWeatherService` service class.

It gets initalized with an address (a string) and returns an error if the Geocoder cannot resolve a city from the address.

The `#get_forecast` instance method returns a `Forecast` object that for now is just a wrapper around the attributes that we need (temperature, high, low, and units). 

In the Forecasts controller, the index has the form for a user to provide an address to query the weather for. That address gets sent to the `#search` action on the controller, which validates that a zip code can be derived from the address before redirecting the user to their forecast.

For the `#show` method, I decided to make the zip code a dynamic segment in the URL to make the URL easier to share. Subsequent requests from a user sharing the forecast page should then be served from the same cached request - saving on compute resources by avoiding hitting the API again.

## Using this app

If you're already using `mise` this will automatically set the ruby version to `3.4.7` for you. 

The OpenWeather API calls require an API key. For security I have not included it directly within this repository. When you have one, simply copy the contents of `.env.example` to an `.env` file and set the key like so:

```
OPENWEATHER_API_KEY="YOUR_API_KEY_HERE"
```

Then you can just run `bundle install` followed by `rails s` to start the app and input the address.

## Future Considerations
- While the model for "forecast" is just a wrapper, I wanted to include it regardless because it could be useful in case we want to persist it or there's other logic we could implement on it (for example - including some logic to calculate the average temp for the entire day using the high and low)

- Basic things such as implementing user auth, persisting `Forecast` instances
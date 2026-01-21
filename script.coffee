# Function to fetch and parse wind data
getWindData = ->
  d3.text 'https://data.geo.admin.ch/ch.meteoschweiz.messwerte-aktuell/VQHA80.csv', (data) ->
    rows = d3.csv.parseRows(data)
    header = rows[0].join(';').split(';')
    stationIndex = header.indexOf('station/time')
    windDirIndex = header.indexOf('dkl010z0')
    windSpeedIndex = header.indexOf('fu3010z0')

    for row in rows
      rowData = row.join(';').split(';')
      if rowData[stationIndex] == 'GVE'
        windDirection = parseFloat(rowData[windDirIndex])
        windSpeed = parseFloat(rowData[windSpeedIndex])
        generatePoem({direction: windDirection, speed: windSpeed})
        return

# --- LLM Integration Placeholder ---
# NOTE: The following section is a placeholder for integrating a custom LLM API.
# The current implementation uses a static poem as a fallback because free, no-key LLM APIs
# were not compatible with the sandboxed environment.
#
# To use your own LLM:
# 1. Replace `YOUR_API_ENDPOINT` with your LLM's endpoint URL.
# 2. Add your API key to the request headers.
# 3. Uncomment the `generatePoemWithLLM` function and call it from `generatePoem`.
# 4. Modify the `prompt` and the response handling as needed for your specific API.

# generatePoemWithLLM = (windData) ->
#   apiKey = "YOUR_API_KEY"
#   apiEndpoint = "YOUR_API_ENDPOINT"
#
#   prompt = "Write a short poem about the wind, with a speed of #{windData.speed} km/h and a direction of #{windData.direction} degrees. Make a reference to Zephyr, the Greek god of the west wind."
#
#   d3.json(apiEndpoint)
#     .header("Authorization", "Bearer " + apiKey)
#     .post(JSON.stringify({ prompt: prompt }), (err, response) ->
#       if err
#         console.error "LLM API Error:", err
#         displayPoem(staticPoem) # Fallback to static poem on error
#       else
#         displayPoem(response.poem) # Adjust based on your API's response structure
#     )

# Function to generate a poem.
generatePoem = (windData) ->
  # To use the LLM integration, comment out the line below and call generatePoemWithLLM(windData) instead.
  poem = """
    A gentle breeze, a whispered sigh,
    From western skies where Zephyr flies.
    The wind vane turns, a silent guide,
    As currents drift and softly glide.
  """
  displayPoem(poem)


# Function to display the poem
displayPoem = (poem) ->
  poemContainer = d3.select("#poem-container")
  poemContainer.html(poem)

# Initial call to fetch the data
getWindData()

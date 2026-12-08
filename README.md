Sabrina Carpenter Listening Habits: Dear Data Project

IN1007 Creative Coding - Dear Data Project

About the Project

Listening to Music is an important part of my daily routine and an artist named Sabrina Carpenter is one of the artists I listen to most frequently. Whether I am listening to popular singles such as Espresso, Please Please Please, and Juno or exploring tracks from different albums, I engage with her music regularly throughout the day to keep me thriving.

For this project, I am collecting data on my Sabrina Carpenter listening habits. The aim is to understand how often I listen to her music, which songs I play most frequently, how much time I spend listening overall, and whether I tend to repeat certain songs and which album i listen to the most on that day. By recording my listening activity, I hope to discover patterns in my music consumption that I may not normally notice.

Data Collection

Each data entry represents a listening session involving one or more Sabrina Carpenter songs.

For each entry, I record:

Song – The song that was played
Live Performance – Whether the song was a live version or a studio recording
Duration – The length of the song
Total Songs – The number of songs listened to during the session
Total Listening Time – The total amount of time spent listening during that session
how many songs were Repeated? – Whether the song was replayed
Different Albums – The number of different albums represented in the session
Listening Time Altogether – The cumulative listening time recorded throughout the project
Have i Collected 100 Data Points? – Progress towards the target of collecting at least 100 observations

My aim is to collect over 100 listening records by the end of Part 2 of the project.

Part 1 Development

For Part 1, I will develop a Processing sketch that uses the collected listening data to create a visual representation of my Sabrina Carpenter listening habits.

This stage of development will include:

Collecting a minimum of  25 data points
Organising and preparing the dataset for use in Processing
Developing an initial visualisation that communicates patterns within the data
Using objects and methods to structure and organise the code
Experimenting with visual elements such as colour, shape, size, and positioning
Recording progress and maintaining regular commits on GitHub

The visualisation should allow viewers to explore patterns such as:

Most frequently played songs
Total listening time
Number of repeated songs
Album diversity across listening sessions
Changes in listening behaviour over time
Microsoft Excel

Used to record, organise, and analyse listening data.

Processing

Used to create the interactive data visualisation.

GitHub

Used for version control, file storage, and development tracking.

Repository Contents

This repository contains the files and resources developed throughout the project:

README.md – Project overview and documentation
SABRINA_DATA_COLLECTION.xlsx – Listening dataset
Processing Sketch Files – Source code for the data visualisation

Part 2 Development
for the 2nd part of the project the data will be represented and visualised from my spreadsheet.

The final Processing sketch represents my Sabrina Carpenter listening habits over time and the information included represents most songs from one album listened to on that day , listening duration, and listening frequency.

Data
By the end of Part 2, I aim to collect and visualise at least 100 observations as required by the Dear Data brief. Each observation represents a listening session and includes information such as:

Most-played album of the day
Date of listening activity
Total listening time
Number of songs played
Repeated songs
Album diversity within listening sessions
The dataset is maintained and analysed using Microsoft Excel before being imported into Processing.

Coding and Object-Oriented Design
The sketch uses object-oriented programming principles through the creation of a custom class called SabCircle.

Each SabCircle object stores information relating to the data from the excel spreadsheet, including:

Album name
Date
Listening duration

Interactive Features
The final sketch includes several interactive features:

Hover animations that enlarge visual elements.
Dynamic text scaling to ensure all information remains readable.
A custom red to black gradient background.
Randomised object ordering using the Collections Shuffle method.
Audio playback using the Processing Sound library.
These features encourage users to engage with the visualisation while exploring patterns within the data.
This project aims to transform personal listening data into a meaningful visual narrative. Through data collection and creative coding, I hope to reveal patterns in my listening habits and identify my favourite songs and albums and better understand on how Sabrina Carpenter's music fits into my everyday life.


SCAMPER  S C M E R
Substitute

I substituted a traditional spreadsheet or graph with an interactive Processing visualisation. Instead of displaying the data solely in Microsoft Excel, I used animated circles and album-cover inspired layouts to make the listening data more engaging and visually appealing.

Combine

I combined several different elements into one visualisation:

Listening statistics collected in Excel
Interactive hover animations
Album information
Music playback using the Processing Sound library
Gradient backgrounds inspired by Sabrina Carpenter's album aesthetics

Modify

I modified the appearance of the data by:

Enlarging circles when the user hovers over them
Adjusting text size dynamically so information always fits inside each circle
Using colour gradients to improve the visual design
Randomising the order of circles to make each sketch execution slightly different

These modifications make the data more interactive and visually interesting.

Eliminate

I eliminated unnecessary complexity by focusing on the most meaningful information:

Most-played album
Date
Total listening time

Removing less important details prevents the visualisation from becoming cluttered and allows viewers to identify patterns quickly.

Reverse / Rearrange

I rearranged the dataset by randomly shuffling the circles before displaying them:

java.util.Collections.shuffle(circles);

This changes the order in which data appears and creates a different visual experience each time the sketch is run.

I also reversed the idea of a traditional graph. Instead of using axes and bars, the data is presented as individual interactive objects distributed across the screen.


to ensure the sketch runs perfectly it must have a new tab with the background gradient and the please please please audio to be dragged into the sketch for the audio to work

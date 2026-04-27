UTC Time Notifier for Termux
A lightweight persistent notification system that displays the current UTC time on Android devices using Termux. Perfect for developers, students, or anyone who needs to track UTC time alongside their local timezone.
Overview
This project consists of two components that work together to provide a continuously updating UTC time display in your Android notification tray:
time.py: A Python utility that fetches the current UTC time using Python's datetime module, returning both the formatted time (HH:MM) and the current seconds
utc_time.sh: A bash loop that creates and maintains a persistent high-priority notification, updating exactly on the minute boundary for efficiency
How It Works
The shell script runs continuously in the background, calling the Python script to get the current UTC time and displaying it as a persistent notification. Instead of updating every 60 seconds blindly, it calculates the exact delay needed to update at the next minute boundary (60 - current_seconds), ensuring the notification always shows the correct time without unnecessary updates.
Usage
Simply run the shell script in Termux:
bash utc_time.sh
The notification will remain active with ongoing status, showing "UTC Time" as the title and the current UTC time in HH:MM format.
This is a clean, efficient solution for UTC time tracking on Android without requiring heavy apps or draining battery with excessive updates!

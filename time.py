from datetime import datetime, UTC

def main():
	utc_time_str = datetime.now(UTC)
	utc_time = datetime.strftime(utc_time_str, format="%H:%M")
	utc_seconds = datetime.strftime(utc_time_str, format="%S")
	print (utc_time, utc_seconds)

if __name__ == "__main__":
	main()

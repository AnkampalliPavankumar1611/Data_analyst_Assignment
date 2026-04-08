def convert_minutes(minutes):
    hours = minutes // 60 
    mins = minutes % 60 

    if hours > 0:
        return str(hours) + " hr " + str(mins) + " minutes"
    else:
        return str(mins) + " minutes"


print(convert_minutes(130))  # 2 hr 10 minutes
print(convert_minutes(110))  # 1 hr 50 minutes


def remove_duplicates(text):
    result = ""
    for ch in text:
        if ch not in result:
            result += ch 
    return result 


print(remove_duplicates("programming"))  # progamin     


def char_frequency(text):
    freq = {}
    for ch in text:
        if ch in freq:
            freq[ch] = freq[ch] + 1
        else:
            freq[ch] = 1 
    return freq 


print(char_frequency("data"))
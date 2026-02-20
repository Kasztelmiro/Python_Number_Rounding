def round_number(number, decimals):
    if decimals == 0:
        return round(number)
    else:
        return round(number, decimals)
import sqlite3

#Create Connection to Data Base
con = sqlite3.connect("leeds_eats.db")

#Create Cursor
cur = con.cursor()
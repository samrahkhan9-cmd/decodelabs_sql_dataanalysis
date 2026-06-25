# import pandas as pd
# import sql

# # # Load Excel
# # df = pd.read_excel('Dataset for Data Analytics(2).xlsx')

# # # Save to SQLite database
# # conn = sql.connect('ecommerce_db')
# # df.to_sql('orders', conn, if_exists='replace', index=False)
# # conn.close()
# # print("Done! Use DB Browser to open orders.db")


# import pandas as pd
# from sqlalchemy import create_engine

# df = pd.read_excel('Dataset for Data Analytics (2).xlsx')

# # XAMPP users (no password):
# engine = create_engine('mysql+pymysql://root:@localhost/analytics')

# # If you HAVE a password, put it after the colon:
# # engine = create_engine('mysql+pymysql://root:yourpassword@localhost/analytics')

# df.to_sql('ecommerce_db', con=engine, if_exists='replace', index=False)

# print("Done!")


import pandas as pd
from sqlalchemy import create_engine

df = pd.read_excel(r'C:\Users\HP\Desktop\python intern\project3\Dataset for Data Analytics (2).xlsx')

engine = create_engine('mysql+pymysql://root:@localhost/analytics')

df.to_sql('ecommerce_db', con=engine, if_exists='replace', index=False)

print("Done!")
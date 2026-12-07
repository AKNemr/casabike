from pathlib import Path
import pandas as pd
import os
from sqlalchemy import create_engine
from dotenv import load_dotenv


# ? EXTRACTION DU LOT 2 DES TRAJETS
def main() : 
    load_dotenv()
    DB_URL = os.environ["DB_URL"]
    engine = create_engine(DB_URL)

    folderData = Path(__file__).parent / "data"
    df = pd.read_csv(folderData / "trips_batch2.csv" , encoding= "utf-8" , dtype= str)
    df.to_sql("trips" , engine , schema= "raw" , if_exists= "append" , index= False)


def usersLoad(): 
    load_dotenv()
    DB_URL = os.environ["DB_URL"]
    engine = create_engine(DB_URL)
    folderData = Path(__file__).parent / "data"
    df = pd.read_csv(folderData / "users_updates.csv" , encoding= "utf-8" , dtype= str)
    df.to_sql("users_updates" , engine , schema= "public" , if_exists= "append" , index= False)

if __name__ == "__main__" : 
    usersLoad()

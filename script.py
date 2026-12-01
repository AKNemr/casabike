from sqlalchemy import create_engine , text , inspect
import os
from dotenv import load_dotenv
import pandas as pd
from pathlib import Path




# ? EXTRACTION DE LA DATA A PARIR DE FICHIERS CSV PRESENT DANS LE DOSSIER DATA VERS LES TABLES SQL
def main(fileList: list[Path] , mode: str) -> None :
    if len(fileList) == 0 : 
        return None
    
    load_dotenv()
    DB_URL = os.environ["DB_URL"]
    engine = create_engine(DB_URL)

    for file in fileList :
        df = pd.read_csv(file , encoding= "utf-8" , dtype= str)
        df.to_sql(file.stem , engine , if_exists= mode , schema= "raw" , index= False)
        



if __name__ == "__main__" :
    print("Extract data, Please wait ....")
    filesBanned = ["users_updates.csv" , "trips_batch2.csv" , "subscription_plans_seed.csv"]
    fileListToSql = [file for file in Path("./data").glob("*.csv") if file.name not in filesBanned]
    main(fileListToSql , mode= "replace")
    print("Done ✅")
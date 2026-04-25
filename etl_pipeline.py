import pandas as pd
from sqlalchemy import create_engine

# Leer el CSV
df = pd.read_csv("oriflame_clean.csv")
print(f"Filas cargadas: {len(df)}")

# Crear conexión con SQLAlchemy (funciona seguro)
# Cambia "TU_CONTRASEÑA" por tu contraseña real
engine = create_engine("mysql+pymysql://root:Kebinsumi2005@localhost/oriflame_db")

# Subir los datos a MySQL
df.to_sql('ventas', engine, if_exists='replace', index=False)
print(" Datos subidos exitosamente a la tabla 'ventas'")

# Verificar
with engine.connect() as conn:
    from sqlalchemy import text
    result = conn.execute(text("SELECT COUNT(*) FROM ventas"))
    total = result.fetchone()[0]
    print(f" Total de filas en MySQL: {total}")

print(" Todo listo!")
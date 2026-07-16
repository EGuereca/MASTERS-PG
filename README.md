# PostgreSQL - Replicación Lógica (4 Nodos)

## Estructura

```
MASTERS-PG/
├── docker-compose.yml      # Un solo nodo PostgreSQL
├── .env                    # ← Editar NODE_NAME en cada PC
├── config/
│   ├── postgresql.conf     # wal_level = logical
│   └── pg_hba.conf         # Acceso permisivo scram-sha-256
├── init/
│   └── init-schema.sql     # Esquema + usuario de replicación
└── README.md
```

## Despliegue en cada PC

### 1. Copiar esta carpeta completa a cada PC

### 2. Editar `.env` en cada PC

Solo cambiar `NODE_NAME`:

| PC  | NODE_NAME |
|-----|-----------|
| PC1 | `pc1`     |
| PC2 | `pc2`     |
| PC3 | `pc3`     |
| PC4 | `pc4`     |

### 3. Levantar el nodo

```bash
docker compose up -d
```

### 4. Verificar

```bash
# Estado del contenedor
docker compose ps

# Verificar wal_level = logical
docker exec -it pg_pc1 psql -U admin -d practica_replicacion -c "SHOW wal_level;"
```

## Credenciales

| Tipo | Usuario | Contraseña |
|------|---------|------------|
| Admin | `admin` | `admin123` |
| Replicación | `replicador` | `replica123` |
| Base de Datos | `practica_replicacion` | — |

## Reglas Cumplidas

- ✅ Puerto 5432 expuesto en cada PC
- ✅ `wal_level = logical` en postgresql.conf
- ✅ `pg_hba.conf` con `host all all 0.0.0.0/0 scram-sha-256`
- ✅ Esquema idéntico en todos los nodos (init-schema.sql)

## Ejemplo: Publicación y Suscripción

### En el PUBLICADOR (ej. PC1, IP: 192.168.1.10):

```sql
CREATE PUBLICATION pub_pc1 FOR ALL TABLES;
```

### En el SUSCRIPTOR (ej. PC2):

```sql
CREATE SUBSCRIPTION sub_pc2_from_pc1
    CONNECTION 'host=192.168.1.10 port=5432 dbname=practica_replicacion user=replicador password=replica123'
    PUBLICATION pub_pc1;
```

### Verificar:

```sql
-- En el publicador
SELECT * FROM pg_stat_replication;

-- En el suscriptor
SELECT * FROM pg_stat_subscription;
```

## Detener

```bash
docker compose down       # Mantiene datos
docker compose down -v    # Elimina datos
```

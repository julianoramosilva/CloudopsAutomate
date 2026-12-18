# pip install python-snap7
import snap7
from snap7.util import get_int, get_real, get_bool
from snap7.types import Areas

# Configuração do PLC
PLC_IP = "192.168.0.20"  # IP do PLC
RACK = 0
SLOT = 1

# Conecta ao PLC
plc = snap7.client.Client()
plc.connect(PLC_IP, RACK, SLOT)

if plc.get_connected():
    print("✅ Conectado ao PLC Siemens!")
else:
    print("❌ Falha na conexão!")

# Exemplo: leitura de dados de um Data Block (DB1)
# Lendo 8 bytes a partir do offset 0 do DB1
db_number = 1
start = 0
size = 8
data = plc.db_read(db_number, start, size)

# Interpretando os dados lidos
valor_inteiro = get_int(data, 0)       # lê um INT (2 bytes)
valor_real = get_real(data, 2)         # lê um REAL (4 bytes)
estado_bomba = get_bool(data, 6, 0)    # lê 1 bit (por exemplo, bit 0 do byte 6)

print(f"INT: {valor_inteiro}, REAL: {valor_real:.2f}, Bomba ligada: {estado_bomba}")

plc.disconnect()

import snap7
from snap7.util import get_int, get_real, get_bool, set_bool
from snap7.types import Areas

class SiemensPLC:
    def __init__(self, ip, rack=0, slot=1):
        self.client = snap7.client.Client()
        self.ip = ip
        self.rack = rack
        self.slot = slot

    def connect(self):
        self.client.connect(self.ip, self.rack, self.slot)
        return self.client.get_connected()

    def disconnect(self):
        self.client.disconnect()

    def read_db(self, db_number, start, size):
        return self.client.db_read(db_number, start, size)

    def write_db(self, db_number, start, data):
        return self.client.db_write(db_number, start, data)

    def read_sensor_data(self):
        data = self.read_db(1, 0, 8)
        return {
            "bomba1_on": get_bool(data, 0, 0),
            "bomba2_on": get_bool(data, 0, 1),
            "temperatura": get_int(data, 2),
            "nivel": get_real(data, 4)
        }

    def set_bomba(self, bomba_num, estado):
        """Liga/desliga bomba 1 ou 2"""
        data = self.read_db(1, 0, 2)  # lê primeiro byte (2 bytes por segurança)

        if bomba_num == 1:
            set_bool(data, 0, 0, estado)
        elif bomba_num == 2:
            set_bool(data, 0, 1, estado)
        else:
            raise ValueError("Número de bomba inválido (use 1 ou 2)")

        self.write_db(1, 0, data)
        print(f"✅ Bomba {bomba_num} {'LIGADA' if estado else 'DESLIGADA'} com sucesso!")

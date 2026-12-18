import snap7
from snap7.util import get_int, get_real, get_bool

class SiemensPLC:
    def __init__(self, ip, rack=0, slot=1):
        self.client = snap7.client.Client()
        self.ip = ip
        self.rack = rack
        self.slot = slot

    def connect(self):
        self.client.connect(self.ip, self.rack, self.slot)
        return self.client.get_connected()

    def read_db(self, db_number, start, size):
        return self.client.db_read(db_number, start, size)

    def read_sensor_data(self):
        data = self.read_db(1, 0, 8)
        return {
            "temperatura": get_int(data, 0),
            "nivel_tanque": get_real(data, 2),
            "bomba_on": get_bool(data, 6, 0),
        }

    def disconnect(self):
        self.client.disconnect()

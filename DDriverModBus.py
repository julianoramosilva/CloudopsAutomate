from pymodbus.client import ModbusTcpClient

class ModbusTCPDriver(ICommunication):
    def __init__(self, ip, port=502):
        self.client = ModbusTcpClient(ip, port)
        self.connected = False

    def connect(self):
        self.connected = self.client.connect()
        return self.connected

    def disconnect(self):
        self.client.close()
        self.connected = False

    def read(self, address, count=1):
        result = self.client.read_holding_registers(address, count)
        return result.registers if not result.isError() else None

    def write(self, address, value):
        result = self.client.write_register(address, value)
        return not result.isError()

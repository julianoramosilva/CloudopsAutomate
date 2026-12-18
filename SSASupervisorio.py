import time

class SupervisorySystem:
    def __init__(self):
        self.devices = []

    def add_device(self, device: Device):
        self.devices.append(device)

    def poll_devices(self):
        for device in self.devices:
            try:
                status = device.read_inputs() if hasattr(device, "read_inputs") else None
                if status:
                    print(f"[{device.name}] Status: {status}")
            except Exception as e:
                print(f"Erro ao ler {device.name}: {e}")

    def send_command(self, device_name, tag, value):
        for device in self.devices:
            if device.name == device_name:
                return device.write_output(tag, value)
        return False


if __name__ == "__main__":
    # Exemplo de uso
    driver = ModbusTCPDriver("192.168.0.10")
    driver.connect()

    plc = PLC("PLC1", driver, {"start": 0, "speed": 1})
    inv = Inverter("INV1", driver, speed_reg=2, start_reg=3)

    scada = SupervisorySystem()
    scada.add_device(plc)
    scada.add_device(inv)

    # Leitura contínua simulada
    while True:
        scada.poll_devices()
        time.sleep(2)

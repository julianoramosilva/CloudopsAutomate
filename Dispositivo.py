class Device:
    def __init__(self, name, driver: ICommunication):
        self.name = name
        self.driver = driver
        self.status = {}

    def update(self):
        pass  # Deve ser implementado nas subclasses


class PLC(Device):
    def __init__(self, name, driver, tags):
        super().__init__(name, driver)
        self.tags = tags  # dicionário: {"start": 1, "speed": 2, ...}

    def read_inputs(self):
        for tag, address in self.tags.items():
            value = self.driver.read(address, 1)
            self.status[tag] = value[0] if value else None
        return self.status

    def write_output(self, tag, value):
        if tag not in self.tags:
            raise ValueError(f"Tag {tag} not found in PLC {self.name}")
        return self.driver.write(self.tags[tag], value)


class Inverter(Device):
    def __init__(self, name, driver, speed_reg, start_reg):
        super().__init__(name, driver)
        self.speed_reg = speed_reg
        self.start_reg = start_reg

    def set_speed(self, rpm):
        return self.driver.write(self.speed_reg, rpm)

    def start(self):
        return self.driver.write(self.start_reg, 1)

    def stop(self):
        return self.driver.write(self.start_reg, 0)

from plc.siemens_driver import SiemensPLC
import time

plc = SiemensPLC("192.168.0.20")

if plc.connect():
    print("✅ Conectado ao PLC Siemens!")

    # Ler dados
    dados = plc.read_sensor_data()
    print("📊 Estado inicial:", dados)

    # Desligar bomba 1
    plc.set_bomba(1, False)

    # Ligar bomba 2
    plc.set_bomba(2, True)
    time.sleep(2)

    plc.set_bomba(2, False)

    while True:
        dados = plc.read_sensor_data()
        print(dados)
        time.sleep(2)
        
    print("📊 Estado final:", plc.read_sensor_data())    
else:
    print("❌ Falha na conexão!")

plc.disconnect()

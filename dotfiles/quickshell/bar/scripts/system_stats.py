#!/usr/bin/env python3
import json
import time
import cpuinfo
import psutil

def read_mem_percent():
    meminfo = {}
    with open("/proc/meminfo") as f:
        for line in f:
            key, value = line.split(":")
            meminfo[key.strip()] = int(value.strip().split()[0])
        return round(100 * (1 - meminfo["MemAvailable"] / meminfo["MemTotal"]), 1)
def read_cpu_times():
    with open("/proc/stat") as f:
        values = [int(x) for x in f.readline().split()[1:8]]
    idle = values[3] + values[4]
    total = sum(values)
    return idle, total

def read_cpu_temps():
    temps = psutil.sensors_temperatures()
    first_temp = next(iter(temps.values()))[0].current
    return first_temp

def read_cpu_name():
    with open("/proc/cpuinfo") as f:
        for line in f:
            if line.startswith("model name"):
                cpu_name = line.split(":", 1)[1].strip()
                return cpu_name

def main():
    last_idle, last_total = read_cpu_times()
    cpu_name = read_cpu_name()
    time.sleep(0.1)
    while True:
        idle, total = read_cpu_times()
        d_idle = idle - last_idle
        d_total = total-last_total
        cpu_percent = round(100 * (1 - d_idle/d_total), 1) if d_total else 0
        last_idle, last_total = idle, total

        stats= {"cpu_name": cpu_name, "cpu_percent": cpu_percent, "cpu_temp": read_cpu_temps(), "mem_percent": read_mem_percent()}
        print(json.dumps(stats), flush=True)
        time.sleep(1)

if __name__ == "__main__":
    main()

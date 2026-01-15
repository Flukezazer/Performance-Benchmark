from fastapi import FastAPI
import time

app = FastAPI()

def is_prime(n):
    if n <= 1: return False
    for i in range(2, int(n**0.5) + 1):
        if n % i == 0: return False
    return True

@app.get("/calculate-prime/{n}")
def calculate_prime(n: int):
    start_time = time.time()
    primes = [i for i in range(1, n + 1) if is_prime(i)]
    execution_time = time.time() - start_time
    return {
        "language": "Python",
        "count": len(primes),
        "execution_time_sec": execution_time
    }
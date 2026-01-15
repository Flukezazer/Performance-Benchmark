# Microservices API Performance Benchmarking (C++ vs Python)

โปรเจกต์เปรียบเทียบประสิทธิภาพระหว่าง C++ (Crow Framework) และ Python (FastAPI) ในการประมวลผลงานที่ใช้ CPU หนัก (Prime Number Calculation) ภายใต้สภาวะจำกัดทรัพยากรด้วย Docker

##  Tech Stack
- **Languages:** C++17, Python 3.9
- **Tools:** JMeter (Load Testing), Robot Framework (Integration Testing), Postman
- **Infrastructure:** Docker, Docker Compose

##  Performance Results (Summary)
จากผลการทดสอบด้วย JMeter (500 Concurrent Users):
- **C++:** Average Latency ~6ms | Throughput ~63 req/s
- **Python:** Average Latency ~1,800ms | Throughput ~63 req/s
- **Conclusion:** C++ ให้ความเร็ว (Response Time) สูงกว่า Python ประมาณ 300 เท่าในงานคำนวณ

##  Evidence & Test Results

### 1. Integration Testing (Robot Framework)
เพื่อให้มั่นใจว่าทั้งสองภาษาให้ผลลัพธ์ที่ถูกต้องตรงกัน ผมจึงใช้ Robot Framework ในการทำ Automation Verification
![Robot Framework Pass](./screenshots/robot-pass.png)

### 2. Performance Benchmarking (JMeter)
ผลลัพธ์การเปรียบเทียบ Latency และ Throughput ระหว่าง Python และ C++
![JMeter Summary Report](./screenshots/jmeter-results.png)

## 🛠️ How to Run
1. Clone repository
2. Run `docker-compose up --build`
3. Run Integration Test: `robot verify_api.robot`
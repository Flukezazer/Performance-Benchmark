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

## 🛠️ How to Run
1. Clone repository
2. Run `docker-compose up --build`
3. Run Integration Test: `robot verify_api.robot`
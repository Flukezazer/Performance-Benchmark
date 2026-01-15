# --- Stage 1: Build ---
FROM debian:11-slim AS builder

# 1. ติดตั้งเครื่องมือ (เพิ่ม libasio-dev ให้ชัวร์)
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    libasio-dev \
    && rm -rf /var/lib/apt/lists/*

# 2. ติดตั้ง Crow
WORKDIR /build
RUN git clone https://github.com/CrowCpp/Crow.git && \
    cd Crow && mkdir build && cd build && \
    cmake .. -DCROW_BUILD_EXAMPLES=OFF -DCROW_BUILD_TESTS=OFF && \
    make install

# 3. แก้ไขบรรทัดคอมไพล์ (ตัด -lasio ออก และเพิ่ม -I /usr/include)
COPY main.cpp .
RUN g++ -O3 main.cpp -o api_server -lpthread -std=c++17 -I/usr/include

# --- Stage 2: Run (เอาไปเฉพาะตัวโปรแกรมที่สร้างเสร็จแล้ว) ---
FROM debian:11-slim
WORKDIR /app

# ก๊อปปี้ไฟล์โปรแกรมจาก Stage แรกมา
COPY --from=builder /build/api_server .

# เปิดพอร์ตใน Container
EXPOSE 18080

# สั่งรัน
CMD ["./api_server"]
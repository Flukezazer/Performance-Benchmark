#include "crow.h"
#include <cmath>
#include <vector>
#include <chrono>

// ฟังก์ชันหาจำนวนเฉพาะ (Logic เดียวกับ Python เป๊ะ)
bool isPrime(int n) {
    if (n <= 1) return false;
    for (int i = 2; i <= std::sqrt(n); ++i) {
        if (n % i == 0) return false;
    }
    return true;
}

int main() {
    crow::SimpleApp app;

    // สร้าง Endpoint: /calculate-prime/<ตัวเลข>
    CROW_ROUTE(app, "/calculate-prime/<int>")
    ([](int n) {
        auto start = std::chrono::high_resolution_clock::now();
        
        std::vector<int> primes;
        for (int i = 1; i <= n; ++i) {
            if (isPrime(i)) {
                primes.push_back(i);
            }
        }
        
        auto end = std::chrono::high_resolution_clock::now();
        std::chrono::duration<double> elapsed = end - start;

        // ตอบกลับเป็น JSON เหมือน Python
        crow::json::wvalue x;
        x["language"] = "C++";
        x["count"] = primes.size();
        x["execution_time_sec"] = elapsed.count();
        return x;
    });

    // รันที่พอร์ต 18080 (เดี๋ยวเราจะ Map ไปที่ 8002 ใน Docker)
    app.port(18080).multithreaded().run();
}
# --- 1. GỌI THƯ VIỆN & CHUẨN BỊ DATA (Như cũ) ---
library(fpp3)
library(dplyr)

url <- "https://raw.githubusercontent.com/jbrownlee/Datasets/master/airline-passengers.csv"
du_lieu_bay <- read.csv(url) |>
  mutate(Month = yearmonth(Month)) |>
  as_tsibble(index = Month)

tap_huan_luyen <- du_lieu_bay |> filter(year(Month) <= 1958)
tap_kiem_thu <- du_lieu_bay |> filter(year(Month) > 1958)

# --- 2. ĐẠI CHIẾN MÔ HÌNH: DẠY 3 THUẬT TOÁN CÙNG LÚC ---
# Khúc này chính là sự "thần thánh" của gói fpp3. 
# Nó cho phép bác gom tất cả vào chung 1 hàm model()
nhieu_mo_hinh <- tap_huan_luyen |>
  model(
    Mo_hinh_ARIMA = ARIMA(Passengers),
    Mo_hinh_ETS = ETS(Passengers),
    Mo_hinh_SNAIVE = SNAIVE(Passengers)
  )

# --- 3. DỰ BÁO CẢ 3 MÔ HÌNH CHO 2 NĂM TỚI ---
ket_qua_du_bao_3_mon <- nhieu_mo_hinh |> 
  forecast(h = "2 years")

# --- 4. VẼ BIỂU ĐỒ SO SÁNH HOÀNH TRÁNG ---
# Bác sẽ thấy 3 đường màu khác nhau đọ sức với đường màu đen (thực tế)
ket_qua_du_bao_3_mon |> 
  # Vẽ 3 đường dự báo (tắt cái bóng mờ level = NULL đi cho khỏi rối mắt)
  autoplot(tap_huan_luyen, level = NULL) + 
  # Vẽ đè đường sự thật (màu đen, nét đậm) vào để đọ xem ai khớp nhất
  autolayer(tap_kiem_thu, Passengers, color = "black", linewidth = 1.2) +
  labs(title = "ĐẠI CHIẾN DỰ BÁO: ARIMA vs ETS vs SNAIVE",
       subtitle = "Đường màu đen là Thực tế. Ai bám sát màu đen nhất sẽ thắng!",
       y = "Số hành khách",
       x = "Thời gian") +
  guides(colour = guide_legend(title = "Tên Thuật Toán"))

# --- 5. BẢNG PHONG THẦN: CHẤM ĐIỂM ĐỘ CHÍNH XÁC ---
bang_diem <- accuracy(ket_qua_du_bao_3_mon, du_lieu_bay) |> 
  # Sắp xếp theo cột MAPE (Phần trăm sai số trung bình) từ thấp đến cao
  arrange(MAPE)

# In bảng điểm ra Console để xem ai là nhà Vô địch!
print(bang_diem)
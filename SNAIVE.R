library(fpp3)
# 1. Tải dữ liệu từ đường link trên mạng về
url <- "https://raw.githubusercontent.com/jbrownlee/Datasets/master/airline-passengers.csv"
data_tho <- read.csv(url)

# 2. Phù phép data thô thành tsibble
du_lieu_bay <- data_tho |>
  # Cột Month ban đầu đang là chữ (ví dụ "1949-01"), ép nó thành định dạng Tháng-Năm
  mutate(Month = yearmonth(Month)) |>
  # Khai báo cột Month chính là cột thời gian (index)
  as_tsibble(index = Month)

# Xem thử data nó ra hình thù gì
print(du_lieu_bay)



# Vẽ đồ thị xem lịch sử
autoplot(du_lieu_bay, Passengers) +
  labs(title = "Số lượng hành khách đi máy bay (1949 - 1960)",
       y = "Số hành khách",
       x = "Thời gian")


# Lấy dữ liệu từ năm 1958 trở về trước để "Dạy" mô hình
tap_huan_luyen <- du_lieu_bay |> 
  filter(year(Month) <= 1958)

# Giấu dữ liệu từ năm 1959 trở đi để làm "Đề thi"
tap_kiem_thu <- du_lieu_bay |> 
  filter(year(Month) > 1958)


# Dạy mô hình dựa trên tập huấn luyện
mo_hinh <- tap_huan_luyen |>
  model(
    SNAIVE_tu_dong = SNAIVE(Passengers) 
  )

# In ra xem máy nó chọn được mô hình ARIMA dạng gì
report(mo_hinh)


# Dự báo 24 tháng tới
ket_qua_du_bao <- mo_hinh |> 
  forecast(h = "2 years")

# Xem thử vài dòng kết quả dự báo
print(ket_qua_du_bao)



# 1. Vẽ đồ thị so sánh (Biểu đồ này cực kỳ ngầu!)
ket_qua_du_bao |> 
  autoplot(tap_huan_luyen) + 
  autolayer(tap_kiem_thu, Passengers, color = "red") +
  labs(title = "Dự báo hành khách bằng SNAIVE vs Thực tế (Màu đỏ)",
       y = "Số hành khách")


# 2. Chấm điểm bằng những con số (Tính sai số)
accuracy(ket_qua_du_bao, du_lieu_bay)
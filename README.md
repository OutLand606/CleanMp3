<!-- Copy the MP3 file you want to convert into the input folder.

On macOS (in Terminal, run the commands):

chmod +x process_mp3_mac.sh
./process_mp3_mac.sh


On Windows:
Double-click process_mp3_windows.bat to run. -->


# MP3 Clean Tool

## 🇻🇳 Giới thiệu
Ứng dụng này giúp xử lý và làm sạch các tệp **MP3** nhằm loại bỏ dấu vết bản quyền hoặc thông tin nhúng.  
Công cụ sẽ:
- **Xóa metadata** (thông tin bản quyền, tác giả, album, ...).
- **Điều chỉnh ngẫu nhiên** tempo, cao độ (pitch) và âm lượng trong một khoảng nhỏ để tránh bị nhận diện trùng lặp.
- **Thêm lớp nhiễu nền rất nhỏ** để thay đổi đặc trưng âm thanh nhưng không ảnh hưởng nhiều đến trải nghiệm nghe.
- **Xuất file MP3 mới** với tên kèm timestamp vào thư mục `output`.

Ứng dụng hỗ trợ chạy trên cả **macOS** và **Windows**.

---

## 🇬🇧 Introduction
This application processes and cleans **MP3 files** to remove copyright traces and embedded metadata.  
The tool will:
- **Remove metadata** (copyright, artist, album info, etc.).
- **Randomly adjust** tempo, pitch, and volume within a safe range to reduce duplicate detection.
- **Add a very subtle noise layer** to slightly alter the audio fingerprint without noticeable changes to listening quality.
- **Export cleaned MP3 files** with a timestamped filename into the `output` folder.

Works on both **macOS** and **Windows**.

---

## 📂 Cấu trúc thư mục | Folder Structure
project/
├── input/ # Thư mục chứa file MP3 gốc | Original MP3 files
├── output/ # Thư mục chứa file MP3 sau xử lý | Processed MP3 files
├── ffmpeg # ffmpeg binary (đi kèm hoặc cài sẵn trong hệ thống)
├── ffmpeg.exe # ffmpeg binary (đi kèm hoặc cài sẵn trong hệ thống)
├── process_mp3_mac.sh
└── process_mp3_windows.bat

---

## ⚙️ Yêu cầu hệ thống | Requirements
- [ffmpeg](https://ffmpeg.org/)  
  - macOS/Linux: Có thể cài đặt qua `brew install ffmpeg` hoặc dùng file `ffmpeg` đi kèm.  
  - Windows: Dùng file `ffmpeg.exe` đi kèm hoặc tự cài đặt.  

---

## 🚀 Hướng dẫn sử dụng | Usage
### 🖥️ Trên macOS / Linux
1. Sao chép file MP3 bạn muốn xử lý vào thư mục `input/`.  
   *(Copy the MP3 files you want to process into the `input/` folder.)*  

2. Mở Terminal, cấp quyền thực thi cho script:  
   *(Open Terminal and grant execute permission to the script:)*  
   ```bash
   chmod +x process_mp3_mac.sh
   ./process_mp3_mac.sh

3. File kết quả sẽ nằm trong thư mục output/.
(The processed files will be saved in the output/ folder.)

### Trên Windows
1. Sao chép file MP3 bạn muốn xử lý vào thư mục `input/`.  
   *(Copy the MP3 files you want to process into the `input/` folder.)*  

2. Nhấp đúp chuột vào file:
    (Double-click the file to run:)
    process_mp3_windows.bat

3. File kết quả sẽ nằm trong thư mục output/.
(The processed files will be saved in the output/ folder.)
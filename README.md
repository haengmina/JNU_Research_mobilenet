# JNU Research: ZCU104 MobileNet Accelerator

**AI 가속기 연구 프로젝트**

본 저장소는 Xilinx ZCU104 MPSoC(Zynq UltraScale+) 베어메탈 환경에서 **MobileNetV1** 심층 신경망을 구동하기 위한 연구 및 구현 과정을 담고 있습니다.

---

## 📌 Project Overview (개요)

이 프로젝트의 목표는 운영체제(OS) 없이 동작하는 베어메탈(Baremetal) 환경에서 효율적인 CNN(Convolutional Neural Network) 추론 엔진을 구축하는 것입니다. 

특히 **MobileNetV1** 아키텍처의 핵심인 Depthwise Separable Convolution을 C/C++로 직접 구현하고, Vitis 2024.2 환경에서 최적화하여 하드웨어 가속기(HLS) 설계의 기준점(Golden Reference)을 확보하는 것을 1차 목표로 합니다.

### 🎯 Key Achievements (핵심 성과)
*   **8-bit Quantized Inference**: PyTorch로 학습된 모델을 8비트 정수(Int8)로 양자화하여 FPGA 보드 상에서 추론 성공.
*   **Custom Kernel Implementation**: `ref_kernels.c`를 통해 DWConv, PWConv, ReLU6, GAP, Softmax 연산을 직접 구현 및 검증.
*   **System Stabilization**: 
    *   Vitis 2024.2 호환성 확보 (`xiltimer` 마이그레이션).
    *   대용량 데이터 처리를 위한 메모리(Heap) 및 파일 시스템(FatFs LFN) 최적화.

---

## 📂 Directory Structure (디렉토리 구조)

| 폴더명 | 설명 |
| :--- | :--- |
| **`mobilenet/mobilenet_app`** | **[Core]** 실제 동작하는 메인 소스 코드 (`mobilenet_bm.cpp`) 및 연산 커널 (`ref_kernels.c`). |
| **`mobilenet/assets`** | SD 카드에 탑재될 자산 파일들 (양자화된 가중치 `.bin`, 라벨 `.txt`, 테스트 이미지 `.bmp`). |
| **`mobilenet/tools`** | PC용 학습 도구. PyTorch 모델 학습(`synth_digits_train.py`) 및 바이너리 추출(`export_bins.py`). |
| **`reports`** | 일일 연구 활동 보고서 및 상세 트러블슈팅 로그. |
| **`imgio`** | (Legacy) 초기 이미지 I/O 테스트용 프로젝트. |

---

## 🚀 Getting Started (실행 가이드)

### 1. Vitis 프로젝트 설정
1.  **Platform**: `zcu104_platform` (Standalone, Cortex-A53)
2.  **Application**: `mobilenet/mobilenet_app/src` 내의 소스 파일 추가.
3.  **BSP Configuration**:
    *   `xilffs`: **`use_lfn = 1`** (긴 파일 이름 지원 필수)
    *   `xiltimer`: 활성화 (시간 측정용)
4.  **Linker Script (`lscript.ld`)**:
    *   **Heap Size**: 최소 **1MB (`0x100000`)** 이상 설정 (기본 2KB 불가).

### 2. SD 카드 구성 (`0:/`)
SD 카드의 루트 경로에 `assets` 폴더를 통째로 복사합니다.

```text
0:/
└── assets/
    ├── dw3x3_c3.bin        (Depthwise 가중치)
    ├── pw1x1_c10x3.bin     (Pointwise 가중치)
    ├── labels.txt          (클래스 라벨)
    └── samples/
        └── digit_1.bmp     (테스트 이미지)
```

---

## 🛠️ Troubleshooting & Issues (문제 해결)

연구 과정에서 해결된 주요 기술적 이슈들입니다. 상세 내용은 `reports/` 폴더를 참고하세요.

### 1. 라이브러리 호환성 (`fatal error: xtime_l.h`)
*   **원인**: Vitis 2024.2부터 아키텍처 종속적인 `xtime_l.h` 경로가 변경됨.
*   **해결**: 표준화된 **`xiltimer.h`** 라이브러리로 코드 마이그레이션 완료.

### 2. 런타임 메모리 오류 (`std::bad_alloc`)
*   **원인**: 추론용 대용량 버퍼(`std::vector`) 할당 시 Heap 메모리 부족.
*   **해결**: 링커 스크립트(`lscript.ld`)에서 Heap Size를 2KB → **1MB**로 대폭 확장.

### 3. 파일 로딩 실패 (Error 6: FR_INVALID_NAME)
*   **원인**: 8.3 형식을 초과하는 긴 파일명(`pw1x1_c10x3.bin`) 인식 불가.
*   **해결**: BSP 설정에서 `xilffs` 라이브러리의 **Long File Name (LFN)** 옵션 활성화.

### 4. 추론 정확도 이슈
*   **원인**: Global Average Pooling(GAP)이 연산 완료 전 호출되거나, Zero-point(영점) 누락.
*   **해결**: 연산 파이프라인 순서 재배치 및 `ref_kernels.c` 내 수학적 오류(음수 보존 로직) 수정.

---

## 📅 Research Roadmap (연구 로드맵)

- **Stage 1: 베어메탈 구현 (Baremetal Implementation)**
    - SD 카드 I/O 및 이미지 전처리 파이프라인 구축.
    - MobileNetV1 연산 커널(C/C++) 구현 및 검증.
    - 보드 상에서의 End-to-End 추론 성공.

- **Stage 2: 성능 최적화 (Performance Profiling)**
    - 레이어별 수행 시간 정밀 측정.
    - 병목 구간(Bottleneck) 분석.

- **Stage 3: 하드웨어 가속기 설계 (HLS Accelerator)**
    - `dwconv`, `pwconv` 연산의 HLS IP 변환.
    - PL(Programmable Logic) 영역으로 연산 오프로딩(Offloading).

---

**Researcher**: Haengmin Lee  
**Institution**: Chonnam National University (JNU)

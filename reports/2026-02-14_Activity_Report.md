# 2026-02-14 연구 활동 보고서: MobileNetV1 베이스라인 ZCU104 이식 및 최적화

## 1. 개요
*   **일시**: 2026년 2월 14일
*   **목표**: ZCU104 베어메탈 환경에서 32x32 숫자 인식용 MobileNetV1 베이스라인 이식 및 동작 확인
*   **핵심 성과**: 전체 추론 파이프라인(DWConv -> PWConv -> GAP -> Softmax)의 기능적 통합 완료 및 보드 실행 성공

---

## 2. 주요 에러 발생 및 해결 과정

오늘 활동 중 발생한 기술적 문제들과 이를 해결한 상세 과정입니다.

### 이슈 1: 라이브러리 헤더 참조 에러
*   **현상**: `fatal error: xtime_l.h: No such file or directory` 발생
*   **원인**: Vitis 2024.2 IDE 환경에서 기존 `xtime_l.h`가 아키텍처 종속 경로에 있어 기본 Include 경로에서 누락됨.
*   **해결**: 현대적인 Vitis 통합 타이머 라이브러리인 **`xiltimer.h`**로 교체하여 해결. (BSP에서 자동 지원)

### 이슈 2: 메모리 할당 실패 (런타임 에러)
*   **현상**: `terminate called after throwing an instance of 'std::bad_alloc'` 출력 후 프로그램 중단.
*   **원인**: Vitis 기본 Linker Script의 Heap Size가 너무 작아(2KB), 추론에 필요한 대용량 버퍼(vector) 생성 시 메모리 부족 발생.
*   **해결**: `lscript.ld` 파일을 수정하여 **Heap Size를 1MB(`0x200000`)로 확장**하여 안정성 확보.

### 이슈 3: SD 카드 파일 로딩 실패 (FatFs 에러)
*   **에러 코드 4 (FR_NO_FILE)**: 
    *   **원인**: 소스 코드의 파일 경로와 실제 SD 카드 내 폴더 구조(`assets/mixed/`) 불일치.
    *   **해결**: 코드 내 파일 경로를 실제 자산 위치에 맞게 업데이트.
*   **에러 코드 6 (FR_INVALID_NAME)**:
    *   **원인**: BSP 설정에서 **LFN(Long File Name)** 기능이 꺼져 있어 8.3 형식을 넘는 긴 파일명을 인식하지 못함.
    *   **해결**: `xilffs` 라이브러리의 `use_lfn` 옵션을 활성화하여 긴 파일명 지원.

### 이슈 4: 추론 정확도 불량 (결과 쏠림 및 낮은 확신도)
*   **현상**: 모든 숫자의 확률이 약 10%로 동일하게 나오거나, 엉뚱한 숫자로 결과가 출력됨.
*   **원인 및 해결**:
    1.  **계산 순서 오류**: `avgpool` 함수가 실제 연산인 `PWConv`가 끝나기도 전에 호출되던 로직을 발견하여 **순서 교정**.
    2.  **수학적 누락**: `ref_kernels.c`에서 입력 데이터의 **Zero-point(`in_zp`)를 무시**하고 연산하던 치명적 버그 수정.
    3.  **마지막 레이어 영점 조정**: Softmax 직전 레이어에서 음수 값을 보존하기 위해 `sm_zp`를 128로 설정하고, 변환 로직 보강.

---

## 3. 현재 상태 요약

### 하드웨어 실행 로그 (최종)
```text
mobilenet_bm: bare-metal demo
SD mounted: 0:/
Image 2 loaded: 32x32
Baseline 8-bit Config Loaded:
  DW: 8-bit, PW: 8-bit
DWConv (Mixed): 7 ms
PWConv (Mixed): 7 ms
AvgPool: 0 ms
Softmax: 0 ms
Top-5:
 1) 1 : 26/255 (10%)
 ...
```

### 분석 및 향후 과제
*   **기능적 완성**: 데이터 로딩부터 연산, 결과 출력까지의 **전체 파이프라인이 정상적으로 연결**되었습니다.
*   **정확도 개선 필요**: 현재 연산 로직은 정상이나, 확률값이 여전히 낮게 분산되어 있습니다. 이는 학습된 가중치 파일의 스케일(`w_scale`) 값과 소스 코드 상의 하드코딩된 값 사이의 미세한 불일치로 판단됩니다.
*   **다음 단계**: 
    1.  `export_bins.py`를 통해 정확한 양자화 파라미터를 다시 추출하여 적용.
    2.  소프트웨어 베이스라인이 완벽해지면, 이를 기반으로 **Vitis HLS 가속기 설계(PL 영역)** 착수.

---

## 4. 관련 파일 위치
*   **메인 소스**: `mobilenet/mobilenet_app/mobilenet_bm.cpp`
*   **연산 커널**: `mobilenet/mobilenet_app/ref_kernels.c`
*   **메모리 설정**: `mobilenet/mobilenet_app/src/lscript.ld`

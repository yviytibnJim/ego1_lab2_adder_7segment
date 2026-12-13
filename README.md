# EGO1 Lab 2：4-bit Binary 轉十進位顯示與 4-bit 加法器（Part a / b / c）

本專案為 **EGO1（Xilinx Artix-7 `xc7a35tcsg324-1`）** FPGA 開發板之組合邏輯實作，於 **Vivado 2019.1** 中使用純 `XUP_LIB` 元件完成三個子題（Part a、Part b、Part c），均附有完整 Block Design、Tcl 自動建置腳本、腳位約束檔、Testbench 與已編譯之 `.bit` 燒錄檔。

## 實作內容總覽

| 子題 | Block Design | 功能說明 | 預編譯燒錄檔 |
| :--- | :--- | :--- | :--- |
| **Part a** | `part_a` | 4-bit Binary（`v3..v0`，`0`～`15`）轉雙位數七段顯示器（`HEX1` 十位、`HEX0` 個位） | `part_a.bit` |
| **Part b** | `part_b` | 4-bit Ripple-Carry Adder（`sw[3:0] + sw[7:4] + cin` → 5-bit Sum 顯示於 `LD1_0`～`LD1_4`，開關狀態顯示於 `LD2_0`～`LD2_7`） | `part_b.bit` |
| **Part c** | `part_c` | 4-bit 加法器 + Double Dabble（5-bit Binary 轉 BCD）+ 雙位數七段顯示（`00`～`31`） | `part_c.bit` |

---

## 檔案清單

- `lab2.xpr` / `lab2.srcs/`：Vivado 2019.1 專案與三組 Block Design 原始設計檔。
- `create_all.tcl` / `create_part_a.tcl` / `create_part_b.tcl` / `create_part_c.tcl`：自動建立各子題 Block Design 之 Tcl 腳本。
- `use_part_a.tcl` / `use_part_b.tcl` / `use_part_c.tcl`：快速切換 Top Module 與對應 `.xdc` 腳位約束之 Tcl 腳本。
- `build_all.tcl` / `build_all_bits.tcl` / `rebuild_part_c.tcl`：批次建置與產生所有 Bitstream 腳本。
- `part_a.xdc`、`part_b.xdc`、`part_c.xdc`：EGO1 腳位約束檔。
- `part_a_tb.v`、`part_b_tb.v`、`part_c_tb.v`：各子題驗證用 Testbench。
- `part_a.bit`、`part_b.bit`、`part_c.bit`：可直接燒錄至 EGO1 之 Bitstream。

---

## EGO1 實體操作對照

### Part a（4-bit Binary → `00`～`15`）
- **輸入**：`v0`～`v3`（撥碼開關 `R1`、`N4`、`M4`、`R2`，由右至左）
- **輸出**：`HEX1`（十位 `d1`，位選 `H1`）、`HEX0`（個位 `d0`，位選 `G6`）

### Part b（4-bit Ripple-Carry Adder）
- **輸入**：被加數 `sw0`～`sw3`（`R1`、`N4`、`M4`、`R2`）、加數 `sw4`～`sw7`（`P2`、`P3`、`P4`、`P5`）、進位輸入 `cin`（`T5`）
- **輸出**：5-bit 和 `s0`～`s3`、`cout` 顯示於 `LD1_0`～`LD1_4`（`K3`、`M1`、`L1`、`K6`、`J5`）；輸入開關狀態同步映射至 `LD2_0`～`LD2_7`

### Part c（4-bit 加法器 → 十進位 `00`～`31`）
- **輸入**：`sw0`～`sw3`（A，`0`～`15`）、`sw4`～`sw7`（B，`0`～`15`）、`cin`（`T5`）
- **輸出**：`HEX1`（十位 `0`～`3`，位選 `H1`）、`HEX0`（個位 `0`～`9`，位選 `G6`）

---

## 在 Vivado 2019.1 切換與燒錄

1. 開啟 `lab2.xpr`（建議放置於純英文路徑，並確認 `XUP_LIB` IP Repository 設定正確）。
2. 在 Vivado **Tcl Console** 中可依需求切換目前啟用的子題（請將路徑調整為你的專案位置）：
   ```tcl
   source "use_part_a.tcl"   # 切換至 Part a
   source "use_part_b.tcl"   # 切換至 Part b
   source "use_part_c.tcl"   # 切換至 Part c
   ```
3. 若要直接燒錄測試，開啟 **Hardware Manager → Auto Connect → Program Device**，選擇對應的 `part_a.bit`、`part_b.bit` 或 `part_c.bit` 即可。

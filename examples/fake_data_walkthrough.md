# Walkthrough: From Fake Data to Polished Section

> A complete example using made-up but realistic chem-eng data, showing what each phase looks like in practice. Read this to see what to expect.

**The fake project**: A PhD student studies "PEASCN as a dual-functional additive for wide-bandgap perovskite solar cells." This example uses fabricated data — do not cite.

---

## Phase 1 — Research direction (excerpt)

```
You: 我想做 wide-bandgap perovskite 的 stability，主要是 halide 
     segregation 的問題。我有 in-situ PL 的數據。

Prof: 好，我用 chieh-ting-lin 跑你。

      Q1: 你想解決的具體現象是什麼？wide-bandgap perovskite 
      stability 太大了——你最想理解的是哪一個機制？

You: 就是 light-induced halide segregation。光照下會看到 
     I-rich domain 形成，PL 紅移。

Prof: 好，這個聚焦得很清楚。

      Q2: 已知 vs 未知的邊界？大家知道 segregation 會發生，
      但你想理解的是什麼？

You: 大家知道有 segregation，但用 surface passivator 解決會
     損失 Jsc，用 SCN- 之類的 pseudohalide 解決介面又沒覆蓋好。
     沒人能同時解決兩個問題。

Prof: 那你想怎麼做？

You: 我用 PEASCN，PEA+ 做表面，SCN- 抑制 vacancy。

Prof: 嗯，這個 dual-mechanism story 比單獨用任一種都聰明。
      Q3: 跟現有 3-5 篇關鍵文獻的差異？比如 Tong 2019、Wu 2020、
      Park 2022 都做過 SCN-，你跟他們差在哪？

You: ...嗯，我要去查一下。

Prof: 沒問題，我們先標記 Q3 待補。跑完 Phase 2 再回來補答。
      
      Q4: 你的證據鏈夠不夠？至少要 3 種 cross-confirmation。
      你目前有哪些？

You: in-situ PL、TRPL、PLQY。

Prof: 都是 photophysics 訊號。要確認 PEA+ binding，建議補 
      DFT 或 GIWAXS（看 surface phase）。這是你問 Q3 找文獻
      時要注意有沒有方法論可以借的。

      Q5: 預期的最小可發表單位長什麼樣？

You: 大概 5 張 figure：device J-V、SEM/AFM、PL 系列、in-situ PL、
     stability test。

Prof: 缺 mechanism schematic。Lin 風格的論文一定會有一張 
      multi-stage 機制圖。你寫到 Block 4 時要回來補。
      
      Q6: 失敗了會學到什麼？如果 PEA+ 沒有 binding 到 (001) 面，
      反例會告訴你什麼？

You: 那大概代表 PEASCN 的效果是純 SCN- 抑制 vacancy 來的，
     PEA+ 只是 spectator。如果 GIWAXS 看不到 PEA-rich 表面，
     就是這個情況。

Prof: 很好，這是真正的科學思考——你已經想過反例。

      ── 總結 ──
      研究問題：wide-bandgap perovskite 的 light-induced 
                halide segregation 抑制
      已知 vs 未知：trade-off 問題（passivator vs pseudohalide）
      你的角度：PEA+/SCN- dual function（待 Phase 2 確認 differentiator）
      證據鏈：3 種 photophysics + 缺 GIWAXS / DFT
      最小可發表單位：5 figures（缺 mechanism schematic）
      反例：PEA+ binding GIWAXS 沒看到 → 純 SCN- 效應

      建議：先跑 Phase 2 找 3-5 篇 closest competitors，
            確認 differentiator 站得住腳。
```

---

## Phase 2 — Literature search (excerpt)

```
Prof: 我幫你把方向轉成 3 組關鍵字搜尋：

      [1] english_broad: PEASCN wide-bandgap perovskite stability
      [2] english_narrow: dual-functional additive halide segregation passivation
      [3] chinese_optional: 寬能隙 鈣鈦礦 鹵化物 偏析 鈍化

      要加什麼嗎？

You: 加一組 "phenethylammonium thiocyanate"，更精準。

Prof: 好，加了。我跑 Semantic Scholar...

      [Search runs internally via chem-paper-search]
      [Library builds via chem-nlm-helper]
      
      找到 18 篇符合的，下面是 triage：

      🔴 必讀（4 篇，直接競爭者）：
        1. Tong 2019 — SCN- additive for narrow gap (Nature, 800 cites)
        2. Wu 2020 — guanidinium for Sn-Pb (JACS, 250 cites)
        3. Park 2022 — PEA passivation for wide gap (Adv. Mater., 180 cites)
        4. Kim 2024 — dual additive concept (JACS, 45 cites)
      
      🟡 參考（9 篇，方法 / 數據比對用）
      ⚪ 可略（5 篇，相關但離你方向遠）

      Gap report：
      
      已耕耘的：SCN- + Pb perovskite（已多人做）
      已耕耘的：PEA+ surface 鈍化（Park 等做過）
      
      缺口：PEA+ 和 SCN- 同時用、機制分離報告，目前只有 
            Kim 2024 一篇但他用的是 different cation（GA+）。
            你的 differentiator 站得住。

      ⚠️ 警告：Kim 2024 是直接競爭者，必讀。
      
      下一步建議：先讀 Park 2022（你的方法借鑑點）
                + Kim 2024（差異化檢驗點）
                + Tong 2019（領域根基）
```

---

## Phase 3 — Writing (Mode A excerpt)

```
You: OK 我要寫 Results Block 3 的 in-situ PL 那段。

Prof: 好，先告訴我你想表達什麼？

You: 0% PEASCN 樣品光照 30 分鐘後 PL peak 從 740 紅移到 765 nm，
     2% PEASCN 只紅移 2 nm。所以 PEASCN 抑制 segregation。

Prof: 好，先寫一段試試。記得 4-step diamond。

You: [draft]
     We performed in-situ PL measurements under continuous 1 sun 
     illumination. The 0% PEASCN film showed significant red-shift 
     after 30 minutes, while the 2% PEASCN film showed minimal 
     changes. This confirms that PEASCN suppresses halide segregation. 
     This is a comprehensive demonstration of the dual-function effect.

Prof: 我們逐項看：
     
     Layer 1 (structure): ⚠️ 4-step 不完整
       ① Question: ✅ 「To investigate whether...」開場好
       ② Data: ❌ "significant red-shift" 沒數字
       ③ Mechanism: ⚠️ "confirms that suppresses" 太肯定
       ④ Significance: ❌ "comprehensive demonstration" 是空話
     
     DNA Rule 3 (numbers): ❌ 沒給 740→765, 740→742 等具體數字
     DNA Rule 4 (hedging): ⚠️ "confirms" 對 in-situ PL 結果太強，
                          建議 "indicates" or "suggests"
     DNA Rule 8 (anti-AI): ❌ "comprehensive" Tier 2 hit
     
     Top 修改建議：
     1. 加數字：740 → 765 nm, 740 → 742 nm（PL peak）, 60% intensity drop
     2. 把 "confirms" 改成 "indicates"
     3. 把空話結尾換成意義句：「This wavelength stability is 
        consistent with maintained iodide-bromide composition.」
     4. 刪掉 "comprehensive demonstration"

You: [revised]
     To assess whether PEASCN suppresses light-induced halide 
     segregation, we monitored the PL spectra under continuous 
     1 sun illumination (Figure 3a). The PL peak of the 0% PEASCN 
     film red-shifts from 740 to 765 nm with a 60% intensity drop 
     after 30 min, consistent with the formation of I-rich domains. 
     In strong contrast, the 2% PEASCN film shows a peak shift of 
     only 2 nm and a 15% intensity reduction, indicating substantially 
     suppressed halide migration. This wavelength stability suggests 
     that PEASCN restricts halide ion mobility under photoexcitation, 
     a critical requirement for stable wide-bandgap operation.

Prof: 大幅進步。再過一輪：
     
     Layer 1: ✅ 4-step 完整
     DNA 3: ✅ 所有數字精度一致
     DNA 4: ✅ "indicating" 和 "suggests" 用得對
     DNA 6: ✅ "In strong contrast" 用得好
     DNA 8: ✅ 沒有 anti-AI 詞
     DNA 9: ✅ 結尾是意義句（不是 Pattern A/B/C 但 OK）
     
     Pass。下一段。
```

---

## Phase 4 — Final scoring (excerpt)

```
Prof: 你貼的整個 Results 段我審完了，總分如下：

      Total: 82 / 100 — Very Good (Adv. Mater. tier)

      Per-dimension:
      1. Originality:        18/20 — 強。PEA/SCN dual-function 是真正的 novel angle
      2. Evidence:           17/20 — in-situ PL + TRPL + PLQY cross-confirm 漂亮
                                       但缺 GIWAXS 確認 PEA+ surface binding
      3. Data precision:     14/15 — 基本都有數字，2 處小瑕疵
      4. Structure:          13/15 — 缺 mechanism schematic block 完整版
      5. Citation:           12/15 — 1 處 [12, 14, 17] dump
      6. Language purity:    8/15  — 4 處 anti-AI 詞、whilst/while 不一致
      
      Top 3 fixes (cost × impact):
      
      1. [+5 pts, 30 min] 替換 4 處 anti-AI 詞 + 統一 whilst (Dim 6)
      2. [+2 pts, 60 min] Block 4 補完整 mechanism schematic + La Mer 模型錨 (Dim 4)
      3. [+2 pts, 15 min] 替換 [12, 14, 17] 為 narrative citation (Dim 5)
      
      改完預估：82 → 91 (Outstanding tier，可投 JACS / Adv. Mater.)
      
      你的 evidence chain (17/20) 很扎實——尤其 in-situ PL → 
      stability test 的因果鏈清楚。低分集中在語言純度，那是
      機械可以一次修完的部分。Top 3 跑完 1.5 小時內可以從 
      82 拉到 91。值得做。
```

---

## What this walkthrough doesn't show

- The Phase 2 NotebookLM 4-question per-paper summaries (long)
- The full Top 3 patch suggestions with line numbers
- The back-and-forth in Mode A for paragraphs 2-5
- Mode B and Mode C in action

For those, see the actual conversation traces in `examples/sample_grading_report.md`.

---

## Try it yourself

If you want to validate the workflow before using real data:
1. Use this fake project as your "research"
2. Run paper-mentor against it
3. Compare your conversation to this walkthrough
4. The professor's responses should match in structure, not wording

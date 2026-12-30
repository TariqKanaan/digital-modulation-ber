# محاكي معدل خطأ البتات للتعديل الرقمي · Digital Modulation BER Simulator

[English](#english)

<div dir="rtl">

مشروع تعليمي بلغة MATLAB / GNU Octave يقارن أداء BPSK وQPSK و16-QAM عبر قناة AWGN وقناة خفوت رايلي المسطحة، ويطابق نتائج محاكاة مونت كارلو مع المعادلات النظرية. لا يحتاج إلى أي حزم إضافية.

## أهداف التعلم

- فهم ترميز غراي ومخططات الكوكبة.
- تقدير معدل خطأ البتات بمحاكاة مونت كارلو ومقارنته بالنظرية.
- المقارنة بين كفاءة الطيف وكفاءة القدرة.
- إدراك أثر الخفوت في أداء الوصلة.

## طريقة التشغيل

من مجلد المشروع نفّذ `test_modem` للتحقق من صحة الدوال، ثم `main` للمحاكاة. تُحفظ الرسومات في `figures/` والأرقام في `results/ber_results.csv`.

## تمارين مقترحة للطلبة

1. أضف تعديل 8-PSK أو 64-QAM.
2. استبدل ترميز غراي بالترميز الثنائي العادي وقارن النتائج.
3. أضف خطأً في تقدير القناة عند المستقبِل.
4. استخدم هوائيين في الاستقبال مع الدمج الأقصى للنسبة (MRC).

</div>

---

<a id="english"></a>

## English

A MATLAB / GNU Octave teaching project comparing BPSK, QPSK and 16-QAM over AWGN and flat Rayleigh fading, with Monte Carlo results checked against closed-form theory. No toolboxes are needed.

**Learning objectives:** Gray coding and constellations, Monte Carlo BER estimation, the trade-off between spectral and power efficiency, and the effect of fading.

**Run:** from the project folder execute `test_modem`, then `main`.

## النظرية · Theory

Here $\gamma = E_b/N_0$ and $Q(\cdot)$ is the Gaussian tail function.

| Case | Bit error rate |
|---|---|
| BPSK, QPSK (AWGN) | $Q(\sqrt{2\gamma})$ |
| 16-QAM (AWGN) | $\tfrac34 Q(\sqrt{0.8\gamma}) + \tfrac12 Q(\sqrt{7.2\gamma}) - \tfrac14 Q(\sqrt{20\gamma})$ |
| BPSK, QPSK (Rayleigh) | $\tfrac12\left(1-\sqrt{\gamma/(1+\gamma)}\right)$ |
| 16-QAM (Rayleigh) | average of the AWGN expression over $\lvert h\rvert^2$ |

## النتائج · Results

**Required E<sub>b</sub>/N<sub>0</sub> (dB) for BER = 10<sup>-3</sup>, from theory**

| Modulation | Bits/symbol | AWGN | Rayleigh |
|---|---|---|---|
| BPSK | 1 | 6.8 | 24.0 |
| QPSK | 2 | 6.8 | 24.0 |
| 16QAM | 4 | 10.5 | 26.9 |

**Simulation against theory** (one run in GNU Octave with a fixed seed)

| Channel | Modulation | E<sub>b</sub>/N<sub>0</sub> (dB) | Simulated | Theory |
|---|---|---|---|---|
| AWGN | BPSK | 8 | 1.91e-04 | 1.91e-04 |
| AWGN | QPSK | 8 | 1.82e-04 | 1.91e-04 |
| AWGN | 16QAM | 8 | 9.27e-03 | 9.25e-03 |
| RAYLEIGH | BPSK | 20 | 2.31e-03 | 2.48e-03 |
| RAYLEIGH | QPSK | 20 | 2.60e-03 | 2.48e-03 |
| RAYLEIGH | 16QAM | 20 | 4.90e-03 | 4.89e-03 |

The BPSK and QPSK curves overlap because they have the same bit error rate. The AWGN points at 10 dB for BPSK and QPSK rest on fewer than 100 errors, so they are less precise.

![Constellations](figures/1_constellations.png)
![BER over AWGN](figures/2_ber_awgn.png)
![BER over Rayleigh](figures/3_ber_rayleigh.png)

## Assumptions · الافتراضات

One sample per symbol, perfect synchronisation, and perfect channel knowledge at the receiver. Fading is independent from symbol to symbol.

## Author · المؤلف

د. طارق كنعان · Dr. Tariq Kanaan

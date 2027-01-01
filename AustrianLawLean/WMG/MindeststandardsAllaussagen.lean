import AustrianLawLean.WMG.Mindeststandards

/-!
# Allaussagen zu den Mindeststandards der Wiener Mindestsicherung (Ergänzung zu `WMG/Mindeststandards.lean`)

Fassung: wie `WMG/Mindeststandards.lean` (RIS, geltende Fassung am 4. Dezember 2026; WMG § 4 `LWI40012397`, § 8 `LWI40017903`,
WMG-VO 2026 Art. 1 § 1 `LWI40017914`; die Wortlaute stehen im Kopf von `WMG/Mindeststandards.lean`). Dieses Modul fügt **nur Sätze** hinzu und
ändert keine Definition. `Mindeststandards` prüft die neun Beträge der Verordnung und einzelne Einkommen mit `decide`; hier stehen Aussagen
**für alle Einkommen, alle Mindeststandards und alle Konstellationen**.

Wortlaut, auf den sich die Sätze beziehen: § 4 Abs 2 WMG: „Ein Anspruch auf Mindestsicherung des Lebensunterhalts und Wohnbedarfs einschließlich
Mietbeihilfe besteht ab einem errechneten Mindestbetrag von fünf Euro monatlich.“ § 8 Abs 2 Z 1 und 2 WMG: „100 vH des Ausgleichszulagenrichtsatzes“
für Alleinstehende (Z 1 lit a), für Personen in einer Bedarfsgemeinschaft 70 vH des Werts nach Z 1 (Z 2 lit a, Wortlaut im Kopf von `WMG/Mindeststandards.lean`).

## Was bewiesen ist (Aussagen mit `∀`, außer `paar_zusammen_140_prozent`, das nur die Beträge der Verordnung 2026 rechnet; Beispiele stehen bei den Sätzen und in den Fragen)

* **Einkommensgrenze:** Die Monatsleistung ist genau dann positiv, wenn das Einkommen den Mindeststandard um mindestens fünf Euro unterschreitet
  (`monatsleistung_pos_gdw`); ist sie positiv, so ergänzt sie das Einkommen genau auf den Mindeststandard (`monatsleistung_ergaenzt_auf_mindeststandard`).
* **Fünf-Euro-Klippe:** Beim Einkommen `ms - 500` sind es genau fünf Euro, ein Cent mehr Einkommen nimmt die ganze Leistung (`monatsleistung_klippe`). Das Gesamteinkommen
  (Einkommen plus Leistung) bleibt deshalb nie mehr als 4,99 Euro unter dem Mindeststandard (`gesamteinkommen_hoechstens_499_darunter`, beide Enden erreicht); an der Klippe fällt es sogar um 4,99 Euro (`gesamteinkommen_sprung_an_der_klippe`).
* **Rundung:** Die kaufmännische Rundung des Modells (`Mindeststandards.rund`) liegt höchstens einen halben Cent über dem exakten Promilleanteil und weniger als einen halben Cent darunter
  (`rund_scharf`; der halbe Cent nach oben wird erreicht, etwa bei 500 Promille von 1 229,89 Euro) und ist in beiden Argumenten monoton (`rund_monoton`).
* **Reihenfolge der Konstellationen:** Kein Mindeststandard der Verordnung liegt über dem Wert nach Z 1; er erreicht ihn genau bei 1000 Promille
  (`vo2026_hoechstens_wert_z1`); je höher der Promillesatz, desto nie weniger Euro (`vo2026_monoton_im_promillesatz`). Zwei Beträge zu 70 vH sind für jede Basis 140 vH bis auf einen Cent (`zweimal_siebzig_prozent`); für die Beträge der Verordnung 2026 heißt das: ein Paar erhält zusammen 140 % des Werts
  nach Z 1 (`paar_zusammen_140_prozent`, nur diese Konstanten).

Die Sätze mit `vo2026` gelten für die Beträge 2026; die Beträge 2027 prüft `Mindeststandards.vo2027_stimmt_mit_prozentsaetzen`.
Die Sätze für alle Mindeststandards gelten für jedes Jahr.

## Rechtsprechung

Keine eigene. Abfragen und Ergebnis stehen im Kopf von `WMG/Mindeststandards.lean`. Die Sätze dieses Moduls sind Aussagen über das Modell (Rechnung in Cent),
keine Rechtsprechungssätze.

## Befunde

Alle Befunde gelten für `Mindeststandards.monatsleistung`, also **ohne Mietbeihilfe** und ohne Anrechnungsregeln; mit Mietbeihilfe kann das Ergebnis im Fenster unter fünf Euro
offen sein (`WMG.Gesamtleistung.offen_gdw`).

* **Die Fünf-Euro-Grenze ist eine Klippe, keine Schwelle mit Übergang** (`monatsleistung_klippe`): Für eine alleinstehende Person ab 25 (122 989 Cent) bekommt sie bei 1 224,89 Euro
  Einkommen 5,00 Euro, bei 1 224,90 Euro nichts. Das folgt aus dem Wortlaut „ab einem errechneten Mindestbetrag von fünf Euro“ (Lesart: der errechnete Betrag ist Mindeststandard minus
  Einkommen). Gesamteinkommen und Leistung zusammen sind in diesem Fall um 4,99 Euro niedriger als der Mindeststandard (`gesamteinkommen_hoechstens_499_darunter`).
* **Mehr Einkommen kann weniger Geld bedeuten** (`gesamteinkommen_sprung_an_der_klippe`): Ohne Mietbeihilfe sind Einkommen plus Leistung bis zur Grenze konstant der Mindeststandard und
  fallen an der Klippe um 4,99 Euro, bevor sie mit dem Einkommen wieder steigen. Mit Mietbeihilfe ist das Ergebnis im Fenster unter fünf Euro nicht entschieden (`WMG.Gesamtleistung.offen_gdw`); die Sätze hier sagen darüber nichts.
* **Die Rundung ist keine Quelle von Abweichungen über einen halben Cent** (`rund_scharf`): Die Beträge der Verordnung sind die auf ganze Cent gerundeten Promilleanteile; das Gesetz
  selbst sagt zur Rundung nichts, die Verordnung nennt nur die Beträge (`Mindeststandards.vo2026_stimmt_mit_prozentsaetzen` prüft sie für die neun Konstellationen).
* **Ein Paar bekommt zusammen 140 % des Werts nach Z 1** (`paar_zusammen_140_prozent`): zwei Beträge zu je 70 % (860,92 Euro, zusammen 1 721,84 Euro, bis auf einen Cent Rundung 140 % von 1 229,89 Euro) gegenüber 1 229,89 Euro für
  eine alleinstehende Person. Aussage über die Beträge, nicht über die Zurechnung zur Bedarfsgemeinschaft (nicht modelliert).

## Nicht modelliert

* Alles, was in `WMG/Mindeststandards.lean` unter »Nicht modelliert« steht (Zurechnung zur Bedarfsgemeinschaft, Sonderzahlungen, stationäre Betreuung, Kürzungen nach § 14, Taschengeld).
* Der Zuschlag für den Behindertenpass (§ 8 Abs 5) in den Sätzen über die Klippe: `monatsleistung` rechnet mit dem Mindeststandard, den der Aufrufer übergibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 2, § 8 Abs 2 WMG, WMG-VO 2026 | `monatsleistung_pos_gdw`, `monatsleistung_klippe`, `gesamteinkommen_sprung_an_der_klippe`, `rund_scharf`, `vo2026_monoton_im_promillesatz`

namespace AustrianLawLean.WMG.MindeststandardsAllaussagen

open AustrianLawLean.WMG.Mindeststandards

/-- **Rundung scharf:** Für jede Basis und jeden Promillesatz weicht das gerundete Ergebnis vom exakten Anteil (`basis * promille / 1000`) um höchstens einen halben
    Cent ab, nach oben um höchstens einen halben (inklusive), nach unten um weniger als einen halben Cent. Satz über `Mindeststandards.rund` (kaufmännische Rundung ist
    eine Lesart des Moduls; das Gesetz nennt die Rundung nicht). -/
theorem rund_scharf (basis promille : Nat) :
    1000 * rund basis promille ≤ basis * promille + 500 ∧ basis * promille < 1000 * rund basis promille + 500 := by
  unfold rund
  generalize basis * promille = x
  omega

/-- Beispiel zu `rund_scharf`: 1 229,89 Euro mal 700 Promille sind 86 092 300 Tausendstel Cent; gerundet 86 092 Cent (die Verordnung nennt 860,92 Euro). -/
example : rund 122989 700 = 86092 ∧ 1000 * 86092 ≤ 122989 * 700 + 500 ∧ 122989 * 700 < 1000 * 86092 + 500 := by
  decide

/-- Beispiel zum halben Cent nach oben: 500 Promille von 1 229,89 Euro sind genau 61 494,5 Cent, gerundet 61 495 Cent (halbe Cent aufwärts, `1000 * 61495 = 122989 * 500 + 500`). -/
example : rund 122989 500 = 61495 ∧ 1000 * 61495 = 122989 * 500 + 500 := by decide

/-- **Rundung monoton:** Eine größere Basis und ein größerer Promillesatz geben nie einen kleineren gerundeten Betrag. -/
theorem rund_monoton {b b' p p' : Nat} (hb : b ≤ b') (hp : p ≤ p') : rund b p ≤ rund b' p' := by
  unfold rund
  have h : b * p ≤ b' * p' := Nat.mul_le_mul hb hp
  omega

/-- Beispiel zu `rund_monoton`: 750 Promille von 1 229,89 Euro sind nicht weniger als 700 Promille davon. -/
example : rund 122989 700 ≤ rund 122989 750 := rund_monoton (Nat.le_refl _) (by decide)

/-- **Einkommensgrenze** (§ 4 Abs 2 WMG, Lesart: errechneter Mindestbetrag ist Mindeststandard minus Einkommen): Die Monatsleistung ist genau dann positiv, wenn das Einkommen
    um mindestens fünf Euro (500 Cent) unter dem Mindeststandard liegt. -/
theorem monatsleistung_pos_gdw (ms e : Nat) : 0 < monatsleistung ms e ↔ e + 500 ≤ ms := by
  unfold monatsleistung
  split <;> omega

/-- Beispiel zu `monatsleistung_pos_gdw` (Alleinstehende, 122 989 Cent): Bis 1 224,89 Euro Einkommen gibt es Leistung, ab 1 224,90 Euro nicht. -/
example : 0 < monatsleistung (vo2026 .alleinstehend) 122489 ∧ ¬ 0 < monatsleistung (vo2026 .alleinstehend) 122490 := by
  decide

/-- **Ergänzung auf den Mindeststandard:** Ist die Leistung positiv, so ergibt Einkommen plus Leistung genau den Mindeststandard (nicht mehr, nicht weniger). -/
theorem monatsleistung_ergaenzt_auf_mindeststandard (ms e : Nat) (h : 0 < monatsleistung ms e) :
    e + monatsleistung ms e = ms := by
  unfold monatsleistung at h ⊢
  by_cases hc : 500 ≤ ms - e
  · simp only [hc, ite_true]; omega
  · simp only [hc, ite_false] at h; omega

/-- Beispiel: 1 000 Euro Einkommen und 229,89 Euro Leistung ergeben 1 229,89 Euro. -/
example : 100000 + monatsleistung (vo2026 .alleinstehend) 100000 = vo2026 .alleinstehend := by decide

/-- **Fünf-Euro-Klippe, beide Seiten:** Beim Einkommen `ms - 500` beträgt die Leistung genau 500 Cent, beim Einkommen `ms - 499` (einen Cent mehr) null.
    Voraussetzung: der Mindeststandard hat mindestens 500 Cent. -/
theorem monatsleistung_klippe (ms : Nat) (h : 500 ≤ ms) :
    monatsleistung ms (ms - 500) = 500 ∧ monatsleistung ms (ms - 499) = 0 := by
  have h1 : ms - (ms - 500) = 500 := Nat.sub_sub_self h
  have h2 : ms - (ms - 499) = 499 := Nat.sub_sub_self (by omega)
  unfold monatsleistung
  rw [h1, h2]
  decide

/-- Beispiel zu `monatsleistung_klippe` mit dem Mindeststandard einer minderjährigen Person (332,07 Euro): 327,07 Euro Einkommen geben 5,00 Euro, 327,08 Euro nichts. -/
example : monatsleistung (vo2026 .minderjaehrig) 32707 = 500 ∧ monatsleistung (vo2026 .minderjaehrig) 32708 = 0 := by
  decide

/-- **Gesamteinkommen:** Bleibt das Einkommen unter dem Mindeststandard, so liegen Einkommen plus Leistung höchstens 499 Cent darunter (und nie darüber). -/
theorem gesamteinkommen_hoechstens_499_darunter (ms e : Nat) (h : e ≤ ms) :
    ms ≤ e + monatsleistung ms e + 499 ∧ e + monatsleistung ms e ≤ ms := by
  unfold monatsleistung
  split <;> omega

/-- Beispiel (beide Enden, Alleinstehende, 122 989 Cent): Bei 1 224,89 Euro Einkommen ergänzt die Leistung genau auf den Mindeststandard, bei 1 224,90 Euro fehlen nach der
    Leistung (null) genau 4,99 Euro. -/
example : 122489 + monatsleistung (vo2026 .alleinstehend) 122489 = vo2026 .alleinstehend ∧
    122490 + monatsleistung (vo2026 .alleinstehend) 122490 + 499 = vo2026 .alleinstehend := by
  decide

/-- **Mehr Einkommen, weniger Gesamteinkommen:** An der Klippe bringt ein Cent mehr Einkommen insgesamt (Einkommen plus Leistung) 4,99 Euro weniger: Beim Einkommen `ms - 500` sind es
    `ms`, beim Einkommen `ms - 499` nur `ms - 499`. Ohne Mietbeihilfe (Lesart wie oben). -/
theorem gesamteinkommen_sprung_an_der_klippe (ms : Nat) (h : 500 ≤ ms) :
    (ms - 500) + monatsleistung ms (ms - 500) = ms ∧ (ms - 499) + monatsleistung ms (ms - 499) + 499 = ms := by
  obtain ⟨h1, h2⟩ := monatsleistung_klippe ms h
  rw [h1, h2]
  omega

/-- Beispiel zu `gesamteinkommen_sprung_an_der_klippe` (Alleinstehende): 1 224,89 Euro Einkommen ergeben mit der Leistung 1 229,89 Euro, 1 224,90 Euro Einkommen ergeben 1 224,90 Euro. -/
example : 122489 + monatsleistung (vo2026 .alleinstehend) 122489 = 122989 ∧
    122490 + monatsleistung (vo2026 .alleinstehend) 122490 = 122490 := by
  decide

/-- **Kein Mindeststandard über dem Wert nach Z 1:** Jeder Betrag der Verordnung ist höchstens der Wert nach Z 1 und erreicht ihn genau bei 1000 Promille. -/
theorem vo2026_hoechstens_wert_z1 (k : Konstellation) :
    vo2026 k ≤ wertZ1 ∧ (vo2026 k = wertZ1 ↔ k.promille = 1000) := by
  cases k <;> decide

/-- **Reihenfolge:** Je höher der Promillesatz der Konstellation (§ 8 Abs 2), desto nie weniger Cent in der Verordnung. -/
theorem vo2026_monoton_im_promillesatz (k k' : Konstellation) (h : k.promille ≤ k'.promille) :
    vo2026 k ≤ vo2026 k' := by
  revert h
  cases k <;> cases k' <;> decide

/-- Beispiel: 500 Promille (unter 25 in Gemeinschaft ohne Ausbildung) geben nicht mehr als 750 Promille (Paar mit dauerhafter Arbeitsunfähigkeit). -/
example : vo2026 .unter25GemeinschaftOhne ≤ vo2026 .paarDauerhaft :=
  vo2026_monoton_im_promillesatz _ _ (by decide)

/-- **Zwei Beträge zu 70 vH sind 140 vH, bis auf einen Cent:** Für jede Basis liegt das Doppelte des gerundeten 70-vH-Betrags (§ 8 Abs 2 Z 2 lit a) um höchstens einen Cent über (einschließlich genau ein Cent, etwa bei Basis 5 Cent) und um weniger als einen Cent unter 140 vH der Basis.
    Allaussage über `Mindeststandards.rund`, folgt aus `rund_scharf`. -/
theorem zweimal_siebzig_prozent (basis : Nat) :
    1000 * (2 * rund basis 700) ≤ 1400 * basis + 1000 ∧ 1400 * basis < 1000 * (2 * rund basis 700) + 1000 := by
  have h := rund_scharf basis 700
  omega

/-- **Paar zusammen 140 %** (Anwendung von `zweimal_siebzig_prozent` auf die Beträge der WMG-VO 2026, nur diese Konstanten): Zwei Mindeststandards einer Person in der
    Bedarfsgemeinschaft sind zusammen 140 % des Werts nach Z 1, bis auf einen Cent Rundung. -/
theorem paar_zusammen_140_prozent :
    1000 * (2 * vo2026 .paar) ≤ 1400 * wertZ1 + 1000 ∧ 1400 * wertZ1 < 1000 * (2 * vo2026 .paar) + 1000 := by
  have h : vo2026 .paar = rund wertZ1 700 := by decide
  rw [h]
  exact zweimal_siebzig_prozent wertZ1

end AustrianLawLean.WMG.MindeststandardsAllaussagen

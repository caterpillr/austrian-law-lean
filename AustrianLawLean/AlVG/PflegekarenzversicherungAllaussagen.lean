import AustrianLawLean.AlVG.Pflegekarenzversicherung

/-!
# Pflegekarenz-Versicherung: Aussagen für alle Eingaben (Art. 2 §§ 29 und 30 AlVG)

Fassung: wie `AlVG.Pflegekarenzversicherung` (RIS, Arbeitslosenversicherungsgesetz 1977, Gesetzesnummer `10008407`: Art. 2 § 29 `NOR40254029`, Art. 2 § 30 `NOR40254030`; Zitate am 21. Dezember 2026 erneut gegen die geltende Fassung geprüft).

`AlVG.Pflegekarenzversicherung` zeigt jede Regel an einzelnen Werten (`versichert_beispiele`, `grundlagen_beispiele`, `ruhegenuss_beispiele`, `versorgung_beispiele`, `bund_beispiele`). Dieses Modul beweist, was das Modell für **alle** Eingaben hergibt: wann die Ergebnisse der §§ 29 und 30 vorliegen, wie die Beiträge von Grundlage und Satz abhängen und was die fehlende Rundungsregel bedeutet. Die Definitionen des Moduls bleiben unverändert; neu ist nur die Zusammenfassung der beiden Beiträge von Abs 2 und Abs 4 (`bundGesamt`, **Anwendung**: der Text spricht von den Beiträgen „zur Kranken- und Pensionsversicherung“ in der Mehrzahl, nennt aber keine Gesamtsumme).

Zitate (Wortlaut wie im Modul `AlVG.Pflegekarenzversicherung`):
* **Art. 2 § 29 Abs 2 Satz 1 AlVG:** „Besteht die Pflichtversicherung nur auf Grund des Abs. 1 weiter, so ist als Beitragsgrundlage für die Krankenversicherung der Richtsatz gemäß § 293 Abs. 1 lit. a sublit. bb ASVG und als Beitragsgrundlage für die Pensionsversicherung der im § 44 Abs. 1 Z 18 ASVG genannte Betrag heranzuziehen.“
* **Art. 2 § 29 Abs 4 AlVG:** „Die nach Abs. 2 zu berechnenden Beiträge zur Kranken- und Pensionsversicherung gemäß Abs. 1 sind vom Bund zu tragen und jährlich im Nachhinein abzurechnen.“
* **Art. 2 § 30 Abs 1 Satz 2 AlVG:** „Die Zeit einer Herabsetzung der Normalarbeitszeit oder einer Freistellung gegen Entfall des Arbeitsentgelts im Sinne der §§ 14a bis 14c und 14e AVRAG gilt als ruhegenussfähige Dienstzeit.“

## Befunde

* **Alles oder nichts (`abs2_abs4_gleicher_bereich`, `versorgung_gdw`):** Die vier Ergebnisse der Abs 2 und 4 des § 29 (Beitragsgrundlagen, Umfang der Krankenversicherung, Beitragszeit, vom Bund getragener Beitrag) liegen für dieselben Eingaben vor, nämlich genau dann, wenn die Pflichtversicherung nur auf Grund des Abs 1 besteht; sonst sagt der Text nichts, und das Modell gibt für alle vier `none`, nie `false` und nie eine Ersatzzahl. Die Beitragsleistung an den Versorgungsträger (§ 30 Abs 1 Satz 1) liegt genau dann vor, wenn ein Dienstverhältnis besteht und es nicht der Pensionsversicherung unterliegt.
* **§ 14d AVRAG bleibt für jede Eingabe offen (`ruhegenussfaehig_nie_nein`, `ruhegenussfaehig_offen_gdw`):** Für keine der fünf Karenzarten ergibt § 30 Abs 1 Satz 2 im Modell ein `nein`; `offen` steht genau bei § 14d. Das ist die Lesart des Schweigens (kein Umkehrschluss): Der Text nennt § 14d nicht, ordnet für ihn aber auch nichts an.
* **Beiträge wachsen mit Grundlage und Satz (`beitrag_mono`, `bundGesamt_mono`):** Eine höhere Beitragsgrundlage oder ein höherer Satz führt nie zu einem niedrigeren Beitrag; ebenso die Summe der Beiträge von Kranken- und Pensionsversicherung, wenn Richtsatz, Betrag nach § 44 Abs 1 Z 18 ASVG oder einer der Sätze steigt (Sätze und Beträge sind Eingaben, die anderen Gesetze bestimmen sie).
* **Die Rundung ist offen (`abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`, `rundungsabstand_erreicht`):** Der Text nennt keine Rundung, das Modell rechnet mit Brüchen (Nenner 100). Rundet man auf ganze Cent ab, liegt die Summe der einzeln abgerundeten Beiträge von Kranken- und Pensionsversicherung nie über dem abgerundeten Gesamtbeitrag und höchstens einen Cent darunter; der Abstand von einem Cent kommt vor (Beispiel `rundungsabstand_erreicht`). Wo der Bund rundet, ist daher eine **Lesart**, die bis zu einem Cent je Fall ausmacht (je Versicherungszweig oder einmal über beide).

**Annahmen:** (1) Beträge in Cent, Sätze in ganzen Prozent (wie im Modul `AlVG.Pflegekarenzversicherung`); für Sätze mit Nachkommastellen gälte der Rundungsbefund mit dem entsprechend feineren Nenner. (2) Die Abrundung ist ein Gedankenexperiment zur offenen Rundung, keine Regel des Gesetzes. (3) `bundGesamt` ist eine **Anwendung** von Abs 2 und 4 (Summe der beiden Beiträge); der Satz für die Krankenversicherung und der für die Pensionsversicherung sind getrennte Eingaben.

## Rechtsprechung

Keine eigene Abfrage; die Abfrage des Grundmoduls (Normen „AlVG §29“ und „AlVG §30“, Justiz) ergab 0 Treffer. Dieses Modul stützt sich auf keine Entscheidung.

## Nicht modelliert

* § 30 nennt in den zitierten Sätzen keinen Kostenträger; ob und wie § 29 Abs 4 für die Beitragsleistungen nach § 30 gilt, modelliert das Modul nicht.
* Die Höhe von Richtsatz, Betrag nach § 44 Abs 1 Z 18 ASVG und der Beitragssätze (andere Gesetze), die Prüfung der Voraussetzungen nach §§ 14a bis 14e AVRAG und alles aus „Nicht modelliert“ des Grundmoduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30 AlVG, Allaussagen | `abs2_abs4_gleicher_bereich`, `beitrag_mono`, `rundungsabstand_erreicht`

namespace AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AlVG.Pflegekarenzversicherung

/-! ## Wann die Ergebnisse vorliegen -/

/-- Die Beitragsgrundlagen, der Umfang der Krankenversicherung, die Beitragszeit und der vom Bund getragene Beitrag
    (§ 29 Abs 2 und 4) liegen für **alle** Eingaben genau dann vor (`isSome`), wenn die Pflichtversicherung nur auf Grund des Abs 1 besteht;
    sonst sind alle vier `none` („nicht geregelt“, nie `false` oder 0). Ausgewiesen: folgt durch Entfalten der vier Definitionen, schließt aber
    aus, dass eines der vier Ergebnisse einen anderen Bereich hat als die übrigen.
    @key art2p29/abs2/satz1, art2p29/abs2/satz2, art2p29/abs4 -/
theorem abs2_abs4_gleicher_bereich (nurAufGrundAbs1 : Bool) (richtsatz betragZ18 grundlage satz : Nat) :
    (beitragsgrundlagen nurAufGrundAbs1 richtsatz betragZ18).isSome = nurAufGrundAbs1 ∧
    (krankenversicherungUmfang nurAufGrundAbs1).isSome = nurAufGrundAbs1 ∧
    (beitragszeitErworben nurAufGrundAbs1).isSome = nurAufGrundAbs1 ∧
    (bundTraegt nurAufGrundAbs1 grundlage satz).isSome = nurAufGrundAbs1 := by
  cases nurAufGrundAbs1 <;> simp [beitragsgrundlagen, krankenversicherungUmfang, beitragszeitErworben, bundTraegt]

/-- Beispiel zu `abs2_abs4_gleicher_bereich`: Besteht die Versicherung auch aus anderem Grund, sind alle vier Ergebnisse `none`; sonst liegen sie vor. -/
example :
    beitragsgrundlagen false 100000 40000 = none ∧ krankenversicherungUmfang false = none ∧
    beitragszeitErworben false = none ∧ bundTraegt false 100000 7 = none ∧
    (bundTraegt true 100000 7).isSome = true := by decide

/-- Die Beitragsleistung an den Versorgungsträger (§ 30 Abs 1 Satz 1) liegt genau dann vor, wenn ein Dienstverhältnis besteht und es nicht der
    Pensionsversicherung unterliegt, für jede Grundlage und jeden Satz; sonst `none`. Ausgewiesen (Entfalten der Definition).
    @key art2p30/abs1/satz1 -/
theorem versorgung_gdw (dienstverhaeltnis nichtPensionsversichert : Bool) (grundlage satz : Nat) :
    (beitragsleistungAnVersorgungstraeger dienstverhaeltnis nichtPensionsversichert grundlage satz).isSome =
      (dienstverhaeltnis && nichtPensionsversichert) := by
  cases dienstverhaeltnis <;> cases nichtPensionsversichert <;> simp [beitragsleistungAnVersorgungstraeger]

/-- Beispiel zu `versorgung_gdw`: Wer der Pensionsversicherung unterliegt, löst keine Beitragsleistung an den Versorgungsträger aus. -/
example :
    (beitragsleistungAnVersorgungstraeger true false 40000 22).isSome = false ∧
    (beitragsleistungAnVersorgungstraeger true true 40000 22).isSome = true := by decide

/-! ## § 30 Abs 1 Satz 2: Ruhegenussfähigkeit für jede Karenzart -/

/-- Für keine Karenzart ergibt § 30 Abs 1 Satz 2 im Modell `nein`: Die fünf Arten sind `ja` oder `offen`. Lesart des Schweigens: Der Text nennt § 14d AVRAG nicht
    und ordnet für ihn weder an noch schließt er aus. -/
theorem ruhegenussfaehig_nie_nein (a : Avrag) : ruhegenussfaehig a ≠ .nein := by
  cases a <;> decide

/-- `offen` genau bei § 14d AVRAG, `ja` bei allen anderen Karenzarten. Ausgewiesen (Fallunterscheidung über die Definition).
    @key art2p30/abs1/satz2 -/
theorem ruhegenussfaehig_offen_gdw (a : Avrag) : ruhegenussfaehig a = .offen ↔ a = .p14d := by
  cases a <;> decide

/-- Beispiel zu `ruhegenussfaehig_offen_gdw`: Die Freistellung nach § 14c AVRAG gilt als ruhegenussfähig, die nach § 14d bleibt offen. -/
example : ruhegenussfaehig .p14c = .ja ∧ ruhegenussfaehig .p14d = .offen := by decide

/-! ## Beiträge in Abhängigkeit von Grundlage und Satz -/

/-- Der Beitrag (Zähler) wächst mit der Beitragsgrundlage und mit dem Satz: kein niedrigerer Beitrag bei höherer Grundlage oder höherem Satz. Der Nenner ist immer 100. -/
theorem beitrag_mono (g g' s s' : Nat) (hg : g ≤ g') (hs : s ≤ s') :
    (beitrag g s).1 ≤ (beitrag g' s').1 ∧ (beitrag g s).2 = (beitrag g' s').2 := by
  exact ⟨Nat.mul_le_mul hg hs, rfl⟩

/-- Beispiel zu `beitrag_mono`: 1 000 Euro zu 7 % ergeben im Bruch 700 000 / 100 Cent, 1 000,01 Euro zu 8 % mehr. -/
example : (beitrag 100000 7).1 ≤ (beitrag 100001 8).1 := by decide

/-- Die Summe der beiden Beiträge von Abs 2 und Abs 4 (**Anwendung**): Zähler aus Krankenversicherungs- und Pensionsversicherungsgrundlage mit je eigenem Satz,
    Nenner 100; `none`, wenn die Pflichtversicherung auch aus anderem Grund besteht. -/
def bundGesamt (nurAufGrundAbs1 : Bool) (richtsatz betragZ18 satzKV satzPV : Nat) : Option (Nat × Nat) :=
  match beitragsgrundlagen nurAufGrundAbs1 richtsatz betragZ18 with
  | none => none
  | some g => some (g.krankenversicherung * satzKV + g.pensionsversicherung * satzPV, 100)

/-- `bundGesamt` ist die Summe der Einzelbeiträge nach Abs 2 (Ausgewiesen: Entfalten). -/
theorem bundGesamt_summe (richtsatz betragZ18 satzKV satzPV : Nat) :
    bundGesamt true richtsatz betragZ18 satzKV satzPV =
      some ((beitrag richtsatz satzKV).1 + (beitrag betragZ18 satzPV).1, 100) := by
  rfl

/-- Die Summe der Bundesbeiträge sinkt nie, wenn Richtsatz, Betrag nach § 44 Abs 1 Z 18 ASVG oder einer der beiden Sätze steigt. -/
theorem bundGesamt_mono (r r' z z' k k' p p' : Nat) (hr : r ≤ r') (hz : z ≤ z') (hk : k ≤ k') (hp : p ≤ p') :
    ∃ n n', bundGesamt true r z k p = some (n, 100) ∧ bundGesamt true r' z' k' p' = some (n', 100) ∧ n ≤ n' := by
  exact ⟨r * k + z * p, r' * k' + z' * p', rfl, rfl,
    Nat.add_le_add (Nat.mul_le_mul hr hk) (Nat.mul_le_mul hz hp)⟩

/-- Beispiel zu `bundGesamt_mono`: Richtsatz 1 200 Euro und Betrag 400 Euro (Cent) mit den Sätzen 7 % und 23 %; ein Cent mehr Richtsatz erhöht den Zähler um 7. -/
example : bundGesamt true 120000 40000 7 23 = some (120000 * 7 + 40000 * 23, 100) ∧
    bundGesamt true 120001 40000 7 23 = some (120001 * 7 + 40000 * 23, 100) := by decide

/-! ## Die offene Rundung -/

/-- Auf ganze Cent abgerundet (Gedankenexperiment zur Lesart; das Gesetz nennt keine Rundung). -/
def abrunden (b : Nat × Nat) : Nat := b.1 / b.2

/-- Die einzeln abgerundeten Beiträge der Kranken- und Pensionsversicherung ergeben zusammen nie mehr als der abgerundete Gesamtbeitrag. -/
theorem abrunden_summe_untergrenze (g₁ g₂ s : Nat) :
    abrunden (beitrag g₁ s) + abrunden (beitrag g₂ s) ≤ abrunden (beitrag (g₁ + g₂) s) := by
  simp only [abrunden, beitrag, Nat.add_mul]
  omega

/-- … und höchstens einen Cent weniger. -/
theorem abrunden_summe_obergrenze (g₁ g₂ s : Nat) :
    abrunden (beitrag (g₁ + g₂) s) ≤ abrunden (beitrag g₁ s) + abrunden (beitrag g₂ s) + 1 := by
  simp only [abrunden, beitrag, Nat.add_mul]
  omega

/-- Der Abstand von einem Cent kommt vor: Grundlagen 1 000,50 Euro und 400,50 Euro bei 7 %: einzeln abgerundet 70,03 und 28,03 Euro (zusammen 98,06 Euro),
    zusammen abgerundet 98,07 Euro. Dazu zwei Fälle ohne Abstand (glatte Grundlagen) und der Fall der Schranke nach unten (Abstand 0). Welche Rundung der Bund
    anwendet, sagt der Text nicht (Lesart). -/
theorem rundungsabstand_erreicht :
    abrunden (beitrag 100050 7) + abrunden (beitrag 40050 7) = 9806 ∧
    abrunden (beitrag (100050 + 40050) 7) = 9807 ∧
    abrunden (beitrag 100000 7) + abrunden (beitrag 40000 7) = abrunden (beitrag (100000 + 40000) 7) := by decide

end AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

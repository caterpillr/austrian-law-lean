import AustrianLawLean.AlVG.Pflegekarenzversicherung

/-!
# Pflegekarenz-Versicherung: Aussagen für alle Eingaben (Art. 2 §§ 29 und 30 AlVG)

Fassung: wie `AlVG.Pflegekarenzversicherung` (RIS, Arbeitslosenversicherungsgesetz 1977, Gesetzesnummer `10008407`: Art. 2 § 29 `NOR40254029`, Art. 2 § 30 `NOR40254030`; Zitate am 21. Dezember 2026 mit `tools/zitate.py` gegen den RIS-Text geprüft).

`AlVG.Pflegekarenzversicherung` zeigt jede Regel an einzelnen Werten (`versichert_beispiele`, `grundlagen_beispiele`, `ruhegenuss_beispiele`, `versorgung_beispiele`, `bund_beispiele`). Dieses Modul beweist, was das Modell für **alle** Eingaben hergibt: wann die Ergebnisse der §§ 29 und 30 vorliegen, wie die Beiträge von Grundlage und Satz abhängen und was die fehlende Rundungsregel bedeutet. Die Definitionen des Grundmoduls bleiben unverändert; neu sind nur `abrunden` (Gedankenexperiment) und die Zusammenfassung der beiden Beiträge von Abs 2 und Abs 4 (`bundGesamt`, **Anwendung**: der Text spricht von den Beiträgen „zur Kranken- und Pensionsversicherung“ in der Mehrzahl, nennt aber keine Gesamtsumme).

Zitate (Wortlaut wie im Modul `AlVG.Pflegekarenzversicherung`):
* **Art. 2 § 29 Abs 2 Satz 1 AlVG:** „Besteht die Pflichtversicherung nur auf Grund des Abs. 1 weiter, so ist als Beitragsgrundlage für die Krankenversicherung der Richtsatz gemäß § 293 Abs. 1 lit. a sublit. bb ASVG und als Beitragsgrundlage für die Pensionsversicherung der im § 44 Abs. 1 Z 18 ASVG genannte Betrag heranzuziehen.“
* **Art. 2 § 29 Abs 4 AlVG:** „Die nach Abs. 2 zu berechnenden Beiträge zur Kranken- und Pensionsversicherung gemäß Abs. 1 sind vom Bund zu tragen und jährlich im Nachhinein abzurechnen.“
* **Art. 2 § 30 Abs 1 Satz 2 AlVG:** „Die Zeit einer Herabsetzung der Normalarbeitszeit oder einer Freistellung gegen Entfall des Arbeitsentgelts im Sinne der §§ 14a bis 14c und 14e AVRAG gilt als ruhegenussfähige Dienstzeit.“

## Befunde

* **Alles oder nichts (`abs2_abs4_gleicher_bereich`, `versorgung_gdw`, beide ausgewiesen):** Die vier Ergebnisse der Abs 2 und 4 des § 29 (Beitragsgrundlagen, Umfang der Krankenversicherung, Beitragszeit, vom Bund getragener Beitrag) liegen im Modell für dieselben Eingaben vor, nämlich genau dann, wenn die Pflichtversicherung nur auf Grund des Abs 1 besteht; sonst gibt das Modell für alle vier `none`, nie `false` und nie eine Ersatzzahl. **Lesart:** Satz 1 knüpft die Bedingung „nur auf Grund des Abs. 1“ ausdrücklich, Abs 2 Satz 2 und Abs 4 nicht; das Grundmodul liest sie dort mit (der Text sagt für den anderen Fall nichts). Die Beitragsleistung an den Versorgungsträger (§ 30 Abs 1 Satz 1) liegt im Modell genau dann vor, wenn ein Dienstverhältnis besteht und es nicht der Pensionsversicherung unterliegt (**Annahme:** Die Person nimmt eine Maßnahme nach § 29 Abs 1 in Anspruch; § 30 gilt „abweichend von § 29“, und das Grundmodul führt die Maßnahme nicht als Eingabe).
* **§ 14d AVRAG bleibt für jede Eingabe offen (`ruhegenussfaehig_nie_nein`, `ruhegenussfaehig_offen_gdw`, beide ausgewiesen):** Für keine der fünf Karenzarten (§ 14d AVRAG ist die Pflegeteilzeit) ergibt § 30 Abs 1 Satz 2 im Modell ein `nein`; das Modell liest nur die Karenzart, nicht die Voraussetzung des Satzes 1 und nicht die Art der Maßnahme (§ 30 Abs 1 Satz 2 nennt Herabsetzung und Freistellung, nicht die in § 29 Abs 1 auch genannte Änderung der Lage der Normalarbeitszeit; die Antwort `ja` setzt Herabsetzung oder Freistellung voraus); `offen` steht genau bei § 14d. Das ist die Lesart des Schweigens (kein Umkehrschluss): Der Text nennt § 14d nicht, ordnet für ihn aber auch nichts an.
* **Beiträge wachsen mit Grundlage und Satz (`beitrag_mono`, `bundGesamt_mono`, beide nur Monotonie der Multiplikation, ausgewiesen):** Eine höhere Beitragsgrundlage oder ein höherer Satz führt nie zu einem niedrigeren Beitrag; ebenso die Summe der Beiträge von Kranken- und Pensionsversicherung, wenn Richtsatz, Betrag nach § 44 Abs 1 Z 18 ASVG oder einer der Sätze steigt (Sätze und Beträge sind Eingaben, die anderen Gesetze bestimmen sie).
* **Die Rundung ist offen (`abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`, `bundGesamt_abrunden`, `rundungsabstand_erreicht`):** §§ 29 und 30 AlVG nennen keine Rundung, das Modell rechnet mit Brüchen (Nenner 100). Rundet man auf ganze Cent ab, liegt die Summe der einzeln abgerundeten Beiträge von Kranken- und Pensionsversicherung (je mit eigenem Satz) nie über dem abgerundeten Gesamtbeitrag und höchstens einen Cent darunter; der Abstand von einem Cent kommt vor (Beispiel `rundungsabstand_erreicht`). Wo der Bund rundet, ist daher eine **Lesart**, die bis zu einem Cent je Fall ausmacht (je Versicherungszweig oder einmal über beide).

**Annahmen:** (1) Beträge in Cent, Sätze in ganzen Prozent (wie im Modul `AlVG.Pflegekarenzversicherung`); für Sätze mit Nachkommastellen ist der Rundungsbefund hier nicht bewiesen. (2) Die Abrundung ist ein Gedankenexperiment zur offenen Rundung, keine Regel des Gesetzes. (3) `bundGesamt` ist eine **Anwendung** von Abs 2 und 4 (Summe der beiden Beiträge); der Satz für die Krankenversicherung und der für die Pensionsversicherung sind getrennte Eingaben.

## Rechtsprechung

Keine eigene Abfrage; die Abfrage des Grundmoduls (Normen „AlVG §29“ und „AlVG §30“, Justiz) ergab 0 Treffer. Dieses Modul stützt sich auf keine Entscheidung.

## Nicht modelliert

* § 30 nennt in den zitierten Sätzen keinen Kostenträger; ob und wie § 29 Abs 4 für die Beitragsleistungen nach § 30 gilt, modelliert das Modul nicht.
* Die Höhe von Richtsatz, Betrag nach § 44 Abs 1 Z 18 ASVG und der Beitragssätze (andere Gesetze), die Prüfung der Voraussetzungen nach §§ 14a bis 14e AVRAG und alles aus „Nicht modelliert“ des Grundmoduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30 AlVG, Allaussagen | `abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`, `rundungsabstand_erreicht`

namespace AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AlVG.Pflegekarenzversicherung

/-! ## Wann die Ergebnisse vorliegen -/

/-- Die Beitragsgrundlagen, der Umfang der Krankenversicherung, die Beitragszeit und der vom Bund getragene Beitrag
    (§ 29 Abs 2 und 4; **Lesart:** die Bedingung „nur auf Grund des Abs. 1“ steht ausdrücklich nur in Abs 2 Satz 1 und wird für Satz 2 und Abs 4 mitgelesen) liegen für **alle** Eingaben genau dann vor (`isSome`), wenn die Pflichtversicherung nur auf Grund des Abs 1 besteht;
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

/-- Ausgewiesen (Entfaltung der Definition). Für keine Karenzart (Voraussetzung des Satzes 1 nicht gelesen) ergibt § 30 Abs 1 Satz 2 im Modell `nein`: Die fünf Arten sind `ja` oder `offen`. Lesart des Schweigens: Der Text nennt § 14d AVRAG nicht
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

/-- Der Beitrag (Zähler) wächst mit der Beitragsgrundlage und mit dem Satz: kein niedrigerer Beitrag bei höherer Grundlage oder höherem Satz. Der Nenner ist immer 100. Ausgewiesen (Monotonie der Multiplikation). -/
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

/-- Für Pflichtversicherung nur auf Grund des Abs 1 (`nurAufGrundAbs1 = true`; sonst gibt es nichts zu vergleichen) sinkt die Summe der Beiträge nie, wenn Richtsatz, Betrag nach § 44 Abs 1 Z 18 ASVG oder einer der beiden Sätze steigt. Ausgewiesen (Monotonie der Multiplikation). -/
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

/-- Verbindung zu Abs 4: `bundGesamt` ist die Summe der Zähler von `bundTraegt` für die Krankenversicherungs- und die Pensionsversicherungsgrundlage
    (Richtsatz und Betrag nach § 44 Abs 1 Z 18 ASVG); folgt `bundTraegt` einer Änderung, folgt `bundGesamt`. -/
theorem bundGesamt_bundTraegt (r z k p : Nat) :
    bundGesamt true r z k p =
      (bundTraegt true r k).bind fun a => (bundTraegt true z p).map fun b => (a.1 + b.1, 100) := by
  rfl

/-- Die einzeln abgerundeten Beiträge der Kranken- und der Pensionsversicherung (je mit eigenem Satz) ergeben zusammen nie mehr als der abgerundete Gesamtbeitrag
    und höchstens einen Cent weniger. -/
theorem abrunden_summe_untergrenze (g₁ g₂ s₁ s₂ : Nat) :
    abrunden (beitrag g₁ s₁) + abrunden (beitrag g₂ s₂) ≤ abrunden (g₁ * s₁ + g₂ * s₂, 100) := by
  simp only [abrunden, beitrag]
  omega

/-- … und höchstens einen Cent weniger (Gegenstück zu `abrunden_summe_untergrenze`). -/
theorem abrunden_summe_obergrenze (g₁ g₂ s₁ s₂ : Nat) :
    abrunden (g₁ * s₁ + g₂ * s₂, 100) ≤ abrunden (beitrag g₁ s₁) + abrunden (beitrag g₂ s₂) + 1 := by
  simp only [abrunden, beitrag]
  omega

/-- Dasselbe für `bundGesamt`: abgerundeter Gesamtbeitrag gegen die einzeln abgerundeten Beiträge. -/
theorem bundGesamt_abrunden (r z k p : Nat) :
    ∃ n, bundGesamt true r z k p = some n ∧
      abrunden (beitrag r k) + abrunden (beitrag z p) ≤ abrunden n ∧
      abrunden n ≤ abrunden (beitrag r k) + abrunden (beitrag z p) + 1 := by
  exact ⟨(r * k + z * p, 100), rfl, abrunden_summe_untergrenze r z k p, abrunden_summe_obergrenze r z k p⟩

/-- Der Abstand von einem Cent kommt vor: Krankenversicherungsgrundlage 1 000,50 Euro bei 7 %, Pensionsversicherungsgrundlage 400,50 Euro bei 23 %:
    einzeln abgerundet 70,03 und 92,11 Euro (zusammen 162,14 Euro), gesamt abgerundet 162,15 Euro. Dazu ein Fall ohne Abstand (glatte Grundlagen). Welche
    Rundung der Bund anwendet, sagen §§ 29 und 30 AlVG nicht (Lesart). -/
theorem rundungsabstand_erreicht :
    abrunden (beitrag 100050 7) + abrunden (beitrag 40050 23) = 16214 ∧
    bundGesamt true 100050 40050 7 23 = some (1621500, 100) ∧ abrunden (1621500, 100) = 16215 ∧
    abrunden (beitrag 100000 7) + abrunden (beitrag 40000 23) = abrunden (100000 * 7 + 40000 * 23, 100) := by decide

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := abs2_abs4_gleicher_bereich true 130000 45000 100000 7
example := versorgung_gdw true true 100000 23
example := ruhegenussfaehig_nie_nein .p14a
example := ruhegenussfaehig_offen_gdw .p14d
example := beitrag_mono 100000 120000 7 23 (by decide) (by decide)
example := bundGesamt_summe 100050 40050 7 23
example := bundGesamt_mono 100000 100050 40000 40050 7 8 22 23 (by decide) (by decide) (by decide) (by decide)
example := bundGesamt_bundTraegt 100050 40050 7 23
example := abrunden_summe_untergrenze 100050 40050 7 23
example := abrunden_summe_obergrenze 100050 40050 7 23
example := bundGesamt_abrunden 100050 40050 7 23
example := rundungsabstand_erreicht.1

end AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

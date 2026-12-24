import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Flurverfassungs-Landesgesetz 1979: Beschlussfähigkeit des Ausschusses, Stimmenmehrheit, Zustimmung zur vorläufigen Übernahme

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Flurverfassungs-Landesgesetz 1979 (Gesetzesnummer 10000163), Gesamtfassung abgerufen am 24. Dezember 2026,
Stammfassung LGBl. Nr. 73/1979. Dokumentnummern: § 9 `LOO12001976`, § 22 `LOO40014277`.

Wortlaut (Auszug):

* § 9 Abs 3 Satz 1: „Der Ausschuß ist beschlußfähig, wenn sämtliche Mitglieder nachweisbar eingeladen wurden und der Obmann
  (Obmann-Stellvertreter) sowie mehr als die Hälfte der Mitglieder (Ersatzmitglieder) anwesend sind.“
* § 9 Abs 5 Satz 1 und 2: „Die Beschlußfassung im Ausschuß erfolgt mit einfacher Stimmenmehrheit. Bei Stimmengleichheit
  entscheidet die Stimme des Obmannes.“
* § 22 Abs 1 Z 6: „mindestens zwei Drittel der Parteien, die Grundabfindungen übernehmen sollen, der vorläufigen Übernahme
  zugestimmt haben; wer keine Erklärung abgibt, gilt als zustimmend.“

Modelliert werden drei Stellen: die Beschlussfähigkeit des Ausschusses (§ 9 Abs 3), die Mehrheit im Ausschuss mit der
Stichstimme (§ 9 Abs 5) und das Zustimmungsquorum zur vorläufigen Übernahme (§ 22 Abs 1 Z 6). Die Umlage nach dem Wert der
Grundabfindungen (§ 16 Abs 2) steht im gemeinsamen Baustein `AustrianLawLean/Flurverfassung/Umlage.lean`.

## Lesarten

* **Ersatzmitglieder zählen (Lesart):** „mehr als die Hälfte der Mitglieder (Ersatzmitglieder)“ wird so gelesen, dass
  anwesende Ersatzmitglieder als Mitglieder zählen. Die Zahl `mitglieder` ist die Zahl der Ausschussmitglieder.
* **Stichstimme (Lesart):** Wie in Kärnten (§ 11 Abs 4): die Stimme des Obmannes, die schon in `ja` oder `nein` zählt,
  gibt bei Gleichstand den Ausschlag. Der Wortlaut sagt nicht ausdrücklich, ob sie doppelt zählt.
* **Parteien der vorläufigen Übernahme (Lesart):** Die Zahl `n` der Parteien, die Grundabfindungen übernehmen sollen, ist
  die Summe aus Zustimmenden, Ablehnenden und Schweigenden. Schweigen ist nach dem Wortlaut Zustimmung.

## Rechtsprechung

Keine Entscheidung zu § 9 Abs 3, § 9 Abs 5 oder § 22 Abs 1 Z 6 des Oö. FLG 1979 im Modell eingetragen. Die Rechtssätze
zum Oö. FLG (etwa § 102 Abs 2 zu Agrargemeinschaften, RS0058985) betreffen andere Stellen. Das Modell folgt dem Wortlaut.

## Befunde

* **Mehr als die Hälfte (`ausschuss_haelfte_grenze`):** Bei zehn Mitgliedern genügen sechs Anwesende, fünf nicht; bei
  neun Mitgliedern genügen fünf, vier nicht. Die Kärntner Regel „mindestens die Hälfte“ (K-FLG § 11 Abs 4) ist anders: dort
  genügen bei zehn Mitgliedern fünf. Das Quorum der beiden Gesetze unterscheidet sich um ein Mitglied.
* **Obmann und Einladung zwingend (`ausschuss_obmann_pflicht`):** Fehlt der Obmann oder eine nachweisbare Einladung, ist der
  Ausschuss nicht beschlussfähig, auch wenn die Zahl stimmt.
* **Schweigen zählt als Zustimmung (`zustimmung_schweigen_zaehlt`):** Bei drei Parteien genügen eine ausdrückliche Zustimmung
  und zwei Schweigende für die vorläufige Übernahme; eine ausdrückliche Zustimmung und eine Ablehnung genügen nicht.
* **Schweigen kippt nichts (`zustimmung_schweigen_monoton`):** Kommt eine schweigende Partei hinzu, kippt ein erfülltes
  Quorum nicht auf „nicht erfüllt“.

## Nicht modelliert

* § 9 Abs 2 (Einberufung, Frist, Verständigung der Agrarbehörde) und § 9 Abs 3 Satz 2 und 3 (Ersatzmitglieder, Wahlgruppen):
  nicht modelliert; die Zahl `anwesend` nimmt die Ersatzmitglieder einfach auf.
* § 8 Abs 2 bis 6 (Wahl des Ausschusses, Stichwahl bei Stimmengleichheit, Neuwahl): nicht modelliert. Anders als in Kärnten
  entscheidet bei der Wahl eine Stichwahl, nicht das Los oder der Obmann.
* § 9 Abs 5 Satz 4 bis 6 (Genehmigung durch die Agrarbehörde, die als erteilt gilt, wenn nicht binnen zwei Monaten nach
  Einlangen der Mitteilung versagt wird): nicht modelliert; der Monat ist kein Frist-Baustein im Modell, und zwei Monate
  sind hier nicht gerechnet. Der Unterschied zu Kärnten (ein Monat) ist im Wortlaut belegt.
* § 22 Abs 1 Z 1 bis 5 (Voraussetzungen der vorläufigen Übernahme, Schlichtungstermin): nicht modelliert; Z 6 ist nur das Quorum.
* § 16 Abs 2 Satz 2 (Befreiung von Parteien mit geringem Vorteil): Wertung, nicht modelliert.
* § 105 Abs 2 (Geldstrafe bis zu 1.000 Euro): nicht modelliert.
* Übergangsbestimmungen und die Anmerkungen zu den Änderungen (LGBl. Nr. 3/1995, 90/2013 und weitere): nicht untersucht;
  das Modell gilt für die Fassung vom 24. Dezember 2026.
-/

-- Modultabelle: § 9 Abs 3 und Abs 5, § 22 Abs 1 Z 6 Oö. FLG 1979 (Beschlussfähigkeit, Stichstimme, Zustimmung zur vorläufigen Übernahme) | `ausschuss_haelfte_grenze`, `ausschuss_obmann_pflicht`, `zustimmung_schweigen_zaehlt`, `zustimmung_schweigen_monoton`

namespace AustrianLawLean.OoeFLG.Verfahren

/-- § 9 Abs 3 Satz 1 Oö. FLG 1979: Beschlussfähigkeit des Ausschusses, wenn alle Mitglieder nachweisbar eingeladen sind,
der Obmann (Obmann-Stellvertreter) anwesend ist und mehr als die Hälfte der Mitglieder anwesend ist
(`2 · anwesend > mitglieder`). `eingeladen` und `obmannAnwesend` sind Tatsachen. -/
def ausschussBeschlussfaehig (eingeladen obmannAnwesend : Bool) (mitglieder anwesend : Nat) : Bool :=
  eingeladen && obmannAnwesend && decide (mitglieder < 2 * anwesend)

/-- § 9 Abs 5 Satz 1 und 2 Oö. FLG 1979 (Lesart, siehe Dateikopf): einfache Stimmenmehrheit; bei Gleichstand entscheidet
die Stimme des Obmannes (`obmannJa`), die schon in `ja` oder `nein` zählt. -/
def ausschussBeschlossen (ja nein : Nat) (obmannJa : Bool) : Bool :=
  decide (nein < ja) || (decide (ja = nein) && obmannJa)

/-- § 22 Abs 1 Z 6 Oö. FLG 1979: mindestens zwei Drittel der Parteien, die Grundabfindungen übernehmen sollen, haben
zugestimmt; wer keine Erklärung abgibt, gilt als zustimmend. Mit `ja` zustimmend, `nein` ablehnend, `schweigend` ohne
Erklärung, also `n = ja + nein + schweigend` (Lesart): `2 · n ≤ 3 · (ja + schweigend)`. -/
def zustimmungVorlaeufigeUebernahme (ja nein schweigend : Nat) : Bool :=
  decide (2 * (ja + nein + schweigend) ≤ 3 * (ja + schweigend))

/-- Grenze bei mehr als der Hälfte (§ 9 Abs 3): bei zehn Mitgliedern fünf anwesend nein, sechs ja; bei neun Mitgliedern
vier nein, fünf ja (Obmann und Einladung vorhanden). -/
theorem ausschuss_haelfte_grenze :
    ausschussBeschlussfaehig true true 10 5 = false ∧ ausschussBeschlussfaehig true true 10 6 = true ∧
    ausschussBeschlussfaehig true true 9 4 = false ∧ ausschussBeschlussfaehig true true 9 5 = true := by
  decide

/-- Obmann und Einladung sind zwingend (§ 9 Abs 3): auch mit genügend Anwesenden nicht beschlussfähig ohne Obmann oder ohne
nachweisbare Einladung. -/
theorem ausschuss_obmann_pflicht :
    ausschussBeschlussfaehig true false 10 9 = false ∧ ausschussBeschlussfaehig false true 10 9 = false ∧
    ausschussBeschlussfaehig true true 10 9 = true := by
  decide

/-- Stichstimme (§ 9 Abs 5, Lesart): bei drei zu drei entscheidet allein die Stimme des Obmannes. -/
theorem ausschuss_gleichstand :
    ausschussBeschlossen 3 3 true = true ∧ ausschussBeschlossen 3 3 false = false := by
  decide

/-- Zustimmung durch Schweigen (§ 22 Abs 1 Z 6): drei Parteien, eine ausdrücklich zustimmend und zwei schweigend, genügen;
eine zustimmend und zwei ablehnend genügen nicht. Grenze bei drei: ein Ja, ein Nein und ein Schweigen genügen; ein Ja und ein Nein genügen nicht. -/
theorem zustimmung_schweigen_zaehlt :
    zustimmungVorlaeufigeUebernahme 1 0 2 = true ∧ zustimmungVorlaeufigeUebernahme 1 2 0 = false ∧
    zustimmungVorlaeufigeUebernahme 1 1 1 = true ∧ zustimmungVorlaeufigeUebernahme 1 1 0 = false := by
  decide

/-- Eine Partei, die schweigt, kippt das Quorum nicht (§ 22 Abs 1 Z 6, Lesart der Summe): erfüllt bleibt erfüllt, wenn eine
weitere schweigende Partei dazukommt. Allgemein für alle Zahlen. -/
theorem zustimmung_schweigen_monoton (ja nein s : Nat)
    (h : zustimmungVorlaeufigeUebernahme ja nein s = true) :
    zustimmungVorlaeufigeUebernahme ja nein (s + 1) = true := by
  unfold zustimmungVorlaeufigeUebernahme at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel zu `zustimmung_schweigen_monoton`: aus eins zu eins zu eins (erfüllt) wird eins zu eins zu zwei (ebenfalls erfüllt). -/
example : zustimmungVorlaeufigeUebernahme 1 1 2 = true :=
  zustimmung_schweigen_monoton 1 1 1 (by decide)

end AustrianLawLean.OoeFLG.Verfahren

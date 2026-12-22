/-!
# Gemeindebeitrag im Tiroler Rettungsdienst (§ 11 Abs 1, § 18 Abs 2 TRDG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026 (Tiroler Rettungsdienstgesetz 2009, LGBl. Nr. 69/2009, zuletzt
geändert durch LGBl. Nr. 35/2025). Dokumentnummern: § 11 (`LTI40035814`), § 18 (`LTI40027201`).

Zitate:
* **§ 11 Abs 1 TRDG:** „Jede Gemeinde hat zur Finanzierung der bodengebundenen Notfallrettung einen jährlichen Beitrag von
  4,– Euro je Einwohnergleichwert (EWG) an das Land Tirol zu entrichten. Der jährliche Einwohnergleichwert errechnet sich
  aus der Summe der Anzahl jener Personen, die nach dem endgültigen Ergebnis der jeweils letzten Volkszählung in der Gemeinde
  ihren Hauptwohnsitz hatten, und der Anzahl von Nächtigungen im vorangegangenen Kalenderjahr im betreffenden Gemeindegebiet,
  die der Abgabepflicht nach dem Tiroler Aufenthaltsabgabegesetz 2003 […] unterlagen, dividiert durch die Anzahl der Tage des
  zu berechnenden Jahres.“
* **§ 18 Abs 2 TRDG:** „Bis zu dem im Abs. 1 genannten Zeitpunkt hat die Gemeinde den Beitrag nach § 11 Abs. 1 und 2 nicht zu
  entrichten. Ist dieser Zeitpunkt nicht der 1. Jänner eines Jahres, so ist für den restlichen Teil dieses Jahres der Beitrag
  nach § 11 Abs. 1 und 2 im aliquoten Ausmaß zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 22. 12. 2026 (`ris.py judikatur`, nur Rechtssätze) mit den Normen `RettungsdienstG Tir 2009`, `RettungsG Tir`
und `TRDG` bei Vwgh, Vfgh, Lvwg und Justiz. Zu den hier modellierten Bestimmungen wurde keine Aussage gefunden. Gefunden
wurden: VwGH 2. 7. 2024, Ro 2021/08/0011 (`ECLI:AT:VWGH:2024:RO2021080011.J05` und `.J07`, zu § 3 TRDG und der Ausnahme
vom Entgeltbegriff für Notärzte nach § 49 Abs 3 Z 26a ASVG) und VfGH 20. 6. 2018, G117/2017
(`ECLI:AT:VFGH:2018:G117.2017`, Antrag zu Bestimmungen des TRDG mangels Präjudizialität zurückgewiesen). Beide
entscheiden nichts, was das Modell rechnet. Zwei ältere Entscheidungen betreffen das Vorgängergesetz und sind nicht
ausgewertet.

## Befunde

* **Ohne Nächtigungen hängt der Beitrag nicht von der Länge des Jahres ab** (`beitrag_ohne_naechtigung``, ausgewiesen): Jeder Hauptwohnsitz
  kostet 4 Euro im Jahr (Ausgangsbetrag von 2009; § 11 Abs 4 sichert ihn mit dem Verbraucherpreisindex wert, das ist nicht gerechnet), gleichgültig ob das Jahr 365 oder 366 Tage hat. Erst die Nächtigungen werden auf die Tageszahl
  umgelegt.
* **Der Beitrag sinkt nie, wenn Einwohner oder Nächtigungen hinzukommen** (`beitrag_monoton_hauptwohnsitze`,
  `beitrag_monoton_naechtigungen`); die Monotonie gilt für die abgeschnittene Cent-Form (schwach: durch das Abschneiden
  kann ein Schritt gleich bleiben).
* **Die Aufnahme am 1. Jänner ergibt den vollen Jahresbetrag** (`aufnahme_am_jahresanfang_voll`), und jede spätere Aufnahme
  zahlt höchstens diesen Betrag (`aliquot_unter_voll`): Die Aliquotierung nach § 18 Abs 2 greift nur bei einem späteren
  Aufnahmetag.

## Lesarten und Anwendungen

* **Lesart (Zähler):** Der Satz „Summe …, dividiert durch die Anzahl der Tage“ wird so gelesen, dass nur die Nächtigungen durch
  die Tageszahl geteilt werden (EWG = Hauptwohnsitze + Nächtigungen / Tage). Das Modell rechnet so. Die andere grammatische
  Lesart, die ganze Summe durch die Tage zu teilen, ergäbe für 2 000 Hauptwohnsitze 8 000 Euro geteilt durch 365, also
  rund 22 Euro statt 8 000 Euro, und würde den Gemeindebeitrag auf einen Bruchteil des Sinnvollen drücken. Die Materialien
  (ErläutRV, Landtag Tirol 318/2009) sind nicht geprüft; die Lesart ist offen und bleibt offen.
* **Lesart (Rechnung):** Das Gesetz sagt nicht, ob und wie gerundet wird. Das Modell rechnet mit ganzen Cent und schneidet ab
  (`beitragGanzCent`); das ist eine Darstellung, kein Gesetzesbefehl.
* **Lesart (aliquot):** Der aliquote Teil ist die Zahl der Tage von der Aufnahme bis zum Jahresende im Verhältnis zur
  Tageszahl des Jahres (`aliquotTage`). Das Gesetz nennt die Berechnung nicht; die Lesart folgt dem üblichen Verständnis
  eines Tagesanteils.
* **Anwendung:** Die Beispiele rechnen einen erfundenen Fall mit erfundenen Zahlen; sie sagen nichts über eine echte
  Gemeinde.

## Nicht modelliert

* § 10 TRDG (Kostentragung bei Rettungseinsätzen, mutwillige Veranlassung): nicht Teil dieses Moduls.
* Die Verteilung des Gesamtbeitrags auf die Gemeinden nach § 11 Abs 2 (Finanzkraft nach § 21 Abs 5 des Tiroler
  Mindestsicherungsgesetzes): Die Finanzkraft wird hier nicht berechnet; eine Verteilung ist deshalb nicht modelliert.
* Die vierteljährliche Fälligkeit (25 v. H. zum Quartalsende, § 11 Abs 3) und der Bescheid nach § 11 Abs 3.
* Die Wertsicherung nach § 11 Abs 4 (Verbraucherpreisindex 2005): Der Betrag hier ist der Betrag der Fassung vom
  14. Dezember 2026 vor einer Anpassung.
* Die Abgabepflicht nach dem Tiroler Aufenthaltsabgabegesetz 2003: Die Nächtigungszahl ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 Abs 1, § 18 Abs 2 TRDG (Gemeindebeitrag nach Abs 1 ohne Abs 2 und 4, Aufnahme im Jahreslauf) | `beitrag_monoton_naechtigungen`, `beitrag_monoton_hauptwohnsitze`, `aliquot_unter_voll`

namespace AustrianLawLean.TRDG.Kosten

/-- Tatsachen einer Gemeinde für das Jahr, in dem der Beitrag berechnet wird. Alle Felder sind Pflichtfelder. -/
structure Gemeinde where
  /-- Personen mit Hauptwohnsitz nach der letzten Volkszählung (§ 11 Abs 1). -/
  hauptwohnsitze : Nat
  /-- Nächtigungen im vorangegangenen Kalenderjahr, die der Aufenthaltsabgabe unterlagen (§ 11 Abs 1). -/
  naechtigungen : Nat
  /-- Anzahl der Tage des zu berechnenden Jahres (§ 11 Abs 1, Nenner der Nächtigungen). -/
  tage : Nat

/-- Der Betrag in Cent, abgeschnitten (Darstellung; das Gesetz regelt keine Rundung). § 11 Abs 1: 4,– Euro = 400 Cent je
    Einwohnergleichwert; EWG = Hauptwohnsitze + Nächtigungen / Tage (Lesart, siehe Dateikopf), also
    400 · (Hauptwohnsitze · Tage + Nächtigungen) / Tage Cent. -/
def Gemeinde.beitragGanzCent (g : Gemeinde) : Nat :=
  400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) / g.tage

/-- § 18 Abs 2 (Lesart): Ist die Aufnahme am Tag `aufnahmeTag` (1 = 1. Jänner), zahlt die Gemeinde für den restlichen Teil des
    Jahres, also die Tage von der Aufnahme bis zum Jahresende. Der Tag 1 ergibt die vollen Tage; ein Tag nach dem Jahresende
    ergibt nichts. -/
def aliquotTage (tage aufnahmeTag : Nat) : Nat :=
  if aufnahmeTag = 0 then 0
  else if aufnahmeTag ≤ tage then tage + 1 - aufnahmeTag
  else 0

/-- Der Betrag nach § 18 Abs 2 in Cent, abgeschnitten: der Vollbetrag mal `aliquotTage` durch die Tageszahl. -/
def Gemeinde.beitragAufnahmeTag (g : Gemeinde) (aufnahmeTag : Nat) : Nat :=
  400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) * aliquotTage g.tage aufnahmeTag / (g.tage * g.tage)

/-- § 11 Abs 1, Entfaltung der Definition: Ohne Nächtigungen ist der Beitrag 4 Euro je Hauptwohnsitz, unabhängig von der
    Tageszahl. -/
theorem beitrag_ohne_naechtigung (H T : Nat) (hpos : 0 < T) :
    (⟨H, 0, T⟩ : Gemeinde).beitragGanzCent = 400 * H := by
  unfold Gemeinde.beitragGanzCent
  rw [Nat.add_zero, ← Nat.mul_assoc]
  exact Nat.mul_div_cancel _ hpos

/-- § 11 Abs 1, Monotonie in den Hauptwohnsitzen: Bei gleicher Tageszahl und gleichen Nächtigungen sinkt der Beitrag nie,
    wenn Hauptwohnsitze hinzukommen. -/
theorem beitrag_monoton_hauptwohnsitze (a b : Gemeinde) (htage : a.tage = b.tage)
    (hh : a.hauptwohnsitze ≤ b.hauptwohnsitze) (hn : a.naechtigungen = b.naechtigungen) :
    a.beitragGanzCent ≤ b.beitragGanzCent := by
  unfold Gemeinde.beitragGanzCent
  rw [htage, hn]
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  exact Nat.add_le_add_right (Nat.mul_le_mul_right _ hh) _

/-- § 11 Abs 1, Monotonie in den Nächtigungen: Bei gleicher Tageszahl und gleichen Hauptwohnsitzen sinkt der Beitrag nie,
    wenn Nächtigungen hinzukommen. -/
theorem beitrag_monoton_naechtigungen (a b : Gemeinde) (htage : a.tage = b.tage)
    (hn : a.naechtigungen ≤ b.naechtigungen) (hh : a.hauptwohnsitze = b.hauptwohnsitze) :
    a.beitragGanzCent ≤ b.beitragGanzCent := by
  unfold Gemeinde.beitragGanzCent
  rw [htage, hh]
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  exact Nat.add_le_add_left hn _

/-- § 18 Abs 2: Der aliquote Betrag bleibt nie über dem Vollbetrag. -/
theorem aliquot_unter_voll (g : Gemeinde) (t : Nat) (hpos : 0 < g.tage) :
    g.beitragAufnahmeTag t ≤ g.beitragGanzCent := by
  unfold Gemeinde.beitragAufnahmeTag Gemeinde.beitragGanzCent
  have hA : aliquotTage g.tage t ≤ g.tage := by
    unfold aliquotTage
    split
    · exact Nat.zero_le _
    · split
      · omega
      · exact Nat.zero_le _
  calc 400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) * aliquotTage g.tage t / (g.tage * g.tage)
      ≤ 400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) * g.tage / (g.tage * g.tage) :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ hA)
    _ = 400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) / g.tage :=
        Nat.mul_div_mul_right _ _ hpos

/-- § 18 Abs 2 (Lesart) mit § 11 Abs 1: Die Aufnahme am 1. Jänner (Tag 1) ergibt den Vollbetrag. -/
theorem aufnahme_am_jahresanfang_voll (g : Gemeinde) (hpos : 0 < g.tage) :
    g.beitragAufnahmeTag 1 = g.beitragGanzCent := by
  unfold Gemeinde.beitragAufnahmeTag Gemeinde.beitragGanzCent
  have h2 : 1 ≤ g.tage := hpos
  have hal : aliquotTage g.tage 1 = g.tage := by
    unfold aliquotTage
    simp [h2]
  rw [hal]
  exact Nat.mul_div_mul_right _ _ hpos

/-- Beispiel (§ 11 Abs 1): 2 000 Hauptwohnsitze, keine Nächtigungen: 2 000 · 4 Euro = 8 000 Euro, in beiden Jahreslängen gleich. -/
example : (⟨2000, 0, 365⟩ : Gemeinde).beitragGanzCent = 800000 := by decide
example : (⟨2000, 0, 366⟩ : Gemeinde).beitragGanzCent = 800000 := by decide

/-- Beispiel (§ 11 Abs 1, Nächtigungen): 365 Nächtigungen in einem Jahr mit 365 Tagen sind ein Einwohnergleichwert, also 4 Euro. -/
example : (⟨0, 365, 365⟩ : Gemeinde).beitragGanzCent = 400 := by decide

/-- Beispiel (§ 18 Abs 2, Lesart): dieselbe Gemeinde mit 2 000 Hauptwohnsitzen und 365 Tagen, Aufnahme am 1. Juli (Tag 182):
    184 Tage bis 31. Dezember, also 800 000 · 184 / 365 Cent, abgeschnitten 403 287 Cent (4 032,87 Euro). -/
example : (⟨2000, 0, 365⟩ : Gemeinde).beitragAufnahmeTag 182 = 403287 := by decide

/-- Beispiel (§ 18 Abs 2, Grenzen): Tag 0 zahlt nichts; Tag 1 ergibt alle 365 Tage; Tag 365 einen Tag; Tag 366 nichts. -/
example : aliquotTage 365 0 = 0 ∧ aliquotTage 365 1 = 365 ∧ aliquotTage 365 365 = 1 ∧ aliquotTage 365 366 = 0 := by
  decide

end AustrianLawLean.TRDG.Kosten

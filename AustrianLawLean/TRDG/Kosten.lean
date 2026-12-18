/-!
# Gemeindebeitrag nach § 11 Abs 1 im Tiroler Rettungsdienst, mit Übergangsregel § 18 Abs 2 TRDG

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

**Umfang:** Das Modul rechnet nur den **ersten** Beitrag nach § 11 Abs 1. § 11 Abs 2 verlangt von den Gemeinden „weiters“
einen zweiten Beitrag; die Gemeinde zahlt also insgesamt mehr als hier berechnet. Der Beitrag ist nach § 11 Abs 4 an den
Verbraucherpreisindex 2005 wertgesichert („Der Beitrag der Gemeinden wird durch Bindung an den … Verbraucherpreisindex 2005 …
wertgesichert.“, `LTI40035814`); die Zahlen hier sind Beträge ohne diese Anpassung und keine Beträge eines bestimmten Jahres.
§ 18 trägt die Überschrift „Übergangsbestimmungen“: Abs 2 knüpft an den Zeitpunkt nach Abs 1 an, den im kundgemachten Vertrag
nach § 3 Abs 3 festgelegten Zeitpunkt der Aufnahme der Aufgaben des öffentlichen Rettungsdienstes (Einführungszeit, 2009); das
Modul rechnet die Aliquotierung als Formel, ohne zu sagen, wann ein solcher Zeitpunkt heute noch eintreten kann.

## Rechtsprechung

Keine. Abfragen am 14. Dezember 2026 (`ris.py judikatur`) mit den Suchbegriffen Tiroler Rettungsdienstgesetz und
Rettungsdienst bei Vfgh, Vwgh und Lvwg: jeweils 0 Treffer.

## Befunde

* **Ohne Nächtigungen hängt der Beitrag nach § 11 Abs 1 nicht von der Länge des Jahres ab** (`beitrag_ohne_naechtigung`;
  ausgewiesen, folgt aus der Definition der Lesart des Zählers): Jeder Hauptwohnsitz kostet 4 Euro im Jahr, gleichgültig ob
  das Jahr 365 oder 366 Tage hat, **nach der Lesart des Zählers** (siehe unten) und ohne Wertsicherung und ohne den zweiten
  Beitrag des Abs 2. Erst die Nächtigungen werden auf die Tageszahl umgelegt.
* **Bei gleicher Tageszahl sinkt der Beitrag nie, wenn Einwohner oder Nächtigungen hinzukommen**
  (`beitrag_monoton_hauptwohnsitze`, `beitrag_monoton_naechtigungen`, Voraussetzung: gleiche Tageszahl und das jeweils andere
  Feld gleich); die Monotonie gilt für die abgeschnittene Cent-Form (schwach: durch das Abschneiden kann ein Schritt gleich
  bleiben).
* **Die Aufnahme am 1. Jänner ergibt den vollen Jahresbetrag nach Abs 1** (`aufnahme_am_jahresanfang_voll`; ausgewiesen, folgt
  aus der Definition), und jede spätere Aufnahme zahlt höchstens diesen Betrag (`aliquot_hoechstens_voll`): Die Aliquotierung
  nach § 18 Abs 2 greift nur bei einem späteren Aufnahmetag, und zwar nach der Lesart (aliquot) unten.

## Lesarten und Anwendungen

* **Lesart (Zähler):** Der Satz „Summe …, dividiert durch die Anzahl der Tage“ wird so gelesen, dass nur die Nächtigungen durch
  die Tageszahl geteilt werden (EWG = Hauptwohnsitze + Nächtigungen / Tage). Das Modell rechnet so. Die andere grammatische
  Lesart, die ganze Summe durch die Tage zu teilen (`beitragAndereLesartCent`), ergäbe für 2 000 Hauptwohnsitze 21,91 Euro
  statt 8 000 Euro (`lesarten_unterscheiden_sich`, ein Zahlenbeispiel, kein Allsatz); ob der Gesetzgeber das so gewollt hat,
  sagt der Wortlaut nicht ausdrücklich. Die Materialien
  (ErläutRV, Landtag Tirol 318/2009) sind nicht geprüft; die Lesart ist offen und steht hier als Lesart (Zahlenvergleich `lesarten_unterscheiden_sich`).
* **Lesart (Rechnung):** Das Gesetz sagt nicht, ob und wie gerundet wird. Das Modell rechnet mit ganzen Cent und schneidet ab
  (`beitragGanzCent`); das ist eine Darstellung, kein Gesetzesbefehl.
* **Lesart (aliquot):** Der Aufnahmetag zählt mit (184 Tage ab dem 1. Juli, nicht 183), und der Teil wird nach Tagen, nicht nach Monaten gerechnet (6/12 wären 50 %, 184/365 sind 50,4 %). Der aliquote Teil ist die Zahl der Tage von der Aufnahme bis zum Jahresende im Verhältnis zur
  Tageszahl des Jahres (`aliquotTage`). Das Gesetz nennt die Berechnung nicht; die Lesart folgt dem üblichen Verständnis
  eines Tagesanteils.
* **Anwendung:** Die Beispiele rechnen einen erfundenen Fall mit erfundenen Zahlen; sie sagen nichts über eine echte
  Gemeinde.

## Nicht modelliert

* § 18 Abs 1 (Fortbestand der Pflicht der Gemeinden nach dem Tiroler Rettungsgesetz bis zum Aufnahmezeitpunkt) und Abs 3
  (beauftragte Rettungsorganisationen gelten als Rettungseinrichtungen): nicht modelliert; `aufnahmeTag ≤ 1` (auch 0) gilt als
  Vollbetrag, eine Aufnahme in einem früheren Jahr hat keine eigene Eingabe.
* § 10 TRDG (Kostentragung bei Rettungseinsätzen, mutwillige Veranlassung): nicht Teil dieses Moduls.
* § 11 Abs 2 (zweiter, „weiters“ zu entrichtender Beitrag der Gemeinden und die Verteilung des Gesamtbeitrags auf die
  Gemeinden nach der Finanzkraft nach § 21 Abs 5 des Tiroler Mindestsicherungsgesetzes): Die Finanzkraft wird hier nicht
  berechnet; der zweite Beitrag und die Verteilung sind nicht modelliert, der hier berechnete Betrag ist also nicht die
  gesamte Zahlungspflicht der Gemeinde. § 18 Abs 2 verweist auf Abs 1 **und** 2; das Modell rechnet nur Abs 1.
* Die vierteljährliche Fälligkeit (25 v. H. zum Quartalsende, § 11 Abs 3) und der Bescheid nach § 11 Abs 3.
* Die Wertsicherung nach § 11 Abs 4 (Verbraucherpreisindex 2005): Der Betrag hier ist der Betrag des Wortlauts von
  Abs 1 vor einer Anpassung; wie die Wertsicherung rechnet, ist nicht modelliert.
* Die Abgabepflicht nach dem Tiroler Aufenthaltsabgabegesetz 2003: Die Nächtigungszahl ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 Abs 1, § 18 Abs 2 TRDG (Gemeindebeitrag nach Abs 1 ohne Abs 2 und 4, Aufnahme im Jahreslauf) | `lesarten_unterscheiden_sich`, `beitrag_monoton_hauptwohnsitze`, `aliquot_hoechstens_voll`

namespace AustrianLawLean.TRDG.Kosten

/-- Tatsachen einer Gemeinde für das Jahr, in dem der Beitrag berechnet wird. Alle Felder sind Pflichtfelder. -/
structure Gemeinde where
  /-- Personen mit Hauptwohnsitz nach der letzten Volkszählung (§ 11 Abs 1). -/
  hauptwohnsitze : Nat
  /-- Nächtigungen im vorangegangenen Kalenderjahr, die der Aufenthaltsabgabe unterlagen (§ 11 Abs 1). -/
  naechtigungen : Nat
  /-- Anzahl der Tage des zu berechnenden Jahres (§ 11 Abs 1, Nenner der Nächtigungen). -/
  tage : Nat
  /-- Ein Jahr hat mindestens einen Tag (sonst gäbe es keine Division durch die Anzahl der Tage). -/
  tage_pos : 0 < tage

/-- Der Betrag in Cent, abgeschnitten (Darstellung; das Gesetz regelt keine Rundung). § 11 Abs 1: 4,– Euro = 400 Cent je
    Einwohnergleichwert; EWG = Hauptwohnsitze + Nächtigungen / Tage (Lesart, siehe Dateikopf), also
    400 · (Hauptwohnsitze · Tage + Nächtigungen) / Tage Cent. -/
def Gemeinde.beitragGanzCent (g : Gemeinde) : Nat :=
  400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) / g.tage

/-- Die andere Lesart des Zählers (§ 11 Abs 1 Satz 2): die ganze Summe aus Hauptwohnsitzen und Nächtigungen durch die Tage,
    in Cent abgeschnitten. Nur zum Vergleich; das Modell rechnet mit `beitragGanzCent`. -/
def Gemeinde.beitragAndereLesartCent (g : Gemeinde) : Nat :=
  400 * (g.hauptwohnsitze + g.naechtigungen) / g.tage

/-- § 18 Abs 2 (Lesart): Ist die Aufnahme am Tag `aufnahmeTag` (1 = 1. Jänner), zahlt die Gemeinde für den restlichen Teil des
    Jahres, also die Tage von der Aufnahme bis zum Jahresende. Ein Tag bis 1 (nicht später als der 1. Jänner) ergibt die vollen
    Tage; ein Tag nach dem Jahresende ergibt nichts. -/
def aliquotTage (tage aufnahmeTag : Nat) : Nat :=
  if aufnahmeTag ≤ 1 then tage
  else if aufnahmeTag ≤ tage then tage + 1 - aufnahmeTag
  else 0

/-- Der Betrag nach § 18 Abs 2 in Cent, abgeschnitten: der Vollbetrag mal `aliquotTage` durch die Tageszahl. -/
def Gemeinde.beitragAufnahmeTag (g : Gemeinde) (aufnahmeTag : Nat) : Nat :=
  400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) * aliquotTage g.tage aufnahmeTag / (g.tage * g.tage)

/-- § 11 Abs 1, ausgewiesen (Entfaltung der Definition): Ohne Nächtigungen ist der Beitrag 4 Euro je Hauptwohnsitz, unabhängig von der
    Tageszahl. -/
theorem beitrag_ohne_naechtigung (H T : Nat) (hpos : 0 < T) :
    (⟨H, 0, T, hpos⟩ : Gemeinde).beitragGanzCent = 400 * H := by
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
theorem aliquot_hoechstens_voll (g : Gemeinde) (t : Nat) :
    g.beitragAufnahmeTag t ≤ g.beitragGanzCent := by
  have hpos := g.tage_pos
  unfold Gemeinde.beitragAufnahmeTag Gemeinde.beitragGanzCent
  have hA : aliquotTage g.tage t ≤ g.tage := by
    unfold aliquotTage
    split
    · exact Nat.le_refl _
    · split
      · omega
      · exact Nat.zero_le _
  calc 400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) * aliquotTage g.tage t / (g.tage * g.tage)
      ≤ 400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) * g.tage / (g.tage * g.tage) :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ hA)
    _ = 400 * (g.hauptwohnsitze * g.tage + g.naechtigungen) / g.tage :=
        Nat.mul_div_mul_right _ _ hpos

/-- § 18 Abs 2 (Lesart) mit § 11 Abs 1, ausgewiesen (Entfaltung): Die Aufnahme am 1. Jänner (Tag 1) ergibt den Vollbetrag. -/
theorem aufnahme_am_jahresanfang_voll (g : Gemeinde) :
    g.beitragAufnahmeTag 1 = g.beitragGanzCent := by
  have hpos := g.tage_pos
  unfold Gemeinde.beitragAufnahmeTag Gemeinde.beitragGanzCent
  have hal : aliquotTage g.tage 1 = g.tage := by
    unfold aliquotTage
    simp
  rw [hal]
  exact Nat.mul_div_mul_right _ _ hpos

/-- Beispiel (§ 11 Abs 1): 2 000 Hauptwohnsitze, keine Nächtigungen: 2 000 · 4 Euro = 8 000 Euro, in beiden Jahreslängen gleich. -/
example : (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragGanzCent = 800000 := by decide
example : (⟨2000, 0, 366, by decide⟩ : Gemeinde).beitragGanzCent = 800000 := by decide

/-- Beispiel (§ 11 Abs 1, Nächtigungen): 365 Nächtigungen in einem Jahr mit 365 Tagen sind ein Einwohnergleichwert, also 4 Euro. -/
example : (⟨0, 365, 365, by decide⟩ : Gemeinde).beitragGanzCent = 400 := by decide

/-- Beispiel (Lesart des Zählers): Nach der anderen Lesart wären es für 2 000 Hauptwohnsitze 2 191 Cent (21,91 Euro) statt
    800 000 Cent; das Modell zeigt den Unterschied, es entscheidet ihn nicht. -/
theorem lesarten_unterscheiden_sich :
    (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragAndereLesartCent = 2191 ∧
    (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragGanzCent = 800000 := by decide

/-- Beispiel (§ 18 Abs 2, Lesart, nur Abs 1 gerechnet): dieselbe Gemeinde mit 2 000 Hauptwohnsitzen und 365 Tagen, Aufnahme
    nach dem Vertrag am 1. Juli (Tag 182): 184 Tage bis 31. Dezember, also 800 000 · 184 / 365 Cent, abgeschnitten 403 287 Cent
    (4 032,87 Euro). Ein erfundener Fall der Formel; § 18 ist Übergangsrecht. -/
example : (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragAufnahmeTag 182 = 403287 := by decide

/-- Beispiel (§ 18 Abs 2, Grenzen): Tag 0 und Tag 1 ergeben alle 365 Tage; Tag 2 364; Tag 365 einen Tag; Tag 366 nichts. -/
example : aliquotTage 365 0 = 365 ∧ aliquotTage 365 1 = 365 ∧ aliquotTage 365 2 = 364 ∧ aliquotTage 365 365 = 1 ∧
    aliquotTage 365 366 = 0 := by
  decide

end AustrianLawLean.TRDG.Kosten

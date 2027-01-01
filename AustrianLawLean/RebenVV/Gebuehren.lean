import AustrianLawLean.Grundlagen.Datum

/-!
# Rebenverkehrsverordnung: Gebühren für Untersuchungen (§ 6 Abs 1 bis 4 und 7, § 7 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: § 6 (`NOR40036195`), § 7 (`NOR40225704`), Rebenverkehrsverordnung (Gesetzesnummer `10010987`), Fassung vom 1. Jänner 2027
(RIS). § 6 Abs 1 bis 4 und 7 in dieser Fassung; § 7 Abs 3 sagt, dass § 6 Abs 4 und 7 in der Fassung der Verordnung BGBl. II Nr. 27/2002 mit 1. Jänner 2002 in Kraft getreten sind.
Die Fassungen vor dem 1. Jänner 2002 sind nicht modelliert (§ 7 Abs 1 und 2 nennen nur Abs 4 und 8 von 1997).

Zitate (wörtlich):
* § 6 Abs 1: „Für Untersuchungen ist eine Grundgebühr von 64 Punkten und eine Gebühr für den Zeitaufwand von 16 Punkten für jede
  angefangene halbe Stunde zu entrichten.“
* § 6 Abs 2: „Für Untersuchungen anläßlich der Ausfuhr in Drittländer, bei denen die Sendung dem Kontrollorgan vorgeführt wird, ist
  eine Grundgebühr von 8 Punkten und eine Gebühr für den Zeitaufwand von 16 Punkten je angefangene halbe Stunde zu entrichten.“
* § 6 Abs 3: „Wird eine Untersuchung gemäß Abs. 2 auf Verlangen des Antragstellers außerhalb der Dienstzeit durchgeführt, so erhöht
  sich die Gebühr um ein Pauschale von 16 Punkten.“
* § 6 Abs 4: „Ein Punkt der in den Absätzen 1 bis 3 festgelegten Gebühren entspricht einem Betrag von 0,98 Euro.“
* § 6 Abs 7: „Bei der Verrechnung der Gebühren ist die Endsumme auf volle 10 Eurocent abzurunden oder aufzurunden. Hiebei werden Beträge
  bis einschließlich 4 Eurocent abgerundet, Beträge ab 5 Eurocent aufgerundet.“

Lesarten (nicht im Gesetz entschieden):
* **Angefangene halbe Stunde:** Jede begonnene halbe Stunde zählt voll; Dauer in Minuten als Eingabe, die 0 Minuten ergeben keine
  Zeitgebühr (Annahme).
* **Ausfuhr ohne Vorführung:** § 6 Abs 2 gilt nur, wenn die Sendung vorgeführt wird. Nach dem allgemeinen Wortlaut liegt § 6 Abs 1
  nahe; als Gegenlesart kommt Abs 6 (Abrechnung nach Aufwand) in Betracht. Das ist nicht entschieden, das Modell gibt deshalb `none` aus.
* **Beitrag zur Förderung der Pflanzengesundheit (§ 6 Abs 9, 0,8 Cent je Rebe):** nicht modelliert, weil das Gesetz keine Rundung
  dafür nennt.

Zählweise: Beträge in Cent, Punkte als `Nat`. Ein Punkt sind 98 Cent (§ 6 Abs 4).

## Geltungsbeginn

Der Punktwert von 98 Cent und die Rundung nach § 6 Abs 7 gelten ab 1. Jänner 2002 (§ 7 Abs 3). Für ein Datum davor gibt
`gebuehrCentAm` `none` aus.

## Rechtsprechung

Abgefragt im RIS (Vwgh) zu „Rebenverkehrsverordnung“: keine Entscheidung. Kein Rechtssatz zu § 6.

## Befunde

* **Die Rundung ändert den Betrag um höchstens 5 Cent (`rundeZehnCent_abweichung`).** Beträge bis 4 Cent über einer vollen Zehnercent-Stufe
  fallen auf diese Stufe, ab 5 Cent geht es auf die nächste: ein Ergebnis mit Cent-Rest 5 wird aufgerundet.
* **Eine halbe Stunde mehr kann die Gebühr um 16 Punkte (15,68 Euro vor Rundung) erhöhen:** 30 Minuten ergeben eine halbe Stunde,
  31 Minuten zwei (`halbeStunden_grenze`).


## Nicht modelliert

* § 6 Abs 5 (Reisekosten), Abs 6 (sonstige Untersuchungen nach Aufwand), Abs 8 (Gebührenanteile von 80 % und 20 %) und Abs 9
  (Beitrag von 0,8 Cent je bewilligter Rebe; ohne Rundungsregel).

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10010987/p6/abs5: Reisekosten nach der Reisegebührenvorschrift: Aufwand, keine feste Zahl.
* @nicht-modelliert 10010987/p6/abs6: Sonstige Untersuchungen nach Aufwand: keine Zahl im Gesetz.
* @nicht-modelliert 10010987/p6/abs8: Gebührenanteil von 80 % bei mittelbarer Bundesverwaltung: Verteilung, nicht modelliert.
* @nicht-modelliert 10010987/p6/abs9: Beitrag zur Förderung der Pflanzengesundheit: keine Rundungsregel im Gesetz.
* @nicht-modelliert 10010987/p7: Geltungsregel der Fassungen: nur als Geltungsbeginn von `gebuehrCentAm` berücksichtigt.
* Fassungen vor dem 1. Jänner 2002.
* §§ 1 bis 5 und Anlagen 1 bis 7 (Anerkennung, Anforderungen an das Vermehrungsgut, Fristen 15. September und 15. November in § 2),
  darunter die Aufbewahrung der Begleitdokumente für mindestens 18 Monate (Anlage 7). Anlage 3 liegt nur als PDF vor und ist nicht gelesen.

-/

-- Modultabelle: § 6 Abs 1 bis 4 und 7 Rebenverkehrsverordnung (Grundgebühr 64 Punkte, 16 je halbe Stunde, 0,98 Euro je Punkt, Rundung auf 10 Cent) | `rundeZehnCent_vielfach`, `rundeZehnCent_abweichung`

namespace AustrianLawLean.RebenVV.Gebuehren

open AustrianLawLean.Grundlagen

/-- Grundgebühr für Untersuchungen in Punkten (§ 6 Abs 1). -/
def grundPunkte : Nat := 64

/-- Zeitgebühr je angefangene halbe Stunde in Punkten (§ 6 Abs 1 und 2). -/
def zeitPunkteJeHalbeStunde : Nat := 16

/-- Grundgebühr für Ausfuhrsendungen mit Vorführung in Punkten (§ 6 Abs 2). -/
def grundPunkteAusfuhr : Nat := 8

/-- Pauschale außerhalb der Dienstzeit in Punkten (§ 6 Abs 3). -/
def pauschalePunkte : Nat := 16

/-- @key 10010987/p6/abs4
    Wert eines Punktes in Cent (§ 6 Abs 4: 0,98 Euro). -/
def punktwertCent : Nat := 98

/-- Zahl der angefangenen halben Stunden für `minuten` Minuten (§ 6 Abs 1, Lesart: jede begonnene halbe Stunde zählt). -/
def halbeStunden (minuten : Nat) : Nat := (minuten + 29) / 30

/-- @key 10010987/p6/abs1
    Punkte einer Untersuchung nach § 6 Abs 1 bei `minuten` Minuten Zeitaufwand. -/
def punkteUntersuchung (minuten : Nat) : Nat :=
  grundPunkte + zeitPunkteJeHalbeStunde * halbeStunden minuten

/-- @key 10010987/p6/abs2
    @key 10010987/p6/abs3
    Punkte einer Ausfuhr-Untersuchung nach § 6 Abs 2 und 3. `vorgefuehrt` und `ausserDienstAufVerlangen` sind Tatsachen
    (Pflichtangaben). Ohne Vorführung gibt das Modell `none` aus, weil die Regel dann nicht gilt. -/
def punkteAusfuhr (minuten : Nat) (vorgefuehrt ausserDienstAufVerlangen : Bool) : Option Nat :=
  if vorgefuehrt then
    some (grundPunkteAusfuhr + zeitPunkteJeHalbeStunde * halbeStunden minuten
      + (if ausserDienstAufVerlangen then pauschalePunkte else 0))
  else none

/-- @key 10010987/p6/abs7
    Rundung der Endsumme in Cent auf volle 10 Cent (§ 6 Abs 7): Rest bis 4 ab, Rest ab 5 auf. -/
def rundeZehnCent (c : Nat) : Nat :=
  if c % 10 ≤ 4 then c - c % 10 else c - c % 10 + 10

/-- Gebühr in Cent für `punkte` Punkte, gerundet (§ 6 Abs 4 und 7). Lesart: die Rundung gilt je Untersuchung als Endsumme,
    weil § 6 Abs 7 von der „Endsumme“ spricht; eine Gesamtrechnung über mehrere Untersuchungen ist nicht modelliert. -/
def gebuehrCent (punkte : Nat) : Nat :=
  rundeZehnCent (punkte * punktwertCent)

/-- @key 10010987/p7/abs3
    Gebühr in Cent am Stichtag `stichtag`: die Regel gilt ab 1. Jänner 2002 (§ 7 Abs 3). `none` davor oder bei ungültigem Datum. -/
def gebuehrCentAm (stichtag : Datum) (punkte : Nat) : Option Nat :=
  if stichtag.gueltig && Datum.le ⟨2002, 1, 1⟩ stichtag then some (gebuehrCent punkte) else none

/-- **Satz (Rundung auf Zehncent):** Das Ergebnis ist ein volles Vielfaches von 10 Cent. -/
theorem rundeZehnCent_vielfach (c : Nat) : rundeZehnCent c % 10 = 0 := by
  unfold rundeZehnCent
  split <;> omega

/-- **Satz (Rundungsabweichung):** Die gerundete Summe weicht höchstens um 5 Cent von der ungerundeten ab, in beide Richtungen. -/
theorem rundeZehnCent_abweichung (c : Nat) : rundeZehnCent c ≤ c + 5 ∧ c ≤ rundeZehnCent c + 4 := by
  unfold rundeZehnCent
  split <;> omega

/-- **Satz (Zeitgebühr, ausgewiesen):** Eine Untersuchung von `m` Minuten hat 64 Punkte Grundgebühr und je begonnener halber Stunde 16 Punkte dazu. -/
theorem punkteUntersuchung_eq (m : Nat) :
    punkteUntersuchung m = 64 + 16 * ((m + 29) / 30) := by
  rfl

/-- **Satz (Ausfuhr ohne Vorführung):** Die Regel des § 6 Abs 2 gilt nur bei Vorführung; sonst gibt das Modell keine Punkte aus. -/
theorem punkteAusfuhr_ohne_vorfuehrung (m : Nat) (b : Bool) : punkteAusfuhr m false b = none := by
  simp [punkteAusfuhr]

/-- **Satz (Pauschale):** Die Pauschale von 16 Punkten kommt nur zu einer Ausfuhr-Untersuchung mit Vorführung hinzu, wenn sie außerhalb der Dienstzeit
    auf Verlangen durchgeführt wird. -/
theorem punkteAusfuhr_pauschale (m : Nat) :
    punkteAusfuhr m true true = (punkteAusfuhr m true false).map (· + 16) := by
  simp [punkteAusfuhr, pauschalePunkte]

/-- Beispiel (Grundgebühr, Nicht-Leerheit): Eine Untersuchung ohne Zeitaufwand kostet 64 Punkte, 62,72 Euro, gerundet 62,70 Euro. -/
example : gebuehrCent (punkteUntersuchung 0) = 6270 := by decide

/-- **Satz (Grenze der halben Stunde):** 30 Minuten ergeben eine halbe Stunde, 31 Minuten zwei, 0 Minuten keine (Annahme). -/
theorem halbeStunden_grenze : halbeStunden 30 = 1 ∧ halbeStunden 31 = 2 ∧ halbeStunden 0 = 0 := by decide

/-- Beispiel (Rundungsgrenze): 4 Cent fallen ab, 5 Cent steigen auf; 9998 Cent werden 10000. -/
example : rundeZehnCent 4 = 0 ∧ rundeZehnCent 5 = 10 ∧ rundeZehnCent 9998 = 10000 := by decide

/-- Beispiel (Ausfuhr): 45 Minuten mit Vorführung während der Dienstzeit: 8 + 2·16 = 40 Punkte, 39,20 Euro. -/
example : gebuehrCent ((punkteAusfuhr 45 true false).getD 0) = 3920 := by decide

/-- Beispiel (Ausfuhr außerhalb der Dienstzeit auf Verlangen): 40 + 16 = 56 Punkte, 54,88 Euro, gerundet 54,90 Euro. -/
example : gebuehrCent ((punkteAusfuhr 45 true true).getD 0) = 5490 := by decide

/-- Beispiel (Geltungsbeginn): am 31. Dezember 2001 gibt es keine Gebühr nach dieser Fassung, am 1. Jänner 2002 schon. -/
example : gebuehrCentAm ⟨2001, 12, 31⟩ 64 = none ∧ gebuehrCentAm ⟨2002, 1, 1⟩ 64 = some 6270 := by decide

end AustrianLawLean.RebenVV.Gebuehren

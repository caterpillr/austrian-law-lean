import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Veranstaltungsgesetz 2020: Anmeldeverfahren, Entscheidungsfristen und Vorlaufzeiten

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Veranstaltungsgesetz 2020
(Wr. VG, Gesetzesnummer 20000607): § 14 (`LWI40017599`, ab 1. Juli 2025), § 15 (`LWI40017600`, ab 1. Juli 2025), § 16
(`LWI40017615`, ab 1. Juli 2026), § 17 (`LWI40014310`, ab 1. Dezember 2020), § 21 (`LWI40014314`, ab 1. Dezember 2020),
§ 23 Abs 8 (`LWI40017603`, ab 1. Juli 2025).

Zitate:
* **§ 16 Abs 1 Satz 3 Wr. VG:** „Die Veranstaltung darf erst nach rechtskräftiger Eignungsfeststellung durchgeführt werden.“
* **§ 16 Abs 3 Z 7 und 8 Wr. VG:** „7. Sicherheits- und Sanitätskonzept bei mehr als 5 000 gleichzeitig teilnehmenden
  Besucherinnen bzw. Besucher; 8. Umwelt- und Abfallkonzept bei mehr als 2 000 teilnehmenden Besucherinnen bzw. Besucher.“
* **§ 16 Abs 5 Wr. VG:** „Die Behörde hat binnen einem Monat nach Einlangen der vollständigen Anmeldung zu entscheiden. Bezieht
  sich die Anmeldung auf eine Veranstaltung mit einer Personenzahl von mehr als 5 000, beträgt die Entscheidungsfrist drei
  Monate.“
* **§ 17 Abs 3 Wr. VG:** „Die Behörde hat die Anmeldung der Veranstaltung bei Vorliegen der gesetzlichen Voraussetzungen binnen
  zwei Wochen bzw. bei Veranstaltungen mit einer Personenzahl von mehr als 5 000 binnen einem Monat zur Kenntnis zu nehmen.
  Liegen die Voraussetzungen nicht vor, hat die Behörde die Durchführung der Veranstaltung zu untersagen. Die Veranstaltung darf
  erst nach Kenntnisnahme der Anmeldung durchgeführt werden.“
* **§ 14 Abs 3 Wr. VG (Satzanfang):** „Die Aufstellung einer mobilen Anlage ist spätestens vier Wochen vorher mit folgenden
  Angaben und Unterlagen bei der Behörde anzuzeigen:“
* **§ 15 Abs 3 Satz 1 Wr. VG:** „Die Aufstellung und die Entfernung von Unterhaltungsspielapparaten sind der Behörde mindestens
  eine Woche vorher schriftlich anzuzeigen.“
* **§ 23 Abs 8 Satz 1 Wr. VG:** „Bei Veranstaltungen mit Musikdarbietungen im Freien oder in Zelten gemäß § 5 Z 1 muss mindestens
  eine Woche vor Beginn der Veranstaltung eine Anzeige an die Behörde erfolgen, wenn die Veranstaltungsstätte nicht bereits
  dafür als geeignet festgestellt wurde.“
* **§ 21 Abs 1 Wr. VG:** „Die Inhaberin bzw. der Inhaber einer auf Dauer bewilligten Veranstaltungsstätte mit einem Fassungsraum
  von 500 oder mehr Besucherinnen bzw. Besucher hat diese mindestens alle fünf Jahre wiederkehrend zu prüfen bzw. prüfen zu
  lassen, ob sie den Bewilligungsbescheiden und den sonst für die Veranstaltungsstätte geltenden Vorschriften entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Wien, CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "Wr VeranstaltungsG 2020" --gericht Vwgh --text` (6 Rechtssätze). **Keiner betrifft die
Fristen dieses Moduls.** Zur Anmeldung selbst steht VwGH Ra 2025/02/0144 (16. 10. 2025, `ECLI:AT:VWGH:2025:RA2025020144.L01`): »Bei den
Übertretungen der § 17 Abs. 1 und 18 Wr. VG handelt es sich um Ungehorsamsdelikte iSd § 5 Abs. 1 VStG, sodass nach der in § 5 Abs. 1
zweiter Satz VStG normierten Vermutung das Verschulden in der Form von Fahrlässigkeit anzunehmen ist, es sei denn, ein Beschuldigter
macht glaubhaft, dass ihn an der Verletzung der Verwaltungsvorschrift kein Verschulden trifft.« Das Verschulden modelliert dieses
Modul nicht.

## Befunde

* **Die Zahlen des Gesetzes kennen drei Stufen:** Das vereinfachte Verfahren entscheidet in zwei Wochen (14 Tage), das volle
  Verfahren in einem Monat, bei mehr als 5 000 Personen in drei Monaten (§ 16 Abs 5, § 17 Abs 3: einen Monat). Für jeden gültigen
  Anmeldetag ab 2000 endet die Frist des vereinfachten Verfahrens nie nach der des vollen Verfahrens
  (`vereinfacht_nie_spaeter`), und die Dreimonatsfrist nie vor der Einmonatsfrist (`grossveranstaltung_nie_frueher`).
* **Grenze 5 000 beidseitig:** 5 000 Personen sind noch keine Großveranstaltung („mehr als“), 5 001 schon
  (`grenze_grossveranstaltung`); die Unterlagenpflicht für das Sicherheits- und Sanitätskonzept knüpft an dieselbe Zahl, die für das
  Umwelt- und Abfallkonzept an 2 000 (`grenze_unterlagen`).
* **Vorlaufzeiten sind Rückwärtsfristen:** Vier Wochen (§ 14 Abs 3) ziehen eine Anzeige vor, die eine Woche (§ 15 Abs 3, § 23 Abs 8)
  noch wahrt (`vier_wochen_wahren_eine_woche`).

## Nicht modelliert

* **Lesart (Wochen und Monate):** Das Wr. VG sagt nicht, wie die Fristen zu berechnen sind. Das Modell rechnet sie wie § 32 Abs 2
  und 3 AVG (Monat mit Klemmregel `Grundlagen.Datum.plusMonate`, Woche zu sieben Tagen, der Tag des Einlangens zählt nicht mit).
  Das Fristende an einem Samstag, Sonntag oder Feiertag (§ 33 Abs 2 AVG) ist nicht modelliert, daher sind die Ergebnisse der
  rechnerische letzte Tag.
* **Lesart (Vorlauf):** „Spätestens vier Wochen vorher“ und „mindestens eine Woche vorher“ sind zurückgerechnete Fristen
  (`rechtzeitigVorher`: Tag der Anzeige plus 28 bzw. 7 Tage nicht nach dem Tag des Beginns); eine Zählregel steht im Gesetz nicht.
* **Lesart (Z 8):** „Teilnehmenden“ in § 16 Abs 3 Z 8 liest das Modell als insgesamt anwesend (anders als Z 7: gleichzeitig).
* **Lesart (Personenzahl):** „Personenzahl“ in § 16 Abs 5 und § 17 Abs 3 deutet das Modell als Höchstzahl der gleichzeitig
  anwesenden Besucherinnen und Besucher (§ 16 Abs 2 Z 1 lit c: „Höchstzahl der gleichzeitig und insgesamt anwesenden Besucherinnen
  bzw. Besucher“).
* Keine Genehmigungsfiktion: Das Wr. VG sieht keine Wirkung des Fristablaufs vor (nicht nachgeprüft: Entscheidungspflicht
  nach § 73 AVG), daher gibt `darfDurchgefuehrtWerden` nur an, was das Gesetz verlangt. Ferner nicht modelliert: Inhalt der
  Anmeldung (§ 16 Abs 2 und 3 im Übrigen), die Eignungsfeststellung (§ 18), Änderungen der Veranstaltungsstätte (§ 19, zwei Monate),
  das Erlöschen der Eignungsfeststellung nach fünf Jahren ohne Veranstaltung (§ 18 Abs 5), Verschulden und Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 17, 21, 23 Abs 8 Wr. VG | `entscheidungsEnde`, `vereinfacht_nie_spaeter`, `rechtzeitigVorher`

namespace AustrianLawLean.WrVG.Verfahren

open Grundlagen Datum

/-- Zwei Wege zur Veranstaltung nach § 16 und § 17 Wr. VG. -/
inductive Verfahren where
  /-- § 16: Anmeldung samt Feststellung der Eignung der Veranstaltungsstätte. -/
  | voll
  /-- § 17: vereinfachtes Verfahren in einer schon als geeignet festgestellten Stätte. -/
  | vereinfacht
  deriving DecidableEq, Repr

/-- Die Zahlen der Veranstaltung: Höchstzahl der gleichzeitig und insgesamt anwesenden Besucherinnen und Besucher
    (§ 16 Abs 2 Z 1 lit c). -/
structure Besucher where
  /-- Höchstzahl der gleichzeitig anwesenden Besucherinnen und Besucher. -/
  gleichzeitig : Nat
  /-- Zahl der insgesamt anwesenden Besucherinnen und Besucher. -/
  insgesamt : Nat
  deriving DecidableEq, Repr

/-- **§ 16 Abs 5 Satz 2 und § 17 Abs 3 Satz 1:** Eine Veranstaltung mit „mehr als 5 000“ Personen (hier: gleichzeitig anwesend, Lesart). -/
def gross (b : Besucher) : Bool := decide (5000 < b.gleichzeitig)

/-- Die Unterlagen, die § 16 Abs 3 Z 7 und 8 zusätzlich verlangt. -/
structure Zusatzunterlagen where
  /-- Z 7: Sicherheits- und Sanitätskonzept. -/
  sicherheitsUndSanitaet : Bool
  /-- Z 8: Umwelt- und Abfallkonzept. -/
  umweltUndAbfall : Bool
  deriving DecidableEq, Repr

/-- **§ 16 Abs 3 Z 7 und Z 8:** Sicherheits- und Sanitätskonzept bei mehr als 5 000 gleichzeitig teilnehmenden Besucherinnen und
    Besuchern, Umwelt- und Abfallkonzept bei mehr als 2 000 teilnehmenden (Wortlaut ohne „gleichzeitig“; das Modell nimmt die
    Zahl der insgesamt anwesenden). Im vereinfachten Verfahren entfallen sie (§ 17 Abs 2), das Modell zeigt nur das volle. -/
def zusatzunterlagen (b : Besucher) : Zusatzunterlagen :=
  ⟨decide (5000 < b.gleichzeitig), decide (2000 < b.insgesamt)⟩

/-- **§ 16 Abs 5 und § 17 Abs 3:** Letzter Tag der Entscheidungsfrist (im vereinfachten Verfahren der Frist zur Kenntnisnahme; eine Frist für die Untersagung nennt § 17 nicht) der Behörde bei Einlangen der vollständigen Anmeldung am
    Tag `eingang`: im vollen Verfahren ein Monat (drei bei mehr als 5 000 Personen), im vereinfachten zwei Wochen (14 Tage; bei
    mehr als 5 000 Personen ein Monat). Der Tag des Einlangens zählt nicht mit; kein Ausgleich für ein Fristende an einem freien
    Tag (siehe Dateikopf). -/
def entscheidungsEnde (v : Verfahren) (b : Besucher) (eingang : Datum) : Datum :=
  match v with
  | .voll => plusMonate eingang (if gross b then 3 else 1)
  | .vereinfacht => if gross b then plusMonate eingang 1 else plusTage eingang 14

/-- **§ 16 Abs 1 Satz 3 und § 17 Abs 3 Satz 3:** Die Veranstaltung darf im vollen Verfahren erst nach rechtskräftiger
    Eignungsfeststellung, im vereinfachten erst nach Kenntnisnahme der Anmeldung durchgeführt werden. Verlangt wird, was das Gesetz
    sagt; eine Wirkung des Fristablaufs gibt es im Modell nicht. -/
def darfDurchgefuehrtWerden (v : Verfahren) (eignungRechtskraeftig kenntnisnahme : Bool) : Bool :=
  match v with
  | .voll => eignungRechtskraeftig
  | .vereinfacht => kenntnisnahme

/-- **§ 14 Abs 3, § 15 Abs 3, § 23 Abs 8:** Die Anzeige am Tag `anzeige` wahrt eine Vorlaufzeit von `tage` Tagen vor dem Beginn
    am Tag `beginn`, wenn zwischen ihnen mindestens `tage` Tage liegen (Lesart: Rückwärtsrechnung, siehe Dateikopf). -/
def rechtzeitigVorher (tage : Nat) (anzeige beginn : Datum) : Bool :=
  decide (toTag anzeige + tage ≤ toTag beginn)

/-- **§ 14 Abs 3:** vier Wochen, 28 Tage. -/
def vorlaufMobileAnlage : Nat := 28

/-- **§ 15 Abs 3 Satz 1 und § 23 Abs 8 Satz 1:** eine Woche, 7 Tage. -/
def vorlaufWoche : Nat := 7

/-- **§ 21 Abs 1:** Muss die Veranstaltungsstätte wiederkehrend geprüft werden? Auf Dauer bewilligt und Fassungsraum 500 oder mehr. -/
def wiederkehrendePruefung (aufDauerBewilligt : Bool) (fassungsraum : Nat) : Bool :=
  aufDauerBewilligt && decide (500 ≤ fassungsraum)

/-- **§ 21 Abs 1:** Spätestens fünf Jahre nach der letzten Prüfung ist wieder zu prüfen („mindestens alle fünf Jahre“; Lesart:
    der letzte Tag ist der Tag fünf Jahre danach, Klemmregel des 29. Februar). -/
def naechstePruefungSpaetestens (letzte : Datum) : Datum := plusJahre letzte 5

/-! ## Sätze -/

/-- **Satz (§ 17 Abs 3 gegen § 16 Abs 5):** Für jede Besucherzahl und jeden gültigen Tag des Einlangens ab 2000 endet die Frist des
    vereinfachten Verfahrens nie nach der des vollen Verfahrens. -/
theorem vereinfacht_nie_spaeter (b : Besucher) (eingang : Datum) (hd : eingang.gueltig = true) (h2000 : 2000 ≤ eingang.jahr) :
    toTag (entscheidungsEnde .vereinfacht b eingang) ≤ toTag (entscheidungsEnde .voll b eingang) := by
  have h1 := monate_laenge eingang 1 hd h2000
  have h3 := monate_laenge eingang 3 hd h2000
  have u1 : monateUntergrenze 1 = 28 := by decide
  have o1 : monateObergrenze 1 = 31 := by decide
  have u3 : monateUntergrenze 3 = 89 := by decide
  rw [u1, o1] at h1
  rw [u3] at h3
  unfold entscheidungsEnde
  by_cases hg : gross b = true
  · simp only [hg, ite_true]
    omega
  · have hg' : gross b = false := by simpa using hg
    simp only [hg', Bool.false_eq_true, ite_false, toTag_plusTage]
    omega

/-- **Satz (§ 16 Abs 5):** Die Dreimonatsfrist für Großveranstaltungen endet nie vor der Einmonatsfrist: für jedes gültige Datum des
    Einlangens ab 2000 liegen zwischen beiden mindestens 58 Tage (89 gegenüber höchstens 31). -/
theorem grossveranstaltung_nie_frueher (eingang : Datum) (hd : eingang.gueltig = true) (h2000 : 2000 ≤ eingang.jahr) :
    toTag (plusMonate eingang 1) + 58 ≤ toTag (plusMonate eingang 3) := by
  have h1 := monate_laenge eingang 1 hd h2000
  have h3 := monate_laenge eingang 3 hd h2000
  have o1 : monateObergrenze 1 = 31 := by decide
  have u3 : monateUntergrenze 3 = 89 := by decide
  rw [o1] at h1
  rw [u3] at h3
  omega

/-- **Satz (Vorlauf):** Wer vier Wochen Vorlauf wahrt, wahrt auch eine Woche. -/
theorem vier_wochen_wahren_eine_woche (anzeige beginn : Datum)
    (h : rechtzeitigVorher vorlaufMobileAnlage anzeige beginn = true) :
    rechtzeitigVorher vorlaufWoche anzeige beginn = true := by
  unfold rechtzeitigVorher vorlaufMobileAnlage vorlaufWoche at *
  simp only [decide_eq_true_eq] at *
  omega

/-- **Satz (Vorlauf, Monotonie):** Wer am Tag `a` rechtzeitig anzeigt, wahrt die Frist auch, wenn er früher anzeigt (Tageszahl
    `a' ≤ a`). -/
theorem frueher_anzeigen_wahrt (tage : Nat) (a a' beginn : Datum) (hle : toTag a' ≤ toTag a)
    (h : rechtzeitigVorher tage a beginn = true) : rechtzeitigVorher tage a' beginn = true := by
  unfold rechtzeitigVorher at *
  simp only [decide_eq_true_eq] at *
  omega

/-! ## Grenzen beidseitig -/

/-- § 16 Abs 5, § 17 Abs 3: 5 000 Personen gleichzeitig sind noch keine Großveranstaltung, 5 001 schon. -/
theorem grenze_grossveranstaltung :
    gross ⟨5000, 5000⟩ = false ∧ gross ⟨5001, 5001⟩ = true := by decide

/-- § 16 Abs 3 Z 7 und 8: Sicherheits- und Sanitätskonzept erst über 5 000 (gleichzeitig), Umwelt- und Abfallkonzept erst über 2 000
    (insgesamt); beide Grenzen beidseitig. -/
theorem grenze_unterlagen :
    zusatzunterlagen ⟨5000, 2000⟩ = ⟨false, false⟩ ∧ zusatzunterlagen ⟨5001, 2001⟩ = ⟨true, true⟩ ∧
    zusatzunterlagen ⟨2000, 2001⟩ = ⟨false, true⟩ ∧ zusatzunterlagen ⟨5001, 2000⟩ = ⟨true, false⟩ := by decide

/-- § 14 Abs 3: Anzeige am 1. 6. 2027 für einen Beginn am 29. 6. 2027 (28 Tage) ist rechtzeitig, am 2. 6. 2027 nicht mehr. -/
theorem grenze_vier_wochen :
    rechtzeitigVorher vorlaufMobileAnlage ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = true ∧
    rechtzeitigVorher vorlaufMobileAnlage ⟨2027, 6, 2⟩ ⟨2027, 6, 29⟩ = false := by decide

/-- § 15 Abs 3 und § 23 Abs 8: Anzeige am 1. 6. 2027 für einen Beginn am 8. 6. 2027 (7 Tage) ist rechtzeitig, am 2. 6. nicht mehr. -/
theorem grenze_eine_woche :
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = true ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 6, 2⟩ ⟨2027, 6, 8⟩ = false := by decide

/-- § 21 Abs 1: Prüfpflicht ab Fassungsraum 500, bei 499 nicht; ohne Bewilligung auf Dauer nie. -/
theorem grenze_pruefung_500 :
    wiederkehrendePruefung true 499 = false ∧ wiederkehrendePruefung true 500 = true ∧
    wiederkehrendePruefung false 800 = false := by decide

/-! ## Nicht-Leerheit: jeder Ausgang jeder Entscheidung -/

set_option maxRecDepth 100000 in
/-- Beispiel: Anmeldung, vollständig eingelangt am 31. 1. 2027 (Klemmregel). Voll: bis 28. 2. 2027 (ein Monat) bzw. 30. 4. 2027
    (drei Monate bei 6 000 Personen). Vereinfacht: bis 14. 2. 2027, bei 6 000 Personen bis 28. 2. 2027. -/
theorem beispiel_entscheidungsfristen :
    entscheidungsEnde .voll ⟨3000, 3000⟩ ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    entscheidungsEnde .voll ⟨6000, 6000⟩ ⟨2027, 1, 31⟩ = ⟨2027, 4, 30⟩ ∧
    entscheidungsEnde .vereinfacht ⟨3000, 3000⟩ ⟨2027, 1, 31⟩ = ⟨2027, 2, 14⟩ ∧
    entscheidungsEnde .vereinfacht ⟨6000, 6000⟩ ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ := by decide

/-- Beispiel (Durchführung): Im vollen Verfahren genügt die Kenntnisnahme nicht, es braucht die rechtskräftige Eignungsfeststellung;
    im vereinfachten umgekehrt. -/
theorem beispiel_durchfuehrung :
    darfDurchgefuehrtWerden .voll false true = false ∧ darfDurchgefuehrtWerden .voll true false = true ∧
    darfDurchgefuehrtWerden .vereinfacht true false = false ∧ darfDurchgefuehrtWerden .vereinfacht false true = true := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (§ 21): Letzte Prüfung am 29. 2. 2028: spätestens am 28. 2. 2033 (Klemmregel) wieder prüfen; am 15. 3. 2026: bis
    15. 3. 2031. -/
theorem beispiel_pruefung :
    naechstePruefungSpaetestens ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ ∧
    naechstePruefungSpaetestens ⟨2026, 3, 15⟩ = ⟨2031, 3, 15⟩ := by decide

end AustrianLawLean.WrVG.Verfahren

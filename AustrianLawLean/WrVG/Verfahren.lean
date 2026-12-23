import AustrianLawLean.WrVG.Geltung
import AustrianLawLean.Grundlagen.Fristende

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

* **Drei Stufen der Entscheidungsfrist:** 14 Tage (vereinfacht), ein Monat (voll; vereinfacht bei mehr als 5 000 Personen), drei Monate
  (voll bei mehr als 5 000 Personen). Das rechnerische Ende des vereinfachten Verfahrens liegt nie nach dem des vollen
  (`vereinfacht_nie_spaeter`, jeder gültige Anmeldetag ab 2000), auch nicht der früheste mögliche letzte Tag
  (`vereinfacht_ende_nie_spaeter`).
* **„Personenzahl“ hat mehrere Lesarten** (gleichzeitig, insgesamt, mit den sonst anwesenden Personen): Über 5 000 gleichzeitig ist die
  Veranstaltung nach jeder groß. Liegt nur eine weitere Zahl darüber, bleibt es offen (`gross_offen`, ausgewiesen), und die Entscheidungsfrist reicht vom
  Ende der kurzen bis zum Ende der langen Frist (`beispiel_gross_offen`).
* **Vorlaufzeiten sind Rückwärtsfristen:** Fällt der rechnerisch letzte Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder
  24. Dezember, ist eine Anzeige an diesem Tag (und an den freien Tagen davor) offen (am Beispiel eines Sonntags geprüft: `grenze_vorlauf_sonntag`); nach ihm ist sie in jedem Fall verspätet (`zu_spaet_nein`).
* **„Erst nach“ genügt allein nicht:** Ohne Eignungsfeststellung bzw. Kenntnisnahme darf nicht durchgeführt werden; mit ihr folgt aus
  diesem Satz noch nicht, dass durchgeführt werden darf (`beispiel_durchfuehrung`, `durchfuehrung_nie_ja`, ausgewiesen).

## Nicht modelliert

* **Lesart (Wochen und Monate):** Das Wr. VG sagt nicht, wie die Fristen zu berechnen sind. Das Modell rechnet sie wie § 32 Abs 2
  und 3 AVG; § 17 Abs 3 nennt keinen Fristbeginn, das Modell übernimmt das Einlangen aus § 16 Abs 5 (Monat mit Klemmregel `Grundlagen.Datum.plusMonate`, Woche zu sieben Tagen, der Tag des Einlangens zählt nicht mit).
* **Lesart (Ende an einem freien Tag):** Ob die Frist der Behörde an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag
  rückt (§ 33 Abs 2 AVG), sagt das Wr. VG nicht; das Modell gibt beide Tage als Spanne (`fristEnde`). Bei der Prüfung nach § 21 ist
  ebenso offen, ob sich das Ende verschiebt.
* **Lesart (Vorlauf):** „Spätestens vier Wochen vorher“ und „mindestens eine Woche vorher“ sind zurückgerechnete Fristen
  (`rechtzeitigVorher`, `Fristende.Fristfunktion.rueckwaertsBehoerde`: rechnerisch der Tag des Beginns minus 28 bzw. 7 Tage, daneben die
  Lesart, dass § 33 Abs 2 AVG spiegelbildlich gilt: der vorangehende Tag, der kein Samstag, Sonntag, Feiertag, Karfreitag oder
  24. Dezember ist); eine Zählregel steht im Gesetz nicht. Gegenlesart: § 33 Abs 2 AVG gilt nur für verfahrensrechtliche Fristen
  (VwGH 95/18/0786); dann stünde etwa ein Samstag als Ende fest.
* **Altbestand (§ 47 Wr. VG, Übergangsbestimmungen; gelesen in der Gesamtfassung vom 20. 12. 2026):** Frühere Eignungsfeststellungen für
  Dauerstätten gelten als generelle Eignungsfeststellung nach § 18 Abs 3, Stätten, die früher keine brauchten, als geeignet (Abs 2 und
  3); für sie kommt damit im Umfang der Feststellung das vereinfachte Verfahren
  (§ 17, `kenntnisnahme`) in Betracht, nicht eine neue Feststellung. Für diese Stätten war die erste wiederkehrende Prüfung
  spätestens fünf Jahre nach Inkrafttreten fällig (Abs 3); diese Frist rechnet `naechstePruefungSpaetestens` nicht. Anhängige Verfahren
  liefen nach altem Recht weiter (Abs 5). Übergangsbestimmungen einzelner Novellen sind nicht abgefragt.
* Keine Genehmigungsfiktion: Das Wr. VG sieht keine Wirkung des Fristablaufs vor (nicht nachgeprüft: Entscheidungspflicht
  nach § 73 AVG). Ferner nicht modelliert: Inhalt der Anmeldung (§ 16 Abs 2 und 3 im Übrigen), die Eignungsfeststellung (§ 18),
  Änderungen der Veranstaltungsstätte (§ 19, zwei Monate), das Erlöschen der Eignungsfeststellung nach fünf Jahren ohne
  Veranstaltung (§ 18 Abs 5), Verschulden und Strafen.

Keine Rechtsauskunft. Siehe README.

## Geltung und Eingaben

Die Regeln dieses Moduls stehen seit dem 1. Dezember 2020 im Wesentlichen unverändert (`WrVG.Geltung`): Die öffentlichen Funktionen
geben vorher keine Antwort; die Sätze sind über die Regeln ohne Datum (`…Regel`) bewiesen. Weniger Besucher insgesamt als gleichzeitig
ist unmöglich: dann keine Antwort.
-/

-- Modultabelle: §§ 14 bis 17, 21, 23 Abs 8 Wr. VG | `entscheidungsEnde`, `vereinfacht_nie_spaeter`, `rechtzeitigVorher`, `gross_offen`

namespace AustrianLawLean.WrVG.Verfahren

open Grundlagen Datum
open Grundlagen.Wertung Grundlagen.Wertung.Wertung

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
  /-- Zahl der insgesamt anwesenden Besucherinnen und Besucher (vorausgesetzt: mindestens `gleichzeitig`). -/
  insgesamt : Nat
  /-- § 16 Abs 2 Z 1 lit c: sonst anwesende Personen (nicht Besucherinnen oder Besucher). -/
  sonstige : Nat
  deriving DecidableEq, Repr

/-- **§ 16 Abs 5 Satz 2 und § 17 Abs 3 Satz 1:** Eine Veranstaltung mit einer Personenzahl von „mehr als 5 000“. `ja`, wenn mehr als
    5 000 Besucherinnen und Besucher gleichzeitig anwesend sind; `nein`, wenn auch alle Besucher zusammen mit den sonst anwesenden
    Personen (§ 16 Abs 2 Z 1 lit c) nicht mehr als 5 000 sind; sonst `offen`, weil der Text nicht sagt, welche Zahl gemeint ist. -/
def gross (b : Besucher) : Wertung :=
  if b.insgesamt < b.gleichzeitig then .offen else if 5000 < b.gleichzeitig then .ja else if b.insgesamt + b.sonstige ≤ 5000 then .nein else .offen

/-- Die Unterlagen, die § 16 Abs 3 Z 7 und 8 zusätzlich verlangt. -/
structure Zusatzunterlagen where
  /-- Z 7: Sicherheits- und Sanitätskonzept. -/
  sicherheitsUndSanitaet : Bool
  /-- Z 8: Umwelt- und Abfallkonzept. -/
  umweltUndAbfall : Wertung
  deriving DecidableEq, Repr

/-- **§ 16 Abs 3 Z 7 und Z 8:** Sicherheits- und Sanitätskonzept bei mehr als 5 000 gleichzeitig teilnehmenden Besucherinnen und
    Besuchern; Umwelt- und Abfallkonzept bei mehr als 2 000 teilnehmenden. Z 8 sagt nicht „gleichzeitig“: über 2 000 gleichzeitig
    `ja`, bis 2 000 insgesamt `nein`, sonst `offen`. Im vereinfachten Verfahren entfallen beide (§ 17 Abs 2), das Modell zeigt nur das
    volle. -/
def zusatzunterlagenRegel (b : Besucher) : Zusatzunterlagen :=
  ⟨decide (5000 < b.gleichzeitig), if 2000 < b.gleichzeitig then .ja else if b.insgesamt ≤ 2000 then .nein else .offen⟩

/-- Ein Fristende, bei dem offen ist, ob es an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG): die Spanne vom
    rechnerischen Tag bis zum verschobenen; auf einem Werktag ein bestimmter Tag. -/
def fristEnde (rechnerisch : Datum) : Fristende.Ende :=
  Fristende.Ende.aus rechnerisch.toTag (Fristende.fristendeAvg33 rechnerisch).toTag

/-- **§ 16 Abs 5 und § 17 Abs 3:** Rechnerisch letzter Tag der Entscheidungsfrist bei Einlangen der vollständigen Anmeldung am Tag
    `eingang`, `mehr` für die Personenzahl über 5 000: im vollen Verfahren ein Monat (drei), im vereinfachten zwei Wochen (ein Monat;
    die Frist zur Kenntnisnahme, für die Untersagung nennt § 17 keine). Der Tag des Einlangens zählt nicht mit; einen Fristbeginn nennt
    nur § 16 Abs 5, für § 17 Abs 3 ist er von dort übernommen (Lesart). -/
def entscheidungsTag (v : Verfahren) (mehr : Bool) (eingang : Datum) : Datum :=
  match v with
  | .voll => plusMonate eingang (if mehr then 3 else 1)
  | .vereinfacht => if mehr then plusMonate eingang 1 else plusTage eingang 14

/-- **§ 16 Abs 5 und § 17 Abs 3:** Das Ende der Entscheidungsfrist. Ist offen, ob die Personenzahl über 5 000 liegt, reicht die Spanne
    vom Ende der kurzen bis zum Ende der langen Frist. -/
def entscheidungsEndeRegel (v : Verfahren) (b : Besucher) (eingang : Datum) : Fristende.Ende :=
  match gross b with
  | .ja => fristEnde (entscheidungsTag v true eingang)
  | .nein => fristEnde (entscheidungsTag v false eingang)
  | .offen => Fristende.Ende.aus (fristEnde (entscheidungsTag v false eingang)).frueh (fristEnde (entscheidungsTag v true eingang)).spaet

/-- **§ 16 Abs 1 Satz 3 und § 17 Abs 3 Satz 3:** Die Veranstaltung darf im vollen Verfahren erst nach rechtskräftiger
    Eignungsfeststellung, im vereinfachten erst nach Kenntnisnahme der Anmeldung durchgeführt werden. „Erst nach“ ist eine notwendige
    Bedingung: ohne sie `nein`, mit ihr `offen` (Anmeldung, Auflagen, Sperrzeit und anderes bleiben zu prüfen). -/
def durchfuehrungRegel (v : Verfahren) (eignungRechtskraeftig kenntnisnahme : Bool) : Wertung :=
  match v with
  | .voll => if eignungRechtskraeftig then .offen else .nein
  | .vereinfacht => if kenntnisnahme then .offen else .nein

/-- **§ 14 Abs 3, § 15 Abs 3, § 23 Abs 8:** Wahrt die Anzeige am Tag `anzeige` die Vorlaufzeit von `tage` Tagen vor dem Beginn am Tag
    `beginn`? Zurückgerechnete Frist gegenüber der Behörde: `ja` bis zum letzten Tag vor oder an `beginn - tage`, der nach § 33 Abs 2 AVG
    nicht frei ist, `nein` nach dem Tag `beginn - tage`, dazwischen `offen` (siehe Dateikopf). -/
def rechtzeitigVorherRegel (tage : Nat) (anzeige beginn : Datum) : Wertung :=
  (Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) (beginn.toTag - tage)).rechtzeitig anzeige.toTag

/-- **§ 14 Abs 3:** vier Wochen, 28 Tage. -/
def vorlaufMobileAnlage : Nat := 28

/-- **§ 36 Abs 4:** zwei Wochen, 14 Tage (einfache fliegende Bauten in Volksbelustigungsorten; gelesen in der Gesamtfassung vom
    20. 12. 2026). -/
def vorlaufZweiWochen : Nat := 14

example : rechtzeitigVorherRegel vorlaufZweiWochen ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja ∧
    rechtzeitigVorherRegel vorlaufZweiWochen ⟨2027, 6, 2⟩ ⟨2027, 6, 15⟩ = .nein := by decide

/-- **§ 15 Abs 3 Satz 1 und § 23 Abs 8 Satz 1:** eine Woche, 7 Tage. -/
def vorlaufWoche : Nat := 7

/-- **§ 21 Abs 1:** Muss die Veranstaltungsstätte wiederkehrend geprüft werden? Auf Dauer bewilligt und Fassungsraum 500 oder mehr. Stätten, die nach § 47 Abs 3
    als geeignet gelten, fallen nach dessen Satz 2 auch unter § 21 und sind hier wie bewilligte einzugeben. -/
def wiederkehrendePruefungRegel (aufDauerBewilligt : Bool) (fassungsraum : Nat) : Bool :=
  aufDauerBewilligt && decide (500 ≤ fassungsraum)

/-- **§ 21 Abs 1:** Spätestens fünf Jahre nach der letzten Prüfung ist wieder zu prüfen („mindestens alle fünf Jahre“; Lesart: der
    Tag fünf Jahre danach, Klemmregel des 29. Februar; ob er sich an einem freien Tag verschiebt, ist offen). -/
def naechstePruefungRegel (letzte : Datum) : Fristende.Ende :=
  Fristende.Ende.aus (plusJahre letzte 5).toTag (Fristende.endeAvgOderArt5 (plusJahre letzte 5)).spaet

/-! ## Öffentliche Funktionen mit Stichtag -/

/-- **§ 16 Abs 3 Z 7 und 8:** Die Zusatzunterlagen für eine Veranstaltung am Tag `am`; keine Antwort vor dem 1. Dezember 2020 oder bei
    weniger Besuchern insgesamt als gleichzeitig. -/
def zusatzunterlagen (am : Datum) (b : Besucher) : Option Zusatzunterlagen :=
  if Geltung.seit2020 am && decide (b.gleichzeitig ≤ b.insgesamt) then some (zusatzunterlagenRegel b) else none

/-- **§ 16 Abs 5 und § 17 Abs 3:** Das Ende der Entscheidungsfrist bei Einlangen am Tag `eingang`; keine Antwort vor dem 1. Dezember
    2020 oder bei unmöglichen Besucherzahlen. -/
def entscheidungsEnde (v : Verfahren) (b : Besucher) (eingang : Datum) : Option Fristende.Ende :=
  if Geltung.seit2020 eingang && decide (b.gleichzeitig ≤ b.insgesamt) then some (entscheidungsEndeRegel v b eingang) else none

/-- **§ 16 Abs 1 und § 17 Abs 3:** Darf am Tag `am` durchgeführt werden? Vor dem 1. Dezember 2020 keine Antwort (`offen`). -/
def durchfuehrungW (am : Datum) (v : Verfahren) (eignungRechtskraeftig kenntnisnahme : Bool) : Wertung :=
  if Geltung.seit2020 am then durchfuehrungRegel v eignungRechtskraeftig kenntnisnahme else .offen

/-- **§ 14 Abs 3, § 15 Abs 3, § 23 Abs 8, § 36 Abs 4:** Wahrt die Anzeige am Tag `anzeige` die Vorlaufzeit vor dem Beginn am Tag
    `beginn`? Beginn vor dem 1. Dezember 2020: keine Antwort (`offen`). -/
def rechtzeitigVorher (tage : Nat) (anzeige beginn : Datum) : Wertung :=
  if Geltung.seit2020 beginn then rechtzeitigVorherRegel tage anzeige beginn else .offen

/-- **§ 21 Abs 1:** Ist die Stätte am Tag `am` wiederkehrend zu prüfen? -/
def wiederkehrendePruefung (am : Datum) (aufDauerBewilligt : Bool) (fassungsraum : Nat) : Option Bool :=
  if Geltung.seit2020 am then some (wiederkehrendePruefungRegel aufDauerBewilligt fassungsraum) else none

/-- **§ 21 Abs 1:** Spätester Tag der nächsten Prüfung; liegt er vor dem 1. Dezember 2020, keine Antwort. -/
def naechstePruefungSpaetestens (letzte : Datum) : Option Fristende.Ende :=
  if Geltung.seit2020 (plusJahre letzte 5) then some (naechstePruefungRegel letzte) else none

/-! ## Sätze -/

/-- Der früheste Tag einer Spanne ist ihr erstes Argument. -/
theorem frueh_aus (f s : Nat) : (Fristende.Ende.aus f s).frueh = f := by
  unfold Fristende.Ende.aus
  split <;> rfl

/-- **Satz (§ 17 Abs 3 gegen § 16 Abs 5):** Für jede Personenzahl über oder unter 5 000 und jeden gültigen Tag des Einlangens ab 2000
    liegt das rechnerische Ende des vereinfachten Verfahrens nie nach dem des vollen. -/
theorem vereinfacht_nie_spaeter (mehr : Bool) (eingang : Datum) (hd : eingang.gueltig = true) (h2000 : 2000 ≤ eingang.jahr) :
    toTag (entscheidungsTag .vereinfacht mehr eingang) ≤ toTag (entscheidungsTag .voll mehr eingang) := by
  have h1 := monate_laenge eingang 1 hd h2000
  have h3 := monate_laenge eingang 3 hd h2000
  have u1 : monateUntergrenze 1 = 28 := by decide
  have o1 : monateObergrenze 1 = 31 := by decide
  have u3 : monateUntergrenze 3 = 89 := by decide
  rw [u1, o1] at h1
  rw [u3] at h3
  cases mehr
  · simp only [entscheidungsTag, Bool.false_eq_true, ite_false, toTag_plusTage]
    omega
  · simp only [entscheidungsTag, ite_true]
    omega

/-- **Satz:** Dasselbe für den frühesten möglichen letzten Tag der Frist, für jede Besucherzahl, auch wenn offen ist, ob sie groß ist. -/
theorem vereinfacht_ende_nie_spaeter (b : Besucher) (eingang : Datum) (hd : eingang.gueltig = true) (h2000 : 2000 ≤ eingang.jahr) :
    (entscheidungsEndeRegel .vereinfacht b eingang).frueh ≤ (entscheidungsEndeRegel .voll b eingang).frueh := by
  have hf := vereinfacht_nie_spaeter false eingang hd h2000
  have ht := vereinfacht_nie_spaeter true eingang hd h2000
  have h (d : Datum) : (fristEnde d).frueh = toTag d := frueh_aus _ _
  unfold entscheidungsEndeRegel
  split
  · rw [h, h]
    exact ht
  · rw [h, h]
    exact hf
  · rw [frueh_aus, frueh_aus, h, h]
    exact hf

/-- **Satz (§ 16 Abs 5):** Die Dreimonatsfrist für Großveranstaltungen endet rechnerisch nie vor der Einmonatsfrist: für jedes gültige
    Datum des Einlangens ab 2000 liegen zwischen beiden mindestens 58 Tage (89 gegenüber höchstens 31). -/
theorem grossveranstaltung_nie_frueher (eingang : Datum) (hd : eingang.gueltig = true) (h2000 : 2000 ≤ eingang.jahr) :
    toTag (plusMonate eingang 1) + 58 ≤ toTag (plusMonate eingang 3) := by
  have h1 := monate_laenge eingang 1 hd h2000
  have h3 := monate_laenge eingang 3 hd h2000
  have o1 : monateObergrenze 1 = 31 := by decide
  have u3 : monateUntergrenze 3 = 89 := by decide
  rw [o1] at h1
  rw [u3] at h3
  omega

/-- **Satz (Personenzahl):** Liegen nur insgesamt oder mit den sonst anwesenden Personen, nicht gleichzeitig, mehr als 5 000 vor, ist offen, ob die lange Frist gilt. -/
theorem gross_offen (b : Besucher) (h1 : b.gleichzeitig ≤ 5000) (h2 : 5000 < b.insgesamt + b.sonstige) : gross b = .offen := by
  unfold gross
  split
  · rfl
  rw [ite_eq_right (Nat.not_lt.mpr h1), ite_eq_right (Nat.not_le.mpr h2)]

/-- **Satz (§ 16 Abs 1, § 17 Abs 3):** Aus den beiden „erst nach“ folgt nie allein, dass durchgeführt werden darf. -/
theorem durchfuehrung_nie_ja (v : Verfahren) (e k : Bool) : durchfuehrungRegel v e k ≠ .ja := by
  cases v <;> cases e <;> cases k <;> decide

/-- **Satz (Vorlauf):** Nach dem rechnerisch letzten Tag ist die Anzeige verspätet, unter beiden Lesarten. -/
theorem zu_spaet_nein (tage : Nat) (anzeige beginn : Datum) (h : beginn.toTag - tage < anzeige.toTag) :
    rechtzeitigVorherRegel tage anzeige beginn = .nein := by
  unfold rechtzeitigVorherRegel
  simp only [Fristende.Fristfunktion.ende, Fristende.Ende.aus]
  generalize hw : Fristende.vorangehenderTagAvg (Fristende.argKalender .offen) (beginn.toTag - tage) = w
  have hle : w ≤ beginn.toTag - tage := by
    rw [← hw]
    exact Fristende.vorangehenderTagAvg_le _ _
  split
  · rename_i he
    simp only [Fristende.Ende.rechtzeitig, ofBool]
    have hn : ¬ anzeige.toTag ≤ w := fun hc => Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (Nat.le_trans hc hle) h)
    rw [decide_eq_false hn]
  · simp only [Fristende.Ende.rechtzeitig]
    have hn : ¬ anzeige.toTag ≤ w := fun hc => Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (Nat.le_trans hc hle) h)
    rw [ite_eq_right hn, ite_eq_left h]

/-- **Satz (Vorlauf, Monotonie):** Wer am Tag `a` sicher rechtzeitig anzeigt, wahrt die Frist auch, wenn er früher anzeigt. -/
theorem frueher_anzeigen_wahrt (tage : Nat) (a a' beginn : Datum) (hle : toTag a' ≤ toTag a)
    (h : rechtzeitigVorherRegel tage a beginn = .ja) : rechtzeitigVorherRegel tage a' beginn = .ja := by
  unfold rechtzeitigVorherRegel at *
  generalize Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) (beginn.toTag - tage) = e at h ⊢
  cases e with
  | am t =>
    simp only [Fristende.Ende.rechtzeitig, ofBool] at h ⊢
    by_cases hc : toTag a ≤ t
    · rw [decide_eq_true (Nat.le_trans hle hc)]
    · rw [decide_eq_false hc] at h
      exact absurd h (by decide)
  | offen f s =>
    simp only [Fristende.Ende.rechtzeitig] at h ⊢
    by_cases hc : toTag a ≤ f
    · rw [ite_eq_left (Nat.le_trans hle hc)]
    · rw [ite_eq_right hc] at h
      split at h <;> exact absurd h (by decide)

/-! ## Grenzen beidseitig -/

/-- § 16 Abs 5, § 17 Abs 3: 5 000 Personen sind noch keine Großveranstaltung, 5 001 gleichzeitig schon; 5 000 gleichzeitig bei 5 001
    insgesamt ist offen. -/
theorem grenze_grossveranstaltung :
    gross ⟨5000, 5000, 0⟩ = .nein ∧ gross ⟨5001, 5001, 0⟩ = .ja ∧ gross ⟨5000, 5001, 0⟩ = .offen ∧ gross ⟨4000, 4000, 1001⟩ = .offen := by decide

/-- § 16 Abs 3 Z 7 und 8: Sicherheits- und Sanitätskonzept erst über 5 000 (gleichzeitig), Umwelt- und Abfallkonzept erst über 2 000;
    beide Grenzen beidseitig. -/
theorem grenze_unterlagen :
    zusatzunterlagenRegel ⟨5000, 5000, 0⟩ = ⟨false, .ja⟩ ∧ zusatzunterlagenRegel ⟨5001, 5001, 0⟩ = ⟨true, .ja⟩ ∧
    zusatzunterlagenRegel ⟨2000, 2000, 0⟩ = ⟨false, .nein⟩ ∧ zusatzunterlagenRegel ⟨2001, 2001, 0⟩ = ⟨false, .ja⟩ ∧
    zusatzunterlagenRegel ⟨2000, 2001, 0⟩ = ⟨false, .offen⟩ := by decide

set_option maxRecDepth 100000 in
/-- § 14 Abs 3: Anzeige am Dienstag, 1. 6. 2027, für einen Beginn am 29. 6. 2027 (28 Tage) ist rechtzeitig, am 2. 6. 2027 nicht mehr. -/
theorem grenze_vier_wochen :
    rechtzeitigVorherRegel vorlaufMobileAnlage ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = .ja ∧
    rechtzeitigVorherRegel vorlaufMobileAnlage ⟨2027, 6, 2⟩ ⟨2027, 6, 29⟩ = .nein := by decide

set_option maxRecDepth 100000 in
/-- § 15 Abs 3 und § 23 Abs 8: Beginn am 8. 6. 2027, Anzeige am Dienstag, 1. 6., rechtzeitig, am 2. 6. nicht mehr. -/
theorem grenze_eine_woche :
    rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = .ja ∧
    rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 2⟩ ⟨2027, 6, 8⟩ = .nein := by decide

set_option maxRecDepth 100000 in
/-- Beginn am Sonntag, 20. 6. 2027: Der rechnerisch letzte Tag ist Sonntag, 13. 6. Am Freitag, 11. 6., ist die Anzeige rechtzeitig, am
    Samstag, 12. 6., und am Sonntag offen, am Montag, 14. 6., verspätet. -/
theorem grenze_vorlauf_sonntag :
    rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 11⟩ ⟨2027, 6, 20⟩ = .ja ∧
    rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 12⟩ ⟨2027, 6, 20⟩ = .offen ∧
    rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 13⟩ ⟨2027, 6, 20⟩ = .offen ∧
    rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 14⟩ ⟨2027, 6, 20⟩ = .nein := by decide

/-- § 21 Abs 1: Prüfpflicht ab Fassungsraum 500, bei 499 nicht; ohne Bewilligung auf Dauer nicht (Beispiel: 800). -/
theorem grenze_pruefung_500 :
    wiederkehrendePruefungRegel true 499 = false ∧ wiederkehrendePruefungRegel true 500 = true ∧
    wiederkehrendePruefungRegel false 800 = false := by decide

/-! ## Nicht-Leerheit: jeder Ausgang jeder Entscheidung -/

set_option maxRecDepth 100000 in
/-- Beispiel: Anmeldung, vollständig eingelangt am 31. 1. 2027 (Klemmregel). Voll: 28. 2. 2027 ist ein Sonntag, die Spanne reicht bis
    1. 3.; bei 6 000 Personen Freitag, 30. 4. Vereinfacht: Sonntag, 14. 2., bis 15. 2.; bei 6 000 Personen wie ein Monat. -/
theorem beispiel_entscheidungsfristen :
    entscheidungsEndeRegel .voll ⟨3000, 3000, 0⟩ ⟨2027, 1, 31⟩ = .offen (toTag ⟨2027, 2, 28⟩) (toTag ⟨2027, 3, 1⟩) ∧
    entscheidungsEndeRegel .voll ⟨6000, 6000, 0⟩ ⟨2027, 1, 31⟩ = .am (toTag ⟨2027, 4, 30⟩) ∧
    entscheidungsEndeRegel .vereinfacht ⟨3000, 3000, 0⟩ ⟨2027, 1, 31⟩ = .offen (toTag ⟨2027, 2, 14⟩) (toTag ⟨2027, 2, 15⟩) ∧
    entscheidungsEndeRegel .vereinfacht ⟨6000, 6000, 0⟩ ⟨2027, 1, 31⟩ = .offen (toTag ⟨2027, 2, 28⟩) (toTag ⟨2027, 3, 1⟩) := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Personenzahl offen): 4 000 gleichzeitig, 6 000 insgesamt: Die Frist des vollen Verfahrens endet zwischen dem 28. 2. und
    dem 30. 4. 2027. -/
theorem beispiel_gross_offen :
    entscheidungsEndeRegel .voll ⟨4000, 6000, 0⟩ ⟨2027, 1, 31⟩ = .offen (toTag ⟨2027, 2, 28⟩) (toTag ⟨2027, 4, 30⟩) := by decide

/-- Beispiel (Durchführung): Im vollen Verfahren hilft die Kenntnisnahme nicht, es braucht die rechtskräftige Eignungsfeststellung; im
    vereinfachten umgekehrt. -/
theorem beispiel_durchfuehrung :
    durchfuehrungRegel .voll false true = .nein ∧ durchfuehrungRegel .voll true false = .offen ∧
    durchfuehrungRegel .vereinfacht true false = .nein ∧ durchfuehrungRegel .vereinfacht false true = .offen := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (§ 21): Letzte Prüfung am 29. 2. 2028: fällig am Montag, 28. 2. 2033 (Klemmregel); am 15. 3. 2026: der 15. 3. 2031 ist ein
    Samstag, die Spanne reicht bis Montag, 17. 3. -/
theorem beispiel_pruefung_wrvg :
    naechstePruefungRegel ⟨2028, 2, 29⟩ = .am (toTag ⟨2033, 2, 28⟩) ∧
    naechstePruefungRegel ⟨2026, 3, 15⟩ = .offen (toTag ⟨2031, 3, 15⟩) (toTag ⟨2031, 3, 17⟩) := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Stichtag und unmögliche Zahlen): Vor dem 1. Dezember 2020 und bei weniger Besuchern insgesamt als gleichzeitig keine
    Antwort. -/
theorem beispiel_stichtag_verfahren :
    entscheidungsEnde .voll ⟨300, 300, 0⟩ ⟨2020, 11, 30⟩ = none ∧ entscheidungsEnde .voll ⟨300, 200, 0⟩ ⟨2027, 1, 4⟩ = none ∧
    (entscheidungsEnde .voll ⟨300, 300, 0⟩ ⟨2020, 12, 1⟩).isSome = true ∧ zusatzunterlagen ⟨2027, 1, 4⟩ ⟨10, 5, 0⟩ = none ∧
    zusatzunterlagen ⟨2027, 1, 4⟩ ⟨2001, 2001, 0⟩ = some ⟨false, .ja⟩ ∧ gross ⟨10, 5, 0⟩ = .offen ∧
    durchfuehrungW ⟨2020, 11, 30⟩ .voll false false = .offen ∧ durchfuehrungW ⟨2020, 12, 1⟩ .voll false false = .nein ∧
    rechtzeitigVorher vorlaufWoche ⟨2020, 11, 20⟩ ⟨2020, 11, 30⟩ = .offen ∧
    rechtzeitigVorher vorlaufWoche ⟨2020, 11, 20⟩ ⟨2020, 12, 1⟩ = .ja ∧
    wiederkehrendePruefung ⟨2020, 11, 30⟩ true 500 = none ∧ wiederkehrendePruefung ⟨2027, 1, 4⟩ true 500 = some true ∧
    naechstePruefungSpaetestens ⟨2015, 11, 30⟩ = none ∧ (naechstePruefungSpaetestens ⟨2026, 3, 15⟩).isSome = true := by decide

/-! ## Die allgemeinen Sätze an Daten -/

example : (Fristende.Ende.aus 3 5).frueh = 3 := frueh_aus 3 5
example : toTag (entscheidungsTag .vereinfacht true ⟨2027, 1, 31⟩) ≤ toTag (entscheidungsTag .voll true ⟨2027, 1, 31⟩) :=
  vereinfacht_nie_spaeter _ _ (by decide) (by decide)
example : (entscheidungsEndeRegel .vereinfacht ⟨4000, 6000, 0⟩ ⟨2027, 1, 31⟩).frueh ≤ (entscheidungsEndeRegel .voll ⟨4000, 6000, 0⟩ ⟨2027, 1, 31⟩).frueh :=
  vereinfacht_ende_nie_spaeter _ _ (by decide) (by decide)
example : toTag (plusMonate ⟨2027, 1, 31⟩ 1) + 58 ≤ toTag (plusMonate ⟨2027, 1, 31⟩ 3) :=
  grossveranstaltung_nie_frueher _ (by decide) (by decide)
example : gross ⟨4000, 6000, 0⟩ = .offen := gross_offen _ (by decide) (by decide)
example : durchfuehrungRegel .voll true true ≠ .ja := durchfuehrung_nie_ja _ _ _
set_option maxRecDepth 100000 in
example : rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 14⟩ ⟨2027, 6, 20⟩ = .nein := zu_spaet_nein _ _ _ (by decide)
set_option maxRecDepth 100000 in
example : rechtzeitigVorherRegel vorlaufWoche ⟨2027, 6, 1⟩ ⟨2027, 6, 20⟩ = .ja :=
  frueher_anzeigen_wahrt _ ⟨2027, 6, 11⟩ _ _ (by decide) grenze_vorlauf_sonntag.1

/-! ## Grenzfälle -/

/-- Im vollen Verfahren zählt die Eignungsfeststellung, im vereinfachten die Kenntnisnahme. -/
example : durchfuehrungW ⟨2027, 1, 1⟩ .vereinfacht false true = .offen ∧ durchfuehrungW ⟨2027, 1, 1⟩ .voll true false = .offen := by
  decide
/-- Fünf Jahre nach der letzten Prüfung; liegt dieser Tag am 1. Dezember 2020, gibt es schon eine Antwort. -/
example : (naechstePruefungSpaetestens ⟨2015, 12, 1⟩).isSome = true := by decide
example : (naechstePruefungSpaetestens ⟨2021, 1, 4⟩).map (·.frueh) = some (Grundlagen.Datum.toTag ⟨2026, 1, 4⟩) := by decide

end AustrianLawLean.WrVG.Verfahren

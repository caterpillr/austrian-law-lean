import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Katastrophenhilfegesetz: Entschädigung und Geltendmachung (§§ 25, 35)

Fassung: RIS, Vorarlberger Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000269, Katastrophenhilfegesetz,
in Kraft 1. Jänner 1980, § 37 Abs 1; § 25 zuletzt geändert durch LGBl. Nr. 72/2012 und 44/2013, laut RIS-Fassungsvermerk). Dokumentnummern
je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 25 Abs 1** (`LVB40003753`): „Dauert die auf Anforderung erbrachte Dienstleistung länger als zehn Stunden, so ist für den Verdienstausfall, der durch die längere Dauer der Dienstleistung entsteht, Entschädigung bis zu jenem Höchstbetrag zu leisten, der sich ergibt, wenn ab Beginn der 11. Stunde der Dienstleistung für jede volle Stunde 0,5 v.H. des Gehaltes eines Gemeindebeamten der Dienstklasse V, Gehaltsstufe 2, […] berechnet werden.“
* **§ 25 Abs 4** (`LVB40003753`): „Die Entschädigung ist von der Gemeinde zu leisten. Der Anspruch auf Entschädigung ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Erlass der Verordnung bzw. nach Rechtskraft der Entscheidung über die Anforderung geltend zu machen. Wenn eine Einigung über die Entschädigung nicht zustande kommt, kann jede der Parteien innerhalb eines Jahres nach Einbringung des Antrags die Festsetzung der Entschädigung bei der Bezirkshauptmannschaft beantragen.“
* **§ 35** (`LVB40003746`): „Wer mutwillig einen Katastropheneinsatz veranlasst oder vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der einen Katastropheneinsatz zur Folge hat, hat die Kosten des Einsatzes und den dabei der Gemeinde oder dem Land entstandenen Schaden zu ersetzen. Sonstige Schadenersatzansprüche werden hiedurch nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt in diesem Modul. Für § 25 Abs 4 und § 35 ist die Abfrage beim Verwaltungsgerichtshof, beim Landesverwaltungsgericht
und bei der Justiz (Rechtssätze und Entscheidungstexte) noch offen; dieses Modul stützt sich auf keine Entscheidung.

## Befunde

* **Höchstbetrag ab der elften Stunde (`hoechstbetrag_stunde_grenze`)**: Erst eine Dienstleistung über zehn Stunden begründet den Anspruch, und zwar
  für jede volle Stunde ab Beginn der elften Stunde, je 0,5 Prozent des Gehalts. Ob die Stunde voll ist, zählt das Modell in Minuten (659
  Minuten: keine Stunde; 660 Minuten: eine Stunde). Das Gesetz nennt eine Obergrenze („bis zu jenem Höchstbetrag“), keinen festen Betrag.
* **Zwei Auslöser der Zweijahresfrist (`geltendmachung_grenze`)**: Der Satz nennt „Erlass der Verordnung bzw. nach Rechtskraft der Entscheidung“. Welches Ereignis gilt, hängt davon ab, wie die Anforderung erging. Das Modell verlangt das Datum des Auslösers als
  Eingabe; das Ende ist der gleichnamige Tag nach zwei Jahren (`Datum.plusJahre`), am Werktag ist es Lesart.
* **Festsetzungsantrag (`festsetzungRechtzeitig`)**: „innerhalb eines Jahres nach Einbringung des Antrags“. Das Gesetz sagt nicht, welcher
  Antrag gemeint ist. Das Modell rechnet vom Antrag auf Entschädigung; das ist eine Lesart.
* **Kostenhaftung wie die Übertretung (`kostenhaftung`)**: § 35 verlangt Mutwillen, Vorsatz oder grobe Fahrlässigkeit, dieselbe Schwelle wie § 36
  Abs 1 lit a. Die Höhe der Kosten und des Schadens rechnet das Modell nicht.

## Geltungsbeginn

§ 25 gilt in der Fassung LGBl. Nr. 72/2012 und 44/2013 (RIS-Fassungsvermerk); § 37 Abs 3 regelt die Verfahren, die am 31. Dezember 2013 anhängig waren. Für Auslöser bis 31. Dezember 2013 antwortet das Modell `offen` (Stichtag in `geltendmachungRechtzeitig`). Gelesen: §§ 23, 25, 35, 37 im RIS-Volltext.

## Nicht modelliert

* § 25 Abs 2 (Sachleistungen: Verdienstausfall, Verbrauch und Wertminderung) und § 25 Abs 3 (Anrechnung vermögensrechtlicher Vorteile): Höhe nicht gerechnet.
* Die Höhe des Gehalts (Eingabe; das Modell nimmt keinen Gehaltswert an) und Teuerungs- und besondere Zulagen.
* Das Verfahren vor der Bezirkshauptmannschaft und das Landesverwaltungsgericht; Festsetzung mit Bescheid (Satz 4).
* § 25 Abs 4 Satz 1 („Die Entschädigung ist von der Gemeinde zu leisten“) und die Frage, wer bei einer Leistung des Landes zahlt.
* § 30a Abs 4 bis 6 (Entschädigung bei Enteignung für Schutzräume, nach dem EisbEG sinngemäß).
* Übergangsbestimmung § 37 Abs 3: Entschädigungsverfahren, die am 31. Dezember 2013 bei Gericht anhängig waren, enden nach dem alten Recht; das Modell rechnet nur das geltende Recht.
* Frühere Fassungen von § 25 (LGBl. Nr. 72/2012 und 44/2013): die Fristen gelten für die Fassung vom 28. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25, 35 Vbg. Katastrophenhilfegesetz | `hoechstbetrag_stunde_grenze`, `geltendmachung_grenze`

namespace AustrianLawLean.VbgKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## § 25 Abs 1: Höchstbetrag für Dienstleistungen über zehn Stunden -/

/-- Höchstbetrag der Entschädigung für den Verdienstausfall in Cent (§ 25 Abs 1). `gehaltCent` ist das Gehalt eines Gemeindebeamten der
    Dienstklasse V, Gehaltsstufe 2, mit Zulagen (Eingabe). `dauerMinuten` ist die Dauer der Dienstleistung in Minuten. Ab der elften Stunde
    zählt jede volle Stunde mit 0,5 Prozent des Gehalts, also `gehalt / 200`. Abgerundet auf ganze Cent (das Gesetz nennt keine Rundung). -/
def hoechstbetragCent (gehaltCent dauerMinuten : Nat) : Nat :=
  let volleStunden := if 600 ≤ dauerMinuten then (dauerMinuten - 600) / 60 else 0
  volleStunden * gehaltCent / 200

/-- Stufe an der Grenze: 659 Minuten sind noch keine volle Stunde nach zehn Stunden, 660 Minuten sind eine. -/
theorem hoechstbetrag_stunde_grenze (g : Nat) :
    hoechstbetragCent g 600 = 0 ∧ hoechstbetragCent g 659 = 0 ∧ hoechstbetragCent g 660 = g / 200 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [hoechstbetragCent]

/-- Nicht-Leerheit mit exaktem Ergebnis: Gehalt 2 000 Euro (200 000 Cent), 12 Stunden: zwei volle Stunden zu je 0,5 Prozent, das sind je
    10 Euro (1 000 Cent), insgesamt 2 000 Cent = 20 Euro. -/
example : hoechstbetragCent 200000 720 = 2000 := by decide

/-! ## § 25 Abs 4: Geltendmachung und Festsetzungsantrag -/

/-- Stichtag: Übergang LGBl. Nr. 44/2013, Auslöser bis 31. Dezember 2013 sind `offen`. -/
def stichtag : Datum := ⟨2013, 12, 31⟩

/-- Ob der Anspruch rechtzeitig geltend gemacht ist (Stichtag 31. Dezember 2013; § 25 Abs 4 Satz 2: „innerhalb von zwei Jahren nach Erlass der Verordnung bzw. nach
    Rechtskraft der Entscheidung“). `ausloesung` ist das Datum des Erlasses oder der Rechtskraft (Eingabe). Das Ende ist der gleichnamige
    Tag nach zwei Jahren (`Datum.plusJahre`, Klemmregel am 29. Februar). Ob ein freier Tag das Ende verschiebt, sagt das Gesetz nicht:
    dazwischen `offen`. -/
def geltendmachungRechtzeitig (ausloesung geltend : Datum) : Wertung :=
  if Datum.le ausloesung stichtag then .offen
  else rechtzeitigMitOderOhneVerschiebung (ausloesung.plusJahre 2) geltend

/-- Der Festsetzungsantrag bei der Bezirkshauptmannschaft (§ 25 Abs 4 Satz 3; Stichtag wie bei `geltendmachungRechtzeitig`) ist binnen eines Jahres nach der Einbringung des Antrags zu stellen.
    Lesart: „des Antrags“ meint den Antrag auf Entschädigung (`einbringung`); das Gesetz nennt ihn nicht ausdrücklich. -/
def festsetzungRechtzeitig (einbringung festsetzung : Datum) : Wertung :=
  if Datum.le einbringung stichtag then .offen
  else rechtzeitigMitOderOhneVerschiebung (einbringung.plusJahre 1) festsetzung

/-- Grenze der Zweijahresfrist: Erlass am 1. März 2027 (kein Schalttag), Ende 1. März 2029; am 1. März 2029 rechtzeitig, am 2. März nicht. -/
theorem geltendmachung_grenze :
    geltendmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = .nein := by decide +kernel

/-- Nicht-Leerheit: Ein Erlass am 29. Februar 2028 endet am 28. Februar 2030 (Klemmregel), die Antwort am 1. März 2030 ist dann nicht mehr rechtzeitig. -/
example : geltendmachungRechtzeitig ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = .nein := by decide +kernel

/-- Die Festsetzung muss innerhalb eines Jahres beantragt werden: am 1. März 2028 ist es noch rechtzeitig, am 2. März nicht. -/
theorem festsetzung_grenze :
    festsetzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    festsetzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-! ## § 35: Kostenhaftung -/

/-- Kostenersatz für den Katastropheneinsatz (§ 35): die Schwelle ist dieselbe wie bei § 36 Abs 1 lit a, Mutwille, Vorsatz oder grobe Fahrlässigkeit
    (Eingabe). Die Höhe der Kosten rechnet das Modell nicht, `ja` heißt nur „dem Grunde nach“. -/
def kostenhaftung (mutwilligOderVorsatzOderGrob : Bool) : Wertung :=
  if mutwilligOderVorsatzOderGrob then .ja else .nein

/-- Nicht-Leerheit: Ohne Mutwillen, Vorsatz und grobe Fahrlässigkeit besteht keine Kostenhaftung nach § 35 (`nein`, nicht „straflos“). -/
example : kostenhaftung false = .nein ∧ kostenhaftung true = .ja := by decide

end AustrianLawLean.VbgKHG.Entschaedigung

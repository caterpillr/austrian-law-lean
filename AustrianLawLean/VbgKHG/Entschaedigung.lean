import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Vorarlberger Katastrophenhilfegesetz: Entschädigung und Geltendmachung (§ 25)

Fassung: RIS, Vorarlberger Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000269, Katastrophenhilfegesetz,
in Kraft 1. Jänner 1980, § 37 Abs 1; § 25 zuletzt geändert durch LGBl. Nr. 72/2012 und 44/2013, laut RIS-Fassungsvermerk). Dokumentnummern
je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 25 Abs 1** (`LVB40003753`): „Dauert die auf Anforderung erbrachte Dienstleistung länger als zehn Stunden, so ist für den Verdienstausfall, der durch die längere Dauer der Dienstleistung entsteht, Entschädigung bis zu jenem Höchstbetrag zu leisten, der sich ergibt, wenn ab Beginn der 11. Stunde der Dienstleistung für jede volle Stunde 0,5 v.H. des Gehaltes eines Gemeindebeamten der Dienstklasse V, Gehaltsstufe 2, […] berechnet werden.“
* **§ 25 Abs 4** (`LVB40003753`): „Die Entschädigung ist von der Gemeinde zu leisten. Der Anspruch auf Entschädigung ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Erlass der Verordnung bzw. nach Rechtskraft der Entscheidung über die Anforderung geltend zu machen. Wenn eine Einigung über die Entschädigung nicht zustande kommt, kann jede der Parteien innerhalb eines Jahres nach Einbringung des Antrags die Festsetzung der Entschädigung bei der Bezirkshauptmannschaft beantragen.“
* **§ 35** (`LVB40003746`): „Wer mutwillig einen Katastropheneinsatz veranlasst oder vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der einen Katastropheneinsatz zur Folge hat, hat die Kosten des Einsatzes und den dabei der Gemeinde oder dem Land entstandenen Schaden zu ersetzen. Sonstige Schadenersatzansprüche werden hiedurch nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. 12. 2026 beim RIS nach der Norm ‚Vorarlberger Katastrophenhilfegesetz‘ (Rechtssätze bei VwGH, VfGH, Justiz und
Landesverwaltungsgerichten, Entscheidungstexte bei VwGH und Landesverwaltungsgerichten): keine Treffer. Das Modul stützt sich auf keine
Entscheidung.

## Befunde

* **Höchstbetrag ab der elften Stunde (`hoechstbetrag_stunde_grenze`)**: Erst eine Dienstleistung über zehn Stunden begründet den Anspruch, und zwar
  für jede volle Stunde ab Beginn der elften Stunde, je 0,5 Prozent des Gehalts. Ob die Stunde voll ist, zählt das Modell in Minuten (659
  Minuten: keine Stunde; 660 Minuten: eine Stunde). Das Gesetz nennt eine Obergrenze („bis zu jenem Höchstbetrag“), keinen festen Betrag.
* **Zwei Auslöser der Zweijahresfrist (`geltendmachung_grenze`)**: Der Satz nennt „Erlass der Verordnung bzw. nach Rechtskraft der Entscheidung“. Welches Ereignis gilt, hängt davon ab, wie die Anforderung erging. Das Modell verlangt das Datum des Auslösers als
  Eingabe; das Ende ist der gleichnamige Tag nach zwei Jahren (`Datum.plusJahre`), am Werktag ist es Lesart. Fällt es auf einen Samstag,
  Sonntag oder Feiertag, rückt es auf den nächsten Werktag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb, VwGH 95/18/0786, gleich; am 24. Dezember und am
  Karfreitag `offen`). Eingabe ist der Tag des Einlangens. Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist bis zum so
  verlängerten Ende `offen` (COVID-19-VwBG § 2).
* **Festsetzungsantrag (`festsetzungRechtzeitig`)**: „innerhalb eines Jahres nach Einbringung des Antrags“. Das Gesetz sagt nicht, welcher
  Antrag gemeint ist. Das Modell rechnet vom Antrag auf Entschädigung; das ist eine Lesart.

## Geltungsbeginn

§ 25 gilt in der Fassung LGBl. Nr. 72/2012 und 44/2013 (RIS-Fassungsvermerk); § 37 Abs 3 regelt die Verfahren, die am 31. Dezember 2013 anhängig waren. Für Auslöser bis 31. Dezember 2013 antwortet das Modell `offen` (Stichtag in `geltendmachungRechtzeitig`). Gelesen: §§ 23, 25, 35, 37 im RIS-Volltext.

## Nicht modelliert

* § 35 (Kostenersatz des Einsatzes und des Schadens bei Mutwillen, Vorsatz oder grober Fahrlässigkeit): nur im Zitat, nicht als Funktion.
* § 29 (sinngemäße Anwendung von Bestimmungen des 2. Abschnitts auf die Katastrophenhilfe des Landes).
* § 25 Abs 2 (Sachleistungen: Verdienstausfall, Verbrauch und Wertminderung) und § 25 Abs 3 (Anrechnung vermögensrechtlicher Vorteile): Höhe nicht gerechnet.
* Die Höhe des Gehalts samt besonderer Zulagen und Teuerungszulagen (Eingabe; das Modell nimmt keinen Gehaltswert an).
* Das Verfahren vor der Bezirkshauptmannschaft und das Landesverwaltungsgericht; Festsetzung mit Bescheid (Satz 4).
* § 25 Abs 4 Satz 1 („Die Entschädigung ist von der Gemeinde zu leisten“) und die Frage, wer bei einer Leistung des Landes zahlt.
* § 30a Abs 4 bis 6 (Entschädigung bei Enteignung für Schutzräume, nach dem EisbEG sinngemäß).
* Übergangsbestimmung § 37 Abs 3: Entschädigungsverfahren, die am 31. Dezember 2013 bei Gericht anhängig waren, enden nach dem alten Recht; das Modell rechnet nur das geltende Recht.
* Frühere Fassungen von § 25 (LGBl. Nr. 72/2012 und 44/2013): die Fristen gelten für die Fassung vom 28. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 25 Vbg. Katastrophenhilfegesetz | `hoechstbetrag_stunde_grenze`, `geltendmachung_grenze`

namespace AustrianLawLean.VbgKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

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
    Tag nach zwei Jahren (`Datum.plusJahre`, Klemmregel am 29. Februar); ein freier Endtag rückt auf den nächsten Werktag. -/
def geltendmachungRechtzeitig (ausloesung geltend : Datum) : Wertung :=
  if Datum.le ausloesung stichtag then .offen
  else antragsfrist ausloesung (ausloesung.plusJahre 2) geltend

/-- Der Festsetzungsantrag bei der Bezirkshauptmannschaft (§ 25 Abs 4 Satz 3; Stichtag wie bei `geltendmachungRechtzeitig`) ist binnen eines Jahres nach der Einbringung des Antrags zu stellen.
    Lesart: „des Antrags“ meint den Antrag auf Entschädigung (`einbringung`); das Gesetz nennt ihn nicht ausdrücklich. Ein freier Endtag
    rückt auf den nächsten Werktag. -/
def festsetzungRechtzeitig (einbringung festsetzung : Datum) : Wertung :=
  if Datum.le einbringung stichtag then .offen
  else antragsfrist einbringung (einbringung.plusJahre 1) festsetzung

/-- Freier letzter Tag: Erlass am 5. Mai 2027, rechnerisches Ende Samstag, 5. Mai 2029: am Montag, 7. Mai 2029, noch rechtzeitig. -/
example : geltendmachungRechtzeitig ⟨2027, 5, 5⟩ ⟨2029, 5, 7⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2027, 5, 5⟩ ⟨2029, 5, 8⟩ = .nein := by decide +kernel

/-- Erlass am 10. April 2018: die zwei Jahre hätten am 10. April 2020 geendet; im April 2020 ist das Ergebnis `offen`. -/
example : geltendmachungRechtzeitig ⟨2018, 4, 10⟩ ⟨2020, 4, 20⟩ = .offen := by decide +kernel

/-- Grenze der Zweijahresfrist: Erlass am 1. März 2027 (kein Schalttag), Ende 1. März 2029; am 1. März 2029 rechtzeitig, am 2. März nicht. -/
theorem geltendmachung_grenze :
    geltendmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = .nein := by decide +kernel

/-- Nicht-Leerheit: Ein Erlass am 29. Februar 2028 endet am 28. Februar 2030 (Klemmregel), die Antwort am 1. März 2030 ist dann nicht mehr rechtzeitig. -/
example : geltendmachungRechtzeitig ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = .nein := by decide +kernel

/-- Die Festsetzung muss innerhalb eines Jahres beantragt werden: am 1. März 2028 ist es noch rechtzeitig, am 2. März nicht. -/
theorem festsetzung_grenze_vbgKatastrophe :
    festsetzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    festsetzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-- Bis 31. Dezember 2013 ausgelöst: `offen`; ab 1. Jänner 2014 antwortet das Modell. -/
example : geltendmachungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 6, 2⟩ = .offen ∧
    geltendmachungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 6, 2⟩ = .ja ∧
    festsetzungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 6, 2⟩ = .offen ∧
    festsetzungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 6, 2⟩ = .ja := by decide +kernel

end AustrianLawLean.VbgKHG.Entschaedigung

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Wiener Katastrophenhilfe- und Krisenmanagementgesetz: Kosten, Entschädigung, Schadenersatz und Fristen (§§ 21 bis 23)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000075). Dokumentnummern je Bestimmung:
§ 21 `LWI40001627`, § 22 `LWI40001628`, § 23 `LWI40001629`. Das Gesetz (LGBl. Nr. 60/2003)
trat am Tag nach seiner Kundmachung in Kraft (§ 28) und ersetzte das Wiener Katastrophenhilfegesetz, LGBl. für Wien Nr. 8/1978.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 21 Abs 2** (`LWI40001627`): „Wer mutwillig einen Einsatz nach diesem Gesetz veranlasst oder vorsätzlich oder grob fahrlässig einen Umstand
  herbeiführt, der einen Einsatz zur Folge hat, ist verpflichtet, der Gemeinde die Einsatzkosten und die beim Einsatz entstandenen Schäden zu
  ersetzen.“
* **§ 22 Abs 1** (`LWI40001628`): „Für die durch Maßnahmen gemäß § 18 verursachten Schäden und für die auf Anordnung gemäß §§ 19 und 20 erbrachten
  Sach- und Dienstleistungen gebührt eine angemessene Entschädigung. Ansprüche gemäß § 18 bestehen jedoch insoweit nicht, als die Maßnahme dem
  Betroffenen selbst oder seinen Angehörigen zum unmittelbaren Schutz vor Personen- oder Sachschäden diente.“
* **§ 22 Abs 2** (`LWI40001628`): „Sofern über die Entschädigung binnen sechs Monaten ab Anmeldung einer Forderung keine Vereinbarung mit der
  Gemeinde erzielt wird, können solche Ansprüche beim sachlich und örtlich zuständigen Gericht geltend gemacht werden.“
* **§ 23 Abs 2** (`LWI40001629`): „Ansprüche auf Schadenersatz nach Abs. 1 sind binnen sechs Monaten ab Schadenseintritt bei sonstigem Verlust bei der
  Gemeinde schriftlich anzumelden. Nach Ablauf der Frist können Ansprüche nur mehr dann geltend gemacht werden, wenn der Nachweis erbracht wird, dass der
  Berechtigte nicht in der Lage war, seine Forderung fristgerecht anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 29. Dezember 2026 beim RIS nach ‚Wiener Katastrophenhilfe- und Krisenmanagementgesetz‘ (Rechtssätze und Entscheidungstexte bei
VwGH, Landesverwaltungsgerichten, Justiz) ohne Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Schadenersatz nur bei Frist oder Nachweis (`schadenFristEingehalten`)**: Nach sechs Monaten ab Schadenseintritt zählt nur noch der Nachweis,
  dass der Berechtigte nicht in der Lage war, fristgerecht anzumelden. Das Modell verwendet `Wertung.oder`: Ist die Frist eingehalten, ist die
  Antwort `ja`; ist der Nachweis erbracht, `ja`; sonst die Frist-Antwort. Den Nachweis legt die Eingabe fest.
* **Tag der Anmeldung (Lesart):** Eingabe ist der Tag, an dem die schriftliche Anmeldung einlangt; ob der Postlauf mitzählt, sagt das
  Gesetz nicht.
* **Ende der sechs Monate (`schadenFristEingehalten`)**: Das Ende ist der gleichnamige Tag im sechsten Monat danach (`Datum.plusMonate`),
  ein freier Endtag rückt nach `antragsfrist` (§ 33 Abs 2 AVG oder Art 5 EuFrÜb). Lesart: Das Landesgesetz ordnet die Verschiebung nicht ausdrücklich
  an. Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist das Ergebnis bis zum verlängerten Ende `offen` (COVID-19-VwBG § 2).
* **Gericht nur ohne Einigung nach sechs Monaten (`gerichtsweg`)** (ein bloßer Zeitablauf: der Endtag rückt hier nicht, Lesart): Der Gerichtsweg setzt voraus, dass keine Vereinbarung zustande kommt. Ohne Einigung
  und bis einschließlich zum Endtag der sechs Monate ist das Ergebnis `offen`, weil noch eine Einigung möglich ist; eine Einigung schließt den Gerichtsweg aus.
* **Schaden muss nachweisbar sein (§ 18)**: Der Anspruch für Schäden nach § 18 setzt einen nachweisbaren Schaden voraus. Das Modell prüft das nicht
  (Eingabe, nicht modelliert).
* **Entschädigung ohne Eigenschutz (`entschaedigung`)**: Der Ausschluss des § 22 Abs 1 Satz 2 gilt nur für Schäden nach § 18. Für Sach- und
  Dienstleistungen nach §§ 19 und 20 gebührt die Entschädigung, wenn sie auf Anordnung erbracht wurden; Eigenschutz schließt sie nicht aus.
  „Insoweit“ heißt: bei teilweisem Eigenschutz ist die Antwort `offen`, das Modell rechnet keine Quote.
* **Kostenersatz (`kostenersatz`)**: Der Ersatz setzt Mutwillen, Vorsatz oder grobe Fahrlässigkeit voraus; `verschulden` ist eine Wertung (Eingabe).
  § 21 Abs 1 (die Gemeinde trägt die Kosten, soweit nicht anderes bestimmt ist) ist nur als Zitat aufgenommen.

* **Vor Ablauf der sechs Monate** gibt `gerichtsweg` `offen` (Lesart, weil eine Einigung noch möglich ist). Gegenlesart: `nein`, weil die
  Voraussetzung nach dem Wortlaut noch nicht erfüllt ist.

## Geltungsbeginn

Als Inkrafttretensdatum der §§ 21 bis 23 führt das RIS den 1. Jänner 2014. Das passt nicht zu § 28 (Tag nach der Kundmachung von
LGBl. Nr. 60/2003); den Tag der Kundmachung hat dieses Modul nicht geprüft. `schadenFristEingehalten` antwortet deshalb erst für Schäden ab dem
Datum des RIS (`inkrafttretenLautRIS`), davor `offen`: Das heißt nur ‚nicht geprüft‘, nicht dass damals das frühere Gesetz galt. `gerichtsweg`,
`entschaedigung` und `kostenersatz` prüfen kein Datum. Die RIS-Liste führt für §§ 21 bis 23 keine frühere Fassung.

## Nicht modelliert

* § 6 Abs 2 und 3 (Entschädigung für die Duldung von Alarmeinrichtungen) und § 17.

* § 22 Abs 1 („angemessene Entschädigung“): die Höhe wird nicht gerechnet, es gibt keine Rechnungsregel im Gesetz.
* § 23 Abs 1 (Heilungskosten, Invaliditätsrente nach den Grundsätzen der Sozialhilfe, Bestattungskosten, Unterhalt der Hinterbliebenen): die
  Höhe und die Subsidiarität gegenüber anderen Leistungen (`anderweitig gedeckt`) sind nur genannt, nicht gerechnet.
* § 21 Abs 1 (Kostentragung durch die Gemeinde, Ausnahme für Einrichtungen und Organisationen auf Grund freiwilliger Zusage oder Vereinbarung).
* § 22 Abs 2 und § 23 Abs 2: das Verfahren vor der Gemeinde und vor Gericht; der Gerichtsweg ist nur als Bedingung der Antwort modelliert.
* § 27: die Gemeinde besorgt ihre Aufgaben im eigenen Wirkungsbereich; Auswirkung auf Fristen nicht gerechnet.
* @nicht-modelliert 20000075/p21/abs1: Kostentragung durch die Gemeinde, keine Entscheidung im Einzelfall
* @nicht-modelliert 20000075/p23/abs1: Heilungskosten, Invaliditätsrente, Bestattungskosten und Unterhalt; Höhe und Nachrang nicht gerechnet

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 21 bis 23 Wiener Katastrophenhilfe- und Krisenmanagementgesetz | `entschaedigung`, `schadenFristEingehalten`, `gerichtsweg`, `kostenersatz`

namespace AustrianLawLean.WrKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-- Inkrafttretensdatum der §§ 21 bis 23 laut RIS. Das Gesetz selbst ist älter (§ 28, LGBl. Nr. 60/2003, siehe Kopf); für Tage davor antwortet
    das Modell `offen` (nicht geprüft). -/
def inkrafttretenLautRIS : Datum := ⟨2014, 1, 1⟩

/-- Die beiden Arten der Entschädigung nach § 22 Abs 1: Schäden durch Maßnahmen nach § 18 und Sach- und Dienstleistungen auf Anordnung nach §§ 19 und 20. -/
inductive Grund where
  /-- Schäden durch Maßnahmen nach § 18: mit dem Ausschluss des Satzes 2. -/
  | massnahmeSchaden
  /-- Sach- und Dienstleistungen auf Anordnung nach §§ 19 und 20: ohne den Ausschluss des Satzes 2. -/
  | leistung

/-! ## § 22 Abs 1: Entschädigung -/

/-- Anspruch auf Entschädigung nach § 22 Abs 1. `schutz` (Wertung, Eingabe): die Maßnahme diente dem Betroffenen selbst oder seinen Angehörigen zum
    unmittelbaren Schutz vor Personen- oder Sachschäden. Bei Schäden nach § 18 schließt das den Anspruch aus (`nicht schutz`). Bei Leistungen
    nach §§ 19 und 20 gebührt die Entschädigung, wenn die Leistung auf Anordnung erbracht wurde (`aufAnordnung`, Tatsache). Diente die
    Maßnahme nur teilweise dem eigenen Schutz („insoweit“), ist `schutz` als `offen` einzugeben.
    @key 20000075/p22/abs1 -/
def entschaedigung (grund : Grund) (aufAnordnung : Bool) (schutz : Wertung) : Wertung :=
  match grund with
  | .massnahmeSchaden => Wertung.nicht schutz
  | .leistung => if aufAnordnung then .ja else .nein

/-- Schäden durch Schutzmaßnahmen: der Eigenschutz schließt den Anspruch aus. Leistungen auf Anordnung bleiben ohne Eigenschutz-Ausschluss. -/
theorem entschaedigung_schutz :
    entschaedigung .massnahmeSchaden true .ja = .nein ∧
    entschaedigung .massnahmeSchaden true .nein = .ja ∧
    entschaedigung .massnahmeSchaden true .offen = .offen ∧
    entschaedigung .leistung true .ja = .ja ∧
    entschaedigung .leistung false .ja = .nein := by
  decide

/-! ## § 22 Abs 2: Gerichtsweg -/

/-- Gerichtsweg nach § 22 Abs 2: `einigung` (Wertung, Eingabe): ob mit der Gemeinde eine Vereinbarung zustande kam. Mit Einigung ist der Weg zu
    Gericht zu (`nein`). Ohne Einigung ist er offen (`ja`), wenn seit der Anmeldung sechs Monate vergangen sind; davor `offen`.
    @key 20000075/p22/abs2 -/
def gerichtsweg (anmeldung tag : Datum) (einigung : Wertung) : Wertung :=
  match einigung with
  | .ja => .nein
  | .offen => .offen
  | .nein => if Datum.lt (anmeldung.plusMonate 6) tag then .ja else .offen

/-- Grenze der Sechs-Monats-Frist: Anmeldung am 1. März 2021, ohne Einigung ab dem 2. September 2021 Gericht; bis einschließlich 1. September offen. -/
theorem wrkhg_gerichtsweg_grenze :
    gerichtsweg ⟨2021, 3, 1⟩ ⟨2021, 8, 31⟩ .nein = .offen ∧
    gerichtsweg ⟨2021, 3, 1⟩ ⟨2021, 9, 1⟩ .nein = .offen ∧
    gerichtsweg ⟨2021, 3, 1⟩ ⟨2021, 9, 2⟩ .nein = .ja ∧
    gerichtsweg ⟨2021, 3, 1⟩ ⟨2021, 9, 2⟩ .ja = .nein := by
  decide +kernel

/-! ## § 23 Abs 2: Anmeldung von Schadenersatz -/

/-- Schadenersatz für Helfer (§ 23 Abs 1) muss binnen sechs Monaten ab Schadenseintritt schriftlich bei der Gemeinde angemeldet sein (§ 23 Abs 2
    Satz 1). `eintritt` (Eingabe): der Tag des Schadenseintritts. Die Frist endet am gleichnamigen Tag im sechsten Monat danach (`Datum.plusMonate`),
    ein freier Endtag rückt nach `antragsfrist`. Nach Fristablauf zählt nur der Nachweis, dass der Berechtigte nicht in der Lage war (`nachweis`,
    Wertung, Eingabe); `Wertung.oder` drückt beides zusammen aus: fristgerecht ist `ja`, sonst entscheidet der Nachweis. Vor dem Datum des RIS (`inkrafttretenLautRIS`): `offen`.
    @key 20000075/p23/abs2 -/
def schadenFristEingehalten (eintritt anmeldung : Datum) (nachweis : Wertung) : Wertung :=
  if Datum.lt eintritt inkrafttretenLautRIS then .offen
  else Wertung.oder (antragsfrist eintritt (eintritt.plusMonate 6) anmeldung) nachweis

/-- Anmeldung am 5. November 2021 (Schadenseintritt 5. Mai 2021; das Ende ist Freitag, 5. November 2021) ist rechtzeitig, am Montag, 8. November 2021,
    nicht mehr. Ohne Nachweis gilt das; mit Nachweis der fehlenden Fähigkeit ist auch die späte Anmeldung `ja`. -/
example : schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 5⟩ .nein = .ja ∧
    schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 8⟩ .nein = .nein ∧
    schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2022, 1, 10⟩ .ja = .ja := by
  decide +kernel

/-- Vor dem 1. Jänner 2014 (Datum des RIS) ist das Ergebnis `offen`: nicht geprüft. -/
example : schadenFristEingehalten ⟨2013, 5, 5⟩ ⟨2013, 6, 1⟩ .nein = .offen := by
  decide +kernel

/-! ## § 21 Abs 2: Kostenersatz -/

/-- Kostenersatz an die Gemeinde nach § 21 Abs 2. `begangen` (Tatsache, Eingabe): der Einsatz wurde mutwillig veranlasst oder ein Umstand wurde
    herbeigeführt, der einen Einsatz zur Folge hat. `verschulden` (Wertung, Eingabe): mutwillig, vorsätzlich oder grob fahrlässig.
    @key 20000075/p21/abs2 -/
def kostenersatz (begangen : Bool) (verschulden : Wertung) : Wertung :=
  if begangen then verschulden else .nein

/-- Kostenersatz nur bei Verschulden im Sinn des § 21 Abs 2: leichte Fahrlässigkeit ist keine Grundlage (eine Wertung `nein`). -/
theorem wrkhg_kostenersatz_verschulden :
    kostenersatz true .ja = .ja ∧ kostenersatz true .nein = .nein ∧ kostenersatz false .ja = .nein := by
  decide

end AustrianLawLean.WrKHG.Entschaedigung

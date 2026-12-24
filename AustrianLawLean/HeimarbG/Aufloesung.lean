import AustrianLawLean.HeimarbG.Entgelt
import AustrianLawLean.HeimarbG.Pflichten
import AustrianLawLean.AngG.AbfertigungAlt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heimarbeitsgesetz 1960: Auszahlung des Feiertagsentgelts, Verlust der Sonderzahlungen und Abfertigung

§§ 18 Abs 4, 27a Abs 8, 27b und 75 HeimarbG. Ergänzt `HeimarbG.Pflichten` (Ende und Fristen nach § 27a Abs 1, 2 und 7) und `HeimarbG.Entgelt`
(Entschädigung nach § 27a Abs 4 bis 6). Die Staffel und die Ausschlussgründe der §§ 23 und 23a AngG kommen aus `AngG.AbfertigungAlt`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961), CC BY 4.0.
§ 18 (`NOR40108516`, seit 1. 8. 2009), § 27a (`NOR12094767`, seit 1. 1. 1993), § 27b (`NOR12094768`, seit 1. 1. 1993), § 75 (`NOR12094817`,
seit 30. 12. 1992).

Zitate:
* **§ 18 Abs 4 Satz 1 HeimarbG:** „Das Feiertagsentgelt ist jeweils bei der ersten Entgeltzahlung nach dem 15. Juni und nach dem 15. Dezember
  abzurechnen und auszuzahlen.“
* **§ 18 Abs 4 Satz 2 HeimarbG:** „Hat der Heimarbeiter einen Anspruch auf Urlaubszuschuß und Weihnachtsremuneration, so kann das
  Feiertagsentgelt gemeinsam mit dem Urlaubszuschuß und der Weihnachtsremuneration abgerechnet und ausgezahlt werden.“
* **§ 18 Abs 4 Satz 3 HeimarbG:** „Endet das Heimarbeitsverhältnis früher, so ist das Feiertagsentgelt bei der letzten Entgeltabrechnung
  abzurechnen und auszuzahlen.“
* **§ 27a Abs 8 HeimarbG:** „Hält der Heimarbeiter die in Abs. 2 festgelegte Frist für die Auflösungserklärung grundlos nicht ein oder wird das
  Heimarbeitsverhältnis gemäß Abs. 1 Z 3 beendet, so verliert er seinen Anspruch auf die aliquoten Teile des Urlaubszuschusses und der
  Weihnachtsremuneration (§ 27 Abs. 2 letzter Satz).“
* **§ 27b Abs 1 HeimarbG:** „Dem Heimarbeiter gebührt bei Beendigung des Heimarbeitsverhältnisses eine Abfertigung. Auf diese sind die §§ 23 und
  23a des Angestelltengesetzes, BGBl. Nr. 292/1921, in der jeweils geltenden Fassung nach Maßgabe der folgenden Bestimmungen anzuwenden.“
* **§ 27b Abs 2 HeimarbG:** „Für die Bemessung der Anwartschaftszeiten sind die Zeiten zwischen erster Auftragsvergabe und Beendigung des
  Heimarbeitsverhältnisses heranzuziehen.“
* **§ 27b Abs 3 HeimarbG:** „Für die Berechnung der Höhe des Abfertigungsanspruches ist der monatliche Durchschnittsverdienst des vor der
  Beendigung des Heimarbeitsverhältnisses liegenden Arbeitsjahres, einschließlich Urlaubsentgelt, Feiertagsentgelt und Entgelt gemäß § 25,
  jedoch ausschließlich der Unkostenzuschläge, heranzuziehen. Zu dem monatlichen Durchschnittsverdienst ist ein Zuschlag von 14% für
  Urlaubszuschuß und Weihnachtsremuneration hinzuzurechnen.“
* **§ 27b Abs 4 HeimarbG:** „Wird das Heimarbeitsverhältnis durch den Auftraggeber gemäß § 27a Abs. 1 Z 1 aufgelöst und erhält der Heimarbeiter
  innerhalb von 30 Tagen einen weiteren Arbeitsauftrag, so sind die Anwartschaftszeiten aus den Heimarbeitsverhältnissen zusammenzurechnen.“
* **§ 27b Abs 5 HeimarbG:** „Zeiten eines Arbeitsverhältnisses des Heimarbeiters zum selben Auftraggeber sind für die Abfertigung nur zu
  berücksichtigen, wenn das Arbeitsverhältnis dem Heimarbeitsverhältnis unmittelbar vorangegangen ist. Nicht zu berücksichtigen sind Zeiten,
  für die der Heimarbeiter als Arbeitnehmer im Betrieb desselben Auftraggebers bereits eine Abfertigung erhalten hat.“
* **§ 75 Abs 2 HeimarbG:** „Für die Entstehung des Anspruches auf Abfertigung sind Zeiten vor dem 1. Jänner 1993 nur zu berücksichtigen, wenn sie
  ununterbrochen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

* §§ 27a und 27b gelten seit 1. 1. 1993 (§ 74 Abs 1 HeimarbG). § 27b Abfertigung tritt nach § 75 Abs 1 in Etappen in Kraft: je nach dem Ende des
  Heimarbeitsverhältnisses 10 bis 100 vH (`etappe`). Für ein Ende vor dem 1. 1. 1993 gibt das Modell `none`.
* § 18 Abs 4 gilt in der Fassung seit 1. 8. 2009; frühere Zahlungstermine rechnet das Modell nicht.
* Die §§ 23 und 23a AngG gelten „in der jeweils geltenden Fassung“; das Modell nimmt die Staffel und Ausschlussgründe aus `AngG.AbfertigungAlt`
  (geltende Fassung). Ob frühere Fassungen dieser Paragraphen für ein Ende vor deren Änderung anders lauteten, wurde nicht gelesen.

## Lesarten

1. **BMSVG:** § 1 Abs 1 BMSVG erfasst Arbeitsverhältnisse und nennt Heimarbeiter nicht; das Heimarbeitsverhältnis ist nach OGH RS0108698
   kein Arbeitsverhältnis. Das Modell wendet § 27b deshalb ohne Rücksicht auf den Beginn an, auch nach dem 31. Dezember 2002. Dazu wurde keine
   Entscheidung gefunden.
2. **Art der Beendigung:** Die Auflösungserklärung des Auftraggebers (§ 27a Abs 1 Z 1) steht der Kündigung durch den Arbeitgeber gleich, die des
   Heimarbeiters der Selbstkündigung (§ 23 Abs 7 AngG; mit wichtigem Grund dem Austritt), eine vom Heimarbeiter verschuldete Auflösung durch den Auftraggeber der verschuldeten
   Entlassung, das Ende mangels weiterer Aufträge (Z 2) der Kündigung durch den Arbeitgeber. Für die
   grundlose Weigerung (Z 3) nimmt § 27a Abs 8 nur die aliquoten Sonderzahlungen; ob sie auch die Abfertigung ausschließt, lässt das Modell
   offen (`nichtGeregelt`).
3. **Dienstjahre:** vollendete Monate zwischen erster Auftragsvergabe und Ende, durch zwölf geteilt.
4. **Zeiten vor 1993:** Sind sie unterbrochen, entscheidet das Modell nicht, was von ihnen zählt (`none`). § 75 Abs 2 spricht von der
   Entstehung des Anspruchs.
5. **Arbeitsjahr (§ 27b Abs 3):** Der Durchschnitt wird über die Monate des letzten Arbeitsjahres gebildet (höchstens zwölf; bei kürzerer Dauer
   über die tatsächlichen Monate) und auf ganze Cent abgerundet.

## Rechtsprechung

Abgefragt am 24. 12. 2026 (Justiz): Norm ‚HeimarbG §27a‘: 0 Treffer; ‚HeimarbG §27b‘: 1 Treffer; ‚HeimarbG §21a‘ und ‚§23‘: 0 Treffer; Volltext
‚Heimarbeiter Abfertigung‘: 13 Treffer (die zehn neuesten gelesen).

* OGH RS0115628 (`ECLI:AT:OGH0002:2001:008OBA00092.01I.0913.000`, 8 ObA 92/01i, 8 ObA 47/05b): »Grundsätzlich ist eine Novation anzunehmen, wenn ein typischer Heimarbeitervertrag in einen echten Arbeitsvertrag umgewandelt wird oder umgekehrt. Damit tritt eine Beendigung des früheren Arbeitsverhältnisses im Sinne des § 1377 ABGB ein und entsteht der Abfertigungsanspruch.« Der Rechtssatz sagt auch, dass nicht geltend gemachte Zeiten nach § 27b Abs 5 angerechnet werden (`endeDurchUmwandlung`, `arbeitsverhaeltnisZaehlt`).

## Befunde

* Die Abfertigung nach § 27b ist für ein Ende bis 30. Juni 1997 gekürzt: Wer 25 Jahre Heimarbeit geleistet hat, bekommt bei einem Ende am
  30. 6. 1997 80 vH, einen Tag später 100 vH (`etappen_grenzen`).
* Bei grundloser Weigerung (§ 27a Abs 1 Z 3) gehen die aliquoten Sonderzahlungen verloren; über die Abfertigung sagt das Gesetz an dieser Stelle
  nichts (`weigerung_ungeregelt`).

## Nicht modelliert

* § 23 Abs 2 AngG (Minderung oder Entfall bei wirtschaftlicher Lage des Auftraggebers), § 23a AngG (Ausnahmen bei Selbstkündigung, etwa nach
  Geburt oder Alterspension): das Ergebnis `vorbehalt23a` sagt nur, dass § 23a zu prüfen ist.
* § 23 Abs 3 AngG (nicht geprüft).
* § 23 Abs 4 AngG (Fälligkeit in Raten) und die Anrechnung einer Abfertigung aus einem Arbeitsverhältnis auf die Staffel.
* Wann der Urlaubszuschuss und die Weihnachtsremuneration bezahlt werden, mit denen das Feiertagsentgelt nach § 18 Abs 4 Satz 2
  gemeinsam ausgezahlt werden kann.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 27a, 27b, 75 HeimarbG, OGH RS0115628 | `etappen_grenzen`, `heimarbeit_abfertigung_beispiele`, `weigerung_ungeregelt`, `feiertagsentgelt_termine`

namespace AustrianLawLean.HeimarbG.Aufloesung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Auszahlung des Feiertagsentgelts (§ 18 Abs 4) -/

/-- § 18 Abs 4 Satz 1: Liegt zwischen der vorigen und dieser Entgeltzahlung ein 15. Juni oder 15. Dezember (dieses oder des vorigen Jahres), der
    vor dieser Zahlung liegt? Dann ist diese Zahlung die erste nach dem Stichtag. -/
def ersteZahlungNachStichtag (vorige diese : Datum) : Bool :=
  [⟨diese.jahr, 6, 15⟩, ⟨diese.jahr, 12, 15⟩, ⟨diese.jahr - 1, 12, 15⟩].any
    (fun s => Datum.le vorige s && Datum.lt s diese)

/-- Was für das Feiertagsentgelt bei dieser Zahlung gilt. -/
inductive Auszahlung where
  /-- Mit dieser Zahlung abzurechnen und auszuzahlen. -/
  | auszuzahlen
  /-- Nach den Sätzen 1 und 3 nicht mit dieser Zahlung. -/
  | nichtFaellig
  /-- Satz 2 erlaubt, das Feiertagsentgelt gemeinsam mit Urlaubszuschuss und Weihnachtsremuneration auszuzahlen: `regeltermin` sagt, ob diese
      Zahlung die erste nach dem Stichtag ist. Der Termin steht damit nicht allein durch Satz 1 fest. -/
  | gemeinsamZulaessig (regeltermin : Bool)
  deriving DecidableEq, Repr

/-- § 18 Abs 4: Was gilt für das Feiertagsentgelt bei dieser Zahlung? Bei der letzten Abrechnung, wenn das Verhältnis früher endet, ist es
    auszuzahlen (Satz 3). Hat der Heimarbeiter Anspruch auf Urlaubszuschuss und Weihnachtsremuneration (`anspruchBeide`), kann es gemeinsam
    mit diesen ausgezahlt werden (Satz 2, Befugnis). Sonst entscheidet Satz 1: die erste Zahlung nach dem 15. Juni oder 15. Dezember. -/
def feiertagsentgeltAuszuzahlen (vorige diese : Datum) (letzteAbrechnung anspruchBeide : Bool) : Auszahlung :=
  if letzteAbrechnung then .auszuzahlen
  else if anspruchBeide then .gemeinsamZulaessig (ersteZahlungNachStichtag vorige diese)
  else if ersteZahlungNachStichtag vorige diese then .auszuzahlen
  else .nichtFaellig

/-- § 18 Abs 4: Zahlung am 16. 6. nach einer am 15. 6. ist die erste nach dem 15. Juni; am 15. 6. selbst noch nicht; am 16. 6. nach einer
    Zahlung am 16. 5. ebenso; die Juli-Zahlung nach der vom 16. 6. nicht mehr; die erste Zahlung im Jänner nach einer vom 10. 12. ist nach dem
    15. 12.; die letzte Abrechnung immer. Mit Anspruch auf beide Sonderzahlungen ist der gemeinsame Termin erlaubt, außer bei der letzten
    Abrechnung. -/
theorem feiertagsentgelt_termine :
    feiertagsentgeltAuszuzahlen ⟨2027, 6, 15⟩ ⟨2027, 6, 16⟩ false false = .auszuzahlen ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 5, 15⟩ ⟨2027, 6, 15⟩ false false = .nichtFaellig ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 6, 16⟩ ⟨2027, 7, 16⟩ false false = .nichtFaellig ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 12, 10⟩ ⟨2028, 1, 10⟩ false false = .auszuzahlen ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 6, 16⟩ ⟨2027, 7, 16⟩ true false = .auszuzahlen ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 6, 15⟩ ⟨2027, 6, 16⟩ false true = .gemeinsamZulaessig true ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 6, 16⟩ ⟨2027, 7, 16⟩ false true = .gemeinsamZulaessig false ∧
    feiertagsentgeltAuszuzahlen ⟨2027, 6, 16⟩ ⟨2027, 7, 16⟩ true true = .auszuzahlen := by decide +kernel

/-- § 18 Abs 4 Satz 1, die Grenze am 15. Dezember, im laufenden Jahr und im Vorjahr: der 16. ist ‚nach‘ dem Stichtag, der 15. nicht. -/
example : ersteZahlungNachStichtag ⟨2027, 12, 1⟩ ⟨2027, 12, 16⟩ = true ∧ ersteZahlungNachStichtag ⟨2027, 12, 15⟩ ⟨2027, 12, 16⟩ = true ∧
    ersteZahlungNachStichtag ⟨2027, 12, 14⟩ ⟨2027, 12, 15⟩ = false ∧ ersteZahlungNachStichtag ⟨2027, 12, 16⟩ ⟨2027, 12, 20⟩ = false ∧
    ersteZahlungNachStichtag ⟨2027, 12, 15⟩ ⟨2028, 1, 10⟩ = true ∧ ersteZahlungNachStichtag ⟨2027, 12, 16⟩ ⟨2028, 1, 10⟩ = false := by
  decide +kernel

/-! ## Ende des Verhältnisses (§ 27a Abs 8 und § 27b) -/

/-- Art der Beendigung eines Heimarbeitsverhältnisses (§ 27a Abs 1, Tod und Umwandlung). -/
inductive Ende where
  /-- Auflösungserklärung des Auftraggebers (Abs 1 Z 1); `verschuldet`: Den Heimarbeiter trifft ein Verschulden an einer vorzeitigen
      Auflösung (§ 23 Abs 7 AngG). -/
  | erklaerungAuftraggeber (verschuldet : Wertung)
  /-- Auflösungserklärung des Heimarbeiters (Abs 1 Z 1); `wichtigerGrund`: vorzeitige Auflösung aus wichtigem Grund (§ 23 Abs 7 AngG). -/
  | erklaerungHeimarbeiter (wichtigerGrund : Wertung)
  /-- 30 Tage ohne weiteren Auftrag (Abs 1 Z 2). -/
  | keinWeitererAuftrag
  /-- Grundlose Weigerung, einen weiteren Auftrag anzunehmen (Abs 1 Z 3). -/
  | grundloseWeigerung
  /-- Tod des Heimarbeiters. -/
  | tod
  /-- Umwandlung in ein Arbeitsverhältnis (RS0115628). -/
  | umwandlung
  deriving DecidableEq, Repr

/-- § 27a Abs 8 HeimarbG: Verliert der Heimarbeiter die aliquoten Teile von Urlaubszuschuss und Weihnachtsremuneration? Bei grundloser
    Nichteinhaltung der Wochenfrist seiner eigenen Auflösungserklärung (`fristGrundlosVerletzt`; mit wichtigem Grund ist sie nicht grundlos) und bei Beendigung nach Abs 1 Z 3. -/
def verliertSonderzahlungen (e : Ende) (fristGrundlosVerletzt : Wertung) : Wertung :=
  match e with
  | .erklaerungHeimarbeiter wichtigerGrund => und (nicht wichtigerGrund) fristGrundlosVerletzt
  | .grundloseWeigerung => .ja
  | _ => .nein

/-- § 27a Abs 8: beide Gründe und die Ausnahmen. Nur die eigene Erklärung hängt an der Frist: Eine Fristverletzung des Auftraggebers nimmt dem
    Heimarbeiter nichts. -/
theorem sonderzahlungen_verlust :
    verliertSonderzahlungen .grundloseWeigerung .nein = .ja ∧ verliertSonderzahlungen (.erklaerungHeimarbeiter .nein) .ja = .ja ∧
    verliertSonderzahlungen (.erklaerungHeimarbeiter .nein) .nein = .nein ∧
    verliertSonderzahlungen (.erklaerungHeimarbeiter .nein) .offen = .offen ∧
    verliertSonderzahlungen (.erklaerungHeimarbeiter .ja) .ja = .nein ∧
    verliertSonderzahlungen (.erklaerungAuftraggeber .nein) .ja = .nein ∧ verliertSonderzahlungen .keinWeitererAuftrag .ja = .nein := by decide

/-! ## Abfertigung: Zeiten (§ 27b Abs 2, 4 und 5, § 75 Abs 2) -/

/-- § 27b Abs 2 und § 75 Abs 2 HeimarbG: Monate der Anwartschaftszeit: Zeiten ab 1993 (zwischen erster Auftragsvergabe und Ende) und davor,
    wenn die Zeiten vor 1993 ununterbrochen sind. `none`: Zeiten vor 1993 vorhanden und unterbrochen (Lesart 4). -/
def anwartschaftsMonate (ab1993 vor1993 : Nat) (vor1993Ununterbrochen : Bool) : Option Nat :=
  if vor1993 = 0 then some ab1993 else if vor1993Ununterbrochen then some (ab1993 + vor1993) else none

/-- § 75 Abs 2: die drei Fälle. -/
theorem anwartschaft_vor_1993 :
    anwartschaftsMonate 60 0 false = some 60 ∧ anwartschaftsMonate 60 24 true = some 84 ∧
    anwartschaftsMonate 60 24 false = none := by decide

/-- § 27b Abs 4 HeimarbG: Werden die Anwartschaftszeiten zweier Heimarbeitsverhältnisse zusammengerechnet? Nur für die Auflösung durch
    Erklärung des Auftraggebers: ja bei einem weiteren Auftrag innerhalb von 30 Tagen. Für spätere Aufträge und andere Enden ordnet Abs 4 nichts
    an (`none`). -/
def zusammenNachAbs4 (e : Ende) (tageBisNeuerAuftrag : Nat) : Option Bool :=
  match e with
  | .erklaerungAuftraggeber _ => if Pflichten.anwartschaftZusammen tageBisNeuerAuftrag then some true else none
  | _ => none

/-- § 27b Abs 4: 30 Tage genügen, für 31 und für die Selbstauflösung ist nichts angeordnet. -/
theorem heimarbeit_abs4_grenzen :
    zusammenNachAbs4 (.erklaerungAuftraggeber .nein) 30 = some true ∧ zusammenNachAbs4 (.erklaerungAuftraggeber .nein) 31 = none ∧
    zusammenNachAbs4 (.erklaerungHeimarbeiter .nein) 10 = none := by decide

/-- § 27b Abs 5 HeimarbG: Zählen Zeiten eines Arbeitsverhältnisses beim selben Auftraggeber für die Abfertigung? Nur wenn es dem
    Heimarbeitsverhältnis unmittelbar vorangegangen ist und dafür noch keine Abfertigung bezogen wurde. -/
def arbeitsverhaeltnisZaehlt (unmittelbarVorangegangen abfertigungErhalten : Bool) : Bool :=
  unmittelbarVorangegangen && !abfertigungErhalten

/-- § 27b Abs 5: alle vier Lagen. -/
theorem abs5_lagen :
    arbeitsverhaeltnisZaehlt true false = true ∧ arbeitsverhaeltnisZaehlt true true = false ∧
    arbeitsverhaeltnisZaehlt false false = false ∧ arbeitsverhaeltnisZaehlt false true = false := by decide

/-- Rechtsprechungssatz (OGH RS0115628, `ECLI:AT:OGH0002:2001:008OBA00092.01I.0913.000`): Die Umwandlung eines typischen Heimarbeitsvertrags in
    einen echten Arbeitsvertrag beendet das Heimarbeitsverhältnis. Bei einem nicht typischen Fall sagt der Rechtssatz („Grundsätzlich“) nichts
    (`none`). -/
def endeDurchUmwandlung (typisch : Bool) : Option Ende := if typisch then some .umwandlung else none

/-- RS0115628: Die typische Umwandlung ist ein Ende; die Abfertigung dafür zeigt `heimarbeit_abfertigung_beispiele`. -/
theorem umwandlung_beendet : endeDurchUmwandlung true = some .umwandlung ∧ endeDurchUmwandlung false = none := by decide

/-! ## Abfertigung: Etappen, Grundlage und Höhe -/

/-- § 75 Abs 1 HeimarbG: Hundertsatz der Abfertigung nach dem Ende des Heimarbeitsverhältnisses. `none` vor dem 1. 1. 1993: § 27b gilt erst ab
    dann. -/
def etappe (ende : Datum) : Option Nat :=
  if Datum.lt ende ⟨1993, 1, 1⟩ then none
  else if Datum.le ende ⟨1993, 6, 30⟩ then some 10
  else if Datum.le ende ⟨1994, 6, 30⟩ then some 20
  else if Datum.le ende ⟨1995, 6, 30⟩ then some 40
  else if Datum.le ende ⟨1996, 6, 30⟩ then some 60
  else if Datum.le ende ⟨1997, 6, 30⟩ then some 80
  else some 100

/-- § 75 Abs 1: alle Grenzen auf beiden Seiten. -/
theorem etappen_grenzen :
    etappe ⟨1992, 12, 31⟩ = none ∧ etappe ⟨1993, 1, 1⟩ = some 10 ∧ etappe ⟨1993, 6, 30⟩ = some 10 ∧ etappe ⟨1993, 7, 1⟩ = some 20 ∧
    etappe ⟨1994, 6, 30⟩ = some 20 ∧ etappe ⟨1994, 7, 1⟩ = some 40 ∧ etappe ⟨1995, 6, 30⟩ = some 40 ∧ etappe ⟨1995, 7, 1⟩ = some 60 ∧
    etappe ⟨1996, 6, 30⟩ = some 60 ∧ etappe ⟨1996, 7, 1⟩ = some 80 ∧ etappe ⟨1997, 6, 30⟩ = some 80 ∧ etappe ⟨1997, 7, 1⟩ = some 100 := by
  decide

/-- § 27b Abs 3 HeimarbG: monatliche Berechnungsgrundlage in Cent: der Durchschnitt der Entgelte des letzten Arbeitsjahres ohne
    Unkostenzuschläge (`Entgelt.umfassendeGrundlage`), samt 14 vH Zuschlag, abgerundet. `none`, wenn die Zahl der Monate nicht zwischen 1 und 12
    liegt. -/
def monatsgrundlageCent (e : Entgelt.Entgelte) (monate : Nat) : Option Nat :=
  if 1 ≤ monate ∧ monate ≤ 12 then some (Entgelt.umfassendeGrundlage e * 114 / (100 * monate)) else none

/-- § 27b Abs 3: 12 000 € im Arbeitsjahr geben 1 140 € Monatsgrundlage; Unkostenzuschläge zählen nicht. -/
theorem monatsgrundlage_beispiel :
    monatsgrundlageCent ⟨1200000, 0, 0, 0, 500000⟩ 12 = some 114000 ∧ monatsgrundlageCent ⟨1200000, 0, 0, 0, 0⟩ 0 = none ∧
    monatsgrundlageCent ⟨1200000, 0, 0, 0, 0⟩ 13 = none := by decide

/-- § 27b Abs 3: Unkostenzuschläge ändern die Grundlage nie. -/
theorem unkosten_ohne_wirkung (e : Entgelt.Entgelte) (u m : Nat) :
    monatsgrundlageCent { e with unkosten := u } m = monatsgrundlageCent e m := by
  simp [monatsgrundlageCent, Entgelt.umfassendeGrundlage]

/-- Beispiel zu `unkosten_ohne_wirkung`. -/
example : monatsgrundlageCent ⟨600000, 0, 0, 0, 99⟩ 6 = monatsgrundlageCent ⟨600000, 0, 0, 0, 0⟩ 6 :=
  unkosten_ohne_wirkung ⟨600000, 0, 0, 0, 0⟩ 99 6

/-- Ergebnis der Abfertigungsrechnung. -/
inductive Ergebnis where
  /-- Die Abfertigung in Cent (0, wenn weniger als drei Jahre oder beim Tod niemand erbberechtigt ist). -/
  | betrag (cent : Nat)
  /-- Nach § 23 Abs 7 AngG ausgeschlossen, vorbehaltlich § 23a. -/
  | vorbehalt23a
  /-- § 27b sagt zu diesem Fall nichts, oder eine nötige Wertung ist offen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 27b Abs 1 HeimarbG mit § 23 Abs 7 AngG (Lesart 2): die Beendigungsart des AngG zum Heimarbeits-Ende; `none` für Z 3 und bei offenem
    Verschulden oder wichtigem Grund. -/
def angBeendigung : Ende → Option BMSVG.Abfertigung.Beendigung
  | .erklaerungAuftraggeber .nein => some .kuendigungDurchArbeitgeber
  | .erklaerungAuftraggeber .ja => some .entlassungVerschuldet
  | .erklaerungAuftraggeber .offen => none
  | .erklaerungHeimarbeiter .ja => some .austrittBerechtigt
  | .erklaerungHeimarbeiter .nein => some .kuendigungDurchArbeitnehmer
  | .erklaerungHeimarbeiter .offen => none
  | .keinWeitererAuftrag => some .kuendigungDurchArbeitgeber
  | .grundloseWeigerung => none
  | .tod => some .tod
  | .umwandlung => some .einvernehmlich

/-- § 27b HeimarbG mit § 23 Abs 1, 6 und 7 AngG und § 75 Abs 1: Abfertigung aus Anwartschaftsmonaten und Monatsgrundlage, mit dem Hundertsatz der
    Etappe. Unter drei Jahren besteht nach § 23 Abs 1 AngG keine Abfertigung (auch § 23a setzt mehr voraus), gleich wie das Verhältnis endet.
    Beim Tod die Hälfte an die gesetzlichen Erben, zu deren Erhaltung der Heimarbeiter verpflichtet war (`erbenUnterhaltsberechtigt`).
    Abgerundet auf ganze Cent. `none` vor 1993. -/
def abfertigung (e : Ende) (ende : Datum) (anwartschaftsMonate grundlageCent : Nat) (erbenUnterhaltsberechtigt : Bool) : Option Ergebnis :=
  (etappe ende).map fun satz =>
    if anwartschaftsMonate < 36 then .betrag 0 else
    match angBeendigung e with
    | none => .nichtGeregelt
    | some b =>
      let voll := AngG.AbfertigungAlt.abfertigungCent (anwartschaftsMonate / 12) grundlageCent * satz / 100
      match AngG.AbfertigungAlt.anspruch b with
      | .gebuehrt => .betrag voll
      | .halbeAnGesetzlicheErben => .betrag (if erbenUnterhaltsberechtigt then voll / 2 else 0)
      | .ausgeschlossenVorbehalt23a => .vorbehalt23a

/-- § 27b: zehn Jahre, 1 140 € Grundlage, Ende 2027: vierfach (4 560 €) bei Auflösung durch den Auftraggeber ohne Verschulden, berechtigter
    Auflösung durch den Heimarbeiter, mangels Aufträgen oder Umwandlung, halb beim Tod; bei verschuldeter Auflösung oder eigener ohne wichtigen
    Grund Vorbehalt § 23a; offenes Verschulden offen; 35 Monate nichts, 36 zweifach. -/
theorem heimarbeit_abfertigung_beispiele :
    abfertigung (.erklaerungAuftraggeber .nein) ⟨2027, 6, 30⟩ 120 114000 false = some (.betrag 456000) ∧
    abfertigung (.erklaerungAuftraggeber .ja) ⟨2027, 6, 30⟩ 120 114000 false = some .vorbehalt23a ∧
    abfertigung (.erklaerungAuftraggeber .offen) ⟨2027, 6, 30⟩ 120 114000 false = some .nichtGeregelt ∧
    abfertigung (.erklaerungHeimarbeiter .ja) ⟨2027, 6, 30⟩ 120 114000 false = some (.betrag 456000) ∧
    abfertigung (.erklaerungHeimarbeiter .nein) ⟨2027, 6, 30⟩ 120 114000 false = some .vorbehalt23a ∧
    abfertigung .keinWeitererAuftrag ⟨2027, 6, 30⟩ 120 114000 false = some (.betrag 456000) ∧
    abfertigung .umwandlung ⟨2027, 6, 30⟩ 120 114000 false = some (.betrag 456000) ∧
    abfertigung .tod ⟨2027, 6, 30⟩ 120 114000 true = some (.betrag 228000) ∧
    abfertigung .tod ⟨2027, 6, 30⟩ 120 114000 false = some (.betrag 0) ∧
    abfertigung (.erklaerungHeimarbeiter .nein) ⟨2027, 6, 30⟩ 35 114000 false = some (.betrag 0) ∧
    abfertigung .grundloseWeigerung ⟨2027, 6, 30⟩ 35 114000 false = some (.betrag 0) ∧
    abfertigung (.erklaerungAuftraggeber .nein) ⟨2027, 6, 30⟩ 36 114000 false = some (.betrag 228000) := by decide

/-- § 27a Abs 8 und § 27b: Die grundlose Weigerung entscheidet das Modell für die Abfertigung nicht, verliert aber die Sonderzahlungen. -/
theorem weigerung_ungeregelt :
    abfertigung .grundloseWeigerung ⟨2027, 6, 30⟩ 120 114000 false = some .nichtGeregelt ∧
    verliertSonderzahlungen .grundloseWeigerung .offen = .ja := by decide

/-- § 75 Abs 1: 25 Dienstjahre (zwölffach), 1 000 € Grundlage: am 30. 6. 1997 80 vH, ab 1. 7. 1997 die volle Abfertigung. -/
theorem etappe_wirkt_auf_betrag :
    abfertigung (.erklaerungAuftraggeber .nein) ⟨1997, 6, 30⟩ 300 100000 false = some (.betrag 960000) ∧
    abfertigung (.erklaerungAuftraggeber .nein) ⟨1997, 7, 1⟩ 300 100000 false = some (.betrag 1200000) ∧
    abfertigung (.erklaerungAuftraggeber .nein) ⟨1992, 12, 31⟩ 300 100000 false = none := by decide

end AustrianLawLean.HeimarbG.Aufloesung

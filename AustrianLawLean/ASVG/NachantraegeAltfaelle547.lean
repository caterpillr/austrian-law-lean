import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anträge ohne Endfrist in den Schlussbestimmungen (§§ 547, 564, 575 Abs 11, 592 ASVG und verwandte)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 547 (`NOR12115963`),
§ 564 (`NOR12115980`), § 575 (`NOR40146961`), § 589 (`NOR40016628`), § 592 (`NOR40097541`), § 551 (`NOR40027974`),
§ 572 (`NOR40122508`), § 588 (`NOR40043275`).

Mehrere Novellen ab 1991 haben neue Ansprüche geschaffen und eine Antragsfrist gesetzt, nach deren Ablauf der Anspruch nicht
verfällt, sondern nur später beginnt. Für lebende Versicherte oder Hinterbliebene kann das bis heute zählen.

Zitate:
* **§ 547 Abs 6 ASVG:** „Wird der Antrag später gestellt, so gebühren die Leistungen ab dem auf die Antragstellung folgenden Monatsersten.“
* **§ 547 Abs 12 ASVG:** „Wird der Antrag später gestellt, so gebühren die Leistungen ab dem Tag der Antragstellung.“
* **§ 575 Abs 11 ASVG:** „wird der Antrag nach dem 31. Juli 1999 gestellt, so gebühren die Leistungen frühestens ab dem Tag der Antragstellung.“
* **§ 592 Abs 3 ASVG:** „gebührt diese Leistung ab dem Monat des In-Kraft-Tretens dieses Bundesgesetzes, wenn der Antrag innerhalb eines Jahres nach In-Kraft-Treten dieses Bundesgesetzes gestellt wird“
* **§ 588 Abs 5 ASVG:** „Die Rechtskraft der ergangenen Entscheidung steht dem nicht entgegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz), Norm § 547, § 564, § 592: keine Rechtssätze; § 551 9 Rechtssätze, gelesen; RS0085248 betrifft § 551 Abs 4:
* OGH RS0085248 (`ECLI:AT:OGH0002:1995:RS0085248`): »Die durch die 51. ASVGNov geänderte Fassung des § 258 Abs 4 ASVG gilt nach der Übergangsbestimmung des § 551 Abs 4 ASVG auch für Versicherungsfälle mit einem Stichtag vor dem 1.7.1993. Daher würde die bescheidmäßige Ablehnung eines Antrages auf Grund der früheren Fassung des § 258 Abs 4 ASVG einer neuerlichen Entscheidung nicht entgegenstehen.«
VwGH und VfGH nicht abgefragt.

## Befunde

* **Eine 1998 neu anerkannte Berufskrankheit kann noch heute geltend gemacht werden (`asvg_575_11_spaet`):** Nach dem 31. Juli 1999
  gestellte Anträge verlieren den Anspruch nicht; die Leistung beginnt frühestens mit dem Antragstag (§ 575 Abs 11).

## Annahmen

(1) Die Voraussetzungen am Stichtag (völlige Erwerbsunfähigkeit, Krankheit, Tod durch den Unfall) und dass der Anspruch erst durch die
genannte Novelle entsteht, sind eine Wertung. (2) ‚frühestens ab‘ nennt nur die untere Grenze; wann die Leistung sonst beginnt,
richtet sich nach den allgemeinen Vorschriften. (3) Fällt das Ende einer Antragsfrist auf ein Wochenende (31. Mai 1992, 31. Juli
1999, 31. Dezember 2000, 1. März 2003), ist offen, ob ein Antrag am folgenden Werktag rechtzeitig war.

## Nicht modelliert

* @nicht-modelliert 10008147/p547/abs1: Inkrafttreten der 50. Novelle (1985 bis 1992).
* @nicht-modelliert 10008147/p547/abs2: Weiterversicherung bis 30. Juni 1992: Frist abgelaufen.
* @nicht-modelliert 10008147/p547/abs3: Unfallversicherungsbeitrag 1993 bis 1995: befristet, verjährt.
* @nicht-modelliert 10008147/p547/abs5: §§ 162 Abs 5 und 199 Abs 3 nur für Versicherungsfälle ab 1992; heutige Fälle erfüllen das immer.
* @nicht-modelliert 10008147/p547/abs8: Beitragsentrichtung bis 31. Dezember 1992: abgelaufen.
* @nicht-modelliert 10008147/p547/abs10: § 228 Abs 2 letzter Satz bei Stichtagen nach dem 2. September 1990; jeder heutige Stichtag erfüllt das.
* @nicht-modelliert 10008147/p547/abs11: §§ 253a und 276a (vorzeitige Alterspension bei Arbeitslosigkeit) bei Stichtagen ab 1992; diese Pensionsarten sind abgeschafft.
* @nicht-modelliert 10008147/p564/abs1: Inkrafttreten des Sozialrechts-Änderungsgesetzes 1996.
* @nicht-modelliert 10008147/p564/abs2: Inkrafttreten.
* @nicht-modelliert 10008147/p564/abs3: § 4 Abs 5 (freier Dienstvertrag, Fassung 1996) nur für Vereinbarungen nach dem 30. Juni 1996; § 4 Abs 5 gibt es in dieser Form nicht mehr.
* @nicht-modelliert 10008147/p564/abs4: Regelmäßigkeit nach dem damaligen § 4 Abs 5 mit Rücksicht auf ältere Vereinbarungen; Norm nicht mehr in Kraft.
* @nicht-modelliert 10008147/p564/abs5: Ausnahme der Versicherten nach § 4 Abs 4 (1996) von GSVG und BSVG: § 4 Abs 2 Z 3 GSVG steht in der geltenden Fassung nicht mehr; die BSVG-Vorschriften wurden nicht geprüft.
* @nicht-modelliert 10008147/p564/abs6: Meldefristen ab November 1996: verstrichen.
* @nicht-modelliert 10008147/p564/abs7: Meldefristen Juli bis September 1996: verstrichen.
* @nicht-modelliert 10008147/p564/abs7a: Kunstschaffende erst ab 1998 nach § 4 Abs 4 und 5 versichert: erledigt durch spätere Regelungen.
* @nicht-modelliert 10008147/p564/abs7b: Krankenscheingebühr erstmals für das erste Quartal 1997: abgeschafft.
* @nicht-modelliert 10008147/p564/abs12: Pensionsberechnung für am 1. August 1996 pensionierte oder ausscheidende geistliche Amtsträger der Evangelischen Kirchen aus versorgungsrechtlichen Leistungen: einmalige Überleitung, die Pensionen sind zuerkannt.
* @nicht-modelliert 10008147/p564/abs14: Neubemessung bereits laufender Pensionen dieser Gruppe 1996: erledigt.
* @nicht-modelliert 10008147/p564/abs15: Dieselbe Gruppe ohne kirchliche Leistung 1996: erledigt.
* @nicht-modelliert 10008147/p564/abs16: Pauschalzahlung von 75 Millionen Schilling in Raten 1996 bis 1998: geleistet.
* @nicht-modelliert 10008147/p564/abs17: Auskunftspflicht der Evangelischen Kirchen zur Überleitung: erledigt.
* @nicht-modelliert 10008147/p564/abs18: § 314a in der Fassung vom Juli 1996 gilt für §§ 230 und 243 weiter; § 314a und die betroffenen Überweisungen sind historisch.
* @nicht-modelliert 10008147/p589/abs1: Inkrafttreten.
* @nicht-modelliert 10008147/p589/abs2: Inkrafttreten der §§ 460b bis 460e (Pensionsrecht der Bediensteten der Träger) unter Bedingung; Trägerorganisation.
* @nicht-modelliert 10008147/p589/abs3: Rückwirkendes Inkrafttreten.
* @nicht-modelliert 10008147/p589/abs5: Selbstversicherte nach § 16a mit Antrag bis Ende 2001 und 60 Monaten in den letzten 120; Frist abgelaufen, kein späterer Antrag vorgesehen.
* @nicht-modelliert 10008147/p589/abs6: §§ 460b und 460c auch für vor März 2001 eingetretene Bedienstete der Versicherungsträger; Dienstrecht der Träger.
* @nicht-modelliert 10008147/p592/abs1: Inkrafttreten des § 502 Abs 6 idF BGBl. I Nr. 12/2001 am 1. März 2002.

Mutationsprüfung: alle Überlebenden sind durch Beispiele an den Grenzen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 547, 564, 575 Abs 11, 588 Abs 5, 592 ASVG (Anträge ohne Endfrist in Altfällen) | `asvg_575_11_spaet`, `asvg_nachanerkennung_beispiele`, `asvg_nachantrag_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.NachantraegeAltfaelle547

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Nachträglich anerkannte Unfälle und Berufskrankheiten -/

/-- Welche Novelle und welcher Anspruch. -/
inductive Anlass where
  /-- § 547 Abs 6: Arbeitsunfall nach § 175 Abs 2 Z 2 oder 10 (BGBl. Nr. 676/1991), völlig erwerbsunfähig am 1. 12. 1991. -/
  | unfall1991
  /-- § 547 Abs 7: Tod durch einen solchen Unfall. -/
  | unfallTod1991
  /-- § 547 Abs 12: Berufskrankheit durch BGBl. Nr. 676/1991. -/
  | berufskrankheit1991
  /-- § 547 Abs 13: Tod durch eine solche Berufskrankheit. -/
  | berufskrankheitTod1991
  /-- § 564 Abs 8: Arbeitsunfall nach § 176 Abs 1 Z 7 lit b (BGBl. Nr. 411/1996), völlig erwerbsunfähig am 1. 8. 1996. -/
  | unfall1996
  /-- § 564 Abs 9: Tod durch einen solchen Unfall. -/
  | unfallTod1996
  /-- § 564 Abs 10: Berufskrankheit durch BGBl. Nr. 411/1996. -/
  | berufskrankheit1996
  /-- § 564 Abs 11: Tod durch eine solche Berufskrankheit. -/
  | berufskrankheitTod1996
  /-- § 575 Abs 11: Berufskrankheit durch BGBl. I Nr. 138/1998 (auch Hinterbliebene). -/
  | berufskrankheit1998
  deriving DecidableEq, Repr

/-- Was die Sonderregel zum Beginn sagt. -/
inductive Beginn where
  /-- Die Sonderregel erfasst den Fall nicht. -/
  | nichtErfasst
  /-- Frühestens ab diesem Tag. -/
  | fruehestens (tag : Datum)
  /-- Gebührt ab diesem Tag. -/
  | ab (tag : Datum)
  /-- Unklar, ob rechtzeitig. -/
  | offen
  deriving DecidableEq, Repr

/-- Letzter Tag der Antragsfrist. -/
def fristEnde : Anlass → Datum
  | .unfall1991 | .unfallTod1991 => ⟨1992, 12, 31⟩
  | .berufskrankheit1991 | .berufskrankheitTod1991 => ⟨1992, 5, 31⟩
  | .unfall1996 | .unfallTod1996 | .berufskrankheit1996 | .berufskrankheitTod1996 => ⟨1997, 7, 31⟩
  | .berufskrankheit1998 => ⟨1999, 7, 31⟩

/-- Nächster Werktag, wenn das Fristende auf ein Wochenende fällt (31. 5. 1992 Sonntag, 31. 7. 1999 Samstag). -/
def fristOffenBis : Anlass → Datum
  | .berufskrankheit1991 | .berufskrankheitTod1991 => ⟨1992, 6, 1⟩
  | .berufskrankheit1998 => ⟨1999, 8, 2⟩
  | a => fristEnde a

/-- Frühester Beginn bei rechtzeitigem Antrag. -/
def fruehesterTag : Anlass → Datum
  | .unfall1991 | .unfallTod1991 => ⟨1992, 1, 1⟩
  | .berufskrankheit1991 | .berufskrankheitTod1991 => ⟨1991, 12, 1⟩
  | .unfall1996 | .unfallTod1996 | .berufskrankheit1996 | .berufskrankheitTod1996 => ⟨1996, 8, 1⟩
  | .berufskrankheit1998 => ⟨1998, 8, 1⟩

/-- Der Monatserste nach dem Antragstag (auch bei Antrag am Ersten der folgende). -/
def folgenderMonatserster (d : Datum) : Datum := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1

/-- Beginn bei verspätetem Antrag: bei Unfällen der folgende Monatserste, bei Berufskrankheiten der Antragstag. -/
def spaeterBeginn (a : Anlass) (antrag : Datum) : Beginn :=
  match a with
  | .unfall1991 | .unfallTod1991 | .unfall1996 | .unfallTod1996 => .ab (folgenderMonatserster antrag)
  | .berufskrankheit1991 | .berufskrankheitTod1991 | .berufskrankheit1996 | .berufskrankheitTod1996 => .ab antrag
  | .berufskrankheit1998 => .fruehestens antrag

/-- Beginn der Leistung nach einer dieser Sonderregeln. `voraussetzung`: die Lage am Stichtag der Novelle liegt vor; ein Fall nach
    dem 31. Dezember 1955 ist verlangt.
    @key 10008147/p547/abs6
    @key 10008147/p547/abs7
    @key 10008147/p547/abs12
    @key 10008147/p547/abs13
    @key 10008147/p564/abs8
    @key 10008147/p564/abs9
    @key 10008147/p564/abs10
    @key 10008147/p564/abs11
    @key 10008147/p575/abs11 -/
def beginn (a : Anlass) (voraussetzung : Wertung) (versicherungsfall antrag : Datum) : Beginn :=
  if Datum.le versicherungsfall ⟨1955, 12, 31⟩ then .nichtErfasst
  else match voraussetzung with
    | .nein => .nichtErfasst
    | .offen => .offen
    | .ja =>
      if Datum.le antrag (fristEnde a) then .fruehestens (fruehesterTag a)
      else if Datum.le antrag (fristOffenBis a) then .offen
      else spaeterBeginn a antrag

/-- Ein heute gestellter Antrag wegen einer 1998 neu anerkannten Berufskrankheit geht nicht verloren; die Leistung beginnt frühestens
    mit dem Antragstag. -/
theorem asvg_575_11_spaet :
    beginn .berufskrankheit1998 .ja ⟨1990, 5, 2⟩ ⟨2026, 12, 30⟩ = .fruehestens ⟨2026, 12, 30⟩ := by decide +kernel

/-- Fristgrenzen 1992 (Sonntag 31. 5.), 1997 und 1999 (Samstag 31. 7.), Versicherungsfall 1955/1956, offene Voraussetzung und
    die beiden Arten des späten Beginns. -/
theorem asvg_nachanerkennung_beispiele :
    beginn .berufskrankheit1991 .ja ⟨1980, 1, 1⟩ ⟨1992, 5, 31⟩ = .fruehestens ⟨1991, 12, 1⟩ ∧
    beginn .berufskrankheit1991 .ja ⟨1980, 1, 1⟩ ⟨1992, 6, 1⟩ = .offen ∧
    beginn .berufskrankheit1991 .ja ⟨1980, 1, 1⟩ ⟨1992, 6, 2⟩ = .ab ⟨1992, 6, 2⟩ ∧
    beginn .berufskrankheitTod1991 .ja ⟨1980, 1, 1⟩ ⟨1992, 6, 2⟩ = .ab ⟨1992, 6, 2⟩ ∧
    beginn .unfall1991 .ja ⟨1980, 1, 1⟩ ⟨1992, 12, 31⟩ = .fruehestens ⟨1992, 1, 1⟩ ∧
    beginn .unfall1991 .ja ⟨1980, 1, 1⟩ ⟨1993, 1, 1⟩ = .ab ⟨1993, 2, 1⟩ ∧
    beginn .unfallTod1991 .ja ⟨1980, 1, 1⟩ ⟨2026, 12, 15⟩ = .ab ⟨2027, 1, 1⟩ ∧
    beginn .unfall1996 .ja ⟨1980, 1, 1⟩ ⟨1997, 8, 1⟩ = .ab ⟨1997, 9, 1⟩ ∧
    beginn .unfallTod1996 .ja ⟨1980, 1, 1⟩ ⟨1997, 7, 31⟩ = .fruehestens ⟨1996, 8, 1⟩ ∧
    beginn .berufskrankheit1996 .ja ⟨1980, 1, 1⟩ ⟨2026, 3, 3⟩ = .ab ⟨2026, 3, 3⟩ ∧
    beginn .berufskrankheitTod1996 .ja ⟨1980, 1, 1⟩ ⟨1997, 7, 31⟩ = .fruehestens ⟨1996, 8, 1⟩ ∧
    beginn .berufskrankheit1998 .ja ⟨1980, 1, 1⟩ ⟨1999, 8, 1⟩ = .offen ∧
    beginn .berufskrankheit1998 .ja ⟨1980, 1, 1⟩ ⟨1999, 8, 2⟩ = .offen ∧
    beginn .berufskrankheit1998 .ja ⟨1980, 1, 1⟩ ⟨1999, 8, 3⟩ = .fruehestens ⟨1999, 8, 3⟩ ∧
    beginn .berufskrankheit1998 .ja ⟨1980, 1, 1⟩ ⟨1999, 7, 31⟩ = .fruehestens ⟨1998, 8, 1⟩ ∧
    beginn .berufskrankheit1998 .ja ⟨1955, 12, 31⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .berufskrankheit1998 .ja ⟨1956, 1, 1⟩ ⟨2026, 1, 1⟩ = .fruehestens ⟨2026, 1, 1⟩ ∧
    beginn .unfall1991 .nein ⟨1980, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .unfall1991 .offen ⟨1980, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-! ## Andere Anträge ohne Endfrist -/

/-- Welche Regel. -/
inductive Nachantrag where
  /-- § 551 Abs 4: neu erworbener Anspruch nach §§ 215 Abs 3 lit d oder 258 Abs 4 lit d (51. Novelle). -/
  | witwen551
  /-- § 551 Abs 17 und 18: § 502 Abs 6 idF 1993 (begünstigte Personen). -/
  | beguenstigte551
  /-- § 592 Abs 3: § 502 Abs 6 idF BGBl. I Nr. 12/2001. -/
  | beguenstigte592
  /-- § 588 Abs 13: § 502 Abs 1a idF BGBl. I Nr. 92/2000 bei schon bestehenden Pensionen. -/
  | beguenstigte588
  deriving DecidableEq, Repr

/-- Beginn: rechtzeitig ab dem genannten Tag, sonst ab dem Monatsersten nach dem Antrag. `voraussetzung`: die Person erhält den
    Anspruch erst auf Grund der genannten Neuregelung (bei § 588 Abs 13: die Pension ist zuerkannt und besteht); ohne sie erfasst die Regel
    den Antrag nicht. Beim § 592 Abs 3 lief das Jahr ab 1. März
    2002; sein Ende fiel auf einen Samstag, dazwischen offen. Beim § 588 Abs 13 fiel der 31. Dezember 2000 auf einen Sonntag (offen bis
    2. Jänner 2001).
    @key 10008147/p551/abs4
    @key 10008147/p551/abs17/satz1
    @key 10008147/p551/abs18
    @key 10008147/p592/abs3/satz1
    @key 10008147/p588/abs13 -/
def nachantragBeginn (n : Nachantrag) (voraussetzung : Wertung) (antrag : Datum) : Beginn :=
  match voraussetzung with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja => match n with
    | .witwen551 | .beguenstigte551 =>
      if Datum.le antrag ⟨1994, 6, 30⟩ then .ab ⟨1993, 7, 1⟩ else .ab (folgenderMonatserster antrag)
    | .beguenstigte588 =>
      if Datum.le antrag ⟨2000, 12, 31⟩ then .ab ⟨2000, 1, 1⟩
      else if Datum.le antrag ⟨2001, 1, 2⟩ then .offen
      else .ab (folgenderMonatserster antrag)
    | .beguenstigte592 =>
      if Datum.le antrag ⟨2003, 2, 28⟩ then .ab ⟨2002, 3, 1⟩
      else if Datum.le antrag ⟨2003, 3, 3⟩ then .offen
      else .ab (folgenderMonatserster antrag)

/-- Fristen 30. 6. 1994, Jahreswechsel 2000/2001 und Februar/März 2003 an ihren Nachbartagen. -/
theorem asvg_nachantrag_beispiele :
    nachantragBeginn .witwen551 .ja ⟨1994, 6, 30⟩ = .ab ⟨1993, 7, 1⟩ ∧
    nachantragBeginn .witwen551 .ja ⟨1994, 7, 1⟩ = .ab ⟨1994, 8, 1⟩ ∧
    nachantragBeginn .beguenstigte551 .ja ⟨2026, 12, 2⟩ = .ab ⟨2027, 1, 1⟩ ∧
    nachantragBeginn .beguenstigte592 .ja ⟨2003, 2, 28⟩ = .ab ⟨2002, 3, 1⟩ ∧
    nachantragBeginn .beguenstigte592 .ja ⟨2003, 3, 1⟩ = .offen ∧
    nachantragBeginn .beguenstigte592 .ja ⟨2003, 3, 3⟩ = .offen ∧
    nachantragBeginn .beguenstigte592 .ja ⟨2003, 3, 4⟩ = .ab ⟨2003, 4, 1⟩ ∧
    nachantragBeginn .beguenstigte588 .ja ⟨2000, 12, 31⟩ = .ab ⟨2000, 1, 1⟩ ∧
    nachantragBeginn .beguenstigte588 .ja ⟨2001, 1, 1⟩ = .offen ∧
    nachantragBeginn .beguenstigte588 .ja ⟨2001, 1, 2⟩ = .offen ∧
    nachantragBeginn .beguenstigte588 .ja ⟨2001, 1, 3⟩ = .ab ⟨2001, 2, 1⟩ ∧
    nachantragBeginn .witwen551 .nein ⟨1994, 6, 30⟩ = .nichtErfasst ∧
    nachantragBeginn .beguenstigte592 .offen ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- Zu welchem Zeitpunkt die Leistungsvoraussetzungen geprüft werden. -/
inductive Pruefzeitpunkt where
  | eintrittVersicherungsfall
  | stichtag
  deriving DecidableEq, Repr

/-- § 551 Abs 17 Satz 2 und § 592 Abs 3 Satz 2: Wer wegen einer Auswanderung aus den Gründen des § 500 Abs 1 noch im Ausland ist,
    wird zum Eintritt des Versicherungsfalls geprüft, sonst zum Stichtag (§ 223 Abs 2).
    @key 10008147/p551/abs17/satz2
    @key 10008147/p592/abs3/satz2 -/
def pruefzeitpunkt (nochImAuslandWegenAuswanderung : Bool) : Pruefzeitpunkt :=
  if nochImAuslandWegenAuswanderung then .eintrittVersicherungsfall else .stichtag

/-- Beide Fälle. -/
theorem asvg_pruefzeitpunkt_beispiele :
    pruefzeitpunkt true = .eintrittVersicherungsfall ∧ pruefzeitpunkt false = .stichtag := by decide

/-- § 592 Abs 2: Wer erst durch die Neufassung Beiträge für die Auswanderungszeit nachentrichten kann, darf auch für Zeiten nach dem
    31. März 1959 höchstens 180 Versicherungsmonate nachentrichten. Darunter und ohne diese Voraussetzung (`voraussetzung`) ist nichts
    gesagt.
    @key 10008147/p592/abs2 -/
def nachentrichtung592 (voraussetzung : Wertung) (monate : Nat) : Wertung :=
  if voraussetzung == .ja && decide (180 < monate) then .nein else .offen

/-- 180 Monate sind noch möglich, 181 nicht; ohne die Voraussetzung sagt die Regel nichts. -/
theorem asvg_592_2_grenze :
    nachentrichtung592 .ja 180 = .offen ∧ nachentrichtung592 .ja 181 = .nein ∧ nachentrichtung592 .nein 181 = .offen ∧
    nachentrichtung592 .offen 181 = .offen := by decide

/-! ## Spätere Anträge auf Bundesbeitrag zur Weiterversicherung (§§ 572 Abs 7, 589 Abs 4) -/

/-- Ab wann der Bund den Dienstgeberanteil trägt: rechtzeitig ab `fruehzeit`, sonst ab dem folgenden Monatsersten. Frist 31. 12. 1998
    (§ 572 Abs 7 Z 2, Weiterversicherte zum 31. 12. 1997, naher Angehöriger) und 31. 12. 2001 (§ 589 Abs 4, Pflegegeld Stufe 4,
    zum 31. 12. 2000 weiterversichert).
    @key 10008147/p572/abs7/z2
    @key 10008147/p589/abs4 -/
def bundesanteilAb (voraussetzung : Bool) (fristEnde fruehzeit antrag : Datum) : Option Datum :=
  if !voraussetzung then none
  else if Datum.le antrag fristEnde then some fruehzeit
  else some (folgenderMonatserster antrag)

/-- Die zwei Jahrgänge: rechtzeitig ab 1998 bzw. 2001, später ab dem folgenden Monatsersten, ohne Voraussetzung nichts. -/
theorem asvg_bundesanteil_beispiele :
    bundesanteilAb true ⟨1998, 12, 31⟩ ⟨1998, 1, 1⟩ ⟨1998, 12, 31⟩ = some ⟨1998, 1, 1⟩ ∧
    bundesanteilAb true ⟨1998, 12, 31⟩ ⟨1998, 1, 1⟩ ⟨1999, 1, 1⟩ = some ⟨1999, 2, 1⟩ ∧
    bundesanteilAb true ⟨2001, 12, 31⟩ ⟨2001, 1, 1⟩ ⟨2001, 12, 31⟩ = some ⟨2001, 1, 1⟩ ∧
    bundesanteilAb false ⟨2001, 12, 31⟩ ⟨2001, 1, 1⟩ ⟨2001, 1, 2⟩ = none := by decide +kernel

/-! ## Neuerliche Entscheidung trotz Rechtskraft -/

/-- § 588 Abs 5: Die neue Fassung des § 227 Abs 1 gilt auch für schon entschiedene Anträge auf Beitragsentrichtung, die nach dem
    30. Juni 1996 gestellt wurden, wenn eine neue Entscheidung beantragt wird.
    @key 10008147/p588/abs5 -/
def neuerlicheEntscheidung588 (antragAuf227 : Datum) (entschieden neuBeantragt : Bool) : Bool :=
  Datum.lt ⟨1996, 6, 30⟩ antragAuf227 && entschieden && neuBeantragt

/-- Antrag am 30. 6. 1996 zählt nicht, am 1. 7. 1996 schon; ohne neuen Antrag nichts. -/
theorem asvg_588_5_grenze :
    neuerlicheEntscheidung588 ⟨1996, 6, 30⟩ true true = false ∧ neuerlicheEntscheidung588 ⟨1996, 7, 1⟩ true true = true ∧
    neuerlicheEntscheidung588 ⟨1996, 7, 1⟩ true false = false ∧ neuerlicheEntscheidung588 ⟨1996, 7, 1⟩ false true = false := by
  decide +kernel

/-- § 547 Abs 4: § 86 Abs 4 idF 1991 gilt für Versicherungsfälle nach dem 31. Dezember 1955, auch gegen eine rechtskräftige
    Entscheidung. Für frühere Versicherungsfälle sagt der Satz nichts (`offen`).
    @key 10008147/p547/abs4 -/
def neueFassung86Abs4 (versicherungsfall : Datum) : Wertung :=
  if Datum.lt ⟨1955, 12, 31⟩ versicherungsfall then .ja else .offen

/-- Grenztag 31. 12. 1955. -/
theorem asvg_547_4_grenze :
    neueFassung86Abs4 ⟨1955, 12, 31⟩ = .offen ∧ neueFassung86Abs4 ⟨1956, 1, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.ASVG.NachantraegeAltfaelle547

import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Beitragssätze, Zusatzbeiträge, Zuschuss an Dienstgeber und Sonderbeiträge (§§ 51 bis 54 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 45 Abs 3
(`NOR12113450`), § 51 (`NOR40264337`), § 51a
(`NOR40060013`), § 51d (`NOR40275016`), § 52 (`NOR40182325`), § 53 (`NOR40154344`), § 53a (`NOR40245133`), § 53b
(`NOR40211044`), § 54 (`NOR40174282`). Die Fassung des § 51 ab 1. 1. 2027 ändert Abs 7 (BGBl. I Nr. 88/2026). Sätze in
Hundertstel Prozent (Basispunkte), Beträge in Cent. Die Sätze der übrigen Vollversicherten stehen im Modul Beitragsgrundlage.

Zitate:
* **§ 45 Abs 3 ASVG:** „wenn keine Sonderzahlungen im Sinne des § 49 Abs. 2 bezogen werden, das 35fache,“ und „sonst das
  30fache“ (der Höchstbeitragsgrundlage nach Abs 1).
* **§ 51 Abs 1 Z 1 ASVG:** „für Lehrlinge 3,35%“.
* **§ 51 Abs 5 Satz 2:** „Diese Beiträge sind zur Gänze vom Versicherten zu tragen, jedoch hat dieser gegenüber der Unternehmung,
  bei der er tätig ist, Anspruch auf Erstattung der Hälfte der Beiträge.“
* **§ 53 Abs 1 Satz 1:** „20 v. H. seiner Geldbezüge nicht übersteigen“.
* **§ 53a Abs 3 Satz 2:** „Für jeden Kalendermonat beträgt dieser Pauschalbeitrag 14,12% der allgemeinen Beitragsgrundlage.“
* **§ 53b Abs 2 Z 2 und Abs 2a:** „in der Höhe von 50% des entsprechenden fortgezahlten Entgelts einschließlich allfälliger
  Sonderzahlungen unter Beachtung der eineinhalbfachen Höchstbeitragsgrundlage“; bei höchstens zehn Dienstnehmern „in der Höhe
  von 75%“.
* **§ 54 Abs 1:** „bis zum 60fachen Betrag der für die betreffende Versicherung in Betracht kommenden Höchstbeitragsgrundlage“.

## Rechtsprechung

* VfGH 7. 3. 2002, G 219/01 (`ECLI:AT:VFGH:2002:G219.2001`): pauschale Dienstgeberbeiträge für geringfügig Beschäftigte in
  Kranken- und Pensionsversicherung kompetenzwidrig (§ 53a Abs 2 aufgehoben).
* VwGH 23. 2. 2005, 2002/08/0248 (`ECLI:AT:VWGH:2005:2002080248.X01`): Die Fälligkeit des Pauschalbeitrags nach § 53a Abs 3
  richtet sich nach § 58; (`ECLI:AT:VWGH:2005:2002080248.X02`): von Sonderzahlungen aus dem geringfügigen Verhältnis ist er nur
  für die Zeit der gleichzeitigen Ausübung zu leisten.
* VwGH 26. 1. 2005, 2004/08/0139 (`ECLI:AT:VWGH:2005:2004080139.X01`): ‚Dienstgeber‘ in § 53b Abs 2 Z 1 ist der nach § 35, die
  Zahl der Dienstnehmer die seines Unternehmens (Fassung vor 2020 mit anderer Grenze).

Abgefragt am 28. 12. 2026: `ASVG §53a`, VwGH neun und VfGH drei Treffer; `ASVG §53b`, VwGH ein Treffer.

## Spannungen

**Wortlaut:**
* § 53b Abs 1 ist eine Kann-Regel, Abs 2 sagt ‚gebühren‘; das Modell rechnet den Anspruch nach Abs 2.
* § 53b Abs 2 Z 3 nennt Arbeitsjahr oder Kalenderjahr für die sechs Wochen; das Modell nimmt den verbrauchten Tagezähler als
  Eingabe.

## Nicht modelliert

Die Beiträge für Teilversicherte außer dem Satz der § 8 Abs 1 Z 2, die Ersätze der Ministerien (§ 53b Abs 4 und 5), das Verfahren
nach der Zuschussverordnung. Die 20-%-Grenze rechnet den Arbeitslosenversicherungsbeitrag als Teil der Eingabe mit.

## Stellen

@nicht-modelliert p45/abs1/satz1: tägliche Höchstbeitragsgrundlage, im Modul Beitragsgrundlage
@nicht-modelliert p45/abs1/satz2: Verweis auf den nach § 108 festgestellten Betrag, im Modul Beitragsgrundlage
@nicht-modelliert p45/abs1/satz3: Ansatz von 30 Tagen, im Modul Beitragsgrundlage
@nicht-modelliert p45/abs2/satz1: Höchstbeitragsgrundlage je Beschäftigung, keine eigene Rechnung
@nicht-modelliert p45/abs2/satz2: Beschäftigung öffentlich Bediensteter, Verweis
@nicht-modelliert p51/abs1/z2/s1: Schlussteil der Z 2, der Satz steht im Modul Beitragsgrundlage
@nicht-modelliert p51/abs3/satz1: Einleitung der Aufteilung, in den Aufteilungsfunktionen verarbeitet
@nicht-modelliert p51/abs3/z1/satz1: Einleitung der lit a bis d
@nicht-modelliert p51/abs3/z1/s1: Schlussteil
@nicht-modelliert p51/abs4: entsprechende Geltung für Ausbildung und Heimarbeit, Empfänger des Dienstgeberanteils
@nicht-modelliert p51/abs5/satz1: gleiche Sätze wie für vollversicherte Dienstnehmer
@nicht-modelliert p51a/abs2: entsprechende Anwendung der Pensionsversicherungsvorschriften
@nicht-modelliert p51d/abs2/satz1: entsprechende Anwendung der Krankenversicherungsvorschriften
@nicht-modelliert p51d/abs2/satz3: Einbehalt von der Pension auf Antrag, Zahlungsweg
@nicht-modelliert p51d/abs3/satz1: Einleitung der Z 1 bis 3
@nicht-modelliert p51d/abs3/z3/satz2: Anmerkung zur aufgehobenen Z 4
@nicht-modelliert p51d/abs4/satz1: Ermessen nach Richtlinien; die gesetzliche Vermutung steht in `besondereSchutzbeduerftigkeit`
@nicht-modelliert p52/abs1/satz1: Verweis auf die Sätze des § 51 Abs 1
@nicht-modelliert p52/abs1/satz3: Verweis auf § 51 Abs 3
@nicht-modelliert p52/abs2/satz1: Zivildiener, Bundesbeiträge; nur die Aufwertung, Jahreswerte in `zivildienstUvMonat`
@nicht-modelliert p52/abs2/satz2: Träger der Beiträge (Bund)
@nicht-modelliert p52/abs2a/satz1: Verweis auf die Sätze des § 51
@nicht-modelliert p52/abs2a/satz2: Träger der Beiträge
@nicht-modelliert p52/abs3: Beiträge aus Bundesmitteln
@nicht-modelliert p52/abs3a: Beiträge aus Mitteln der BUAK
@nicht-modelliert p52/abs4/satz2: Einleitung der Träger
@nicht-modelliert p52/abs4/z1: wer die Beiträge trägt (öffentliche Stellen), Zuständigkeitsliste
@nicht-modelliert p52/abs4/z2: Zuständigkeitsliste
@nicht-modelliert p52/abs4/z2a: Zuständigkeitsliste
@nicht-modelliert p52/abs4/z3: Zuständigkeitsliste
@nicht-modelliert p52/abs4/z4: Verweis auf § 51 Abs 3 Z 2
@nicht-modelliert p52/abs4/z5: Verweis auf § 51 Abs 3 Z 2
@nicht-modelliert p52/abs4/z6/satz1: Zuständigkeitsliste
@nicht-modelliert p52/abs4/z6/lita: Zuständigkeitsliste
@nicht-modelliert p52/abs4/z6/litb/satz1: Zuständigkeitsliste
@nicht-modelliert p52/abs4/z6/litb/satz2: Anmerkung mit Jahresbeträgen, in `zivildienstUvMonat`
@nicht-modelliert p52/abs4/z6/s1: Anmerkung mit Jahresbeträgen, in `zivildienstUvMonat`
@nicht-modelliert p53/abs1/satz3: Sonderfall der Mindestbeitragsgrundlage nach § 48
@nicht-modelliert p53a/abs1/satz2: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p53a/abs3/satz3: Einleitung der lit a und b
@nicht-modelliert p53a/abs3a/satz2: Anmerkung zum außer Kraft getretenen Abs 3b
@nicht-modelliert p53a/abs4/satz2: Anmerkung zum aufgehobenen Abs 5
@nicht-modelliert p53b/abs4: Ersatz zwischen Ministerium und Träger
@nicht-modelliert p53b/abs5: Ersatz zwischen Ministerium und Träger
@nicht-modelliert p53b/abs6: Verordnungsermächtigung
@nicht-modelliert p54/abs1/satz2: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p54/abs3: entsprechende Geltung der §§ 51 bis 53
@nicht-modelliert p54/abs4: entsprechende Geltung des § 44 Abs 5

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 54 ASVG, VfGH G 219/01, VwGH 2002/08/0248 | `asvg_pauschalbeitrag_summe`, `asvg_zuschuss53b_faelle`

namespace AustrianLawLean.ASVG.Beitragssaetze51

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ASVG.Beitragsgrundlage (kvGesamt kvDn kvDg pvDn pvDg pvGesamt uv)

/-- § 51 Abs 1 Z 1: Krankenversicherungssatz: Lehrlinge 3,35 %, sonst 7,65 %.
    @key p51/abs1/satz1, p51/abs1/z1 -/
def kvSatz (lehrling : Bool) : Nat := if lehrling then 335 else kvGesamt

/-- § 51 Abs 3 Z 1: Anteil (Versicherte, Dienstgeber) der Krankenversicherung: lit a bis c 3,87 und 3,78 %, lit d
    (Lehrlinge) 1,67 und 1,68 %.
    @key p51/abs3/z1/lita, p51/abs3/z1/litb, p51/abs3/z1/litc, p51/abs3/z1/litd -/
def kvAnteile (lehrling : Bool) : Nat × Nat := if lehrling then (167, 168) else (kvDn, kvDg)

/-- § 51 Abs 6 und § 51 Abs 3 Einleitung: Die Unfallversicherung (1,1 %) zahlt der Dienstgeber, bei Lehrlingen und ab 60 die
    Unfallversicherung selbst.
    @key p51/abs1/z3/s1, p51/abs6 -/
def uvVomDienstgeber (lehrling ab60 : Bool) : Nat := if lehrling || ab60 then 0 else uv

/-- § 51a: Zusatzbeitrag von 5,5 % in der knappschaftlichen Pensionsversicherung, ganz beim Dienstgeber.
    @key p51a/abs1/satz1, p51a/abs1/satz2 -/
def knappschaftZusatz : Nat × Nat := (0, 550)

/-- § 51 Abs 3 Z 2: Pensionsbeitrag (Versicherte 10,25 %, Dienstgeber 12,55 %) abzüglich des aus Mitteln der
    Pensionsversicherung gezahlten Teils. Ergebnis (Versicherte, Dienstgeber) in Basispunkten mal 100. Vor 2027 zahlt bei
    Aufschub der Pension die Pensionsversicherung je die Hälfte; ab 2027 bei Aufschub oder Arbeit neben eigener Pension ab dem
    Regelpensionsalter den Teil der versicherten Person (§ 51 Abs 7).
    @key p51/abs3/z2, p51/abs7 -/
def pvZuZahlen (tag : Datum) (aufschub arbeitNebenPensionAbRegelalter : Bool) : Nat × Nat :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then
    if aufschub then (pvDn * 50, pvDg * 50) else (pvDn * 100, pvDg * 100)
  else if aufschub || arbeitNebenPensionAbRegelalter then (0, pvDg * 100) else (pvDn * 100, pvDg * 100)

/-- § 51 Abs 5 Satz 2: Versicherte nach § 4 Abs 1 Z 6 tragen den Beitrag ganz und bekommen vom Unternehmen die Hälfte zurück;
    Ergebnis (Zahlung, Erstattungsanspruch).
    @key p51/abs5/satz2 -/
def vorstandBeitrag (beitrag : Nat) : Nat × Nat := (beitrag, beitrag / 2)

/-- § 51d Abs 3 Z 1 bis 3: Umstände, die den Zusatzbeitrag für Angehörige ausschließen. -/
structure Befreiung where
  /-- Z 1: Angehörige nach § 123 Abs 2 Z 2 bis 6, Abs 4 oder 7a (etwa Kinder). -/
  angehoerigeNachZiffer1 : Bool
  /-- Z 2: Kindererziehung jetzt oder mindestens vier Jahre hindurch. -/
  kindererziehung : Bool
  /-- Z 3: Pflegegeld mindestens Stufe 3. -/
  pflegegeldStufe3 : Bool
  deriving Repr

/-- § 51d Abs 1 bis 3: 3,4 % (Basispunkte) der Beitragsgrundlage, getragen allein von der versicherten Person, außer befreit.
    Vor 2026 ist die frühere Fassung nicht gerechnet (keine Angabe). Die versicherte Person schuldet ihn selbst (Abs 2 Satz 2).
    @key p51d/abs1/satz1, p51d/abs1/satz2, p51d/abs2/satz2, p51d/abs3/z1, p51d/abs3/z2, p51d/abs3/z3/satz1 -/
def angehoerigenSatz (tag : Datum) (b : Befreiung) : Option Nat :=
  if Datum.lt tag ⟨2026, 1, 1⟩ then none
  else some (if b.angehoerigeNachZiffer1 || b.kindererziehung || b.pflegegeldStufe3 then 0 else 340)

/-- § 51d Abs 4 Satz 2: Besondere Schutzbedürftigkeit jedenfalls, wenn das Nettoeinkommen den Richtsatz nicht übersteigt.
    @key p51d/abs4/satz2 -/
def besondereSchutzbeduerftigkeit (netto richtsatz : Nat) : Wertung := if netto ≤ richtsatz then .ja else .offen

/-- § 52 Abs 4 Satz 1: Teilversicherte nach § 8 Abs 1 Z 2: 22,8 % der Grundlage.
    @key p52/abs4/satz1 -/
def teilversicherteZ2Satz : Nat := pvGesamt

/-- § 52 Abs 2 und Abs 4 Anm 1: monatlicher Unfallversicherungsbeitrag der Zivildiener (Cent) je Jahr. -/
def zivildienstUvMonat : Nat → Option Nat
  | 2017 => some 529 | 2018 => some 544 | 2019 => some 555 | 2020 => some 572 | 2021 => some 591
  | 2022 => some 603 | 2023 => some 622 | 2024 => some 644 | 2025 => some 685 | 2026 => some 735
  | _ => none

/-- § 52 Abs 1 Satz 2: Bei öffentlichen Verwaltern trägt die versicherte Person die Unfallversicherung ganz.
    @key p52/abs1/satz2 -/
def uvAnteilOeffentlicherVerwalter : Nat × Nat := (uv, 0)

/-- § 53 Abs 1: Der Versichertenanteil (mit Arbeitslosenversicherung) darf 20 % der Geldbezüge nicht übersteigen; den Rest
    trägt der Dienstgeber. Ergebnis (Versicherte, Dienstgeberzuschlag).
    @key p53/abs1/satz1, p53/abs1/satz2 -/
def deckel20 (anteil geldbezuege : Nat) : Nat × Nat := (min anteil (geldbezuege / 5), anteil - geldbezuege / 5)

/-- § 53 Abs 2: Nur Sachbezüge oder kein Entgelt: der Dienstgeber trägt auch den Anteil der Versicherten.
    @key p53/abs2 -/
def nurSachbezuege (versichertenAnteil : Nat) : Nat × Nat := (0, versichertenAnteil)

/-- § 53 Abs 3 lit a bis c: Die Dienstnehmerin oder der Dienstnehmer entrichtet die Beiträge ganz.
    @key p53/abs3/satz1, p53/abs3/lita, p53/abs3/litb, p53/abs3/litc -/
def dienstnehmerTraegtAlles (privilegierterDgZahltNicht keineBetriebsstaetteUndKeineEuVo weiterbestandNach11 : Bool) : Bool :=
  privilegierterDgZahltNicht || keineBetriebsstaetteUndKeineEuVo || weiterbestandNach11

/-- § 53 Abs 4: Bei Minderung durch ein öffentliches Mandat (§ 47 lit c) entrichtet der Dienstgeber zur Gänze; er darf den
    Unterschied abziehen.
    @key p53/abs4/satz1, p53/abs4/satz2 -/
def mandatsAbzug (beitragHoch beitragNormal : Nat) : Nat × Nat := (beitragHoch, beitragHoch - beitragNormal)

/-- § 53a Abs 1: Dienstgeberbeitrag zur Unfallversicherung 1,1 % für geringfügig Beschäftigte.
    @key p53a/abs1/satz1 -/
def geringfuegigUv : Nat := uv

/-- § 53a Abs 3: Pauschalbeitrag der vollversicherten Person in den geringfügigen Verhältnissen: Krankenversicherung 3,87 %,
    Pensionsversicherung 9,25 % und Zusatz 1 % (Basispunkte: KV, PV, PV-Zusatz).
    @key p53a/abs3/satz1, p53a/abs3/satz2, p53a/abs3/lita, p53a/abs3/litb -/
def pauschalAnteile : Nat × Nat × Nat := (387, 925, 100)

/-- § 53a Abs 3 und 3a: Satz des Pauschalbeitrags für die geringfügigen Verhältnisse. Vollversicherte: 14,12 %; nach § 7 Z 4
    in der Pensionsversicherung Teilversicherte: nur der Pensionsteil (lit b). Sonst (etwa nur ein geringfügiges Verhältnis)
    regeln die Absätze nichts: keine Angabe, ebenso wenn beides angegeben wird.
    @key p53a/abs3a/satz1 -/
def pauschalSatz (vollversichert teilversichertPv : Bool) : Option Nat :=
  if vollversichert && !teilversichertPv then some (pauschalAnteile.1 + pauschalAnteile.2.1 + pauschalAnteile.2.2)
  else if teilversichertPv && !vollversichert then some (pauschalAnteile.2.1 + pauschalAnteile.2.2)
  else none

/-- § 53a Abs 4: nur so weit, als die Summe aller Grundlagen das Dreißigfache der Höchstbeitragsgrundlage nicht übersteigt.
    @key p53a/abs4/satz1 -/
def pauschalGrundlage (geringfuegig andere hbgTag : Nat) : Nat := min geringfuegig (30 * hbgTag - andere)

/-- § 53b Abs 2: Zuschuss nach Arbeitsunfähigkeit an einen kleinen Betrieb. dienstnehmerZehntel ist der Durchschnitt des
    Vorjahres in Zehnteln, auf das nächste Zehntel aufgerundet (nie abrunden: 10,4 sind 104), auva die Unfallversicherung bei
    der AUVA. Ergebnis: Satz in Prozent; ohne Zuschuss keine Angabe.
    @key p53b/abs2/z1, p53b/abs2a -/
def zuschussSatz (auva : Bool) (dienstnehmerZehntel : Nat) : Option Nat :=
  if !auva || 500 < dienstnehmerZehntel then none else some (if dienstnehmerZehntel ≤ 100 then 75 else 50)

/-- § 53b Abs 2 Z 3: Zahl der Tage mit Zuschuss: bei Krankheit ab dem 11. Tag der Entgeltfortzahlung, wenn die
    Arbeitsunfähigkeit länger als zehn Tage dauerte; nach Unfall ab dem ersten Tag, wenn länger als drei Tage; höchstens 42
    Tage je Jahr abzüglich der schon verbrauchten.
    @key p53b/abs2/z3/satz1, p53b/abs2/z3/lita, p53b/abs2/z3/litb -/
def zuschussTage (unfall : Bool) (auTage fortzahlungsTage verbraucht : Nat) : Nat :=
  if auTage ≤ (if unfall then 3 else 10) then 0
  else min (fortzahlungsTage - (if unfall then 0 else 10)) (42 - verbraucht)

/-- § 53b Abs 2 Z 2: Zuschuss je Tag in Cent mal 100: Satz auf das fortgezahlte Entgelt, höchstens das Eineinhalbfache der
    täglichen Höchstbeitragsgrundlage.
    @key p53b/abs2/satz1, p53b/abs2/z2 -/
def zuschussJeTag (satz entgeltTag hbgTag : Nat) : Nat := satz * min entgeltTag (hbgTag * 3 / 2)

/-- § 53b Abs 3: Die Differenz zum vollen Aufwand wird nur den Dienstgebern nach Abs 2 und 2a (höchstens 50 Beschäftigte, AUVA)
    vergütet, bei Arbeitsunfall nach § 176 Abs 1 Z 7 lit a (freiwilliger Rettungseinsatz) oder bei Arbeitsunfähigkeit nach
    § 7 Abs 3 APSG durch einen Unfall beim Katastropheneinsatz (Satz 2).
    @key p53b/abs3/satz1, p53b/abs3/satz2, p53b/abs1 -/
def vollerErsatz (auva : Bool) (dienstnehmerZehntel : Nat) (einsatzNach176 katastropheApsg : Bool) : Wertung :=
  if zuschussSatz auva dienstnehmerZehntel = none then .nein
  else if einsatzNach176 || katastropheApsg then .ja else .offen

/-- § 45 Abs 3: monatliche Höchstbeitragsgrundlage freier Dienstnehmer (§ 4 Abs 4) in Cent: ohne Sonderzahlungen das 35fache,
    sonst das 30fache der täglichen Höchstbeitragsgrundlage. Mit Tageswert nur für 2026 und 2027; sonst keine Angabe.
    @key p45/abs3/satz1, p45/abs3/satz2, p45/abs3/z1, p45/abs3/z2, p45/abs3/s1 -/
def freieHoechstgrundlageMonat (jahr : Nat) (sonderzahlungen : Bool) : Option Nat :=
  (match jahr with
    | 2026 => some Beitragsgrundlage.hbgTag2026
    | 2027 => some Beitragsgrundlage.hbgTag2027
    | _ => none).map ((if sonderzahlungen then 30 else 35) * ·)

/-- § 54 Abs 1: Sonderbeiträge: Sonderzahlungen zählen bis zum 60fachen der Höchstbeitragsgrundlage je Jahr.
    @key p54/abs1/satz1 -/
def sonderGrundlage (schonBeitragspflichtig neu hbgTag : Nat) : Nat := min neu (60 * hbgTag - schonBeitragspflichtig)

/-- § 54 Abs 5: Der Pauschalbeitrag nach § 53a ist auch von Sonderzahlungen zu leisten.
    @key p54/abs5 -/
def pauschalAufSonderzahlung (vollversichert teilversichertPv : Bool) (sonderzahlung : Nat) : Option Nat :=
  (pauschalSatz vollversichert teilversichertPv).map (· * sonderzahlung)

/-- Summenprobe: die Anteile ergeben die Gesamtsätze 7,65 %, 3,35 % und 22,8 %; die Pauschale 14,12 %. -/
theorem asvg_pauschalbeitrag_summe :
    (kvAnteile false).1 + (kvAnteile false).2 = kvSatz false ∧ (kvAnteile true).1 + (kvAnteile true).2 = kvSatz true ∧
    pvDn + pvDg = teilversicherteZ2Satz ∧ pauschalSatz true false = some 1412 ∧ pauschalSatz false true = some 1025 ∧
    pauschalSatz false false = none ∧ pauschalSatz true true = none := by decide

/-- Dienstgeber und Versicherte: Unfallversicherung, Aufschub vor und nach 2027, Deckel, Sachbezug, Mandat. -/
theorem asvg_beitragstragung :
    uvVomDienstgeber false false = 110 ∧ uvVomDienstgeber true false = 0 ∧ uvVomDienstgeber false true = 0 ∧
    pvZuZahlen ⟨2026, 12, 31⟩ true false = (51250, 62750) ∧ pvZuZahlen ⟨2026, 12, 31⟩ false true = (102500, 125500) ∧
    pvZuZahlen ⟨2027, 1, 1⟩ false true = (0, 125500) ∧ pvZuZahlen ⟨2027, 1, 1⟩ false false = (102500, 125500) ∧
    deckel20 100 1000 = (100, 0) ∧ deckel20 300 1000 = (200, 100) ∧ nurSachbezuege 40 = (0, 40) ∧
    vorstandBeitrag 100 = (100, 50) ∧ knappschaftZusatz = (0, 550) ∧ uvAnteilOeffentlicherVerwalter = (110, 0) ∧
    mandatsAbzug 500 400 = (500, 100) ∧ geringfuegigUv = 110 ∧ zivildienstUvMonat 2026 = some 735 ∧
    zivildienstUvMonat 2027 = none ∧ dienstnehmerTraegtAlles true false false = true ∧
    dienstnehmerTraegtAlles false true false = true ∧ dienstnehmerTraegtAlles false false true = true ∧
    dienstnehmerTraegtAlles false false false = false := by decide

/-- Zusatzbeitrag für Angehörige, je Befreiung, und die Vermutung der Schutzbedürftigkeit. -/
theorem asvg_angehoerigenzusatz :
    angehoerigenSatz ⟨2026, 1, 1⟩ ⟨false, false, false⟩ = some 340 ∧
    angehoerigenSatz ⟨2026, 1, 1⟩ ⟨true, false, false⟩ = some 0 ∧ angehoerigenSatz ⟨2026, 1, 1⟩ ⟨false, true, false⟩ = some 0 ∧
    angehoerigenSatz ⟨2026, 1, 1⟩ ⟨false, false, true⟩ = some 0 ∧ angehoerigenSatz ⟨2025, 12, 31⟩ ⟨false, false, false⟩ = none ∧
    besondereSchutzbeduerftigkeit 100 100 = .ja ∧ besondereSchutzbeduerftigkeit 101 100 = .offen := by decide

/-- Zuschuss an kleine Betriebe: Größe, Schwellen der Tage, Höchstdauer, Deckel; Grundlagengrenzen nach § 53a und § 54. -/
theorem asvg_zuschuss53b_faelle :
    zuschussSatz true 100 = some 75 ∧ zuschussSatz true 101 = some 50 ∧ zuschussSatz true 104 = some 50 ∧ zuschussSatz true 500 = some 50 ∧
    zuschussSatz true 501 = none ∧ zuschussSatz false 50 = none ∧
    zuschussTage false 10 10 0 = 0 ∧ zuschussTage false 11 11 0 = 1 ∧ zuschussTage true 3 3 0 = 0 ∧
    zuschussTage true 4 4 0 = 4 ∧ zuschussTage false 100 100 0 = 42 ∧ zuschussTage true 100 100 40 = 2 ∧
    zuschussJeTag 75 10000 23100 = 750000 ∧ zuschussJeTag 50 40000 23100 = 1732500 ∧
    vollerErsatz true 500 true false = .ja ∧ vollerErsatz true 500 false true = .ja ∧
    vollerErsatz true 500 false false = .offen ∧ vollerErsatz true 5000 true false = .nein ∧
    vollerErsatz false 50 true false = .nein ∧
    pauschalGrundlage 50000 693000 23100 = 0 ∧ pauschalGrundlage 50000 0 23100 = 50000 ∧
    sonderGrundlage 1386000 5 23100 = 0 ∧ sonderGrundlage 0 5 23100 = 5 ∧
    pauschalAufSonderzahlung true false 100 = some 141200 ∧ pauschalAufSonderzahlung false false 100 = none := by decide

/-- Das Dreißig- und das Sechzigfache der Höchstbeitragsgrundlage (2026: 231 €) und die zehn Tage bei Krankheit. -/
theorem asvg_hoechstgrenzen53 :
    pauschalGrundlage 1000000 0 23100 = 693000 ∧ sonderGrundlage 0 2000000 23100 = 1386000 ∧
    zuschussTage false 10 30 0 = 0 := by decide

/-- § 45 Abs 3: ohne Sonderzahlungen das 35fache, mit ihnen das 30fache des Tageswerts. -/
theorem asvg_hoechstgrundlage_frei45 :
    freieHoechstgrundlageMonat 2026 false = some 808500 ∧ freieHoechstgrundlageMonat 2026 true = some 693000 ∧
    freieHoechstgrundlageMonat 2027 false = some 864500 ∧ freieHoechstgrundlageMonat 2025 false = none := by decide

/-- Die monatlichen Unfallversicherungsbeiträge der Zivildiener 2017 bis 2026 (Cent). -/
theorem asvg_zivildienstbeitraege52 :
    [2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map zivildienstUvMonat =
      [none, some 529, some 544, some 555, some 572, some 591, some 603, some 622, some 644, some 685, some 735] := by
  decide

end AustrianLawLean.ASVG.Beitragssaetze51

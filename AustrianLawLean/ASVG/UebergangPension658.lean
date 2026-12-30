import AustrianLawLean.ASVG.Knappschaft275
import AustrianLawLean.ASVG.Rehabilitationsgeld143a

/-!
# Pensionsübergangsrecht zum ASVG: befristete Pensionen, Langzeitversicherte, Rehabilitationsgeld (§§ 658, 669, 695 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 658 (`NOR40174291`), § 669
(`NOR40196122`), § 695 (`NOR40181331`).

Ergänzend gelesen ist § 256 ASVG in der am 31. Dezember 2013 geltenden Fassung (historisch, `NOR12093769`), die nach § 669 Abs 5 für
Personen weitergilt, die das 50. Lebensjahr vor dem 1. Jänner 2014 vollendet haben, dazu in derselben Fassung § 254
(`NOR40145224`), § 271 (`NOR40124997`), § 273 (`NOR40134260`), § 277 (`NOR40027904`) und § 279 (`NOR40134261`). Die Fassungen von
2010 der §§ 254, 271, 279 und 292 wurden nicht gelesen.

Zitate:
* **§ 658 Abs 7 ASVG:** „ist weiterhin die am 31. Dezember 2010 geltende Rechtslage anzuwenden, wenn der Stichtag vor dem 1. Jänner
  2011 liegt.“
* **§ 658 Abs 8 ASVG:** „bis zum Ablauf des 31. Dezember 2010 erfüllt haben, ist die zitierte Bestimmung in der am 31. Dezember 2010
  geltenden Fassung weiterhin anzuwenden.“
* **§ 658 Abs 9 Satz 1 ASVG:** „in dem Umfang vom leistungspflichtigen Versicherungsträger zu erstatten, als die Berücksichtigung
  dieser Ersatzzeiten als Beitragsmonate nicht eintritt.“
* **§ 669 Abs 8 ASVG:** „§ 25 Abs. 3 APG ist nur auf Versicherungsfälle anzuwenden, in denen der Stichtag nach dem 31. Dezember 2013
  liegt.“
* **§ 695 Abs 3 ASVG:** „ist die Höhe des Rehabilitationsgeldes rückwirkend mit Zuerkennung von Amts wegen neu festzusetzen“
* **§ 256 Abs 1 ASVG** in der Fassung vom 31. Dezember 2013: „Besteht nach Ablauf der Befristung Invalidität weiter, so ist die
  Pension jeweils für die Dauer von längstens 24 Monaten weiter zuzuerkennen, sofern die Weitergewährung der Pension spätestens
  innerhalb von drei Monaten nach deren Wegfall beantragt wurde.“
* **§ 271 Abs 3 ASVG** in der Fassung vom 31. Dezember 2013: „§ 254 Abs. 3 bis 8 und § 256 sind entsprechend anzuwenden.“
* **§ 277 Abs 2 ASVG** in derselben Fassung: „§ 254 Abs. 3 und § 256 sind entsprechend anzuwenden.“
* **§ 279 Abs 3 ASVG** in derselben Fassung: „Die §§ 254 Abs. 3 bis 8 und 256 sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz, Rechtssätze), abgefragt am 30. Dezember 2026: ‚ASVG §256‘ 22 Treffer, die hier genannten gelesen; ‚ASVG §658‘ 1 Treffer,
‚ASVG §669‘ 2 Treffer, alle gelesen; ‚ASVG §695‘ 0 Treffer. VwGH und VfGH nicht abgefragt.
* **OGH RS0085134** (`ECLI:AT:OGH0002:1988:RS0085134`): »Der Anspruch auf Weitergewährung der Invaliditätspension hängt davon ab, ob der Versicherte nach Ablauf der Frist, für die sie zuerkannt wurde, (noch, erstmals oder wieder) als invalid im Sinne des § 255 ASVG gilt. Ein Vergleich zu den Verhältnissen zur Zeit der Zuerkennung ist nicht anzustellen.« Trägt die Eingabe ‚nach Ablauf weiter invalid‘.
* **OGH RS0085389** (`ECLI:AT:OGH0002:1994:RS0085389`): »Bei der Entscheidung über einen rechtzeitigen Antrag auf Weitergewährung einer befristeten Invaliditätspension ist neu zu prüfen, ob nach Ablauf der Frist Invalidität weiterbesteht.«
* **OGH RS0115354** (`ECLI:AT:OGH0002:2001:RS0115354`): »Für die Zuerkennung einer unbefristeten Pension muss eine die gesetzliche Befristung (24 Monate) übersteigende Dauer der Berufsunfähigkeit feststehen. Bestehen Chancen auf eine Besserung des Leidenszustandes, kann von dauernder Invalidität keine Rede sein.« (zur unbefristeten Zuerkennung, nicht gerechnet)
* **OGH RS0128184** (`ECLI:AT:OGH0002:2012:RS0128184`): »Gegen die ersatzlose und ohne Übergangsregelung erfolgte Aufhebung der Bestimmung des § 271 Abs 2 ASVG (besondere Invaliditätspension für Witwen) bestehen - insbesondere im Hinblick auf § 258 ASVG sowie die Anrechnung von Kindererziehungszeiten als Versicherungszeiten - keine verfassungsrechtlichen Bedenken.«
* **OGH RS0130559** (`ECLI:AT:OGH0002:2015:RS0130559`, zu § 669 Abs 6): »gebührt eine Pension auch dann, wenn sie (vom Gericht) für insgesamt 48 Monate zeitlich befristet gewährt wurde, bis zum Ablauf dieser Befristung.«

## Spannungen

Keine belegte Abweichung der Rechtsprechung vom Wortlaut.

## Befunde

* **Befristete Pension für ältere Jahrgänge (`asvg_weitergewaehrung_altrecht`):** Wer das 50. Lebensjahr vor 2014 vollendet hat,
  kann die befristete Invaliditäts-, Berufsunfähigkeits-, Knappschaftsvoll- oder Knappschaftspension nur binnen drei Monaten nach dem
  Ende der Befristung weitergewähren lassen; die Minderung der Arbeitsfähigkeit muss weiter bestehen. Für Jüngere gilt diese Regel nicht.
* **Nachgekaufte Ersatzzeiten (`asvg_erstattung_nur_nicht_beruecksichtigt`):** Erstattet werden nur die Beiträge für Monate, die nicht
  als Beitragsmonate gezählt werden; die Ansprüche daraus erlöschen.

## Annahmen und Lesarten

* Die drei Monate nach dem Wegfall rechnet `Grundlagen/WegfallFrist`; wo die Lesarten auseinandergehen, ist das Ergebnis `offen`.
* Die Regel gilt für alle vier Pensionsarten gleich. Was weiterbestehen muss, richtet sich nach der Art: Invalidität (§ 255),
  Berufsunfähigkeit (§ 273), Invalidität nach § 280 (Knappschaftsvollpension) oder Dienstunfähigkeit (§ 278, Knappschaftspension).
* Ob daneben ein Anspruch auf berufliche Rehabilitation der Weitergewährung entgegensteht (§§ 254 Abs 1 Z 1, 271 Abs 1 Z 1, 279 Abs 1
  Z 1 der alten Fassung), prüft das Modell nicht.
* Am 1. Jänner 1964 Geborene: Ob sie das 50. Lebensjahr vor 2014 vollendet haben, ist `offen` (wie beim Rehabilitationsgeld).
* Aufwertungsfaktoren (§ 108 Abs 4) zum Stichtag sind Eingabe in Tausendsteln.
* Den Anspruch auf vorzeitige Alterspension nach § 607 Abs 12 selbst rechnet dieses Modul nicht.

## Nicht modelliert

* @nicht-modelliert 10008147/p658/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p658/abs1/z1: Inkrafttreten der Änderungen durch die 75. Novelle mit 1. Jänner 2011; die alte Rechtslage für frühere Stichtage steht in Abs 7.
* @nicht-modelliert 10008147/p658/abs1/z2: Inkrafttreten von § 607 Abs 12 in neuer Fassung mit 1. Februar 2011; die Wahrung steht in Abs 8.
* @nicht-modelliert 10008147/p658/abs1/z3: Inkrafttreten mit 1. Jänner 2012.
* @nicht-modelliert 10008147/p658/abs2/satz1: Einleitung der Liste der Außerkrafttretensdaten.
* @nicht-modelliert 10008147/p658/abs2/z1: Außerkrafttreten, darunter die besonderen Invaliditätspensionen der §§ 254 Abs 2, 271 Abs 2 und 279 Abs 2; für frühere Stichtage gilt Abs 7.
* @nicht-modelliert 10008147/p658/abs3: Abweichender Prozentsatz in § 52 Abs 4 Z 3 nur für die Jahre 2011 bis 2015.
* @nicht-modelliert 10008147/p658/abs4/satz1: Abweichende Hundertsätze zu § 73 Abs 2 nur für 2010 bis 2015.
* @nicht-modelliert 10008147/p658/abs4/z1: Jahr 2010, abgelaufen.
* @nicht-modelliert 10008147/p658/abs4/z2: Jahr 2011, abgelaufen.
* @nicht-modelliert 10008147/p658/abs4/z3: Jahr 2012, abgelaufen.
* @nicht-modelliert 10008147/p658/abs4/z4: Jahr 2013, abgelaufen.
* @nicht-modelliert 10008147/p658/abs4/z5: Jahr 2014, abgelaufen.
* @nicht-modelliert 10008147/p658/abs4/z6: Jahr 2015, abgelaufen.
* @nicht-modelliert 10008147/p658/abs5: Frühere §§ 76b Abs 3 und 227 Abs 3 nur für Beitragsentrichtungsanträge vor der Kundmachung der 75. Novelle (Dezember 2010): Antragstag längst vorbei.
* @nicht-modelliert 10008147/p658/abs6/satz1: Pensionsanpassung nur für das Kalenderjahr 2011; wirkt nur als Teil der heute bezogenen Pension, die das Modell nicht rückrechnet.
* @nicht-modelliert 10008147/p658/abs6/satz2: Staffel der Anpassung 2011.
* @nicht-modelliert 10008147/p658/abs6/z1: Stufe der Anpassung 2011.
* @nicht-modelliert 10008147/p658/abs6/z2: Stufe der Anpassung 2011.
* @nicht-modelliert 10008147/p658/abs7a/satz1: Anrechnung eines Ausgedinges bei der Ausgleichszulage nur für 2011 bis 2013.
* @nicht-modelliert 10008147/p658/abs7a/z1: Wert für 2011.
* @nicht-modelliert 10008147/p658/abs7a/z2: Wert für 2012.
* @nicht-modelliert 10008147/p658/abs7a/z3: Wert für 2013.
* @nicht-modelliert 10008147/p658/abs7a/s1: Bezug auf den Richtsatz in den abgelaufenen Jahren.
* @nicht-modelliert 10008147/p669/abs6/satz1: Weitergeltung des früheren § 256 für am 31. Dezember 2013 laufende befristete Pensionen bis zum Ablauf der Befristung: § 256 Abs 1 der alten Fassung befristet jeweils auf längstens 24 Monate, sodass diese Befristungen abgelaufen sind (auch eine vom Gericht für insgesamt 48 Monate befristete, RS0130559); für vor 1964 Geborene gilt § 256 ohnehin nach Abs 5.
* @nicht-modelliert 10008147/p669/abs6/satz2: Anmerkung zum aufgehobenen Abs 7.
* @nicht-modelliert 10008147/p695/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten der 86. Novelle.
* @nicht-modelliert 10008147/p695/abs1/z1: Inkrafttreten mit 1. Jänner 2016.
* @nicht-modelliert 10008147/p695/abs1/z2: Rückwirkendes Inkrafttreten von § 28 Z 2 lit i mit 1. Jänner 2011; betrifft die Trägerorganisation.
* @nicht-modelliert 10008147/p695/abs1/z3: Rückwirkendes Inkrafttreten von § 97 Abs 3 mit 1. Juni 2012.
* @nicht-modelliert 10008147/p695/abs1/z4: Rückwirkendes Inkrafttreten von § 71 Abs 2 und 2a mit 1. Jänner 2015.
* @nicht-modelliert 10008147/p695/abs2: Außerkrafttreten von §§ 447 Abs 3 und 472 Abs 2 Z 2 mit Ablauf 2015.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 256 aF, §§ 658, 669, 695 ASVG, OGH RS0085134, RS0085389 | `asvg_weitergewaehrung_altrecht`, `asvg_erstattung_nur_nicht_beruecksichtigt`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.UebergangPension658

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Befristete Pension wegen geminderter Arbeitsfähigkeit nach dem Recht vor 2014 (§ 669 Abs 5 ASVG mit § 256 aF) -/

/-- § 669 Abs 5 mit § 256 Abs 1 Satz 2 der Fassung bis 2013: Ist die befristete Invaliditäts-, Berufsunfähigkeits-,
    Knappschaftsvoll- oder Knappschaftspension weiter zuzuerkennen? `none`, wenn das alte Recht nicht gilt (ab 1964 Geborene).
    `befristungsEnde`: letzter Tag der Befristung; `antrag`: Tag des Antrags; `weiterGemindert`: besteht nach Ablauf die
    Invalidität, Berufs- oder Dienstunfähigkeit weiter (RS0085134: neu zu prüfen).
    @key 10008147/p669/abs5 -/
def weitergewaehrung (geburtstag befristungsEnde antrag : Datum) (weiterGemindert : Wertung) : Option Wertung :=
  match Rehabilitationsgeld143a.neuesRecht geburtstag with
  | ja => none
  | nein => some (Knappschaft275.weiterzuerkennung weiterGemindert befristungsEnde antrag)
  | .offen => some .offen

/-- Ende der Befristung am 30. Juni 2026: drei Monate später ist der 30. September. Endet die Befristung am 30. November 2025, ist
    drei Monate später Samstag, der 28. Februar 2026: ob die Frist auf Montag, den 2. März, rückt, ist offen. -/
theorem asvg_weitergewaehrung_altrecht :
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ ja = some ja ∧
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 10, 1⟩ ja = some nein ∧
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ nein = some nein ∧
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ offen = some offen ∧
    weitergewaehrung ⟨1964, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ ja = some offen ∧
    weitergewaehrung ⟨1964, 1, 2⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ ja = none ∧
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ ja = some ja ∧
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2025, 11, 30⟩ ⟨2026, 3, 2⟩ ja = some offen ∧
    weitergewaehrung ⟨1963, 5, 1⟩ ⟨2025, 11, 30⟩ ⟨2026, 3, 3⟩ ja = some nein := by decide +kernel

/-! ## § 658 Abs 7 bis 9 ASVG: die Rechtslage von 2010 -/

/-- § 658 Abs 7: Gilt die Rechtslage vom 31. Dezember 2010 weiter? Nur für Personen mit Anspruch auf eine besondere Pension nach
    § 254 Abs 2, § 271 Abs 2 oder § 279 Abs 2 alter Fassung (`anspruchBesondere`) und Stichtag vor dem 1. Jänner 2011.
    @key 10008147/p658/abs7 -/
def rechtslage2010Abs7 (anspruchBesondere : Bool) (stichtag : Datum) : Bool :=
  anspruchBesondere && stichtag.lt ⟨2011, 1, 1⟩

theorem asvg_besondere_pension_stichtag :
    rechtslage2010Abs7 true ⟨2010, 12, 31⟩ = true ∧ rechtslage2010Abs7 true ⟨2011, 1, 1⟩ = false ∧
    rechtslage2010Abs7 false ⟨2010, 12, 31⟩ = false := by decide

/-- § 658 Abs 8: Gilt für die vorzeitige Alterspension für Langzeitversicherte noch § 607 Abs 12 in der Fassung von 2010?
    `erfuelltAm`: erster Tag, an dem alle Voraussetzungen erfüllt waren.
    @key 10008147/p658/abs8 -/
def fassung2010Par607 (erfuelltAm : Datum) : Bool := erfuelltAm.le ⟨2010, 12, 31⟩

theorem asvg_langzeit_stichtag2010 :
    fassung2010Par607 ⟨2010, 12, 31⟩ = true ∧ fassung2010Par607 ⟨2011, 1, 1⟩ = false := by decide

/-- Ein nachgekaufter Monat nach § 607 Abs 12 erster Satz fünfter Teilstrich (Ersatzzeit nach § 116 Abs 1 Z 1 GSVG oder § 107 Abs 1
    Z 1 BSVG). -/
structure Nachkauf where
  /-- Entrichteter Beitrag in Cent. -/
  beitragCent : Nat
  /-- Aufwertungsfaktor (§ 108 Abs 4) zum Stichtag der zuerkannten Leistung, in Tausendsteln. -/
  faktorTausendstel : Nat
  /-- Zählt der Monat als Beitragsmonat? -/
  beruecksichtigt : Bool
  deriving DecidableEq, Repr

/-- § 658 Abs 9 Satz 1 und 4: die Monate, deren Beiträge zu erstatten sind und deren Ansprüche damit erlöschen.
    @key 10008147/p658/abs9/satz1
    @key 10008147/p658/abs9/satz4 -/
def zuErstatten (monate : List Nachkauf) : List Nachkauf := monate.filter (fun m => !m.beruecksichtigt)

/-- § 658 Abs 9 Satz 3: Höhe der Erstattung, aufgewertet, in Tausendstel Cent (nicht gerundet).
    @key 10008147/p658/abs9/satz3 -/
def erstattungTausendstelCent (monate : List Nachkauf) : Nat :=
  (zuErstatten monate).foldl (fun s m => s + m.beitragCent * m.faktorTausendstel) 0

/-- § 658 Abs 9 Satz 2: Bis zu diesem Tag ist von Amts wegen zu erstatten: ein Jahr nach Eintritt der Rechtskraft der
    Zuerkennung.
    @key 10008147/p658/abs9/satz2 -/
def erstattungBis (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 1

theorem asvg_erstattung_nur_nicht_beruecksichtigt :
    erstattungTausendstelCent [⟨10000, 1500, false⟩, ⟨10000, 1500, true⟩] = 15000000 ∧
    erstattungTausendstelCent [⟨10000, 1500, true⟩] = 0 ∧
    (zuErstatten [⟨10000, 1500, false⟩, ⟨20000, 1200, true⟩]).length = 1 ∧
    erstattungBis ⟨2026, 3, 4⟩ = ⟨2027, 3, 4⟩ := by decide

/-! ## § 669 Abs 8 ASVG -/

/-- § 669 Abs 8: Ist § 25 Abs 3 APG (verringerte Abschläge bei Jahrgängen vor 1959 mit Langzeitversichertenpension) schon wegen
    des Stichtags ausgeschlossen? Er ist nur bei Stichtag nach dem 31. Dezember 2013 anzuwenden; ob er dann anzuwenden ist, hängt von
    seinen eigenen Voraussetzungen ab.
    @key 10008147/p669/abs8 -/
def apg25Abs3Ausgeschlossen (stichtag : Datum) : Bool := stichtag.le ⟨2013, 12, 31⟩

theorem asvg_apg25abs3_stichtag :
    apg25Abs3Ausgeschlossen ⟨2013, 12, 31⟩ = true ∧ apg25Abs3Ausgeschlossen ⟨2014, 1, 1⟩ = false := by decide

/-! ## § 695 Abs 3 ASVG: Neufestsetzung des Rehabilitationsgeldes -/

/-- § 695 Abs 3: Neu festzusetzender Betrag (rückwirkend mit Zuerkennung, von Amts wegen), oder `none`, wenn nicht neu festzusetzen
    ist. Voraussetzung: bis 31. Dezember 2015 zuerkannt, für die Berechnung wurde ausschließlich eine Erwerbstätigkeit mit bloßer
    Teilversicherung in der Unfallversicherung berücksichtigt (`nurUvTeilversicherung`), und der bisherige Betrag ist niedriger als
    der nach § 143a Abs 2 in der Fassung von 2015 (`neuCent`).
    @key 10008147/p695/abs3 -/
def rehageldNeufestsetzung (zuerkannt : Datum) (nurUvTeilversicherung : Bool) (bisherCent neuCent : Nat) : Option Nat :=
  if zuerkannt.le ⟨2015, 12, 31⟩ && nurUvTeilversicherung && decide (bisherCent < neuCent) then some neuCent else none

theorem asvg_rehageld_neufestsetzung :
    rehageldNeufestsetzung ⟨2015, 12, 31⟩ true 80000 90000 = some 90000 ∧
    rehageldNeufestsetzung ⟨2016, 1, 1⟩ true 80000 90000 = none ∧
    rehageldNeufestsetzung ⟨2015, 12, 31⟩ false 80000 90000 = none ∧
    rehageldNeufestsetzung ⟨2015, 12, 31⟩ true 90000 90000 = none := by decide

end AustrianLawLean.ASVG.UebergangPension658

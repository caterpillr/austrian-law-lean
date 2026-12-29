import AustrianLawLean.Grundlagen.Fristende

/-!
# Politische-Werbung-Gesetz: Strafrahmen, Zeitpunkt des Inkrafttretens und Zuschüsse (§§ 6, 8, 11 PolWerbG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20013159), CC BY 4.0. Dokumentnummern der zitierten
Bestimmungen: § 6 (`NOR40277390`), § 8 (`NOR40277392`), § 11 (`NOR40277395`). Das Gesetz führt die Verordnung (EU) 2024/900
durch; deren Pflichten selbst sind nicht formalisiert (siehe Nicht modelliert). Die Verordnung wird nur über das Gesetz zitiert.

Zitate (Wortlaut der geltenden Fassung, gekürzt mit „[…]“):

* **§ 6 Abs 1 PolWerbG (Anbieter, Schluss):** „[…] begeht eine Verwaltungsübertretung und ist bei fahrlässiger Begehung mit einer
  Geldstrafe bis zu 20 000 Euro, bei vorsätzlicher Begehung mit einer Geldstrafe bis zu 50 000 Euro zu bestrafen.“
* **§ 6 Abs 2 PolWerbG (Sponsor, Schluss):** „[…] begeht eine Verwaltungsübertretung und ist bei fahrlässiger Begehung mit einer
  Geldstrafe bis zu 50 000 Euro, bei vorsätzlicher Begehung mit einer Geldstrafe bis zu 100 000 Euro zu bestrafen.“
* **§ 6 Abs 5 PolWerbG (Anbieter, Z 1 und 2):** „[…] begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu
  100 000 Euro zu bestrafen.“
* **§ 6 Abs 6 PolWerbG (Herausgeber, Schluss):** „[…] begeht eine Verwaltungsübertretung und ist in den Fällen nach Z 1 mit einer
  Geldstrafe bis zu 100 000 Euro, in den Fällen der Z 2 und 3 mit einer Geldstrafe bis zu 500 000 Euro zu bestrafen.“
* **§ 6 Abs 8 PolWerbG:** „Die nach dieser Bestimmung verhängten Geldstrafen fließen dem Bund zu. Insgesamt ist der RTR-GmbH jährlich
  ein Drittel der Summe der verhängten Geldstrafen als finanzieller Beitrag zur Erfüllung der in diesem Bundesgesetz vorgesehenen
  Aufgaben zu überweisen.“
* **§ 8 Abs 1 PolWerbG:** „[…] Der KommAustria sind für die Gewährung von Zuschüssen an Einrichtungen der Selbstkontrolle […]
  vom Bund jährlich per 31. Jänner 25 000 Euro zu überweisen.“
* **§ 8 Abs 4 PolWerbG:** „Die Einrichtungen der Selbstkontrolle berichten der KommAustria jährlich bis 31. März des Folgejahres
  über die Wirksamkeit der Regelungen der Verhaltensrichtlinien […]“
* **§ 11 Abs 1 PolWerbG:** „Die §§ 1 bis 5 und 7 bis 10 Abs. 1 samt Überschriften treten mit 1. Mai 2026 in Kraft. § 6 samt
  Überschrift tritt mit 15. Mai 2026 in Kraft und findet auf Sachverhalte Anwendung, die sich nach dem 31. Mai 2026 ereignen.“

Rechtsprechung: Die Abfrage nach dem Titel „Politische-Werbung-Gesetz“ (Vwgh, Lvwg, Vfgh; 29. Dezember 2026) ergab keine
Rechtssätze. Justiz und Entscheidungstexte sind nicht abgefragt.

## Geltungsbeginn

Das Gesetz gilt in der Fassung vom 29. Dezember 2026 seit 1. Mai 2026 (§ 6 seit 15. Mai 2026, nur für Sachverhalte nach dem
31. Mai 2026). Vor diesen Daten gibt es für die hier gerechneten Bestimmungen keine Fassung; das Modell verlangt deshalb keinen
Stichtag außer dem Ereignisdatum des § 6 und dem Berichtsjahr.

Die Fristenunterbrechung des Frühjahrs 2020 (22. März bis 30. April 2020) betrifft keine Frist dieses Gesetzes: Es gilt
erst seit 2026.

## Fristenden

Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist offen, ob er sich auf den nächsten Werktag verschiebt
(§ 903 ABGB, Art 5 EuFrÜb bzw. § 33 Abs 2 AVG): bis zum rechnerischen Tag `ja`, nach dem verschobenen `nein`, dazwischen
`offen`.

## Befunde

* `zeitpunkt_6_grenzen`: § 6 gilt nur für Sachverhalte, die sich nach dem 31. Mai 2026 ereignen. Ein Ereignis am 31. Mai 2026
  fällt nicht darunter, auch wenn die Vorschrift am 15. Mai in Kraft getreten ist. Ob ein späterer Verstoß (Archiv, Aufbewahrung)
  an einer früher erschienenen Anzeige ein eigenes Ereignis ist, ist nicht geregelt und nicht gerechnet.

## Nicht modelliert

* Die Pflichten der Verordnung (EU) 2024/900 (Art 5 bis 21: Kennzeichnung, Transparenzbekanntmachung, Meldeverfahren,
  Targeting-Verbote): nur die Verweise der Strafnormen. Ob eine Anzeige diese Pflichten verletzt, ist nicht geprüft.
* § 2 (Zuständigkeit KommAustria, RTR-GmbH), § 3 (Behördenkooperation), § 4 (Datenverarbeitung und Speicherdauer: sieben Jahre
  nach der letzten Verarbeitung), § 5 (Berichterstattung), § 7 (Verfahren der Datenschutzbehörde): Organisation oder Datenschutz,
  keine Rechenregel für den Alltag.
* § 6 Abs 7 (Bemessung der Geldstrafe nach Art 25 der Verordnung): Ermessen, nicht gerechnet. Die Höchstbeträge sind Grenzen, nicht
  Regelbeträge.
* § 6 Abs 1 bis 6: Die Frage, ob eine konkrete Handlung einen Tatbestand erfüllt, ist eine Tatfrage (Eingabe) und keine Rechenregel.
  Die Funktionen rechnen nur den Strafrahmen zu einer gegebenen Gruppe und Vorsatzform.
* VStG §§ 22 (Zusammentreffen) und 31 (Verjährung) berühren die Strafen; sie sind nicht gerechnet.
* § 6 Abs 8 Satz 2 wird als Teilbetrag gerechnet; ob die Summe der Geldstrafen eines Jahres schon feststeht, ist eine Tatsache.
* § 8 Abs 2 und 3 (Verhaltensrichtlinien und Anerkennung der Selbstkontrolle): Wertung und Verwaltung.

## Stellen ohne Rechenregel

@nicht-modelliert 20013159/p6/abs4: Tatbestände und Bemessung nach der EU-Verordnung: Wertungen
@nicht-modelliert 20013159/p6/abs7: Tatbestände und Bemessung nach der EU-Verordnung: Wertungen
@nicht-modelliert 20013159/p8/abs2: Verhaltensrichtlinien der Selbstkontrolle
@nicht-modelliert 20013159/p8/abs3: Verhaltensrichtlinien der Selbstkontrolle
-/
-- Modultabelle: §§ 6, 8 und 11 PolWerbG | `zeitpunkt_6_grenzen`, `bericht_grenzen_polwerbg`, `zuschuss_grenzen`, `inkraft_grenzen_polwerbg`

namespace AustrianLawLean.PolWerbG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Die Gruppen von Täterinnen und Tätern des § 6, nach dem Absatz, in dem ihr Verstoß steht. -/
inductive Taeter where
  /-- § 6 Abs 1: Anbieter politischer Werbedienstleistungen (Verstöße gegen die Verordnung). -/
  | anbieterAbs1
  /-- § 6 Abs 2: Sponsor. -/
  | sponsorAbs2
  /-- § 6 Abs 3: Herausgeber politischer Werbung (Transparenzbekanntmachung, Meldeverfahren). -/
  | herausgeberAbs3
  /-- § 6 Abs 4: Verantwortlicher nach Art 3 Z 14 der Verordnung (kostenlose Informationen). -/
  | verantwortlichAbs4
  /-- § 6 Abs 5: Anbieter, der für eine nicht genannte Person oder mit verbotenen Vertragsbedingungen arbeitet. -/
  | anbieterAbs5
  /-- § 6 Abs 6 Z 1: Herausgeber, der eine unrichtige Anzeige weiter bereitstellt. -/
  | herausgeberAbs6Z1
  /-- § 6 Abs 6 Z 2 und 3: sehr große Online-Plattform oder Suchmaschine (Archiv, Meldeverfahren). -/
  | plattformAbs6Z23
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro (§ 6). `vorsaetzlich` wirkt nur dort, wo der Text zwischen Vorsatz und Fahrlässigkeit
unterscheidet (Abs 1, 2, 3, 4); bei Abs 5, 6 Z 1 und Z 2/3 gibt es nur einen Höchstbetrag.
@key 20013159/p6/abs1, 20013159/p6/abs2, 20013159/p6/abs3, 20013159/p6/abs5, 20013159/p6/abs6 -/
def hoechstbetragEuro (t : Taeter) (vorsaetzlich : Bool) : Nat :=
  match t with
  | Taeter.anbieterAbs1 => if vorsaetzlich then 50000 else 20000
  | Taeter.herausgeberAbs3 => if vorsaetzlich then 50000 else 20000
  | Taeter.verantwortlichAbs4 => if vorsaetzlich then 50000 else 20000
  | Taeter.sponsorAbs2 => if vorsaetzlich then 100000 else 50000
  | Taeter.anbieterAbs5 => 100000
  | Taeter.herausgeberAbs6Z1 => 100000
  | Taeter.plattformAbs6Z23 => 500000

/-- Beispiele: Ein Anbieter, der fahrlässig handelt, zahlt bis 20 000 Euro; vorsätzlich bis 50 000 Euro. Ein Sponsor
bei Vorsatz bis 100 000 Euro. Ein Anbieter nach Abs 5 bis 100 000 Euro, auch bei Vorsatz. -/
example : hoechstbetragEuro Taeter.anbieterAbs1 false = 20000 ∧ hoechstbetragEuro Taeter.anbieterAbs1 true = 50000 ∧
    hoechstbetragEuro Taeter.sponsorAbs2 true = 100000 ∧ hoechstbetragEuro Taeter.anbieterAbs5 false = 100000 := by
  decide

/-- Ausgewiesen (folgt aus der Tabelle): Bei Vorsatz ist der Höchstbetrag nie niedriger als bei Fahrlässigkeit. -/
theorem vorsatz_nie_niedriger (t : Taeter) :
    hoechstbetragEuro t false ≤ hoechstbetragEuro t true := by
  cases t <;> decide

/-- Ausgewiesen (folgt aus der Tabelle): Die Plattform nach Abs 6 Z 2 und 3 ist fünfmal so hoch wie der Herausgeber nach Z 1 (500 000 gegen 100 000). -/
theorem plattform_fuenffach :
    hoechstbetragEuro Taeter.plattformAbs6Z23 false = 5 * hoechstbetragEuro Taeter.herausgeberAbs6Z1 false := by
  decide

/-- § 6 Abs 8 Satz 2: Die RTR-GmbH erhält jährlich ein Drittel der Summe der verhängten Geldstrafen. Lesart: abgerundet auf
volle Euro.
@key 20013159/p6/abs8/satz2 -/
def rtrBeitrag (summeEuro : Nat) : Nat := summeEuro / 3

/-- Ausgewiesen (folgt aus der Division): Der Beitrag ist das auf volle Euro abgerundete Drittel der Summe. -/
theorem rtr_drittel (s : Nat) : 3 * rtrBeitrag s ≤ s ∧ s < 3 * rtrBeitrag s + 3 := by
  unfold rtrBeitrag
  omega

/-- Beispiel: Summe von 300 000 Euro ergibt 100 000 Euro für die RTR-GmbH; 301 Euro ergeben 100 Euro. -/
example : rtrBeitrag 300000 = 100000 ∧ rtrBeitrag 301 = 100 := by decide

/-! ## Zeitpunkt (§ 11 Abs 1) -/

/-- § 11 Abs 1 Satz 2: § 6 findet nur auf Sachverhalte Anwendung, die sich nach dem 31. Mai 2026 ereignen. `none` für
kein gültiges Kalenderdatum.
@key 20013159/p11/abs1/satz2 -/
def strafeNachZeitpunkt (ereignis : Datum) : Option Bool :=
  if Datum.gueltig ereignis then some (Datum.lt ⟨2026, 5, 31⟩ ereignis) else none

/-- § 11 Abs 1 Satz 1: Die §§ 1 bis 5 und 7 bis 10 Abs 1 gelten ab dem 1. Mai 2026. `none` für kein gültiges
Kalenderdatum.
@key 20013159/p11/abs1/satz1 -/
def allgemeinInKraft (tag : Datum) : Option Bool :=
  if Datum.gueltig tag then some (Datum.le ⟨2026, 5, 1⟩ tag) else none

/-- Grenzen § 6: Am 31. Mai 2026 noch nicht erfasst, am 1. Juni 2026 erfasst; der 13. Monat ist keine Eingabe. -/
theorem zeitpunkt_6_grenzen :
    strafeNachZeitpunkt ⟨2026, 5, 31⟩ = some false ∧ strafeNachZeitpunkt ⟨2026, 6, 1⟩ = some true ∧
    strafeNachZeitpunkt ⟨2026, 5, 15⟩ = some false ∧ strafeNachZeitpunkt ⟨2026, 13, 40⟩ = none := by
  decide

/-- Grenzen § 11 Abs 1 Satz 1: 30. April 2026 noch nicht, 1. Mai 2026 schon. -/
theorem inkraft_grenzen_polwerbg :
    allgemeinInKraft ⟨2026, 4, 30⟩ = some false ∧ allgemeinInKraft ⟨2026, 5, 1⟩ = some true ∧
    allgemeinInKraft ⟨2026, 2, 30⟩ = none := by
  decide

/-! ## Zuschuss und Berichte (§ 8 Abs 1 und 4) -/

/-- § 8 Abs 1: jährlich 25 000 Euro des Bundes an die KommAustria, in Euro. -/
def zuschussSelbstkontrolleEuro : Nat := 25000

/-- § 8 Abs 1: Sind die 25 000 Euro des Jahres `jahr` am Tag `tag` rechtzeitig überwiesen (per 31. Jänner)? `none` vor 2027
(2026 ist das Gesetz erst seit 1. Mai in Kraft; was für 2026 gilt, sagt der Text nicht).
@key 20013159/p8/abs1/satz1 -/
def zuschussRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if jahr < 2027 then none else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 1, 31⟩ tag)

/-- Grenzen: Der 31. Jänner 2027 ist ein Sonntag. -/
theorem zuschuss_grenzen :
    zuschussRechtzeitig 2027 ⟨2027, 1, 31⟩ = some .ja ∧ zuschussRechtzeitig 2027 ⟨2027, 2, 1⟩ = some .offen ∧
    zuschussRechtzeitig 2027 ⟨2027, 2, 2⟩ = some .nein ∧ zuschussRechtzeitig 2026 ⟨2026, 1, 31⟩ = none := by
  decide +kernel

/-- § 8 Abs 4: Bericht über das Jahr `jahr` bis 31. März des Folgejahres. Anders als ein Förderansuchen ist der Bericht eine
Pflicht ohne eigenes Verfahren; ob das Ende rückt, ist deshalb `offen` geführt (Lesart). `none` für Jahre vor 2026 (noch kein Gesetz).
@key 20013159/p8/abs4 -/
def berichtFristgerecht (jahr : Nat) (tag : Datum) : Option Wertung :=
  if jahr < 2026 then none else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 3, 31⟩ tag)

/-- Grenzen: über 2026 ist der 31. März 2027 ein Mittwoch; über 2028 ist der 31. März 2029 ein Samstag (bis zum nächsten
Werktag, dem 3. April nach Ostern, `offen`). -/
theorem bericht_grenzen_polwerbg :
    berichtFristgerecht 2026 ⟨2027, 3, 31⟩ = some .ja ∧ berichtFristgerecht 2026 ⟨2027, 4, 1⟩ = some .nein ∧
    berichtFristgerecht 2028 ⟨2029, 4, 3⟩ = some .offen ∧ berichtFristgerecht 2028 ⟨2029, 4, 4⟩ = some .nein ∧
    berichtFristgerecht 2025 ⟨2026, 3, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.PolWerbG.Strafen

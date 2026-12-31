import AustrianLawLean.GSVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum

/-!
# GSVG: wer pflichtversichert ist (§§ 1a, 2, 3)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 1 (`NOR12113533`), § 1a
(`NOR40060125`), § 1b (`NOR40060126`), § 1c (`NOR40229975`), § 2 (`NOR40264392`), § 3 (`NOR40210874`), § 276 (`NOR40027146`, nur Abs 4). BGBl. I Nr. 147/2026
(kundgemacht am 29. Dezember 2026) ändert diese Paragraphen nicht.

Zitate:
* **§ 2 Abs 1 Z 1 bis 3 GSVG:** „die Mitglieder der Kammern der gewerblichen Wirtschaft“; die Gesellschafter einer offenen
  Gesellschaft und die unbeschränkt haftenden Gesellschafter einer Kommanditgesellschaft, „sofern diese Gesellschaften Mitglieder
  einer der in Z 1 bezeichneten Kammern sind“; die zu Geschäftsführern bestellten Gesellschafter einer GmbH oder Flexiblen
  Kapitalgesellschaft als Kammermitglied, die nicht bereits als Geschäftsführer nach dem ASVG versichert sind.
* **§ 2 Abs 1 Z 4 Satz 1 GSVG:** „wenn auf Grund dieser betrieblichen Tätigkeit nicht bereits Pflichtversicherung nach diesem
  Bundesgesetz oder einem anderen Bundesgesetz in dem (den) entsprechenden Versicherungszweig(en) eingetreten ist.“
* **§ 2 Abs 2 GSVG:** „nur, wenn sie das 15. Lebensjahr vollendet haben.“
* **§ 3 Abs 3 Z 4 GSVG:** „in den ersten 48 Kalendermonaten nach der Geburt oder im Fall einer Mehrlingsgeburt ihre Kinder in
  den ersten 60 Kalendermonaten nach der Geburt tatsächlich und überwiegend“.
* **§ 3 Abs 4 GSVG:** „Abs. 3 Z 1, 2 und 4 ist nicht auf Personen in einem pensionsversicherungsfreien Dienstverhältnis
  (§ 308 Abs. 2 ASVG) anzuwenden“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "GSVG §2" --gericht Vwgh` (408 Treffer, die ersten 100 Überschriften gesehen) und `"GSVG §3"`
(25 Treffer, 20 gelesen).
* VwGH 3. 9. 2026, Ra 2025/08/0025 (ECLI:AT:VWGH:2026:RA2025080025.L04): Der Tatbestand nach § 2 Abs 1 Z 4 sei subsidiär; er
  sei erfüllt, soweit auf Grund der betrieblichen Tätigkeit nicht bereits eine Pflichtversicherung in den entsprechenden
  Versicherungszweigen eingetreten ist.

## Spannungen

Keine zu diesen Paragraphen belegt.

## Befunde

* **Ein Kommanditist wird nicht als Gesellschafter nach Z 2 versichert (`kommanditist_nicht_z2`):** Z 2 nennt nur die
  offene Gesellschaft und die unbeschränkt haftenden Gesellschafter einer Kommanditgesellschaft. Ob Z 4 greift, ist eine eigene Frage.
* **Die Pensionsversicherung beginnt erst mit 15 Jahren (`pensionsversicherung_erst_ab_15`).**
* **Kindererziehung zählt 48, bei Mehrlingen 60 Kalendermonate (`erziehung_grenzen`).**

## Annahmen

(1) Die Funktionen bilden je einen Tatbestand ab; die Ausnahmen der §§ 4 und 5 stehen in `GSVG.Ausnahmen`. (2) Bei
§ 3 Abs 3 ist der Monat als laufende Zahl ab dem Monat nach der Geburt gezählt (Monat 1). (3) Sätze zum Zeitpunkt der
Geltung: die Funktionen gelten für die am 31. Dezember 2026 geltende Fassung; frühere Tage werden nicht beurteilt.

## Mutationstest

`tools/mutiere.py`: 95 Mutanten, 93 gültig. Fünf Überlebende des ersten Laufs: zwei an der Untergrenze des ersten
Erziehungsmonats (seither durch ein Beispiel gebunden), drei an der Grenze des 1. Jänner 2005 in `ausgeschlossenNachAbs4`.
Diese drei sind gleichwertig, weil ab 1. Jänner 2005 schon die zweite Alternative (Aufnahme nach dem 31. Dezember 2004)
greift.

## Nicht modelliert

* Die Beurteilung von Kammermitgliedschaft, Einkunftsart und betrieblicher Tätigkeit selbst (Eingaben).
* Die Beitragsgrundlage (`GSVG.Beitragsgrundlage`) und Beiträge (`GSVG.Beitrag`).

@nicht-modelliert p1/t1: Geltungsbereich; die Versicherung begründen erst die §§ 2 und 3, die hier gerechnet werden
@nicht-modelliert p1b/t1/satz1: Auslegungsregel zur Sprache ohne eigene Rechtsfolge
@nicht-modelliert p1b/t1/satz2: Anwendungsregel zur Sprachform ohne eigene Rechtsfolge
@nicht-modelliert p1c/t1/satz1: Hinweis auf umgesetzte Richtlinien, die Regeln selbst stehen in anderen Paragraphen
@nicht-modelliert p1c/z1: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z2: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z3: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z4: Hinweis auf eine umgesetzte Richtlinie ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert p1c/z5: Verweis auf § 3b ASVG ohne eigene Rechtsfolge in diesem Paragraphen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a, 2, 3 GSVG, VwGH Ra 2025/08/0025 | `kommanditist_nicht_z2`, `pensionsversicherung_erst_ab_15`, `erziehung_grenzen`, `apg_stichtage`

namespace AustrianLawLean.GSVG.Pflicht

open AustrianLawLean.Grundlagen (Datum)

/-- § 1a: Gilt für das Leistungsrecht der Pensionsversicherung der Vorbehalt des APG? Entweder erstmals nach dem
    31. Dezember 2004 pensionsversichert, oder nach dem 31. Dezember 1954 geboren und bis Ende 2004 mindestens ein
    Versicherungsmonat erworben. `false` heißt: keiner der beiden Tatbestände des § 1a.
    @key p1a/abs1, p1a/abs2 -/
def apgVorbehalt (erstmalsPensionsversichert geburt : Datum) (monateBisEnde2004 : Nat) : Bool :=
  Datum.lt ⟨2004, 12, 31⟩ erstmalsPensionsversichert ||
    (Datum.lt ⟨1954, 12, 31⟩ geburt && decide (1 ≤ monateBisEnde2004))

/-- Gesellschaftsrechtliche Stellung. -/
inductive Stellung where
  /-- Gesellschafter einer offenen Gesellschaft. -/
  | ogGesellschafter
  /-- Unbeschränkt haftender Gesellschafter einer Kommanditgesellschaft. -/
  | komplementaer
  /-- Kommanditist. -/
  | kommanditist
  /-- Zum Geschäftsführer bestellter Gesellschafter einer GmbH oder Flexiblen Kapitalgesellschaft. -/
  | gfGesellschafter
  /-- Keine dieser Stellungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 2 Abs 1 Z 1 bis 3. -/
structure Gewerblich where
  /-- Die Person ist Mitglied einer Kammer der gewerblichen Wirtschaft (Z 1). -/
  kammermitglied : Bool
  /-- Ihre Stellung in einer Gesellschaft. -/
  stellung : Stellung
  /-- Die Gesellschaft ist Mitglied einer Kammer der gewerblichen Wirtschaft. -/
  gesellschaftKammermitglied : Bool
  /-- Sie unterliegt als Geschäftsführer auf Grund der Beschäftigung der Teilversicherung in der Unfallversicherung oder der
      Pflichtversicherung in der Pensionsversicherung nach dem ASVG. -/
  asvgAlsGeschaeftsfuehrer : Bool
  /-- Sie hat auf Grund dieser Pflichtversicherung Anspruch auf Kranken- oder Wochengeld (auch ruhend), Anstaltspflege,
      Unterbringung in Kurheim oder Sonderkrankenanstalt oder Ersatz der Pflegegebühren. -/
  asvgLeistungsanspruch : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 1: Kammermitglieder.
    @key p2/abs1/satz1, p2/abs1/z1 -/
def z1 (s : Gewerblich) : Bool := s.kammermitglied

/-- § 2 Abs 1 Z 2: Gesellschafter einer OG und unbeschränkt haftende Gesellschafter einer KG, wenn die Gesellschaft
    Kammermitglied ist.
    @key p2/abs1/z2 -/
def z2 (s : Gewerblich) : Bool :=
  (decide (s.stellung = .ogGesellschafter) || decide (s.stellung = .komplementaer)) && s.gesellschaftKammermitglied

/-- § 2 Abs 1 Z 3: Geschäftsführende Gesellschafter einer GmbH oder FlexCo mit Kammermitgliedschaft, soweit nicht schon
    über die Beschäftigung nach dem ASVG erfasst.
    @key p2/abs1/z3 -/
def z3 (s : Gewerblich) : Bool :=
  decide (s.stellung = .gfGesellschafter) && s.gesellschaftKammermitglied && !s.asvgAlsGeschaeftsfuehrer &&
    !s.asvgLeistungsanspruch

/-- Sachverhalt zu § 2 Abs 1 Z 4 (Neue Selbständige). -/
structure Neu where
  /-- Die Person ist selbständig erwerbstätig auf Grund einer betrieblichen Tätigkeit. -/
  betrieblich : Bool
  /-- Sie erzielt Einkünfte nach § 22 Z 1 bis 3 und 5 oder § 23 EStG 1988. -/
  einkunftsartNachEstg : Bool
  /-- Auf Grund dieser Tätigkeit ist in dem Versicherungszweig schon eine Pflichtversicherung (GSVG oder anderes
      Bundesgesetz) eingetreten. -/
  schonVersichert : Bool
  /-- Beruht die Tätigkeit auf der Stellung als Kommanditist: Tag, an dem das Gesellschaftsverhältnis begründet wurde; sonst
      `none` (§ 276 Abs 4). -/
  kommanditistBegruendet : Option Datum
  deriving DecidableEq, Repr

/-- § 276 Abs 4: Kommanditist, dessen Gesellschaftsverhältnis nicht nach dem 30. Juni 1998 begründet wurde: § 2 Abs 1 Z 4
    erfasst ihn nicht.
    @key p276/abs4 -/
def kommanditistAlt (begruendet : Datum) : Bool := begruendet.le ⟨1998, 6, 30⟩

/-- § 2 Abs 1 Z 4 Satz 1: Tatbestand der Neuen Selbständigen (ohne Versicherungsgrenze, die § 4 Abs 1 Z 5 bringt). Kommanditisten
    mit altem Gesellschaftsverhältnis sind nicht erfasst (`kommanditistAlt`, § 276 Abs 4).
    @key p2/abs1/z4/satz1 -/
def z4 (n : Neu) : Bool :=
  n.betrieblich && n.einkunftsartNachEstg && !n.schonVersichert && !n.kommanditistBegruendet.any kommanditistAlt

/-- Wird die Pflichtversicherung nach Z 4 sofort oder erst im Nachhinein festgestellt? -/
inductive Feststellung where
  /-- Ein Einkommensteuerbescheid oder sonstiger maßgeblicher Einkommensnachweis liegt vor, oder die Person hat erklärt, die
      Versicherungsgrenze zu überschreiten. -/
  | festzustellen
  /-- Erst nach Vorliegen des Bescheides oder Nachweises im Nachhinein. -/
  | imNachhinein
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 4 Satz 2 und 3.
    @key p2/abs1/z4/satz2, p2/abs1/z4/satz3 -/
def feststellung (einkommensnachweis erklaert : Bool) : Feststellung :=
  if einkommensnachweis || erklaert then .festzustellen else .imNachhinein

/-- § 2 Abs 2: Pensionsversicherung ab vollendetem 15. Lebensjahr.
    @key p2/abs2 -/
def pensionsversicherungAlter (alter : Nat) : Bool := Beitragsgrundlage.pvPflicht alter

/-- Die Tätigkeiten des § 2 Abs 3. -/
inductive Nebentaetigkeit where
  /-- lit a: Verschleiß von Zeitungen und Zeitschriften. -/
  | zeitungen
  /-- lit b: Verschleiß von Postwertzeichen, Stempel- und Gerichtskostenmarken. -/
  | marken
  /-- lit c: Verschleiß von Fahrscheinen öffentlicher Verkehrseinrichtungen. -/
  | fahrscheine
  /-- lit d: Vertrieb von Spielanteilen der Lotterien. -/
  | lotterie
  /-- lit e: Betrieb einer Lotto-Toto-Annahmestelle. -/
  | lottoToto
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Für eine Person, die bereits nach § 2 pflichtversichert ist, erstreckt sich die Pflichtversicherung in Kranken-
    und Pensionsversicherung auf jede dieser Tätigkeiten. `none`: Die Frage nach der Erstreckung stellt sich nicht, weil keine
    Pflichtversicherung besteht.
    @key p2/abs3/satz1, p2/abs3/lita, p2/abs3/litb, p2/abs3/litc, p2/abs3/litd, p2/abs3/lite, p2/abs3/s1 -/
def erstrecktSichAuf (pflichtversichert : Bool) (_taetigkeit : Nebentaetigkeit) : Option Bool :=
  if pflichtversichert then some true else none

/-! ## § 3: Teilversicherung in der Krankenversicherung -/

/-- Wer nach § 3 Abs 1 in der Krankenversicherung pflichtversichert sein kann. -/
inductive KvFall where
  /-- Z 1: Bezieher einer Pension (Übergangspension) oder von Übergangsgeld; `andersVersichert`: versichert nach Abs 2 oder
      § 4 Abs 1 Z 8 ASVG. -/
  | pension (andersVersichert inlandsaufenthalt : Bool)
  /-- Z 2: Person nach § 2 Abs 1 Z 4 dritter Satz, die die Krankenversicherung ausdrücklich beantragt. -/
  | antrag (dritterSatz beantragt : Bool)
  /-- Z 3: Bezieher von Kinderbetreuungsgeld, SVS zuständig. -/
  | kinderbetreuungsgeld (svsZustaendig : Bool)
  /-- Z 4: Bezieher des Familienzeitbonus, SVS zuständig. -/
  | familienzeitbonus (svsZustaendig : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Teilversicherung in der Krankenversicherung. Die Ausnahmen des § 4 Abs 2 für Pensionsbezieher sind hier
    nicht enthalten (`GSVG.Ausnahmen`).
    @key p3/abs1/satz1, p3/abs1/z1, p3/abs1/z2, p3/abs1/z3, p3/abs1/z4 -/
def kvTeil : KvFall → Bool
  | .pension anders inland => !anders && inland
  | .antrag dritterSatz beantragt => dritterSatz && beantragt
  | .kinderbetreuungsgeld svs => svs
  | .familienzeitbonus svs => svs

/-- § 3 Abs 2 und 5: Rehabilitationsausbildung nach § 161 steht den Pflichtversicherten gleich (Kranken- bzw.
    Pensionsversicherung), wenn sie nicht auf einem Dienst- oder Lehrverhältnis beruht. `schonVersichert`: Pflichtversicherung
    nach § 2 Abs 1 und 2 (bei Abs 2 auch nach § 8 Abs 1 Z 1 lit d und Z 4 lit a bis c ASVG). `false`: Abs 2 bzw. 5 greifen nicht.
    @key p3/abs2, p3/abs5 -/
def rehaGleichgestellt (ausbildungNach161 dienstOderLehre schonVersichert : Bool) : Bool :=
  ausbildungNach161 && !dienstOderLehre && !schonVersichert

/-! ## § 3 Abs 3: Teilversicherung in der Pensionsversicherung -/

/-- Wo die Person zuletzt pensionsversichert war. -/
inductive Zuletzt where
  /-- GSVG oder FSVG, nicht ASVG. -/
  | gsvgOderFsvg
  /-- ASVG. -/
  | asvg
  /-- Anderes Gesetz oder keine Versicherung. -/
  | sonst
  deriving DecidableEq, Repr

/-- Die Tatbestände des § 3 Abs 3. -/
inductive PvFall where
  /-- Z 1: Präsenz- oder Ausbildungsdienst nach dem Wehrgesetz 2001. -/
  | wehrdienst
  /-- Z 2: ordentlicher oder außerordentlicher Zivildienst. -/
  | zivildienst
  /-- Z 3: Übergangsgeld aus der GSVG-Pensionsversicherung; `nachAbs5`: nach § 3 Abs 5 versichert. -/
  | uebergangsgeld (nachAbs5 : Bool)
  /-- Z 3a: Wochengeld nach dem GSVG; `schonNachZ4OderP2`: nach Z 4 oder § 2 pflichtversichert. -/
  | wochengeld (schonNachZ4OderP2 : Bool)
  /-- Z 4: Kindererziehung im Inland; `monat`: laufender Kalendermonat ab dem Monat nach der Geburt. -/
  | erziehung (monat : Nat) (mehrlinge tatsaechlichUeberwiegend : Bool)
  /-- Z 5: Bezug des Familienzeitbonus. -/
  | familienzeit
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Teilversicherung in der Pensionsversicherung.
    @key p3/abs3/satz1, p3/abs3/z1/satz1, p3/abs3/z1/lita, p3/abs3/z1/litb, p3/abs3/z1/s1, p3/abs3/z2, p3/abs3/z3
    @key p3/abs3/z3a, p3/abs3/z4, p3/abs3/z5 -/
def pvTeil (zuletzt : Zuletzt) : PvFall → Bool
  | .wehrdienst => decide (zuletzt = .gsvgOderFsvg)
  | .zivildienst => decide (zuletzt = .gsvgOderFsvg)
  | .uebergangsgeld nachAbs5 => !nachAbs5
  | .wochengeld schon => !schon
  | .erziehung monat mehrlinge ueberwiegend =>
      decide (zuletzt = .gsvgOderFsvg) && ueberwiegend && decide (1 ≤ monat) &&
        decide (monat ≤ (if mehrlinge then 60 else 48))
  | .familienzeit => decide (zuletzt = .gsvgOderFsvg)

/-- § 3 Abs 4: Personen in einem pensionsversicherungsfreien Dienstverhältnis (§ 308 Abs 2 ASVG), für die Abs 3 Z 1, 2 und 4
    nicht gilt.
    @key p3/abs4/satz1, p3/abs4/z1, p3/abs4/z2 -/
def ausgeschlossenNachAbs4 (pensionsfreiesDienstverhaeltnis : Bool) (geburt aufnahme : Datum) (nach136bBdg : Bool) : Bool :=
  pensionsfreiesDienstverhaeltnis &&
    ((Datum.lt ⟨1954, 12, 31⟩ geburt && Datum.lt aufnahme ⟨2005, 1, 1⟩) || Datum.lt ⟨2004, 12, 31⟩ aufnahme ||
      nach136bBdg)

/-- § 3 Abs 3 mit Abs 4: Teilversicherung, wenn Abs 4 nicht Z 1, 2 oder 4 sperrt. -/
def pvTeilNachAbs4 (zuletzt : Zuletzt) (f : PvFall) (abs4 : Bool) : Bool :=
  match f with
  | .wehrdienst | .zivildienst | .erziehung _ _ _ => !abs4 && pvTeil zuletzt f
  | _ => pvTeil zuletzt f

/-! ## Sätze -/

/-- Befund: Der Kommanditist fällt nicht unter Z 2, auch wenn die KG Kammermitglied ist; der Komplementär schon; ohne
    Kammermitgliedschaft der Gesellschaft keiner von beiden. -/
theorem kommanditist_nicht_z2 :
    z2 ⟨false, .kommanditist, true, false, false⟩ = false ∧ z2 ⟨false, .komplementaer, true, false, false⟩ = true ∧
    z2 ⟨false, .ogGesellschafter, true, false, false⟩ = true ∧ z2 ⟨false, .komplementaer, false, false, false⟩ = false := by
  decide

/-- Befund: Z 3 greift nicht, wenn die Person schon als Geschäftsführer nach dem ASVG erfasst ist oder auf Grund dessen
    Leistungsansprüche hat. -/
theorem z3_subsidiaer (s : Gewerblich) (h : s.asvgAlsGeschaeftsfuehrer = true ∨ s.asvgLeistungsanspruch = true) :
    z3 s = false := by
  unfold z3
  rcases h with h | h <;> simp [h]

/-- Befund: Ist schon eine Pflichtversicherung auf Grund derselben Tätigkeit eingetreten, greift Z 4 nicht. -/
theorem z4_subsidiaer (b e : Bool) (k : Option Datum) : z4 ⟨b, e, true, k⟩ = false := by simp [z4]

/-- § 276 Abs 4 beidseitig des 30. Juni 1998. -/
theorem z4_kommanditist :
    z4 ⟨true, true, false, some ⟨1998, 6, 30⟩⟩ = false ∧ z4 ⟨true, true, false, some ⟨1998, 7, 1⟩⟩ = true := by decide

/-- Befund: Pensionsversicherung ab 15, nicht mit 14 Jahren. -/
theorem pensionsversicherung_erst_ab_15 :
    pensionsversicherungAlter 14 = false ∧ pensionsversicherungAlter 15 = true := by decide

/-- Befund: Kindererziehung zählt 48 Kalendermonate, bei Mehrlingen 60. -/
theorem erziehung_grenzen :
    pvTeil .gsvgOderFsvg (.erziehung 48 false true) = true ∧ pvTeil .gsvgOderFsvg (.erziehung 49 false true) = false ∧
    pvTeil .gsvgOderFsvg (.erziehung 60 true true) = true ∧ pvTeil .gsvgOderFsvg (.erziehung 61 true true) = false ∧
    pvTeil .gsvgOderFsvg (.erziehung 0 false true) = false ∧ pvTeil .asvg (.erziehung 1 false true) = false := by
  decide

/-- Befund: Die Stichtage des § 1a liegen beidseitig: Versicherung ab 1. Jänner 2005 oder Geburt ab 1. Jänner 1955 mit einem
    Versicherungsmonat vor 2005. -/
theorem apg_stichtage :
    apgVorbehalt ⟨2005, 1, 1⟩ ⟨1950, 1, 1⟩ 0 = true ∧ apgVorbehalt ⟨2004, 12, 31⟩ ⟨1950, 1, 1⟩ 100 = false ∧
    apgVorbehalt ⟨2000, 1, 1⟩ ⟨1955, 1, 1⟩ 1 = true ∧ apgVorbehalt ⟨2000, 1, 1⟩ ⟨1954, 12, 31⟩ 1 = false ∧
    apgVorbehalt ⟨2000, 1, 1⟩ ⟨1955, 1, 1⟩ 0 = false := by decide

example : z1 ⟨true, .keine, false, false, false⟩ = true ∧ z3 ⟨false, .gfGesellschafter, true, false, false⟩ = true ∧
    z3 ⟨false, .gfGesellschafter, false, false, false⟩ = false ∧ z4 ⟨true, true, false, none⟩ = true ∧
    z4 ⟨false, true, false, none⟩ = false ∧ z4 ⟨true, false, false, none⟩ = false := by decide

example : feststellung false false = .imNachhinein ∧ feststellung true false = .festzustellen ∧
    feststellung false true = .festzustellen := by decide

example : erstrecktSichAuf true .zeitungen = some true ∧ erstrecktSichAuf false .marken = none := by decide

example : kvTeil (.pension false true) = true ∧ kvTeil (.pension true true) = false ∧ kvTeil (.pension false false) = false ∧
    kvTeil (.antrag true true) = true ∧ kvTeil (.antrag true false) = false ∧
    kvTeil (.kinderbetreuungsgeld true) = true ∧ kvTeil (.kinderbetreuungsgeld false) = false ∧
    kvTeil (.familienzeitbonus true) = true := by decide

example : rehaGleichgestellt true false false = true ∧ rehaGleichgestellt true true false = false ∧
    rehaGleichgestellt true false true = false ∧ rehaGleichgestellt false false false = false := by decide

example : pvTeil .gsvgOderFsvg .wehrdienst = true ∧ pvTeil .asvg .wehrdienst = false ∧ pvTeil .sonst .zivildienst = false ∧
    pvTeil .asvg (.uebergangsgeld false) = true ∧ pvTeil .gsvgOderFsvg (.uebergangsgeld true) = false ∧
    pvTeil .asvg (.wochengeld false) = true ∧ pvTeil .asvg (.wochengeld true) = false ∧
    pvTeil .gsvgOderFsvg .familienzeit = true := by decide

example : ausgeschlossenNachAbs4 true ⟨1955, 1, 1⟩ ⟨2004, 12, 31⟩ false = true ∧
    ausgeschlossenNachAbs4 true ⟨1954, 12, 31⟩ ⟨2004, 12, 31⟩ false = false ∧
    ausgeschlossenNachAbs4 true ⟨1950, 1, 1⟩ ⟨2005, 1, 1⟩ false = true ∧
    ausgeschlossenNachAbs4 false ⟨1990, 1, 1⟩ ⟨2010, 1, 1⟩ false = false ∧
    pvTeilNachAbs4 .gsvgOderFsvg .zivildienst true = false ∧ pvTeilNachAbs4 .gsvgOderFsvg .zivildienst false = true ∧
    pvTeilNachAbs4 .gsvgOderFsvg .familienzeit true = true := by decide

example : pvTeil .gsvgOderFsvg (.erziehung 1 false true) = true := by decide

end AustrianLawLean.GSVG.Pflicht

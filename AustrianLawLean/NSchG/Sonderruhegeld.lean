import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NSchG.Monat

/-!
# Nachtschwerarbeitsgesetz: Anspruch auf Sonderruhegeld und Feststellung (Art. X, XII NSchG)

Quelle: Nachtschwerarbeitsgesetz (NSchG), BGBl. Nr. 354/1981, Gesetzesnummer 10008502, RIS, Fassung vom 13. Dezember 2026,
CC BY 4.0. Art. X gilt in dieser Fassung seit 1. Jänner 1993 (`NOR12099779`), Art. XII seit 1. Jänner 2014 (`NOR40151927`);
kein späterer Fassungsbeginn kundgemacht (Abfrage mit `--datum 2028-01-01`).

* **Art. X Abs. 1 NSchG** (`NOR12099779`): „Anspruch auf Sonderruhegeld hat der Versicherte nach Vollendung des 57. Lebensjahres,
  die Versicherte nach Vollendung des 52. Lebensjahres, wenn 1. der Zeitraum von 360 Kalendermonaten vor dem Stichtag mindestens
  zur Hälfte mit Beitragsmonaten im Sinne der §§ 225 und 226 des Allgemeinen Sozialversicherungsgesetzes gedeckt ist, für die
  Beiträge gemäß Art. XI Abs. 3 entrichtet worden sind oder vor dem Stichtag mindestens 240 Beitragsmonate im Sinne der §§ 225 und
  226 des Allgemeinen Sozialversicherungsgesetzes vorliegen, für die Beiträge gemäß Art. XI Abs. 3 entrichtet worden sind, und
  2. am Stichtag weder eine selbständige noch eine unselbständige Erwerbstätigkeit ausgeübt wird; eine Erwerbstätigkeit, auf Grund
  derer ein Erwerbseinkommen bezogen wird, das das nach § 5 Abs. 2 lit. c des Allgemeinen Sozialversicherungsgesetzes jeweils in
  Betracht kommende Monatseinkommen nicht übersteigt, bleibt hiebei unberücksichtigt; […]“
* **Art. X Abs. 3 NSchG** (`NOR12099779`), Satz 1: „Das Sonderruhegeld gebührt in der Höhe der Invaliditätspension
  (Berufsunfähigkeitspension, Knappschaftsvollpension) nach dem Allgemeinen Sozialversicherungsgesetz, auf die am Stichtag bei
  Erfüllung aller erforderlichen Voraussetzungen Anspruch bestanden hätte.“
* **Art. XII Abs. 3 NSchG** (`NOR40151927`): „Im Verfahren über Leistungssachen darf über das Vorliegen der Voraussetzungen nach
  Art. VII Abs. 2 oder 4, einer Verordnung nach Art. VII Abs. 3 oder eines Kollektivvertrages gemäß Art. VII Abs. 6 als
  Vorfrage nicht entschieden werden. Der Versicherungsträger oder der nach dem Arbeits- und Sozialgerichtsgesetz zuständige
  Gerichtshof hat vielmehr die Einleitung des Verfahrens beim zuständigen Krankenversicherungsträger zu beantragen und das
  eigene Verfahren bis zur Rechtskraft der Entscheidung auszusetzen (zu unterbrechen).“
* **Art. XIII Abs. 6 NSchG** (`NOR40269809`), Satz 1: „Sind zur Begründung des Anspruches auf Sonderruhegeld auch vor dem 1. Juli
  1981 liegende Beitragsmonate im Sinne der §§ 225 und 226 des Allgemeinen Sozialversicherungsgesetzes heranzuziehen, so gelten
  nur jene Beitragsmonate als Beitragsmonate im Sinn des Art. XI Abs. 3, für die bei früherem Inkrafttreten dieses Bundesgesetzes
  der Nachtschwerarbeits-Beitrag zu entrichten gewesen wäre.“ (nur zitiert, nicht modelliert)

## Rechtsprechung

Abgefragt (RIS, Justiz, 13. 12. 2026): `NSchG ArtX` (ein Rechtssatz); Vwgh: keine Treffer.

* **OGH RS0115904** (10ObS334/01t u. a.; `ECLI:AT:OGH0002:2001:RS0115904`): »Die vorzeitige Alterspension bei langer
  Versicherungsdauer nach § 253b ASVG ist als „Altersrente“ im Sinne der Ausnahmebestimmung des Art 7 Abs 1 lit a der Richtlinie
  79/7/EWG […] zu qualifizieren und daher ist eine geschlechtsspezifische Festsetzung des Rentenalters grundsätzlich zulässig.
  […]« Der Rechtssatz betrifft § 253b ASVG (und BSVG), mit Art X Abs 1 und 2 NSchG als zitierten Normen; er sagt nichts zu den
  Altersgrenzen 57 und 52 des Sonderruhegeldes selbst. Das Modell stellt sie nach dem Wortlaut unterschiedlich nach
  Geschlecht (keine Aussage darüber, ob das zulässig ist).

## Befunde

* **Jede Zahl auf beiden Seiten (`anspruch_grenzen_nschg`):** Männer mit 57, Frauen mit 52 Jahren haben den Altersanspruch, mit 56
  bzw. 51 nicht; 180 Beitragsmonate in den letzten 360 Kalendermonaten genügen, 179 bei insgesamt 200 nicht; insgesamt 240 Beitragsmonate genügen,
  239 nicht; ein Erwerbseinkommen genau in Höhe der Grenze schadet nicht, ein Cent mehr schon.
* **Mehr Alter, mehr Beitragsmonate, weniger Einkommen: der Anspruch nach Abs 1 bleibt (`anspruch_monoton_nschg`):** Für jede Lage gilt:
  Hat jemand im Modell Anspruch nach Abs 1 (ohne Abs 4), so hat auch jeder mit gleichem Geschlecht, gleicher Einkommensgrenze und
  gleicher Erwerbstätigkeit Anspruch, der älter ist, mindestens so viele Beitragsmonate hat und höchstens so viel verdient.
* **Frauen nie schlechter (`frau_nie_schlechter`):** Hat ein Mann nach Abs 1 Anspruch, hat bei gleichen Daten eine Frau ihn
  nach dem Wortlaut auch (die Altersgrenze der Frau liegt fünf Jahre niedriger).
* **Zwei Wege zur Wartezeit (`wartezeit_zwei_wege`):** Wer in den letzten 360 Kalendermonaten nur 100 Beitragsmonate hat, aber
  insgesamt 240, erfüllt Z 1 über den zweiten Weg; wer 180 in den letzten 360 hat, aber insgesamt nur 180, über den ersten.
* **Mängel:** `anspruch` ist genau dann wahr, wenn `maengel` leer ist (ausgewiesen: `anspruch_gdw_keine_maengel`); zum Beispiel
  meldet `maengel` jeden der drei Punkte einzeln (`maengel_einzeln`, `maengel_alle_drei`).
* **Vorfrage (ausgewiesen, `leistungssache_ohne_feststellung`):** Ohne rechtskräftige Feststellung beantragt der Träger das
  Feststellungsverfahren und unterbricht das eigene, wenn das Vorliegen als Vorfrage zu entscheiden wäre (Art. XII Abs. 3). Was bei vorliegender Feststellung gilt, sagt Abs 3 nicht.

## Nicht modelliert

* **Der Stichtag und das Alter am Stichtag:** Art. X Abs. 1 spricht vom Anspruch „nach Vollendung“ des Lebensjahres und
  vom „Stichtag“ (§ 223 ASVG, nicht gelesen). Das Modell vergleicht das Alter in Jahren am Stichtag, den der Aufrufer wählt.
* **Beitragsmonate:** Welche Monate Beitragsmonate im Sinne der §§ 225 und 226 ASVG sind, nicht gelesen. Die Eingaben zählen die
  Monate, die als Beitragsmonate im Sinne des Art. XI Abs. 3 gelten; dazu gehören nach den Übergangsbestimmungen auch Monate
  ohne entrichteten Beitrag: vor dem 1. Juli 1981 (Art. XIII Abs. 6), bei den 1993 neu Einbezogenen vor dem 1. Jänner 1993
  (Abs. 8) und bei Feuerwehr vor dem 1. November 2012 (Abs. 13). Bei Gleichstellung durch Kollektivvertrag zählen frühere Monate
  nur, soweit der Beitrag freiwillig geleistet wurde (Abs. 11). Diese Zuordnung trifft der Aufrufer, das Modell prüft sie nicht.
* **Anträge vor dem 1. Oktober 1981** (Art. XIV Abs. 3): erledigt, nicht modelliert.
* **Höhe des Sonderruhegeldes** (Abs 3: in Höhe der Invaliditätspension) und die Berechnung der Invaliditätspension nach
  ASVG.
* **Erwerbstätigkeit:** Die Grenze des nach § 5 Abs. 2 lit. c ASVG jeweils in Betracht kommenden Monatseinkommens ist ein Parameter
  (`grenzeCent`; Wert nicht gelesen); die Sonderregel für land(forst)wirtschaftliche Betriebe (§ 292 Abs. 5 und 7 ASVG) ist
  nicht modelliert.
* **Vor 1993** (`Monat.regime`): frühere Fassungen des Art. X sind nicht modelliert.
* **Abs 4 Z 1 bis 6 (Gleichstellung mit der vorzeitigen Alterspension und Übergang zur Alterspension mit 60/55 und 65/60
  Jahren; Abs 2 ist aufgehoben).**

## Altersgrenze der Frau

Das Bundesverfassungsgesetz über unterschiedliche Altersgrenzen (BGBl. Nr. 832/1992, Gesetzesnummer 10008799): § 1 (`NOR12106192`) „Gesetzliche Regelungen,
die unterschiedliche Altersgrenzen von männlichen und weiblichen Versicherten der gesetzlichen Sozialversicherung vorsehen, sind zulässig.“; § 2 (`NOR12106193`)
und § 3 (`NOR12106194`) erhöhen die Altersgrenze der Frau nur für die vorzeitige Alterspension (2019 bis 2028) und die Alterspension (2024 bis 2033). Das Sonderruhegeld
nennen sie nicht (Lesart: die 52 Jahre bleiben). § 4 (`NOR12106195`) lässt die §§ 1 und 3 mit Ende 2033 außer Kraft treten: Ab 2034 ist offen, ob die niedrigere
Grenze der Frau noch zulässig ist (`anspruchGeprueft` gibt dann `offen`, wenn es auf sie ankommt).
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. X, XII NSchG, BVG BGBl. Nr. 832/1992 | `Sonderruhegeld.anspruch_monoton_nschg`, `Sonderruhegeld.anspruch_grenzen_nschg`, `anspruchGeprueft_grenzen`

namespace AustrianLawLean.NSchG.Sonderruhegeld

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Geschlecht, auf das Art. X Abs. 1 abstellt („der Versicherte“, „die Versicherte“). -/
inductive Geschlecht where
  | mann
  | frau
  deriving DecidableEq, Repr

/-- Die Lage eines Versicherten am Stichtag für Art. X Abs. 1. Alle Felder sind Pflichtfelder (Tatsachen), keine
    Voreinstellung. -/
structure Lage where
  /-- „der Versicherte“ oder „die Versicherte“. -/
  geschlecht : Geschlecht
  /-- Vollendete Lebensjahre (Art. X Abs. 1: nach Vollendung des 57. bzw. 52. Lebensjahres). -/
  alterJahre : Nat
  /-- Beitragsmonate im Sinne des Art. XI Abs. 3 (auch die nach Art. XIII Abs. 6, 8, 11, 13 gleichgestellten) innerhalb der 360 Kalendermonate vor dem Stichtag (Z 1 erster Weg). -/
  beitragsmonate360 : Nat
  /-- Solche Beitragsmonate vor dem Stichtag insgesamt (Z 1 zweiter Weg). -/
  beitragsmonateGesamt : Nat
  /-- Wird am Stichtag eine selbständige oder unselbständige Erwerbstätigkeit ausgeübt (Z 2)? -/
  erwerbstaetig : Bool
  /-- Erwerbseinkommen aus dieser Tätigkeit je Monat, in Cent (Z 2 Halbsatz 2). -/
  einkommenCent : Nat
  /-- Das Monatseinkommen nach § 5 Abs. 2 lit. c ASVG, in Cent (Parameter; Wert nicht gelesen). -/
  grenzeCent : Nat
  deriving DecidableEq, Repr

/-- Die Mängel, die dem Anspruch auf Sonderruhegeld im Weg stehen können. -/
inductive Mangel where
  /-- Art. X Abs. 1: Lebensalter noch nicht vollendet. -/
  | alter
  /-- Art. X Abs. 1 Z 1: Wartezeit nicht erfüllt. -/
  | wartezeit
  /-- Art. X Abs. 1 Z 2: Erwerbstätigkeit über der Einkommensgrenze am Stichtag. -/
  | erwerbstaetigkeit
  deriving DecidableEq, Repr

/-- Art. X Abs. 1: Das Mindestalter, 57 Jahre für Männer, 52 Jahre für Frauen. -/
def mindestalter : Geschlecht → Nat
  | .mann => 57
  | .frau => 52

/-- **Art. X Abs. 1 (Alter):** „nach Vollendung des 57. Lebensjahres, die Versicherte nach Vollendung des 52. Lebensjahres“. -/
def alterErreicht (l : Lage) : Bool := mindestalter l.geschlecht ≤ l.alterJahre

/-- **Art. X Abs. 1 Z 1 (Wartezeit):** „der Zeitraum von 360 Kalendermonaten vor dem Stichtag mindestens zur Hälfte“ (also
    mindestens 180 Monate, `2 * b ≥ 360`) mit Beitragsmonaten gedeckt, „oder“ mindestens 240 Beitragsmonate vor dem Stichtag. -/
def wartezeitErfuellt (l : Lage) : Bool := 360 ≤ 2 * l.beitragsmonate360 || 240 ≤ l.beitragsmonateGesamt

/-- **Art. X Abs. 1 Z 2 (Erwerbstätigkeit):** Am Stichtag wird weder eine selbständige noch eine unselbständige Tätigkeit
    ausgeübt; eine Tätigkeit mit einem Einkommen, das die Grenze „nicht übersteigt“, bleibt unberücksichtigt. -/
def erwerbsfrei (l : Lage) : Bool := !l.erwerbstaetig || l.einkommenCent ≤ l.grenzeCent

/-- Die Mängel der Lage nach Art. X Abs. 1, in der Reihenfolge Alter, Wartezeit, Erwerbstätigkeit. -/
def maengel (l : Lage) : List Mangel :=
  (if alterErreicht l then [] else [Mangel.alter]) ++ (if wartezeitErfuellt l then [] else [Mangel.wartezeit]) ++
    (if erwerbsfrei l then [] else [Mangel.erwerbstaetigkeit])

/-- **Art. X Abs. 1:** Anspruch auf Sonderruhegeld dem Grunde nach: Alter, Wartezeit und Erwerbsfreiheit am Stichtag. Die Höhe
    (Abs 3) und die übrigen Voraussetzungen der Leistung nach ASVG sind nicht modelliert. -/
def anspruch (l : Lage) : Bool := alterErreicht l && wartezeitErfuellt l && erwerbsfrei l

/-- **Satz (Anspruch genau ohne Mängel, `anspruch_gdw_keine_maengel`):** `anspruch` ist genau dann wahr, wenn keine Mangelmeldung
    vorliegt (ausgewiesen: folgt aus den Definitionen). -/
theorem anspruch_gdw_keine_maengel (l : Lage) : anspruch l = true ↔ maengel l = [] := by
  unfold anspruch maengel
  cases alterErreicht l <;> cases wartezeitErfuellt l <;> cases erwerbsfrei l <;> simp

/-- **Satz (Anspruch als Aussage, `anspruch_iff_nschg`):** `anspruch` ist genau dann wahr, wenn das Alter erreicht ist, eine der zwei
    Wartezeiten gilt und keine Erwerbstätigkeit über der Grenze ausgeübt wird (ausgewiesen: entfaltet die Definition). -/
theorem anspruch_iff_nschg (l : Lage) :
    anspruch l = true ↔ (mindestalter l.geschlecht ≤ l.alterJahre ∧
      (360 ≤ 2 * l.beitragsmonate360 ∨ 240 ≤ l.beitragsmonateGesamt) ∧
      (l.erwerbstaetig = false ∨ l.einkommenCent ≤ l.grenzeCent)) := by
  unfold anspruch alterErreicht wartezeitErfuellt erwerbsfrei
  cases l.erwerbstaetig <;> simp [and_assoc]

/-- Eine Lage ist möglich, wenn in den 360 Kalendermonaten höchstens 360 Beitragsmonate liegen und diese in der Gesamtzahl
    enthalten sind. -/
def Lage.moeglich (l : Lage) : Bool := l.beitragsmonate360 ≤ 360 && l.beitragsmonate360 ≤ l.beitragsmonateGesamt

/-- **Antwort für das Stichtagsjahr `jahr`:** `none` bei einer unmöglichen Lage und vor 1993 (`Monat.regime`). Kommt es für eine Frau nach Ende der Deckung
    durch das BVG (ab 2034) allein auf die niedrigere Altersgrenze an (52 bis 56 Jahre, sonst alles erfüllt), `offen`. -/
def anspruchGeprueft (jahr : Nat) (l : Lage) : Option Wertung :=
  (Monat.regime jahr).bind fun r =>
    if l.moeglich then
      if anspruch l && !r.altersgrenzenGedeckt && l.geschlecht == .frau && l.alterJahre < mindestalter .mann then some .offen
      else some (Wertung.ofBool (anspruch l))
    else none

/-- Eine Beispiellage: Mann, 57 Jahre, 180 Beitragsmonate in den letzten 360 Kalendermonaten, 200 insgesamt, nicht
    erwerbstätig, Grenze 551,10 Euro (Beispielwert, nicht aus dem RIS gelesen). -/
def beispielMann : Lage :=
  { geschlecht := .mann, alterJahre := 57, beitragsmonate360 := 180, beitragsmonateGesamt := 200,
    erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 }

/-- **Beispiele (Grenzen auf beiden Seiten, `anspruch_grenzen_nschg`):** Der Beispielmann hat Anspruch; mit 56 Jahren nicht; mit 179 statt
    180 Beitragsmonaten in den 360 nicht (insgesamt 200); mit 239 statt 240 Beitragsmonaten insgesamt und 100 in den 360 nicht, mit
    240 ja; die Frau mit 52 Jahren ja, mit 51 nicht; ein Einkommen genau in Höhe der Grenze schadet nicht, ein Cent mehr schon,
    wenn erwerbstätig. -/
theorem anspruch_grenzen_nschg :
    anspruch beispielMann = true ∧
    anspruch { beispielMann with alterJahre := 56 } = false ∧
    anspruch { beispielMann with beitragsmonate360 := 179 } = false ∧
    anspruch { beispielMann with beitragsmonate360 := 100, beitragsmonateGesamt := 239 } = false ∧
    anspruch { beispielMann with beitragsmonate360 := 100, beitragsmonateGesamt := 240 } = true ∧
    anspruch { beispielMann with geschlecht := .frau, alterJahre := 52 } = true ∧
    anspruch { beispielMann with geschlecht := .frau, alterJahre := 51 } = false ∧
    anspruch { beispielMann with erwerbstaetig := true, einkommenCent := 55110 } = true ∧
    anspruch { beispielMann with erwerbstaetig := true, einkommenCent := 55111 } = false := by decide

/-- **Beispiele (unmögliche Eingaben, Jahre und die Frau nach 2033, `anspruchGeprueft_grenzen`):** 361 Monate in 360 Kalendermonaten oder weniger Monate
    insgesamt als in den 360 liefern kein Ergebnis, 1992 auch nicht; 360 in 360 schon. 2033 ist die 52-jährige Frau anspruchsberechtigt, 2034 offen; mit 57 bleibt
    sie es, mit 51 bleibt es beim Nein. -/
theorem anspruchGeprueft_grenzen :
    anspruchGeprueft 2026 { beispielMann with beitragsmonate360 := 361, beitragsmonateGesamt := 361 } = none ∧
    anspruchGeprueft 2026 { beispielMann with beitragsmonate360 := 201, beitragsmonateGesamt := 200 } = none ∧
    anspruchGeprueft 2026 { beispielMann with beitragsmonate360 := 360, beitragsmonateGesamt := 360 } = some .ja ∧
    anspruchGeprueft 2026 { beispielMann with alterJahre := 56 } = some .nein ∧
    anspruchGeprueft 1992 beispielMann = none ∧
    anspruchGeprueft 2033 { beispielMann with geschlecht := .frau, alterJahre := 52 } = some .ja ∧
    anspruchGeprueft 2034 { beispielMann with geschlecht := .frau, alterJahre := 52 } = some .offen ∧
    anspruchGeprueft 2034 { beispielMann with geschlecht := .frau, alterJahre := 57 } = some .ja ∧
    anspruchGeprueft 2034 { beispielMann with geschlecht := .frau, alterJahre := 51 } = some .nein ∧
    anspruchGeprueft 2034 beispielMann = some .ja := by decide

/-- **Beispiel (zwei Wege zur Wartezeit, `wartezeit_zwei_wege`):** 100 Beitragsmonate in den 360, aber 240 insgesamt:
    erfüllt über den zweiten Weg; 180 in den 360 und nur 180 insgesamt: erfüllt über den ersten; 179 und 239 nicht. -/
theorem wartezeit_zwei_wege :
    wartezeitErfuellt { beispielMann with beitragsmonate360 := 100, beitragsmonateGesamt := 240 } = true ∧
    wartezeitErfuellt { beispielMann with beitragsmonate360 := 180, beitragsmonateGesamt := 180 } = true ∧
    wartezeitErfuellt { beispielMann with beitragsmonate360 := 179, beitragsmonateGesamt := 239 } = false := by decide

/-- **Beispiele (jeder Mangel einzeln, `maengel_einzeln`):** Der Beispielmann mit 56 Jahren hat nur den Mangel Alter, mit 179
    Beitragsmonaten in den 360 und 199 insgesamt nur den Mangel Wartezeit, mit einem Einkommen über der Grenze nur den Mangel
    Erwerbstätigkeit. -/
theorem maengel_einzeln :
    maengel { beispielMann with alterJahre := 56 } = [Mangel.alter] ∧
    maengel { beispielMann with beitragsmonate360 := 179, beitragsmonateGesamt := 199 } = [Mangel.wartezeit] ∧
    maengel { beispielMann with erwerbstaetig := true, einkommenCent := 55111 } = [Mangel.erwerbstaetigkeit] := by decide

/-- **Beispiel (alle drei Mängel und keiner, `maengel_alle_drei`):** Eine Lage mit allen drei Mängeln meldet alle
    drei, der Beispielmann keinen. -/
theorem maengel_alle_drei :
    maengel beispielMann = [] ∧
    maengel { geschlecht := .mann, alterJahre := 50, beitragsmonate360 := 10, beitragsmonateGesamt := 20,
              erwerbstaetig := true, einkommenCent := 100000, grenzeCent := 55110 } =
      [Mangel.alter, Mangel.wartezeit, Mangel.erwerbstaetigkeit] := by decide

/-- **Satz (Monotonie, `anspruch_monoton_nschg`):** Für jede Lage gilt: Hat jemand Anspruch, so hat auch eine Lage mit gleichem
    Geschlecht, gleicher Grenze und gleicher Erwerbstätigkeit Anspruch, wenn sie älter ist, mindestens so viele
    Beitragsmonate (in den 360 und insgesamt) hat und höchstens so viel verdient. -/
theorem anspruch_monoton_nschg {l l' : Lage} (hg : l'.geschlecht = l.geschlecht) (hgr : l'.grenzeCent = l.grenzeCent)
    (he : l'.erwerbstaetig = l.erwerbstaetig) (ha : l.alterJahre ≤ l'.alterJahre)
    (hb : l.beitragsmonate360 ≤ l'.beitragsmonate360) (hb' : l.beitragsmonateGesamt ≤ l'.beitragsmonateGesamt)
    (hk : l'.einkommenCent ≤ l.einkommenCent) : anspruch l = true → anspruch l' = true := by
  rw [anspruch_iff_nschg, anspruch_iff_nschg, hg, hgr, he]
  cases l.erwerbstaetig <;> simp <;> omega

/-- **Satz (Frauen nie schlechter, `frau_nie_schlechter`):** Hat ein Mann mit diesen Daten Anspruch, so hat eine Frau mit
    denselben Daten ihn auch (nach dem Wortlaut von Art. X Abs. 1; die Anhebung der Frauen-Altersgrenzen ist nicht geprüft). -/
theorem frau_nie_schlechter (l : Lage) (h : l.geschlecht = .mann) (h' : anspruch l = true) :
    anspruch { l with geschlecht := .frau } = true := by
  rw [anspruch_iff_nschg] at h' ⊢
  revert h'
  simp only [h, mindestalter]
  cases l.erwerbstaetig <;> simp <;> omega

/-! ## Art. XII Abs. 3: Feststellung als Vorfrage -/

/-- Der Schritt des Versicherungsträgers oder Gerichts im Leistungsverfahren (Art. XII Abs. 3). -/
inductive Schritt where
  /-- Es liegt eine rechtskräftige Feststellung vor: Art. XII Abs. 3 ordnet dann weder Antrag noch Unterbrechung an (dass der
      Träger an die Feststellung gebunden ist, sagt der Satz nicht ausdrücklich). -/
  | feststellungLiegtVor
  /-- Es liegt keine rechtskräftige Feststellung vor: Einleitung des Verfahrens beim Krankenversicherungsträger beantragen und
      das eigene Verfahren unterbrechen. -/
  | beantragenUndUnterbrechen
  /-- Das Vorliegen der Voraussetzungen ist im Verfahren gar keine Vorfrage: Art. XII Abs. 3 ordnet nichts an. -/
  | keineVorfrage
  deriving DecidableEq, Repr

/-- **Art. XII Abs. 3:** Im Leistungsverfahren darf das Vorliegen der Nachtschwerarbeit nicht als Vorfrage entschieden werden.
    Liegt keine rechtskräftige Feststellung des Krankenversicherungsträgers (Art. VII Abs. 5, Art. XII Abs. 1) vor, ist die
    Einleitung des Feststellungsverfahrens zu beantragen und das eigene Verfahren auszusetzen. -/
def leistungssache (alsVorfrage feststellungRechtskraeftig : Bool) : Schritt :=
  if !alsVorfrage then .keineVorfrage
  else if feststellungRechtskraeftig then .feststellungLiegtVor else .beantragenUndUnterbrechen

/-- **Beispiele (beide Ausgänge, `leistungssache_ohne_feststellung`):** Ohne rechtskräftige Feststellung wird beantragt und
    unterbrochen, mit ihr liegt die Feststellung vor (ausgewiesen: folgt aus der Definition). -/
theorem leistungssache_ohne_feststellung :
    leistungssache true false = .beantragenUndUnterbrechen ∧ leistungssache true true = .feststellungLiegtVor ∧
    leistungssache false false = .keineVorfrage := by decide

end AustrianLawLean.NSchG.Sonderruhegeld

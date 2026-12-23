import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Arbeitsverguetung

/-!
# Strafvollzug: Unterhalt, Verwendung von Geld, Besitz und Bezug von Bedarfsgegenständen (§§ 31, 33, 34 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 31 (`NOR12028190`), § 33 (`NOR12028192`), § 34 (`NOR12037090`), § 32a (`NOR40106126`), § 42 (`NOR40281206`), § 57 (`NOR12028216`), § 60 (`NOR12028219`).
**Ab wann:** § 33 und § 31 gelten im heutigen Wortlaut seit 1970 (die Funktionen zu § 33 haben keinen Stichtag), § 34 seit 1. Jänner 1994 (davor keine Antwort). `darfAusgeben` rechnet ab 18. Juni 2009 (jüngste gelesene Ausnahme), für Körperpflegemittel aus Eigengeld ab 1. November 2026 (§ 42 Abs 3 Satz 4, § 181 Abs 34);
der Vorschuss ab 1. Juli 2026 (Beträge des § 52 in der gelesenen Fassung; siehe `StVG.Arbeitsverguetung`).

Zitate:
* **§ 31 StVG:**
  * § 31 Abs 1: „Die Anstalten zum Vollzug von Freiheitsstrafen haben nach Maßgabe der Bestimmungen dieses Bundesgesetzes für den Unterhalt der Strafgefangenen zu sorgen.“
  * § 31 Abs 2: „Soweit die Strafgefangenen sich Sachgüter oder Leistungen gegen Entgelt verschaffen dürfen, können sie dafür außer in den in diesem Bundesgesetze bestimmten Fällen nur das Hausgeld verwenden.“
* **§ 33 StVG:**
  * § 33 Abs 1: „Die Strafgefangenen dürfen weder Geld noch andere als die ihnen bei der Aufnahme belassenen oder später ordnungsgemäß überlassenen Gegenstände in ihrem Gewahrsam haben.“
  * § 33 Abs 2: „Außer den in diesem Bundesgesetz sonst bestimmten Fällen sind den Strafgefangenen nur solche eigene Gegenstände zu überlassen, die ihnen bei der Aufnahme zu belassen gewesen wären (§ 132 Abs. 2).“
  * § 33 Abs 3 Satz 1: „Alle den Strafgefangenen überlassenen Gegenstände sind zu verzeichnen.“
  * § 33 Abs 3 Satz 2: „Ist ein Mißbrauch zu besorgen, so sind die Gegenstände wieder abzunehmen.“
* **§ 34 StVG:**
  * § 34 Abs 1 Satz 1: „Die Strafgefangenen sind berechtigt, unbeschadet der §§ 112 Abs. 2 und 114 Abs. 2 einmal in der Woche auf eigene Kosten vom Anstaltsleiter zugelassene Nahrungs- und Genußmittel sowie Körperpflegemittel und andere einfache Gegenstände des täglichen Bedarfs durch Vermittlung der Anstalt zu beziehen.“
  * § 34 Abs 1 Satz 2: „Berauschende Mittel dürfen nicht zugelassen werden, alkoholhältige Körperpflegemittel nur, soweit ein Mißbrauch nicht zu besorgen ist.“
  * § 34 Abs 2 Satz 1: „Nach der Aufnahme oder einer Strafvollzugsortsänderung ist jedem Strafgefangenen alsbald ein Erstbezug solcher Bedarfsgegenstände in angemessenem Umfang, auch unter Verwendung seines Eigengeldes, zu ermöglichen.“
  * § 34 Abs 2 Satz 2: „Soweit der Strafgefangene nicht selbst über entsprechende Geldmittel verfügt, ist ihm auf sein Ansuchen ein Vorschuß bis zum Doppelten der Arbeitsvergütung je Stunde in der höchsten Vergütungsstufe zu gewähren, der durch Einbehaltung angemessener Teilbeträge vom Hausgeld auszugleichen ist.“
* **§ 32a Abs 4 Satz 2 StVG:**
  * § 32a Abs 4 Satz 2: „Zur Bestreitung des Aufwandsersatzes dürfen die Strafgefangenen auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“
* **§ 42 Abs 3 Satz 4 StVG:**
  * § 42 Abs 3 Satz 4: „Für die Beschaffung von Körperpflegemitteln (§ 34 Abs. 1) dürfen Strafgefangene auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen (Eigengeld).“
* **§ 57 Abs 2 Satz 2 StVG:**
  * § 57 Abs 2 Satz 2: „Sie dürfen hiefür auch Gelder verwenden, die ihnen sonst im Strafvollzuge nicht zur Verfügung stehen.“
* **§ 60 Abs 1 Satz 2 StVG:**
  * § 60 Abs 1 Satz 2: „Für die Beschaffung von Büchern, die ihrer Fortbildung dienen, dürfen Strafgefangene auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen Justiz: §§ 31 und 33 0 bzw 1, § 34 1 Rechtssatz. VwGH § 31 11, § 33 8, § 34 1; VfGH § 31 5, § 33 1. Ältere Sätze betreffen frühere Fassungen.

* **§ 31 Abs 1, VwGH Ra 2022/16/0065:** Der typische Unterhalt (Unterkunft, Bekleidung, Verpflegung) wird durch die öffentliche Hand getragen.
* **§ 31 Abs 2, VwGH 1963/75:** Für Briefpapier und Umschläge »darf daher nur das Hausgeld verwendet werden«; VfGH B450/70 hat gegen § 31 Abs 2 keine Bedenken (alte Fassungen der §§ 54, 60, 62, 90).
* **§ 33 Abs 1, VwGH 2010/06/0065:** »§ 33 Abs. 1 StVG ist sinngemäß auch auf elektronische Dateien anzuwenden.«
* **§ 34, VwGH 2010/06/0047:** »Bei einem PC handelt es sich nicht um einen einfachen Gegenstand des täglichen Bedarfes im Sinne des § 34 Abs. 1 StVG.«
* **§ 34, OGH RS0088323:** Berauschende Mittel in den Händen von Häftlingen bilden eine Gefahr; Entscheidung zum Amtsdelikt, frühere Rechtslage.
* **§ 31 Abs 2, VfGH B104/76** (`ECLI:AT:VFGH:1976:B104.1976`): Es ist eine »denkmöglich« (`ECLI:AT:VFGH:1976:B104.1976`) Rechtsauffassung, dass Postgebühren (§ 92) auch aus Eigengeld bezahlt werden dürfen, die Rücklage wegen ihrer Zweckbindung aber nicht darunter fällt; entschieden hat der VfGH das nicht.

## Spannungen

**Wortlautfragen:**
* § 31 Abs 2 spricht vom Hausgeld; die Ausnahmen nennen ‚Gelder, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen‘, § 42 Abs 3 Satz 4 setzt dazu ‚(Eigengeld)‘ und § 34 Abs 2 nennt nur das Eigengeld. Das Modell liest die gleichlautenden Ausnahmen gleich: Die Rücklage gehört nicht dazu. Für Anschaffungen, die das Fortkommen nach der Entlassung fördern, gibt § 54a Abs 3 StVG (`NOR40124610`) einen eigenen Weg, über den der Anstaltsleiter entscheidet; er wird hier nicht gerechnet.
* § 34 Abs 1 Satz 2: ‚alkoholhältige Körperpflegemittel nur, soweit‘ steht neben dem Verbot berauschender Mittel; alkoholhältige Körperpflegemittel werden nur an der Missbrauchsfrage gemessen.

## Befunde

* **Geld nie in Gewahrsam (`stvgGewahrsamGrenzen`).**
* **Eine Antwort, womit bezahlt werden darf (`stvgGeldverwendungGrenzen`):** Hausgeld stets; Eigengeld nur in den gesetzlichen Ausnahmen; die Rücklage nach diesen Sätzen nicht.
* **Vorschuss höchstens 23,36 Euro (`stvgVorschussGrenzen`):** das Doppelte des höchsten Stundensatzes von 11,68 Euro, und nur um das Fehlende.

**Annahmen:** ‚Soweit … nicht selbst über entsprechende Geldmittel verfügt‘ wird als Differenz aus Bedarf und eigenen Mitteln gerechnet; die angemessenen Teilbeträge des Ausgleichs sind nicht berechnet. Die höchste Stufe ist die des § 52 Abs 1 lit e (`StVG.Arbeitsverguetung.stundensatzCent`).

## Nicht modelliert

* Ob und welche Gegenstände nach § 132 Abs 2 zu belassen gewesen wären, ist Eingabe.
* Beschränkungen nach § 112 Abs 2 und § 114 Abs 2 (spätere Pakete).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 33, 34 StVG (Unterhalt, welches Geld wofür, Gewahrsam an Geld und Sachen, Bezug von Bedarfsgegenständen, Vorschuss), OGH RS0088323 | `stvgGeldverwendungGrenzen`, `stvgGewahrsamGrenzen`, `stvgBezugsrechtGrenzen`, `stvgVorschussGrenzen`

namespace AustrianLawLean.StVG.BesitzUndBezug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Arbeitsverguetung (stundensatzCent)

/-- Älteste gelesene Stände (Tabelle im Modulkopf). -/
def standP34 : Datum := ⟨1994, 1, 1⟩
def standGeld : Datum := ⟨2009, 6, 18⟩
def standVorschuss : Datum := ⟨2026, 7, 1⟩

/-! ## § 31 Abs 2: Mit welchem Geld? -/

/-- Verwendungszweck. -/
inductive Zweck where
  /-- Aufwandsersatz für wiederholte grundlose ärztliche Betreuung (§ 32a Abs 4). -/
  | aufwandsersatzAerztlich
  /-- Körperpflegemittel nach § 34 Abs 1 (§ 42 Abs 3 Satz 4, seit 1. November 2026). -/
  | koerperpflegemittel
  /-- Fernlehrgang (§ 57 Abs 2). -/
  | fernlehrgang
  /-- Bücher zur Fortbildung (§ 60 Abs 1). -/
  | fortbildungsbuch
  /-- Erstbezug nach Aufnahme oder Ortsänderung (§ 34 Abs 2). -/
  | erstbezug
  /-- Ein anderer gesetzlich genannter Fall, in dem auch sonst nicht verfügbare Gelder erlaubt sind (§§ 64 Abs 1, 70, 73 Abs 3, 75 Abs 3 und 92 Abs 3 StVG; `StVG.FreizeitGegenstaende.darfGelderVerwenden`). Nicht dazu gehört die begrenzte Verwendung von Eigengeld nach § 91 Abs 2 (`StVG.PaketeUndBesuche.eigengeldFuerNahrung`). -/
  | andererGesetzlicherFall
  /-- Jede andere Sache oder Leistung gegen Entgelt, für die keine Bestimmung des Gesetzes anderes Geld zulässt. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Geldquelle. -/
inductive Geldquelle where
  | hausgeld
  /-- Eigengeld, also Geld, das sonst im Vollzug nicht für Leistungen zur Verfügung steht. -/
  | eigengeld
  | ruecklage
  deriving DecidableEq, Repr

/-- § 31 Abs 2 mit den Ausnahmen: Darf das Geld für den Zweck verwendet werden? Die einzige Antwort des Pakets auf diese Frage. Kostenersatz für Vergünstigungen regelt `StVG.Verguenstigungen`. Vor dem 18. Juni 2009 keine Antwort.
Die Rücklage darf nach diesen Sätzen nicht verwendet werden (siehe Dateikopf); der Weg über § 54a Abs 3 StVG (Anschaffungen für das Fortkommen, Entscheidung des Anstaltsleiters) ist nicht gerechnet.
@key p31/abs2
@key p32a/abs4/satz2
@key p42/abs3/satz4
@key p57/abs2/satz2
@key p60/abs1/satz2 -/
def darfAusgeben (tag : Datum) (entgeltlicherBezugErlaubt : Bool) (z : Zweck) (q : Geldquelle) : Option Folge :=
  if !seit standGeld tag then none
  else if !entgeltlicherBezugErlaubt then some .ausgeschlossen
  else
    let ausnahme : Bool := match z with
      | .sonstiges => false
      | .koerperpflegemittel => !Datum.lt tag novelle2026
      | _ => true
    some (match q with
      | .hausgeld => .besteht
      | .eigengeld => if ausnahme then .besteht else .ausgeschlossen
      | .ruecklage => .ausgeschlossen)

/-! ## § 33: Besitz -/

/-- § 33 Abs 1: Darf der Strafgefangene die Sache in Gewahrsam haben? Geld nie; andere Gegenstände nur, wenn bei der Aufnahme belassen oder später ordnungsgemäß überlassen (nach VwGH 2010/06/0065 sinngemäß auch elektronische Dateien).
@key p33/abs1
@nicht-modelliert p31/abs1: Versorgungsauftrag der Anstalt ohne eigene Rechtsfolge im Einzelfall -/
def gewahrsamErlaubt (istGeld belassenBeiAufnahme ordnungsgemaessUeberlassen : Bool) : Folge :=
  if istGeld then .ausgeschlossen
  else if belassenBeiAufnahme || ordnungsgemaessUeberlassen then .nichtAusgeschlossen else .ausgeschlossen

/-- § 33 Abs 2: Darf eine eigene Sache überlassen werden? Außer in den sonst geregelten Fällen nur, was bei der Aufnahme zu belassen gewesen wäre (§ 132 Abs 2).
@key p33/abs2 -/
def eigeneSacheUeberlassen (sonstGeregelterFall : Bool) (waereBeiAufnahmeZuBelassenGewesen : Wertung) : Folge :=
  if sonstGeregelterFall then .nichtGeregelt else Folge.nurWenn waereBeiAufnahmeZuBelassenGewesen

/-- § 33 Abs 3 Satz 2: Ist ein Mißbrauch zu besorgen, sind die überlassenen Gegenstände wieder abzunehmen; nicht überlassene regelt § 37.
@key p33/abs3/satz2
@nicht-modelliert p33/abs3/satz1: Verzeichnungspflicht ohne Voraussetzung -/
def gegenstandAbzunehmen (ueberlassen : Bool) (missbrauchZuBesorgen : Wertung) : Folge :=
  if ueberlassen then Folge.wenn missbrauchZuBesorgen else .nichtGeregelt

/-! ## § 34: Bezug von Bedarfsgegenständen -/

/-- Art der Ware. -/
inductive Ware where
  | nahrungsUndGenussmittel
  | koerperpflegemittel
  | andererEinfacherBedarf
  | sonstiges
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Satz 1: Besteht das Recht auf den wöchentlichen Bezug (seit 1. Jänner 1994)? Nur die drei Warenarten (VwGH 2010/06/0047: ein PC gehört nicht dazu), nur vom Anstaltsleiter zugelassene, auf eigene Kosten, durch die
Anstalt, höchstens einmal in der Woche. Greift eine Beschränkung nach § 112 Abs 2 oder § 114 Abs 2, gilt deren Regel.
@key p34/abs1/satz1 -/
def bezugsrecht (tag : Datum) (w : Ware) (zugelassen aufEigeneKosten durchVermittlung dieseWocheSchonBezogen beschraenktNachP112oder114 : Bool) : Option Folge :=
  if !seit standP34 tag then none
  else some <|
    if beschraenktNachP112oder114 then .nichtGeregelt
    else if w == .sonstiges || !zugelassen || !aufEigeneKosten || !durchVermittlung || dieseWocheSchonBezogen then .ausgeschlossen
    else .besteht

/-- § 34 Abs 1 Satz 2: Darf die Ware zugelassen werden? Berauschende Mittel nicht (vgl RS0088323); alkoholhältige Körperpflegemittel nur, soweit kein Mißbrauch zu besorgen ist.
@key p34/abs1/satz2 -/
def zulassungsfaehig (tag : Datum) (berauschendesMittel alkoholhaeltigesKoerperpflegemittel : Bool) (missbrauchZuBesorgen : Wertung) : Option Folge :=
  if !seit standP34 tag then none
  else some <| if alkoholhaeltigesKoerperpflegemittel then Folge.nurWenn (Wertung.nicht missbrauchZuBesorgen)
    else if berauschendesMittel then .ausgeschlossen else .nichtGeregelt

/-- Anlass nach § 34 Abs 2. -/
inductive Anlass34 where
  | aufnahme
  | ortsaenderung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 34 Abs 2 Satz 1: Ist ein Erstbezug ‚in angemessenem Umfang‘ zu ermöglichen (seit 1. Jänner 1994)?
@key p34/abs2/satz1 -/
def erstbezugZuErmoeglichen (tag : Datum) (a : Anlass34) : Option Folge :=
  if !seit standP34 tag then none
  else some (match a with | .sonstiger => .nichtGeregelt | _ => .besteht)

/-- § 34 Abs 2 Satz 2: Höchstbetrag des Vorschusses in Cent: das Doppelte der Stundenvergütung der höchsten Stufe (`StVG.Arbeitsverguetung.stundensatzCent`), nur für Tage ab 1. Juli 2026. -/
def vorschussHoechstCent (tag : Datum) : Option Nat :=
  if !seit standVorschuss tag then none else some (2 * stundensatzCent .vorarbeiter)

/-- § 34 Abs 2 Satz 2: Der zu gewährende Vorschuss in Cent: ‚soweit‘ das eigene Geld für den Bedarf nicht reicht, auf Ansuchen, höchstens der Höchstbetrag. Ohne den Anlass ist es nicht geregelt (`none`).
@key p34/abs2/satz2 -/
def vorschussCent (tag : Datum) (a : Anlass34) (angesucht : Bool) (bedarfCent eigeneMittelCent : Nat) : Option Nat :=
  if a == .sonstiger then none
  else (vorschussHoechstCent tag).map fun h => if angesucht then min (bedarfCent - eigeneMittelCent) h else 0

/-! ## Sätze -/

/-- § 31 Abs 2: Hausgeld immer, Eigengeld nur in den Ausnahmefällen; Körperpflegemittel erst seit 1. November 2026. -/
theorem stvgGeldverwendungGrenzen :
    darfAusgeben ⟨2026, 11, 1⟩ true .sonstiges .hausgeld = some .besteht ∧ darfAusgeben ⟨2026, 11, 1⟩ true .sonstiges .eigengeld = some .ausgeschlossen
      ∧ darfAusgeben ⟨2026, 10, 31⟩ true .koerperpflegemittel .eigengeld = some .ausgeschlossen
      ∧ darfAusgeben ⟨2026, 11, 1⟩ true .koerperpflegemittel .eigengeld = some .besteht
      ∧ darfAusgeben ⟨2026, 11, 1⟩ true .fortbildungsbuch .eigengeld = some .besteht
      ∧ darfAusgeben ⟨2026, 11, 1⟩ true .fernlehrgang .ruecklage = some .ausgeschlossen
      ∧ darfAusgeben ⟨2026, 11, 1⟩ true .koerperpflegemittel .ruecklage = some .ausgeschlossen ∧ darfAusgeben ⟨2026, 11, 1⟩ true .sonstiges .ruecklage = some .ausgeschlossen
      ∧ darfAusgeben ⟨2026, 11, 1⟩ false .erstbezug .hausgeld = some .ausgeschlossen
      ∧ darfAusgeben ⟨2009, 6, 17⟩ true .erstbezug .hausgeld = none ∧ darfAusgeben ⟨2009, 6, 18⟩ true .aufwandsersatzAerztlich .eigengeld = some .besteht := by decide

/-- § 33: Geld ist nie in Gewahrsam erlaubt, andere Sachen nur, wenn belassen oder ordnungsgemäß überlassen. -/
theorem stvgGewahrsamGrenzen :
    gewahrsamErlaubt true true true = .ausgeschlossen ∧ gewahrsamErlaubt false true false = .nichtAusgeschlossen
      ∧ gewahrsamErlaubt false false true = .nichtAusgeschlossen ∧ gewahrsamErlaubt false false false = .ausgeschlossen
      ∧ eigeneSacheUeberlassen false .ja = .nichtAusgeschlossen ∧ eigeneSacheUeberlassen false .nein = .ausgeschlossen
      ∧ eigeneSacheUeberlassen true .ja = .nichtGeregelt
      ∧ gegenstandAbzunehmen true .ja = .besteht ∧ gegenstandAbzunehmen true .nein = .ausgeschlossen ∧ gegenstandAbzunehmen false .ja = .nichtGeregelt := by decide

/-- § 34 Abs 1: Jedes Erfordernis einzeln; einmal in der Woche; vor 1994 keine Antwort. -/
theorem stvgBezugsrechtGrenzen :
    bezugsrecht ⟨2026, 11, 1⟩ .nahrungsUndGenussmittel true true true false false = some .besteht
      ∧ bezugsrecht ⟨2026, 11, 1⟩ .koerperpflegemittel true true true true false = some .ausgeschlossen
      ∧ bezugsrecht ⟨2026, 11, 1⟩ .sonstiges true true true false false = some .ausgeschlossen
      ∧ bezugsrecht ⟨2026, 11, 1⟩ .andererEinfacherBedarf false true true false false = some .ausgeschlossen
      ∧ bezugsrecht ⟨2026, 11, 1⟩ .andererEinfacherBedarf true false true false false = some .ausgeschlossen
      ∧ bezugsrecht ⟨2026, 11, 1⟩ .andererEinfacherBedarf true true false false false = some .ausgeschlossen
      ∧ bezugsrecht ⟨2026, 11, 1⟩ .andererEinfacherBedarf true true true false true = some .nichtGeregelt
      ∧ bezugsrecht ⟨1993, 12, 31⟩ .nahrungsUndGenussmittel true true true false false = none
      ∧ zulassungsfaehig ⟨2026, 11, 1⟩ true false .nein = some .ausgeschlossen ∧ zulassungsfaehig ⟨2026, 11, 1⟩ false true .nein = some .nichtAusgeschlossen
      ∧ zulassungsfaehig ⟨2026, 11, 1⟩ true true .nein = some .nichtAusgeschlossen ∧ zulassungsfaehig ⟨2026, 11, 1⟩ true true .ja = some .ausgeschlossen
      ∧ zulassungsfaehig ⟨2026, 11, 1⟩ false false .nein = some .nichtGeregelt
      ∧ erstbezugZuErmoeglichen ⟨2026, 11, 1⟩ .ortsaenderung = some .besteht ∧ erstbezugZuErmoeglichen ⟨2026, 11, 1⟩ .aufnahme = some .besteht
      ∧ erstbezugZuErmoeglichen ⟨2026, 11, 1⟩ .sonstiger = some .nichtGeregelt ∧ erstbezugZuErmoeglichen ⟨1993, 12, 31⟩ .aufnahme = none := by decide

/-- § 34 Abs 2: Der Vorschuss reicht bis 2 336 Cent und nur um das Fehlende. -/
theorem stvgVorschussGrenzen :
    vorschussHoechstCent ⟨2026, 7, 1⟩ = some 2336 ∧ vorschussHoechstCent ⟨2026, 6, 30⟩ = none
      ∧ vorschussCent ⟨2026, 11, 1⟩ .aufnahme true 5000 0 = some 2336 ∧ vorschussCent ⟨2026, 11, 1⟩ .aufnahme true 3000 1000 = some 2000
      ∧ vorschussCent ⟨2026, 11, 1⟩ .ortsaenderung true 1000 3000 = some 0 ∧ vorschussCent ⟨2026, 11, 1⟩ .aufnahme false 5000 0 = some 0
      ∧ vorschussCent ⟨2026, 11, 1⟩ .sonstiger true 5000 0 = none := by decide

/-- § 31 Abs 2 ‚außer in den … bestimmten Fällen‘: in den gesetzlich genannten Fällen anderer Bestimmungen dürfen Hausgeld und Eigengeld verwendet werden, die Rücklage nach diesen Sätzen nicht. -/
theorem stvgGeldverwendungAndereFaelle :
    darfAusgeben ⟨2026, 12, 23⟩ true .andererGesetzlicherFall .eigengeld = some .besteht
      ∧ darfAusgeben ⟨2026, 12, 23⟩ true .andererGesetzlicherFall .hausgeld = some .besteht
      ∧ darfAusgeben ⟨2026, 12, 23⟩ true .andererGesetzlicherFall .ruecklage = some .ausgeschlossen := by
  decide

/-- Grenztage des Bezugsrechts (1. Jänner 1994). -/
theorem stvgBezugStichtage :
    bezugsrecht ⟨1994, 1, 1⟩ .koerperpflegemittel true true true false false = some .besteht
      ∧ bezugsrecht ⟨1993, 12, 31⟩ .koerperpflegemittel true true true false false = none
      ∧ erstbezugZuErmoeglichen ⟨1994, 1, 1⟩ .aufnahme = some .besteht
      ∧ erstbezugZuErmoeglichen ⟨1993, 12, 31⟩ .aufnahme = none
      ∧ zulassungsfaehig ⟨1994, 1, 1⟩ true false .nein = some .ausgeschlossen ∧ zulassungsfaehig ⟨1993, 12, 31⟩ true false .nein = none := by
  decide

end AustrianLawLean.StVG.BesitzUndBezug

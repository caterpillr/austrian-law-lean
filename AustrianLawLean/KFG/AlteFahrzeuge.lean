import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Inkrafttreten

/-!
# Alte Fahrzeuge, alte Kennzeichen, alte Führerscheine: Übergangsregeln (§§ 132, 133 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 132 (`NOR40279604`), § 133 (`NOR40029623`). Ab 19. Mai 2027 gilt § 132 in einer neuen Fassung (`NOR40279611`); neu ist Abs 37 über das Pickerl, siehe `KFG.Begutachtung`. Was historische Fahrzeuge sind, steht in `KFG.HistorischeFahrzeuge`.

* **Vor 1968 zugelassen:** Solche Autos brauchen keine Gurte, keine Scheibenwaschanlage und keinen Tacho. Alte Traktoren brauchen auch keinen Blinker und kein zweites Bremslicht.
* **Später gebaut:** Bei den modellierten Novellen gilt für schon genehmigte Autos das alte Recht weiter. Nachrüsten müssen Sie dann nicht.
* **Nach einem Umbau:** Es bleibt beim Tag der ersten Genehmigung. Nur für das, was wesentlich umgebaut wurde, zählt die neue.
* **Alte Kennzeichen** ohne EU-Zeichen bleiben gültig.
* **Seit wann:** § 132 gilt in dieser Fassung seit 30. Juli 2026, § 133 seit 20. April 2002. Die einzelnen Übergangsregeln stammen aus der jeweiligen Novelle. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §133` 6 Treffer, `§132` keine. OGH `§132` 3, `§133` keine. VfGH `§132` 1, `§133` 1. Alle gelesen.

* **OGH 8 Ob 49/84** (`RS0065610`, 20. 6. 1984): Bei den Gurten zählt »die erstmalige Zulassung eines Kraftfahrzeuges zum Verkehr«, nicht die Genehmigung. Eine neue Zulassung nach einem Verkauf ändert nichts.
* **OGH 8 Ob 49/84** (`RS0065868`, 20. 6. 1984): Eine spätere Genehmigung wegen anderer technischer Merkmale nimmt dem Fahrzeug die Ausnahme nicht. Das rechnet `massgeblicherTag`.
* **OGH 2 Ob 67/81, 2 Ob 119/99k** (`RS0038646`): Wer in einem Auto ohne Gurte mitfährt, trägt deshalb kein Mitverschulden.
* **VfGH V 27/2024, 20. 6. 2024** (`ECLI:AT:VFGH:2024:V27.2024`): Der Erlass über anstößige Wunschkennzeichen ist nur eine Hilfe bei der Auslegung. Er ändert das Gesetz nicht.

## Zweifel

* **Gurte später eingebaut:** Nach OGH 8 Ob 49/84 musste man sie in so einem Auto nicht anlegen. Heute verlangt § 106 Abs 2 das Anlegen auf jedem Sitz, der einen Gurt hat, siehe `KFG.GurtUndHelm`. Ob der Rechtssatz noch gilt, ist offen.
* **Kein Gurt, aber Kinder:** Ob ein Kind in einem Auto ohne Gurte mitfahren darf, steht nicht hier, sondern in § 106, siehe `KFG.Kindersitz`.
* **Nur im selben Zustand:** Die Ausnahmen gelten für das Fahrzeug, wie es genehmigt wurde. „Diese müssen aber den bisherigen Bestimmungen entsprechen.“ Was damals galt, rechnet das Modell nicht.
* **Tempobegrenzer, 1. Oktober 2001:** Das Gesetz sagt „zwischen dem 1. Oktober 2001 und dem 1. Jänner 2005“. Ob der erste Tag dazugehört, bleibt `offen`.
* **Stichtage ohne Datum:** Manche Absätze nennen nur das Inkrafttreten einer Novelle, kein Datum. Sie sind nicht modelliert.

## Nicht modelliert

* @nicht-modelliert 10011384/p132/abs1: Fristen bis 1971 und 1972 für Fahrzeuge aus der Zeit vor 1968, abgelaufen.
* @nicht-modelliert 10011384/p132/abs3: Mopeds aus der Zeit vor 1968, Frist bis 30. Juni 1973 abgelaufen.
* @nicht-modelliert 10011384/p132/abs4/satz2: Die Bewilligung gilt auch für spätere Besitzer und steht im Typenschein.
* @nicht-modelliert 10011384/p132/abs5: Der Minister kann den Landeshauptmann mit dem Verfahren betrauen.
* @nicht-modelliert 10011384/p132/abs6: Vordere Kennzeichentafeln von Motorrädern waren abzuliefern.
* @nicht-modelliert 10011384/p132/abs7: Was Verordnungen für alte Fahrzeuge vorsehen können.
* @nicht-modelliert 10011384/p132/abs9: Führerscheine nach dem FSG zählen wie die früheren.
* @nicht-modelliert 10011384/p132/abs10: Längere Pickerl-Fristen seit 2003, durch spätere Fassungen überholt.
* @nicht-modelliert 10011384/p132/abs11: Gurte bei N2 und Leichtfahrzeugen, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs12: Bremsen schwerer Fahrzeuge, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs13: Nebelschlussleuchten, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs14: Alte Kennzeichen der Bundesbahnen und der Post.
* @nicht-modelliert 10011384/p132/abs15/satz3: Tausch der weißen Tafel, Frist abgelaufen.
* @nicht-modelliert 10011384/p132/abs15/satz4: Bestellung von Tafeln ab 1. Oktober 2002.
* @nicht-modelliert 10011384/p132/abs15/satz5: Anträge ab 1. Oktober 2002.
* @nicht-modelliert 10011384/p132/abs16: Fahrschulen aus der Zeit vor 2003.
* @nicht-modelliert 10011384/p132/abs17: Bremsleuchten bei Pkw, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs18/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs19: Dritte Bremsanlage bei schweren Arbeitsmaschinen, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs21/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs22/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs23: Verbrauch und CO₂ bei N1, Fristen bis 2007 abgelaufen.
* @nicht-modelliert 10011384/p132/abs24: Frühere Umweltkennzeichnungen dürfen weg.
* @nicht-modelliert 10011384/p132/abs25: Zulassung ohne Daten in der Datenbank bis Ende 2007, abgelaufen.
* @nicht-modelliert 10011384/p132/abs26: Blaulicht für Entstördienste bis 30. Juni 2008, abgelaufen.
* @nicht-modelliert 10011384/p132/abs27: Aufschriften nach § 27a, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs29/satz1: Einleitung.
* @nicht-modelliert 10011384/p132/abs29/z2: Alte Invalidenkraftfahrzeuge dürfen weiterfahren.
* @nicht-modelliert 10011384/p132/abs29/z3: Leuchten nach § 14 Abs 6c und § 16 Abs 6, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs29/z5: Alte Pickerl-Vorräte bis Ende 2014, abgelaufen.
* @nicht-modelliert 10011384/p132/abs29/z6: Verfahren aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs29/z7: Ausbildung von Fahrschullehrern aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs29/z8: Übungsfahrten aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs29/z9: Verfahren aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs30: Alte Wunschkennzeichen, die heute verboten wären, laufen aus.
* @nicht-modelliert 10011384/p132/abs31: Klassen alter Motorräder, Stichtag ohne Datum.
* @nicht-modelliert 10011384/p132/abs32: Klassen alter Fahrzeuge und Pickerl im Jahr 2018.
* @nicht-modelliert 10011384/p132/abs33: Fahrschulkurse bis 30. September 2019, abgelaufen.
* @nicht-modelliert 10011384/p132/abs34: Alte Kennzeichen der Feuerwehr und Pickerl-Fristen seit 2020.
* @nicht-modelliert 10011384/p132/abs35: Einmalige Bereinigung der Zulassungsdaten von Unternehmen.
* @nicht-modelliert 10011384/p132/abs36: Ausbildung in Fahrschulen rund um den 1. Jänner 2024.
* @nicht-modelliert 10011384/p132/abs39: Regeln über Leihgesellschaften gelten ab 1. Jänner 2028 auch für alte Fahrschulen, siehe `KFG.Fahrschulbetrieb`.
* @nicht-modelliert 10011384/p133/abs2: Tausch von Führerscheinen aus der Zeit vor 1956.
* @nicht-modelliert 10011384/p133/abs3: Tausch mit Anhänger-Gruppe E.
* @nicht-modelliert 10011384/p133/abs5: Einträge im neuen Führerschein.
* @nicht-modelliert 10011384/p133/abs6: Neue Kennzeichen bis Ende 1968, abgelaufen.
* @nicht-modelliert 10011384/p133/abs7: Heeresfahrer aus der Zeit vor 1968.
* @nicht-modelliert 10011384/p133/abs8: Alte Führerscheine für kleine Motorräder.
* @nicht-modelliert 10011384/p133/abs9: Kennzeichen- und Plakettenhersteller aus der Zeit vor Oktober 1994.
* @nicht-modelliert 10011384/p133/abs10: Bewilligungen für Fahrschulen und Fahrlehrer aus der Zeit vor Juli 2002.
* @nicht-modelliert 10011384/p133/abs1: Alte Berechtigungen bleiben aufrecht. Führerscheine regelt seit 1. November 1997 das Führerscheingesetz.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 132, 133 KFG: Übergangsregeln für alte Fahrzeuge (vor 1968 ohne Gurte und Tacho, Stichtage späterer Novellen, Umbau, Bewilligung), Kennzeichen ohne EU-Zeichen | `vor1968_ohne_gurte`, `umbau_stichtag`, `novellen_altes_recht`, `alte_tafeln`

namespace AustrianLawLean.KFG.AlteFahrzeuge

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Vor 1968 zugelassen (Abs 2) -/

/-- Art des Fahrzeugs, soweit Abs 2 unterscheidet. -/
inductive Fahrzeug where
  | omnibus
  /-- Landwirtschaftliche Zugmaschine. `bis25`: bauartbedingt höchstens 25 km/h. -/
  | traktor (bis25 : Bool)
  /-- Anhänger in der Landwirtschaft. -/
  | landwirtschaftsanhaenger
  /-- Pkw, Lkw, Motorrad und so weiter. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ausrüstung, von der Abs 2 alte Fahrzeuge befreit. -/
inductive Ausruestung where
  /-- lit a. -/
  | sicherheitsgurte
  /-- lit b. -/
  | lenkhilfe
  /-- lit c: Sicht, wenn die Windschutzscheibe bricht. -/
  | sichtBeiScheibenbruch
  /-- lit d. -/
  | selbstschliessendeAnhaengevorrichtung
  /-- lit e. -/
  | zweiteBremsleuchte
  /-- lit f. -/
  | blinker
  /-- lit g: Scheibenwaschanlage und Schutz vor Beschlagen und Vereisen. -/
  | scheibenwaschanlage
  /-- lit h: Lichthupe bedienen, während beide Hände am Lenkrad sind. -/
  | lichthupeAmLenkrad
  /-- lit i: Tacho, Kilometerzähler und Fahrtschreiber. -/
  | tacho
  deriving DecidableEq, Repr

/-- § 132 Abs 2: Ist das Fahrzeug von dieser Ausrüstungspflicht ausgenommen, weil es vor 1968 zum ersten Mal zugelassen wurde?
    * @key 10011384/p132/abs2/satz1
    * @key 10011384/p132/abs2/lita
    * @key 10011384/p132/abs2/litb
    * @key 10011384/p132/abs2/litc
    * @key 10011384/p132/abs2/litd
    * @key 10011384/p132/abs2/lite
    * @key 10011384/p132/abs2/litf
    * @key 10011384/p132/abs2/litg
    * @key 10011384/p132/abs2/lith
    * @key 10011384/p132/abs2/liti -/
def ausgenommen (ersteZulassung : Datum) (f : Fahrzeug) (a : Ausruestung) : Bool :=
  ersteZulassung.lt Inkrafttreten.kfgBeginn && match a, f with
    | .zweiteBremsleuchte, .traktor _ => true
    | .zweiteBremsleuchte, _ => false
    | .blinker, .traktor _ | .blinker, .landwirtschaftsanhaenger => true
    | .blinker, _ => false
    | .lichthupeAmLenkrad, .traktor bis25 => bis25
    | .lichthupeAmLenkrad, _ => false
    | .tacho, .omnibus | .tacho, .landwirtschaftsanhaenger => false
    | _, _ => true

/-- § 132 Abs 4 Satz 1: Kann der Minister bewilligen, dass ein altes Fahrzeug bleibt, wie es ist? Nur wenn das Umrüsten unvertretbar viel kostet und die Sicherheit nicht leidet.
    * @key 10011384/p132/abs4/satz1 -/
def bewilligungMoeglich (kostenUnvertretbar sicherheitGefaehrdet : Wertung) : Wertung := Wertung.und kostenUnvertretbar sicherheitGefaehrdet.nicht

/-! ### Stichtage späterer Novellen -/

/-- § 132 Abs 8: Welcher Tag zählt für eine Ausnahme, wenn das Fahrzeug nach einem Umbau noch einmal genehmigt wurde? Der erste, außer es geht gerade um das wesentlich geänderte Merkmal.
    * @key 10011384/p132/abs8 -/
def massgeblicherTag (ersteGenehmigung neueGenehmigung : Datum) (merkmalUmgebaut : Bool) : Datum := if merkmalUmgebaut then neueGenehmigung else ersteGenehmigung

/-- Vorschriften, für die § 132 einen Stichtag mit Datum nennt. -/
inductive Vorschrift where
  /-- Abs 21: § 4 Abs 5 (Gurte) und § 6 Abs 11 (Bremsen am Anhänger) in der Fassung von 2005. -/
  | gurteUndAnhaengerbremse2005
  /-- Abs 22: § 16 Abs 1 (Leuchten und Rückstrahler am Anhänger) in der Fassung von 2005. -/
  | anhaengerleuchten2005
  /-- Abs 29 Z 4: § 16 Abs 5 (Rückfahrscheinwerfer am Anhänger) in der Fassung von 2013. -/
  | anhaengerRueckfahrlicht2013
  deriving DecidableEq, Repr

/-- § 132 Abs 21, 22 und 29 Z 4: Gilt die Vorschrift für ein Fahrzeug nicht, das an diesem Tag genehmigt wurde?
    * @key 10011384/p132/abs21/satz1
    * @key 10011384/p132/abs22/satz1
    * @key 10011384/p132/abs29/z4 -/
def altesRechtGilt (v : Vorschrift) (genehmigt : Datum) : Bool :=
  genehmigt.lt (match v with
    | .gurteUndAnhaengerbremse2005 => ⟨2006, 1, 1⟩
    | .anhaengerleuchten2005 => ⟨2002, 5, 25⟩
    | .anhaengerRueckfahrlicht2013 => ⟨2013, 3, 1⟩)

/-- § 132 Abs 21 Satz 3 und Abs 22 Satz 3: Darf ein Fahrzeug nach altem Recht an diesem Tag noch zum ersten Mal zugelassen werden? Bei den Novellen von 2005 nur bis 30. September 2006. Für das Rückfahrlicht nennt Abs 29 keine solche Grenze.
    * @key 10011384/p132/abs21/satz3
    * @key 10011384/p132/abs22/satz3 -/
def ersteZulassungMoeglich (v : Vorschrift) (zulassung : Datum) : Bool := v == .anhaengerRueckfahrlicht2013 || zulassung.le ⟨2006, 9, 30⟩

/-- § 132 Abs 18: Ist ein altes Fahrzeug vom Tempobegrenzer in der Fassung von 2004 ausgenommen? `mittlereKlasse`: Bus über 5.000 bis 10.000 kg oder Lkw der Klasse N2; zwischen Oktober 2001 und Ende 2004 zugelassen, mussten sie bis spätestens 1. Jänner 2007 nachrüsten.
    * @key 10011384/p132/abs18/satz1
    * @key 10011384/p132/abs18/satz3 -/
def vomTempobegrenzerAusgenommen (zugelassen : Datum) (mittlereKlasse : Bool) : Wertung :=
  if !zugelassen.lt ⟨2005, 1, 1⟩ then .nein
  else if !mittlereKlasse || zugelassen.lt ⟨2001, 10, 1⟩ then .ja
  else if zugelassen = ⟨2001, 10, 1⟩ then .offen else .nein

/-- § 132 Abs 20 und 28: Darf im Lkw oder Bus ein analoger Fahrtschreiber bleiben? Bei erster Zulassung bis 4. August 2005 ja, später nur, wenn das Fahrzeug vor 2010 nach § 24 Abs 2a ausgenommen war.
    * @key 10011384/p132/abs20
    * @key 10011384/p132/abs28 -/
def analogerFahrtschreiberErlaubt (ersteZulassung : Datum) (vor2010Ausgenommen : Bool) : Bool := ersteZulassung.le ⟨2005, 8, 4⟩ || vor2010Ausgenommen

/-! ### Alte Kennzeichen (Abs 15) -/

/-- Kennzeichentafeln, die vor der Umstellung auf das EU-Zeichen ausgegeben wurden. -/
inductive AlteTafel where
  /-- Ohne blaues EU-Feld. -/
  | ohneEuZeichen
  /-- Weiße Tafel für ein vierrädriges Leichtkraftfahrzeug (Mopedauto). -/
  | weissAmMopedauto
  deriving DecidableEq, Repr

/-- § 132 Abs 15 Satz 1 und 2: Ist die alte Tafel an diesem Tag noch gültig?
    * @key 10011384/p132/abs15/satz1
    * @key 10011384/p132/abs15/satz2 -/
def tafelGueltig (t : AlteTafel) (heute : Datum) : Bool := t == .ohneEuZeichen || heute.le ⟨2002, 12, 31⟩

/-! ### Sätze -/

/-- **Vor 1968:** Ein Pkw, der bis Ende 1967 zugelassen wurde, braucht keine Gurte, keinen Tacho und keine Scheibenwaschanlage. Blinker braucht er. Ein Tag später gilt die Ausnahme nicht. -/
theorem vor1968_ohne_gurte :
    ausgenommen ⟨1967, 12, 31⟩ .anderes .sicherheitsgurte = true ∧ ausgenommen ⟨1968, 1, 1⟩ .anderes .sicherheitsgurte = false ∧ ausgenommen ⟨1960, 5, 1⟩ .anderes .tacho = true ∧ ausgenommen ⟨1960, 5, 1⟩ .omnibus .tacho = false ∧ ausgenommen ⟨1960, 5, 1⟩ .landwirtschaftsanhaenger .tacho = false ∧
    [Ausruestung.lenkhilfe, .sichtBeiScheibenbruch, .selbstschliessendeAnhaengevorrichtung, .scheibenwaschanlage].all (ausgenommen ⟨1960, 5, 1⟩ .anderes) = true ∧ [Ausruestung.zweiteBremsleuchte, .blinker, .lichthupeAmLenkrad].any (ausgenommen ⟨1960, 5, 1⟩ .anderes) = false := by decide

/-- **Alter Traktor:** kein Blinker, kein zweites Bremslicht. Die Ausnahme zur Lichthupe gilt nur bis 25 km/h. -/
theorem vor1968_traktor :
    ausgenommen ⟨1960, 5, 1⟩ (.traktor false) .blinker = true ∧ ausgenommen ⟨1960, 5, 1⟩ .landwirtschaftsanhaenger .blinker = true ∧ ausgenommen ⟨1960, 5, 1⟩ (.traktor false) .zweiteBremsleuchte = true ∧ ausgenommen ⟨1960, 5, 1⟩ .landwirtschaftsanhaenger .zweiteBremsleuchte = false ∧
    ausgenommen ⟨1960, 5, 1⟩ (.traktor true) .lichthupeAmLenkrad = true ∧ ausgenommen ⟨1960, 5, 1⟩ (.traktor false) .lichthupeAmLenkrad = false ∧ ausgenommen ⟨1960, 5, 1⟩ (.traktor true) .tacho = true := by decide

/-- **Umbau:** Für die Gurte zählt bei einem Auto von 1995 auch nach neuem Motor im Jahr 2020 die erste Genehmigung. Wurden die Gurte selbst wesentlich umgebaut, zählt 2020. -/
theorem umbau_stichtag :
    altesRechtGilt .gurteUndAnhaengerbremse2005 (massgeblicherTag ⟨1995, 6, 1⟩ ⟨2020, 6, 1⟩ false) = true ∧ altesRechtGilt .gurteUndAnhaengerbremse2005 (massgeblicherTag ⟨1995, 6, 1⟩ ⟨2020, 6, 1⟩ true) = false := by decide

/-- **Novellen:** Vor dem Stichtag genehmigte Fahrzeuge folgen dem alten Recht. Neu zugelassen werden durften sie bei zwei der drei Vorschriften nur bis 30. September 2006. -/
theorem novellen_altes_recht :
    altesRechtGilt .gurteUndAnhaengerbremse2005 ⟨2005, 12, 31⟩ = true ∧ altesRechtGilt .gurteUndAnhaengerbremse2005 ⟨2006, 1, 1⟩ = false ∧ altesRechtGilt .anhaengerleuchten2005 ⟨2002, 5, 24⟩ = true ∧ altesRechtGilt .anhaengerleuchten2005 ⟨2002, 5, 25⟩ = false ∧
    altesRechtGilt .anhaengerRueckfahrlicht2013 ⟨2013, 2, 28⟩ = true ∧ altesRechtGilt .anhaengerRueckfahrlicht2013 ⟨2013, 3, 1⟩ = false ∧ ersteZulassungMoeglich .gurteUndAnhaengerbremse2005 ⟨2006, 9, 30⟩ = true ∧ ersteZulassungMoeglich .gurteUndAnhaengerbremse2005 ⟨2006, 10, 1⟩ = false ∧ ersteZulassungMoeglich .anhaengerRueckfahrlicht2013 ⟨2014, 1, 1⟩ = true := by decide

/-- **Bewilligung:** Ein Fahrzeug darf mit Bewilligung bleiben, wie es ist, wenn Umrüsten unvertretbar teuer wäre und die Sicherheit nicht leidet. -/
theorem altfahrzeug_bewilligung :
    bewilligungMoeglich .ja .nein = .ja ∧ bewilligungMoeglich .ja .ja = .nein ∧ bewilligungMoeglich .nein .nein = .nein ∧ bewilligungMoeglich .offen .nein = .offen := by decide

/-- **Lkw und Bus:** Tempobegrenzer und Fahrtschreiber richten sich nach dem Tag der Zulassung. -/
theorem alte_lkw :
    vomTempobegrenzerAusgenommen ⟨2004, 12, 31⟩ false = .ja ∧ vomTempobegrenzerAusgenommen ⟨2005, 1, 1⟩ false = .nein ∧ vomTempobegrenzerAusgenommen ⟨2001, 9, 30⟩ true = .ja ∧ vomTempobegrenzerAusgenommen ⟨2001, 10, 1⟩ true = .offen ∧ vomTempobegrenzerAusgenommen ⟨2001, 10, 2⟩ true = .nein ∧ vomTempobegrenzerAusgenommen ⟨2004, 12, 31⟩ true = .nein ∧
    analogerFahrtschreiberErlaubt ⟨2005, 8, 4⟩ false = true ∧ analogerFahrtschreiberErlaubt ⟨2005, 8, 5⟩ false = false ∧ analogerFahrtschreiberErlaubt ⟨2008, 1, 1⟩ true = true := by decide

/-- **Alte Kennzeichen:** Tafeln ohne EU-Zeichen gelten weiter. Nur weiße Tafeln am Mopedauto sind seit 2003 ungültig. -/
theorem alte_tafeln :
    tafelGueltig .ohneEuZeichen ⟨2026, 12, 28⟩ = true ∧ tafelGueltig .weissAmMopedauto ⟨2002, 12, 31⟩ = true ∧ tafelGueltig .weissAmMopedauto ⟨2003, 1, 1⟩ = false := by decide

end AustrianLawLean.KFG.AlteFahrzeuge

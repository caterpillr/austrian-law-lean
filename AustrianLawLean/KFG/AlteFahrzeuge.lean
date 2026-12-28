import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Inkrafttreten
import AustrianLawLean.KFG.Ausruestung
import AustrianLawLean.KFG.Bremsen
import AustrianLawLean.KFG.Leuchten

/-!
# Alte Fahrzeuge, alte Kennzeichen, alte Führerscheine: Übergangsregeln (§§ 132, 133 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 132 (`NOR40279604`), § 133 (`NOR40029623`). Ab 19. Mai 2027 gilt § 132 in einer neuen Fassung (`NOR40279611`); neu ist Abs 37 über das Pickerl, siehe `KFG.Begutachtung`. Was historische Fahrzeuge sind, steht in `KFG.HistorischeFahrzeuge`. Anstößige alte Wunschkennzeichen (§ 132 Abs 30) stehen in `KFG.Kennzeichen`.

* **Vor 1968 in Österreich zugelassen:** Solche Autos müssen keine Gurte, keine Scheibenwaschanlage und keinen Tacho haben. Sind Gurte eingebaut, müssen Sie sie anlegen (§ 106 Abs 2). Alte Traktoren brauchen auch keinen Blinker und kein zweites Bremslicht.
* **Später gebaut:** Bei den modellierten Novellen gilt für schon genehmigte Autos das alte Recht weiter. Nachrüsten müssen Sie dann nicht.
* **Nach einem Umbau:** Es bleibt beim Tag der ersten Genehmigung. Nur für das, was wesentlich umgebaut wurde, zählt die neue.
* **Alte Kennzeichen** ohne EU-Zeichen bleiben gültig.
* **Seit wann:** § 132 gilt in dieser Fassung seit 30. Juli 2026, § 133 seit 20. April 2002. Die einzelnen Übergangsregeln stammen aus der jeweiligen Novelle. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §133` 6 Treffer, `§132` keine. OGH `§132` 3, `§133` keine. VfGH `§132` 1, `§133` 1. Alle gelesen.

* **OGH 8 Ob 49/84** (`RS0065610`, 20. 6. 1984): Bei den Gurten zählt »die erstmalige Zulassung eines Kraftfahrzeuges zum Verkehr«, nicht die Genehmigung. Eine neue Zulassung nach einem Verkauf ändert nichts. Der Rechtssatz sagt auch, dass man später eingebaute Gurte nicht anlegen muss. Das passt nicht zum heutigen § 106 Abs 2, das Modell folgt hier dem Gesetz.
* **OGH 8 Ob 49/84** (`RS0065868`, 20. 6. 1984): Eine spätere Genehmigung wegen anderer technischer Merkmale nimmt dem Fahrzeug die Ausnahme nicht. Das rechnet `massgeblicherTag`.
* **OGH 2 Ob 67/81, 2 Ob 119/99k** (`RS0038646`): Wer in einem Auto ohne Gurte mitfährt, trägt deshalb kein Mitverschulden.
* **VfGH V 27/2024, 20. 6. 2024** (`ECLI:AT:VFGH:2024:V27.2024`): Der Erlass über anstößige Wunschkennzeichen ist nur eine Hilfe bei der Auslegung. Er ändert das Gesetz nicht.

## Zweifel

* **Erste Zulassung im Ausland:** Abs 2 nennt Fahrzeuge, die vor 1968 „zum Verkehr zugelassen worden sind“. Ob dafür auch eine Zulassung im Ausland zählt, sagt er nicht. Das Modell gibt `offen` an.
* **Kein Gurt, aber Kinder:** Ob ein Kind in einem Auto ohne Gurte mitfahren darf, steht nicht hier, sondern in § 106, siehe `KFG.Kindersitz`.
* **Altes Recht:** Wer von einer neuen Vorschrift ausgenommen ist, muss meist die frühere erfüllen. Das sagen die meisten Absätze ausdrücklich, Abs 2 nicht. Was früher galt, rechnet das Modell nicht.
* **Blinker am Anhänger:** Abs 2 lit f nennt „landwirtschaftlichen Zugmaschinen und Anhängern“. Ob das nur Anhänger in der Landwirtschaft meint, ist nicht klar. Für andere Anhänger gibt das Modell `offen` an.
* **Tempobegrenzer, 1. Oktober 2001:** Das Gesetz sagt „zwischen dem 1. Oktober 2001 und dem 1. Jänner 2005“. Ob der erste Tag dazugehört, bleibt `offen`.
* **Stichtage ohne Datum:** Die Abs 11, 12, 13, 17, 19, 27 und 29 Z 3 nennen nur das Inkrafttreten einer Vorschrift. Den Tag nimmt das Modell aus den Fassungen im RIS: 25. Mai 2002 (§ 4 Abs 5, § 6 Abs 7a, § 14 Abs 4a), 13. August 2003 (§ 18 Abs 1), 31. Dezember 2004 (§ 6 Abs 6), 19. August 2009 (§ 27a) und 26. Februar 2013 (§ 14 Abs 6c, § 16 Abs 6).
* **Analoger Fahrtschreiber:** Die österreichische Übergangsregel sagt, was bei der ersten Zulassung nötig war. Für Fahrten in andere EU-Staaten verlangt Art 3 Abs 4 der Verordnung (EU) 165/2014 seit 2025 ein intelligentes Gerät. Die Frist von drei Jahren und ihr Beginn stehen im Unionsrecht, das Modell nennt nur das Ergebnis.

## Nicht modelliert

* @nicht-modelliert 10011384/p132/abs1: Fristen bis 1971 und 1972 für Fahrzeuge aus der Zeit vor 1968, abgelaufen.
* @nicht-modelliert 10011384/p132/abs3: Mopeds aus der Zeit vor 1968, Frist bis 30. Juni 1973 abgelaufen.
* @nicht-modelliert 10011384/p132/abs4/satz2: Die Bewilligung gilt auch für spätere Besitzer und steht im Typenschein.
* @nicht-modelliert 10011384/p132/abs5: Der Minister kann den Landeshauptmann mit dem Verfahren betrauen.
* @nicht-modelliert 10011384/p132/abs6: Vordere Kennzeichentafeln von Motorrädern waren abzuliefern.
* @nicht-modelliert 10011384/p132/abs7: Was Verordnungen für alte Fahrzeuge vorsehen können.
* @nicht-modelliert 10011384/p132/abs9: Führerscheine nach dem FSG zählen wie die früheren.
* @nicht-modelliert 10011384/p132/abs10: Längere Pickerl-Fristen seit 2003, durch spätere Fassungen überholt.
* @nicht-modelliert 10011384/p132/abs11/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs14: Alte Kennzeichen der Bundesbahnen und der Post.
* @nicht-modelliert 10011384/p132/abs15/satz3: Tausch der weißen Tafel, Frist abgelaufen.
* @nicht-modelliert 10011384/p132/abs15/satz4: Bestellung von Tafeln ab 1. Oktober 2002.
* @nicht-modelliert 10011384/p132/abs15/satz5: Anträge ab 1. Oktober 2002.
* @nicht-modelliert 10011384/p132/abs16: Fahrschulen aus der Zeit vor 2003.
* @nicht-modelliert 10011384/p132/abs17/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs18/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs21/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs22/satz2: Es gelten die früheren Vorschriften.
* @nicht-modelliert 10011384/p132/abs23: Verbrauch und CO₂ bei N1, Fristen bis 2007 abgelaufen.
* @nicht-modelliert 10011384/p132/abs24: Frühere Umweltkennzeichnungen dürfen weg.
* @nicht-modelliert 10011384/p132/abs25: Zulassung ohne Daten in der Datenbank bis Ende 2007, abgelaufen.
* @nicht-modelliert 10011384/p132/abs26: Blaulicht für Entstördienste bis 30. Juni 2008, abgelaufen.
* @nicht-modelliert 10011384/p132/abs29/satz1: Einleitung.
* @nicht-modelliert 10011384/p132/abs29/z2: Alte Invalidenkraftfahrzeuge dürfen weiterfahren.
* @nicht-modelliert 10011384/p132/abs30/satz1: Alte Wunschkennzeichen dürfen bis zum Ablauf der 15 Jahre bleiben.
* @nicht-modelliert 10011384/p132/abs29/z5: Alte Pickerl-Vorräte bis Ende 2014, abgelaufen.
* @nicht-modelliert 10011384/p132/abs29/z6: Verfahren aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs29/z7: Ausbildung von Fahrschullehrern aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs29/z8: Übungsfahrten aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs29/z9: Verfahren aus dem Jahr 2013.
* @nicht-modelliert 10011384/p132/abs31: Zu welcher Klasse alte Motorräder gehören.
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
-- Modultabelle: §§ 132, 133 KFG: Übergangsregeln für alte Fahrzeuge (vor 1968 ohne Gurte und Tacho, Stichtage späterer Novellen, Umbau, Bewilligung), Kennzeichen ohne EU-Zeichen | `vor1968_ohne_gurte`, `umbau_stichtag`, `novellen_altes_recht`, `alte_fahrzeuge_ausruestung`, `alte_tafeln`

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
  | andererAnhaenger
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

/-- § 132 Abs 2: Ist das Fahrzeug von dieser Ausrüstungspflicht ausgenommen, weil es vor 1968 zum ersten Mal zugelassen wurde? `inOesterreich`: Diese Zulassung war in Österreich, sonst bleibt es `offen`. `nein` heißt nur, dass Abs 2 nicht befreit; ob das Fahrzeug die Ausrüstung überhaupt braucht, sagen die §§ 4 bis 24.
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
def ausgenommen (ersteZulassung : Datum) (inOesterreich : Bool) (f : Fahrzeug) (a : Ausruestung) : Wertung :=
  if !ersteZulassung.lt Inkrafttreten.kfgBeginn then .nein
  else Wertung.und (if inOesterreich then .ja else .offen) (match a, f with
    | .zweiteBremsleuchte, .traktor _ => .ja
    | .zweiteBremsleuchte, _ => .nein
    | .blinker, .traktor _ | .blinker, .landwirtschaftsanhaenger => .ja
    | .blinker, .andererAnhaenger => .offen
    | .blinker, _ => .nein
    | .lichthupeAmLenkrad, .traktor bis25 => Wertung.ofBool bis25
    | .lichthupeAmLenkrad, _ => .nein
    | .tacho, .omnibus | .tacho, .landwirtschaftsanhaenger | .tacho, .andererAnhaenger => .nein
    | _, _ => .ja)

/-- § 132 Abs 4 Satz 1: Kann der Minister bewilligen, dass ein altes Fahrzeug bleibt, wie es ist? Nur wenn das Umrüsten unvertretbar viel kostet und die Sicherheit nicht leidet.
    * @key 10011384/p132/abs4/satz1 -/
def bewilligungMoeglich (kostenUnvertretbar sicherheitGefaehrdet : Wertung) : Wertung := Wertung.und kostenUnvertretbar sicherheitGefaehrdet.nicht

/-! ### Stichtage späterer Novellen -/

/-- § 132 Abs 8: Welcher Tag zählt für eine Ausnahme, wenn das Fahrzeug nach einem Umbau noch einmal genehmigt wurde? Der erste, außer es geht gerade um das wesentlich geänderte Merkmal.
    * @key 10011384/p132/abs8 -/
def massgeblicherTag (ersteGenehmigung neueGenehmigung : Datum) (merkmalUmgebaut : Bool) : Datum := if merkmalUmgebaut then neueGenehmigung else ersteGenehmigung

/-- Vorschriften, die für früher genehmigte Fahrzeuge nicht gelten. -/
inductive Vorschrift where
  /-- Abs 11: § 4 Abs 5 (Gurte) in der Fassung von 2002, bei Lkw der Klasse N2, vierrädrigen Leichtfahrzeugen, Dreirädern und Quads. -/
  | gurteLkwUndQuad2002
  /-- Abs 12: § 6 Abs 7a (Antiblockiersystem) in der Fassung von 2002. -/
  | antiblockiersystem2002
  /-- Abs 13: § 14 Abs 4a (Nebelschlussleuchte). -/
  | nebelschlussleuchte2002
  /-- Abs 17: § 18 Abs 1 (dritte Bremsleuchte) in der Fassung von 2003, beim Pkw. -/
  | dritteBremsleuchte2003
  /-- Abs 19: § 6 Abs 6 (Dauerbremse) in der Fassung von 2004, bei selbstfahrenden Arbeitsmaschinen, die auf einem Lkw der Klasse N3 aufbauen. -/
  | dauerbremseArbeitsmaschine2004
  /-- Abs 21: § 4 Abs 5 (Gurte) und § 6 Abs 11 (Bremsen am Anhänger) in der Fassung von 2005. -/
  | gurteUndAnhaengerbremse2005
  /-- Abs 22: § 16 Abs 1 (Leuchten und Rückstrahler am Anhänger) in der Fassung von 2005. -/
  | anhaengerleuchten2005
  /-- Abs 27: § 27a (Fahrzeuge nach EU-Recht) in der Fassung von 2009. -/
  | euFahrzeuge2009
  /-- Abs 29 Z 3: § 14 Abs 6c und § 16 Abs 6 (auffällige Markierungen). -/
  | konturmarkierung2013
  /-- Abs 29 Z 4: § 16 Abs 5 (Rückfahrscheinwerfer am Anhänger) in der Fassung von 2013. -/
  | anhaengerRueckfahrlicht2013
  deriving DecidableEq, Repr

/-- Ab diesem Tag genehmigte Fahrzeuge müssen die Vorschrift erfüllen. -/
def stichtag : Vorschrift → Datum
  | .gurteLkwUndQuad2002 | .antiblockiersystem2002 | .nebelschlussleuchte2002 | .anhaengerleuchten2005 => ⟨2002, 5, 25⟩
  | .dritteBremsleuchte2003 => ⟨2003, 8, 13⟩
  | .dauerbremseArbeitsmaschine2004 => ⟨2004, 12, 31⟩
  | .gurteUndAnhaengerbremse2005 => ⟨2006, 1, 1⟩
  | .euFahrzeuge2009 => ⟨2009, 8, 19⟩
  | .konturmarkierung2013 => ⟨2013, 2, 26⟩
  | .anhaengerRueckfahrlicht2013 => ⟨2013, 3, 1⟩

/-- § 132 Abs 11 bis 13, 17, 19, 21, 22, 27 und 29 Z 3 und 4: Gilt die Vorschrift für ein Fahrzeug nicht, das an diesem Tag genehmigt wurde? Für welche Fahrzeuge der Absatz überhaupt gilt, steht bei `Vorschrift`.
    * @key 10011384/p132/abs11/satz1
    * @key 10011384/p132/abs12/satz1
    * @key 10011384/p132/abs13
    * @key 10011384/p132/abs17/satz1
    * @key 10011384/p132/abs19
    * @key 10011384/p132/abs21/satz1
    * @key 10011384/p132/abs22/satz1
    * @key 10011384/p132/abs27
    * @key 10011384/p132/abs29/z3/satz1
    * @key 10011384/p132/abs29/z3/satz2
    * @key 10011384/p132/abs29/z4 -/
def altesRechtGilt (v : Vorschrift) (genehmigt : Datum) : Bool := genehmigt.lt (stichtag v)

/-- Dasselbe als Eingabe `alt` für die Module zu Gurten, Bremsen und Leuchten: Dort bleibt das Ergebnis bei `ja` offen. -/
def alt (v : Vorschrift) (genehmigt : Datum) : Wertung := Wertung.ofBool (altesRechtGilt v genehmigt)

/-- § 132 Abs 12 Satz 2, Abs 21 Satz 3 und Abs 22 Satz 3: Darf ein Fahrzeug nach altem Recht an diesem Tag noch zum ersten Mal zugelassen werden? Beim Antiblockiersystem bis einen Monat nach dem Stichtag, bei den Novellen von 2005 bis 30. September 2006. Die anderen Absätze nennen keine solche Grenze.
    * @key 10011384/p132/abs12/satz2
    * @key 10011384/p132/abs21/satz3
    * @key 10011384/p132/abs22/satz3 -/
def ersteZulassungMoeglich (v : Vorschrift) (zulassung : Datum) : Bool :=
  match v with
  | .antiblockiersystem2002 => zulassung.le ((stichtag v).plusMonate 1)
  | .gurteUndAnhaengerbremse2005 | .anhaengerleuchten2005 => zulassung.le ⟨2006, 9, 30⟩
  | _ => true

/-- § 132 Abs 2, 11 und 21 mit § 4 Abs 5: Muss dieser Sitz einen Gurt haben? Bei erster Zulassung vor 1968 in Österreich nicht. Für andere Fahrzeuge, die vor 2006 genehmigt wurden, bleibt es `offen`, weil dann eine frühere Fassung zählt. -/
def gurtNoetigNachAlter (ersteZulassung genehmigt : Datum) (inOesterreich : Bool) (f : Ausruestung.Gurtfahrzeug) (feuerwehrOderHeer : Bool) (s : Ausruestung.Sitz) : Wertung :=
  if ausgenommen ersteZulassung inOesterreich .anderes .sicherheitsgurte == .ja then .nein
  else Ausruestung.gurtNoetig f feuerwehrOderHeer s (alt .gurteUndAnhaengerbremse2005 genehmigt)

/-- § 132 Abs 18: Ist ein altes Fahrzeug vom Tempobegrenzer in der Fassung von 2004 ausgenommen? `mittlereKlasse`: Bus über 5.000 bis 10.000 kg oder Lkw der Klasse N2; zwischen Oktober 2001 und Ende 2004 zugelassen, mussten sie bis spätestens 1. Jänner 2007 nachrüsten.
    * @key 10011384/p132/abs18/satz1
    * @key 10011384/p132/abs18/satz3 -/
def vomTempobegrenzerAusgenommen (zugelassen : Datum) (mittlereKlasse : Bool) : Wertung :=
  if !zugelassen.lt ⟨2005, 1, 1⟩ then .nein
  else if !mittlereKlasse || zugelassen.lt ⟨2001, 10, 1⟩ then .ja
  else if zugelassen = ⟨2001, 10, 1⟩ then .offen else .nein

/-- § 132 Abs 20: Durfte ein Fahrzeug mit analogem Fahrtschreiber an diesem Tag zum ersten Mal zugelassen werden? Bis 4. August 2005 ja, danach nur mit digitalem Gerät. Gilt für Fahrzeuge, die unter die EU-Regeln über Lenkzeiten fallen.
    * @key 10011384/p132/abs20 -/
def analogErstmalsZulassbar (zulassung : Datum) : Bool := zulassung.le ⟨2005, 8, 4⟩

/-- § 132 Abs 20 und 28 mit Art 3 Abs 4 VO (EU) 165/2014: Darf der analoge Fahrtschreiber heute bleiben? `unterEuRegeln`: Das Fahrzeug fällt unter die EU-Regeln über Lenkzeiten, sonst antwortet die Funktion nicht. `andererEuStaat`: Es fährt auch in einem anderen EU-Staat; dann ist seit 2025 ein intelligentes Gerät nötig. `vor2010Ausgenommen`: Es war vor 2010 nach § 24 Abs 2a ausgenommen.
    * @key 10011384/p132/abs28 -/
def analogDarfBleiben (unterEuRegeln andererEuStaat : Bool) (ersteZulassung : Datum) (vor2010Ausgenommen : Bool) : Wertung :=
  if !unterEuRegeln then .offen else if andererEuStaat then .nein else Wertung.ofBool (analogErstmalsZulassbar ersteZulassung || vor2010Ausgenommen)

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

/-- **Vor 1968:** Ein Pkw, der bis Ende 1967 in Österreich zugelassen wurde, braucht keine Gurte, keinen Tacho und keine Scheibenwaschanlage. Blinker braucht er. Ein Tag später gilt die Ausnahme nicht. War die erste Zulassung im Ausland, bleibt es offen. -/
theorem vor1968_ohne_gurte :
    ausgenommen ⟨1967, 12, 31⟩ true .anderes .sicherheitsgurte = .ja ∧ ausgenommen ⟨1968, 1, 1⟩ true .anderes .sicherheitsgurte = .nein ∧ ausgenommen ⟨1967, 12, 31⟩ false .anderes .sicherheitsgurte = .offen ∧ ausgenommen ⟨1968, 1, 1⟩ false .anderes .sicherheitsgurte = .nein ∧ ausgenommen ⟨1960, 5, 1⟩ false .anderes .blinker = .nein ∧
    ausgenommen ⟨1960, 5, 1⟩ true .anderes .tacho = .ja ∧ [Fahrzeug.omnibus, .landwirtschaftsanhaenger, .andererAnhaenger].all (fun f => ausgenommen ⟨1960, 5, 1⟩ true f .tacho == .nein) = true ∧
    [Ausruestung.lenkhilfe, .sichtBeiScheibenbruch, .selbstschliessendeAnhaengevorrichtung, .scheibenwaschanlage].all (fun a => ausgenommen ⟨1960, 5, 1⟩ true .anderes a == .ja) = true ∧ [Ausruestung.zweiteBremsleuchte, .blinker, .lichthupeAmLenkrad].all (fun a => ausgenommen ⟨1960, 5, 1⟩ true .anderes a == .nein) = true := by decide

/-- **Alter Traktor:** kein Blinker, kein zweites Bremslicht. Die Ausnahme zur Lichthupe gilt nur bis 25 km/h. Bei Anhängern außerhalb der Landwirtschaft bleibt der Blinker offen. -/
theorem vor1968_traktor :
    ausgenommen ⟨1960, 5, 1⟩ true (.traktor false) .blinker = .ja ∧ ausgenommen ⟨1960, 5, 1⟩ true .landwirtschaftsanhaenger .blinker = .ja ∧ ausgenommen ⟨1960, 5, 1⟩ true .andererAnhaenger .blinker = .offen ∧ ausgenommen ⟨1960, 5, 1⟩ true (.traktor false) .zweiteBremsleuchte = .ja ∧ ausgenommen ⟨1960, 5, 1⟩ true .landwirtschaftsanhaenger .zweiteBremsleuchte = .nein ∧
    ausgenommen ⟨1960, 5, 1⟩ true (.traktor true) .lichthupeAmLenkrad = .ja ∧ ausgenommen ⟨1960, 5, 1⟩ true (.traktor false) .lichthupeAmLenkrad = .nein ∧ ausgenommen ⟨1960, 5, 1⟩ true (.traktor true) .tacho = .ja := by decide

/-- **Umbau:** Für die Gurte zählt bei einem Auto von 1995 auch nach neuem Motor im Jahr 2020 die erste Genehmigung. Wurden die Gurte selbst wesentlich umgebaut, zählt 2020. -/
theorem umbau_stichtag :
    altesRechtGilt .gurteUndAnhaengerbremse2005 (massgeblicherTag ⟨1995, 6, 1⟩ ⟨2020, 6, 1⟩ false) = true ∧ altesRechtGilt .gurteUndAnhaengerbremse2005 (massgeblicherTag ⟨1995, 6, 1⟩ ⟨2020, 6, 1⟩ true) = false := by decide

/-- **Novellen:** Vor dem Stichtag genehmigte Fahrzeuge folgen dem alten Recht. Neu zugelassen werden durften sie bei drei Vorschriften nur noch kurze Zeit. -/
theorem novellen_altes_recht :
    [(Vorschrift.gurteLkwUndQuad2002, (⟨2002, 5, 24⟩ : Datum), (⟨2002, 5, 25⟩ : Datum)), (.antiblockiersystem2002, ⟨2002, 5, 24⟩, ⟨2002, 5, 25⟩), (.nebelschlussleuchte2002, ⟨2002, 5, 24⟩, ⟨2002, 5, 25⟩), (.anhaengerleuchten2005, ⟨2002, 5, 24⟩, ⟨2002, 5, 25⟩),
     (.dritteBremsleuchte2003, ⟨2003, 8, 12⟩, ⟨2003, 8, 13⟩), (.dauerbremseArbeitsmaschine2004, ⟨2004, 12, 30⟩, ⟨2004, 12, 31⟩), (.gurteUndAnhaengerbremse2005, ⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩), (.euFahrzeuge2009, ⟨2009, 8, 18⟩, ⟨2009, 8, 19⟩),
     (.konturmarkierung2013, ⟨2013, 2, 25⟩, ⟨2013, 2, 26⟩), (.anhaengerRueckfahrlicht2013, ⟨2013, 2, 28⟩, ⟨2013, 3, 1⟩)].all (fun (v, vorher, ab) => altesRechtGilt v vorher && !altesRechtGilt v ab) = true ∧
    ersteZulassungMoeglich .antiblockiersystem2002 ⟨2002, 6, 25⟩ = true ∧ ersteZulassungMoeglich .antiblockiersystem2002 ⟨2002, 6, 26⟩ = false ∧ ersteZulassungMoeglich .gurteUndAnhaengerbremse2005 ⟨2006, 9, 30⟩ = true ∧ ersteZulassungMoeglich .gurteUndAnhaengerbremse2005 ⟨2006, 10, 1⟩ = false ∧ ersteZulassungMoeglich .anhaengerleuchten2005 ⟨2006, 10, 1⟩ = false ∧
    ersteZulassungMoeglich .anhaengerRueckfahrlicht2013 ⟨2014, 1, 1⟩ = true := by decide +kernel

/-- **Ausrüstung alter Fahrzeuge:** Ein Auto von 1965 braucht keine Gurte, eines von 2006 schon. Dazwischen bleibt es offen, weil frühere Fassungen zählen. Ebenso bleiben Antiblockiersystem, Auflaufbremse, dritte Bremsleuchte, Markierungen und die Leuchten am Anhänger offen, wenn das Fahrzeug vor dem Stichtag genehmigt wurde. -/
theorem alte_fahrzeuge_ausruestung :
    gurtNoetigNachAlter ⟨1965, 5, 1⟩ ⟨1965, 4, 1⟩ true .autoOderLieferwagen false .sitzreihe = .nein ∧ gurtNoetigNachAlter ⟨1965, 5, 1⟩ ⟨1965, 4, 1⟩ false .autoOderLieferwagen false .sitzreihe = .offen ∧ gurtNoetigNachAlter ⟨2005, 12, 31⟩ ⟨2005, 12, 31⟩ true .autoOderLieferwagen false .sitzreihe = .offen ∧ gurtNoetigNachAlter ⟨2006, 1, 1⟩ ⟨2006, 1, 1⟩ true .autoOderLieferwagen false .sitzreihe = .ja ∧
    Bremsen.absNoetig (.gueter .n3) 90 3 (alt .antiblockiersystem2002 ⟨2002, 5, 24⟩) = .offen ∧ Bremsen.absNoetig (.gueter .n3) 90 3 (alt .antiblockiersystem2002 ⟨2002, 5, 25⟩) = .ja ∧ Bremsen.bremsartReicht ⟨3500, false, false⟩ 2000 3500 (.auflaufbremse (alt .gurteUndAnhaengerbremse2005 ⟨2005, 12, 31⟩)) = .offen ∧ Bremsen.bremsartReicht ⟨3500, false, false⟩ 2000 3500 (.auflaufbremse (alt .gurteUndAnhaengerbremse2005 ⟨2006, 1, 1⟩)) = .ja ∧
    Leuchten.bremslichterPflicht (.pkw (alt .dritteBremsleuchte2003 ⟨2003, 8, 12⟩)) = none ∧ Leuchten.bremslichterPflicht (.pkw (alt .dritteBremsleuchte2003 ⟨2003, 8, 13⟩)) = some 3 ∧ Leuchten.hintenRichtig (.anhaenger false (alt .anhaengerleuchten2005 ⟨2002, 5, 24⟩)) 2 2 .dreieckSpitzeOben = .offen ∧ Leuchten.hintenRichtig (.anhaenger false (alt .anhaengerleuchten2005 ⟨2002, 5, 25⟩)) 2 2 .dreieckSpitzeOben = .ja ∧
    Leuchten.rueckfahrscheinwerferAnhaenger 2000 500 false (alt .anhaengerRueckfahrlicht2013 ⟨2013, 2, 28⟩) = none ∧ Leuchten.rueckfahrscheinwerferAnhaenger 2000 500 false (alt .anhaengerRueckfahrlicht2013 ⟨2013, 3, 1⟩) = some 1 ∧ Leuchten.konturPflicht (.lkw 12000) false false (alt .konturmarkierung2013 ⟨2013, 2, 25⟩) 2550 900 .vollkonturHinten = .offen ∧ Leuchten.konturPflicht (.lkw 12000) false false (alt .konturmarkierung2013 ⟨2013, 2, 26⟩) 2550 900 .vollkonturHinten = .ja := by decide +kernel

/-- **Bewilligung:** Ein Fahrzeug darf mit Bewilligung bleiben, wie es ist, wenn Umrüsten unvertretbar teuer wäre und die Sicherheit nicht leidet. -/
theorem altfahrzeug_bewilligung :
    bewilligungMoeglich .ja .nein = .ja ∧ bewilligungMoeglich .ja .ja = .nein ∧ bewilligungMoeglich .nein .nein = .nein ∧ bewilligungMoeglich .offen .nein = .offen := by decide

/-- **Lkw und Bus:** Tempobegrenzer und Fahrtschreiber richten sich nach dem Tag der Zulassung. Wer in andere EU-Staaten fährt, darf den analogen Fahrtschreiber nicht behalten. -/
theorem alte_lkw :
    vomTempobegrenzerAusgenommen ⟨2004, 12, 31⟩ false = .ja ∧ vomTempobegrenzerAusgenommen ⟨2005, 1, 1⟩ false = .nein ∧ vomTempobegrenzerAusgenommen ⟨2001, 9, 30⟩ true = .ja ∧ vomTempobegrenzerAusgenommen ⟨2001, 10, 1⟩ true = .offen ∧ vomTempobegrenzerAusgenommen ⟨2001, 10, 2⟩ true = .nein ∧ vomTempobegrenzerAusgenommen ⟨2004, 12, 31⟩ true = .nein ∧
    analogErstmalsZulassbar ⟨2005, 8, 4⟩ = true ∧ analogErstmalsZulassbar ⟨2005, 8, 5⟩ = false ∧ analogDarfBleiben true false ⟨2004, 3, 1⟩ false = .ja ∧ analogDarfBleiben true true ⟨2004, 3, 1⟩ false = .nein ∧ analogDarfBleiben true false ⟨2008, 1, 1⟩ false = .nein ∧ analogDarfBleiben true false ⟨2008, 1, 1⟩ true = .ja ∧ analogDarfBleiben true true ⟨2008, 1, 1⟩ true = .nein ∧ analogDarfBleiben false false ⟨2004, 3, 1⟩ false = .offen := by decide

/-- **Alte Kennzeichen:** Tafeln ohne EU-Zeichen gelten weiter. Nur weiße Tafeln am Mopedauto sind seit 2003 ungültig. -/
theorem alte_tafeln :
    tafelGueltig .ohneEuZeichen ⟨2026, 12, 28⟩ = true ∧ tafelGueltig .weissAmMopedauto ⟨2002, 12, 31⟩ = true ∧ tafelGueltig .weissAmMopedauto ⟨2003, 1, 1⟩ = false := by decide

end AustrianLawLean.KFG.AlteFahrzeuge

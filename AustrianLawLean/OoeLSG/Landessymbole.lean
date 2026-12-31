import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Landessymbolegesetz (LSG OÖ): Führung des Landeswappens, Verleihung, Erlöschen, Widerruf, Geldstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: § 7 (`LOO40014554`), § 8 (`LOO12008238`), § 9 (`LOO12008239`) und § 13 (`LOO40014556`), Gesetzesnummer `10000563`
(Landesrecht Oberösterreich). Wortlaut aus dem RIS, Fassungen am 31. Dezember 2026. § 7 Abs 1 und § 13 gelten in dieser Fassung seit
1. Jänner 2014 (LGBl. Nr. 90/2013: Landesverwaltungsgericht). Das Gesetz selbst gilt seit 1. November 1997 (§ 14 Abs 1 und Kundmachung); vor diesem Tag gibt `fuehrungVerboten` `offen`.
Die früheren Fassungen von § 7 Abs 1 und § 13 sind nicht gelesen: Für Zeitpunkte vor dem 1. Jänner 2014 geben die Funktionen,
die § 7 Abs 1 oder § 13 betreffen, `offen` (bzw. `none`, wo es um eine Geldstrafe geht). Verleihung und Erlöschen haben keinen
Zeitpunkt; sie setzen einen Sachverhalt nach 1997 voraus.

Modelliert:
* § 7 Abs 2 und § 8 Abs 4: das Verbot, das Landeswappen ohne Grundlage zu führen, mit den Grundlagen des § 7 Abs 1, § 7 Abs 2
  und § 8 (`fuehrungVerboten`).
* § 8 Abs 1: die Verleihung „kann … erteilt werden“ als Ermessen, das nur ausgeschlossen werden kann (`verleihungMoeglich`).
* § 9 Abs 1: das Erlöschen ohne weiteres (`erlischt`, Tatsachen der lit a und b).
* § 9 Abs 2: der Widerruf, der zu erfolgen hat (`widerrufPflicht`).
* § 13 Abs 1: Geldstrafe bis 2.200 Euro (`geldstrafeZulaessig`, in Cent).

Nicht modelliert: § 6 (Verwendung der Farben, Untersagung durch die Bezirksverwaltungsbehörde: Abwägung „Herabsetzung des
Ansehens“, eine Wertung ohne Rechenregel), § 7 Abs 3 zweiter Satz (Begriff der Führung, Beispiele), § 8 Abs 2 und 3 (Umfang, Auflagen,
Form der Darstellung: Bescheidinhalt und Beschreibung), § 10 (würdige Verwendung), § 11 (Untersagung der unbefugten Führung:
Wertung des Ansehens), § 12 Abs 1 und 2 (Zuständigkeit für Siegel und Rundsiegel); § 12 Abs 3 (unzulässige sonstige Rundsiegel) ist
nicht gerechnet, obwohl § 13 Abs 1 Z 5 jede Zuwiderhandlung gegen § 12 bestraft; § 13 Abs 1 Z 1 bis 6 als Tatbestände
(Wertungen wie „herabsetzend“), § 13 Abs 2 (Verfall), §§ 3 bis 5 (Wappen, Siegel, Hymne: Beschreibung), § 14 (Außerkrafttreten; Abs 2 lässt alte Berechtigungen weitergelten, sie zählen als `verliehen`). Die Strafbestimmung
gilt nur, soweit es sich nicht um Bundessachen handelt; das ist nicht gerechnet.
Die Wertung „anzunehmen ist, daß sie das Landeswappen als Ehrenzeichen führt“ (§ 8 Abs 1) ist als eigene Eingabe `prognose` gefasst.

## Lesarten (nicht im Wortlaut entschieden)

* **Grundlagen für die Führung.** § 7 Abs 1 nennt Organe und Einrichtungen des Landes, die Personalvertretung
  seiner Bediensteten und die durch Landesgesetz eingerichteten Körperschaften öffentlichen Rechts, § 7 Abs 2 erster Fall andere Landesgesetze,
  § 8 die Verleihung. Die Funktion `fuehrungVerboten` behandelt jede als Grundlage, die das Verbot aufhebt.
* **Verleihung als Ermessen.** „Kann … erteilt werden“ gibt keine Pflicht: Ist die Voraussetzung ausgeschlossen, ist die Antwort
  `nein`; sonst `offen`, nie `ja`.
* **Prognose als Voraussetzung beider Alternativen.** Die Lesart verknüpft die Prognose `prognose` mit „und“ an die Alternative
  ‚Leistungen oder Verdienste‘. Der Wortlaut ordnet das nicht ausdrücklich zu; das ist eine Lesart.
* **Erlöschen mit Tatsachen.** Das Erlöschen nach § 9 Abs 1 tritt ohne Bescheid ein. Die Tatsachen (Tod, Wahlrechtsausschluss,
  Konkurs- oder Ausgleichsverfahren, Untergang, Sitzverlegung ins Ausland, Zweckänderung) sind Eingaben, je nach Personenart.

## Annahmen

* Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. Der Wahlrechtsausschluss und die Sitzverlegung gelten je für die
  Personenart, die § 9 Abs 1 lit a beziehungsweise b nennt.
* Die Geldstrafe ist der verhängte Betrag in Cent; eine Untergrenze hat das Gesetz nicht.
* Ein Verein, der sich auflöst, aber noch abzuwickeln ist, gilt nicht als untergegangen; die Funktion `erlischt` setzt das Ende der
  Rechtspersönlichkeit voraus (Lesart).

## Geltungsbeginn

§ 7 Abs 1, § 13 und die Wortwahl „Landesverwaltungsgericht“ gelten seit 1. Jänner 2014. Vor diesem Tag geben `fuehrungVerboten` für
die Grundlage des § 7 Abs 1 und `geldstrafeZulaessig` `offen` bzw. `none`. Die Verleihung nach § 8 und das Erlöschen nach § 9 sind in
der Fassung von 1997 geprüft, die im RIS unverändert steht.

## Rechtsprechung

Keine Entscheidung im RIS gefunden: Die Suche nach dem Titel ‚Landesgesetz über die oberösterreichischen Landessymbole‘ ergab keinen
Rechtssatz (Vwgh, Lvwg, Vfgh; Abruf 2026-12-30). Die Lesarten oben sind daher nicht gerichtlich bestätigt.

## Befunde

* Ohne Grundlage ist die Führung verboten; mit einer Grundlage nicht (`ooeLSG_fuehrung_ohne_grundlage`).
* Eine Verleihung ist nie zwingend (`ooeLSG_verleihung_kann`).
* Der Höchstbetrag der Geldstrafe ist 2.200 Euro (220 000 Cent); ab 2014 gilt er (`ooeLSG_geldstrafe_grenze`).

## Stand der Suche

Keine Materialien gelesen. Der Wortlaut der Fassung vor 2014 ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9, 13 LSG OÖ (Landessymbole Oberösterreich) | `ooeLSG_fuehrung_ohne_grundlage`, `ooeLSG_verleihung_kann`, `ooeLSG_geldstrafe_grenze`

namespace AustrianLawLean.OoeLSG.Landessymbole

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung von § 7 Abs 1 und § 13 (LGBl. Nr. 90/2013, Inkrafttreten 1. Jänner 2014). -/
def fassungBeginn : Datum := ⟨2014, 1, 1⟩

/-- Das Gesetz gilt seit 1. November 1997 (Kundmachung; die Fassung von 1997 steht im RIS unverändert, § 14 Abs 1 ist die
    einzige Aufhebung).
    @nicht-modelliert p7/abs3: Begriff der Führung (Wertung als Eingabe `fuehrung`; die Beispiele des zweiten Satzes sind keine Rechenregel).
    @nicht-modelliert p8/abs2: Umfang und Auflagen des Verleihungsbescheids, Inhalt eines Bescheids.
    @nicht-modelliert p8/abs3: Form der Darstellung, eine Beschreibung ohne Rechtsfolge.
    @nicht-modelliert p13/abs2: Verfall, eine Rechtsfolge ohne Zahl. -/
def gesetzBeginn : Datum := ⟨1997, 11, 1⟩

/-- Gilt die Fassung ab 2014 am Tag `stichtag`? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Die Grundlage, auf der jemand das Landeswappen führen darf (§ 7 Abs 1 und 2, § 8 Abs 1).
    @key p7/abs1
    @key p7/abs2 -/
inductive Befugnis where
  /-- Landtag, Landesregierung, Landesverwaltungsgericht, Verwaltungsbehörden, Ämter, Institute, Anstalten und Betriebe
      des Landes, die durch Landesgesetz eingerichtete Personalvertretung der Bediensteten des Landes und die durch
      Landesgesetz eingerichteten Körperschaften öffentlichen Rechts (§ 7 Abs 1). -/
  | organ
  /-- Berechtigung auf Grund eines anderen Landesgesetzes (§ 7 Abs 2 erster Fall). -/
  | anderesLandesgesetz
  /-- Berechtigung nach einer Verleihung nach § 8 Abs 1. -/
  | verliehen
  /-- Keine der Grundlagen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 7 Abs 2 und § 8 Abs 4: Die Führung des Landeswappens ist verboten, außer in den Fällen des § 7 Abs 1 und des § 8 Abs 1.
    `ja` heißt „verboten“, `nein` „nicht verboten“. `fuehrung` ist die Wertung, ob die Handlung eine Führung im Sinn des § 7 Abs 3
    ist. Die Grundlage des § 7 Abs 1 gilt erst seit 2014; vor diesem Tag gibt die Funktion `offen`. Vor dem 1. November 1997
    gibt sie für jede Grundlage `offen`, weil das Gesetz dann nicht galt.
    @key p7/abs2
    @key p8/abs4 -/
def fuehrungVerboten (stichtag : Datum) (fuehrung : Wertung) (b : Befugnis) : Wertung :=
  let grundVerbot : Wertung :=
    match b with
    | .keine => ja
    | .organ => if inFassung stichtag then nein else offen
    | _ => nein
  if Datum.le gesetzBeginn stichtag then und fuehrung grundVerbot else offen

/-- § 8 Abs 1: Das Recht zur Führung „kann“ auf Antrag erteilt werden, wenn besondere Leistungen vollbracht werden oder
    hervorragende Verdienste erworben wurden und anzunehmen ist, dass sie das Landeswappen als Ehrenzeichen führen. Die
    Voraussetzungen sind `leistung`, `verdienste` (Wertungen, alternativ) und `prognose` (Wertung, verknüpft mit „und“). Die Antwort ist
    nie `ja`: Die Verleihung ist Ermessen. `nein` heißt: keine Voraussetzung, also keine Verleihung. Sonst `offen`.
    @key p8/abs1 -/
def verleihungMoeglich (leistung verdienste prognose : Wertung) : Wertung :=
  match und (oder leistung verdienste) prognose with
  | nein => nein
  | _ => offen

/-- Tatsachen des § 9 Abs 1. Alle Felder sind Pflichtfelder; die Wertung `zweckAenderung` ist die Frage, ob die Änderung
    „wesentlich“ ist. -/
structure Erloeschenslage where
  /-- Natürliche (`true`) oder juristische Person (`false`) als Träger des Rechts. -/
  natuerlich : Bool
  /-- lit a Z 1 bzw. b Z 1: Tod der natürlichen Person, Untergang der juristischen Person oder Personengesellschaft. -/
  todOderUntergang : Bool
  /-- lit a Z 2: natürliche Person, die vom allgemeinen Wahlrecht ausgeschlossen wäre. -/
  wahlrechtAusschluss : Bool
  /-- lit b Z 2: Sitzverlegung ins Ausland (juristische Person). -/
  sitzInsAusland : Bool
  /-- lit b Z 3: wesentliche Änderung des für die Verleihung maßgebenden Zweckes (juristische Person); Wertung. -/
  zweckAenderung : Wertung
  /-- lit a Z 3 bzw. b Z 4: Konkurs- oder Ausgleichsverfahren über das Vermögen eröffnet. -/
  konkursOderAusgleich : Bool

/-- § 9 Abs 1: Das Recht erlischt ohne weiteres, wenn eine der Tatsachen der jeweiligen Personenart eintritt. Die Tatsachen der
    anderen Personenart bleiben außer Betracht. `ja` heißt „erloschen“. Bei einer juristischen Person ohne Tatsache entscheidet die
    Wertung der wesentlichen Zweckänderung; bei einer natürlichen Person ohne Tatsache ist es `nein`. Die Fassung ist seit 1997
    unverändert.
    @key p9/abs1 -/
def erlischt (l : Erloeschenslage) : Wertung :=
  if l.natuerlich then
    if l.todOderUntergang || l.wahlrechtAusschluss || l.konkursOderAusgleich then ja else nein
  else
    if l.todOderUntergang || l.sitzInsAusland || l.konkursOderAusgleich then ja else l.zweckAenderung

/-- Die Lage für den Widerruf nach § 9 Abs 2. Die Wertungen sind Pflichtfelder ohne Voreinstellung. -/
structure Widerrufslage where
  /-- § 9 Abs 2 erster Fall: die Voraussetzungen, unter denen das Recht verliehen wurde, sind weggefallen (Wertung). -/
  voraussetzungWeggefallen : Wertung
  /-- Missbrauch ist zu befürchten (Wertung). -/
  missbrauchZuBefuerchten : Wertung
  /-- Die tatsächliche Führung entspricht dem Verleihungsbescheid nicht (Tatsache). -/
  abweichend : Bool

/-- § 9 Abs 2: Die Berechtigung ist zu widerrufen, wenn einer der drei Gründe vorliegt. Eine festgestellte Tatsache ergibt `ja`,
    sonst gilt die Kleene-Verknüpfung der Wertungen. Der Widerruf ist Pflicht, kein Ermessen.
    Ab 1997 unverändert.
    @key p9/abs2 -/
def widerrufPflicht (l : Widerrufslage) : Wertung :=
  if l.abweichend then ja
  else oder l.voraussetzungWeggefallen l.missbrauchZuBefuerchten

/-- § 13 Abs 1: Verwaltungsübertretungen werden mit einer Geldstrafe bis 2.200 Euro bestraft. `betragCent` ist die verhängte Strafe
    in Cent; `ja`: innerhalb der Grenze. Vor 2014 gibt es `none`, weil die frühere Höhe nicht gelesen ist. Eine Untergrenze hat das
    Gesetz nicht. Die Ersatzfreiheitsstrafe (bis zu zwei Wochen) ist nicht gerechnet.
    @key p13/abs1 -/
def geldstrafeZulaessig (stichtag : Datum) (betragCent : Nat) : Option Wertung :=
  if inFassung stichtag then some (if betragCent ≤ 220000 then ja else nein) else none

/-! ## Beispiele und Sätze -/

/-- Beispiel: Die Führung ohne jede Grundlage ist verboten; mit einer Verleihung nicht. -/
theorem ooeLSG_fuehrung_ohne_grundlage :
    fuehrungVerboten ⟨2026, 12, 31⟩ ja .keine = ja ∧
    fuehrungVerboten ⟨2026, 12, 31⟩ ja .verliehen = nein := by decide

/-- Beispiel: Vor 2014 ist die Grundlage des § 7 Abs 1 `offen`; vor 1997 gibt es für keine Grundlage eine Antwort. -/
theorem ooeLSG_grundlage_vor_2014 :
    fuehrungVerboten ⟨2013, 12, 31⟩ ja .organ = offen ∧
    fuehrungVerboten ⟨2013, 12, 31⟩ ja .verliehen = nein ∧
    fuehrungVerboten ⟨1990, 1, 1⟩ ja .keine = offen := by decide

/-- Satz: Die Verleihung ist nie `ja`: Ist keine Voraussetzung erfüllt, gibt es `nein`, sonst `offen`. -/
theorem ooeLSG_verleihung_kann (leistung verdienste prognose : Wertung) :
    verleihungMoeglich leistung verdienste prognose ≠ ja := by
  unfold verleihungMoeglich
  split <;> simp

/-- Beispiel: Keine Leistung und keine Verdienste geben `nein`; eine Leistung mit Prognose gibt `offen`; ohne Prognose `nein`. -/
theorem ooeLSG_verleihung_beispiel :
    verleihungMoeglich nein nein ja = nein ∧ verleihungMoeglich ja nein ja = offen ∧
    verleihungMoeglich ja nein nein = nein := by decide

/-- Beispiel: Eine juristische Person, die ins Ausland zieht, erlischt; eine natürliche Person nicht durch die Sitzverlegung;
    eine juristische Person ohne Tatsache hängt an der Wertung der Zweckänderung. -/
theorem ooeLSG_erlischt_beispiel :
    erlischt ⟨false, false, false, true, nein, false⟩ = ja ∧
    erlischt ⟨true, false, false, true, nein, false⟩ = nein ∧
    erlischt ⟨false, false, false, false, offen, false⟩ = offen := by decide

/-- Satz: Eine festgestellte abweichende Führung ergibt den Widerruf, auch wenn die Wertungen offen sind. -/
theorem ooeLSG_widerruf_tatsache :
    widerrufPflicht { voraussetzungWeggefallen := offen, missbrauchZuBefuerchten := offen, abweichend := true } = ja := by decide

/-- Satz: Die Geldstrafe bis 2.200 Euro ist ab 2014 in der Grenze zulässig (220 000 Cent), der nächste Cent-Betrag nicht; vor 2014
    gibt es keine Antwort. -/
theorem ooeLSG_geldstrafe_grenze :
    geldstrafeZulaessig ⟨2014, 1, 1⟩ 220000 = some ja ∧ geldstrafeZulaessig ⟨2014, 1, 1⟩ 220001 = some nein ∧
    geldstrafeZulaessig ⟨2013, 12, 31⟩ 220000 = none := by decide

end AustrianLawLean.OoeLSG.Landessymbole

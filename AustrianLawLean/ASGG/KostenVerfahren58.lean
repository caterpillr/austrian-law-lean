import AustrianLawLean.ZPO.Kostenersatz41
import AustrianLawLean.ZPO.Zahlungsbefehl244
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Datum

/-!
# Kosten, Sachverständige, Berufung, Mahnverfahren und vereinfachtes Verfahren (§§ 42 bis 44, 56 bis 59 ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 42 (`NOR40021311`), § 43 (`NOR12014761`), § 44 (`NOR40030103`), § 56 (`NOR40030104`), § 57 (`NOR12011317`), § 58 (`NOR12011318`), § 58a (`NOR12014337`), § 59 (`NOR40137610`). Die Beträge des § 42 Abs 1 und des § 44 Abs 2 gelten, wenn die Entscheidung erster Instanz nach dem 31. Dezember 2001 ergangen ist (`ZPO.Uebergang1994Bis2001`, Art 96 Z 5 BGBl I 98/2001); frühere sind nicht gelesen.

**Befund** (`asgg_verlierer_zahlt_bei_arbeitssachen`): In Arbeitsrechtssachen nach § 50 Abs 1 gelten die Kostenregeln der ZPO: Wer ganz verliert, ersetzt dem Gegner die Kosten.

**Befund** (`asgg_kleinbetrag_voll_anfechtbar`): Die Beschränkung der Berufung bei kleinen Beträgen (§§ 501, 517 ZPO) gilt nicht; eine mündliche Verhandlung ist bis 2 000 Euro nur nötig, wenn das Gericht sie für erforderlich hält.

Zitate:
* § 42 ASGG: „(1) Einem Sachverständigen steht auch dann eine höhere als die im GebAG 1975 vorgesehene Gebühr zu, wenn der Bestimmung in dieser Höhe zugestimmt haben 1. in Arbeitsrechtssachen die Parteien, sofern keine Partei Verfahrenshilfe genießt und die Gebühr den Betrag von 2 500 Euro nicht übersteigt; 2. in Sozialrechtssachen nach § 65 Abs. 1 Z 3 die Parteien, in sonstigen Sozialrechtssachen der Versicherungsträger. (2) Der Beschluß, mit dem die Sachverständigengebühr bestimmt worden ist, ist dem Revisor 1. in Arbeitsrechtssachen auch dann nicht zuzustellen, wenn die Gebühr nach Abs. 1 Z 1 bestimmt worden ist; 2. in Sozialrechtssachen in keinem Fall zuzustellen.“
* § 43 ASGG: „(1) Die Behörde, bei der Kollektivverträge, Mindestlohntarife, zur Satzung erklärte Kollektivverträge und Festsetzungen von Lehrlingsentschädigungen zu hinterlegen sind, hat von diesen, soweit sie nach Inkrafttreten dieses Bundesgesetzes hinterlegt worden sind, nach der Kundmachung allen für Arbeits- und Sozialrechtssachen zuständigen Gerichtshöfen Ausfertigungen zu übermitteln. (2) Die Landesgerichte haben als Arbeits- und Sozialgerichte jedermann in die ihnen übermittelten kollektivrechtlichen Normen Einsicht zu gewähren. (3) Der Inhalt kollektivrechtlicher Normen ist von Amts wegen zu ermitteln, wenn sich eine Partei auf sie beruft; dies gilt auch für das Rechtsmittelverfahren.“
* § 44 ASGG: „(1) Die §§ 501 und 517 ZPO sind nicht anzuwenden. (2) Hat das Erstgericht über einen Streitgegenstand entschieden, der an Geld oder Geldeswert 2 000 Euro nicht übersteigt, so ist eine mündliche Verhandlung über die Berufung nur anzuberaumen, wenn das Gericht dies im einzelnen Fall für erforderlich hält.“
* § 56 ASGG: „Die Bestimmungen über das bezirksgerichtliche Mahnverfahren sind anzuwenden. Der bedingte Zahlungsbefehl ist – vorbehaltlich der Befugnisse eines Rechtspflegers – vom Vorsitzenden zu erlassen.“
* § 57 ASGG: „Das Gericht ist nicht an die Geldsumme gebunden, zu deren Annahme an Stelle der angesprochenen Sache sich der Kläger erboten oder die er als Wert des Streitgegenstandes angegeben hat.“
* § 58 ASGG: „(1) In Rechtsstreitigkeiten nach § 50 Abs. 2 steht einer Partei ein Kostenersatzanspruch an die andere nur im Verfahren vor dem Obersten Gerichtshof zu. In besonderen Feststellungsverfahren nach § 54 Abs. 2 steht keiner Partei ein Kostenersatzanspruch an die andere zu. (2) Die Parteien haben die den fachkundigen Laienrichtern nach § 32 ausgezahlten Beträge nicht zu ersetzen.“
* § 58a ASGG: „(1) Der Anspruch auf pauschalierten Aufwandersatz nach dem Aufwandersatzgesetz, BGBl. Nr. 28/1993, kann nur in dem jeweiligen Verfahren über die Hauptsache geltend gemacht werden. Die gesetzliche Interessenvertretung oder freiwillige kollektivvertragsfähige Berufsvereinigung hat in dem Verfahren über ihren Anspruch auf Aufwandersatz die Stellung einer Partei; für die Entscheidung über ihren Anspruch ist aber die Entscheidung sowie jeder sonstige Verfahrensstand in der Hauptsache bindend; ist die ihr erteilte Bevollmächtigung aufgehoben worden, so ist ihr dennoch jede Entscheidung zuzustellen, die für ihren Anspruch maßgebend ist. Die dem Gegner zustehenden Kosten, die aus Streitigkeiten über den Anspruch der gesetzlichen Interessenvertretungen oder freiwilligen kollektivvertragsfähigen Berufsvereinigungen entstehen, sind von dieser zu tragen. (2) In ein von der Partei übergebenes Kostenverzeichnis sowie von ihr erhobenes Rechtsmittel können auch das Verzeichnis des Aufwandes beziehungsweise das Rechtsmittel der gesetzlichen Interessenvertretung oder freiwilligen kollektivvertragsfähigen Berufsvereinigung betreffend deren Anspruch auf Aufwandersatz aufgenommen werden. (3) Wenn sich der Streitwert während des Verfahrens geändert hat, kann das Gericht für die Feststellung des Aufwandsersatzanspruchs den Teil des Obsiegens der vertretenen Partei nach freier Überzeugung (§ 273 ZPO) festsetzen. (4) Im übrigen sind die Bestimmungen über den Kostenersatz (§§ 40 bis 55 und 528 Abs. 2 Z 3 ZPO) sinngemäß anzuwenden.“
* § 59 ASGG: „(1) Anzuwenden sind die Bestimmungen über 1. den Vergleichsversuch (§ 433 ZPO); ihn hat der Vorsitzende durchzuführen; 2. den Entfall einer Klagebeantwortung (§ 440 Abs. 2 ZPO) und die Beschränkung der vorbereitenden Tagsatzung nach § 440 Abs. 1 ZPO; 3. die Unzuständigkeitseinrede (§ 441 ZPO); 4. die Versäumungsurteile und die Widersprüche gegen diese (§§ 442, 442a ZPO); 5. die Belehrung über den Vertretungszwang in Rechsmittelverfahren (§ 447 ZPO) mit der Maßgabe, daß sich die Parteien im Verfahren vor der zweiten Instanz außer eines Rechtsanwaltes auch einer anderen qualifizierten Person bedienen können und 6. die Besitzstörungsklagen (§§ 454 bis 459 ZPO). (2) Bezirksgerichte, in deren Sprengel ein Landesgericht seinen Sitz hat, haben nur nach Belehrung der Partei über diesen Umstand und auf Grund eines dennoch von ihr gestellten Antrags Ladungen zum Vergleichsversuch vorzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH-Rechtssätze zu `ASGG §42` (3 Treffer), `§43` (5), `§44` (5), `§56` (4), `§57` (0), `§58` (11), `§58a` (7) und `§59` (4), abgefragt am 28. Dezember 2026; je die ersten zehn gelesen, VwGH und VfGH nicht abgefragt.
* § 43 Abs 3, OGH **RS0085629** (`ECLI:AT:OGH0002:1987:RS0085629`, 9ObA45/87): Von Amts wegen zu ermitteln ist der Inhalt nur, wenn sich eine Partei darauf beruft. Gerechnet in `ermittlungVonAmtsWegen`.
* § 43 Abs 3, OGH **RS0085644** (`ECLI:AT:OGH0002:1989:RS0085644`, 9ObA314/88): »Der Inhalt kollektivrechtlicher Normen ist zwar von Amts wegen zu ermitteln, er kann aber die zur Klarstellung erforderlichen Tatsachenbehauptungen nicht ersetzen.«
* § 58 Abs 1, OGH **RS0101978** (`ECLI:AT:OGH0002:1996:RS0101978`, 8ObA2020/96h): Welche Sachen ‚gleichartige‘ nach § 50 Abs 2 sind, ist Eingabe.
* § 58a, OGH **RS0111038** (`ECLI:AT:OGH0002:1998:RS0111038`, 8ObA242/98s): Mit dem pauschalierten Aufwandersatz sind auch die Fahrtkosten des Gewerkschaftsvertreters abgegolten. Die Höhe ist nicht gerechnet.
* § 58a, OGH **RS0119421** (`ECLI:AT:OGH0002:2004:RS0119421`, 8ObA75/04v): Bei Änderungen des Streitwerts ist nach § 273 ZPO eine Quote für den Verfahrensabschnitt festzusetzen.

## Spannungen

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 44 Abs 2 nennt ‚nicht übersteigt‘: Bei genau 2 000 Euro gilt die Beschränkung der Verhandlung.

## Befunde

* **Sachverständige (`asgg_sachverstaendige`):** Höhere Gebühr mit Zustimmung: in Arbeitsrechtssachen der Parteien bis 2 500 Euro und ohne Verfahrenshilfe.
* **Kollektivnormen (`asgg_kollektivnormen`):** Die Behörde übermittelt, jedermann kann Einsicht nehmen; von Amts wegen wird nur ermittelt, wenn sich eine Partei beruft.
* **Berufung (`asgg_kleinbetrag_voll_anfechtbar`):** Keine Bagatellberufung; Verhandlung bis 2 000 Euro nur bei Bedarf.
* **Mahnverfahren (`asgg_mahnverfahren`):** Die Regeln des bezirksgerichtlichen Mahnverfahrens gelten, auch für die Wertgrenze.
* **Kosten (`asgg_verlierer_zahlt_bei_arbeitssachen`, `asgg_kein_kostenersatz_nach_50_abs2`, `asgg_laienrichterkosten`):** Nach § 50 Abs 1 zahlt der Verlierer; nach Abs 2 nur vor dem OGH; im Antragsverfahren nie; Laienrichterkosten nie.

## Annahmen

* Ob eine Sache unter § 50 Abs 1 oder 2 fällt, ist Eingabe.
* Für das Mahnverfahren wird die Wertgrenze aus § 244 ZPO übernommen.

## Nicht modelliert

* @nicht-modelliert 10000813/p58a/abs2: Aufnahme des Aufwandsverzeichnisses in Kostenverzeichnis oder Rechtsmittel der Partei.
* @nicht-modelliert 10000813/p58a/abs3: Festsetzung nach § 273 ZPO bei geändertem Streitwert (freie Überzeugung).
* @nicht-modelliert 10000813/p58a/abs4: Verweisung auf die §§ 40 bis 55 und 528 ZPO über den Kostenersatz.

Die Höhe des Aufwandersatzes, der Vergleichsversuch selbst, die Versäumungsurteile (in `ZPO`) und die Rechtsfolgen der §§ 440 bis 442a ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 44, 56 bis 59 ASGG (Sachverständige, Kollektivnormen, Berufung, Mahnverfahren, Kosten, vereinfachtes Verfahren), OGH RS0085629, RS0085644 | `asgg_verlierer_zahlt_bei_arbeitssachen`, `asgg_kein_kostenersatz_nach_50_abs2`, `asgg_kleinbetrag_voll_anfechtbar`

namespace AustrianLawLean.ASGG.KostenVerfahren58

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Kostenersatz41 (Seite Berechtigter anspruch41)

/-- Art der Sache für die Kosten. -/
inductive Sache where
  | arbeit50Abs1
  | arbeit50Abs2
  | feststellung54Abs2
  | sozial65Abs1Z3
  | sonstigeSozial
  deriving DecidableEq, Repr

/-! ## § 42: Höhere Sachverständigengebühr -/

/-- Der erste Tag der Entscheidung, für den die Euro-Grenzen gerechnet werden. -/
def euroAb : Datum := ⟨2002, 1, 1⟩

/-- Höchstbetrag in Cent, bis zu dem in Arbeitsrechtssachen die Parteien zustimmen können. -/
def sachverstaendigenGrenzeCent : Nat := 250000

/-- § 42 Abs 1: Wer muss der höheren Gebühr zustimmen? `parteien`, wenn die Zustimmung genügt. In Arbeitsrechtssachen nur ohne
    Verfahrenshilfe einer Partei und bis 2 500 Euro; in Sozialrechtssachen nach § 65 Abs 1 Z 3 die Parteien, sonst der
    Versicherungsträger. -/
inductive Zustimmende where
  | parteien
  | versicherungstraeger
  | keine
  deriving DecidableEq, Repr

/-- @key 10000813/p42/abs1/satz1
    @key 10000813/p42/abs1/z1
    @key 10000813/p42/abs1/z2 -/
def zustimmende (entscheidung : Datum) (s : Sache) (verfahrenshilfe : Bool) (gebuehrCent : Nat) : Option Zustimmende :=
  if Datum.lt entscheidung euroAb then none else some <| match s with
  | .sozial65Abs1Z3 => .parteien
  | .sonstigeSozial => .versicherungstraeger
  | _ => if !verfahrenshilfe && gebuehrCent ≤ sachverstaendigenGrenzeCent then .parteien else .keine

/-- § 42 Abs 2: Zustellung des Gebührenbeschlusses an den Revisor; in Arbeitsrechtssachen nur dann nicht, wenn die Gebühr nach Abs 1
    Z 1 bestimmt wurde, in Sozialrechtssachen nie.
    @key 10000813/p42/abs2/satz1
    @key 10000813/p42/abs2/z1
    @key 10000813/p42/abs2/z2 -/
def revisorZustellungEntfaellt (s : Sache) (nachAbs1Z1Bestimmt : Bool) : Ausgang :=
  match s with
  | .sozial65Abs1Z3 | .sonstigeSozial => .besteht
  | _ => if nachAbs1Z1Bestimmt then .besteht else .nichtGeregelt

theorem asgg_sachverstaendige :
    zustimmende ⟨2026, 3, 1⟩ .arbeit50Abs1 false 250000 = some .parteien ∧ zustimmende ⟨2026, 3, 1⟩ .arbeit50Abs1 false 250001 = some .keine ∧
    zustimmende ⟨2026, 3, 1⟩ .arbeit50Abs1 true 100 = some .keine ∧ zustimmende ⟨2026, 3, 1⟩ .sozial65Abs1Z3 true 999999 = some .parteien ∧
    zustimmende ⟨2002, 1, 1⟩ .sonstigeSozial false 100 = some .versicherungstraeger ∧ zustimmende ⟨2001, 12, 31⟩ .arbeit50Abs1 false 100 = none ∧
    revisorZustellungEntfaellt .arbeit50Abs1 true = .besteht ∧ revisorZustellungEntfaellt .arbeit50Abs1 false = .nichtGeregelt ∧
    revisorZustellungEntfaellt .sonstigeSozial false = .besteht := by decide

/-! ## § 43: Kollektivrechtliche Normen -/

/-- § 43 Abs 1: Ausfertigungen an die Gerichtshöfe für Arbeits- und Sozialrechtssachen; nur für nach Inkrafttreten hinterlegte.
    @key 10000813/p43/abs1 -/
def zuUebermitteln (nachInkrafttretenHinterlegt kundgemacht : Bool) : Ausgang :=
  if nachInkrafttretenHinterlegt && kundgemacht then .besteht else .nichtGeregelt

/-- § 43 Abs 2: Einsicht für jedermann beim Arbeits- und Sozialgericht in die übermittelten Normen.
    @key 10000813/p43/abs2 -/
def einsichtZuGewaehren (uebermittelt : Bool) : Ausgang := if uebermittelt then .besteht else .nichtGeregelt

/-- § 43 Abs 3: Von Amts wegen zu ermitteln, wenn sich eine Partei darauf beruft, auch im Rechtsmittelverfahren (OGH RS0085629: nur dann).
    @key 10000813/p43/abs3 -/
def ermittlungVonAmtsWegen (parteiBeruftSich : Bool) : Ausgang := if parteiBeruftSich then .besteht else .nichtGeregelt

theorem asgg_kollektivnormen :
    zuUebermitteln true true = .besteht ∧ zuUebermitteln false true = .nichtGeregelt ∧ zuUebermitteln true false = .nichtGeregelt ∧
    einsichtZuGewaehren true = .besteht ∧ einsichtZuGewaehren false = .nichtGeregelt ∧
    ermittlungVonAmtsWegen true = .besteht ∧ ermittlungVonAmtsWegen false = .nichtGeregelt := by decide

/-! ## § 44: Berufung -/

/-- § 44 Abs 1: Diese Paragraphen der ZPO sind nicht anzuwenden.
    @key 10000813/p44/abs1 -/
def nichtAnzuwendendeZpo : List String := ["501", "517"]

/-- § 44 Abs 2: Verhandlung über die Berufung nur, wenn erforderlich (Streitgegenstand bis 2 000 Euro); darüber sagt Abs 2 nichts.
    @key 10000813/p44/abs2 -/
def verhandlungNurBeiBedarf (streitgegenstandCent : Nat) (entscheidung : Datum) (erforderlich : Wertung) : Option Ausgang :=
  if Datum.lt entscheidung euroAb then none
  else some (if 200000 < streitgegenstandCent then .nichtGeregelt
    else match erforderlich with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

theorem asgg_kleinbetrag_voll_anfechtbar :
    AustrianLawLean.ZPO.Revisionszulaessigkeit502.berufungsgrundNach501 ⟨2026, 12, 31⟩ 100000 .nein .uebrige = .ausgeschlossen ∧
    nichtAnzuwendendeZpo = ["501", "517"] ∧
    verhandlungNurBeiBedarf 200000 ⟨2026, 3, 1⟩ .nein = some .ausgeschlossen ∧
    verhandlungNurBeiBedarf 200000 ⟨2026, 3, 1⟩ .ja = some .besteht ∧
    verhandlungNurBeiBedarf 200000 ⟨2026, 3, 1⟩ .offen = some .offen ∧
    verhandlungNurBeiBedarf 200001 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    verhandlungNurBeiBedarf 100 ⟨2001, 12, 31⟩ .nein = none ∧
    verhandlungNurBeiBedarf 100 ⟨2002, 1, 1⟩ .nein = some .ausgeschlossen := by decide

/-! ## §§ 56 und 57: Mahnverfahren und Bindung an die Geldsumme -/

/-- Wer den bedingten Zahlungsbefehl erlässt. -/
inductive Erlassender where
  | vorsitzender
  | rechtspfleger
  deriving DecidableEq, Repr

/-- § 56 Satz 2: Der Vorsitzende, soweit nicht ein Rechtspfleger befugt ist. @key 10000813/p56/t1/satz2 -/
def erlassender (rechtspflegerBefugt : Bool) : Erlassender := if rechtspflegerBefugt then .rechtspfleger else .vorsitzender

/-- § 56 Satz 1: Es gelten die Bestimmungen über das bezirksgerichtliche Mahnverfahren, also auch die Wertgrenze des § 244 ZPO
    (`ZPO.Zahlungsbefehl244.mahnausgang244`).
    @key 10000813/p56/t1/satz1 -/
theorem asgg_mahnverfahren :
    AustrianLawLean.ZPO.Zahlungsbefehl244.mahnausgang244
      (AustrianLawLean.ZPO.Zahlungsbefehl244.klageOhneHindernis 7500001) = .keinZahlungsbefehl .ueberGrenze ∧
    erlassender false = .vorsitzender ∧ erlassender true = .rechtspfleger := by decide

/-- § 57: Das Gericht ist an die angebotene oder als Streitwert genannte Geldsumme nicht gebunden.
    @key 10000813/p57/t1 -/
def andieGeldsummeGebunden (angebotenOderAlsWertAngegeben : Bool) : Ausgang :=
  if angebotenOderAlsWertAngegeben then .ausgeschlossen else .nichtGeregelt

theorem asgg_keine_bindung :
    andieGeldsummeGebunden true = .ausgeschlossen ∧ andieGeldsummeGebunden false = .nichtGeregelt := by decide

/-! ## §§ 58 und 58a: Kosten -/

/-- § 58 Abs 1: Kostenersatz zwischen den Parteien. Für Sachen nach § 50 Abs 2 nur vor dem OGH, im Antragsverfahren nach § 54 Abs 2
    nie; für Sachen nach § 50 Abs 1 gilt die ZPO (§ 41 Abs 1).
    @key 10000813/p58/abs1/satz1
    @key 10000813/p58/abs1/satz2 -/
def kostenersatz (s : Sache) (vorDemOgh : Bool) (verlierer : Option Seite) (b : Berechtigter) : Ausgang :=
  match s with
  | .feststellung54Abs2 => .ausgeschlossen
  | .arbeit50Abs2 => if vorDemOgh then anspruch41 verlierer b else .ausgeschlossen
  | .arbeit50Abs1 => anspruch41 verlierer b
  | .sozial65Abs1Z3 | .sonstigeSozial => .nichtGeregelt

theorem asgg_verlierer_zahlt_bei_arbeitssachen :
    kostenersatz .arbeit50Abs1 false (some .klaeger) (.partei .beklagter) = .besteht ∧
    kostenersatz .arbeit50Abs1 false (some .beklagter) (.partei .klaeger) = .besteht ∧
    kostenersatz .arbeit50Abs1 false (some .klaeger) (.partei .klaeger) = .nichtGeregelt ∧
    kostenersatz .arbeit50Abs1 false none (.partei .klaeger) = .nichtGeregelt ∧
    kostenersatz .sonstigeSozial true (some .klaeger) (.partei .beklagter) = .nichtGeregelt := by decide

theorem asgg_kein_kostenersatz_nach_50_abs2 :
    kostenersatz .arbeit50Abs2 false (some .klaeger) (.partei .beklagter) = .ausgeschlossen ∧
    kostenersatz .arbeit50Abs2 true (some .klaeger) (.partei .beklagter) = .besteht ∧
    kostenersatz .feststellung54Abs2 true (some .klaeger) (.partei .beklagter) = .ausgeschlossen ∧
    kostenersatz .feststellung54Abs2 false (some .klaeger) (.partei .beklagter) = .ausgeschlossen := by decide

/-- § 58 Abs 2: Die den fachkundigen Laienrichtern ausgezahlten Beträge ersetzen die Parteien nicht.
    @key 10000813/p58/abs2 -/
def laienrichterKostenZuErsetzen (ausgezahltNach32 : Bool) : Ausgang := if ausgezahltNach32 then .ausgeschlossen else .nichtGeregelt

theorem asgg_laienrichterkosten :
    laienrichterKostenZuErsetzen true = .ausgeschlossen ∧ laienrichterKostenZuErsetzen false = .nichtGeregelt := by decide

/-- § 58a Abs 1: Der pauschalierte Aufwandersatz nur im Hauptverfahren; im Anspruch der Vertretung ist sie Partei, die
    Entscheidung in der Hauptsache bindet; Kosten des Gegners aus Streit über diesen Anspruch trägt sie.
    @key 10000813/p58a/abs1/satz1
    @key 10000813/p58a/abs1/satz2
    @key 10000813/p58a/abs1/satz3 -/
def aufwandersatzGeltendmachbar (imHauptverfahren : Bool) : Ausgang := if imHauptverfahren then .besteht else .ausgeschlossen

/-- § 58a Abs 1 Satz 3: Wer trägt die Gegnerkosten aus Streit über den Aufwandersatz? @key 10000813/p58a/abs1/satz3 -/
def vertretungTraegtGegnerkosten (streitUeberAufwandersatz : Bool) : Ausgang :=
  if streitUeberAufwandersatz then .besteht else .nichtGeregelt

theorem asgg_aufwandersatz :
    aufwandersatzGeltendmachbar true = .besteht ∧ aufwandersatzGeltendmachbar false = .ausgeschlossen ∧
    vertretungTraegtGegnerkosten true = .besteht ∧ vertretungTraegtGegnerkosten false = .nichtGeregelt := by decide

/-! ## § 59: Anzuwendende Bestimmungen der ZPO -/

/-- § 59 Abs 1: Die Paragraphen der ZPO, die anzuwenden sind.
    @key 10000813/p59/abs1/satz1
    @key 10000813/p59/abs1/z1
    @key 10000813/p59/abs1/z2
    @key 10000813/p59/abs1/z3
    @key 10000813/p59/abs1/z4
    @key 10000813/p59/abs1/z5
    @key 10000813/p59/abs1/z6 -/
def anzuwendendeZpo : List String := ["433", "440", "441", "442", "442a", "447", "454", "455", "456", "457", "458", "459"]

/-- § 59 Abs 2: Ladung zum Vergleichsversuch beim Bezirksgericht am Sitz eines Landesgerichts erst nach Belehrung und neuerlichem Antrag.
    @key 10000813/p59/abs2 -/
def ladungZumVergleichsversuch (landesgerichtImSprengel belehrt antragDanach : Bool) : Ausgang :=
  if !landesgerichtImSprengel then .nichtGeregelt else if belehrt && antragDanach then .besteht else .ausgeschlossen

theorem asgg_vereinfacht :
    anzuwendendeZpo.length = 12 ∧ anzuwendendeZpo.contains "433" = true ∧ anzuwendendeZpo.contains "501" = false ∧
    ladungZumVergleichsversuch true true true = .besteht ∧ ladungZumVergleichsversuch true false true = .ausgeschlossen ∧
    ladungZumVergleichsversuch true true false = .ausgeschlossen ∧ ladungZumVergleichsversuch false true true = .nichtGeregelt := by
  decide

end AustrianLawLean.ASGG.KostenVerfahren58

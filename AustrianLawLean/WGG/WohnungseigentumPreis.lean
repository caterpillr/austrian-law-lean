import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Eigentum
import AustrianLawLean.WGG.Mietrecht

/-!
# Preis und Entgelt im Wohnungseigentum (§§ 14e, 14f, 15, 15a, 15f WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 14e (`NOR40080554`), § 14f (`NOR40080555`), § 15 (`NOR40080556`), § 15a (`NOR40026142`), § 15f (`NOR40216880`).

Zitate:
* **§ 14e WGG:**
  * § 14e: „Das Entgelt für die Überlassung eines Miet- oder sonstigen Nutzungsgegenstandes gemäß § 20 Abs. 1 Z 2b, der im Wohnungseigentum einer Bauvereinigung steht, richtet sich bezüglich seiner Zulässigkeit weiterhin nach den §§ 13 bis 14d, bezüglich seiner Abrechnung jedoch vorrangig nach den nach wohnungseigentumsrechtlichen Grundsätzen auf dieses Wohnungseigentumsobjekt entfallenden Beträgen entsprechend § 19a Abs. 2 lit. a bis d (gemäß § 19d Abs. 1 Z 1) sowie hinsichtlich der Erhaltungs- und Verbesserungsbeiträge nach § 19d Abs. 1 Z 2 und Abs. 2.“
* **§ 14f WGG:**
  * § 14f: „Wird an einer Baulichkeit erstmals Wohnungseigentum begründet, so gilt für bestehende Miet- oder sonstige Nutzungsverhältnisse § 14e als vereinbart.“
* **§ 15 WGG:**
  * § 15 Abs 1 Satz 1: „Der Preis für die Übertragung des Eigentums (Miteigentum) an Wohnungen, Heimen, Geschäftsräumen, Gemeindeeinrichtungen, Einstellplätzen (Garagen), Abstellplätzen oder für die Einräumung des Wohnungseigentums, sofern die erste Überlassung nicht in Miete oder sonstiger Nutzung erfolgt ist (§ 15b Abs. 1 lit. a), ist angemessen, wenn er unter Bedachtnahme auf § 13 gebildet wird.“
  * § 15 Abs 1 Satz 2: „Wird ein Miteigentumsanteil übertragen, so gilt der dem Anteil entsprechende Betrag als angemessener Preis, sofern schriftlich nicht anderes (spätestens bei Bekanntgabe des Preises) vereinbart wurde oder eine andere Aufteilung durch gerichtliche Entscheidung vorliegt.“
  * § 15 Abs 2: „In der Verordnung gemäß § 13 Abs. 3 ist bei der Erstellung der Richtlinien für die Ermittlung des Preises auf die Bildung einer Rücklage nach den Grundsätzen einer ordnungsmäßigen Wirtschaftsführung Bedacht zu nehmen.“
* **§ 15a WGG:**
  * § 15a Abs 1: „Abweichend von den §§ 13 und 15 ist unter Bedachtnahme auf die Grundsätze des § 23, insbesondere dessen Abs. 4b, die Vereinbarung eines Fixpreises zulässig.“
  * § 15a Abs 2: „Werden gegen die Höhe des vereinbarten Fixpreises Einwendungen im Sinne des § 18 Abs. 3a erhoben und in einem Verfahren gemäß § 22 Abs. 1 Z 6a die offenkundige Unangemessenheit festgestellt, hat das Gericht den Preis gemäß den §§ 13 und 15 festzusetzen.“
  * § 15a Abs 3: „Der nach Abs. 2 vom Gericht festgesetzte Preis tritt an die Stelle des vereinbarten Fixpreises.“
* **§ 15f WGG:**
  * § 15f Abs 1 Satz 1: „Ein Anspruch gemäß § 15c lit. a besteht nur für Personen gemäß § 8 Abs. 4 und ihnen gemäß § 8 Abs. 5 gleichgestellte Personen.“
  * § 15f Abs 1 Satz 2: „Auf diese Voraussetzung sowie die mit dem gesetzlichen Anspruch auf nachträgliche Übertragung in das Eigentum (Miteigentum, Wohnungseigentum) gemäß § 15c lit. a verbundenen Antragsrechte gemäß § 15e Abs. 1, ist im Miet- oder sonstigen Nutzungsvertrag hinzuweisen.“
  * § 15f Abs 2: „Bei unter Zuhilfenahme öffentlicher Mittel errichteten Wohnungen (Geschäftsräumen), wenn die Förderung aufrecht ist, darf ein Angebot gemäß § 15c lit. b nur Personen gemäß § 8 Abs. 4 und ihnen gemäß § 8 Abs. 5 gleichgestellte Personen gelegt werden.“

**§ 8 Abs 4 bis 6 WGG** (Verweisnorm zu § 15f; `NOR40216869`, hier nur gelesen und zitiert, nicht selbst erfasst):
* „Sämtliche Tätigkeiten einer gemeinnützigen Bauvereinigung gemäß Abs. 3 sind vorrangig zugunsten einer Wohnversorgung von österreichischen Staatsbürgern, gemäß Abs. 5 gleichgestellten Personen sowie Ausländern auszurichten, die sich seit mehr als fünf Jahren ununterbrochen und legal in Österreich aufhalten und ein Prüfungszeugnis des Österreichischen Integrationsfonds (ÖIF) nachweisen.“
* § 8 Abs 5: „Österreichischen Staatsbürgern sind gleichgestellt:“
* § 8 Abs 5 Z 1: „Ausländer, die die österreichische Staatsbürgerschaft nach dem 6. März 1933 verloren haben, aus politischen, rassischen oder religiösen Gründen aus Österreich auswandern mussten, wieder nach Österreich zurückgekehrt sind und beabsichtigen, sich ständig in Österreich niederzulassen;“
* § 8 Abs 5 Z 2: „Personen, die österreichischen Staatsbürgern im Hinblick auf den Erhalt von Förderungen durch Staatsverträge gleichgestellt sind;“
* § 8 Abs 5 Z 3: „Personen, die durch das Abkommen über den Europäischen Wirtschaftsraum begünstigt sind.“
* § 8 Abs 6: „Die Voraussetzung eines Prüfungszeugnisses des Österreichischen Integrationsfonds (ÖIF) über die erfolgreiche Absolvierung einer Integrationsprüfung gemäß Abs. 4 müssen nicht erfüllt werden, wenn:“
* § 8 Abs 6 Z 1: „dies einer Person aufgrund eines physisch oder psychisch dauerhaft schlechten Gesundheitszustandes nicht zugemutet werden kann, wobei der Nachweis durch ein amtsärztliches Gutachten zu erfolgen hat, oder“
* § 8 Abs 6 Z 2: „es sich um Personen handelt, die nach Vollendung des 60. Lebensjahres erstmals ihren Hauptwohnsitz in Österreich begründet haben.“

**§ 18 Abs 3b WGG** (`NOR40177543`; § 18 selbst ist hier nicht modelliert, nur der Maßstab für § 15a Abs 2):
* § 18 Abs 3b: „Ein Fixpreis gemäß §§ 15a und 15d ist offenkundig unangemessen, wenn er den ortsüblichen Preis für frei finanzierte gleichartige Objekte - in den Fällen des § 15d unter Berücksichtigung der vom Mieter oder sonstigen Nutzungsberechtigten zu übernehmenden Verpflichtungen der Bauvereinigung - übersteigt.“

**§ 39 Abs 37 Satz 2 WGG** (`NOR40268886`; Übergang zu § 15f idF BGBl. I Nr. 85/2019, in Kraft seit 1. August 2019):
* § 39 Abs 37 Satz 2: „§ 15f, idF BGBl. I Nr. 85/2019, ist ab seinem Inkrafttreten auf alle danach abgeschlossenen Miet- oder sonstigen Nutzungsverhältnisse anzuwenden.“
Weitere Übergangsregeln des § 39 zu diesem Modul (nur genannt, nicht gerechnet): Abs 31 lit a (§§ 14e, 14f für vor 2007 begründetes Wohnungseigentum ab 1. Jänner 2007), Abs 30 (§ 23 Abs 4c beim Fixpreis nach § 15a) und Abs 21 (§§ 15b bis 15f für Übertragungen nach dem 31. Dezember 2001).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zum Gegenstand nach § 20 Abs 1: `Mietrecht.Lage`. Zum Anspruch nach § 15c: `Eigentum.anspruch`. Unzulässige Teilbeträge: `Entgelt.unwirksamerTeil`.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §14e“ (1 Treffer), „WGG §14f“ (0), „WGG §15“ (15 Treffer, erste 10 gelesen), „WGG §15a“ (4), „WGG §15f“ (0). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0129131** (`ECLI:AT:OGH0002:2013:RS0129131`, 5Ob184/13i; 2013-11-06): »dürfen auf den Mieter nur jene Bewirtschaftungskosten überwälzt werden, die auch vor der Wohnungseigentumsbegründung anrechenbar waren« (`WohnungseigentumPreis.ueberwaelzbar`.)
* OGH **RS0118949** (`ECLI:AT:OGH0002:2001:RS0118949`, 5Ob83/01v; 2001-06-26): »nicht nach Maßgabe der Miteigentumsanteile auf die Käufer überwälzt wurden« (`LesartAnteil.rechtsprechung`; zur früheren Fassung mit einem Ausnahmesatz, den der geltende Text nicht mehr kennt.)
* Zur offenkundigen Unangemessenheit: Der Maßstab steht in § 18 Abs 3b (oben). Bestätigend OGH **RS0124635** (`ECLI:AT:OGH0002:2009:RS0124635`, 5Ob15/09f; 2024-05-27), zu § 18 Abs 3b idF WRN 2002: »auch wenn der Fixpreis nur geringfügig höher als der ortsübliche Preis ist« (`offenkundigUnangemessen`).
* Nur Hinweis zur früheren Rechtslage, nicht gerechnet: OGH **RS0110802** (`ECLI:AT:OGH0002:1998:RS0110802`, 5Ob210/98p; 2009-03-03) verlangte einen »eklatanter und in seinen Auswirkungen grober Verstoß«.

Nicht übernommen:
* OGH **RS0112613**: Teilunwirksamkeit nach § 15 und § 21 WGG 1979 (frühere Fassung); den Teilbetrag rechnet `Entgelt.unwirksamerTeil`.
* OGH **RS0118950**: Wahlfreiheit nach einem letzten Satz des § 15 Abs 1, den der geltende Text nicht enthält.
* OGH **RS0125902**, **RS0118642**: Verfahren und Antragslegitimation nach § 22.
* OGH **RS0083506**, **RS0112051**, **RS0083305**, **RS0083464**, **RS0083484**: Rechnungslegung, §§ 18 und 19 sowie das WGG 1940.
* OGH **RS0110866**: zur ERV 1994, keine abschließende Begriffsbestimmung.
* OGH **RS0110867**: Aufzählung in § 21, Redaktionsversehen.

## Spannungen

**Wortlautfragen:**
* § 14e: „vorrangig“ lässt offen, woran bei fehlendem wohnungseigentumsrechtlichem Betrag anzuknüpfen ist; das Modell nimmt einen Ersatzbetrag als Eingabe.
* § 14f: Beginnt oder endet das Verhältnis am Tag der Begründung, ist die Reihenfolge offen.
* § 15 Abs 1 Satz 2 erklärt den Anteilsbetrag als angemessen; über abweichende Beträge sagt der Wortlaut nichts.
* § 15f Abs 1 nennt Personen nach § 8 Abs 4 und gleichgestellte nach Abs 5; das Modell liest Abs 6 (Befreiung vom Zeugnis) als Teil des Abs 4. `Eigentum.anspruch` berücksichtigt § 15f nicht; `anspruchMitPersonenkreis` ergänzt ihn.

## Befunde

* **Deckel im Wohnungseigentum (`ueberwaelzbar_nie_ueber`):** nie mehr, als ohne Wohnungseigentum anrechenbar ist.
* **Personenkreis (`ausser_kreis_kein_litA`, `im_kreis_unveraendert`):** Bei Verträgen ab dem 1. August 2019 gibt es außerhalb des Kreises keinen Anspruch nach lit a. Lit b bleibt, außer die Förderung einer geförderten Wohnung ist aufrecht (Abs 2): dann ist offen, was ein dennoch gelegtes Angebot bewirkt (`kreis_beispiele`).
* **Offenkundige Unangemessenheit (`massstab18_beispiele`):** Schon ein Cent über dem ortsüblichen Preis genügt (§ 18 Abs 3b).

**Annahmen:** Beträge in Cent. Der Stichtag der Personenmerkmale ist Eingabe; „mehr als fünf Jahren“ ist erst nach dem fünften Jahrestag erfüllt. Ob ein Verfahren die offenkundige Unangemessenheit festgestellt hat, ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 100 Mutanten, 87 gültig, 87 getötet, 0 überlebt, 13 ungültig.

## Nicht modelliert

* @nicht-modelliert p15/abs2: Vorgabe an den Verordnungsgeber (§ 13 Abs 3), auf die Rücklagenbildung Bedacht zu nehmen; keine Voraussetzung und keine Zahl.
* Die Berechnung des Preises nach §§ 13 und 23, die Valorisierung und die Antragsrechte nach § 15e (siehe `WGG.Eigentum`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14e, 14f, 15, 15a, 15f WGG, OGH RS0129131, RS0118949, RS0124635, RS0110802 | `ueberwaelzbar_nie_ueber`, `anteilspreis15_beispiele`, `massstab18_beispiele`, `ausser_kreis_kein_litA`, `personenkreis15f_beispiele`

namespace AustrianLawLean.WGG.WohnungseigentumPreis

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.WGG.Entgelt (unwirksamerTeil)
open AustrianLawLean.WGG.Eigentum (Grund Uebertragung Objekt anspruch)
open AustrianLawLean.WGG.Mietrecht (Lage)

/-! ## §§ 14e und 14f: Entgelt im Wohnungseigentum der Bauvereinigung -/

/-- § 14e: Ist die Regel anwendbar? Gegenstand nach § 20 Abs 1 Z 2b (`Mietrecht.Lage.sonstNachtraeglichWE`) im Wohnungseigentum einer
    Bauvereinigung. -/
def abs14eAnwendbar (lage : Lage) (imWohnungseigentumEinerBauvereinigung : Bool) : Bool :=
  lage == .sonstNachtraeglichWE && imWohnungseigentumEinerBauvereinigung

/-- § 14e mit RS0129131: überwälzbare Bewirtschaftungskosten in Cent: „vorrangig“ die nach Wohnungseigentumsrecht auf das Objekt entfallenden
    Beträge (weAnteilCent; fehlen sie, ersatzCent), aber nach RS0129131 höchstens, was ohne Wohnungseigentum anrechenbar wäre. Außerhalb
    des § 14e `none`.

    @key p14e/t1 -/
def ueberwaelzbar (lage : Lage) (imWE : Bool) (weAnteilCent : Option Nat) (ersatzCent ohneWECent : Nat) : Option Nat :=
  if abs14eAnwendbar lage imWE then some (min (weAnteilCent.getD ersatzCent) ohneWECent) else none

/-- § 14e: Die Zulässigkeit des Entgelts bleibt nach §§ 13 bis 14d: der unzulässige Teil in Cent (`Entgelt.unwirksamerTeil`); außerhalb des
    § 14e sagt er nichts (`none`).

    @key p14e/t1 -/
def unzulaessigerTeil14e (lage : Lage) (imWE : Bool) (vereinbartCent hoechstNach13bis14dCent : Nat) : Option Nat :=
  if abs14eAnwendbar lage imWE then some (unwirksamerTeil vereinbartCent hoechstNach13bis14dCent) else none

/-- § 14f: Stand eines Miet- oder Nutzungsverhältnisses bei der Begründung. -/
structure Verhaeltnis where
  beginn : Datum
  /-- Ende (`none`: nicht beendet). -/
  ende : Option Datum

/-- § 14f: Besteht das Verhältnis bei der Begründung? Beginnt oder endet es am selben Tag, ist die Reihenfolge offen. -/
def bestehtBeiBegruendung (v : Verhaeltnis) (tag : Datum) : Wertung :=
  if Datum.lt tag v.beginn || v.ende.any (Datum.lt · tag) then .nein
  else if v.beginn == tag || v.ende == some tag then .offen
  else .ja

/-- § 14f: Bei erstmaliger Begründung von Wohnungseigentum gilt für bestehende Verhältnisse § 14e als vereinbart; sonst sagt der Text nichts.

    @key p14f/t1 -/
def gilt14eAlsVereinbart (erstmals : Bool) (v : Verhaeltnis) (begruendung : Datum) : Wertung :=
  if erstmals then
    match bestehtBeiBegruendung v begruendung with
    | .ja => .ja
    | .offen => .offen
    | .nein => .offen
  else .offen

/-! ## § 15: Preis -/

/-- § 15 Abs 1 Satz 1: Ergebnis. -/
inductive Angemessenheit where
  | angemessen
  /-- Der Satz trägt kein Ergebnis. -/
  | nichtNachDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Satz 1: Sofern die erste Überlassung nicht in Miete oder Nutzung erfolgt ist, ist der Preis angemessen, „wenn er unter
    Bedachtnahme auf § 13 gebildet wird“ (hinreichend).

    @key p15/abs1/satz1 -/
def preisAngemessen (ersteUeberlassungInMiete : Bool) (unterBedachtnahmeAuf13 : Wertung) : Angemessenheit :=
  if ersteUeberlassungInMiete then .nichtNachDiesemSatz
  else match unterBedachtnahmeAuf13 with
    | .ja => .angemessen
    | .offen => .offen
    | .nein => .nichtNachDiesemSatz

/-- § 15 Abs 1 Satz 2: eine abweichende Vereinbarung. -/
structure Abweichung where
  schriftlich : Bool
  datum : Datum

/-- § 15 Abs 1 Satz 2: Lesart zu Preisen, die vom Anteil abweichen. -/
inductive LesartAnteil where
  /-- RS0118949 (zur früheren Fassung): Die Überwälzung abweichend von den Anteilen widerspricht der Preisbildungsvorschrift. -/
  | rechtsprechung
  | wortlaut
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Satz 2: Gilt der verlangte Preis als angemessen? „der dem Anteil entsprechende Betrag“ exakt (Preis mal Nenner gleich
    Gesamtpreis mal Zähler). Eine rechtzeitige schriftliche Vereinbarung anderen Inhalts (spätestens bei Bekanntgabe des Preises) oder eine
    gerichtliche Aufteilung hebt die Regel auf. Für abweichende Beträge sagt der Wortlaut nichts.

    @key p15/abs1/satz2 -/
def anteilsPreisAngemessen (gesamtCent zaehler nenner preisCent : Nat) (abweichung : Option Abweichung) (bekanntgabe : Datum)
    (gerichtlicheAufteilung : Bool) (l : Option LesartAnteil) : Wertung :=
  if gerichtlicheAufteilung || nenner == 0 || abweichung.any (fun a => a.schriftlich && Datum.le a.datum bekanntgabe) then .offen
  else if preisCent * nenner = gesamtCent * zaehler then .ja
  else match l with
    | some .rechtsprechung => .nein
    | some .wortlaut => .offen
    | none => .offen

/-! ## § 15a: Fixpreis -/

/-- § 15a Abs 1: Fixpreis zulässig unter Bedachtnahme auf § 23 (Ermächtigung).

    @key p15a/abs1 -/
def fixpreisZulaessig (bedachtnahmeAuf23 : Wertung) : Wertung := if bedachtnahmeAuf23 = .ja then .ja else .offen

/-- § 15a Abs 2 und 3: der maßgebliche Preis. -/
inductive Preisergebnis where
  | fixpreis (cent : Nat)
  | vomGericht (cent : Nat)
  /-- Das Gericht hat nach §§ 13 und 15 festzusetzen, der Betrag liegt noch nicht vor. -/
  | nochFestzusetzen
  | offen
  deriving DecidableEq, Repr

/-- § 15a Abs 2 und 3: Bei Einwendungen (§ 18 Abs 3a) und festgestellter offenkundiger Unangemessenheit (§ 22 Abs 1 Z 6a) setzt das Gericht
    den Preis nach §§ 13 und 15 fest; er tritt an die Stelle des Fixpreises. Sonst bleibt der Fixpreis.

    @key p15a/abs2 p15a/abs3 -/
def massgeblicherPreis (fixpreisCent : Nat) (einwendungenErhoben : Bool) (offenkundigUnangemessenFestgestellt : Wertung)
    (gerichtspreisCent : Option Nat) : Preisergebnis :=
  if !einwendungenErhoben then .fixpreis fixpreisCent
  else match offenkundigUnangemessenFestgestellt with
    | .nein => .fixpreis fixpreisCent
    | .offen => .offen
    | .ja =>
      match gerichtspreisCent with
      | some p => .vomGericht p
      | none => .nochFestzusetzen

/-- § 18 Abs 3b, soweit er § 15a betrifft: offenkundig unangemessen ist ein Fixpreis, wenn er den ortsüblichen Preis für frei finanzierte
    gleichartige Objekte übersteigt (gleich genügt nicht). Fehlt der ortsübliche Preis (`none`), ist offen. (Beim Fixpreis nach § 15d
    wären die zu übernehmenden Verpflichtungen zu berücksichtigen; das rechnet diese Funktion nicht.) -/
def offenkundigUnangemessen (fixpreisCent : Nat) (ortsueblichCent : Option Nat) : Wertung :=
  match ortsueblichCent with
  | none => .offen
  | some o => Wertung.ofBool (decide (o < fixpreisCent))

/-! ## § 15f: Personenkreis -/

/-- § 8 Abs 5: die Gleichgestellten. -/
inductive Gleichstellung where
  /-- Z 1 (Rückkehrer mit Niederlassungsabsicht). -/
  | rueckkehrer
  /-- Z 2 (Staatsverträge). -/
  | staatsvertrag
  /-- Z 3 (EWR-Abkommen). -/
  | ewr
  deriving DecidableEq, Repr

/-- § 8 Abs 4 und 6: Merkmale der Person. -/
structure Person where
  oesterreichischeStaatsbuergerschaft : Bool
  gleichgestellt : Option Gleichstellung
  /-- Beginn des ununterbrochenen und legalen Aufenthalts (`none`: keiner). -/
  aufenthaltSeit : Option Datum
  pruefungszeugnis : Bool
  /-- § 8 Abs 6: vom Zeugnis befreit (Gesundheit mit amtsärztlichem Gutachten oder erster Hauptwohnsitz nach dem 60. Lebensjahr). -/
  zeugnisbefreit : Bool

/-- § 8 Abs 4: Gehört die Person zum Kreis des § 8 Abs 4 und 5 („seit mehr als fünf Jahren“)? Verweisnorm für § 15f.

    @key p15f/abs1/satz1 -/
def imPersonenkreis (p : Person) (stichtag : Datum) : Bool :=
  p.oesterreichischeStaatsbuergerschaft || p.gleichgestellt.isSome ||
    (p.aufenthaltSeit.any (fun s => Datum.lt (Datum.plusJahre s 5) stichtag) && (p.pruefungszeugnis || p.zeugnisbefreit))

/-- § 39 Abs 37 Satz 2: Das Verhältnis wurde nach dem Inkrafttreten der Novelle BGBl. I Nr. 85/2019 (1. August 2019, gilt ab
    Tagesbeginn) abgeschlossen; nur dann gilt § 15f in seiner heutigen Fassung. -/
def nachInkrafttreten2019 (vertragsabschluss : Datum) : Bool := Datum.le ⟨2019, 8, 1⟩ vertragsabschluss

/-- § 15f Abs 1 Satz 1 mit § 39 Abs 37 Satz 2: Ein Anspruch nach § 15c lit a besteht nur für Personen dieses Kreises; der Anspruch aus
    dem Angebot (lit b) bleibt. Bei aufrechter Förderung einer geförderten Wohnung darf aber nach Abs 2 nur Personen des Kreises ein
    Angebot gelegt werden; welche Folge ein dennoch gelegtes hat, ist offen (`none`). Für vor dem 1. August 2019 abgeschlossene
    Verträge ist die Vorfassung nicht geprüft (`none`). Rechnet auf `Eigentum.anspruch`.

    @key p15f/abs1/satz1 -/
def anspruchMitPersonenkreis (vertragsabschluss : Datum) (u : Uebertragung) (o : Objekt) (angebot foerderungAufrecht imKreis : Bool) :
    Option Grund :=
  if !nachInkrafttreten2019 vertragsabschluss then none
  else if imKreis then some (anspruch u o angebot)
  else
    let angebotGesperrt := angebot && o.oeffentlichGefoerdert && foerderungAufrecht
    match anspruch u o angebot with
    | .beide => if angebotGesperrt then none else some .litB
    | .litB => if angebotGesperrt then none else some .litB
    | .litA => some .keinAnspruchNach15c
    | .keinAnspruchNach15c => some .keinAnspruchNach15c

/-- § 15f Abs 1 Satz 2: fehlende Hinweise im Vertrag. -/
inductive Hinweis where
  | personenkreis
  | antragsrechte
  deriving DecidableEq, Repr

/-- § 15f Abs 1 Satz 2: Auf die Voraussetzung und die Antragsrechte nach § 15e Abs 1 ist hinzuweisen.

    @key p15f/abs1/satz2 -/
def fehlendeHinweise (personenkreisGenannt antragsrechteGenannt : Bool) : List Hinweis :=
  (if personenkreisGenannt then [] else [.personenkreis]) ++ (if antragsrechteGenannt then [] else [.antragsrechte])

/-- § 15f Abs 2 mit § 39 Abs 37 Satz 2: Angebot nach § 15c lit b bei aufrechter Förderung nur an Personen des Kreises („nur … gelegt
    werden“), bei Verträgen ab dem 1. August 2019; sonst sagt der Absatz nichts.

    @key p15f/abs2 -/
def angebotDarfGelegtWerden (vertragsabschluss : Datum) (oeffentlicheMittel foerderungAufrecht imKreis : Bool) : Wertung :=
  if nachInkrafttreten2019 vertragsabschluss && oeffentlicheMittel && foerderungAufrecht && !imKreis then .nein else .offen

/-! ## Sätze -/

/-- § 14e: nur Z 2b im Wohnungseigentum der Bauvereinigung; die Deckelung nach RS0129131. -/
theorem ueberwaelzbar_beispiele :
    ueberwaelzbar .sonstNachtraeglichWE true (some 120) 90 100 = some 100 ∧
    ueberwaelzbar .sonstNachtraeglichWE true (some 80) 90 100 = some 80 ∧
    ueberwaelzbar .sonstNachtraeglichWE true none 90 100 = some 90 ∧
    ueberwaelzbar .wohnungseigentumBauvereinigung true (some 80) 90 100 = none ∧
    ueberwaelzbar .sonstNachtraeglichWE false (some 80) 90 100 = none ∧
    unzulaessigerTeil14e .sonstNachtraeglichWE true 130 100 = some 30 ∧
    unzulaessigerTeil14e .sonstNachtraeglichWE true 100 100 = some 0 ∧ unzulaessigerTeil14e .eigentumsuebergang true 130 100 = none := by decide

/-- Überwälzt wird nie mehr, als ohne Wohnungseigentum anrechenbar ist. -/
theorem ueberwaelzbar_nie_ueber (l : Lage) (w : Bool) (a : Option Nat) (e o r : Nat) (h : ueberwaelzbar l w a e o = some r) : r ≤ o := by
  unfold ueberwaelzbar at h
  split at h
  · cases h; exact Nat.min_le_right _ _
  · cases h

/-- § 14f: bestehend, neu begonnen, beendet, Grenztage. -/
theorem vereinbart_beispiele :
    gilt14eAlsVereinbart true ⟨⟨2020, 1, 1⟩, none⟩ ⟨2026, 3, 1⟩ = .ja ∧
    gilt14eAlsVereinbart false ⟨⟨2020, 1, 1⟩, none⟩ ⟨2026, 3, 1⟩ = .offen ∧
    bestehtBeiBegruendung ⟨⟨2026, 3, 2⟩, none⟩ ⟨2026, 3, 1⟩ = .nein ∧
    gilt14eAlsVereinbart true ⟨⟨2026, 3, 2⟩, none⟩ ⟨2026, 3, 1⟩ = .offen ∧
    bestehtBeiBegruendung ⟨⟨2026, 3, 1⟩, none⟩ ⟨2026, 3, 1⟩ = .offen ∧
    bestehtBeiBegruendung ⟨⟨2020, 1, 1⟩, some ⟨2026, 2, 28⟩⟩ ⟨2026, 3, 1⟩ = .nein ∧
    bestehtBeiBegruendung ⟨⟨2020, 1, 1⟩, some ⟨2026, 3, 1⟩⟩ ⟨2026, 3, 1⟩ = .offen ∧
    bestehtBeiBegruendung ⟨⟨2020, 1, 1⟩, some ⟨2026, 3, 2⟩⟩ ⟨2026, 3, 1⟩ = .ja ∧
    gilt14eAlsVereinbart true ⟨⟨2026, 3, 1⟩, none⟩ ⟨2026, 3, 1⟩ = .offen := by decide

/-- § 15 Abs 1 Satz 1. -/
theorem preis15_beispiele :
    preisAngemessen false .ja = .angemessen ∧ preisAngemessen true .ja = .nichtNachDiesemSatz ∧
    preisAngemessen false .nein = .nichtNachDiesemSatz ∧ preisAngemessen false .offen = .offen := by decide

/-- § 15 Abs 1 Satz 2: ein Viertel von 1.000 Cent; Vereinbarung am Tag der Bekanntgabe noch rechtzeitig, danach nicht. -/
theorem anteilspreis15_beispiele :
    anteilsPreisAngemessen 1000 1 4 250 none ⟨2026, 5, 1⟩ false none = .ja ∧
    anteilsPreisAngemessen 1000 3 4 750 none ⟨2026, 5, 1⟩ false none = .ja ∧
    anteilsPreisAngemessen 1000 1 4 251 none ⟨2026, 5, 1⟩ false none = .offen ∧
    anteilsPreisAngemessen 1000 1 4 251 none ⟨2026, 5, 1⟩ false (some .rechtsprechung) = .nein ∧
    anteilsPreisAngemessen 1000 1 4 251 none ⟨2026, 5, 1⟩ false (some .wortlaut) = .offen ∧
    anteilsPreisAngemessen 1000 1 4 251 (some ⟨true, ⟨2026, 5, 1⟩⟩) ⟨2026, 5, 1⟩ false (some .rechtsprechung) = .offen ∧
    anteilsPreisAngemessen 1000 1 4 251 (some ⟨true, ⟨2026, 5, 2⟩⟩) ⟨2026, 5, 1⟩ false (some .rechtsprechung) = .nein ∧
    anteilsPreisAngemessen 1000 1 4 251 (some ⟨false, ⟨2026, 5, 1⟩⟩) ⟨2026, 5, 1⟩ false (some .rechtsprechung) = .nein ∧
    anteilsPreisAngemessen 1000 1 4 251 none ⟨2026, 5, 1⟩ true (some .rechtsprechung) = .offen ∧
    anteilsPreisAngemessen 1000 1 0 0 none ⟨2026, 5, 1⟩ false (some .rechtsprechung) = .offen ∧
    anteilsPreisAngemessen 1000 1 3 333 none ⟨2026, 5, 1⟩ false none = .offen := by decide

/-- § 15a: Der gerichtliche Preis ersetzt den Fixpreis nur bei Einwendungen und festgestellter offenkundiger Unangemessenheit. -/
theorem fixpreis_beispiele :
    fixpreisZulaessig .ja = .ja ∧ fixpreisZulaessig .nein = .offen ∧
    massgeblicherPreis 500 false .ja (some 400) = .fixpreis 500 ∧ massgeblicherPreis 500 true .nein (some 400) = .fixpreis 500 ∧
    massgeblicherPreis 500 true .offen (some 400) = .offen ∧ massgeblicherPreis 500 true .ja (some 400) = .vomGericht 400 ∧
    massgeblicherPreis 500 true .ja none = .nochFestzusetzen := by decide

/-- § 18 Abs 3b: ein Cent über dem ortsüblichen Preis ist offenkundig unangemessen, der ortsübliche Preis selbst nicht. -/
theorem massstab18_beispiele :
    offenkundigUnangemessen 501 (some 500) = .ja ∧ offenkundigUnangemessen 500 (some 500) = .nein ∧
    offenkundigUnangemessen 499 (some 500) = .nein ∧ offenkundigUnangemessen 501 none = .offen := by decide

/-- Beispielperson mit Aufenthalt und Zeugnis. -/
def beispielPerson : Person := ⟨false, none, some ⟨2020, 5, 1⟩, true, false⟩

/-- § 8 Abs 4: „mehr als fünf Jahre“ (der Jahrestag genügt nicht); Zeugnis oder Befreiung; Staatsbürgerschaft und Gleichstellung genügen. -/
theorem personenkreis15f_beispiele :
    imPersonenkreis beispielPerson ⟨2025, 5, 2⟩ = true ∧ imPersonenkreis beispielPerson ⟨2025, 5, 1⟩ = false ∧
    imPersonenkreis { beispielPerson with pruefungszeugnis := false } ⟨2026, 1, 1⟩ = false ∧
    imPersonenkreis { beispielPerson with pruefungszeugnis := false, zeugnisbefreit := true } ⟨2026, 1, 1⟩ = true ∧
    imPersonenkreis { beispielPerson with aufenthaltSeit := none } ⟨2026, 1, 1⟩ = false ∧
    imPersonenkreis { beispielPerson with aufenthaltSeit := none, oesterreichischeStaatsbuergerschaft := true } ⟨2026, 1, 1⟩ = true ∧
    imPersonenkreis { beispielPerson with aufenthaltSeit := none, gleichgestellt := some .ewr } ⟨2026, 1, 1⟩ = true := by decide +kernel

/-- Innerhalb des Kreises ändert § 15f bei neuen Verträgen nichts an `Eigentum.anspruch`. -/
theorem im_kreis_unveraendert (u : Uebertragung) (o : Objekt) (a f : Bool) :
    anspruchMitPersonenkreis ⟨2019, 8, 1⟩ u o a f true = some (anspruch u o a) := rfl

/-- Außerhalb des Kreises gibt es nie einen Anspruch nach lit a. -/
theorem ausser_kreis_kein_litA (d : Datum) (u : Uebertragung) (o : Objekt) (a f : Bool) :
    anspruchMitPersonenkreis d u o a f false ≠ some .litA ∧ anspruchMitPersonenkreis d u o a f false ≠ some .beide := by
  unfold anspruchMitPersonenkreis
  split
  · exact ⟨by simp, by simp⟩
  · cases anspruch u o a <;> simp <;> split <;> simp

/-- Außerhalb des Kreises: lit a fällt weg, lit b bleibt nur ohne die Sperre des Abs 2; am 31. Juli 2019 offen (Vorfassung). -/
theorem kreis_beispiele :
    anspruchMitPersonenkreis ⟨2019, 8, 1⟩ Eigentum.beispielUebertragung Eigentum.beispielObjekt false true true = some .litA ∧
    anspruchMitPersonenkreis ⟨2019, 8, 1⟩ Eigentum.beispielUebertragung Eigentum.beispielObjekt false true false
      = some .keinAnspruchNach15c ∧
    anspruchMitPersonenkreis ⟨2019, 8, 1⟩ Eigentum.beispielUebertragung Eigentum.beispielObjekt true false false = some .litB ∧
    anspruchMitPersonenkreis ⟨2019, 8, 1⟩ Eigentum.beispielUebertragung Eigentum.beispielObjekt true true false = none ∧
    anspruchMitPersonenkreis ⟨2019, 7, 31⟩ Eigentum.beispielUebertragung Eigentum.beispielObjekt false true false = none := by
  decide +kernel

/-- Hinweise und Angebot. -/
theorem hinweise_und_angebot :
    fehlendeHinweise true true = [] ∧ fehlendeHinweise false true = [.personenkreis] ∧ fehlendeHinweise true false = [.antragsrechte] ∧
    angebotDarfGelegtWerden ⟨2019, 8, 1⟩ true true false = .nein ∧ angebotDarfGelegtWerden ⟨2019, 7, 31⟩ true true false = .offen ∧
    angebotDarfGelegtWerden ⟨2019, 8, 1⟩ true true true = .offen ∧ angebotDarfGelegtWerden ⟨2019, 8, 1⟩ false true false = .offen ∧
    angebotDarfGelegtWerden ⟨2019, 8, 1⟩ true false false = .offen := by decide +kernel

end AustrianLawLean.WGG.WohnungseigentumPreis

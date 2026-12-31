import AustrianLawLean.ASVG.Ersatzzeiten227
import AustrianLawLean.ASVG.Bemessungsgrundlage242
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# GSVG: Versicherungszeiten in der Pensionsversicherung (§§ 114 bis 118)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 114 (`NOR12098596`),
§ 115 (`NOR40178468`), § 116 (`NOR40125183`), § 116a (`NOR40228036`), § 116b (`NOR40050009`), § 116c (`NOR12116040`),
§ 117 (`NOR40071090`), § 117a (`NOR40196048`), § 117b (`NOR40080774`), § 118 (`NOR40071092`), § 270 (`NOR12116090`, nur Abs 1), § 273 (`NOR40122589`, nur Abs 9). BGBl. I Nr. 147/2026
ändert diese Paragraphen nicht.

Zitate:
* **§ 115 Abs 1 Z 1 GSVG:** „wenn die Beiträge wirksam (§ 118) entrichtet worden sind;“
* **§ 115 Abs 4 GSVG:** „können für die Dauer des Verlassenschaftsverfahrens wirksam Beiträge zur Pflichtversicherung
  entrichten“.
* **§ 116 Abs 4 GSVG:** „Zeiten der im Abs. 1 Z. 3 genannten Art gelten bis zum Wegfall der Behinderung, längstens bis
  1. April 1959, als Ersatzzeiten“.
* **§ 116 Abs 8 GSVG:** „Sie können jedoch nach Maßgabe der folgenden Bestimmungen durch Beitragsentrichtung ganz oder
  teilweise anspruchs- bzw. leistungswirksam werden.“
* **§ 116a Abs 1 GSVG:** „unter der Voraussetzung, daß eine Beitragszeit nach diesem Bundesgesetz vorangeht oder nachfolgt“.
* **§ 118 Abs 1 GSVG:** „Beiträge, die nach dem Stichtag (§ 113 Abs. 2) für einen anderen Zeitraum als für das letzte dem
  Stichtag unmittelbar vorangehende Kalendervierteljahr und für das Kalendervierteljahr, in das der Stichtag fällt, geleistet
  werden, sind für die Leistung aus dem eingetretenen Versicherungsfall unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 298 Abs 4 und 6 GSVG (Übergang der Bemessung, siehe `GSVG.PvBemessung`), § 16 APG.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §115` 3 Treffer, `GSVG §116` 5, `GSVG §116a` 3, alle gelesen. VwGH: `GSVG §115`
58 Treffer, nicht gelesen; `GSVG §116` 8, nicht gelesen. VfGH und BVwG nicht abgefragt.

* **OGH RS0125850** (`ECLI:AT:OGH0002:2010:RS0125850`): »Wird im Rahmen eines Zahlungsplans eine aufgrund einer Versicherung
  nach dem GSVG bestehende Beitragsschuld nur mit der Quote bezahlt, so ist für die Ermittlung der Beitragszeiten nach § 115
  Abs 1 Z 1 GSVG auch nur der der Quote entsprechende Teil der Beitragszahlung heranzuziehen.« Wie viele Monate daraus
  werden, sagt der Satz nicht; `beitragszeit` gibt dann `.offen`.
* **OGH RS0116272** (`ECLI:AT:OGH0002:2002:RS0116272`): »Zur praktischen Durchführung enthält die Regelung (unwiderlegbare
  und) widerlegbare Zuordnungsvermutungen«. Zu `ASVG.Ersatzzeiten227.vermutung`, das § 116a Abs 5 und 6 wortgleich rechnet.
* **OGH RS0084582** (`ECLI:AT:OGH0002:1991:RS0084582`): »Grundsätzlich kommt eine Schulausbildung, die - abgesehen von den
  normalen Ferien - nicht das ganze Schuljahr andauert, für die Anrechnung nicht in Betracht.« Die Zahl voller Schuljahre ist
  darum Eingabe.
* **OGH RS0108437** (`ECLI:AT:OGH0002:1997:RS0108437`): »Zeiten des Bezuges von Krankengeld aus einer Zusatzversicherung sind
  nach dem GSVG (§§ 116, 116 a) keine Ersatzzeiten.«

## Spannungen

### § 116 Abs 4 verweist auf Z 3, die heute der Präsenz- und Zivildienst ist
**Art:** Novelle
**Wortlaut:** Der dritte Satz begrenzt „Zeiten der im Abs. 1 Z. 3 genannten Art“ auf die Zeit „bis zum Wegfall der
Behinderung“, längstens bis 1. April 1959. Z 3 sind heute die Zeiten des Präsenz-, Ausbildungs- und Zivildienstes, eine
Behinderung kennen erst die Z 4 und 5.
**Rechtsprechung:** Keine gelesen.
**Modell:** `ersatzzeit116` zählt Dienstzeiten ohne diese Grenze (Lesart: der Satz gehört zu den Behinderungsfällen der Z 4).
Ist die Behinderung weggefallen, zählt die Zeit nicht; besteht sie nach dem 1. April 1959 noch, ist das Ergebnis `.offen`.

### § 273 Abs 9 sagt nichts für Personen mit beiden Versicherungsgründen
**Art:** Lücke
**Wortlaut:** Die Beschränkung gilt „Für die gemäß § 2 Abs. 1 Z 4 Pflichtversicherten“. Wer früher als Gewerbetreibende
versichert war und jetzt neue Selbständige ist, fällt unter diese Worte und hat doch Zeiten, für die § 116 allein nichts
ausschließt.
**Rechtsprechung:** Keine gelesen.
**Modell:** `ersatzzeit116` gibt für die Z 1, 7 und 8 bei `z4UndAnderer` `.offen`. Lesart: Abs 9 gilt für neue Selbständige
ohne andere Versicherung. Gegenlesart: Er gilt für jeden, der nach Z 4 pflichtversichert ist, dann wäre es `nein`.

### Für Geburten vor dem 1. Juli 1997 gelten Teile des § 116a in alter Fassung
**Art:** Übergang
**Wortlaut:** Nach § 270 Abs 1 Satz 2 sind für Ansprüche auf Grund solcher Geburten § 116a Abs 5 Z 1 und Abs 6 „weiterhin in
der am 30. Juni 1997 geltenden Fassung anzuwenden“.
**Rechtsprechung:** Keine gelesen.
**Modell:** `erziehungsVermutung` rechnet für § 270 Abs 1 Satz 2 die geltende Fassung; die frühere ist nicht gelesen. Nach § 364
gilt die Fassung des § 116a Abs 6 mit ‚beide Elternteile Kinderbetreuungsgeld‘ erst für Geburten nach dem 28. Februar 2017; davor
(Fassung `NOR40151032`) nennt der Satz nur das Karenzgeld beider Eltern. Waren beide nur mit Kinderbetreuungsgeld und nicht
pensionsversichert, ordnet er nichts an.

## Befunde

* **Unbezahlte Pflichtbeiträge sind keine Beitragszeit (`beitragszeit_unbezahlt_zaehlt_nicht`).**
* **Nach dem Stichtag gezahlte Beiträge wirken nur für das Vierteljahr davor und das Vierteljahr des Stichtags
  (`stichtag_quartale`).**
* **Kindererziehungszeiten nach § 116a brauchen eine GSVG-Beitragszeit davor oder danach (`kindererziehung_grenzen`).**

**Annahmen:** (1) Ob ein Kalendervierteljahr oder eine Zahlung „nach dem Stichtag“ liegt, richtet sich nach dem Tag der
Zahlung und dem Monat des Zeitraums. (2) Ein Versicherungsfall ab dem 1. Jänner 2005 ist vorausgesetzt; ältere Übergänge
rechnet das Modul nicht. (3) Bei Fristen, die an einem freien Tag enden, ist offen, ob das Ende rückt.

## Nicht modelliert

@nicht-modelliert p116a/abs8: Beitrag aus dem Ausgleichsfonds für Familienbeihilfen für Wahl- und Pflegekinder, eine Zahlung zwischen Fonds und Träger ohne Folge für die versicherte Person
@nicht-modelliert p116/abs1/z1/satz3: Lagerung der Zeiten der Z 1 im Kalenderjahr so, dass sie sich mit Kindererziehung decken; das Modell verteilt keine Monate über das Jahr
@nicht-modelliert p117/s1/satz3: Nachentrichtung der Beiträge durch den Bund an den Träger, keine Folge für die versicherte Person
@nicht-modelliert p117/s1/satz4: Ermittlung der Beitragsgrundlage dieser Zeiten aus den früheren Einkünften (Verweis auf § 127 Abs 8), eine Rechnung mit Beträgen aus der Vergangenheit, für die das Modell keine Eingaben hat
@nicht-modelliert p117/s1/satz5: Beitragssatz der nachzuentrichtenden Beiträge richtet sich nach der zeitlichen Lagerung, Werte vergangener Jahrzehnte
@nicht-modelliert p117/s1/satz6: Beitragsgrundlage für § 127 bei diesen Zeiten, Beträge aus der Vergangenheit; die Folge wäre eine andere Bemessungsgrundlage
@nicht-modelliert p115/abs2/satz2: Anmerkung des RIS zu aufgehobenen Teilen, kein Normtext
@nicht-modelliert p116b/abs3/satz4: Anmerkung des RIS zu aufgehobenen Teilen, kein Normtext

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`): Die Überlebenden sind gleichwertig. Die Wertung des Kalenders (`.offen` oder `.ja` zum
Karfreitag) ändert das Ergebnis von `inFristVerschiebungOffen` nicht; der Tag 0 in `fristFreiwillig` gibt denselben Fristtag;
`staatsbuergerErfordernis` ist eine Disjunktion, vertauschte Argumente ändern nichts. `wirksamAb`, `feststellungStichtag` und
`schwerarbeitFeststellen` haben keine gültigen Mutanten.
-/

-- Modultabelle: §§ 114 bis 118 GSVG, OGH RS0125850, RS0116272 | `beitragszeit_unbezahlt_zaehlt_nicht`, `stichtag_quartale`, `kindererziehung_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvZeiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.ASVG.Ersatzzeiten227 (Kindschaft kindschaftZaehlt Vermutung vermutung erziehungsMonate ausbildungWirksam
  Leistungsfall Zweck ausbildungsMonate schuljahrZaehlt nachkaufBeitragJeMonat nachkaufMoeglich teilbetraegeZulaessig
  neuFestsetzung)
open AustrianLawLean.ASVG.FreiwilligeVersicherung16 (Bildung)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 114: Versicherungszeiten -/

/-- § 114: Versicherungszeiten sind die Beitragszeiten (§§ 115, 117) und die Ersatzzeiten (§§ 116 bis 117).
    @key p114/t1 -/
def versicherungszeit (beitragszeit ersatzzeit : Wertung) : Wertung := oder beitragszeit ersatzzeit

/-! ## § 115: Beitragszeiten -/

/-- § 115 Abs 1 Z 1: Zeit der Beitragspflicht nach dem GSVG oder dem GSPVG. Sie ist Beitragszeit nur, wenn die Beiträge
wirksam (§ 118) entrichtet sind. Bei Zahlung nur mit der Quote eines Zahlungsplans ist offen, welche Monate zählen (OGH
RS0125850).
    @key p115/abs1/z1 -/
def beitragszeit (beitragspflicht : Bool) (wirksamEntrichtet : Wertung) (nurQuoteImZahlungsplan : Bool) : Wertung :=
  if !beitragspflicht then nein
  else if nurQuoteImZahlungsplan then und wirksamEntrichtet offen
  else wirksamEntrichtet

/-- § 115 Abs 1 Z 2 bis 5: die weiteren Beitragszeiten. -/
inductive Art115 where
  /-- Z 2: Beiträge nach dem Handelskammer-Altersunterstützungsgesetz; `entrichtet`: Tag der Zahlung. -/
  | handelskammer (entrichtet : Datum)
  /-- Z 2a: Pflichtversicherung nach § 3 Abs 3, Beiträge des Bundes, des Verteidigungsministeriums oder eines Fonds. -/
  | paragraph3Abs3
  /-- Z 3: freiwillige Versicherung für den Kalendermonat `jahr`/`monat`; `verfahrenTage`: Dauer eines Verfahrens über
  Versicherungspflicht oder Weiterversicherung (Abs 2). -/
  | freiwillig (jahr monat : Nat) (zahlung : Datum) (nachtraeglichNach13a : Bool) (verfahrenTage : Nat)
    (wirksam : Wertung)
  /-- Z 4: erstattete oder überwiesene Beiträge zurückgezahlt. -/
  | zurueckgezahlt (damalsAlsBeitragszeitBeruecksichtigt : Bool)
  /-- Z 5: Anrechnungs- oder Überweisungsbetrag nach Bezügerecht geleistet. -/
  | bezuegeUeberweisung

/-- § 115 Abs 1 Z 3 und Abs 2: letzter Tag der Zwölfmonatsfrist nach dem Kalendermonat, verlängert um die Verfahrenstage. -/
def fristFreiwillig (jahr monat verfahrenTage : Nat) : Datum :=
  ((⟨jahr, monat, 1⟩ : Datum).plusMonate 13).vortag.plusTage verfahrenTage

/-- § 115 Abs 1 Z 2 bis 5 und Abs 2: Ist die Zeit Beitragszeit?
    @key p115/abs1/satz1
    @key p115/abs1/z2
    @key p115/abs1/z2a
    @key p115/abs1/z3
    @key p115/abs1/z4
    @key p115/abs1/z5
    @key p115/abs2/satz1 -/
def beitragszeitSonst : Art115 → Wertung
  | .handelskammer t => ofBool (t.le ⟨1959, 12, 31⟩)
  | .paragraph3Abs3 => ja
  | .freiwillig j m z nach13a tage w =>
    und w (if nach13a then ja else inFristVerschiebungOffen (argKalender .offen) (fristFreiwillig j m tage) z)
  | .zurueckgezahlt b => ofBool b
  | .bezuegeUeberweisung => ja

/-- § 115 Abs 4 und 4a: Kann die Witwe, der Witwer oder die eingetragene Partnerin Beiträge zur Pflichtversicherung für die
Dauer des Verlassenschaftsverfahrens wirksam entrichten? `hinterbliebenerGatteOderPartner`: sonst gibt es die Regel nicht;
`fuehrtBetriebFort`; `schonPflichtversichert`: schon aufgrund der Fortführung pflichtversichert gewesen; `zahlung` und
`ende` des Verlassenschaftsverfahrens (`none`: noch offen).
    @key p115/abs4/satz1
    @key p115/abs4/satz2
    @key p115/abs4a -/
def verlassenschaftsbeitraege (hinterbliebenerGatteOderPartner fuehrtBetriebFort schonPflichtversichert : Bool)
    (zahlung : Datum) (ende : Option Datum) : Wertung :=
  if !hinterbliebenerGatteOderPartner || !fuehrtBetriebFort || schonPflichtversichert then offen
  else match ende with
    | none => ja
    | some e => inFristVerschiebungOffen (argKalender .offen) (e.plusJahre 2) zahlung

/-- § 115 Abs 5: Beitragszeiten selbständiger bildender Künstler aus 1956 und 1957 nach dem ASVG werden in die GSVG-Pension
übernommen; sonst sagt der Satz nichts.
    @key p115/abs5 -/
def kuenstlerUebernahme (bildendeKuenstlerin : Bool) (jahr : Nat) : Wertung :=
  if bildendeKuenstlerin && (jahr = 1956 || jahr = 1957) then ja else offen

/-! ## § 116: Ersatzzeiten vor 2005 -/

/-- § 116 Abs 1 Z 1 Satz 2: Zwölftel an Ersatzmonaten aus der früheren selbständigen Erwerbstätigkeit: je vollem
Kalenderjahr 8 (Geburtsjahrgänge bis 1905), 7 (1906 bis 1916) oder 6 Monate, für jeden Restmonat ein Zwölftel davon.
Restmonate ab 12 sind keine Rest-Monate (`none`).
    @key p116/abs1/z1/satz2 -/
def ersatzZwoelftel (geburtsjahr volleJahre restMonate : Nat) : Option Nat :=
  if 12 ≤ restMonate then none
  else
    let je := if geburtsjahr ≤ 1905 then 8 else if geburtsjahr ≤ 1916 then 7 else 6
    some (12 * je * volleJahre + je * restMonate)

/-- § 116 Abs 1 Z 1 Satz 1: Erwerbstätigkeit als Ersatzzeit. `nach18`, `inOesterreich`: Lage der Zeit;
`haettePflichtversichert`: sie hätte bei früherem Beginn des Gesetzes die Pflichtversicherung begründet;
`lebensunterhaltUeberwiegend`: der Unterhalt kam überwiegend aus dem Ertrag.
    @key p116/abs1/z1/satz1 -/
def selbstaendigZeit (nach18 inOesterreich : Bool) (haettePflichtversichert lebensunterhaltUeberwiegend : Wertung) : Wertung :=
  alle [ofBool (nach18 && inOesterreich), haettePflichtversichert, lebensunterhaltUeberwiegend]

/-- § 116 Abs 4 Satz 1: Zeiten der Z 1 sind keine Ersatzzeiten, wenn während ihrer eine GSPVG-Pflichtversicherung bestand, ohne
dass die Beiträge wirksam entrichtet wurden.
    @key p116/abs4/satz1 -/
def z1Gesperrt (gspvgPflicht beitraegeWirksam : Bool) : Bool := gspvgPflicht && !beitraegeWirksam

/-- § 116 Abs 4 Satz 2: Zeiten der Z 2 sind Ersatzzeiten, sofern eine Beitrags- oder Ersatzzeit nach dem GSVG vorangeht oder
nachfolgt (notwendig).
    @key p116/abs4/satz2 -/
def z2Angeschlossen (davor danach : Bool) (erfuellt : Wertung) : Wertung := und (ofBool (davor || danach)) erfuellt

/-- § 116 Abs 1 Z 1 bis 8 und Abs 2: die Arten der Ersatzzeiten. -/
inductive Art116 where
  /-- Z 1: frühere selbständige Erwerbstätigkeit (`selbstaendigZeit`); `gspvgPflicht`, `beitraegeWirksam`: Abs 4 Satz 1. -/
  | selbstaendig (nach18 inOesterreich : Bool) (haettePflichtversichert lebensunterhaltUeberwiegend : Wertung)
    (gspvgPflicht beitraegeWirksam : Bool)
  /-- Z 2 lit a: Kriegsdienst, gleichgehaltener Dienst oder Kriegsgefangenschaft (Abs 2: Heimkehr in der nötigen Zeit und
  Zivilinternierung zählen dazu); `staatsbuergerAmStichtag`, `staatsbuergerAm1938`: Abs 2 Satz 3. -/
  | kriegsdienst (staatsbuergerAmStichtag staatsbuergerAm1938 : Bool)
  /-- Z 2 lit b: Anstaltspflege im Anschluss daran, mit Beschädigtenrente ab 70 %. -/
  | anstaltNachKrieg (staatsbuergerAmStichtag staatsbuergerAm1938 : Bool) (ursaechlich : Wertung) (renteProzent : Nat)
  /-- Z 2 lit c: sonst Wehr- oder Arbeitsdienstpflicht. -/
  | wehrOderArbeitsdienst (staatsbuergerAmStichtag staatsbuergerAm1938 : Bool)
  /-- Z 3: Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzOderZivildienst
  /-- Z 4: aus politischen oder religiösen Gründen oder wegen Abstammung gehindert. `behinderungWeggefallen`: Abs 4 Satz 4,
  auch anzunehmen bei neuem Wohnsitz im Inland oder mehr als einem Jahr ununterbrochener selbständiger Tätigkeit. -/
  | verfolgung (letzteTaetigkeitHoechstensDreiJahre zuvorDreiJahreAusgeuebt behinderungWeggefallen : Bool)
  /-- Z 5: durch gewerberechtliche oder kriegswirtschaftliche Maßnahmen 1939 bis 1945 gehindert. -/
  | gewerbemassnahme
  /-- Z 6: Übergangsgeld aus Unfall- oder Pensionsversicherung. -/
  | uebergangsgeld
  /-- Z 7: unentgeltliche berufliche Ausbildung eines Kriegsbeschädigten vor 1973. -/
  | ausbildungKriegsbeschaedigt
  /-- Z 8: Anstaltspflege nach dem 9. Mai 1945 (Opferfürsorge, Rente ab 70 %, Unmittelbarkeit). -/
  | anstaltOpferfuersorge (ursaechlich unmittelbar : Wertung) (renteProzent : Nat)

/-- § 116 Abs 2 Satz 1 und 2: Zählt die Zeit als Kriegsgefangenschaft? Zivilinternierung steht ihr gleich, die Heimkehr zählt,
soweit sie nicht länger dauerte als nötig.
    @key p116/abs2/satz1
    @key p116/abs2/satz2 -/
def kriegsgefangenschaft (gefangen zivilinterniert heimkehrInNoetigerZeit : Bool) : Bool :=
  gefangen || zivilinterniert || heimkehrInNoetigerZeit

private def staatsbuergerErfordernis (amStichtag am1938 : Bool) : Bool := amStichtag || am1938

/-- § 116 Abs 1 Z 1 bis 8, Abs 2 Satz 3 und Abs 4: Erfüllt die Zeit die Art? `zeit`: ein Tag der Zeit.
    @key p116/abs1/z2/satz1
    @key p116/abs1/z2/lita
    @key p116/abs1/z2/litb
    @key p116/abs1/z2/litc
    @key p116/abs1/z3
    @key p116/abs1/z4
    @key p116/abs1/z5
    @key p116/abs1/z6
    @key p116/abs1/z7
    @key p116/abs1/z8/satz1
    @key p116/abs1/z8/satz2
    @key p116/abs2/satz3
    @key p116/abs4/satz3
    @key p116/abs4/satz4
    @key p116/abs4/satz5 -/
def artErfuellt (zeit : Datum) : Art116 → Wertung
  | .selbstaendig n i h l pflicht wirksam =>
    if z1Gesperrt pflicht wirksam then nein else selbstaendigZeit n i h l
  | .kriegsdienst a b => ofBool (staatsbuergerErfordernis a b)
  | .anstaltNachKrieg a b u r => und (ofBool (staatsbuergerErfordernis a b && decide (70 ≤ r))) u
  | .wehrOderArbeitsdienst a b => ofBool (staatsbuergerErfordernis a b)
  | .praesenzOderZivildienst => ja
  | .verfolgung nah drei weg => if !(nah && drei) || weg then nein else if zeit.le ⟨1959, 4, 1⟩ then ja else offen
  | .gewerbemassnahme => ofBool ((⟨1939, 1, 1⟩ : Datum).le zeit && zeit.le ⟨1945, 5, 9⟩)
  | .uebergangsgeld => ja
  | .ausbildungKriegsbeschaedigt => ofBool (zeit.lt ⟨1973, 1, 1⟩)
  | .anstaltOpferfuersorge u um r => alle [ofBool (decide (70 ≤ r)), u, um]

private def istZ2 : Art116 → Bool
  | .kriegsdienst _ _ => true
  | .anstaltNachKrieg _ _ _ _ => true
  | .wehrOderArbeitsdienst _ _ => true
  | _ => false

/-- § 273 Abs 9: Auf welchem Grund ist die Person pflichtversichert? Danach richtet sich, welche Zeiten des § 116 gelten. -/
inductive Grund116 where
  /-- Nie nach § 2 Abs 1 Z 4 pflichtversichert (etwa Gewerbetreibende). -/
  | nichtZ4
  /-- Nur nach § 2 Abs 1 Z 4 pflichtversichert (neue Selbständige). -/
  | nurZ4
  /-- Beides, gleichzeitig oder nacheinander (etwa früher Gewerbeschein, jetzt neue Selbständige). -/
  | z4UndAnderer
  /-- Selbständig erwerbstätig und in § 3 Abs 3 in der Fassung BGBl. I Nr. 64/1997 genannt: Wirtschaftstreuhänder (samt
  persönlich haftenden Gesellschaftern und Fortbetrieben), Dentisten, hauptberufliche freiberufliche Journalisten und
  bildende Künstler, freiberufliche Tierärzte. -/
  | genanntAbs3
  deriving DecidableEq

/-- § 273 Abs 9: Die Z 1, 7 und 8 des § 116 Abs 1 sind für nur nach Z 4 Pflichtversicherte keine Ersatzzeiten. -/
private def nichtInAbs9 : Art116 → Bool
  | .selbstaendig _ _ _ _ _ _ => true
  | .ausbildungKriegsbeschaedigt => true
  | .anstaltOpferfuersorge _ _ _ => true
  | _ => false

private def beschraenkt273 (g : Grund116) (nichtGenannt : Bool) (w : Wertung) : Wertung :=
  if !nichtGenannt then w
  else match g with
    | .nurZ4 => nein
    | .z4UndAnderer => und offen w
    | .nichtZ4 => w
    | .genanntAbs3 => w

/-- § 116 Abs 1 Einleitung, Abs 3, Abs 4 und 5: Zählt die Zeit als Ersatzzeit? `zeit`: ein Tag der Zeit vor 2005;
`beitragszeitSchon`: sie ist schon Beitragszeit; `anderswoGewirkt`: schon in einer anderen Pensionsversicherung berücksichtigt;
`ganzerMonat`: die Voraussetzung bestand den ganzen Kalendermonat; `davor`, `danach`: eine Beitrags- oder Ersatzzeit nach dem
GSVG geht voran oder folgt nach (nur für die Z 2 nötig). `grund`: § 273 Abs 9. Nach ihm gelten für nur nach Z 4
Pflichtversicherte bloß die Z 2 bis 6 (samt Abs 2) und die Zeiten des Abs 7; die Z 1, 7 und 8 geben `nein`, bei beiden Gründen
ist es `.offen`. Bei der Anwendung tritt an die Stelle der selbständigen Erwerbstätigkeit nach Z 1 die betriebliche
Erwerbstätigkeit nach § 22 Z 1 bis 3 oder § 23 Z 1 oder 2 EStG 1988 (von Bedeutung bei Z 4 und 5 und Abs 4; die Z 2 selbst
nennt keine Erwerbstätigkeit). Die Bedingungen der Abs 3 bis 5 gelten weiter.
    @key p273/abs9
    @key p116/abs1/satz1
    @key p116/abs3
    @key p116/abs5/satz1
    @key p116/abs5/satz2 -/
def ersatzzeit116 (grund : Grund116) (zeit : Datum) (art : Art116)
    (beitragszeitSchon anderswoGewirkt ganzerMonat davor danach : Bool) : Wertung :=
  beschraenkt273 grund (nichtInAbs9 art) <|
  if !(zeit.lt ⟨2005, 1, 1⟩) || beitragszeitSchon || anderswoGewirkt || !ganzerMonat then nein
  else if istZ2 art then z2Angeschlossen davor danach (artErfuellt zeit art)
  else artErfuellt zeit art

/-- § 116 Abs 6: die Gleichstellung von Zeiten im früheren Österreich-Ungarn. -/
inductive Abs6 where
  /-- lit a: am 11. Juli 1953 nicht nur vorübergehend in Österreich, österreichisch oder volksdeutsch. -/
  | aufenthalt1953 (oesterreichischOderVolksdeutsch : Bool)
  /-- lit b: Volksdeutsche mit bewilligter Einreise, ohne Verschulden nicht gekommen. -/
  | volksdeutscheOhneVerschulden
  /-- lit c: Österreicher, ohne Verschulden den Wohnsitz nicht verlegen können. -/
  | oesterreicherOhneVerschulden
  /-- lit d: nach dem 11. Juli 1953 aus Gefangenschaft oder Internierung entlassen. -/
  | entlassenNach1953

/-- § 116 Abs 6: Werden Zeiten gleichartiger Tätigkeit im früheren Gebiet der Monarchie den Zeiten der Z 1 gleichgestellt?
Notwendig ist der Wohnsitz in Österreich am Stichtag und eine der vier Gruppen. „unvorgreiflich künftiger zwischenstaatlicher
Regelung“: ob eine Regelung vorgeht, ist Eingabe. `grund`: Die gleichgestellten Zeiten sind solche der Z 1, die nach § 273 Abs 9 für nur
nach Z 4 Pflichtversicherte nicht gelten.
    @key p116/abs6/satz1
    @key p116/abs6/lita
    @key p116/abs6/litb
    @key p116/abs6/litc
    @key p116/abs6/litd -/
def altoesterreichGleichgestellt (grund : Grund116) (wohnsitzAmStichtag : Bool) (gruppe : Option Abs6)
    (zwischenstaatlichAnders : Bool) : Wertung :=
  if zwischenstaatlichAnders then offen
  else beschraenkt273 grund true <|
  if !wohnsitzAmStichtag then nein
  else match gruppe with
    | none => nein
    | some (.aufenthalt1953 b) => ofBool b
    | some .volksdeutscheOhneVerschulden => ja
    | some .oesterreicherOhneVerschulden => ja
    | some .entlassenNach1953 => ja

/-! ## § 116 Abs 7 bis 10 und § 116c: Schul- und Studienzeiten -/

/-- § 116 Abs 7: Ersatzmonate aus Schule, Studium oder Ausbildung nach dem 15. Lebensjahr, mit den Höchstmaßen der
Bildungsart (Einheiten wie in `ASVG.Ersatzzeiten227.ausbildungsMonate`). `beginnjahr` des ersten Schuljahres; `einheiten`:
nur die vor dem 1. Jänner 2005 liegenden, eine ab 2005 begonnene Ausbildung zählt nicht. `anderswoGewirkt`: schon in einer
anderen Pensionsversicherung berücksichtigt (Abs 3).
    @key p116/abs7/satz1
    @key p116/abs7/satz2 -/
def schulzeitMonate (geburtsjahr beginnjahr : Nat) (b : Bildung) (einheiten : Nat) (anderswoGewirkt : Bool) : Nat :=
  if !anderswoGewirkt && schuljahrZaehlt beginnjahr geburtsjahr && decide (beginnjahr < 2005) then ausbildungsMonate b einheiten else 0

/-- § 116 Abs 8: Sind Schul- und Studienzeiten wirksam? Ohne Beitragsentrichtung nur für die Anspruchsvoraussetzungen beim Tod.
Das GSVG kennt, anders als § 227 Abs 5 ASVG, keine Ausnahme für den besonderen Pensionsbeitrag. Nicht eingerechnet ist
§ 266 Abs 7: Bei Männern bis zum Jahrgang 1941 und Frauen bis 1946 bleiben die Zeiten ganz oder teilweise ohne Beitrag
anspruchswirksam (`GSVG.UebergangLeistung.sechstel266`); für sie gilt ein `false` für den Anspruch hier nicht.
    @key p116/abs8/satz1
    @key p116/abs8/z1
    @key p116/abs8/z2
    @key p116/abs8/s1 -/
def schulzeitWirksam (fall : Leistungsfall) (zweck : Zweck) (beitraegeEntrichtet : Bool) : Bool :=
  ausbildungWirksam fall zweck beitraegeEntrichtet false

/-- § 116 Abs 9: Beitrag je nachzukaufendem Ersatzmonat in Cent: 22,8 % des Dreißigfachen der Höchstbeitragsgrundlage nach
§ 45 Abs 1 ASVG, die bei der Feststellung der Berechtigung gilt; nach dem 40. Geburtstag mit einem Verordnungsfaktor (in
Tausendsteln). Nur für 2026 und 2027 gerechnet.
    @key p116/abs9/satz1
    @key p116/abs9/satz2
    @key p116/abs9/satz3 -/
def nachkaufBeitrag (jahr : Nat) (nachVollendung40 : Bool) (faktorTausendstel : Option Nat) : Option Rat :=
  (match jahr with
    | 2026 => some ASVG.Beitragsgrundlage.hbgTag2026
    | 2027 => some ASVG.Beitragsgrundlage.hbgTag2027
    | _ => none).bind fun hbg => nachkaufBeitragJeMonat hbg nachVollendung40 faktorTausendstel

/-- § 116 Abs 10 Satz 1 und 2: Antrag auf Beitragsentrichtung bis zum Stichtag bei jedem Träger mit mindestens einem
Versicherungsmonat.
    @key p116/abs10/satz1
    @key p116/abs10/satz2 -/
def nachkaufAntrag (antrag stichtag : Datum) (versicherungsmonateBeimTraeger : Nat) (vorDemStichtagEingeleitet : Bool) :
    Wertung := nachkaufMoeglich antrag stichtag versicherungsmonateBeimTraeger vorDemStichtagEingeleitet

/-- § 116 Abs 10 Satz 3: Teilbeträge höchstens das Dreifache der Ersatzmonate.
    @key p116/abs10/satz3 -/
def nachkaufRaten (teilbetraege ersatzmonate : Nat) : Wertung := teilbetraegeZulaessig teilbetraege ersatzmonate

/-- § 116 Abs 10 Satz 4: Wird die Höhe neu festgesetzt (Raten ohne triftigen Grund unterbrochen, oder ohne Raten nicht binnen
drei Monaten ab der Verständigung gezahlt)?
    @key p116/abs10/satz4
    @key p116/abs10/z1
    @key p116/abs10/z2 -/
def nachkaufNeuFestsetzung (ratenVereinbart : Bool) (unterbrochenOhneGrund : Wertung) (verstaendigung : Datum)
    (zahlung : Option Datum) (heute : Datum) : Wertung :=
  neuFestsetzung (argKalender .offen) ratenVereinbart unterbrochenOhneGrund verstaendigung zahlung heute

/-- § 116 Abs 10 Schlussteil: Die nachgekauften Monate wirken ab dem Einlangen der Zahlung.
    @key p116/abs10/s1 -/
def wirksamAb (eingelangt tag : Datum) : Bool := eingelangt.le tag

/-- Art eines Schulmonats nach dem Nachkauf. -/
inductive Schulmonat where
  | ersatzzeit
  | freiwilligeBeitragszeit
  deriving DecidableEq

/-- § 116c: Nachgekaufte Schul- und Studienzeiten gelten als Beitragszeiten der freiwilligen Versicherung.
    @key p116c/t1 -/
def schulmonatArt (nachgekauft : Bool) : Schulmonat := if nachgekauft then .freiwilligeBeitragszeit else .ersatzzeit

/-! ## § 116a und § 116b: Kindererziehung -/

/-- § 116a Abs 1 und 2: Ist die Erziehungszeit eine Ersatzzeit? Nur 1956 bis 2004, mit GSVG-Beitragszeit davor oder danach, im
Inland, bei tatsächlicher und überwiegender Erziehung eines Kindes nach Abs 2. Ob die Voraussetzung vorliegt, ist offen, wenn
die Erziehung nicht im Inland stattfand (Unionsrecht kann mehr verlangen).
    @key p116a/abs1/satz1
    @key p116a/abs2/satz1
    @key p116a/abs2/z1
    @key p116a/abs2/z4
    @key p116a/abs2/z5
    @key p116a/abs2/z6
    @key p116a/abs4/satz1 -/
def kindererziehungszeit (zeit : Datum) (beitragszeitDavorOderDanach tatsaechlichUndUeberwiegend imInland : Wertung)
    (k : Kindschaft) : Wertung :=
  if !((⟨1956, 1, 1⟩ : Datum).le zeit && zeit.lt ⟨2005, 1, 1⟩ && kindschaftZaehlt k) then nein
  else alle [beitragszeitDavorOderDanach, tatsaechlichUndUeberwiegend, if imInland = nein then offen else imInland]

/-- § 116a Abs 1 und 3: Erziehungsmonate für ein Kind, höchstens 48 (Mehrlinge 60), bis zur nächsten Geburt.
    @key p116a/abs1/satz2
    @key p116a/abs3 -/
def monate116a (mehrling : Bool) (dauer : Nat) (naechstes : Option (Nat × Option Nat)) : Option Nat :=
  erziehungsMonate mehrling dauer naechstes

/-- § 116a Abs 4 bis 6: Wer wird vermutet, das Kind erzogen zu haben? Wortgleich mit § 227a Abs 5 und 6 ASVG.
    @key p116a/abs4/satz2
    @key p116a/abs5/satz1
    @key p116a/abs5/z1
    @key p116a/abs5/z2
    @key p116a/abs5/s1
    Bei Geburten vor dem 1. März 2017 (§ 364) erfasst Abs 6 den Fall nicht, dass beide Eltern Kinderbetreuungsgeld (`nurKbg`,
    nicht Karenzgeld) bezogen und keiner pensionsversichert war; dann ist nichts vermutet.
    @key p116a/abs6 -/
def erziehungsVermutung (geburt : Datum) (nurKbg : Bool) (mutter vater : ASVG.Ersatzzeiten227.Elterndaten) : Option Vermutung :=
  if geburt.lt ⟨2017, 3, 1⟩ && nurKbg && mutter.bezogGeld && vater.bezogGeld && !mutter.pflichtversichert &&
      !vater.pflichtversichert then none
  else vermutung mutter vater

/-- § 116b Abs 1: Erziehungszeit vor 1956. Wohnsitz im Inland bei der Geburt, nur eigene Kinder (die Verweisung nennt
§ 116a Abs 2 Z 1 bis 3, Z 2 und 3 sind aufgehoben), tatsächlich und überwiegend erzogen.
    @key p116b/abs1/satz1
    @key p116b/abs1/z1
    @key p116b/abs1/z2
    @key p116b/abs1/s1
    @key p116b/abs3/satz1 -/
def kindererziehungVor1956 (zeit : Datum) (wohnsitzBeiGeburtImInland : Bool) (eigenesKind : Bool)
    (tatsaechlichUndUeberwiegend imInland : Wertung) : Wertung :=
  if !(zeit.lt ⟨1956, 1, 1⟩ && wohnsitzBeiGeburtImInland && eigenesKind) then nein
  else und tatsaechlichUndUeberwiegend (if imInland = nein then offen else imInland)

/-- § 116b Abs 1 und 2: höchstens 48 Monate (keine Verlängerung bei Mehrlingen), bis zur nächsten Geburt.
    @key p116b/abs2 -/
def monate116b (dauer : Nat) (naechstes : Option (Nat × Option Nat)) : Option Nat := erziehungsMonate false dauer naechstes

/-- § 116b Abs 3 Satz 2 und 3: Vermutet wird die weibliche Versicherte; die Vermutung ist widerlegbar.
    @key p116b/abs3/satz2
    @key p116b/abs3/satz3 -/
def angerechnetVor1956 (weiblich : Bool) (widerlegt : Wertung) : Wertung := if weiblich then nicht widerlegt else widerlegt

/-! ## § 117: Zeiten einer entschädigten Anhaltung -/

/-- Wozu eine entschädigte Anhaltung wird. -/
inductive Zeit117 where
  | keine
  | ersatzzeit
  | beitragszeitPflicht
  deriving DecidableEq

/-- § 117: Anhaltungszeiten mit anerkanntem (Z 1) oder gerichtlich zuerkanntem (Z 2) Ersatzanspruch gelten als
Versicherungszeiten, wenn vorher GSVG-Zeiten erworben wurden und sie noch keine sind: vor dem ersten möglichen Beitrag der
Gruppe als Ersatzzeiten, danach als Beitragszeiten der Pflichtversicherung.
    @key p117/t1/satz1
    @key p117/z1
    @key p117/z2
    @key p117/s1/satz1
    @key p117/s1/satz2 -/
def anhaltungszeit (anspruchAnerkannt gerichtlichZuerkannt schonVersicherungszeit zeitenVorher vorErstemMoeglichenBeitrag :
    Bool) : Zeit117 :=
  if !(anspruchAnerkannt || gerichtlichZuerkannt) || schonVersicherungszeit || !zeitenVorher then .keine
  else if vorErstemMoeglichenBeitrag then .ersatzzeit else .beitragszeitPflicht

/-! ## §§ 117a und 117b: Feststellung -/

/-- § 117a Abs 1: Stichtag, zu dem die Zeiten auf Antrag festzustellen sind (§ 113 Abs 2 entsprechend); `none` ohne Antrag.
    @key p117a/abs1/satz1
    @key p117a/abs1/satz2 -/
def feststellungStichtag (antrag : Option Datum) : Option Datum :=
  ASVG.Bemessungsgrundlage242.feststellungStichtag antrag

/-- § 117a Abs 2: Schwerarbeitszeiten werden frühestens zehn Jahre vor dem Anfallsalter festgestellt, wenn anzunehmen ist, dass
die Voraussetzungen vor dem Regelpensionsalter erfüllt werden.
    @key p117a/abs2 -/
def schwerarbeitFeststellen (antrag anfallsalterVollendet : Datum) (prognose : Wertung) : Wertung :=
  ASVG.Bemessungsgrundlage242.schwerarbeitFeststellen antrag anfallsalterVollendet prognose

/-- § 117b: Eine zum Nachteil unrichtige Feststellung wird bei wesentlichem Irrtum oder offenkundigem Versehen berichtigt.
    @key p117b/t1 -/
def feststellungBerichtigen (bescheidFestgestellt : Bool) (irrtumWesentlich versehenOffenkundig : Wertung)
    (zumNachteil : Bool) : Wertung :=
  ASVG.Bemessungsgrundlage242.berichtigen bescheidFestgestellt irrtumWesentlich versehenOffenkundig zumNachteil

/-! ## § 118: unwirksame Beiträge -/

/-- Kalendervierteljahr als fortlaufende Zahl. -/
def quartal (d : Datum) : Nat := d.jahr * 4 + (d.monat - 1) / 3

/-- § 118 Abs 2: die Ausnahmen. -/
inductive Ausnahme118 where
  /-- lit a: Pflicht oder Berechtigung erst nach dem Stichtag in einem vorher eingeleiteten Verfahren festgestellt. -/
  | vorherEingeleitet (vorStichtag : Bool)
  /-- lit b: Beiträge nach § 40a, binnen drei Monaten ab der Vorschreibung. -/
  | nachentrichtung40a (vorschreibung : Datum)
  /-- lit c: Beiträge nach § 115 Abs 4. -/
  | verlassenschaft
  /-- lit d: Fälle der Überweisungs- und Anrechnungsbeträge (§§ 175 GSVG, 311 ASVG, 167 BSVG, 13 Abs 3 BBezG, 49h Abs 3
  BezG). -/
  | ueberweisung
  /-- lit e: Beiträge nach § 33 Abs 9, die der Bund trägt. -/
  | bundesmittel33
  /-- lit f: Nachzahlung nach § 35a wegen verletzter Meldepflicht nach dem ASVG, die einer anderen Person obliegt. -/
  | meldepflicht35a (anderePerson : Bool)
  /-- lit g: Beiträge nach § 35 Abs 2 zweiter Satz, Abs 3 oder 4. -/
  | paragraph35
  /-- lit h: Beiträge, die Leistungen nach § 143 erhöhen. -/
  | leistungserhoehung143
  /-- lit i: Beiträge nach § 25 Abs 6a, binnen drei Monaten ab Verständigung. -/
  | paragraph25Abs6a (verstaendigung : Datum)
  /-- lit j: Beiträge nach § 27e, die der Bund oder ein öffentlicher Fonds zahlt. -/
  | paragraph27e

/-- § 118 Abs 2: Rettet die Ausnahme eine Zahlung am Tag `zahlung`?
    @key p118/abs2/satz1
    @key p118/abs2/lita
    @key p118/abs2/litb
    @key p118/abs2/litc
    @key p118/abs2/litd
    @key p118/abs2/lite
    @key p118/abs2/litf
    @key p118/abs2/litg
    @key p118/abs2/lith
    @key p118/abs2/liti
    @key p118/abs2/litj -/
def ausnahmeGreift (zahlung : Datum) : Ausnahme118 → Wertung
  | .vorherEingeleitet b => ofBool b
  | .nachentrichtung40a v => inFristVerschiebungOffen (argKalender .offen) (v.plusMonate 3) zahlung
  | .verlassenschaft => ja
  | .ueberweisung => ja
  | .bundesmittel33 => ja
  | .meldepflicht35a b => ofBool b
  | .paragraph35 => ja
  | .leistungserhoehung143 => ja
  | .paragraph25Abs6a v => inFristVerschiebungOffen (argKalender .offen) (v.plusMonate 3) zahlung
  | .paragraph27e => ja

/-- § 118 Abs 1: Ist der nach dem Stichtag gezahlte Beitrag für diesen Versicherungsfall unwirksam? `zeitraum`: ein Tag des
Zeitraums, für den gezahlt wird.
    @key p118/abs1 -/
def beitragUnwirksam (zahlung stichtag zeitraum : Datum) (ausnahme : Option Ausnahme118) : Wertung :=
  if zahlung.le stichtag || quartal zeitraum = quartal stichtag || quartal zeitraum + 1 = quartal stichtag then nein
  else match ausnahme with
    | none => ja
    | some a => nicht (ausnahmeGreift zahlung a)

/-! ## Sätze -/

/-- Pflichtbeiträge, die nicht entrichtet sind, ergeben keine Beitragszeit, auch wenn die Pflicht bestand; bezahlte schon. -/
theorem beitragszeit_unbezahlt_zaehlt_nicht :
    beitragszeit true nein false = nein ∧ beitragszeit true ja false = ja ∧ beitragszeit true offen false = offen ∧
    beitragszeit true ja true = offen ∧ beitragszeit true nein true = nein ∧ beitragszeit false ja false = nein := by
  decide

theorem beitragszeit_sonst_beispiele :
    beitragszeitSonst (.handelskammer ⟨1959, 12, 31⟩) = ja ∧ beitragszeitSonst (.handelskammer ⟨1960, 1, 1⟩) = nein ∧
    beitragszeitSonst .paragraph3Abs3 = ja ∧ beitragszeitSonst .bezuegeUeberweisung = ja ∧
    beitragszeitSonst (.zurueckgezahlt true) = ja ∧ beitragszeitSonst (.zurueckgezahlt false) = nein ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 3, 31⟩ false 0 ja) = ja ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 4, 1⟩ false 0 ja) = nein ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 4, 1⟩ true 0 ja) = ja ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 4, 10⟩ false 10 ja) = ja ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 4, 14⟩ false 10 ja) = nein ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 3, 1⟩ false 0 nein) = nein ∧
    versicherungszeit nein ja = ja ∧ versicherungszeit nein nein = nein ∧ versicherungszeit offen nein = offen := by
  decide +kernel

/-- Endet eine Frist an einem Samstag, ist offen, ob eine Zahlung am folgenden Montag noch rechtzeitig ist. -/
theorem gsvg_frist_am_wochenende :
    beitragszeitSonst (.freiwillig 2025 10 ⟨2026, 11, 2⟩ false 0 ja) = offen ∧
    verlassenschaftsbeitraege true true false ⟨2028, 1, 3⟩ (some ⟨2026, 1, 1⟩) = offen ∧
    nachkaufNeuFestsetzung false nein ⟨2026, 7, 31⟩ (some ⟨2026, 11, 2⟩) ⟨2026, 12, 1⟩ = offen ∧
    ausnahmeGreift ⟨2026, 11, 2⟩ (.nachentrichtung40a ⟨2026, 7, 31⟩) = offen ∧
    ausnahmeGreift ⟨2026, 11, 2⟩ (.paragraph25Abs6a ⟨2026, 7, 31⟩) = offen := by decide +kernel

theorem verlassenschaft_zwei_jahre :
    verlassenschaftsbeitraege true true false ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = ja ∧
    verlassenschaftsbeitraege true true false ⟨2028, 5, 4⟩ (some ⟨2026, 5, 3⟩) = nein ∧
    verlassenschaftsbeitraege true true false ⟨2026, 1, 2⟩ none = ja ∧
    verlassenschaftsbeitraege false true false ⟨2026, 1, 2⟩ none = offen ∧
    verlassenschaftsbeitraege true false false ⟨2026, 1, 2⟩ none = offen ∧
    verlassenschaftsbeitraege true true true ⟨2026, 1, 2⟩ none = offen ∧
    kuenstlerUebernahme true 1956 = ja ∧ kuenstlerUebernahme true 1957 = ja ∧ kuenstlerUebernahme true 1958 = offen ∧
    kuenstlerUebernahme true 1955 = offen ∧ kuenstlerUebernahme false 1956 = offen := by decide +kernel

theorem ersatz_gewerbe_jahrgaenge :
    ersatzZwoelftel 1905 1 0 = some 96 ∧ ersatzZwoelftel 1906 1 0 = some 84 ∧ ersatzZwoelftel 1916 1 0 = some 84 ∧
    ersatzZwoelftel 1917 1 0 = some 72 ∧ ersatzZwoelftel 1917 2 11 = some 210 ∧ ersatzZwoelftel 1917 0 12 = none ∧
    selbstaendigZeit true true ja ja = ja ∧ selbstaendigZeit false true ja ja = nein ∧
    selbstaendigZeit true false ja ja = nein ∧ selbstaendigZeit true true nein ja = nein ∧
    selbstaendigZeit true true ja offen = offen := by decide

theorem ersatzzeit_arten :
    artErfuellt ⟨1944, 1, 1⟩ (.kriegsdienst true false) = ja ∧ artErfuellt ⟨1944, 1, 1⟩ (.kriegsdienst false true) = ja ∧
    artErfuellt ⟨1944, 1, 1⟩ (.kriegsdienst false false) = nein ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltNachKrieg true false ja 70) = ja ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltNachKrieg false true ja 70) = ja ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltNachKrieg true false ja 69) = nein ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltNachKrieg false false ja 70) = nein ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltNachKrieg true false offen 80) = offen ∧
    artErfuellt ⟨1942, 1, 1⟩ (.wehrOderArbeitsdienst false true) = ja ∧
    artErfuellt ⟨1942, 1, 1⟩ (.wehrOderArbeitsdienst false false) = nein ∧
    artErfuellt ⟨1990, 1, 1⟩ .praesenzOderZivildienst = ja ∧ artErfuellt ⟨1990, 1, 1⟩ .uebergangsgeld = ja ∧
    artErfuellt ⟨1959, 4, 1⟩ (.verfolgung true true false) = ja ∧ artErfuellt ⟨1959, 4, 2⟩ (.verfolgung true true false) = offen ∧
    artErfuellt ⟨1950, 1, 1⟩ (.verfolgung false true false) = nein ∧ artErfuellt ⟨1950, 1, 1⟩ (.verfolgung true false false) = nein ∧
    artErfuellt ⟨1950, 1, 1⟩ (.verfolgung true true true) = nein ∧
    artErfuellt ⟨1939, 1, 1⟩ .gewerbemassnahme = ja ∧ artErfuellt ⟨1938, 12, 31⟩ .gewerbemassnahme = nein ∧
    artErfuellt ⟨1945, 5, 9⟩ .gewerbemassnahme = ja ∧ artErfuellt ⟨1945, 5, 10⟩ .gewerbemassnahme = nein ∧
    artErfuellt ⟨1972, 12, 31⟩ .ausbildungKriegsbeschaedigt = ja ∧
    artErfuellt ⟨1973, 1, 1⟩ .ausbildungKriegsbeschaedigt = nein ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltOpferfuersorge ja ja 70) = ja ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltOpferfuersorge ja ja 69) = nein ∧
    artErfuellt ⟨1946, 1, 1⟩ (.anstaltOpferfuersorge ja offen 70) = offen ∧
    kriegsgefangenschaft false true false = true ∧ kriegsgefangenschaft true false false = true ∧
    kriegsgefangenschaft false false true = true ∧ kriegsgefangenschaft false false false = false := by decide

theorem ersatzzeit_ausschluesse :
    ersatzzeit116 .nichtZ4 ⟨2004, 12, 31⟩ .praesenzOderZivildienst false false true false false = ja ∧
    ersatzzeit116 .nichtZ4 ⟨2005, 1, 1⟩ .praesenzOderZivildienst false false true false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1990, 1, 1⟩ .praesenzOderZivildienst true false true false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1990, 1, 1⟩ .praesenzOderZivildienst false true true false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1990, 1, 1⟩ .praesenzOderZivildienst false false false false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1944, 1, 1⟩ (.kriegsdienst true false) false false true false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1944, 1, 1⟩ (.kriegsdienst true false) false false true false true = ja ∧
    ersatzzeit116 .nichtZ4 ⟨1946, 1, 1⟩ (.anstaltNachKrieg true false ja 70) false false true false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1942, 1, 1⟩ (.wehrOderArbeitsdienst true false) false false true false false = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1942, 1, 1⟩ (.wehrOderArbeitsdienst true false) false false true true false = ja ∧
    ersatzzeit116 .nichtZ4 ⟨1957, 1, 1⟩ (.selbstaendig true true ja ja false false) false false true false false = ja ∧
    ersatzzeit116 .nichtZ4 ⟨1959, 1, 1⟩ (.selbstaendig true true ja ja true false) false false true true true = nein ∧
    ersatzzeit116 .nichtZ4 ⟨1959, 1, 1⟩ (.selbstaendig true true ja ja true true) false false true false false = ja ∧
    ersatzzeit116 .nichtZ4 ⟨1957, 1, 1⟩ (.selbstaendig false true ja ja false false) false false true false false = nein ∧
    z1Gesperrt true false = true ∧ z1Gesperrt true true = false ∧ z1Gesperrt false false = false ∧
    z2Angeschlossen true false ja = ja ∧ z2Angeschlossen false true ja = ja ∧ z2Angeschlossen false false ja = nein := by
  decide

/-- § 273 Abs 9 je Grund: Z 1, 7 und 8 fallen weg, die übrigen Zeiten bleiben. -/
theorem ersatzzeit_neue_selbstaendige :
    ersatzzeit116 .nurZ4 ⟨1990, 1, 1⟩ .praesenzOderZivildienst false false true false false = ja ∧
    ersatzzeit116 .nurZ4 ⟨1990, 1, 1⟩ .uebergangsgeld false false true false false = ja ∧
    ersatzzeit116 .nurZ4 ⟨1990, 1, 1⟩ (.selbstaendig true true ja ja false false) false false true false false = nein ∧
    ersatzzeit116 .nurZ4 ⟨1972, 1, 1⟩ .ausbildungKriegsbeschaedigt false false true false false = nein ∧
    ersatzzeit116 .nurZ4 ⟨1946, 1, 1⟩ (.anstaltOpferfuersorge ja ja 70) false false true false false = nein ∧
    ersatzzeit116 .z4UndAnderer ⟨1990, 1, 1⟩ (.selbstaendig true true ja ja false false) false false true false false = offen ∧
    ersatzzeit116 .z4UndAnderer ⟨1972, 1, 1⟩ .ausbildungKriegsbeschaedigt false false true false false = offen ∧
    ersatzzeit116 .z4UndAnderer ⟨1946, 1, 1⟩ (.anstaltOpferfuersorge ja ja 70) false false true false false = offen ∧
    ersatzzeit116 .z4UndAnderer ⟨1946, 1, 1⟩ (.anstaltOpferfuersorge ja ja 69) false false true false false = nein ∧
    ersatzzeit116 .z4UndAnderer ⟨1990, 1, 1⟩ .praesenzOderZivildienst false false true false false = ja ∧
    ersatzzeit116 .genanntAbs3 ⟨1990, 1, 1⟩ (.selbstaendig true true ja ja false false) false false true false false = ja ∧
    altoesterreichGleichgestellt .nurZ4 true (some .entlassenNach1953) false = nein ∧
    altoesterreichGleichgestellt .z4UndAnderer true (some .entlassenNach1953) false = offen ∧
    altoesterreichGleichgestellt .genanntAbs3 true (some .entlassenNach1953) false = ja := by decide

theorem altoesterreich_beispiele :
    altoesterreichGleichgestellt .nichtZ4 true (some (.aufenthalt1953 true)) false = ja ∧
    altoesterreichGleichgestellt .nichtZ4 true (some (.aufenthalt1953 false)) false = nein ∧
    altoesterreichGleichgestellt .nichtZ4 true (some .volksdeutscheOhneVerschulden) false = ja ∧
    altoesterreichGleichgestellt .nichtZ4 true (some .oesterreicherOhneVerschulden) false = ja ∧
    altoesterreichGleichgestellt .nichtZ4 true (some .entlassenNach1953) false = ja ∧
    altoesterreichGleichgestellt .nichtZ4 true none false = nein ∧
    altoesterreichGleichgestellt .nichtZ4 false (some .entlassenNach1953) false = nein ∧
    altoesterreichGleichgestellt .nichtZ4 true (some .entlassenNach1953) true = offen := by decide

theorem schulzeit_beispiele :
    schulzeitMonate 1980 1995 .hoehereSchuleOderAkademie 3 false = 36 ∧ schulzeitMonate 1980 1995 .hoehereSchuleOderAkademie 3 true = 0 ∧
    schulzeitMonate 1980 1994 .hoehereSchuleOderAkademie 3 false = 0 ∧
    schulzeitMonate 1980 1999 .hochschule 13 false = 72 ∧ schulzeitMonate 1985 2004 .hochschule 1 false = 6 ∧ schulzeitMonate 1990 2005 .hochschule 4 false = 0 ∧ schulzeitWirksam .alterOderMinderung .anspruch false = false ∧
    schulzeitWirksam .alterOderMinderung .bemessung false = false ∧ schulzeitWirksam .tod .anspruch false = true ∧
    schulzeitWirksam .tod .bemessung false = false ∧ schulzeitWirksam .alterOderMinderung .bemessung true = true ∧
    schulmonatArt true = .freiwilligeBeitragszeit ∧ schulmonatArt false = .ersatzzeit ∧
    wirksamAb ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ = true ∧ wirksamAb ⟨2027, 1, 6⟩ ⟨2027, 1, 5⟩ = false := by decide

/-- 2026: 22,8 % von 30 mal 231 Euro sind 1 580,04 Euro; 2027 mit der neuen Höchstbeitragsgrundlage. -/
theorem nachkauf_beitrag_werte :
    nachkaufBeitrag 2026 false none = some 158004 ∧ nachkaufBeitrag 2026 true none = none ∧
    nachkaufBeitrag 2026 true (some 1500) = some 237006 ∧ nachkaufBeitrag 2027 false none = some 168948 ∧
    nachkaufBeitrag 2025 false none = none ∧ nachkaufBeitrag 2028 false none = none := by decide +kernel

theorem nachkauf_verfahren :
    nachkaufAntrag ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 1 false = ja ∧ nachkaufAntrag ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ 1 false = nein ∧
    nachkaufAntrag ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ 1 true = offen ∧ nachkaufAntrag ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 0 false = nein ∧
    nachkaufRaten 36 12 = offen ∧ nachkaufRaten 37 12 = nein ∧
    nachkaufNeuFestsetzung false nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 7, 1⟩ = nein ∧
    nachkaufNeuFestsetzung false nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = ja ∧
    nachkaufNeuFestsetzung true ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = ja := by decide +kernel

/-- Die Grenzen 1956 und 2005 und die Beitragszeit davor oder danach. -/
theorem kindererziehung_grenzen :
    kindererziehungszeit ⟨1956, 1, 1⟩ ja ja ja .eigenesKind = ja ∧
    kindererziehungszeit ⟨1955, 12, 31⟩ ja ja ja .eigenesKind = nein ∧
    kindererziehungszeit ⟨2004, 12, 31⟩ ja ja ja .stiefkind = ja ∧
    kindererziehungszeit ⟨2005, 1, 1⟩ ja ja ja .eigenesKind = nein ∧
    kindererziehungszeit ⟨1990, 1, 1⟩ nein ja ja .eigenesKind = nein ∧
    kindererziehungszeit ⟨1990, 1, 1⟩ ja nein ja .eigenesKind = nein ∧
    kindererziehungszeit ⟨1990, 1, 1⟩ ja ja nein .eigenesKind = offen ∧
    kindererziehungszeit ⟨1990, 1, 1⟩ ja ja ja (.pflegekind ⟨1987, 12, 31⟩) = nein ∧
    kindererziehungszeit ⟨1990, 1, 1⟩ ja ja ja (.pflegekind ⟨1988, 1, 1⟩) = ja ∧
    monate116a false 70 none = some 48 ∧ monate116a true 70 none = some 60 ∧
    monate116a false 70 (some (24, none)) = some 24 := by decide

theorem kindererziehung_vor_1956 :
    kindererziehungVor1956 ⟨1955, 12, 31⟩ true true ja ja = ja ∧ kindererziehungVor1956 ⟨1956, 1, 1⟩ true true ja ja = nein ∧
    kindererziehungVor1956 ⟨1950, 1, 1⟩ false true ja ja = nein ∧ kindererziehungVor1956 ⟨1950, 1, 1⟩ true false ja ja = nein ∧
    kindererziehungVor1956 ⟨1950, 1, 1⟩ true true ja nein = offen ∧ kindererziehungVor1956 ⟨1950, 1, 1⟩ true true nein ja = nein ∧
    monate116b 70 none = some 48 ∧ monate116b 70 (some (12, none)) = some 12 ∧
    angerechnetVor1956 true nein = ja ∧ angerechnetVor1956 true ja = nein ∧ angerechnetVor1956 false nein = nein ∧
    erziehungsVermutung ⟨2003, 1, 1⟩ false ⟨false, false⟩ ⟨true, false⟩ = some ⟨.vater, false⟩ ∧
    erziehungsVermutung ⟨2003, 1, 1⟩ false ⟨false, false⟩ ⟨false, false⟩ = some ⟨.mutter, true⟩ := by decide

theorem gsvg_anhaltung_beispiele :
    anhaltungszeit true false false true true = .ersatzzeit ∧ anhaltungszeit false true false true false = .beitragszeitPflicht ∧
    anhaltungszeit false false false true false = .keine ∧ anhaltungszeit true false true true false = .keine ∧
    anhaltungszeit true false false false false = .keine := by decide

theorem gsvg_feststellung_beispiele :
    feststellungStichtag none = none ∧ feststellungStichtag (some ⟨2027, 3, 2⟩) = some ⟨2027, 4, 1⟩ ∧
    schwerarbeitFeststellen ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ ja = ja ∧ schwerarbeitFeststellen ⟨2027, 2, 28⟩ ⟨2037, 3, 1⟩ ja = nein ∧
    feststellungBerichtigen true ja nein true = ja ∧ feststellungBerichtigen true nein nein true = nein ∧
    feststellungBerichtigen true ja ja false = nein := by decide +kernel

/-- Stichtag 1. April 2027: Der Jänner (Vierteljahr davor) wirkt noch, der Dezember 2026 nicht. -/
theorem stichtag_quartale :
    beitragUnwirksam ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 1, 15⟩ none = nein ∧
    beitragUnwirksam ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ ⟨2026, 12, 15⟩ none = ja ∧
    beitragUnwirksam ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 15⟩ none = nein ∧
    beitragUnwirksam ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 7, 15⟩ none = ja ∧
    beitragUnwirksam ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ ⟨2020, 1, 15⟩ none = nein ∧
    beitragUnwirksam ⟨2027, 4, 2⟩ ⟨2027, 4, 1⟩ ⟨2020, 1, 15⟩ none = ja ∧
    beitragUnwirksam ⟨2027, 2, 2⟩ ⟨2027, 1, 1⟩ ⟨2026, 10, 1⟩ none = nein ∧
    beitragUnwirksam ⟨2027, 2, 2⟩ ⟨2027, 1, 1⟩ ⟨2026, 9, 30⟩ none = ja := by decide +kernel

theorem stichtag_ausnahmen :
    ausnahmeGreift ⟨2027, 4, 5⟩ (.vorherEingeleitet true) = ja ∧ ausnahmeGreift ⟨2027, 4, 5⟩ (.vorherEingeleitet false) = nein ∧
    ausnahmeGreift ⟨2027, 6, 2⟩ (.nachentrichtung40a ⟨2027, 3, 2⟩) = ja ∧
    ausnahmeGreift ⟨2027, 6, 3⟩ (.nachentrichtung40a ⟨2027, 3, 2⟩) = nein ∧
    ausnahmeGreift ⟨2027, 6, 2⟩ (.paragraph25Abs6a ⟨2027, 3, 2⟩) = ja ∧
    ausnahmeGreift ⟨2027, 6, 3⟩ (.paragraph25Abs6a ⟨2027, 3, 2⟩) = nein ∧
    ausnahmeGreift ⟨2027, 4, 5⟩ .verlassenschaft = ja ∧ ausnahmeGreift ⟨2027, 4, 5⟩ .ueberweisung = ja ∧
    ausnahmeGreift ⟨2027, 4, 5⟩ .bundesmittel33 = ja ∧ ausnahmeGreift ⟨2027, 4, 5⟩ (.meldepflicht35a true) = ja ∧
    ausnahmeGreift ⟨2027, 4, 5⟩ (.meldepflicht35a false) = nein ∧ ausnahmeGreift ⟨2027, 4, 5⟩ .paragraph35 = ja ∧
    ausnahmeGreift ⟨2027, 4, 5⟩ .leistungserhoehung143 = ja ∧ ausnahmeGreift ⟨2027, 4, 5⟩ .paragraph27e = ja ∧
    beitragUnwirksam ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ ⟨2026, 12, 15⟩ (some (.vorherEingeleitet true)) = nein ∧
    beitragUnwirksam ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ ⟨2026, 12, 15⟩ (some (.vorherEingeleitet false)) = ja := by
  decide +kernel

/-- § 364: Ohne Kinderbetreuungsgeld-Klausel in der alten Fassung ist bei Geburten vor März 2017 nichts vermutet. -/
theorem vermutung_364 :
    erziehungsVermutung ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨true, false⟩ = none ∧
    erziehungsVermutung ⟨2017, 2, 28⟩ true ⟨true, false⟩ ⟨true, false⟩ = none ∧
    erziehungsVermutung ⟨2017, 3, 1⟩ true ⟨true, false⟩ ⟨true, false⟩ = some ⟨.mutter, true⟩ ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ false ⟨true, false⟩ ⟨true, false⟩ = some ⟨.mutter, true⟩ ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ true ⟨false, false⟩ ⟨true, false⟩ = some ⟨.vater, false⟩ ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨false, false⟩ = some ⟨.mutter, false⟩ ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨true, true⟩ = some ⟨.mutter, true⟩ ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ true ⟨true, true⟩ ⟨true, false⟩ = none := by decide +kernel

end AustrianLawLean.GSVG.PvZeiten

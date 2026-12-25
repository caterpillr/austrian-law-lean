import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Kostenbeitrag, Rückerstattung, Übergang, Ersatzansprüche Dritter und Strafen (§§ 8, 20, 23, 24, 26, 47 Bgld. SHG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Burgenländisches Sozialhilfegesetz 2024 (Gesetzesnummer `20001460`, LGBl.
Nr. 30/2024, zuletzt geändert durch LGBl. Nr. 40/2026). Außerdem §§ 330a, 707a ASVG (`NOR40196124`, `NOR40196132`). Dokumentnummern: § 8 (`LBG40026450`), § 20 (`LBG40026462`), § 23
(`LBG40026465`), § 24 (`LBG40026466`), § 26 (`LBG40026468`), § 47 (`LBG40026489`), § 48 (`LBG40026490`), § 51 (`LBG40029292`).

Zitate (wörtlich, Auszüge):
* **§ 8 Abs 1** (`LBG40026450`): „haben im Rahmen ihrer Unterhaltspflicht einen Kostenbeitrag von ihrem Einkommen über dem sich aus § 13
  Bgld. SUG ergebenden Höchstsatz“
* **§ 8 Abs 4** (`LBG40026450`): „Ausgenommen von dieser Kostenbeitragspflicht sind 1. Kinder gegenüber ihren Eltern im mobilen,
  teilstationären und stationären Bereich, 2. Großeltern, Enkel und weiter entfernte Verwandte, sofern sie eine gesetzliche
  Unterhaltspflicht trifft und 3. zum Unterhalt verpflichtete Angehörige, die einen wesentlichen Anteil der Pflegedienstleistungen
  gemäß § 17 selbst erbringen.“
* **§ 20 Abs 1** (`LBG40026462`): „jede ihnen bekannte Änderung der Voraussetzungen für den Leistungsanspruch, insbesondere Änderungen
  der Einkommens-, der Wohn- oder der Familienverhältnisse, binnen vier Wochen der zuständigen Behörde anzuzeigen.“
* **§ 20 Abs 2** (`LBG40026462`): „Die durch Verletzung der Anzeigepflicht nach Abs. 1 zu Unrecht empfangenen Leistungen sind von dem
  Hilfeempfangenden rückzuerstatten.“
* **§ 20 Abs 4 Z 1** (`LBG40026462`): „Hilfe ohne Verschulden der Hilfeempfangenden (der zu ihrer gesetzlichen Vertretung oder
  Erwachsenenvertretung berufenen Person) zu Unrecht geleistet und die Leistung gutgläubig empfangen wurde,“
* **§ 48 Abs 7** (`LBG40026490`): „gelten die Bestimmungen des Bgld. SHG 2000“
* **§ 23 Abs 4** (`LBG40026465`): „ein wesentlicher Anteil der Pflege durch zum Unterhalt verpflichtete Angehörige erbracht, so sind
  diese nicht zum Kostenersatz gemäß Abs. 1 heranzuziehen.“
* **§ 24 Abs 4** (`LBG40026466`): „die in der Zeit zwischen dem Einsatz der Sozialhilfe, höchstens aber sechs Monate vor Erstattung der
  Anzeige und der Beendigung der Sozialhilfe eingetreten sind. Als Beendigung gilt nicht eine Unterbrechung der Hilfe für weniger
  als 90 Tage.“
* **§ 26 Abs 2** (`LBG40026468`): „Ersatzfähig sind nur die Kosten, die innerhalb von drei Monaten vor dem Antrag auf Leistungen der
  Sozialhilfe entstanden sind; nach dem Antragszeitpunkt aufgewendete Kosten sind nur insoweit ersatzfähig, als sie aufgewendet
  wurden, bevor der Sozialhilfeträger über die Gewährung von Hilfe entschieden hat.“
* **§ 47 Abs 2** (`LBG40026489`): „sind mit einer Geldstrafe bis zu 3 500 Euro, im Falle der Uneinbringlichkeit mit einer
  Ersatzfreiheitsstrafe von zehn Tagen, zu bestrafen“
* **§ 47 Abs 3** (`LBG40026489`): „sind mit einer Geldstrafe bis zu 2 000 Euro, im Falle der Uneinbringlichkeit mit einer
  Ersatzfreiheitsstrafe von einer Woche, zu bestrafen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Oktober 2024 (§ 51 Abs 1). Für Kostenersatz, Rückerstattung und Einstellung zu Leistungen, die davor gewährt
wurden, gilt nach § 48 Abs 7 weiter das Bgld. SHG 2000; das ist nicht modelliert. `rueckerstattung`, `uebergangAb`,
`kostentagErsatzfaehig`, `anzeigeRechtzeitig` und `strafrahmen` antworten für ihr Datum davor mit `none`; `beitragAusgenommen`,
`beitragsBasisCent`, `pflegebefreiung`, `vorschreibungVerboten`, `dieselbeHilfe`, `uebergegangenCent`, `ersatzDritterCent` und
`uebertretung` kennen
kein Datum und sagen nur etwas zum geltenden Gesetz.

## Rechtsprechung

Abgefragt (25. 12. 2026, RIS): `judikatur "SHG Bgld 2000 §42" --gericht Vwgh` (3 Treffer), `judikatur "SHG Bgld 2000 §45"
--gericht Vwgh` (39 Treffer; zum Vorgängergesetz), `judikatur --suchworte "Sozialhilfe so dringend nicht rechtzeitig benachrichtigt"
--gericht Vwgh` (1 Treffer). Zum geltenden Gesetz ist mit diesen Abfragen keine Entscheidung gefunden.

* VwGH 24. 6. 2015, 2012/10/0111 (ECLI:AT:VWGH:2015:2012100111.X02), zu § 26 Tir. MSG 2010, einer gleichartigen Regel: »§ 26 Tir
  MSG 2010 setzt voraus, dass die zu leistende Hilfe so dringend gewährt werden muss, dass das für die Gewährung der betreffenden
  Leistung zuständige Organ nicht vorher benachrichtigt werden könnte.« Die Dringlichkeit ist hier eine Wertung (**Analogie**).

* **Pflegeregress** (Bund, §§ 330a, 707a ASVG; `NOR40196124`, `NOR40196132`):
  * VwGH 30. 4. 2019, Ro 2018/10/0035 (ECLI:AT:VWGH:2019:RO2018100035.J00): »Liegt eine Unterbringung in einer stationären
    Pflegeeinrichtung vor, so greift das Verbot des Pflegeregresses des § 330a ASVG, der auch einen Vermögenszugriff auf die
    Geschenknehmer zur Abdeckung der Pflegekosten für unzulässig erklärt«.
  * VwGH 30. 1. 2019, Ra 2018/10/0100 (ECLI:AT:VWGH:2019:RA2018100100.L01): »Demnach umfasst das in § 330a legcit enthaltene Verbot
    des Pflegeregresses nach § 707a Abs. 2 legcit auch Kosten, die vor dem 1. Jänner 2018 angefallen sind«.
  * OGH RS0132059: »Das Verbot des Pflegeregresses nach § 330a ASVG erfasst auch vor dem 1. 1. 2018 verwirklichte Sachverhalte.«
  * OGH RS0132711, zu § 6 Abs 2 K-MSG: »Ein nachträglich hervorgekommenes Einkommensteuerguthaben ist nicht als Vermögen iSd § 330a
    ASVG, sondern als Einkommen (hier iSd § 6 Abs 2 K-MSG) zu qualifizieren.«

## Befunde

* **Verbot für jede Ursache:** § 20 Abs 2 ordnet die Rückerstattung nur für die Verletzung der Anzeigepflicht an (zu anderen
  Ursachen sagt das Modell nichts); das Verbot des Abs 4 gilt für jede zu Unrecht empfangene Leistung. Greift es, ist die Antwort nein; sonst ist ein
  anderer Grund in § 20 nicht geregelt (`none`).
* **Sechs Monate rückwärts (`uebergang_hoechstens_sechs_monate`):** Der Übergang erfasst keine Aufwendungen vor dem Tag sechs Monate
  vor der Anzeige.
* **Ersatzfreiheitsstrafe ohne Spielraum:** § 47 Abs 2 sagt ‚von zehn Tagen‘, nicht ‚bis zu‘; das Modell führt die Zahl wie
  geschrieben, ohne zu prüfen, ob § 16 VStG sie zulässt.

## Lesarten

* § 24 Abs 4: ‚weniger als 90 Tage‘ zählt die Tage ohne Hilfe zwischen dem letzten Tag der alten und dem ersten der neuen.
* § 24 Abs 4: Der Tag sechs Monate vor der Anzeige zählt mit (‚höchstens‘).
* § 26 Abs 2: Der Tag genau drei Monate vor dem Antrag und der Tag der Entscheidung sind `offen`. ‚Antrag‘ ist der Antrag auf
  Leistungen der Sozialhilfe (nicht der Kostenantrag der Person, die geholfen hat; für diesen nennt § 26 keine Frist). Gibt es keinen
  solchen Antrag, sagt der Text nichts: `offen`.
* § 330a ASVG (Verfassungsbestimmung) verbietet seit 1. Jänner 2018 (§ 707a Abs 2 ASVG), zur Abdeckung der Pflegekosten auf das Vermögen
  von in stationären Pflegeeinrichtungen aufgenommenen Personen, deren Angehörigen, Erben und Geschenknehmern zu greifen. Deshalb geht
  bei Pflegekosten ein Anspruch, der ein solcher Vermögenszugriff wäre, nicht über (`uebergegangenCent`, **Lesart**: der Übergang ist
  Mittel des Zugriffs); Einkommen bleibt heranziehbar.
* § 20 Abs 1: Die vier Wochen laufen ab der Kenntnis der Änderung; der Rahmen eines freien letzten Tages ist offen.

## Nicht modelliert

* § 8 Abs 5 (Absehen bei besonderer sozialer Härte, Wertung), der Umfang der Unterhaltspflicht (‚im Rahmen‘), § 8 Abs 2 (Bemessung), Abs 3 (Verordnung über das Ausmaß), Abs 6 (§ 7 Abs 7 sinngemäß); § 20 Abs 3 und 5 (Teilbeträge,
  Belehrung); § 24 Abs 1 (‚kann … bewirken‘, Ermessen) und Abs 2 Satz 2 (Klage ohne Zutun); § 26 Abs 4 (Mitteilung); Verfahren, Verjährung im Strafrecht (§ 31 VStG).
-/

-- Modultabelle: §§ 8, 20, 23, 24, 26, 47 Bgld. SHG 2024 (Kostenbeitrag, Rückerstattung, Übergang, Ersatzansprüche Dritter, Strafen) | `uebergang_hoechstens_sechs_monate`

namespace AustrianLawLean.BgldSHG.Ansprueche

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen

/-- § 51 Abs 1: Das Gesetz gilt seit 1. Oktober 2024.
    @nicht-modelliert 20001460/p8/abs6: Verweis auf § 7 Abs 7 sinngemäß, Bemessung im Einzelfall
    @nicht-modelliert 20001460/p20/abs3: Bewilligung von Teilbeträgen, Entscheidung im Einzelfall
    @nicht-modelliert 20001460/p20/abs5: Belehrungspflicht der Behörde
    @nicht-modelliert 20001460/p23/abs1: Kostenersatz bei nachträglich hervorgekommenem Einkommen: Gegenstand von `BgldSHG.Ersatz`
    @nicht-modelliert 20001460/p23/abs2: Härteklausel, Wertung im Einzelfall
    @nicht-modelliert 20001460/p23/abs3: Ausnahme weiter entfernter Verwandter: Gegenstand von `BgldSHG.Ersatz`
    @nicht-modelliert 20001460/p23/abs5: Verweis auf die Verjährung des § 22 Abs 5: Gegenstand von `BgldSHG.Ersatz`
    @nicht-modelliert 20001460/p26/abs4: Mitteilung der Höhe an den Dritten
    @nicht-modelliert 20001460/p48/abs1: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p48/abs2: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p48/abs3: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p48/abs4: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p48/abs5: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p48/abs6: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p48/abs8: Übergangsrecht für Bescheide, Beirat, Verfahren über Leistungen, Neubemessung und Vereinbarungen; nicht Gegenstand dieses Moduls (Abs 7 ist modelliert)
    @nicht-modelliert 20001460/p51/abs2: Verordnungserlassung bzw. Außerkrafttreten und spätere Änderungen anderer Bestimmungen
    @nicht-modelliert 20001460/p51/abs3: Verordnungserlassung bzw. Außerkrafttreten und spätere Änderungen anderer Bestimmungen
    @nicht-modelliert 20001460/p51/abs4: Verordnungserlassung bzw. Außerkrafttreten und spätere Änderungen anderer Bestimmungen
    @nicht-modelliert 20001460/p51/abs5: Verordnungserlassung bzw. Außerkrafttreten und spätere Änderungen anderer Bestimmungen
    @key 20001460/p51/abs1 -/
def geltungsbeginn : Datum := ⟨2024, 10, 1⟩

/-- Liegt `t` im Geltungszeitraum? -/
def gilt (t : Datum) : Bool := Datum.le geltungsbeginn t

/-! ## § 8 und § 23 Abs 4: Wer nicht beiträgt -/

/-- Verwandtschaft der beitragspflichtigen Person zur hilfesuchenden. -/
inductive Verwandtschaft where
  /-- Kind gegenüber den Eltern. -/
  | kindGegenueberEltern
  /-- Großeltern, Enkel und weiter entfernte Verwandte. -/
  | weiterEntfernt
  | sonstige
  deriving DecidableEq, Repr

/-- § 8 Abs 4: Ist die Person vom Kostenbeitrag ausgenommen? Z 1 (Kinder gegenüber Eltern) gilt im mobilen, teilstationären oder
    stationären Bereich, Z 2 für Großeltern, Enkel und weiter Entfernte, Z 3 für Angehörige mit wesentlichem Anteil der Pflege (Wertung).
    @key 20001460/p8/abs4 -/
def beitragAusgenommen (v : Verwandtschaft) (imBereich : Bool) (wesentlicherPflegeanteil : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (v == .weiterEntfernt || (v == .kindGegenueberEltern && imBereich))) wesentlicherPflegeanteil

/-- § 8 Abs 1: Das Einkommen über dem Höchstsatz nach § 13 Bgld. SUG (Eingabe), von dem der Kostenbeitrag zu leisten ist: nur für
    gesetzlich oder vertraglich Unterhaltspflichtige, in den Fällen des § 7 Abs 1 und ohne Anrechnung des Einkommens nach § 7 Abs 3;
    sonst null. Die Ausnahmen des § 8 Abs 4 (`beitragAusgenommen`) und das Absehen nach Abs 5 prüft die Funktion nicht: Eine positive
    Basis heißt noch nicht, dass beizutragen ist.
    @key 20001460/p8/abs1
    @nicht-modelliert 20001460/p8/abs2: Bemessung im Einzelfall
    @nicht-modelliert 20001460/p8/abs3: Ausmaß durch Verordnung und Richtlinien
    @nicht-modelliert 20001460/p8/abs5: Absehen bei besonderer sozialer Härte, Wertung im Einzelfall -/
def beitragsBasisCent (unterhaltspflichtig fallDes7Abs1 angerechnetNach7Abs3 : Bool) (einkommenCent hoechstsatzCent : Nat) : Nat :=
  if unterhaltspflichtig && fallDes7Abs1 && !angerechnetNach7Abs3 then einkommenCent - hoechstsatzCent else 0

/-- § 23 Abs 4: Wird die Pflege durch mobile Dienste erbracht und trägt die Unterhaltspflichtige einen wesentlichen Anteil, ist sie nicht
    zum Kostenersatz nach § 23 Abs 1 heranzuziehen.
    @key 20001460/p23/abs4 -/
def pflegebefreiung (mobileDienste : Bool) (wesentlicherPflegeanteil : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool mobileDienste) wesentlicherPflegeanteil

/-! ## § 20: Anzeige und Rückerstattung -/

/-- § 20 Abs 1: Ende der vier Wochen ab der Kenntnis. -/
def anzeigeEnde (kenntnis : Datum) : Ende := endeAvgOderArt5 (kenntnis.plusTage 28)

/-- § 20 Abs 1: Rechtzeitig binnen vier Wochen; `none` vor dem 1. Oktober 2024.
    @key 20001460/p20/abs1 -/
def anzeigeRechtzeitig (kenntnis anzeige : Datum) : Option Wertung :=
  if gilt kenntnis then some ((anzeigeEnde kenntnis).rechtzeitig anzeige.toTag) else none

/-- § 20 Abs 4: Vorschreibung verboten, wenn (Z 1) ohne Verschulden geleistet **und** gutgläubig empfangen, (Z 2) Erfolg gefährdet oder
    besondere Härte, oder (Z 3) Verfahren außer Verhältnis zum Schaden.
    @key 20001460/p20/abs4 -/
def vorschreibungVerboten (ohneVerschulden gutglaeubig gefaehrdetOderHaerte aufwandAusserVerhaeltnis : Wertung) : Wertung :=
  Wertung.oder (Wertung.und ohneVerschulden gutglaeubig) (Wertung.oder gefaehrdetOderHaerte aufwandAusserVerhaeltnis)

/-- § 20 Abs 2 und 4: Ist die Rückerstattung anzuordnen? Das Verbot des Abs 4 gilt für jede Ursache. Sonst `none`, wenn die Leistung aus
    einem anderen Grund als der Verletzung der Anzeigepflicht zu Unrecht empfangen wurde (dafür sagt Abs 2 nichts). `none` auch für
    Leistungen vor dem 1. Oktober 2024 (§ 48 Abs 7: Bgld. SHG 2000).
    @key 20001460/p20/abs2
    @key 20001460/p48/abs7 -/
def rueckerstattung (leistungstag : Datum) (durchAnzeigeverletzung : Bool) (verboten : Wertung) : Option Wertung :=
  if !gilt leistungstag then none
  else if verboten = .ja then some .nein
  else if durchAnzeigeverletzung then some (Wertung.nicht verboten) else none

/-! ## § 24: Übergang von Rechtsansprüchen -/

/-- § 24 Abs 4: Der erste Tag, für dessen Aufwendungen der Anspruch übergeht: der Einsatz der Sozialhilfe, höchstens aber sechs Monate
    vor der Erstattung der Anzeige. `none`, wenn der Einsatz vor dem 1. Oktober 2024 liegt.
    @key 20001460/p24/abs4 -/
def uebergangAb (einsatz anzeige : Datum) : Option Datum :=
  if !gilt einsatz then none
  else some (if Datum.lt einsatz (DatumZurueck.monateZurueck anzeige 6) then DatumZurueck.monateZurueck anzeige 6 else einsatz)

/-- § 24 Abs 4 letzter Satz: Ist es noch dieselbe Hilfe? Ja, wenn die Unterbrechung (Tage ohne Hilfe) weniger als 90 Tage beträgt.
    @key 20001460/p24/abs4 -/
def dieselbeHilfe (letzterTagAlt ersterTagNeu : Datum) : Bool :=
  decide (ersterTagNeu.toTag - letzterTagAlt.toTag - 1 < 90)

/-- § 24 Abs 3 und 4: Übergegangen höchstens der Anspruch, die Aufwendungen und das, was bei rechtzeitiger Leistung des Dritten erspart
    oder ersetzt worden wäre; Voraussetzung ist die schriftliche Anzeige. Angenommen ist ein Anspruch, der nach Abs 2 übergeht; § 24
    Abs 1 nennt für die Anzeige nach Ermessen nur ‚Rechtsansprüche zur Deckung des Lebensbedarfs‘, was die Funktion nicht prüft.
    Nach § 330a ASVG geht nichts über, wenn es um Pflegekosten bei stationärer Aufnahme geht und der Anspruch ein Zugriff auf Vermögen
    wäre (`pflegekostenStationaer`, `vermoegenszugriff`; etwa Rückforderung einer Schenkung); Einkommen bleibt heranziehbar.
    @key 20001460/p24/abs2
    @key 20001460/p24/abs3
    @nicht-modelliert 20001460/p24/abs1: Ermessen ‚kann … bewirken‘ -/
def uebergegangenCent (angezeigt pflegekostenStationaer vermoegenszugriff : Bool) (anspruchCent aufwendungenCent erspartCent : Nat) : Nat :=
  if angezeigt && !(pflegekostenStationaer && vermoegenszugriff) then min anspruchCent (min aufwendungenCent erspartCent) else 0

/-! ## § 26: Ersatzansprüche Dritter -/

/-- § 26 Abs 2: Sind die Kosten vom Tag `kosten` ersatzfähig? `antragSozialhilfe` ist der Tag des Antrags auf Leistungen der
    Sozialhilfe (nicht der Kostenantrag der Person, die geholfen hat; für ihn nennt § 26 keine Frist), `entschieden` der Tag der
    Entscheidung darüber (`none`: noch nicht entschieden). Bis zu drei Monate davor: ja (der Randtag ist offen); am Antragstag ja;
    danach nur vor der Entscheidung (am Entscheidungstag offen). Ohne Sozialhilfeantrag (`antragSozialhilfe` = `none`) sagt der Text
    nichts: `offen`. `none`, wenn die Kosten vor dem 1. Oktober 2024 entstanden sind.
    @key 20001460/p26/abs2 -/
def kostentagErsatzfaehig (antragSozialhilfe entschieden : Option Datum) (kosten : Datum) : Option Wertung :=
  if !gilt kosten then none else some <|
  match antragSozialhilfe with
  | none => .offen
  | some antrag =>
    if Datum.lt kosten (DatumZurueck.monateZurueck antrag 3) then .nein
    else if kosten == DatumZurueck.monateZurueck antrag 3 then .offen
    else if Datum.le kosten antrag then .ja
    else match entschieden with
      | none => .ja
      | some e => if Datum.lt kosten e then .ja else if kosten == e then .offen else .nein

/-- § 26 Abs 1 und 3: Der Anspruch setzt die Dringlichkeit (die Hilfe nach § 10 konnte nicht vorher gemeldet werden) und einen
    ersatzfähigen Kostentag voraus; die Höhe ist höchstens das, was der Träger selbst aufgewendet hätte.
    @key 20001460/p26/abs1
    @key 20001460/p26/abs3 -/
def ersatzDritterCent (kosten sozialhilfe : Nat) (dringlich tagErsatzfaehig : Wertung) : Option Nat :=
  match Wertung.und dringlich tagErsatzfaehig with
  | .ja => some (min kosten sozialhilfe)
  | .nein => some 0
  | .offen => none

/-! ## § 47: Strafen -/

/-- Die Tatbestände des § 47 Abs 1. -/
inductive Tatbestand where
  /-- Z 1: angeordnete Rückerstattung nicht rechtzeitig durchgeführt. -/
  | rueckerstattung
  /-- Z 2: Leistungen durch falsche Angaben oder Verschweigen erhalten. -/
  | erschlichen
  /-- Z 3: Auskunftspflicht nach § 44 Abs 5 nicht erfüllt. -/
  | auskunft
  /-- Z 4: Anzeigepflicht nach § 20 Abs 1 nicht rechtzeitig erfüllt. -/
  | anzeige
  /-- Z 5: Verbot nach § 46 verletzt. -/
  | verbot46
  deriving DecidableEq, Repr

/-- Höchststrafe in Cent und Ersatzfreiheitsstrafe in Tagen. -/
structure Strafrahmen where
  maxCent : Nat
  ersatzTage : Nat
  deriving DecidableEq, Repr

/-- § 47 Abs 2 und 3 nach dem Tag der Tat; `none` vor dem 1. Oktober 2024.
    @key 20001460/p47/abs2
    @key 20001460/p47/abs3 -/
def strafrahmen (tat : Datum) (t : Tatbestand) : Option Strafrahmen :=
  if !gilt tat then none
  else match t with
    | .auskunft => some ⟨200000, 7⟩
    | _ => some ⟨350000, 10⟩

/-- § 47 Abs 2 und 4: Verwaltungsübertretung, wenn nicht gerichtlich strafbar; der Versuch nur bei Z 2. Bei Z 3 steht die
    Gerichtsklausel in Abs 3.
    @key 20001460/p47/abs1
    @key 20001460/p47/abs4 -/
def uebertretung (t : Tatbestand) (versuch : Bool) (gerichtlichStrafbar : Wertung) : Wertung :=
  if versuch && t != .erschlichen then .nein else Wertung.nicht gerichtlichStrafbar

/-! ## Beispiele -/

example : beitragAusgenommen .kindGegenueberEltern true .nein = .ja ∧ beitragAusgenommen .kindGegenueberEltern false .nein = .nein ∧
    beitragAusgenommen .weiterEntfernt false .nein = .ja ∧ beitragAusgenommen .sonstige true .nein = .nein ∧
    beitragAusgenommen .sonstige true .ja = .ja ∧ beitragAusgenommen .sonstige true .offen = .offen := by decide

example : beitragsBasisCent true true false 200000 150000 = 50000 ∧ beitragsBasisCent true true false 100000 150000 = 0 ∧
    beitragsBasisCent false true false 200000 150000 = 0 ∧ beitragsBasisCent true false false 200000 150000 = 0 ∧
    beitragsBasisCent true true true 200000 150000 = 0 := by decide

example : pflegebefreiung true .ja = .ja ∧ pflegebefreiung false .ja = .nein ∧ pflegebefreiung true .nein = .nein := by decide

-- Kenntnis am 2. März 2026: vier Wochen bis 30. März.
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2024, 9, 30⟩ ⟨2024, 10, 1⟩ = none := by decide +kernel

example : vorschreibungVerboten .ja .ja .nein .nein = .ja ∧ vorschreibungVerboten .ja .nein .nein .nein = .nein ∧
    vorschreibungVerboten .nein .ja .nein .nein = .nein ∧ vorschreibungVerboten .nein .nein .ja .nein = .ja ∧
    vorschreibungVerboten .nein .nein .nein .ja = .ja ∧ vorschreibungVerboten .offen .ja .nein .nein = .offen := by decide

example : rueckerstattung ⟨2025, 1, 1⟩ true .nein = some .ja ∧ rueckerstattung ⟨2025, 1, 1⟩ true .ja = some .nein ∧
    rueckerstattung ⟨2025, 1, 1⟩ true .offen = some .offen ∧ rueckerstattung ⟨2025, 1, 1⟩ false .ja = some .nein ∧
    rueckerstattung ⟨2025, 1, 1⟩ false .nein = none ∧ rueckerstattung ⟨2024, 9, 30⟩ true .nein = none := by decide

example : uebergangAb ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ = some ⟨2025, 9, 15⟩ ∧ uebergangAb ⟨2026, 1, 1⟩ ⟨2026, 3, 15⟩ = some ⟨2026, 1, 1⟩ ∧
    uebergangAb ⟨2024, 9, 30⟩ ⟨2026, 3, 15⟩ = none := by
  decide

-- 89 Tage ohne Hilfe: dieselbe Hilfe; 90: beendet.
example : dieselbeHilfe ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ = true ∧ dieselbeHilfe ⟨2026, 1, 1⟩ ⟨2026, 4, 2⟩ = false := by decide

example : uebergegangenCent true false false 900 700 500 = 500 ∧ uebergegangenCent true false false 400 700 500 = 400 ∧
    uebergegangenCent true false false 900 300 500 = 300 ∧ uebergegangenCent false false false 900 700 500 = 0 ∧
    uebergegangenCent true true true 900 700 500 = 0 ∧ uebergegangenCent true true false 900 700 500 = 500 ∧
    uebergegangenCent true false true 900 700 500 = 500 := by decide

example : kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) none ⟨2026, 3, 14⟩ = some .nein ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) none ⟨2026, 3, 15⟩ = some .offen ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) none ⟨2026, 3, 16⟩ = some .ja ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) none ⟨2026, 6, 15⟩ = some .ja ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) none ⟨2026, 7, 15⟩ = some .ja ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) (some ⟨2026, 7, 1⟩) ⟨2026, 6, 30⟩ = some .ja ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) (some ⟨2026, 7, 1⟩) ⟨2026, 7, 1⟩ = some .offen ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) (some ⟨2026, 7, 1⟩) ⟨2026, 7, 2⟩ = some .nein ∧
    kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) (some ⟨2026, 6, 15⟩) ⟨2026, 6, 15⟩ = some .ja ∧
    kostentagErsatzfaehig none none ⟨2026, 3, 1⟩ = some .offen ∧
    kostentagErsatzfaehig (some ⟨2024, 11, 1⟩) none ⟨2024, 9, 30⟩ = none := by decide

example : ersatzDritterCent 900 700 .ja .ja = some 700 ∧ ersatzDritterCent 500 700 .ja .ja = some 500 ∧
    ersatzDritterCent 900 700 .nein .offen = some 0 ∧ ersatzDritterCent 900 700 .offen .ja = none := by decide

example : strafrahmen ⟨2025, 1, 1⟩ .erschlichen = some ⟨350000, 10⟩ ∧ strafrahmen ⟨2025, 1, 1⟩ .rueckerstattung = some ⟨350000, 10⟩ ∧
    strafrahmen ⟨2025, 1, 1⟩ .anzeige = some ⟨350000, 10⟩ ∧ strafrahmen ⟨2025, 1, 1⟩ .verbot46 = some ⟨350000, 10⟩ ∧
    strafrahmen ⟨2025, 1, 1⟩ .auskunft = some ⟨200000, 7⟩ ∧ strafrahmen ⟨2024, 9, 30⟩ .anzeige = none := by decide

example : uebertretung .erschlichen true .nein = .ja ∧ uebertretung .anzeige true .nein = .nein ∧
    uebertretung .auskunft false .ja = .nein ∧ uebertretung .verbot46 false .offen = .offen := by decide

/-! ## Sätze -/

/-- **§ 20 Abs 2 (ausgewiesen, folgt aus der Definition):** Greift das Verbot nicht fest, sagt die Bestimmung zu einer anderen Ursache
    nichts. -/
theorem rueckerstattung_andere_ursache (t : Datum) (v : Wertung) (h : v ≠ .ja) : rueckerstattung t false v = none := by
  unfold rueckerstattung
  cases hg : gilt t <;> simp [h]

example : rueckerstattung ⟨2026, 1, 1⟩ false .nein = none := rueckerstattung_andere_ursache _ _ (by decide)

/-- **§ 24 Abs 4:** Der Übergang beginnt nie vor dem Tag sechs Monate vor der Anzeige. -/
theorem uebergang_hoechstens_sechs_monate (einsatz anzeige ab : Datum) (h : uebergangAb einsatz anzeige = some ab) :
    Datum.lt ab (DatumZurueck.monateZurueck anzeige 6) = false := by
  have irr : ∀ d : Datum, Datum.lt d d = false := by
    intro d
    simp [Datum.lt]
  unfold uebergangAb at h
  split at h
  · cases h
  · injection h with h
    subst h
    split
    · exact irr _
    · rename_i hn
      exact Bool.eq_false_iff.mpr hn

example : Datum.lt ⟨2025, 9, 15⟩ (DatumZurueck.monateZurueck ⟨2026, 3, 15⟩ 6) = false :=
  uebergang_hoechstens_sechs_monate ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2025, 9, 15⟩ (by decide)

end AustrianLawLean.BgldSHG.Ansprueche

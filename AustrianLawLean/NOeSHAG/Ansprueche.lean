import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeSHAG.Ersatz

/-!
# Niederösterreich: Anzeige, Rückerstattung, Übergang und Ersatzansprüche Dritter (§§ 29, 35 bis 38, 45, 50 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`,
LGBl. Nr. 70/2019, zuletzt geändert durch LGBl. Nr. 3/2026). Dokumentnummern: § 29 (`LNO40042710`), § 35 (`LNO40042716`),
§ 36 (`LNO40042717`), § 31 (`LNO40042712`), § 37 (`LNO40042718`), § 38 (`LNO40042719`), § 45 (`LNO40083713`, ab 6. Jänner 2026; davor
`LNO40042726`), § 50 (`LNO40042734`), § 51 (`LNO40063200`).

Zitate (wörtlich, Auszüge):
* **§ 29 Abs 1** (`LNO40042710`): „unverzüglich nach deren Eintritt oder Bekanntwerden, längstens aber binnen zwei Wochen der Behörde
  anzuzeigen.“
* **§ 29 Abs 2** (`LNO40042710`): „Personen, die Leistungen der Sozialhilfe insbesondere wegen Verletzung der Anzeigepflicht nach Abs. 1
  oder auf Grund falscher Angaben sowie durch Verschweigen oder Verheimlichen von Tatsachen zu Unrecht in Anspruch genommen
  haben, haben diese rückzuerstatten oder dafür angemessenen Ersatz zu leisten.“
* **§ 29 Abs 3** (`LNO40042710`): „Sie kann auch in der Form erfolgen, dass sie auf die laufende Geldleistung der Sozialhilfe im Ausmaß
  von zumindest 10 % und höchstens 50 % angerechnet wird.“
* **§ 35 Abs 4** (`LNO40042716`): „bleiben von Abs. 1 und § 32 Abs. 1 unberührt.“
* **§ 36 Abs 1** (`LNO40042717`): „gehen für den Zeitraum, in dem Hilfe geleistet wurde, bis zur Höhe der aufgewendeten Kosten auf den
  Träger der Sozialhilfe über, sobald dieser dem Dritten hievon schriftlich Anzeige erstattet hat.“
* **§ 37 Abs 1** (`LNO40042718`): „Der Kostenersatzanspruch besteht in voller Höhe der entstandenen Kosten, ohne Berücksichtigung eines
  Vermögensfreibetrages und unabhängig davon, ob Einkommen oder Vermögen vorhanden ist oder weiterhin eine Notlage besteht.“
* **§ 38 Abs 2 Z 1** (`LNO40042719`): „der Antrag auf Kostenersatz innerhalb von drei Monaten ab Beginn der Hilfeleistung bei der
  Behörde, die über den Kostenersatzanspruch zu entscheiden hat, gestellt wurde“
* **§ 38 Abs 4** (`LNO40042719`): „verlängert sich bei Krankenanstaltenträgern um zwei Wochen nach Einlangen einer ablehnenden
  Stellungnahme eines Trägers der Sozialversicherung, längstens jedoch bis zum Ablauf eines Jahres nach Aufnahme der
  hilfsbedürftigen Person in der Krankenanstalt.“
* **§ 45 Abs 3** (`LNO40083713`): „mit einer Geldstrafe von 200 Euro bis 5000 Euro, bei Uneinbringlichkeit mit einer
  Ersatzfreiheitsstrafe von bis zu 6 Wochen zu ahnden.“
* **§ 45 Abs 3, frühere Fassung** (`LNO40042726`): „mit einer Geldstrafe bis zu 2 500 Euro zu ahnden.“
* **§ 50 Abs 4** (`LNO40042734`): „Im Kostenersatz- und Rückerstattungsverfahren ist für Leistungen, welche für die Zeit vor dem
  Inkrafttreten dieses Gesetzes gewährt wurden, das NÖ Mindestsicherungsgesetz“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2020 (§ 51 Abs 1). Für Kostenersatz und Rückerstattung zu Leistungen für die Zeit davor gilt nach § 50
Abs 4 das NÖ Mindestsicherungsgesetz. Die Funktionen nehmen den Tag der Leistung, der Abwesenheit, der Kenntnis oder der Tat und
antworten davor mit `none`. Der Strafrahmen des § 45
Abs 3 hat seit 6. Jänner 2026 eine neue Fassung; `strafrahmen` wählt nach dem Tag der Tat (§ 1 Abs 2 VStG: Das spätere Recht ist
hier strenger, für frühere Taten bleibt es beim früheren; die Günstigkeit ist nicht weiter geprüft).

## Rechtsprechung

Abgefragt (25. 12. 2026, RIS): `judikatur "Sozialhilfe-AusführungsG NÖ" --gericht Vwgh` (0 Treffer, nur Rechtssätze),
`judikatur "SHG NÖ 2000 §38" --gericht Vwgh` (38 Treffer; Kostenersatz aus Einkommen nach dem Vorgängerrecht),
`judikatur "MSG NÖ 2010 §23" --gericht Vwgh` (1 Treffer), `judikatur --suchworte "Sozialhilfe so dringend nicht rechtzeitig
benachrichtigt" --gericht Vwgh` (1 Treffer).

* VwGH 4. 12. 2020, Ro 2020/10/0015 (ECLI:AT:VWGH:2020:RO2020100015.J02), zum Vorgängerrecht (§ 23 Abs 2 NÖ MSG 2010), das die
  Rückerstattung weitergewährter Leistungen an das Beschwerdeverfahren knüpft: »Eine Bezugnahme auf das Revisionsverfahren vor dem
  VwGH ist den in Rede stehenden Bestimmungen hingegen nicht zu entnehmen.« Die Übertragung auf § 29 Abs 2 Satz 2 ist eine
  **Analogie**; `weitergewaehrt` gibt für ein Revisionsverfahren `none` (hier nicht geregelt).
* VwGH 24. 6. 2015, 2012/10/0111 (ECLI:AT:VWGH:2015:2012100111.X02), zu § 26 Tir. MSG 2010: »§ 26 Tir MSG 2010 setzt voraus, dass
  die zu leistende Hilfe so dringend gewährt werden muss, dass das für die Gewährung der betreffenden Leistung zuständige Organ
  nicht vorher benachrichtigt werden könnte.« Die Dringlichkeit des § 38 Abs 1 bleibt eine Wertung.

## Befunde

* **Keine Dreijahresfrist für die Rückerstattung:** Die Dreijahresfrist erfasst den Ersatz, nicht
  die Rückerstattung zu Unrecht bezogener Leistungen.
* **Kostenersatz bei rückwirkender Zuerkennung ohne Schonbetrag:** § 37 Abs 1 Satz 2; Einkommen,
  Vermögen und eine fortdauernde Notlage ändern den Betrag nicht. Eine Deckelung auf die Nachzahlung steht dort nicht; das Modell
  nimmt keine an (**Lesart**).
* **Die Verlängerung für Krankenanstalten verkürzt nie (`fristKrankenhaus_nie_kuerzer`):** § 38 Abs 4 sagt „verlängert sich“; kommt die
  Stellungnahme früh, bleibt es bei den drei Monaten.
* **Strafrahmen seit 2026 (`noe_strafrahmen_grenze`):** Vom 1. Jänner 2020 bis 5. Jänner 2026 bis 2 500 €, ohne Mindeststrafe; seither
  200 bis 5 000 € und Ersatzfreiheitsstrafe bis sechs Wochen.

## Lesarten

* § 29 Abs 1: Die Zwei-Wochen-Frist läuft ab dem Tag, an dem die Änderung eingetreten und bekannt ist; der Rahmen der Verschiebung
  eines freien letzten Tages (§ 33 Abs 2 AVG oder Art 5 EuFrÜb) ist offen.
* § 29 Abs 1: Ob ‚länger als zwei Wochen dauernde‘ auch Aufenthalte in Kranken- oder Kuranstalten einschränkt, ist offen.
* § 36: Dass nur Ansprüche übergehen, die dem Bedarf dienen, wird auch für Schadenersatzansprüche verlangt (`uebergang`).
* § 38 Abs 1: Dass die Person hilfsbedürftig war und eine der Sozialhilfe entsprechende Hilfe geleistet wurde, ist angenommen;
  `anspruchDritter` prüft nur Dringlichkeit, Frist und anderweitige Deckung.
* § 38: Fristen mit dem Rahmen wie oben; die Höhe nach Abs 3 ist eine Eingabe (was Sozialhilfe gekostet hätte).

## Nicht modelliert

* § 29 Abs 5 und 6 (Belehrung, Mitwirkung), § 35 Abs 3 und 5 (Absehen wegen Aufwands, Verordnung über anrechenfreie Werte), der
  Inhalt der sozialversicherungsrechtlichen Regeln (§ 36 Abs 3), die Aufrechnung (§ 37 Abs 2), Verjährung und Verfahren im Strafrecht
  (§§ 31, 16 VStG), das NÖ Mindestsicherungsgesetz für Leistungen vor 2020. Die Unterbrechung von Fristen vom 22. März bis
  30. April 2020 (COVID-19-VwBG) rechnet das Modul nicht: `anspruchDritter` gibt für Hilfe mit Beginn vor dem 1. Mai 2020 `none`; für
  eine Anzeige nach § 29 aus dieser Zeit ist sie nicht geprüft.
-/

-- Modultabelle: §§ 29, 35 bis 38, 45, 50 NÖ SAG (Rückerstattung, Übergang, Ersatzansprüche Dritter, Strafen) | `fristKrankenhaus_nie_kuerzer`, `noe_strafrahmen_grenze`

namespace AustrianLawLean.NOeSHAG.Ansprueche

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen

/-- § 51 Abs 1: Das Gesetz gilt seit 1. Jänner 2020.
    @nicht-modelliert 20001239/p29/abs5: Belehrungspflicht der Behörde
    @nicht-modelliert 20001239/p29/abs6: Mitwirkungspflicht, nicht Gegenstand dieses Moduls
    @nicht-modelliert 20001239/p31/abs1/satz1: Ersatzpflicht bei Leistungen mit Rechtsanspruch: Gegenstand von `NOeSHAG.Ersatz` (hier nur
    Eingabe `rechtsanspruchAufHilfe` in `rueckwirkend`)
    @nicht-modelliert 20001239/p31/abs1/z1: Ersatz durch die leistungsempfangende Person oder deren Erben: Gegenstand von `NOeSHAG.Ersatz`
    @nicht-modelliert 20001239/p31/abs1/z2: Ersatz durch Geschenknehmer: Gegenstand von `NOeSHAG.Ersatz`
    @nicht-modelliert 20001239/p31/abs1/z3: Ersatz aus vertraglicher Verpflichtung: Gegenstand von `NOeSHAG.Ersatz`
    @nicht-modelliert 20001239/p31/abs1/z4: Ersatz durch Dritte bei Rechtsansprüchen: Übergang in `uebergang`, sonst `NOeSHAG.Ersatz`
    @nicht-modelliert 20001239/p31/abs2: Mitwirkungspflichten des § 24 im Verfahren
    @nicht-modelliert 20001239/p35/abs1: Dreijahresfrist des Ersatzes: Gegenstand von `NOeSHAG.Ersatz`
    @nicht-modelliert 20001239/p35/abs2: Sicherstellung und Fristlauf beim Ersatz: Gegenstand von `NOeSHAG.Ersatz`
    @nicht-modelliert 20001239/p35/abs3: Absehen wegen Verwaltungsaufwands, Wertung im Einzelfall
    @nicht-modelliert 20001239/p35/abs5: Verordnung über anrechenfreie Werte
    @nicht-modelliert 20001239/p50/abs1: Übergangsrecht für Verordnungen und Zuerkennungsverfahren, nicht Gegenstand dieses Moduls (Ansprüche und Strafen)
    @nicht-modelliert 20001239/p50/abs2: Übergangsrecht für Verordnungen und Zuerkennungsverfahren, nicht Gegenstand dieses Moduls (Ansprüche und Strafen)
    @nicht-modelliert 20001239/p50/abs3: Übergangsrecht für Verordnungen und Zuerkennungsverfahren, nicht Gegenstand dieses Moduls (Ansprüche und Strafen)
    @nicht-modelliert 20001239/p50/abs5: erstreckt Abs 3 und 4 auf Beschwerdeverfahren; das Modul unterscheidet keine Instanzen
    @nicht-modelliert 20001239/p50/abs6: Neubemessung laufender Dauerleistungen bis 2021, nicht Gegenstand dieses Moduls
    @nicht-modelliert 20001239/p50/abs7: Einstellung privatrechtlich gewährter Dauerleistungen mit Ende 2020, nicht Gegenstand dieses Moduls
    @nicht-modelliert 20001239/p51/abs2: Verordnungserlassung bzw. Inkrafttreten und Außerkrafttreten anderer Bestimmungen
    @nicht-modelliert 20001239/p51/abs3: Verordnungserlassung bzw. Inkrafttreten und Außerkrafttreten anderer Bestimmungen
    @nicht-modelliert 20001239/p51/abs4: Verordnungserlassung bzw. Inkrafttreten und Außerkrafttreten anderer Bestimmungen
    @nicht-modelliert 20001239/p51/abs5: Verordnungserlassung bzw. Inkrafttreten und Außerkrafttreten anderer Bestimmungen
    @nicht-modelliert 20001239/p51/abs6: Verordnungserlassung bzw. Inkrafttreten und Außerkrafttreten anderer Bestimmungen
    @key 20001239/p51/abs1 -/
def geltungsbeginn : Datum := ⟨2020, 1, 1⟩

/-- Liegt `t` im Geltungszeitraum? -/
def gilt (t : Datum) : Bool := Datum.le geltungsbeginn t

/-! ## § 29: Anzeige und Rückerstattung -/

/-- § 29 Abs 1: Ende der Frist von längstens zwei Wochen ab dem Tag, an dem die Änderung eingetreten und bekannt ist. Der Rahmen der
    Verschiebung ist offen (§ 33 Abs 2 AVG oder Art 5 EuFrÜb). -/
def anzeigeEnde (kenntnis : Datum) : Ende := endeAvgOderArt5 (kenntnis.plusTage 14)

/-- § 29 Abs 1: Rechtzeitig ist die Anzeige nur, wenn sie unverzüglich (Wertung) **und** binnen zwei Wochen erstattet ist. `none` vor
    dem Geltungsbeginn.
    @key 20001239/p29/abs1 -/
def anzeigeRechtzeitig (kenntnis anzeige : Datum) (unverzueglich : Wertung) : Option Wertung :=
  if gilt kenntnis then some (Wertung.und unverzueglich ((anzeigeEnde kenntnis).rechtzeitig anzeige.toTag)) else none

/-- Art der Abwesenheit im Sinn des § 29 Abs 1. -/
inductive Abwesenheit where
  /-- Aufenthalt in einer Kranken- oder Kuranstalt. -/
  | anstalt
  /-- Sonstige Abwesenheit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 29 Abs 1: Ist die Abwesenheit von `tage` Tagen anzuzeigen? Länger als zwei Wochen: ja. Bis zu zwei Wochen: sonstige Abwesenheiten
    fallen nicht darunter (das `nein` gilt nur für die Abwesenheit als solche; die allgemeine Pflicht zur Anzeige jeder maßgeblichen
    Änderung bleibt); bei Anstaltsaufenthalten ist offen, ob die Schwelle für sie gilt (**Lesart offen**).
    `tag` ist der Tag der Abwesenheit; `none` vor 2020.
    @key 20001239/p29/abs1 -/
def abwesenheitAnzuzeigen (tag : Datum) (a : Abwesenheit) (tage : Nat) : Option Wertung :=
  if !gilt tag then none else some <|
  if 14 < tage then .ja else
    match a with
    | .sonstige => .nein
    | .anstalt => .offen

/-- § 29 Abs 2 Satz 1: Rückerstattung oder angemessener Ersatz. Ohne Bezug zu Unrecht: nein. Die drei genannten Gründe: ja. Ein anderer
    Grund: offen, weil die Aufzählung mit ‚insbesondere‘ beginnt. `none` für Leistungen vor 2020 (§ 50 Abs 4).
    @key 20001239/p29/abs2
    @key 20001239/p50/abs4 -/
def rueckerstattung (leistungstag : Datum) (zuUnrecht anzeigeVerletzt falscheAngaben verschwiegen : Bool) : Option Wertung :=
  if gilt leistungstag then
    some (if !zuUnrecht then .nein else if anzeigeVerletzt || falscheAngaben || verschwiegen then .ja else .offen)
  else none

/-- Welches Verfahren die Weitergewährung trägt. -/
inductive Verfahren where
  /-- Bescheidbeschwerde an das Landesverwaltungsgericht. -/
  | beschwerde
  /-- Revision an den Verwaltungsgerichtshof. -/
  | revision
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Satz 2: Weitergewährte Leistungen (§ 41 Abs 2) sind zurückzuzahlen, wenn das Beschwerdeverfahren damit geendet hat, dass
    sie nicht oder nicht in diesem Umfang gebührten. Ein Revisionsverfahren nennt der Satz nicht (**Analogie** zu Ro 2020/10/0015):
    `none`, ebenso für Leistungen vor 2020 (§ 50 Abs 4).
    @key 20001239/p29/abs2 -/
def weitergewaehrt (leistungstag : Datum) (v : Verfahren) (gebuehrteNicht : Bool) : Option Bool :=
  if !gilt leistungstag then none else
  match v with
  | .beschwerde => some gebuehrteNicht
  | .revision => none

/-- § 29 Abs 3 Satz 2: Die Anrechnung auf die laufende Geldleistung liegt zwischen 10 und 50 vom Hundert (beide Grenzen
    eingeschlossen). `leistungstag` ist der Tag der zurückzuerstattenden Leistung; `none` vor 2020.
    @key 20001239/p29/abs3 -/
def anrechnungZulaessig (leistungstag : Datum) (laufendCent rateCent : Nat) : Option Bool :=
  if !gilt leistungstag then none else some (decide (laufendCent ≤ 10 * rateCent) && decide (2 * rateCent ≤ laufendCent))

/-- § 29 Abs 4: Befugnis zu Stundung oder Nachsicht, wenn einer der drei Gründe vorliegt (‚darf‘). `leistungstag` ist der Tag der
    zurückzuerstattenden Leistung; `none` vor 2020.
    @key 20001239/p29/abs4 -/
def nachsichtBefugnis (leistungstag : Datum) (gefaehrdetErfolg besondereHaerte aufwandAusserVerhaeltnis : Wertung) : Option Wertung :=
  if !gilt leistungstag then none else some (Wertung.oder gefaehrdetErfolg (Wertung.oder besondereHaerte aufwandAusserVerhaeltnis))

/-! ## § 35 Abs 4: Verjährung nur beim Ersatz -/

/-- Art des Anspruchs gegen die leistungsempfangende Person. -/
inductive Anspruchsart where
  /-- Kostenersatz nach dem 6. Abschnitt (§§ 32 bis 34, 37). -/
  | ersatz
  /-- Rückerstattung wegen unrechtmäßigen Bezuges nach § 29 Abs 2. -/
  | rueckerstattung
  deriving DecidableEq, Repr

/-- § 35 Abs 1, 2 und 4: Steht die Dreijahresfrist der Geltendmachung nicht entgegen? (`ja` sagt nicht, dass keine andere Regel sie
    hindert.) Für den Ersatz gilt die Frist des Abs 1 (Sicherstellung: siehe
    `NOeSHAG.Ersatz.nochGeltendZuMachen`), die Rückerstattung bleibt davon unberührt. `none` für Leistungen vor 2020 (§ 50 Abs 4).
    @key 20001239/p35/abs4 -/
def dreijahresfristLaesstZu (art : Anspruchsart) (grundbuch : Bool) (leistungstag : Datum) (jahrGeltend : Nat) : Option Wertung :=
  if gilt leistungstag then
    some (match art with
      | .ersatz => NOeSHAG.Ersatz.nochGeltendZuMachen grundbuch leistungstag.jahr jahrGeltend
      | .rueckerstattung => .ja)
  else none

/-! ## § 36: Übergang von Rechtsansprüchen -/

/-- Art des Anspruchs gegen den Dritten. -/
inductive DritterAnspruch where
  /-- Ein Rechtsanspruch, etwa auf Unterhalt (Abs 1). -/
  | sonstiger
  /-- Ein Schadenersatzanspruch aus Unfall oder sonstigem Ereignis (Abs 2). -/
  | schadenersatz
  /-- Ein Anspruch gegen einen Träger der Sozialversicherung (Abs 3). -/
  | sozialversicherung
  deriving DecidableEq, Repr

/-- § 36 Abs 1 bis 3: Der übergegangene Betrag. Er setzt einen Rechtsanspruch auf die Sozialhilfeleistung, die Zweckwidmung des Anspruchs
    für denselben Bedarf und die schriftliche Anzeige voraus, ist auf die Kosten beschränkt und betrifft nur den Anteil für den
    Hilfezeitraum (Eingabe). Gegen die Sozialversicherung gelten deren Regeln: `none`. Ob bei Schadenersatz dieselben Voraussetzungen gelten,
    folgt aus ‚Abs. 1 gilt auch‘. `leistungstag` ist der Tag der Hilfe, für die übergehen soll; `none` vor 2020.
    @key 20001239/p36/abs1
    @key 20001239/p36/abs2
    @nicht-modelliert 20001239/p36/abs3: verweist auf die sozialversicherungsrechtlichen Bestimmungen; nur `none` -/
def uebergang (leistungstag : Datum) (art : DritterAnspruch) (rechtsanspruchAufHilfe dientDemBedarf angezeigt : Bool)
    (imZeitraumCent kostenCent : Nat) : Option Nat :=
  if !gilt leistungstag then none else
  match art with
  | .sozialversicherung => none
  | _ => some (if rechtsanspruchAufHilfe && dientDemBedarf && angezeigt then min imZeitraumCent kostenCent else 0)

/-! ## § 37: Rückwirkende Zuerkennung -/

/-- Die in § 37 Abs 1 genannten Grundlagen des Anspruchs, für dessen Zeit unterstützt wurde. -/
inductive Grundlage where
  | asvg | alvg | kbgg | uvg | unterhalt | wohnzuschuss
  /-- Eine andere Grundlage: § 37 nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- § 37 Abs 1 mit § 31 Abs 1: Ersatz in voller Höhe der Kosten dieser Zeit für eine Leistung mit Rechtsanspruch. `none`, wenn die
    Leistung ohne Rechtsanspruch erbracht wurde (dafür sagt das Gesetz nichts), § 37 die Grundlage nicht nennt oder die Zeit vor 2020
    liegt (§ 50 Abs 4). `_notlage` und `_einkommenOderVermoegen` sind nach Satz 2 unerheblich
    (`rueckwirkend_unerheblich`).
    @key 20001239/p37/abs1
    @nicht-modelliert 20001239/p37/abs2: Entscheidung mit Bescheid und Aufrechnung; § 29 Abs 3 und 4 gelten sinngemäß -/
def rueckwirkend (leistungstag : Datum) (g : Grundlage) (rechtsanspruchAufHilfe : Bool) (kostenCent : Nat)
    (_notlage _einkommenOderVermoegen : Bool) : Option Nat :=
  if gilt leistungstag && rechtsanspruchAufHilfe && g != .andere then some kostenCent else none

/-! ## § 38: Ersatzansprüche Dritter -/

/-- Zwei Fristenden: das spätere (früheste mit frühestem, spätestes mit spätestem Tag). -/
def spaeteres (a b : Ende) : Ende := Ende.aus (max a.frueh b.frueh) (max a.spaet b.spaet)

/-- Zwei Fristenden: das frühere. -/
def frueheres (a b : Ende) : Ende := Ende.aus (min a.frueh b.frueh) (min a.spaet b.spaet)

/-- § 38 Abs 2 Z 1: drei Monate ab Beginn der Hilfeleistung. -/
def antragEnde (beginn : Datum) : Ende := endeAvgOderArt5 (beginn.plusMonate 3)

/-- § 38 Abs 4: Bei Krankenanstaltenträgern verlängert sich die Frist bis zwei Wochen nach Einlangen der ablehnenden Stellungnahme,
    höchstens bis ein Jahr nach der Aufnahme; verkürzt wird sie nie.
    @key 20001239/p38/abs4 -/
def antragEndeKrankenhaus (beginn aufnahme ablehnung : Datum) : Ende :=
  spaeteres (antragEnde beginn)
    (frueheres (endeAvgOderArt5 (ablehnung.plusTage 14)) (endeAvgOderArt5 (aufnahme.plusJahre 1)))

/-- § 38 Abs 1 und 2: Anspruch der Hilfe leistenden Person: Die Hilfe war so dringend, dass die Behörde nicht benachrichtigt werden
    konnte, der Antrag liegt in der Frist `frist`, und der Ersatz ist trotz angemessener Rechtsverfolgung anderweitig nicht zu erhalten.
    `none` vor 2020 und für Hilfe mit Beginn vor dem 1. Mai 2020 (Fristunterbrechung 2020 nicht gerechnet).
    @key 20001239/p38/abs1
    @key 20001239/p38/abs2 -/
def anspruchDritter (beginn : Datum) (frist : Ende) (antrag : Datum) (dringend nichtAnderweitig : Wertung) : Option Wertung :=
  if Datum.le ⟨2020, 5, 1⟩ beginn then some (Wertung.und dringend (Wertung.und (frist.rechtzeitig antrag.toTag) nichtAnderweitig))
  else none

/-- § 38 Abs 3: höchstens der Betrag, den Sozialhilfe gekostet hätte. `beginn` ist der Beginn der Hilfeleistung; `none` vor 2020.
    @key 20001239/p38/abs3 -/
def kostenDritter (beginn : Datum) (aufgewendetCent sozialhilfeCent : Nat) : Option Nat :=
  if !gilt beginn then none else some (min aufgewendetCent sozialhilfeCent)

/-! ## § 45: Strafen -/

/-- Die Tatbestände des § 45 Abs 1. -/
inductive Tatbestand where
  /-- Z 1: Leistungen durch falsche Angaben, Verschweigen oder Verheimlichen erlangt. -/
  | erschlichen
  /-- Z 2: Auskunftspflicht nach § 24 Abs 4 oder 5 nicht rechtzeitig erfüllt. -/
  | auskunft24
  /-- Z 3: Anzeigepflicht nach § 29 Abs 1 nicht rechtzeitig erfüllt. -/
  | anzeige29
  /-- Z 4: Auskunftspflicht nach § 30 Abs 2 nicht rechtzeitig erfüllt. -/
  | auskunft30
  deriving DecidableEq, Repr

/-- § 45 Abs 1 und 2: Ist die Tat vom Tag `tat` eine Verwaltungsübertretung? Der Versuch ist nur bei Z 1 strafbar; eine gerichtlich
    strafbare Handlung schließt die Übertretung aus. `none` vor 2020.
    @key 20001239/p45/abs1
    @key 20001239/p45/abs2 -/
def uebertretung (tat : Datum) (t : Tatbestand) (versuch : Bool) (gerichtlichStrafbar : Wertung) : Option Wertung :=
  if !gilt tat then none else some (if versuch && t != .erschlichen then .nein else Wertung.nicht gerichtlichStrafbar)

/-- Strafrahmen: Mindest- und Höchstbetrag in Cent, Ersatzfreiheitsstrafe in Wochen (`none`: im Absatz nicht genannt). -/
structure Strafrahmen where
  minCent : Nat
  maxCent : Nat
  ersatzWochen : Option Nat
  deriving DecidableEq, Repr

/-- § 45 Abs 3 nach dem Tag der Tat: vor 2020 `none`, bis 5. Jänner 2026 bis 2 500 €, seit 6. Jänner 2026 200 bis 5 000 € und bis sechs
    Wochen Ersatzfreiheitsstrafe.
    @key 20001239/p45/abs3 -/
def strafrahmen (tat : Datum) : Option Strafrahmen :=
  if !gilt tat then none
  else if Datum.lt tat ⟨2026, 1, 6⟩ then some ⟨0, 250000, none⟩
  else some ⟨20000, 500000, some 6⟩

/-! ## Beispiele -/

example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .ja = some .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja = some .nein := by decide +kernel
-- Ohne Wertung zur Unverzüglichkeit offen; nach Fristablauf steht das Nein fest.
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .offen = some .offen := by decide +kernel
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .offen = some .nein := by decide +kernel
-- Das Ende fiele auf Sonntag, den 15. März 2026: Es rückt auf Montag, den 16.
example : anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ .ja = some .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2019, 12, 31⟩ ⟨2020, 1, 2⟩ .ja = none := by decide +kernel

example : abwesenheitAnzuzeigen ⟨2026, 1, 1⟩ .sonstige 15 = some .ja ∧ abwesenheitAnzuzeigen ⟨2026, 1, 1⟩ .sonstige 14 = some .nein ∧
    abwesenheitAnzuzeigen ⟨2026, 1, 1⟩ .anstalt 14 = some .offen ∧ abwesenheitAnzuzeigen ⟨2026, 1, 1⟩ .anstalt 15 = some .ja ∧
    abwesenheitAnzuzeigen ⟨2020, 1, 1⟩ .sonstige 15 = some .ja ∧ abwesenheitAnzuzeigen ⟨2019, 12, 31⟩ .sonstige 15 = none := by decide

example : rueckerstattung ⟨2021, 1, 1⟩ true true false false = some .ja ∧
    rueckerstattung ⟨2021, 1, 1⟩ true false true false = some .ja ∧
    rueckerstattung ⟨2021, 1, 1⟩ true false false true = some .ja ∧
    rueckerstattung ⟨2021, 1, 1⟩ true false false false = some .offen ∧
    rueckerstattung ⟨2021, 1, 1⟩ false true true true = some .nein ∧
    rueckerstattung ⟨2019, 12, 31⟩ true true false false = none := by decide

example : weitergewaehrt ⟨2026, 1, 1⟩ .beschwerde true = some true ∧ weitergewaehrt ⟨2026, 1, 1⟩ .beschwerde false = some false ∧
    weitergewaehrt ⟨2026, 1, 1⟩ .revision true = none ∧ weitergewaehrt ⟨2019, 12, 31⟩ .beschwerde true = none ∧
    weitergewaehrt ⟨2020, 1, 1⟩ .beschwerde true = some true := by decide

example : anrechnungZulaessig ⟨2026, 1, 1⟩ 100000 10000 = some true ∧ anrechnungZulaessig ⟨2026, 1, 1⟩ 100000 9999 = some false ∧
    anrechnungZulaessig ⟨2026, 1, 1⟩ 100000 50000 = some true ∧ anrechnungZulaessig ⟨2026, 1, 1⟩ 100000 50001 = some false ∧
    anrechnungZulaessig ⟨2019, 12, 31⟩ 100000 10000 = none ∧ anrechnungZulaessig ⟨2020, 1, 1⟩ 100000 10000 = some true := by decide

example : nachsichtBefugnis ⟨2026, 1, 1⟩ .nein .nein .nein = some .nein ∧ nachsichtBefugnis ⟨2026, 1, 1⟩ .ja .nein .nein = some .ja ∧
    nachsichtBefugnis ⟨2026, 1, 1⟩ .nein .ja .nein = some .ja ∧ nachsichtBefugnis ⟨2026, 1, 1⟩ .nein .nein .ja = some .ja ∧
    nachsichtBefugnis ⟨2026, 1, 1⟩ .offen .nein .nein = some .offen ∧ nachsichtBefugnis ⟨2019, 12, 31⟩ .ja .ja .ja = none ∧
    nachsichtBefugnis ⟨2020, 1, 1⟩ .ja .nein .nein = some .ja := by decide

example : dreijahresfristLaesstZu .ersatz false ⟨2021, 5, 1⟩ 2024 = some .ja ∧ dreijahresfristLaesstZu .ersatz false ⟨2021, 5, 1⟩ 2025 = some .nein ∧
    dreijahresfristLaesstZu .rueckerstattung false ⟨2021, 5, 1⟩ 2040 = some .ja ∧
    dreijahresfristLaesstZu .rueckerstattung false ⟨2019, 5, 1⟩ 2020 = none := by decide

example : uebergang ⟨2026, 1, 1⟩ .sonstiger true true true 50000 40000 = some 40000 ∧
    uebergang ⟨2026, 1, 1⟩ .schadenersatz true true true 30000 40000 = some 30000 ∧
    uebergang ⟨2026, 1, 1⟩ .sonstiger false true true 50000 40000 = some 0 ∧
    uebergang ⟨2026, 1, 1⟩ .sonstiger true false true 50000 40000 = some 0 ∧
    uebergang ⟨2026, 1, 1⟩ .sonstiger true true false 50000 40000 = some 0 ∧
    uebergang ⟨2026, 1, 1⟩ .sozialversicherung true true true 50000 40000 = none ∧
    uebergang ⟨2019, 12, 31⟩ .sonstiger true true true 50000 40000 = none ∧
    uebergang ⟨2020, 1, 1⟩ .sonstiger true true true 50000 40000 = some 40000 := by
  decide

example : rueckwirkend ⟨2026, 1, 1⟩ .asvg true 500000 true true = some 500000 ∧ rueckwirkend ⟨2026, 1, 1⟩ .alvg true 1 false false = some 1 ∧
    rueckwirkend ⟨2026, 1, 1⟩ .kbgg true 1 false false = some 1 ∧ rueckwirkend ⟨2026, 1, 1⟩ .uvg true 1 false false = some 1 ∧
    rueckwirkend ⟨2026, 1, 1⟩ .unterhalt true 1 false false = some 1 ∧
    rueckwirkend ⟨2026, 1, 1⟩ .wohnzuschuss true 1 false false = some 1 ∧
    rueckwirkend ⟨2026, 1, 1⟩ .andere true 1 false false = none ∧ rueckwirkend ⟨2026, 1, 1⟩ .asvg false 1 true true = none ∧
    rueckwirkend ⟨2019, 12, 31⟩ .asvg true 1 true true = none := by decide

-- Aufnahme am 2. März 2026 (Montag), Ablehnung am 1. Juli 2026: Die drei Monate (bis 2. Juni) sind vorbei, die Verlängerung reicht
-- bis 15. Juli.
example : (antragEnde ⟨2026, 3, 2⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 15⟩) = .nein := by decide +kernel
example : (antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 15⟩) = .ja := by
  decide +kernel
example : (antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 16⟩) = .nein := by
  decide +kernel
-- Höchstens ein Jahr nach der Aufnahme (2. März 2027, Dienstag).
example : (antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩).rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩) = .ja ∧
    (antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩).rechtzeitig (Datum.toTag ⟨2027, 3, 3⟩) = .nein := by
  decide +kernel

example : anspruchDritter ⟨2026, 3, 2⟩ (antragEnde ⟨2026, 3, 2⟩) ⟨2026, 6, 2⟩ .ja .ja = some .ja ∧
    anspruchDritter ⟨2026, 3, 2⟩ (antragEnde ⟨2026, 3, 2⟩) ⟨2026, 6, 3⟩ .offen .ja = some .nein ∧
    anspruchDritter ⟨2026, 3, 2⟩ (antragEnde ⟨2026, 3, 2⟩) ⟨2026, 6, 2⟩ .nein .ja = some .nein ∧
    anspruchDritter ⟨2026, 3, 2⟩ (antragEnde ⟨2026, 3, 2⟩) ⟨2026, 6, 2⟩ .ja .offen = some .offen ∧
    anspruchDritter ⟨2020, 4, 30⟩ (antragEnde ⟨2020, 4, 30⟩) ⟨2020, 5, 2⟩ .ja .ja = none ∧
    anspruchDritter ⟨2019, 3, 2⟩ (antragEnde ⟨2019, 3, 2⟩) ⟨2019, 4, 2⟩ .ja .ja = none := by decide +kernel

example : kostenDritter ⟨2026, 3, 2⟩ 900 700 = some 700 ∧ kostenDritter ⟨2026, 3, 2⟩ 500 700 = some 500 ∧
    kostenDritter ⟨2019, 12, 31⟩ 900 700 = none ∧ kostenDritter ⟨2020, 1, 1⟩ 900 700 = some 700 := by decide

example : uebertretung ⟨2026, 1, 1⟩ .erschlichen true .nein = some .ja ∧ uebertretung ⟨2026, 1, 1⟩ .anzeige29 true .nein = some .nein ∧
    uebertretung ⟨2026, 1, 1⟩ .anzeige29 false .nein = some .ja ∧ uebertretung ⟨2026, 1, 1⟩ .auskunft24 false .ja = some .nein ∧
    uebertretung ⟨2026, 1, 1⟩ .auskunft30 false .offen = some .offen ∧ uebertretung ⟨2019, 12, 31⟩ .erschlichen false .nein = none ∧
    uebertretung ⟨2020, 1, 1⟩ .erschlichen false .nein = some .ja := by decide

/-! ## Sätze -/

/-- **§ 35 Abs 4 (ausgewiesen):** Der Rückerstattung steht die Dreijahresfrist in keinem Jahr entgegen, einem nicht gesicherten Ersatz nach dem dritten
    Jahr nach dem Leistungsjahr schon. -/
theorem rueckerstattung_ohne_frist (g : Bool) (t : Datum) (ht : gilt t = true) (j : Nat) :
    dreijahresfristLaesstZu .rueckerstattung g t j = some .ja ∧
      (t.jahr + 3 < j → dreijahresfristLaesstZu .ersatz false t j = some .nein) := by
  have h2 : ∀ k : Nat, t.jahr + 3 < k → NOeSHAG.Ersatz.nochGeltendZuMachen false t.jahr k = .nein := by
    intro k hk
    unfold NOeSHAG.Ersatz.nochGeltendZuMachen NOeSHAG.Ersatz.dreijahresfristOffen
    have : ¬ k ≤ t.jahr + 3 := by omega
    simp [this]
  refine ⟨by simp [dreijahresfristLaesstZu, ht], fun h => ?_⟩
  simp [dreijahresfristLaesstZu, ht, h2 j h]

example : dreijahresfristLaesstZu .ersatz false ⟨2021, 5, 1⟩ 2025 = some .nein :=
  (rueckerstattung_ohne_frist false ⟨2021, 5, 1⟩ (by decide) 2025).2 (by decide)

/-- **§ 37 Abs 1 Satz 2 (ausgewiesen):** Notlage, Einkommen und Vermögen ändern den Betrag nicht. -/
theorem rueckwirkend_unerheblich (t : Datum) (g : Grundlage) (r : Bool) (k : Nat) (n e n' e' : Bool) :
    rueckwirkend t g r k n e = rueckwirkend t g r k n' e' := rfl

example : rueckwirkend ⟨2026, 1, 1⟩ .asvg true 500000 true true = rueckwirkend ⟨2026, 1, 1⟩ .asvg true 500000 false false :=
  rueckwirkend_unerheblich _ _ _ _ _ _ _ _

/-- **§ 36 Abs 1:** Übergegangen ist nie mehr als die Kosten und nie mehr als der Anspruch im Hilfezeitraum. -/
theorem uebergang_le (t : Datum) (art : DritterAnspruch) (r d a : Bool) (z k b : Nat) (h : uebergang t art r d a z k = some b) :
    b ≤ z ∧ b ≤ k := by
  have key : ∀ (c : Prop) [Decidable c], (if c then min z k else 0) ≤ z ∧ (if c then min z k else 0) ≤ k := by
    intro c _
    by_cases h : c <;> simp [h] <;> omega
  unfold uebergang at h
  cases hg : gilt t
  · simp [hg] at h
  · cases art with
    | sozialversicherung => simp [hg] at h
    | sonstiger => simp [hg] at h; subst h; exact key _
    | schadenersatz => simp [hg] at h; subst h; exact key _

example : (40000 : Nat) ≤ 50000 ∧ (40000 : Nat) ≤ 40000 :=
  uebergang_le ⟨2026, 1, 1⟩ .sonstiger true true true 50000 40000 40000 (by decide)

/-- **§ 38 Abs 4 „verlängert sich“:** Die Frist der Krankenanstalt endet nie vor der allgemeinen Frist, weder am frühesten noch am
    spätesten möglichen Tag. -/
theorem fristKrankenhaus_nie_kuerzer (beginn aufnahme ablehnung : Datum) :
    (antragEnde beginn).frueh ≤ (antragEndeKrankenhaus beginn aufnahme ablehnung).frueh ∧
      (antragEnde beginn).spaet ≤ (antragEndeKrankenhaus beginn aufnahme ablehnung).spaet := by
  have aus : ∀ f s : Nat, (Ende.aus f s).frueh = f ∧ (Ende.aus f s).spaet = s := by
    intro f s
    unfold Ende.aus
    split
    · rename_i h
      exact ⟨rfl, h⟩
    · exact ⟨rfl, rfl⟩
  have h : ∀ a b : Ende, a.frueh ≤ (spaeteres a b).frueh ∧ a.spaet ≤ (spaeteres a b).spaet := by
    intro a b
    unfold spaeteres
    rw [(aus _ _).1, (aus _ _).2]
    exact ⟨Nat.le_max_left _ _, Nat.le_max_left _ _⟩
  exact h _ _

example : (antragEnde ⟨2026, 3, 2⟩).spaet ≤ (antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩).spaet :=
  (fristKrankenhaus_nie_kuerzer _ _ _).2

/-- **§ 45 Abs 3:** Der Wechsel liegt zwischen dem 5. und dem 6. Jänner 2026. -/
theorem noe_strafrahmen_grenze :
    strafrahmen ⟨2019, 12, 31⟩ = none ∧ strafrahmen ⟨2020, 1, 1⟩ = some ⟨0, 250000, none⟩ ∧
      strafrahmen ⟨2026, 1, 5⟩ = some ⟨0, 250000, none⟩ ∧ strafrahmen ⟨2026, 1, 6⟩ = some ⟨20000, 500000, some 6⟩ := by
  decide

end AustrianLawLean.NOeSHAG.Ansprueche

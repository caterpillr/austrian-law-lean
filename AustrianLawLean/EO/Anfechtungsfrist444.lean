import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Anfechtungsfrist und Hemmung ihres Ablaufs (§ 444 EO)

Das Modul rechnet die Zeiträume, in denen eine anfechtbare Rechtshandlung vorgenommen sein muss (zehn, zwei und ein Jahr vor der
Anfechtung, §§ 439 und 440), als Baustein für die Anfechtungsgründe, und die Hemmung ihres Ablaufs nach § 444.

**Annahme (Übergangsrecht, § 502 Abs 8 EO, `NOR40237142`):** Die Rechtshandlung liegt nach dem 30. Juni 2021; nur dann gilt § 444. Das Modul
rechnet bloß die Zeiträume und prüft das nicht; ob die EO für die Handlung gilt, prüft `Rechtshandlung438.uebergang438` (in
`Anfechtungsgruende439.anfechtbar439`). Für frühere Handlungen gilt § 9 AnfO.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 444 (`NOR40233974`).
Verweisziel § 106 ZPO (RIS `10001699`, `NOR40106058`).

Zitate:
* **§ 444 EO:**
  * § 444 Abs 1 Satz 1: „Der Ablauf der Anfechtungsfrist wird für den Gläubiger einer vor diesem Ablauf fällig gewordenen, aber noch nicht vollstreckbaren Forderung bis zum Ende des sechsten Monats seit dem Eintritt der Vollstreckbarkeit der Forderung gehemmt, wenn der Gläubiger, nachdem er von der anfechtbaren Rechtshandlung des Schuldners erfahren hat,“
  * § 444 Abs 1 Z 1: „das Verfahren gegen den Schuldner über die bereits anhängige Klage gehörig fortsetzt oder“
  * § 444 Abs 1 Z 2: „den Schuldner unverzüglich klagt und das Verfahren über die Klage gehörig fortsetzt und“
  * § 444 Abs 1 Z 3: „in beiden Fällen demjenigen, dem gegenüber die Rechtshandlung vorgenommen worden ist, oder dessen Erben seine Anfechtungsabsicht vor dem Ablauf der Anfechtungsfrist mit einem gerichtlich oder notariell zugestellten Schriftsatz mitteilt.“
  * § 444 Abs 2 Satz 1: „Zur Entgegennahme und zur Zustellung des in Abs. 1 genannten Schriftsatzes ist jedes mit bürgerlichen Rechtssachen befasste Bezirksgericht zuständig.“
  * § 444 Abs 2 Satz 2: „Die Zustellung dieses Schriftsatzes ist nach den Vorschriften über die Zustellung von Klagen vorzunehmen.“
  * § 444 Abs 3: „Zur Erstreckung der Fristen genügt die Zustellung des Schriftsatzes an denjenigen, gegen den die Anfechtung stattfinden soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz: ‚EO §444‘ (0 Treffer). Zur früheren Anfechtungsordnung, ‚AnfO §9‘: 14 Treffer, nur die ersten
zehn gelesen; dazu RS0050744 (aus ‚AnfO §3‘, 47 Treffer, nur die ersten zehn gelesen). VwGH und VfGH: nicht abgefragt. § 444 ist mit
dem Wortlaut des § 9 AnfO (`NOR12023215`, Fassung vom 30. Juni 2021) deckungsgleich (nur ‚befaßte‘ und ‚im Abs. 1‘ weichen ab); Abs 3
entspricht dem § 11 Abs 3 AnfO (`NOR12023217`).

* OGH **RS0050744** (`ECLI:AT:OGH0002:1990:RS0050744`, 6Ob567/90; 5Ob286/98i; 3Ob206/10f; 17Ob5/22t; 17Ob5/23v; 2023-07-11): »Der wesentliche Unterschied zwischen den sonst vollkommen übereinstimmenden Anfechtungstatbeständen der §§ 28 und 29 KO einerseits und der §§ 2 und 3 AnfO andererseits liegt ausschließlich im Zeitpunkt, von dem die Anfechtungsfristen zurückzurechnen sind. In den ersteren Fällen ist es die vom Anfechtungswerber (Masseverwalter) nicht beeinflussbare Konkurseröffnung (weshalb es notwendig ist, ihm eine - zusätzliche - Klagefrist einzuräumen), in den letzteren hingegen die Einbringung der Anfechtungsklage selbst, sodass es sich beim zeitlichen Element der Anfechtungstatbestände der AnfO in Wahrheit um Klagefristen vergleichbar jener des § 43 Abs 2 KO handelt, die ebenso wie diese und überhaupt alle Fallfristen in Analogie zu den §§ 1494 ff ABGB der Hemmung bzw der Unterbrechung wie bei der Verjährung unterliegen.« Einordnung: früherer § 2 und § 3 AnfO, gelesen auf §§ 439 und 440. Der Rechtssatz sagt: Klagefrist, Fallfrist, Hemmung und Unterbrechung analog §§ 1494 ff ABGB. Zu einem Ende auf einem freien Tag sagt er nichts; dazu äußert sich OGH 7 Ob 718/87 in einer Hilfsbegründung.
* **OGH 7 Ob 718/87** (26. 11. 1987, `JJT_19871126_OGH0002_0070OB00718_8700000_000`, im Volltext gelesen), zweijährige Frist der AnfO mit rechnerischem Ende am 17. November 1985: »Da dieser Tag jedoch ein Sonntag war, lief die zweijährige Anfechtungsfrist in analoger Anwendung des § 903 dritter Satz ABGB (SZ 38/54; EvBl 1987/263, ZVR 1974/14, 7 Ob 596/87) erst am nächstfolgenden Werktag, demnach am 18. November 1985, ab.« Einordnung: Das Ende rückt (`bisEnde444`). Die Stelle ist eine Hilfsbegründung (»Im übrigen wäre im vorliegenden Fall die zweijährige Frist […] selbst dann noch nicht abgelaufen gewesen«): In erster Linie stellt der OGH beim Veräußerungs- und Belastungsverbot auf die spätere Eintragung im Grundbuch ab. Sie betrifft die AnfO, nicht die EO, und nur den Sonntag; Feiertag und Samstag sind eine Folgerung aus derselben Analogie und Art 5 EuFrÜb. Eine andere Entscheidung zum freien Endtag der Anfechtungsfrist ist nicht gefunden (RIS Justiz, 22. Dezember 2026).
* OGH **RS0034507** (`ECLI:AT:OGH0002:1972:RS0034507`, 5Ob135/72 und weitere; 2022-04-11): »§ 1497 ABGB ist analog auch auf einzelne Ausschlussfristen - so insbesonders auch auf die Anfechtungsfrist nach § 43 Abs 2 KO - anzuwenden.« Einordnung: zur Frist nach der KO; die Unterbrechung durch die gehörig fortgesetzte Klage rechnet `Anfechtungsbefugnis443.klageWahrt446`.
* OGH **RS0114352** (`ECLI:AT:OGH0002:2000:RS0114352`, 2Ob282/00k; 2Ob43/02s; 2002-02-28): »Die Mitteilung der Anfechtungsabsicht muss dem Anfechtungsgegner noch vor Ablauf der Anfechtungsfrist zugestellt worden sein, um die hemmende Wirkung entfalten zu können; eine Mitteilung vor Ablauf der Anfechtungsfrist erfolgt durch das bloße Einlangen des Schriftsatzes bei Gericht nicht.« Einordnung: früherer § 9 AnfO; maßgeblich ist allein der Tag der Zustellung (Feld von `Mitteilung444`), nicht der des Einlangens.
* OGH **RS0105092** (`ECLI:AT:OGH0002:1996:RS0105092`, 7Ob516/96; 2Ob282/00k; 2Ob43/02s; 2002-02-28): »Erfährt der Gläubiger einer fälligen aber noch nicht vollstreckbaren Forderung von einer anfechtbaren Rechtshandlung des Schuldners, dann muß er, wenn ein Verfahren zur Erlangung eines vollstreckbaren Titels gegen den Schuldner noch nicht anhängig ist, den Schuldner unverzüglich klagen und das Verfahren über die Klage gehörig fortsetzen. Für die Beurteilung der Frage, ob die Klage auf Erlangung eines vollstreckbaren Titels gegen den Schuldner unverzüglich eingebracht wurde, ist nicht der zeitliche Zusammenhang mit der tatsächlich erfolgten Mitteilung von der Anfechtungsabsicht maßgebend sondern der Zeitpunkt der Kenntnisnahme von der anfechtbaren Rechtshandlung. Das Verstreichenlassen eines Zeitraums von knapp 10 Monaten nach Kenntnis von der anfechtbaren Rechtshandlung entspricht nicht dem Gebot zum ehesten Handeln.« Einordnung: ‚unverzüglich‘ ist Wertung in `Klage444`, ab Kenntnis; die knapp zehn Monate sind ein Einzelfall und keine Rechenregel.
* OGH **RS0123363** (`ECLI:AT:OGH0002:2008:RS0123363`, 2Ob53/07v; 2008-02-14): »Vergleichsgespräche können die unverzügliche Geltendmachung gemäß § 9 AnfO bis zu dem Zeitpunkt hinausschieben, zu dem der potenzielle Anfechtungskläger das Scheitern außergerichtlicher Bemühungen erkennen muss. Einer Einbeziehung des Anfechtungsgegners in die Vergleichsverhandlungen bedarf es dazu grundsätzlich nicht.« Einordnung: in der Wertung ‚unverzüglich‘.
* OGH **RS0123364** (`ECLI:AT:OGH0002:2008:RS0123364`, 2Ob53/07v; 2008-02-14): »Bei einer (auch) auf Antrag des Schuldners erfolgten Verbücherung einer Schenkung kommt es für die Kenntnis der anfechtbaren Rechtshandlung durch den Gläubiger nicht darauf an, wann dieser Kenntnis von der Verbücherung der Schenkung erlangt hat, sondern darauf, wann er davon erfahren hat, dass (auch) der Schuldner das Grundbuchsgesuch gestellt hat.« Einordnung: was der Tag der Kenntnis in `Lage444` meint.
* OGH **RS0050314** (`ECLI:AT:OGH0002:1995:RS0050314`, 7Ob501/95; 7Ob260/01p; 6Ob263/01x; 3Ob25/08k; 2008-06-11): »Die Anfechtungsankündigung dient nur der Sicherung der Anfechtungsklage, kann aber ihre Wirkungen nicht vorwegnehmen. Die Wirkung der Anfechtungsankündigung erstreckt sich nur auf den Gläubiger und dessen Rechtsnachfolger sowie auf den Masseverwalter, auf den die Anfechtungsbefugnis infolge Eröffnung des Konkurses über den Schuldner übergeht.« Einordnung: `mitteilungWirkt444`.
* OGH **RS0127866** (`ECLI:AT:OGH0002:2012:RS0127866`, 3Ob47/12a; 2012-04-18): »Ein Antrag auf Zustellung einer Anfechtungsmitteilung (§ 9 AnfO) ist nicht einer Klage gleich zu halten und begründet keine Zuständigkeit für die Erlassung einer Einstweiligen Verfügung (keine Analogie zu § 387 Abs 1 EO).« Einordnung: Der Zustellantrag ist für `Verfuegungsgericht387.zustaendig387` kein anhängiger Prozess (Stand vor Einleitung); keine eigene Funktion.
* OGH **RS0050315** (`ECLI:AT:OGH0002:1995:RS0050315`): zur Anmerkung, siehe `Anfechtungsbefugnis443`. **RS0050710** und **RS0050774** (Verpflichtungs- und Verfügungsgeschäft, Fristbeginn mit der Verbücherung): Gegenstand der Anfechtungsgründe, nicht dieses Moduls; der Tag der Rechtshandlung ist Eingabe.

## Spannungen

### Anfechtungsfrist: zurückgerechneter Zeitraum oder Klagefrist
**Art:** Höchstgericht

**Wortlaut:** § 439 Z 1 EO spricht von Handlungen, die der Schuldner ‚in den letzten zehn Jahren vor der Anfechtung‘ vorgenommen hat (entsprechend Z 2 bis 4 und § 440 EO mit zwei Jahren bzw. einem Jahr), § 444 vom ‚Ablauf der Anfechtungsfrist‘ (`NOR40233974`).

**Rechtsprechung:** OGH RS0050744 (zur AnfO): in Wahrheit Klagefristen, die der Hemmung und Unterbrechung wie bei der Verjährung unterliegen.

**Modell:** Das Modell folgt der Rechtsprechung: `innerhalb444` rechnet vorwärts ab der Handlung, und ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (OGH 7 Ob 718/87, Hilfsbegründung zur AnfO; `freier_tag_444`). Die Regel ist die der materiellen Fristen (`Regel.zivilrecht`, § 903 Satz 3 ABGB mit Art 5 EuFrÜb, wie `Fristart78.Art78.materiell`); am Karfreitag bleibt das Ende offen. Gegenlesart nach dem Wortlaut: Die Jahre sind von der Anfechtung zurückzurechnen, dann rückte nichts, denn Art 5 EuFrÜb gilt nicht für zurückgerechnete Fristen (Art 1 Abs 1). Diese Lesart rechnet `rueckgerechnet444` zum Vergleich: Handlung am 8. Dezember 2025, Anfechtung am 9. Dezember 2026 ergibt im Modell `ja`, zurückgerechnet `nein` (`rueckgerechnet_anders_444`). § 126 Abs 2 ZPO gilt nicht: Die Anfechtungsfrist ist keine Verfahrensfrist.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚noch nicht vollstreckbar‘ (§ 444 Abs 1 Satz 1):** Zu welchem Zeitpunkt, sagt der Text nicht (Kenntnis, Mitteilung oder Ablauf). War die Forderung schon vor der Kenntnis vollstreckbar, hemmt nichts; wurde sie es ab der Kenntnis, aber bis zum Ablauf, gibt das Modell offen (`vollstreckbarkeit444`, `vollstreckbar_ab_kenntnis_444`).
* **Handlung und Anfechtung am selben Tag** sowie **Kenntnis und Zustellung am selben Tag:** die Reihenfolge ist offen (`selber_tag_444`, `hemmung_beispiele_444`).
* **‚gerichtlich‘ (§ 444 Abs 1 Z 3) und ‚Bezirksgericht‘ (Abs 2 Satz 1):** Ob die Zustellung durch ein anderes als ein mit bürgerlichen Rechtssachen befasstes Bezirksgericht genügt, sagt der Text nicht (offen, `zustellweg_beispiele_444`).

## Befunde

* **Die Hemmung verkürzt nie (`hemmung_erhaelt_ja_444`):** Ist die Handlung ohne Hemmung innerhalb der Frist, bleibt sie es mit jeder Lage der Hemmung.
* **Z 3 gilt in beiden Fällen (`ohne_mitteilung_keine_hemmung_444`, `ohne_klage_keine_hemmung_444`):** Ohne Mitteilung oder ohne Klage gegen den Schuldner zählt nur die ungehemmte Frist.
* **Freier Tag am Ende (`freier_tag_444`):** Fällt das Ende auf den 8. Dezember, einen Samstag oder einen Sonntag, kann noch am nächsten Werktag angefochten werden; bei einem Ende am Karfreitag ist das offen.
* **Bis zum letzten Tag (`am_letzten_tag_444`):** Für alle Zeiträume ist eine Anfechtung am Tag gleicher Zahl innerhalb der Frist.

**Annahmen:**

* Ein Jahr und sechs Monate zählen als Tag gleicher Zahl mit Klemmung zum Monatsletzten (`Datum.plusJahre`, `Datum.plusMonate`, § 902 Abs 2 ABGB).
* ‚Ende des sechsten Monats seit‘ ist der Tag gleicher Zahl sechs Monate nach dem Eintritt der Vollstreckbarkeit.
* Für ein Fristende vor dem Jahr 2000 rechnet das Modell den freien Tag nicht (die Regeln zum freien Tag sind davor nicht belegt); die vier Tage nach dem rechnerischen Ende sind dann offen, jeder spätere Tag ist zu spät (`verschiebung_ab_2000_444`, `Grundlagen.MaterielleFrist`). Bei Rechtshandlungen, auf die § 444 anzuwenden ist (§ 502 Abs 8), kommt das nicht vor.
* Ohne Vortrag einer Hemmung (keine Lage) rechnet `innerhalb444` die ungehemmte Frist.
* Unmögliche Eingaben ergeben none: Kenntnis vor der Rechtshandlung, Zustellung vor der Kenntnis.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026), nach der Umstellung auf OGH 7 Ob 718/87 für die sechs geänderten Definitionen (`bisEnde444`, `vollstreckbarkeit444`, `mitteilungWirksam444`, `hemmungGilt444`, `inHemmung444`, `innerhalb444`): 49 Mutanten, 43 gültig, alle getötet, 6 ungültig. Zwei Handmutanten zur Regel in `bisEnde444` (§ 126 Abs 2 ZPO, keine Verschiebung) getötet, beide durch `freier_tag_444`. Die übrigen Definitionen sind unverändert und im ersten Lauf geprüft; dort überlebte nur ein gleichwertiger Mutant in `klageErfuellt444` (vertauschte Argumente der kommutativen Verknüpfung). Von Hand getötet: `ende444`, `zustellungWieKlage444`, `mitteilungWirkt444`. Nach dem Review: `rueckgerechnet444` 11 Mutanten, alle gültig und getötet. Nach der Änderung für ein Ende vor 2000: `bisEnde444` 8 Mutanten, 7 gültig, 7 getötet, 1 ungültig; vier Handmutanten zur Grenze (1999, 2001, `nein` statt offen, ohne Grenze) getötet. Seither rechnet `bisEnde444` mit `Grundlagen.MaterielleFrist.inFrist`: zwei Handmutanten (ohne Verschiebung, ohne Grenze 2000) getötet; die Grenze selbst ist dort geprüft (10 Handmutanten, alle getötet).

## Nicht modelliert

* Die analoge Hemmung und Unterbrechung nach §§ 1494 ff ABGB außerhalb des § 444 und der Klage (RS0050744), die Heilung eines Zustellmangels (§ 7 ZustG), die Zustellung im Ausland (§ 106 Abs 2 ZPO), die Feststellung der Kenntnis und was ‚gehörig fortsetzt‘ (Wertung).
* Die Zeiträume selbst stehen in §§ 439 und 440 und werden dort markiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 444 EO, OGH RS0050744, 7 Ob 718/87, RS0114352, RS0105092, RS0050314 | `hemmung_erhaelt_ja_444`, `ohne_mitteilung_keine_hemmung_444`, `vollstreckbar_ab_kenntnis_444`, `freier_tag_444`, `am_letzten_tag_444`

namespace AustrianLawLean.EO.Anfechtungsfrist444

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsart)

/-! ## Die Zeiträume -/

/-- Die drei Zeiträume ‚in den letzten … vor der Anfechtung‘ (§§ 439 und 440). -/
inductive Zeitraum439 where
  /-- Zehn Jahre (§ 439 Z 1). -/
  | zehnJahre
  /-- Zwei Jahre (§ 439 Z 2 und 3, § 440). -/
  | zweiJahre
  /-- Ein Jahr (§ 439 Z 4). -/
  | einJahr
  deriving DecidableEq, Repr

/-- Die Zahl der Jahre eines Zeitraums. -/
def Zeitraum439.jahre : Zeitraum439 → Nat
  | .zehnJahre => 10
  | .zweiJahre => 2
  | .einJahr => 1

/-- Der letzte Tag, an dem noch angefochten werden kann, ohne Hemmung und ohne Verschiebung: der Tag gleicher Zahl so viele Jahre
    nach der Rechtshandlung (§ 902 Abs 2 ABGB). -/
def ende444 (z : Zeitraum439) (handlung : KalenderTag) : Datum := handlung.val.plusJahre z.jahre

/-- Liegt der Tag nicht nach dem Fristende? Die Anfechtungsfrist ist eine materielle Frist: Ein Ende an einem Samstag, Sonntag oder
    Feiertag rückt auf den nächsten Werktag (OGH 7 Ob 718/87 in einer Hilfsbegründung zum Sonntag, § 903 Satz 3 ABGB; `Regel.zivilrecht`), am Karfreitag bleibt das offen. Endet die
    Frist rechnerisch vor dem Jahr 2000, ist die Verschiebung nicht gerechnet: die vier Tage danach sind offen, weiter kann sie nicht reichen; jeder spätere Tag `nein`
    (`Grundlagen.MaterielleFrist.inFrist`). -/
def bisEnde444 (k : Fristkalender) (ende d : Datum) : Wertung :=
  Grundlagen.MaterielleFrist.inFrist k ende d

/-- **Gegenlesart nach dem Wortlaut von § 439 (Rückrechnung), nur zum Vergleich:** Liegt die Handlung ‚in den letzten … vor der
    Anfechtung‘, wenn man vom Tag der Anfechtung zurückrechnet? Der Zeitraum beginnt am Tag gleicher Zahl so viele Jahre davor (fehlt er, am
    Monatsletzten) und rückt nicht. Ohne Hemmung; Handlung nach der Anfechtung `nein`, am selben Tag offen, wie in `innerhalb444`. Das Modell
    folgt dieser Lesart nicht (Spannung im Kopf). -/
def rueckgerechnet444 (z : Zeitraum439) (handlung anfechtung : KalenderTag) : Wertung :=
  let jahr := anfechtung.val.jahr - z.jahre
  let monat := anfechtung.val.monat
  let beginn : Datum := ⟨jahr, monat, min anfechtung.val.tag (Datum.tageImMonat jahr monat)⟩
  if Datum.lt anfechtung.val handlung.val then .nein
  else if anfechtung.val = handlung.val then .offen
  else if Datum.le beginn handlung.val then .ja
  else .nein

/-! ## Die Hemmung (§ 444) -/

/-- Die Klage gegen den Schuldner nach Kenntnis (§ 444 Abs 1 Z 1 und 2). -/
inductive Klage444 where
  /-- Die Klage war schon anhängig und das Verfahren wird gehörig fortgesetzt (Wertung). -/
  | anhaengig (gehoerig : Wertung)
  /-- Der Gläubiger klagt neu: unverzüglich (Wertung, ab Kenntnis, RS0105092) und setzt gehörig fort (Wertung). -/
  | neu (unverzueglich gehoerig : Wertung)
  /-- Keine Klage gegen den Schuldner. -/
  | keine
  deriving DecidableEq, Repr

/-- Erfüllt die Klage Z 1 oder Z 2?
    * @key p444/abs1/z1
    * @key p444/abs1/z2 -/
def klageErfuellt444 : Klage444 → Wertung
  | .anhaengig g => g
  | .neu u g => Wertung.und u g
  | .keine => .nein

/-- Wer den Schriftsatz zustellt. -/
inductive Zustellweg444 where
  /-- Ein Gericht: seine Art und ob es mit bürgerlichen Rechtssachen befasst ist (Wertung). -/
  | gericht (art : Gerichtsart) (befasst : Wertung)
  /-- Ein Notar. -/
  | notar
  /-- Auf anderem Weg (etwa durch die Partei). -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 444 Abs 1 Z 3, Abs 2 Satz 1:** Ist der Schriftsatz ‚gerichtlich oder notariell‘ zugestellt? Ein mit bürgerlichen Rechtssachen
    befasstes Bezirksgericht und der Notar `ja`; ein anderes Gericht offen (Abs 2 nennt das Bezirksgericht); anderes `nein`.
    * @key p444/abs2/satz1 -/
def zustellweg444 : Zustellweg444 → Wertung
  | .gericht .bezirksgericht .ja => .ja
  | .gericht _ _ => .offen
  | .notar => .ja
  | .sonst => .nein

/-- Die Form der Zustellung. -/
inductive Zustellform444 where
  /-- Mit Zustellnachweis an die Person selbst. -/
  | mitNachweis
  /-- Mit Zustellnachweis an einen Ersatzempfänger. -/
  | mitNachweisErsatzempfaenger
  /-- Ohne Zustellnachweis. -/
  | ohneNachweis
  deriving DecidableEq, Repr

/-- **§ 444 Abs 2 Satz 2 mit § 106 Abs 1 ZPO:** Entspricht die Form den Vorschriften über die Zustellung von Klagen? Mit Zustellnachweis,
    auch an einen Ersatzempfänger, `besteht`; ohne Nachweis `ausgeschlossen`.
    * @key p444/abs2/satz2 -/
def zustellungWieKlage444 : Zustellform444 → Ausgang
  | .mitNachweis => .besteht
  | .mitNachweisErsatzempfaenger => .besteht
  | .ohneNachweis => .ausgeschlossen

/-- Wem der Schriftsatz zugestellt wird. -/
inductive Empfaenger444 where
  /-- Demjenigen, dem gegenüber die Rechtshandlung vorgenommen worden ist. -/
  | handlungsgegner
  /-- Dessen Erben. -/
  | erbe
  /-- Demjenigen, gegen den die Anfechtung stattfinden soll, etwa ein Rechtsnachfolger (Abs 3). -/
  | anfechtungsgegner
  /-- Dem Schuldner. -/
  | schuldner
  /-- Jemand anderem. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 444 Abs 1 Z 3, Abs 3:** Ist der Empfänger tauglich? Der Handlungsgegner, sein Erbe und derjenige, gegen den angefochten werden
    soll (Abs 3).
    * @key p444/abs3 -/
def empfaengerTaugt444 : Empfaenger444 → Wertung
  | .handlungsgegner => .ja
  | .erbe => .ja
  | .anfechtungsgegner => .ja
  | .schuldner => .nein
  | .sonstiger => .nein

/-- Die Mitteilung der Anfechtungsabsicht (§ 444 Abs 1 Z 3). -/
structure Mitteilung444 where
  /-- Der Tag der Zustellung (nicht des Einlangens, RS0114352). -/
  zugestellt : KalenderTag
  /-- Wer zustellt. -/
  weg : Zustellweg444
  /-- Die Form der Zustellung. -/
  form : Zustellform444
  /-- Der Empfänger. -/
  an : Empfaenger444

/-- Die Lage, aus der der Gläubiger die Hemmung ableitet. -/
structure Lage444 where
  /-- Wann die Forderung fällig wurde. -/
  faellig : KalenderTag
  /-- Wann sie vollstreckbar wurde; `none`: noch nicht. -/
  vollstreckbar : Option KalenderTag
  /-- Wann der Gläubiger von der Rechtshandlung erfahren hat (RS0123364). -/
  kenntnis : KalenderTag
  /-- Die Klage gegen den Schuldner. -/
  klage : Klage444
  /-- Die Mitteilung; `none`: keine. -/
  mitteilung : Option Mitteilung444

/-- Das Ende der Hemmung: das Ende des sechsten Monats seit dem Eintritt der Vollstreckbarkeit.
    * @key p444/abs1/satz1 -/
def hemmungsEnde444 (vollstreckbar : KalenderTag) : Datum := vollstreckbar.val.plusMonate 6

/-- **§ 444 Abs 1 Satz 1 (‚noch nicht vollstreckbar‘):** War die Forderung noch nicht vollstreckbar? Nie vollstreckbar `ja`; schon vor der
    Kenntnis von der Rechtshandlung `nein`; ab der Kenntnis bis zum Ablauf offen, gleich ob vor oder nach der Mitteilung (den
    Bezugszeitpunkt nennt der Text nicht); erst nach dem Ablauf `ja`. -/
def vollstreckbarkeit444 (k : Fristkalender) (ende : Datum) (kenntnis : KalenderTag) (vollstreckbar : Option KalenderTag) :
    Wertung :=
  match vollstreckbar with
  | none => .ja
  | some v =>
    if Datum.lt v.val kenntnis.val then .nein
    else match bisEnde444 k ende v.val with
      | .nein => .ja
      | _ => .offen

/-- **§ 444 Abs 1 Z 3, Abs 2 und 3:** Ist die Mitteilung wirksam: auf tauglichem Weg, in der Form der Klagezustellung (sonst offen,
    Heilung nicht modelliert), an einen tauglichen Empfänger, vor dem Ablauf der Frist, und war die Forderung noch nicht
    vollstreckbar (`vollstreckbarkeit444`)? Gleichentags mit der Kenntnis offen.
    * @key p444/abs1/z3 -/
def mitteilungWirksam444 (k : Fristkalender) (ende : Datum) (kenntnis : KalenderTag) (vollstreckbar : Option KalenderTag)
    (m : Mitteilung444) : Wertung :=
  Wertung.und (zustellweg444 m.weg)
    (Wertung.und (if zustellungWieKlage444 m.form = .besteht then .ja else .offen)
      (Wertung.und (empfaengerTaugt444 m.an)
        (Wertung.und (bisEnde444 k ende m.zugestellt.val)
          (Wertung.und (vollstreckbarkeit444 k ende kenntnis vollstreckbar)
            (if m.zugestellt.val = kenntnis.val then .offen else .ja)))))

/-- **§ 444 Abs 1 (Voraussetzungen):** Fällig vor dem Ablauf, die Klage nach Z 1 oder 2 und in beiden Fällen die Mitteilung nach Z 3.
    * @key p444/abs1/satz1 -/
def hemmungGilt444 (k : Fristkalender) (ende : Datum) (l : Lage444) : Wertung :=
  match l.mitteilung with
  | none => .nein
  | some m =>
    Wertung.und (bisEnde444 k ende l.faellig.val)
      (Wertung.und (klageErfuellt444 l.klage) (mitteilungWirksam444 k ende l.kenntnis l.vollstreckbar m))

/-- Liegt der Tag im gehemmten Zeitraum? Ohne Vollstreckbarkeit läuft die Frist nicht ab (`ja`), sonst bis zum Ende der Hemmung. -/
def inHemmung444 (k : Fristkalender) (vollstreckbar : Option KalenderTag) (d : Datum) : Wertung :=
  match vollstreckbar with
  | none => .ja
  | some v => bisEnde444 k (hemmungsEnde444 v) d

/-- Sind die Tage der Lage möglich: Kenntnis nicht vor der Handlung, Zustellung nicht vor der Kenntnis? -/
def moeglich444 (handlung : KalenderTag) (l : Lage444) : Bool :=
  Datum.le handlung.val l.kenntnis.val &&
    (match l.mitteilung with
     | none => true
     | some m => Datum.le l.kenntnis.val m.zugestellt.val)

/-- **Der Fristbaustein:** Ist die Handlung ‚in den letzten … vor der Anfechtung‘ vorgenommen, auch mit der Hemmung des § 444?
    Handlung nach der Anfechtung `nein`, am selben Tag offen (Reihenfolge); sonst die ungehemmte Frist oder (nie verkürzend) die
    gehemmte. Unmögliche Lage: `none`. Reine Zeitrechnung: ob § 444 für die Handlung gilt (§ 502 Abs 8), ist
    hier nicht geprüft.
    * @key p444/abs1/satz1 -/
def innerhalb444 (k : Fristkalender) (z : Zeitraum439) (handlung anfechtung : KalenderTag) (hemmung : Option Lage444) :
    Option Wertung :=
  if Datum.lt anfechtung.val handlung.val then some .nein
  else if anfechtung.val = handlung.val then some .offen
  else
    let ende := ende444 z handlung
    let ohne := bisEnde444 k ende anfechtung.val
    match hemmung with
    | none => some ohne
    | some l =>
      if moeglich444 handlung l then
        some (Wertung.oder ohne
          (Wertung.und (hemmungGilt444 k ende l) (inHemmung444 k l.vollstreckbar anfechtung.val)))
      else none

/-! ## Wirkung der Mitteilung -/

/-- Für wen die Frage gestellt wird. -/
inductive Person444 where
  | glaeubiger
  | rechtsnachfolgerDesGlaeubigers
  | masseverwalter
  | andererGlaeubiger
  deriving DecidableEq, Repr

/-- **RS0050314 (zu § 9 AnfO):** Wirkt die Mitteilung zugunsten dieser Person? Nur für den Gläubiger, seine Rechtsnachfolger und den
    Masseverwalter. -/
def mitteilungWirkt444 : Person444 → Ausgang
  | .glaeubiger => .besteht
  | .rechtsnachfolgerDesGlaeubigers => .besteht
  | .masseverwalter => .besteht
  | .andererGlaeubiger => .ausgeschlossen

/-! ## Sätze -/

/-- Ein Jahr, zwei Jahre, zehn Jahre: letzter Tag und erster Tag danach, ohne freien Tag; auch die Handlung am 29. Februar. Zehn Jahre ab dem
    ersten Tag, für den § 444 gilt (1. Juli 2021, § 502 Abs 8). -/
theorem grenzen_444 :
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2026 3 10) none = some .ja ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2026 3 11) none = some .nein ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) none = some .ja ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 3 10) (kt 2026 3 11) none = some .nein ∧
    innerhalb444 kalender2026 .zehnJahre (kt 2021 7 1) (kt 2031 7 1) none = some .ja ∧
    innerhalb444 kalender2026 .zehnJahre (kt 2021 7 1) (kt 2031 7 2) none = some .nein ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 2 29) (kt 2026 2 28) none = some .ja := by decide

/-- Der Endtag auf dem 8. Dezember (Mariä Empfängnis), auf einem Sonntag (wie in OGH 7 Ob 718/87) und auf einem Samstag (28. Februar
    nach einer Handlung am 29. Februar): am nächsten Werktag `ja`, danach `nein`. Ein Ende am Karfreitag, 3. April 2026: am Dienstag nach
    Ostern, 7. April, offen, danach `nein`. -/
theorem freier_tag_444 :
    innerhalb444 kalender2026 .einJahr (kt 2025 12 8) (kt 2026 12 9) none = some .ja ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 12 8) (kt 2026 12 10) none = some .nein ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 11 15) (kt 2026 11 16) none = some .ja ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 11 15) (kt 2026 11 17) none = some .nein ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 2 29) (kt 2026 3 2) none = some .ja ∧
    innerhalb444 kalender2026 .zweiJahre (kt 2024 2 29) (kt 2026 3 3) none = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 4 3) (kt 2026 4 7) none = some .offen ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 4 3) (kt 2026 4 8) none = some .nein := by decide

/-- **Vorwärts mit Verschiebung gegen Rückrechnung (§ 439 Z 4):** Handlung am 8. Dezember 2025. Anfechtung am Feiertag, 8. Dezember 2026: in
    beiden Lesarten `ja`. Anfechtung am 9. Dezember 2026: im Modell `ja` (das Ende rückt vom Feiertag), zurückgerechnet `nein` (das Jahr beginnt
    am 9. Dezember 2025). Ohne freien Tag am Ende ergeben beide dasselbe, auch bei zwei und zehn Jahren und bei einer Anfechtung am 29. Februar;
    Handlung am Tag der Anfechtung offen, danach `nein`. -/
theorem rueckgerechnet_anders_444 :
    innerhalb444 kalender2026 .einJahr (kt 2025 12 8) (kt 2026 12 8) none = some .ja ∧
    rueckgerechnet444 .einJahr (kt 2025 12 8) (kt 2026 12 8) = .ja ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 12 8) (kt 2026 12 9) none = some .ja ∧
    rueckgerechnet444 .einJahr (kt 2025 12 8) (kt 2026 12 9) = .nein ∧
    rueckgerechnet444 .zweiJahre (kt 2024 3 10) (kt 2026 3 10) = .ja ∧
    rueckgerechnet444 .zweiJahre (kt 2024 3 10) (kt 2026 3 11) = .nein ∧
    rueckgerechnet444 .zehnJahre (kt 2021 7 1) (kt 2031 7 1) = .ja ∧
    rueckgerechnet444 .zehnJahre (kt 2021 7 1) (kt 2031 7 2) = .nein ∧
    rueckgerechnet444 .einJahr (kt 2027 2 28) (kt 2028 2 29) = .ja ∧
    rueckgerechnet444 .einJahr (kt 2027 2 27) (kt 2028 2 29) = .nein ∧
    rueckgerechnet444 .einJahr (kt 2026 3 10) (kt 2026 3 10) = .offen ∧
    rueckgerechnet444 .einJahr (kt 2026 3 10) (kt 2026 3 9) = .nein := by decide

/-- Vor, am und nach dem Tag der Rechtshandlung: nach der Anfechtung vorgenommen `nein`, am selben Tag offen. -/
theorem selber_tag_444 :
    innerhalb444 kalender2026 .einJahr (kt 2026 3 10) (kt 2026 3 9) none = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2026 3 10) (kt 2026 3 10) none = some .offen ∧
    innerhalb444 kalender2026 .einJahr (kt 2026 3 10) (kt 2026 3 11) none = some .ja := by decide

/-- **Bis zum letzten Tag:** Für alle Zeiträume und Kalender ist ein Anfechtungstag nach der Handlung und nicht nach dem Ende
    innerhalb der Frist. -/
theorem am_letzten_tag_444 (k : Fristkalender) (z : Zeitraum439) (handlung anfechtung : KalenderTag)
    (hnach : Datum.lt anfechtung.val handlung.val = false) (hne : anfechtung.val ≠ handlung.val)
    (hle : Datum.le anfechtung.val (ende444 z handlung) = true) :
    innerhalb444 k z handlung anfechtung none = some .ja := by
  simp [innerhalb444, bisEnde444, Grundlagen.MaterielleFrist.inFrist, hnach, hne, hle]

/-- **Die Hemmung verkürzt nie:** Ist die Handlung ohne Hemmung innerhalb, so auch mit jeder möglichen Lage. -/
theorem hemmung_erhaelt_ja_444 (k : Fristkalender) (z : Zeitraum439) (handlung anfechtung : KalenderTag)
    (l : Lage444) (w : Wertung) (h : innerhalb444 k z handlung anfechtung none = some .ja)
    (hw : innerhalb444 k z handlung anfechtung (some l) = some w) : w = .ja := by
  unfold innerhalb444 at h hw
  by_cases h1 : Datum.lt anfechtung.val handlung.val = true
  · simp [h1] at h
  · by_cases h2 : anfechtung.val = handlung.val
    · simp [h2, Datum.lt] at h
    · simp [h1, h2] at h hw
      obtain ⟨_, hw⟩ := hw
      rw [h] at hw
      exact hw.symm

/-- **Z 3 gilt in beiden Fällen:** Ohne Mitteilung ergibt jede mögliche Lage dasselbe wie keine. -/
theorem ohne_mitteilung_keine_hemmung_444 (k : Fristkalender) (z : Zeitraum439) (handlung anfechtung : KalenderTag)
    (f : KalenderTag) (v : Option KalenderTag) (ke : KalenderTag) (kl : Klage444)
    (hm : moeglich444 handlung ⟨f, v, ke, kl, none⟩ = true) :
    innerhalb444 k z handlung anfechtung (some ⟨f, v, ke, kl, none⟩) = innerhalb444 k z handlung anfechtung none := by
  unfold innerhalb444
  split
  · rfl
  · split
    · rfl
    · simp only [hm, hemmungGilt444, ite_true]
      cases bisEnde444 k (ende444 z handlung) anfechtung.val <;> rfl

/-- **Ohne Klage gegen den Schuldner keine Hemmung.** -/
theorem ohne_klage_keine_hemmung_444 (k : Fristkalender) (ende : Datum) (f : KalenderTag) (v : Option KalenderTag)
    (ke : KalenderTag) (m : Option Mitteilung444) : hemmungGilt444 k ende ⟨f, v, ke, .keine, m⟩ = .nein := by
  unfold hemmungGilt444
  cases m with
  | none => rfl
  | some m =>
    simp only [klageErfuellt444]
    cases bisEnde444 k ende f.val <;> rfl

/-- Die Lage der Beispiele: Handlung am 10. März 2025, Forderung fällig am 1. Juni 2025, Kenntnis am 1. September 2025, neue Klage,
    Mitteilung am angegebenen Tag an den angegebenen Empfänger. -/
def beispielLage444 (v : Option KalenderTag) (zugestellt : KalenderTag) (an : Empfaenger444) (kl : Klage444) : Lage444 :=
  ⟨kt 2025 6 1, v, kt 2025 9 1, kl, some ⟨zugestellt, .gericht .bezirksgericht .ja, .mitNachweis, an⟩⟩

/-- Die ungehemmte Jahresfrist endet am 10. März 2026. Noch nicht vollstreckbar: die Frist läuft nicht ab. Vollstreckbar am 10. April
    2026: rechnerisch bis 10. Oktober 2026 (Samstag), verschoben bis Montag, 12. Oktober. Zustellung nach Fristablauf, an den
    Schuldner oder ohne Klage hemmt nicht; am Tag der Kenntnis offen; vor der Kenntnis unmöglich. Vollstreckbar zwischen Kenntnis und
    Zustellung: offen, soweit die Hemmung bis zum Tag der Anfechtung reichen würde. -/
theorem hemmung_beispiele_444 :
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .ja .ja))) = some .ja ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2026 10 10)
      (some (beispielLage444 (some (kt 2026 4 10)) (kt 2026 3 10) .erbe (.anhaengig .ja))) = some .ja ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2026 10 12)
      (some (beispielLage444 (some (kt 2026 4 10)) (kt 2026 3 10) .anfechtungsgegner (.anhaengig .ja))) = some .ja ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2026 10 13)
      (some (beispielLage444 (some (kt 2026 4 10)) (kt 2026 3 10) .erbe (.anhaengig .ja))) = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2026 3 11) .handlungsgegner (.neu .ja .ja))) = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 10 1) .schuldner (.neu .ja .ja))) = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 10 1) .sonstiger (.neu .ja .ja))) = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .nein .ja))) = some .nein ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .ja .offen))) = some .offen ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 9 1) .handlungsgegner (.neu .ja .ja))) = some .offen ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 8 31) .handlungsgegner (.neu .ja .ja))) = none ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 3 10) (kt 2026 3 13)
      (some (beispielLage444 (some (kt 2025 9 15)) (kt 2025 10 1) .handlungsgegner (.neu .ja .ja))) = some .offen ∧
    innerhalb444 kalender2026 .einJahr (kt 2025 9 2) (kt 2027 1 1)
      (some (beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .ja .ja))) = none := by decide

/-- Die Grenze der Verschiebung: Endet die Frist rechnerisch vor 2000, sind die vier Tage danach offen, auch im nächsten Jahr, und jeder
    spätere Tag ist `nein`. Der 31. Dezember 1995 war ein Sonntag, die Frist lief also erst am 2. Jänner 1996 ab. Endet sie 2000, wird gerechnet. -/
theorem verschiebung_ab_2000_444 :
    bisEnde444 kalender2026 ⟨1999, 3, 1⟩ ⟨1999, 4, 1⟩ = .nein ∧
    bisEnde444 kalender2026 ⟨1999, 3, 1⟩ ⟨1999, 3, 5⟩ = .offen ∧
    bisEnde444 kalender2026 ⟨1999, 3, 1⟩ ⟨1999, 3, 6⟩ = .nein ∧
    bisEnde444 kalender2026 ⟨1999, 3, 1⟩ ⟨1999, 3, 1⟩ = .ja ∧
    bisEnde444 kalender2026 ⟨1995, 12, 31⟩ ⟨1996, 1, 2⟩ = .offen ∧
    bisEnde444 kalender2026 ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .offen ∧
    bisEnde444 kalender2026 ⟨2000, 3, 1⟩ ⟨2000, 4, 3⟩ = .nein := by decide

/-- Möglich ist die Kenntnis schon am Tag der Handlung; eine Lage ohne Mitteilung ist ebenfalls möglich. -/
theorem moegliche_lage_444 :
    moeglich444 (kt 2025 9 1) (beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .ja .ja)) = true ∧
    moeglich444 (kt 2025 3 10) { beispielLage444 none (kt 2025 10 1) .erbe .keine with mitteilung := none } = true := by decide

/-- **Vollstreckbar ab der Kenntnis (§ 444 Abs 1 Satz 1):** Bis zum Ablauf ist die Frage immer offen, vor der Kenntnis immer `nein`; der Tag der
    Mitteilung ändert daran nichts. -/
theorem vollstreckbar_ab_kenntnis_444 (k : Fristkalender) (ende : Datum) (kenntnis v : KalenderTag) :
    (Datum.lt v.val kenntnis.val = true → vollstreckbarkeit444 k ende kenntnis (some v) = .nein) ∧
    (Datum.lt v.val kenntnis.val = false → Datum.le v.val ende = true → vollstreckbarkeit444 k ende kenntnis (some v) = .offen) := by
  constructor
  · intro h; simp [vollstreckbarkeit444, h]
  · intro h he; simp [vollstreckbarkeit444, bisEnde444, Grundlagen.MaterielleFrist.inFrist, h, he]

/-- Kenntnis am 1. September 2025, Ablauf am 10. März 2026: Vollstreckbarkeit vor der Kenntnis, am Tag, danach, am letzten Tag und nach dem
    Ablauf; fällig erst nach dem Ablauf hemmt nicht. -/
theorem vollstreckbarkeit_beispiele_444 :
    vollstreckbarkeit444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) (some (kt 2025 8 31)) = .nein ∧
    vollstreckbarkeit444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) (some (kt 2025 9 1)) = .offen ∧
    vollstreckbarkeit444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) (some (kt 2025 9 30)) = .offen ∧
    vollstreckbarkeit444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) (some (kt 2026 3 10)) = .offen ∧
    vollstreckbarkeit444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) (some (kt 2026 3 11)) = .ja ∧
    vollstreckbarkeit444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) none = .ja ∧
    hemmungGilt444 kalender2026 ⟨2026, 3, 10⟩
      { beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .ja .ja) with faellig := kt 2026 3 11 } = .nein ∧
    hemmungGilt444 kalender2026 ⟨2026, 3, 10⟩
      { beispielLage444 none (kt 2025 10 1) .handlungsgegner (.neu .ja .ja) with faellig := kt 2026 3 10 } = .ja := by decide

/-- Ende der Hemmung sechs Monate später, mit Monatsende. -/
theorem hemmungsEnde_beispiele_444 :
    hemmungsEnde444 (kt 2026 8 31) = ⟨2027, 2, 28⟩ ∧ hemmungsEnde444 (kt 2026 4 10) = ⟨2026, 10, 10⟩ := by decide

/-- Weg, Form und Empfänger der Zustellung. -/
theorem zustellweg_beispiele_444 :
    zustellweg444 (.gericht .bezirksgericht .ja) = .ja ∧ zustellweg444 (.gericht .bezirksgericht .nein) = .offen ∧
    zustellweg444 (.gericht .gerichtshofErsterInstanz .ja) = .offen ∧ zustellweg444 .notar = .ja ∧ zustellweg444 .sonst = .nein ∧
    zustellungWieKlage444 .mitNachweis = .besteht ∧ zustellungWieKlage444 .mitNachweisErsatzempfaenger = .besteht ∧
    zustellungWieKlage444 .ohneNachweis = .ausgeschlossen ∧
    mitteilungWirksam444 kalender2026 ⟨2026, 3, 10⟩ (kt 2025 9 1) none ⟨kt 2025 10 1, .notar, .ohneNachweis, .erbe⟩ = .offen := by
  decide

/-- Wirkung der Mitteilung (RS0050314). -/
theorem mitteilungWirkt_beispiele_444 :
    mitteilungWirkt444 .glaeubiger = .besteht ∧ mitteilungWirkt444 .rechtsnachfolgerDesGlaeubigers = .besteht ∧
    mitteilungWirkt444 .masseverwalter = .besteht ∧ mitteilungWirkt444 .andererGlaeubiger = .ausgeschlossen := by decide

end AustrianLawLean.EO.Anfechtungsfrist444

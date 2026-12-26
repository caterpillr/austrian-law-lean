import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen

/-!
# Obliegenheiten und Leistungsfreiheit (§§ 6, 61 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 4. Dezember 2026, CC BY 4.0. VersVG § 6 (`NOR40138451`), § 61
(`NOR12026480`).

Zitate:
* **§ 6 Abs 1 VersVG:** „Ist im Vertrag bestimmt, daß bei Verletzung einer Obliegenheit, die vor dem
  Eintritt des Versicherungsfalles dem Versicherer gegenüber zu erfüllen ist, der Versicherer von der
  Verpflichtung zur Leistung frei sein soll, so tritt die vereinbarte Rechtsfolge nicht ein, wenn die
  Verletzung als eine unverschuldete anzusehen ist. Der Versicherer kann den Vertrag innerhalb eines
  Monates, nachdem er von der Verletzung Kenntnis erlangt hat, ohne Einhaltung einer Kündigungsfrist
  kündigen, es sei denn, daß die Verletzung als eine unverschuldete anzusehen ist. Kündigt der
  Versicherer innerhalb eines Monates nicht, so kann er sich auf die vereinbarte Leistungsfreiheit nicht
  berufen.“
* **§ 6 Abs 1a VersVG:** „Bei der Verletzung einer Obliegenheit, die die dem Versicherungsvertrag
  zugrundeliegende Äquivalenz zwischen Risiko und Prämie aufrechterhalten soll, tritt die vereinbarte
  Leistungsfreiheit außerdem nur in dem Verhältnis ein, in dem die vereinbarte hinter der für das höhere
  Risiko tarifmäßig vorgesehenen Prämie zurückbleibt. Bei der Verletzung von Obliegenheiten zu sonstigen
  bloßen Meldungen und Anzeigen, die keinen Einfluß auf die Beurteilung des Risikos durch den Versicherer
  haben, tritt Leistungsfreiheit nur ein, wenn die Obliegenheit vorsätzlich verletzt worden ist.“
* **§ 6 Abs 2 VersVG:** „Ist eine Obliegenheit verletzt, die vom Versicherungsnehmer zum Zweck der
  Verminderung der Gefahr oder der Verhütung einer Erhöhung der Gefahr dem Versicherer gegenüber -
  unabhängig von der Anwendbarkeit des Abs. 1a - zu erfüllen ist, so kann sich der Versicherer auf die
  vereinbarte Leistungsfreiheit nicht berufen, wenn die Verletzung keinen Einfluß auf den Eintritt des
  Versicherungsfalls oder soweit sie keinen Einfluß auf den Umfang der dem Versicherer obliegenden
  Leistung gehabt hat.“
* **§ 6 Abs 3 VersVG:** „Ist die Leistungsfreiheit für den Fall vereinbart, daß eine Obliegenheit
  verletzt wird, die nach dem Eintritt des Versicherungsfalles dem Versicherer gegenüber zu erfüllen ist,
  so tritt die vereinbarte Rechtsfolge nicht ein, wenn die Verletzung weder auf Vorsatz noch auf grober
  Fahrlässigkeit beruht. Wird die Obliegenheit nicht mit dem Vorsatz verletzt, die Leistungspflicht des
  Versicherers zu beeinflussen oder die Feststellung solcher Umstände zu beeinträchtigen, die erkennbar
  für die Leistungspflicht des Versicherers bedeutsam sind, so bleibt der Versicherer zur Leistung
  verpflichtet, soweit die Verletzung weder auf die Feststellung des Versicherungsfalls noch auf die
  Feststellung oder den Umfang der dem Versicherer obliegenden Leistung Einfluß gehabt hat.“
* **§ 6 Abs 4 VersVG:** „Eine Vereinbarung, nach welcher der Versicherer bei Verletzung einer Obliegenheit
  zum Rücktritt berechtigt sein soll, ist unwirksam.“
* **§ 6 Abs 5 VersVG:** „Der Versicherer kann aus der fahrlässigen Verletzung einer vereinbarten
  Obliegenheit Rechte nur ableiten, wenn dem Versicherungsnehmer vorher die Versicherungsbedingungen oder
  eine andere Urkunde zugegangen sind, in der die Obliegenheit mitgeteilt wird.“
* **§ 61 VersVG:** „Der Versicherer ist von der Verpflichtung zur Leistung frei, wenn der
  Versicherungsnehmer den Versicherungsfall vorsätzlich oder durch grobe Fahrlässigkeit herbeiführt.“

* **§ 96 Abs 1 VersVG** (`NOR12037690`): „Nach dem Eintritt eines Versicherungsfalles ist jeder Teil berechtigt, das
  Versicherungsverhältnis zu kündigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VersVG §6 Abs3 D" --gericht Justiz`:
* **RS0079993** (OGH, Rechtssatz zu § 6 Abs 3): »Der Versicherungsnehmer hat den Beweis der fehlenden
  Kausalität seiner Obliegenheitsverletzung strikte zu führen; es ist nicht etwa nur die
  Unwahrscheinlichkeit des ursächlichen Zusammenhanges darzutun.« Das Modell setzt das um, indem
  „kein Einfluss“ als feststehender Parameter (`einfluss = false`) eingeht; die Beweislast selbst ist
  nicht modelliert.
* **RS0086335** (OGH): Nach § 6 Abs 3 VersVG in der Fassung der VersVG-Nov 1994 steht dem Versicherungsnehmer auch bei »schlicht vorsätzlichen Obliegenheitsverletzungen« der
  Kausalitätsgegenbeweis offen (Modell: Vorsatz ohne Beeinflussungsvorsatz, `einfluss = false`).

* **Fristende am freien Tag** (Abfrage `ris.py judikatur "ABGB §903" --gericht Justiz`, 24. Dezember 2026, 19 Rechtssätze):
  OGH RS0017537 (`ECLI:AT:OGH0002:1992:RS0017537`): »§ 903 Satz 3 ABGB (in Verbindung mit Fristenablauf - HemmungsG BGBl 1961/37) bezieht sich gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art).«
  OGH RS0122645 (`ECLI:AT:OGH0002:2007:RS0122645`): »Zwar müssen Erklärungen innerhalb materiell-rechtlicher Fristen zugehen, sodass die Absendung im Gegensatz zu prozessualen Fristen nicht genügt.«
  Das Fristenablauf-Hemmungsgesetz BGBl 1961/37, auf das sich RS0017537 bezieht, ist seit 31. Dezember 2011 aufgehoben (laut `Grundlagen.Fristende`; das Gesetz
  selbst hier nicht gelesen). Für Fristenden bis 2011 erfasste es laut derselben Stelle den Karfreitag; das Modell lässt ihn auch dort `offen` (vorsichtiger als nötig).
  Gegenlinie OGH RS0017546 (zu § 38 Abs 1 VersVG, siehe `VersVG.Praemienverzug`): »§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.« Nach unserer Lesart ist sie durch die neuere Rechtsprechung
  (7 Ob 157/07z, 1 Ob 55/13i: alle materiellrechtlichen Fristen des Privatrechts) überholt; ausdrücklich aufgehoben wurde sie nicht.

**Ausnahme vom Kündigungszwang (Issue #23):** Nach **OGH RS0080523** besteht der Kündigungszwang des § 6 Abs 1 VersVG »nicht, wenn der Versicherer erst nach dem Schadensfall Kenntnis davon erlangt hat«, dass ein nicht mit der gehörigen Fahrerlaubnis ausgestatteter berechtigter Fahrer den Unfallwagen gelenkt hat. Der OGH wendet das auch auf andere Obliegenheiten an: **OGH 3. 6. 2009, 7 Ob 33/09t** (Schneedruck, Obliegenheit vor dem Schadensfall, (`ECLI:AT:OGH0002:2009:0070OB00033.09T.0603.000`) »Sachen, bei versicherten Gebäuden vor allem das Dachwerk, ordnungsgemäß in Stand zu halten«, vereinbarte Sicherheitsvorschrift) (`ECLI:AT:OGH0002:2009:0070OB00033.09T.0603.000`): »Im Übrigen besteht
der Kündigungszwang dann nicht, wenn der Versicherer erst nach dem Schadensfall Kenntnis von der
Obliegenheitsverletzung erlangt hat (RIS-Justiz RS0080523). Der Zweck der Kündigungsvorschrift wird
nämlich darin erblickt, dass der Versicherer ihm bekannte Obliegenheiten nicht ‚auf Eis legen‘ und
trotzdem Versicherungsprämien kassieren dürfe. Dieser Zweck ist bei erst nachträglicher Kenntnis der
Obliegenheitsverletzung für den betreffenden Versicherungsfall nicht gefährdet (7 Ob 60/87).« Ebenso
**OGH 17. 3. 2010, 7 Ob 25/10t** (Meldeobliegenheit): Die Kenntnis von der Verletzung könne „denklogisch
erst nach Schadenseintritt“ erlangt werden, „dies schließt aber nach ständiger Rechtsprechung jedenfalls
(etwa bei Verletzung vorvertraglicher Anzeigepflichten) den Kündigungszwang des § 6 Abs 1 VersVG aus“.
Eine Entscheidung zu einem fehlenden Sicherheitsschloss wurde nicht gefunden; die dauernde
Sicherheitsvorschrift in 7 Ob 33/09t ist aber dieselbe Art von Obliegenheit (Übertragung auf das
Schloss: **Analogie**).

## Spannungen

### Kein Kündigungszwang, wenn der Versicherer erst nach dem Versicherungsfall von der Verletzung erfährt
**Art:** Ergänzung

**Wortlaut:** § 6 Abs 1 Satz 2 und 3 VersVG: „Der Versicherer kann den Vertrag innerhalb eines Monates, nachdem er von der Verletzung Kenntnis erlangt hat, ohne Einhaltung einer Kündigungsfrist kündigen, es sei denn, daß die Verletzung als eine unverschuldete anzusehen ist. Kündigt der Versicherer innerhalb eines Monates nicht, so kann er sich auf die vereinbarte Leistungsfreiheit nicht berufen.“ (`NOR40138451`). Eine Ausnahme für späte Kenntnis steht nicht im Wortlaut.

**Rechtsprechung:** OGH RS0080523 (Rechtssatz, Entscheidungsdatum 3. 6. 2009, erste Entscheidung 7 Ob 51/67, https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJR_19670405_OGH0002_0070OB00051_6700000_001): „Der Kündigungszwang des § 6 Abs 1 VersVG, besteht dann nicht, wenn der Versicherer erst nach dem Schadensfall Kenntnis davon erlangt hat, dass ein nicht mit der gehörigen Fahrerlaubnis ausgestatteter berechtigter Fahrer den Unfallswagen gelenkt hat.“ OGH 3. 6. 2009, 7 Ob 33/09t (`JJT_20090603_OGH0002_0070OB00033_09T0000_000`): „Im Übrigen besteht der Kündigungszwang dann nicht, wenn der Versicherer erst nach dem Schadensfall Kenntnis von der Obliegenheitsverletzung erlangt hat (RIS-Justiz RS0080523 ). Der Zweck der Kündigungsvorschrift wird nämlich darin erblickt, dass der Versicherer ihm bekannte Obliegenheiten nicht „auf Eis legen“ und trotzdem Versicherungsprämien kassieren dürfe. Dieser Zweck ist bei erst nachträglicher Kenntnis der Obliegenheitsverletzung für den betreffenden Versicherungsfall nicht gefährdet ( 7 Ob 60/87 ).“ OGH 17. 3. 2010, 7 Ob 25/10t (`JJT_20100317_OGH0002_0070OB00025_10T0000_000`, Meldeobliegenheit nach dem Versicherungsfall, also nicht § 6 Abs 1; die Bemerkung steht im Anschluss daran): „Im Übrigen konnte der Kläger Kenntnis von der Verletzung der Meldeobliegenheit denklogisch erst nach Schadenseintritt erlangen; dies schließt aber nach ständiger Rechtsprechung jedenfalls (etwa bei Verletzung vorvertraglicher Anzeigepflichten) den Kündigungszwang des § 6 Abs 1 VersVG aus (RIS-Justiz RS0080523 ; vgl zuletzt 7 Ob 33/09t ).“

**Modell:** Das Modell folgt der Rechtsprechung: `Verletzung.kenntnisErstNachFall = true` nimmt den Kündigungszwang aus (`folge`), auch für andere Obliegenheiten als die im Rechtssatz genannte Fahrerlaubnis (so 7 Ob 33/09t, dort eine Sicherheitsvorschrift). Nach dem reinen Wortlaut wäre ohne Kündigung binnen eines Monats nie Leistungsfreiheit gegeben (`folgeWortlaut`, ignoriert `kenntnisErstNachFall`). Der Unterschied am Beispiel: `folge_wortlaut_ne_rechtsprechung`.

### Ohne Prämie im Tarif für das höhere Risiko ist der Versicherer ganz leistungsfrei
**Art:** Materialien

**Wortlaut:** § 6 Abs 1a Satz 1 VersVG: Leistungsfreiheit „nur in dem Verhältnis […], in dem die vereinbarte hinter der für das höhere Risiko tarifmäßig vorgesehenen Prämie zurückbleibt“ (`NOR40138451`). Was gilt, wenn der Tarif keine solche Prämie vorsieht, steht dort nicht.

**Materialien:** 1553 BlgNR XVIII. GP zu § 6: Würde der Versicherer das höhere Risiko auch gegen mehr Prämie nicht versichern oder sieht der Tarif dafür keine bestimmte Prämie vor, ist Abs 1a Satz 1 unanwendbar; dann tritt bei Verschulden die vereinbarte Leistungsfreiheit in voller Höhe ein. Eine Entscheidung dazu wurde nicht gefunden (Suche in den Entscheidungstexten, 26. Dezember 2026).

**Modell:** Es folgt den Materialien (`Zweck.nachTarif`, `ohne_tarifpraemie_volle_leistungsfreiheit`). Dient die Obliegenheit auch der Gefahrminderung, bleibt der Beweis nach Abs 2 möglich, dass die Verletzung nichts bewirkt hat.

## Befunde

* **Unverschuldet: nie Leistungsfreiheit vor dem Versicherungsfall** (`unverschuldet_nie_leistungsfrei`).
* **Nach dem Versicherungsfall schadet leichte Fahrlässigkeit nie** (`nach_leicht_nie_leistungsfrei`),
  und fahrlässige Verletzungen ohne vorherigen Zugang der Bedingungen sind folgenlos
  (`ohne_urkunde_keine_folge`).
* **Bloße Meldungen:** Leistungsfreiheit nur bei Vorsatz (`meldung_nur_bei_vorsatz`).
* **Ohne Kündigung binnen eines Monats keine Leistungsfreiheit** vor dem Versicherungsfall, soweit die
  Versicherer nicht erst nach dem Versicherungsfall von der Verletzung erfährt
  (`ohne_kuendigung_keine_leistungsfreiheit`, `kenntnis_nach_fall_kein_kuendigungszwang`; Ausnahme nach
  RS0080523 und 7 Ob 33/09t, siehe Rechtsprechung unten).
* **Äquivalenz:** Die anteilige Leistung wächst mit der vereinbarten Prämie
  (`anteilsleistung_monoton`), übersteigt die Entschädigung nie (`anteilsleistung_le`) und ist bei gleicher Prämie die volle (`anteilsleistung_voll`). Kennt der Tarif für das höhere Risiko keine Prämie, gibt es keine Teilung und der Versicherer zahlt nichts (`ohne_tarifpraemie_volle_leistungsfreiheit`).
* **Rücktrittsklauseln sind unwirksam** (`ruecktrittsklausel_unwirksam`).

**Annahmen:** (1) Das Verschulden (Grad) ist Parameter; das Modell bewertet es nicht. (2) Ob eine
Obliegenheit der Äquivalenz, der Gefahrminderung oder einer bloßen Meldung dient, entscheidet der Aufrufer
(`Zweck`). Trifft Äquivalenz und Gefahrminderung zusammen, gilt zuerst der Kausalitätsvorbehalt des
Abs 2, dann der Verhältnisabzug des Abs 1a. (3) Die Monatsfrist rechnet kalendermonatsweise wie
`AVG.Fristen.plusMonate`. Endet der Monat an einem Samstag, Sonntag oder Feiertag, genügt der Zugang am nächsten
Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, `Grundlagen.Fristende`, `Regel.zivilrecht`; Anwendung der allgemeinen Regel:
die Abfrage ‚VersVG §6‘ mit den Suchworten ‚Kündigung Monatsfrist‘ nennt nur RS0080523, keine Entscheidung zum
Fristende); am Karfreitag bleibt es offen (Issue #832). Maßgeblich ist der Zugang (RS0122645).
(4) Bei „soweit“ (Abs 2, Abs 3 Satz 2) liefert das Modell nur den Ausgang `soweitKausal`; den Umfang
bestimmt der Aufrufer. (5) Es gibt keine abweichende Vereinbarung (§ 903 Satz 3 ABGB: ‚vorbehaltlich gegenteiliger Vereinbarung‘); eine Abweichung
von § 6 Abs 1 bis 3 und 5 zum Nachteil des Versicherungsnehmers könnte der Versicherer nach § 15a Abs 1 VersVG nicht geltend machen (Wortlaut in
`VersVG.Beendigung`). Bei der Kündigung des Versicherers ist ein Ausschluss der Verschiebung für den Versicherungsnehmer günstig und darum durch § 15a
nicht gesperrt.

## Nicht modelliert

* Die Beurteilung, ob Verschulden vorliegt, und der Beweis (Beweislast, Gegenbeweis).
* Die Leistungsfreiheit bei Gefahrerhöhung und bei Verletzung vorvertraglicher Anzeigepflichten
  (eigene Abschnitte des VersVG), vorläufige Deckung, Sonderregeln einzelner Sparten (etwa der
  Haftpflichtversicherung).
* § 61 VersVG ist nur als Tatbestand umgesetzt (der Wortlaut kennt keine Quotelung bei grober
  Fahrlässigkeit); vertragliche Abweichungen und Sonderregeln einzelner Sparten sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 61 VersVG, OGH RS0079993, RS0086335 | `unverschuldet_nie_leistungsfrei`, `nach_leicht_nie_leistungsfrei`, `ohne_urkunde_keine_folge`, `meldung_nur_bei_vorsatz`, `anteilsleistung_monoton`

namespace AustrianLawLean.VersVG.Obliegenheit

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (Fristkalender Regel argKalender)

/-- Grad des Verschuldens an der Obliegenheitsverletzung (Parameter des Aufrufers; § 6 Abs 1, 3 und
    § 61 VersVG unterscheiden unverschuldet, Fahrlässigkeit, grobe Fahrlässigkeit und Vorsatz). -/
inductive Verschulden where
  /-- „unverschuldete“ Verletzung (§ 6 Abs 1). -/
  | unverschuldet
  /-- Leichte Fahrlässigkeit: verschuldet, aber nicht grob. -/
  | leichteFahrlaessigkeit
  /-- Grobe Fahrlässigkeit (§ 6 Abs 3 Satz 1, § 61). -/
  | groberFahrlaessigkeit
  /-- Vorsatz. -/
  | vorsatz
  deriving DecidableEq, Repr

/-- Fahrlässig im Sinn des § 6 Abs 5: leichte oder grobe Fahrlässigkeit. -/
def Verschulden.fahrlaessig : Verschulden → Bool
  | .leichteFahrlaessigkeit => true
  | .groberFahrlaessigkeit => true
  | _ => false

/-- Zeitpunkt, zu dem die Obliegenheit zu erfüllen ist (§ 6 Abs 1 und 2 gegenüber Abs 3). -/
inductive Zeitpunkt where
  /-- Vor dem Eintritt des Versicherungsfalls (§ 6 Abs 1, 1a, 2). -/
  | vorVersicherungsfall
  /-- Nach dem Eintritt des Versicherungsfalls (§ 6 Abs 3). -/
  | nachVersicherungsfall
  deriving DecidableEq, Repr

/-- Zweck der Obliegenheit (§ 6 Abs 1a Satz 1 und 2, Abs 2). Mehrere Zwecke können zusammentreffen. -/
structure Zweck where
  /-- § 6 Abs 1a Satz 1: erhält die Äquivalenz zwischen Risiko und Prämie aufrecht. Hat der Tarif für das höhere Risiko keine Prämie, gilt
      Satz 1 nicht (`Zweck.nachTarif`). -/
  aequivalenz : Bool := false
  /-- § 6 Abs 2: dient der Verminderung der Gefahr oder der Verhütung ihrer Erhöhung. -/
  gefahrminderung : Bool := false
  /-- § 6 Abs 1a Satz 2: bloße Meldung oder Anzeige ohne Einfluss auf die Risikobeurteilung. -/
  bloesseMeldung : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 1a Satz 1 passt nur, wenn der Tarif für das höhere Risiko eine bestimmte Prämie vorsieht (1553 BlgNR XVIII. GP, siehe
    `## Spannungen`). Sonst zählt der Zweck, die Äquivalenz zu wahren, nicht. -/
def Zweck.nachTarif (z : Zweck) (praemieImTarif : Bool) : Zweck := { z with aequivalenz := z.aequivalenz && praemieImTarif }

/-- Die verletzte Obliegenheit mit den Umständen der Verletzung. -/
structure Verletzung where
  /-- Zeitpunkt der Erfüllung. -/
  zeitpunkt : Zeitpunkt
  /-- Grad des Verschuldens (Parameter). -/
  verschulden : Verschulden
  /-- Zweck der Obliegenheit. -/
  zweck : Zweck := {}
  /-- Im Vertrag ist für die Verletzung Leistungsfreiheit vereinbart (§ 6 Abs 1 und 3 setzen das
      voraus). -/
  leistungsfreiheitVereinbart : Bool := true
  /-- § 6 Abs 5: Die Versicherungsbedingungen oder eine andere Urkunde, die die Obliegenheit mitteilt,
      sind dem Versicherungsnehmer vorher zugegangen. -/
  urkundeZugegangen : Bool := true
  /-- Tag, an dem der Versicherer von der Verletzung Kenntnis erlangt hat (§ 6 Abs 1 Satz 2). -/
  kenntnis : Datum := ⟨2026, 1, 1⟩
  /-- Tag, an dem die Kündigung des Versicherers zugeht (RS0122645), falls er gekündigt hat (§ 6 Abs 1 Satz 2). -/
  kuendigung : Option Datum := none
  /-- Der Versicherer hat von der Verletzung erst nach dem Versicherungsfall Kenntnis erlangt: Dann
      besteht der Kündigungszwang des § 6 Abs 1 Satz 3 nicht (OGH RS0080523, 7 Ob 33/09t). -/
  kenntnisErstNachFall : Bool := false
  /-- Die Verletzung hat Einfluss auf den Eintritt des Versicherungsfalls oder auf den Umfang der
      Leistung (Abs 2) bzw. auf die Feststellung des Versicherungsfalls oder den Umfang der Leistung
      (Abs 3 Satz 2). Parameter; hier steht der Beweis des Fehlens beim Versicherungsnehmer
      (OGH RS0079993). -/
  einfluss : Bool := true
  /-- § 6 Abs 3 Satz 2: Die Obliegenheit wurde mit dem Vorsatz verletzt, die Leistungspflicht des
      Versicherers zu beeinflussen oder die Feststellung erkennbar bedeutsamer Umstände zu
      beeinträchtigen. -/
  beeinflussungsvorsatz : Bool := false
  deriving DecidableEq, Repr

/-- Folge der Verletzung für die Leistungspflicht des Versicherers. -/
inductive Folge where
  /-- Keine Leistungsfreiheit: Der Versicherer leistet. -/
  | keineLeistungsfreiheit
  /-- Der Versicherer ist von der Leistung frei, wie vereinbart. -/
  | leistungsfrei
  /-- Leistungsfreiheit nur im Verhältnis der Prämien (§ 6 Abs 1a Satz 1); Rechnung siehe
      `anteilsleistung`. -/
  | anteilig
  /-- Leistungsfreiheit nur soweit die Verletzung Einfluss hatte (§ 6 Abs 2, Abs 3 Satz 2); der Umfang
      ist nicht modelliert. -/
  | soweitKausal
  /-- Ob die Kündigung binnen eines Monats erfolgte, ist offen (Ende am Karfreitag), und davon hängt die
      Folge ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Satz 2 und 3: Der Versicherer hat innerhalb eines Monats nach Kenntnis gekündigt. `kuendigung` ist der
    Tag, an dem die Kündigung zugeht (RS0122645). Endet der Monat an einem Samstag, Sonntag oder Feiertag, genügt der
    nächste Werktag (`Regel.zivilrecht`; Annahme 3); `offen` nur beim Karfreitag. -/
def kuendigungRechtzeitig (kenntnis : Datum) (kuendigung : Option Datum)
    (k : Fristkalender := argKalender) : Wertung :=
  match kuendigung with
  | none => .nein
  | some d => (Regel.zivilrecht.ende k (plusMonate kenntnis 1).toTag).rechtzeitig d.toTag

/-- § 6 Abs 1 Satz 2: Der Versicherer darf wegen der Verletzung kündigen, wenn sie (vor dem Versicherungsfall)
    nicht unverschuldet war und er es binnen eines Monats nach Kenntnis tut. Für Obliegenheiten nach dem Versicherungsfall sagt § 6 Abs 1 nichts, und
    nach § 96 Abs 1 ist nach dem Eintritt eines Versicherungsfalles jeder Teil zur Kündigung berechtigt: `offen`.
    * @key p6/abs1/satz2 -/
def darfKuendigen (v : Verletzung) (heute : Datum) (k : Fristkalender := argKalender) : Wertung :=
  match v.zeitpunkt with
  | .nachVersicherungsfall => .offen
  | .vorVersicherungsfall =>
    if v.verschulden = .unverschuldet then .nein else kuendigungRechtzeitig v.kenntnis (some heute) k

/-- § 6 Abs 1a und 2 vor dem Versicherungsfall, wenn die Voraussetzung der Kündigung erfüllt oder entbehrlich ist. -/
def folgeNachKuendigung (v : Verletzung) : Folge :=
  if v.zweck.bloesseMeldung && decide (v.verschulden ≠ .vorsatz) then .keineLeistungsfreiheit
  else if v.zweck.gefahrminderung && !v.einfluss then .keineLeistungsfreiheit
  else if v.zweck.aequivalenz then .anteilig
  else if v.zweck.gefahrminderung then .soweitKausal
  else .leistungsfrei

/-- § 6 Abs 1, 1a, 2, 3 und 5 VersVG: Folge der Obliegenheitsverletzung. Zuerst die Voraussetzungen
    für jede Leistungsfreiheit (Vereinbarung; bei Fahrlässigkeit Abs 5), dann je nach Zeitpunkt:
    * vor dem Versicherungsfall: unverschuldet nie; ohne Kündigung binnen eines Monats nie (Abs 1),
      außer der Versicherer erfuhr erst nach dem Versicherungsfall davon (`kenntnisErstNachFall`);
      bloße Meldungen nur bei Vorsatz (Abs 1a Satz 2); Gefahrminderung nur mit Einfluss (Abs 2); bei
      Äquivalenz anteilig (Abs 1a Satz 1);
    * nach dem Versicherungsfall: nur bei Vorsatz oder grober Fahrlässigkeit (Abs 3 Satz 1); ohne
      Beeinflussungsvorsatz nur soweit Einfluss (Abs 3 Satz 2).
    * @key p6/abs1/satz1
    * @key p6/abs1/satz3
    * @key p6/abs1a/satz2
    * @key p6/abs2
    * @key p6/abs3
    * @key p6/abs5 -/
def folge (v : Verletzung) (k : Fristkalender := argKalender) : Folge :=
  if !v.leistungsfreiheitVereinbart then .keineLeistungsfreiheit
  else if v.verschulden.fahrlaessig && !v.urkundeZugegangen then .keineLeistungsfreiheit
  else match v.zeitpunkt with
  | .vorVersicherungsfall =>
    if v.verschulden = .unverschuldet then .keineLeistungsfreiheit
    else if v.kenntnisErstNachFall then folgeNachKuendigung v
    else (match kuendigungRechtzeitig v.kenntnis v.kuendigung k with
      | .ja => folgeNachKuendigung v
      | .nein => .keineLeistungsfreiheit
      | .offen =>
        if folgeNachKuendigung v = .keineLeistungsfreiheit then .keineLeistungsfreiheit else .offen)
  | .nachVersicherungsfall =>
    if v.verschulden = .unverschuldet || v.verschulden = .leichteFahrlaessigkeit then
      .keineLeistungsfreiheit
    else if !v.beeinflussungsvorsatz then
      (if v.einfluss then .soweitKausal else .keineLeistungsfreiheit)
    else .leistungsfrei

/-- Folge nach dem reinen Wortlaut des § 6 Abs 1 Satz 3: Der Kündigungszwang gilt ausnahmslos, auch wenn
    der Versicherer erst nach dem Versicherungsfall Kenntnis erlangt (kein Beleg im Wortlaut für die
    Ausnahme; siehe `## Spannungen`). Das Modell selbst verwendet `folge`. -/
def folgeWortlaut (v : Verletzung) (k : Fristkalender := argKalender) : Folge :=
  folge { v with kenntnisErstNachFall := false } k

/-- Spannung (§ 6 Abs 1 Satz 3 gegen OGH RS0080523, 7 Ob 33/09t): Erfährt der Versicherer erst nach dem
    Versicherungsfall von der vorsätzlichen Verletzung und hat er nie gekündigt, ist er nach der
    Rechtsprechung (`folge`) leistungsfrei, nach dem Wortlaut nicht (`folgeWortlaut`). -/
theorem folge_wortlaut_ne_rechtsprechung :
    folgeWortlaut { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz,
                    kenntnisErstNachFall := true } = .keineLeistungsfreiheit ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz,
            kenntnisErstNachFall := true } = .leistungsfrei := by
  decide +kernel

/-- § 6 Abs 1a Satz 1: Leistung des Versicherers bei Verletzung einer Äquivalenzobliegenheit, in Cent.
    Leistungsfreiheit tritt nur im Verhältnis ein, in dem die vereinbarte hinter der tarifmäßigen
    Prämie zurückbleibt; der Versicherer zahlt also `entschaedigung * vereinbart / tarif`, nie mehr als
    die Entschädigung. Rundung nach unten (das Gesetz sagt dazu nichts). `tarif = 0` heißt: Der Tarif sieht für das höhere Risiko keine
    Prämie vor; dann bleibt es bei der vollen Leistungsfreiheit, also 0.
    * @key p6/abs1a/satz1 -/
def anteilsleistung (vereinbart tarif entschaedigung : Nat) : Nat :=
  if tarif = 0 then 0 else min entschaedigung (entschaedigung * vereinbart / tarif)

/-- § 6 Abs 4 VersVG: Eine Vereinbarung, die dem Versicherer bei Verletzung einer Obliegenheit den
    Rücktritt erlaubt, ist unwirksam.
    * @key p6/abs4 -/
def ruecktrittsklauselWirksam : Bool := false

/-- § 61 VersVG: Leistungsfreiheit, wenn der Versicherungsnehmer den Versicherungsfall vorsätzlich oder
    durch grobe Fahrlässigkeit herbeiführt.
    * @key p61/t1 -/
def herbeifuehrung (g : Verschulden) : Bool :=
  decide (g = .vorsatz) || decide (g = .groberFahrlaessigkeit)

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang von `folge` kommt vor) -/

/-- Beispiel: Alarmanlage vorgeschrieben (Gefahrminderung, vor dem Versicherungsfall), leicht
    fahrlässig nicht eingeschaltet, Bedingungen zugegangen; der Versicherer kündigt am 20. Tag nach
    Kenntnis. Der Einbruch geschah über das Fenster: kein Einfluss, also keine Leistungsfreiheit; mit
    Einfluss nur soweit. -/
example :
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit,
            zweck := { gefahrminderung := true }, einfluss := false,
            kuendigung := some ⟨2026, 1, 21⟩ } = .keineLeistungsfreiheit ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit,
            zweck := { gefahrminderung := true }, einfluss := true,
            kuendigung := some ⟨2026, 1, 21⟩ } = .soweitKausal ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz,
            kuendigung := some ⟨2026, 1, 31⟩ } = .leistungsfrei ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit,
            zweck := { aequivalenz := true }, kuendigung := some ⟨2026, 1, 31⟩ } = .anteilig ∧
    folge { zeitpunkt := .nachVersicherungsfall, verschulden := .groberFahrlaessigkeit,
            beeinflussungsvorsatz := true } = .leistungsfrei := by
  decide +kernel

/-- Beispiel: Kündigung nach Ablauf des Monats (Kenntnis 1. Jänner 2026, der Monat endet am Sonntag, 1. Februar; Kündigung am Dienstag, 3. Februar); erfährt der
    Versicherer erst nach dem Versicherungsfall davon, ändert die späte Kündigung nichts. -/
example :
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz, kenntnisErstNachFall := true,
            kuendigung := some ⟨2026, 2, 3⟩ } = .leistungsfrei ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz, kenntnisErstNachFall := true }
      = .leistungsfrei ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz,
            kuendigung := some ⟨2026, 2, 3⟩ } = .keineLeistungsfreiheit ∧
    kuendigungRechtzeitig ⟨2026, 1, 1⟩ (some ⟨2026, 2, 2⟩) = .ja ∧
    kuendigungRechtzeitig ⟨2026, 1, 1⟩ (some ⟨2026, 2, 3⟩) = .nein ∧
    darfKuendigen { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit }
      ⟨2026, 1, 20⟩ = .ja ∧
    darfKuendigen { zeitpunkt := .vorVersicherungsfall, verschulden := .unverschuldet }
      ⟨2026, 1, 20⟩ = .nein ∧
    darfKuendigen { zeitpunkt := .nachVersicherungsfall, verschulden := .vorsatz }
      ⟨2026, 1, 20⟩ = .offen := by
  decide +kernel

/-- Eine Kündigung, die bis zum rechnerischen Ende des Monats zugeht, ist in jedem Kalender rechtzeitig: Die
    Verschiebung über freie Tage verlängert die Frist nur. -/
theorem kuendigung_bis_rechnerisch_rechtzeitig {k : Fristkalender} (kenntnis d : Datum)
    (h : d.toTag ≤ (plusMonate kenntnis 1).toTag) : kuendigungRechtzeitig kenntnis (some d) k = .ja :=
  Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans h (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _))

/-- Anwendung: Kenntnis am 1. Jänner 2026, Zugang am 30. Jänner. -/
example : kuendigungRechtzeitig ⟨2026, 1, 1⟩ (some ⟨2026, 1, 30⟩) = .ja :=
  kuendigung_bis_rechnerisch_rechtzeitig _ _ (by decide)

/-- **Karfreitag:** Kenntnis am 26. Februar 2027, der Monat endet am Karfreitag, 26. März. Eine Kündigung, die am
    Ostermontag zugeht, lässt die Folge offen; hätte die Verletzung auch bei rechtzeitiger Kündigung keine Folge (bloße
    Meldung, grob fahrlässig), steht „keine Leistungsfreiheit“ trotzdem fest. -/
example :
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz, kenntnis := ⟨2027, 2, 26⟩,
            kuendigung := some ⟨2027, 3, 29⟩ } = .offen ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit, kenntnis := ⟨2027, 2, 26⟩,
            zweck := { bloesseMeldung := true }, kuendigung := some ⟨2027, 3, 29⟩ } = .keineLeistungsfreiheit ∧
    kuendigungRechtzeitig ⟨2027, 2, 26⟩ (some ⟨2027, 3, 29⟩) = .offen ∧
    darfKuendigen { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz, kenntnis := ⟨2027, 2, 26⟩ }
      ⟨2027, 3, 29⟩ = .offen := by
  decide +kernel

/-- Beispiel (Nicht-Leerheit von `meldung_nur_bei_vorsatz`): Eine bloße Meldung, vorsätzlich verletzt
    und rechtzeitig gekündigt, führt zur Leistungsfreiheit; bei grober Fahrlässigkeit nicht. -/
example :
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .vorsatz,
            zweck := { bloesseMeldung := true }, kuendigung := some ⟨2026, 1, 31⟩ } = .leistungsfrei ∧
    folge { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
            zweck := { bloesseMeldung := true }, kuendigung := some ⟨2026, 1, 31⟩ }
      = .keineLeistungsfreiheit := by
  decide +kernel

/-- Befund: Unverschuldete Verletzung einer Obliegenheit vor dem Versicherungsfall führt nie zur
    Leistungsfreiheit (§ 6 Abs 1 Satz 1). -/
theorem unverschuldet_nie_leistungsfrei {k : Fristkalender} (v : Verletzung) (hz : v.zeitpunkt = .vorVersicherungsfall)
    (hv : v.verschulden = .unverschuldet) : folge v k = .keineLeistungsfreiheit := by
  simp [folge, hz, hv]

/-- Befund: Nach dem Versicherungsfall bleibt eine leicht fahrlässige Verletzung folgenlos
    (§ 6 Abs 3 Satz 1). -/
theorem nach_leicht_nie_leistungsfrei {k : Fristkalender} (v : Verletzung) (hz : v.zeitpunkt = .nachVersicherungsfall)
    (hv : v.verschulden = .leichteFahrlaessigkeit) : folge v k = .keineLeistungsfreiheit := by
  simp [folge, hz, hv, Verschulden.fahrlaessig]

/-- Befund (§ 6 Abs 5): Ist die Obliegenheit fahrlässig verletzt und waren dem Versicherungsnehmer
    die Bedingungen oder eine andere Urkunde mit der Obliegenheit nicht zugegangen, so folgt nichts. -/
theorem ohne_urkunde_keine_folge {k : Fristkalender} (v : Verletzung) (hf : v.verschulden.fahrlaessig = true)
    (hu : v.urkundeZugegangen = false) : folge v k = .keineLeistungsfreiheit := by
  simp [folge, hf, hu]

/-- Befund (§ 6 Abs 1 Satz 3): Hat der Versicherer überhaupt nicht gekündigt (`kuendigung = none`), kann
    er sich vor dem Versicherungsfall auf die Leistungsfreiheit nicht berufen, außer er erfuhr erst nach
    dem Versicherungsfall von der Verletzung (`kenntnisErstNachFall`, OGH RS0080523, 7 Ob 33/09t; siehe
    `kenntnis_nach_fall_kein_kuendigungszwang`). Die verspätete Kündigung zeigt das Beispiel oben
    (`kuendigungRechtzeitig`). -/
theorem ohne_kuendigung_keine_leistungsfreiheit {k : Fristkalender} (v : Verletzung)
    (hz : v.zeitpunkt = .vorVersicherungsfall) (hk : v.kuendigung = none)
    (hn : v.kenntnisErstNachFall = false) :
    folge v k = .keineLeistungsfreiheit := by
  simp [folge, hz, hk, hn, kuendigungRechtzeitig]

/-- Befund (OGH RS0080523, 7 Ob 33/09t): Erfährt der Versicherer erst nach dem Versicherungsfall von der
    Verletzung, hängt die Leistungsfreiheit nicht von einer Kündigung ab; ohne Kündigung bleibt sie
    erhalten, wenn die übrigen Voraussetzungen vorliegen (hier: vorsätzliche Verletzung, Bedingungen
    zugegangen). -/
theorem kenntnis_nach_fall_kein_kuendigungszwang {k : Fristkalender} (v : Verletzung)
    (hz : v.zeitpunkt = .vorVersicherungsfall) (hv : v.verschulden = .vorsatz)
    (_hk : v.kuendigung = none) (hn : v.kenntnisErstNachFall = true)
    (hz1 : v.leistungsfreiheitVereinbart = true) (hm : v.zweck.bloesseMeldung = false)
    (hg : v.zweck.gefahrminderung = false) (ha : v.zweck.aequivalenz = false) :
    folge v k = .leistungsfrei := by
  simp [folge, folgeNachKuendigung, hz, hv, hn, hz1, hm, hg, ha, Verschulden.fahrlaessig]

/-- Befund (§ 6 Abs 1a Satz 2): Bei einer bloßen Meldung (vor dem Versicherungsfall) kann es nur dann zu
    einer Folge kommen, wenn die Obliegenheit vorsätzlich verletzt wurde. -/
theorem meldung_nur_bei_vorsatz {k : Fristkalender} (v : Verletzung) (hz : v.zeitpunkt = .vorVersicherungsfall)
    (hm : v.zweck.bloesseMeldung = true) (hf : folge v k ≠ .keineLeistungsfreiheit) :
    v.verschulden = .vorsatz := by
  refine Classical.byContradiction fun hne => hf ?_
  have h0 : folgeNachKuendigung v = .keineLeistungsfreiheit := by simp [folgeNachKuendigung, hm, hne]
  cases hk : kuendigungRechtzeitig v.kenntnis v.kuendigung k <;> simp [folge, hz, h0, hk]

/-- Befund (§ 6 Abs 1a Satz 1): Je höher die vereinbarte Prämie im Verhältnis zur Tarifprämie, desto
    mehr zahlt der Versicherer (monoton). Dass die Entschädigung nie überstiegen wird, beweist
    `anteilsleistung_le`. -/
theorem anteilsleistung_monoton (v1 v2 tarif e : Nat) (h : v1 ≤ v2) :
    anteilsleistung v1 tarif e ≤ anteilsleistung v2 tarif e := by
  unfold anteilsleistung
  split
  · exact Nat.le_refl _
  · exact Nat.le_min.2 ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _)
      (Nat.div_le_div_right (Nat.mul_le_mul_left _ h))⟩

/-- Befund (§ 6 Abs 1a Satz 1): Der Versicherer zahlt nie mehr als die Entschädigung. -/
theorem anteilsleistung_le (v tarif e : Nat) : anteilsleistung v tarif e ≤ e := by
  unfold anteilsleistung
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- Befund: Entspricht die vereinbarte Prämie der Tarifprämie, zahlt der Versicherer die volle
    Entschädigung. -/
theorem anteilsleistung_voll (tarif e : Nat) (h : 0 < tarif) : anteilsleistung tarif tarif e = e := by
  unfold anteilsleistung
  rw [ite_eq_right (Nat.ne_of_gt h), Nat.mul_div_cancel e h]
  exact Nat.min_self e

/-- **Ohne Prämie im Tarif keine Teilung** (§ 6 Abs 1a Satz 1, 1553 BlgNR XVIII. GP): Fährt jemand mit dem Privatauto Rennen und bietet der Versicherer
    dafür gar keine Prämie an, zahlt er nichts; gäbe es eine Prämie, zahlte er anteilig. Bei unverschuldeter Verletzung zahlt er immer. -/
theorem ohne_tarifpraemie_volle_leistungsfreiheit :
    let v : Verletzung := { zeitpunkt := .vorVersicherungsfall, verschulden := .leichteFahrlaessigkeit, kenntnisErstNachFall := true, zweck := { aequivalenz := true } }
    folge v = .anteilig ∧ folge { v with zweck := v.zweck.nachTarif false } = .leistungsfrei ∧ folge { v with zweck := v.zweck.nachTarif true } = .anteilig ∧
    folge { v with verschulden := .unverschuldet, zweck := v.zweck.nachTarif false } = .keineLeistungsfreiheit ∧
    folge { v with zweck := Zweck.nachTarif { aequivalenz := true, gefahrminderung := true } false } = .soweitKausal ∧
    folge { v with einfluss := false, zweck := Zweck.nachTarif { aequivalenz := true, gefahrminderung := true } false } = .keineLeistungsfreiheit ∧
    anteilsleistung 600 0 1000000 = 0 := by
  decide +kernel

/-- Beispiel: Vereinbart 600, Tarif 800, Schaden 10 000 Euro: 7 500 Euro. -/
example : anteilsleistung 600 800 1000000 = 750000 := by decide

/-- Befund (§ 6 Abs 4): Keine Rücktrittsklausel ist wirksam. -/
theorem ruecktrittsklausel_unwirksam : ruecktrittsklauselWirksam = false := rfl

/-- Beispiel zu § 61: Vorsatz und grobe Fahrlässigkeit, nicht aber leichte. -/
example : herbeifuehrung .vorsatz = true ∧ herbeifuehrung .groberFahrlaessigkeit = true ∧
    herbeifuehrung .leichteFahrlaessigkeit = false := by decide

/-! ## Schnittstelle für offene Ausgänge: Die offene Größe ist die Notifikation des Karfreitags -/

/-- Eine offene Folge wird durch jede Folge verfeinert. -/
instance : Verfeinerbar Folge := Verfeinerbar.flach Folge.offen

/-- `kuendigungRechtzeitig` ist monoton in der Notifikation des Karfreitags. -/
theorem kuendigungRechtzeitig_monoton (kenntnis : Datum) (kuendigung : Option Datum) (k : Fristkalender) :
    Monoton (fun w : Wertung => kuendigungRechtzeitig kenntnis kuendigung { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  unfold kuendigungRechtzeitig
  cases kuendigung with
  | none => exact Or.inr rfl
  | some d => exact Grundlagen.Fristende.rechtzeitig_monoton (Regel.zivilrecht) k (plusMonate kenntnis 1).toTag d.toTag a a' h

/-- Die Folge hängt von der Notifikation nur über die Rechtzeitigkeit der Kündigung ab. -/
def folgeAus (v : Verletzung) (w : Wertung) : Folge :=
  match w with
  | .ja => folgeNachKuendigung v
  | .nein => .keineLeistungsfreiheit
  | .offen => if folgeNachKuendigung v = .keineLeistungsfreiheit then .keineLeistungsfreiheit else .offen

/-- `folge` ist entweder von der Notifikation unabhängig und nie `offen`, oder `folgeAus` der Rechtzeitigkeit. -/
theorem folge_form (v : Verletzung) :
    (∃ c, c ≠ .offen ∧ ∀ k : Fristkalender, folge v k = c) ∨
    ∀ k : Fristkalender, folge v k = folgeAus v (kuendigungRechtzeitig v.kenntnis v.kuendigung k) := by
  have hn : folgeNachKuendigung v ≠ .offen := by
    unfold folgeNachKuendigung
    split
    · simp
    split
    · simp
    split
    · simp
    split <;> simp
  by_cases h1 : v.leistungsfreiheitVereinbart = false
  · exact Or.inl ⟨.keineLeistungsfreiheit, by simp, fun k => by simp [folge, h1]⟩
  by_cases h2 : (v.verschulden.fahrlaessig && !v.urkundeZugegangen) = true
  · exact Or.inl ⟨.keineLeistungsfreiheit, by simp, fun k => by simp [folge, h1, h2]⟩
  cases hz : v.zeitpunkt
  · by_cases hu : v.verschulden = .unverschuldet
    · exact Or.inl ⟨.keineLeistungsfreiheit, by simp, fun k => by unfold folge; simp [h1, hz, hu]⟩
    by_cases hk : v.kenntnisErstNachFall = true
    · exact Or.inl ⟨folgeNachKuendigung v, hn, fun k => by unfold folge; simp [h1, h2, hz, hu, hk]⟩
    refine Or.inr fun k => ?_
    unfold folge folgeAus
    simp only [h1, h2, hz, hu, hk]
    cases kuendigungRechtzeitig v.kenntnis v.kuendigung k <;> simp
  · refine Or.inl ⟨folge v argKalender, ?_, fun k => by unfold folge; simp only [hz]⟩
    unfold folge
    simp only [hz]
    cases v.leistungsfreiheitVereinbart <;> cases v.verschulden <;> cases v.urkundeZugegangen <;>
      cases v.beeinflussungsvorsatz <;> cases v.einfluss <;> decide

/-- **Monotonie der Folge:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich die Folge. -/
theorem folge_monoton (v : Verletzung) (k : Fristkalender) :
    Monoton (fun w : Wertung => folge v { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  rcases folge_form v with ⟨c, _, hc⟩ | hc
  · exact Or.inr (by simp only [hc])
  have hr := kuendigungRechtzeitig_monoton v.kenntnis v.kuendigung k a a' h
  dsimp only at hr ⊢
  rw [hc, hc]
  rcases hr with hr | hr
  · rw [hr]
    by_cases hn : folgeNachKuendigung v = .keineLeistungsfreiheit
    · refine Or.inr ?_
      cases kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := a' } <;> simp [folgeAus, hn]
    · exact Or.inl (by simp [folgeAus, hn])
  · exact Or.inr (by rw [hr])

/-- `folgeNachKuendigung` ist nie `offen`. -/
theorem folgeNachKuendigung_ne_offen (v : Verletzung) : folgeNachKuendigung v ≠ .offen := by
  unfold folgeNachKuendigung
  split
  · simp
  split
  · simp
  split
  · simp
  split <;> simp

/-- Ist die Folge offen, gibt es zwei Entscheidungen der Notifikation: eine mit der Folge der rechtzeitigen Kündigung, eine ohne Leistungsfreiheit. -/
theorem folge_offen_zwei (v : Verletzung) (k : Fristkalender) (w : Wertung)
    (hoff : folge v { k with karfreitagNotifiziert := w } = .offen) :
    ∃ a1 a2 : Wertung, Wertung.Verfeinert w a1 ∧ Wertung.Verfeinert w a2 ∧
      folge v { k with karfreitagNotifiziert := a1 } = folgeNachKuendigung v ∧
      folge v { k with karfreitagNotifiziert := a2 } = .keineLeistungsfreiheit ∧
      folgeNachKuendigung v ≠ .keineLeistungsfreiheit := by
  rcases folge_form v with ⟨c, hco, hc⟩ | hc
  · rw [hc] at hoff; exact absurd hoff hco
  rw [hc] at hoff
  have hr : kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := w } = .offen ∧
      folgeNachKuendigung v ≠ .keineLeistungsfreiheit := by
    cases h : kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := w } with
    | ja => rw [h] at hoff; exact absurd hoff (folgeNachKuendigung_ne_offen v)
    | nein => rw [h] at hoff; cases hoff
    | offen =>
      rw [h] at hoff
      refine ⟨rfl, fun hk => ?_⟩
      simp [folgeAus, hk] at hoff
  have hex : Exakt (fun x : Wertung => kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := x }) := by
    intro x hx
    unfold kuendigungRechtzeitig at hx ⊢
    cases hk : v.kuendigung with
    | none => rw [hk] at hx; exact absurd (show Wertung.nein ≠ .offen by simp) hx
    | some d =>
      rw [hk] at hx
      exact Grundlagen.Fristende.rechtzeitig_exakt _ k _ d.toTag x hx
  obtain ⟨a1, a2, h1, h2, e1, e2, hne⟩ := (offen_gdw wertung_maximal
    (kuendigungRechtzeitig_monoton v.kenntnis v.kuendigung k) hex w).1 (fun hn => hn hr.1)
  have key : ∀ x y : Wertung, Wertung.Verfeinert w x → Wertung.Verfeinert w y →
      kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := x } = .ja →
      kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := y } = .nein →
      ∃ a1 a2 : Wertung, Wertung.Verfeinert w a1 ∧ Wertung.Verfeinert w a2 ∧
        folge v { k with karfreitagNotifiziert := a1 } = folgeNachKuendigung v ∧
        folge v { k with karfreitagNotifiziert := a2 } = .keineLeistungsfreiheit ∧
        folgeNachKuendigung v ≠ .keineLeistungsfreiheit :=
    fun x y hx hy hxr hyr => ⟨x, y, hx, hy, by rw [hc, hxr]; rfl, by rw [hc, hyr]; rfl, hr.2⟩
  cases hx : kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := a1 } with
  | offen => exact absurd hx e1
  | ja =>
    cases hy : kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := a2 } with
    | offen => exact absurd hy e2
    | ja => exact absurd (by rw [hx, hy]) hne
    | nein => exact key a1 a2 h1 h2 hx hy
  | nein =>
    cases hy : kuendigungRechtzeitig v.kenntnis v.kuendigung { k with karfreitagNotifiziert := a2 } with
    | offen => exact absurd hy e2
    | nein => exact absurd (by rw [hx, hy]) hne
    | ja => exact key a2 a1 h2 h1 hy hx

/-- **Exaktheit der offenen Folge:** Ist die Folge offen, ergeben zwei Entscheidungen der Notifikation verschiedene Folgen. -/
theorem folge_exakt (v : Verletzung) (k : Fristkalender) :
    Exakt (fun w : Wertung => folge v { k with karfreitagNotifiziert := w }) := by
  intro w hnot
  have hoff : folge v { k with karfreitagNotifiziert := w } = .offen := Classical.byContradiction hnot
  obtain ⟨a1, a2, h1, h2, f1, f2, hn⟩ := folge_offen_zwei v k w hoff
  refine ⟨a1, a2, h1, h2, ?_, ?_, ?_⟩
  · show folge v { k with karfreitagNotifiziert := a1 } ≠ .offen
    rw [f1]; exact folgeNachKuendigung_ne_offen v
  · show folge v { k with karfreitagNotifiziert := a2 } ≠ .offen
    rw [f2]; simp
  · rintro (h | h)
    · have h' : folge v { k with karfreitagNotifiziert := a1 } = .offen := h
      rw [f1] at h'; exact folgeNachKuendigung_ne_offen v h'
    · have h' : folge v { k with karfreitagNotifiziert := a1 } = folge v { k with karfreitagNotifiziert := a2 } := h
      rw [f1, f2] at h'; exact hn h'

end AustrianLawLean.VersVG.Obliegenheit

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WrVG.Geltung

/-!
# Wiener Veranstaltungsgesetz 2020: Wann muss eine Veranstaltung angemeldet oder angezeigt werden?

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Veranstaltungsgesetz 2020
(Wr. VG, Gesetzesnummer 20000607): § 1 (`LWI40014294`, ab 1. Dezember 2020), § 2 (`LWI40014295`, ab 1. Dezember 2020),
§ 3 (`LWI40014296`, ab 1. Dezember 2020), § 4 (`LWI40017592`, ab 1. Juli 2025), § 5 (`LWI40017593`, ab 1. Juli 2025),
§ 23 (`LWI40017603`, ab 1. Juli 2025),
§ 35 (`LWI40014328`, ab 1. Dezember 2020), § 15 (`LWI40017600`, ab 1. Juli 2025). Geltungsbeginn siehe `WrVG.Geltung`.

Zitate:
* **§ 1 Abs 2 und 3 Wr. VG:** „(2) Öffentlich im Sinne dieses Gesetzes sind Veranstaltungen, 1. die allgemein zugänglich sind,
  oder 2. die gegenüber einem unbestimmten Personenkreis beworben werden, oder 3. bei denen die Mitgliedschaft an einer
  Vereinigung nur zu dem Zweck erworben wird, um an dieser Veranstaltung teilzunehmen. (3) Nicht öffentlich sind jedenfalls
  Familienfeiern, Firmenfeiern für Betriebsangehörige innerhalb der Räume und Liegenschaften des Betriebes sowie
  Veranstaltungen, die ausschließlich für persönlich geladene Gäste in bestimmungsgemäßer Verwendung eines privaten Haushaltes
  stattfinden.“
* **§ 2 Abs 3 und 4 Wr. VG:** „(3) Für Veranstaltungen in gewerblichen Betriebsanlagen ist weder eine Eignungsfeststellung
  (§ 18) noch eine Anmeldung (§§ 16, 17) noch eine Anzeige (§ 5) erforderlich, sofern für diese Veranstaltungsstätte bereits
  eine der Veranstaltungsart entsprechende Betriebsanlagengenehmigung besteht. (4) Für musikalische Darbietungen in
  traditioneller Art in Buschenschankbetrieben durch anwesende Musikerinnen und Musiker ist weder eine Eignungsfeststellung
  (§ 18) noch eine Anmeldung (§§ 16, 17) noch eine Anzeige (§ 5) erforderlich.“ Die Ausnahmen des § 2 Abs 1 und 2 (politische
  Versammlungen, Religionsausübung, Bildungsveranstaltungen, Veranstaltungen öffentlicher Schulen und anderes) sind ein Katalog,
  der Wertungen verlangt; das Modell nimmt ihn als eine Wertung (`Veranstaltung.ausnahmeAbs1Abs2`).
* **§ 3 Abs 1 und 3 Wr. VG:** „(1) Veranstaltungen werden unterteilt in: 1. Anmeldepflichtige Veranstaltungen (§ 4), 2.
  Anzeigepflichtige Veranstaltungen (§ 5), 3. Sonstige in den Anwendungsbereich dieses Gesetzes fallende Veranstaltungen (Abs.
  3).“ und „(3) Für alle Veranstaltungen, die nicht anmeldepflichtig oder anzeigepflichtig sind, ist eine vorherige Anmeldung
  oder Anzeige bei der Behörde nicht erforderlich, es sind jedoch die Bestimmungen dieses Gesetzes bei der Durchführung einer
  Veranstaltung einzuhalten.“
* **§ 4 Abs 1 Wr. VG:** „Folgende Veranstaltungen bedürfen jedenfalls einer vorherigen Anmeldung: 1. Veranstaltungen, an denen
  insgesamt 300 oder mehr Besucherinnen bzw. Besucher gleichzeitig teilnehmen können; 2. Veranstaltungen, an denen 200 oder
  mehr Besucherinnen bzw. Besucher in Räumlichkeiten oder in Zelten gleichzeitig teilnehmen können; 3. Veranstaltungen, an
  denen 120 oder mehr Besucherinnen bzw. Besucher in unter dem Erdgeschoß liegenden Räumlichkeiten gleichzeitig teilnehmen
  können.“
* **§ 4 Abs 2 Wr. VG:** „Folgende Veranstaltungen dürfen auch bei Unterschreitung der in Abs. 1 genannten Personenanzahl nur nach
  vorheriger Anmeldung durchgeführt werden: 1. Theateraufführungen in Räumlichkeiten oder Zelten, wenn gleichzeitig mehr als
  50 Besucherinnen bzw. Besucher teilnehmen können; 2. Betrieb eines Kinos; 3. Filmvorführungen und ähnliche Projektionen im
  Freien oder in Zelten; 4. Musikdarbietungen im Freien oder in Zelten, bei welchen die Grenzwerte nach § 23 Abs. 3
  überschritten werden sollen, oder in Räumen, wenn auf Grund der Lautstärke der Musik mit einer unzumutbaren Belästigung der
  Nachbarschaft zu rechnen ist; 5. Schaustellereinrichtungen, die weder im Umherziehen (§ 14) aufgestellt werden noch einfache
  fliegende Bauten und Anlagen in Volksbelustigungsorten ohne Gefährdung für die in § 18 Abs. 1 genannten Schutzinteressen sind
  (zB Modellbahnen, Dosenwerfen); 6. Betrieb von Veranstaltungsstätten, die der regelmäßigen Durchführung sportlicher
  Veranstaltungen vor Publikum dienen; 7. Zirkusvorführungen und Luftakrobatikveranstaltungen; 8. Veranstaltungen, bei denen
  offenes Feuer, pyrotechnische Gegenstände, Laser oder Waffen verwendet werden; 9. Striptease- und Peepshows; 10.
  Veranstaltungen, die ein besonderes Gefahrenpotenzial für die in § 18 Abs. 1 genannten Schutzinteressen darstellen oder bei
  denen Aufbauten, Gegenstände oder technische Einrichtungen verwendet werden, für die besondere Sachkenntnisse erforderlich
  sind.“
* **§ 5 Wr. VG:** „Für folgende Veranstaltungen ist eine Anzeige der Veranstaltung an die Behörde zu richten: 1. Musikdarbietungen
  im Freien oder in Zelten, die nicht anmeldepflichtig sind und für welche die Veranstaltungsstätte nicht bereits als geeignet
  festgestellt wurde (§ 23 Abs. 8); 2. Aufstellung von bereits bewilligten mobilen Anlagen im Rahmen einer Bewilligung nach §
  13 Abs. 1 Z 1 (zB fliegende Bauten, Schaustellerbetriebe, Zirkusbetriebe) (§ 14 Abs. 3); 3. Aufstellung von
  Unterhaltungsspielapparaten im Rahmen einer Bewilligung nach § 13 Abs. 1 Z 2 (§ 15 Abs. 3); 4. Aufstellung von einfachen
  fliegenden Bauten und Anlagen in Volksbelustigungsorten ohne Gefährdung für die in § 18 Abs. 1 genannten Schutzinteressen (zB
  Modellbahnen, Dosenwerfen) (§ 36 Abs. 4).“

* **§ 15 Abs 6 Wr. VG:** „Die Aufstellung von Kinderunterhaltungsapparaten, von ausschließlich mechanischen
  Unterhaltungsspielapparaten oder von solchen zum Zweck des sportlichen Wettbewerbs bedarf weder einer Anmeldung noch einer Anzeige
  noch einer persönlichen Bewilligung.“
* **§ 35 Abs 4 Wr. VG:** „Auf Straßenkunstveranstaltungen sind ausschließlich §§ 1, 23 Abs. 3, 25 Abs. 1, 35, 40, 41, 43 und 44
  anzuwenden.“ Die Anmelde- und Anzeigepflicht (§§ 4 und 5) und die Sperrzeit (§ 24) gehören nicht dazu. Was Straßenkunst ist und wo
  sie dargeboten werden darf, regelt eine Verordnung nach § 35 Abs 1 (bis dahin die Straßenkunstverordnung 2012, § 47 Abs 8, nicht
  modelliert); ob die Darbietung darunter fällt, ist deshalb eine Wertung (`Veranstaltung.strassenkunst`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Wien, CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "Wr VeranstaltungsG 2020" --gericht Vwgh --text` (6 Rechtssätze, alle gelesen); die
Norm heißt im RIS ‚VeranstaltungsG Wr 2020‘. Justiz und VfGH nicht abgefragt (Verwaltungsrecht). Rechtssätze zu den Pflichten
dieses Moduls:
* **VwGH Ra 2026/02/0041** (29. 6. 2026, `ECLI:AT:VWGH:2026:RA2026020041.L04`; Normen § 17 Abs 1, § 18 Abs 3, § 4 Abs 2 Z 8
  Wr. VG): »Im Zusammenhang mit der Verwendung pyrotechnischer Gegenstände im Sinne des § 4 Abs. 2 Z 8 Wr. VG besteht eine
  Anmeldepflicht nach § 17 Abs. 1 Wr. VG schon dann, wenn der Einsatz pyrotechnischer Gegenstände entsprechend den Vorgaben und
  Auflagen im Bescheid, mit dem die Veranstaltungsstätte […] gemäß § 18 Abs. 3 Wr. VG als speziell geeignet festgestellt wurde,
  vorgesehen ist.« Das Modell wendet das an: Ist der Einsatz vorgesehen, trifft § 4 Abs 2 Z 8 zu (`pyro_vorgesehen_anmeldepflichtig`,
  Anwendung auf eine unter 300 Personen kleine Veranstaltung; die Entscheidung betraf ein Stadion).
* **VwGH Ra 2023/02/0015** (27. 11. 2025, Entscheidungstext `ECLI:AT:VWGH:2025:RA2023020015.L00`; Normen § 5 Z 4, § 4 Abs 2, § 18 Abs 1 Wr. VG): Eine
  Kindereisenbahn, die zur Fortbewegung von Kindern auf einer Lok verwendet wird, ist ein Fahrgeschäft; sie »kann unter die
  „einfachen fliegenden Bauten und Anlagen in Volksbelustigungsorten ohne Gefährdung für die in § 18 Abs. 1 genannten
  Schutzinteressen“ in Form einer Modellbahn im Sinn des § 5 Z 4 Wr. VG zu subsumieren sein, für die eine Anzeigepflicht
  besteht«. Der Rechtssatz (`ECLI:AT:VWGH:2025:RA2023020015.L04`) knüpft das an eine
  Bedingung: »wenn die Kindereisenbahn wiederholt ohne Substanzverlust aufgestellt werden kann«. Er sagt »kann«: Die Einordnung bleibt eine Wertung (`Veranstaltung.einfacherBau`); das Modell lässt sie
  offen, bis sie jemand trifft. Ist sie entschieden, folgt `einfacherBau_anzeige` bzw. `schaustellerei_ohne_einfachen_bau_anmeldepflichtig`.

## Befunde

* **Wertung offen, Rechtsfolge doch entschieden:** Steht eine der festen Schwellen des § 4 Abs 1 oder ein fester Fall des § 4 Abs 2
  fest, ist die Veranstaltung öffentlich und stehen Befreiung und Ausnahme nach § 2 als nicht gegeben fest, ist die Anmeldepflicht `ja`, auch wenn die übrigen
  Wertungen (Lärm, Gefahrenpotenzial, Einordnung als einfacher Bau) offen sind (`anmeldepflicht_feststehend_schlaegt_offen`).
  Ist dagegen die Ausnahme nach § 2 Abs 1 und 2 offen, bleibt auch die Anmeldepflicht offen (`ausnahme_offen_laesst_anmeldung_offen`).
* **Familienfeier ist nie anmeldepflichtig:** Nach § 1 Abs 3 ist sie „jedenfalls“ nicht öffentlich; deshalb fällt auch eine
  Familienfeier mit 5 000 Gästen nicht unter das Gesetz (`nicht_oeffentlich_nie_anmeldepflichtig`, ausgewiesen).
* **Anmelden und anzeigen schließen sich nur bei der Musik aus:** „nicht anmeldepflichtig“ steht nur in § 5 Z 1
  (`musik_nie_beide`, `anzeigepflicht_feststehend_nein`). Die Aufstellung bewilligter Anlagen und Spielapparate ist nach dem Wortlaut auch
  dann anzuzeigen, wenn die Veranstaltung anzumelden ist (im Modell an
  Beispielen mit 300 Personen, kein allgemeiner Satz).
* **Schwellen beidseitig:** 300, 200 und 120 Personen und „mehr als 50“ bei Theatern (50 reicht nicht, 51 schon) sind an der Grenze
  geprüft; die Schwelle des § 4 Abs 1 Z 1 bleibt erreicht, wenn die Besucherzahl steigt (`schwelle_mono_besucher`; für `anmeldepflichtW` insgesamt nicht bewiesen).

## Nicht modelliert

* **Altbestand (§ 47 Wr. VG, Übergangsbestimmungen; gelesen in der Gesamtfassung vom 20. 12. 2026):** Frühere Berechtigungen und
  Bewilligungen gelten weiter (Abs 1). Für Kino-, Film- oder Theatervorführungen verliehene Konzessionen gelten als Daueranmeldung
  (§ 3 Abs 4, Abs 4): `anmeldepflichtW` sagt, ob eine Anmeldung nötig ist, nicht, ob sie schon vorliegt. Frühere Eignungsfeststellungen
  und früher eignungsfreie Stätten zählen als geeignet (Abs 2 und 3); das Modell führt das als Eingabe
  `staetteGeeignetFestgestellt`. Ob ‚gelten als geeignet‘ (Abs 3) dasselbe ist wie ‚dafür bereits als geeignet festgestellt‘ (§ 5 Z 1),
  sagt das Gesetz nicht (offene Lesart; wer es so zählt, verliert die Anzeigepflicht nach § 5 Z 1). Abs 2 betrifft nur Dauerstätten. Für
  Betriebsanlagen mit Genehmigung siehe Abs 6. Volksbelustigungsorte: bis zu einer Verordnung nach § 36 Abs 1 gelten die früheren Gebiete
  des § 6 Abs 2 Z 1 und 2 des Gesetzes von 1971 als solche (Abs 9). Übergangsbestimmungen einzelner Novellen sind nicht abgefragt.
* Die Ausnahmen des § 2 Abs 1 und 2 einzeln, die Anmeldung und das Verfahren (§§ 16 bis 20, siehe `WrVG.Verfahren`), die
  Eignungsfeststellung, Einzel- und Dauerveranstaltungen (§ 3 Abs 4), die Pflichten bei „sonstigen“ Veranstaltungen (§ 3 Abs 3).
* Die Bedingungen, unter denen Straßenkunst dargeboten werden darf (Verordnung nach § 35 Abs 1, Platzkarten, Alter, keine Gegenleistung,
  § 35 Abs 1 bis 3).
* **Lesart:** Dass eine Veranstaltung, die keinen der drei Fälle des § 1 Abs 2 erfüllt, nicht öffentlich ist, sagt § 1 Abs 2 nicht
  ausdrücklich („Öffentlich … sind Veranstaltungen, …“ ist seinem Wortlaut nach eine Aufzählung); das Modell liest sie als
  abschließend. Lesart: § 5 Z 2 (bewilligte mobile Anlagen, Beispiel Zirkusbetriebe) und § 4 Abs 2 Z 7 (Zirkusvorführungen) überschneiden sich; das Modell lässt § 4 vorgehen, eine Zirkusvorführung ist also nie nur anzeigepflichtig (`aufstellungBewilligteMobileAnlage` ist nicht an `imUmherziehen` gekoppelt). Ebenso liest es die drei Schwellen des § 4 Abs 1 als voneinander unabhängige Eingaben (eine Personenzahl in
  Kellerräumen zählt das Modell nicht automatisch in die „Räumlichkeiten“ der Z 2 ein).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5 Wr. VG, VwGH Ra 2026/02/0041, Ra 2023/02/0015 | `anmeldepflichtW`, `anzeigepflichtW`, `anmeldepflicht_feststehend_schlaegt_offen`

namespace AustrianLawLean.WrVG.Anmeldung

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Eine geplante Veranstaltung in Wien mit den Tatsachen und Wertungen, die §§ 1 bis 5 Wr. VG für ihre Einordnung verlangen.
    Alle Tatsachen sind Pflichtfelder; die Wertungen sind `offen`, bis jemand sie trifft. -/
structure Veranstaltung where
  /-- Tag der Veranstaltung: nur ab dem 1. Juli 2025 (Fassung der §§ 4 und 5 seit der Novelle) gibt es eine Antwort. -/
  am : Grundlagen.Datum
  /-- § 35: Die Darbietung ist Straßenkunst im Sinne der Verordnung nach § 35 Abs 1 (Wertung). -/
  strassenkunst : Wertung := .offen
  /-- § 1 Abs 2 Z 1: allgemein zugänglich. -/
  allgemeinZugaenglich : Bool
  /-- § 1 Abs 2 Z 2: gegenüber einem unbestimmten Personenkreis beworben. -/
  beworben : Bool
  /-- § 1 Abs 2 Z 3: Mitgliedschaft nur zum Zweck der Teilnahme erworben. -/
  mitgliedschaftNurFuerTeilnahme : Bool
  /-- § 1 Abs 3: Familienfeier. -/
  familienfeier : Bool
  /-- § 1 Abs 3: Firmenfeier für Betriebsangehörige innerhalb der Räume und Liegenschaften des Betriebes. -/
  firmenfeierImBetrieb : Bool
  /-- § 1 Abs 3: ausschließlich persönlich geladene Gäste in bestimmungsgemäßer Verwendung eines privaten Haushaltes. -/
  geladeneGaesteImHaushalt : Bool
  /-- § 2 Abs 1 und 2: Ausnahme vom Anwendungsbereich (Katalog, Wertung). -/
  ausnahmeAbs1Abs2 : Wertung := .offen
  /-- § 2 Abs 3: Veranstaltung in gewerblicher Betriebsanlage, für die schon eine der Veranstaltungsart entsprechende
      Betriebsanlagengenehmigung besteht. -/
  betriebsanlageMitGenehmigung : Wertung := .offen
  /-- § 2 Abs 4: musikalische Darbietung in traditioneller Art in einem Buschenschankbetrieb durch anwesende Musikerinnen und Musiker. -/
  buschenschankMusik : Wertung := .offen
  /-- § 4 Abs 1 Z 1: Besucherinnen und Besucher, die insgesamt gleichzeitig teilnehmen können. -/
  gleichzeitigGesamt : Nat
  /-- § 4 Abs 1 Z 2: Besucherinnen und Besucher, die in Räumlichkeiten oder in Zelten gleichzeitig teilnehmen können. -/
  gleichzeitigInRaeumenOderZelten : Nat
  /-- § 4 Abs 1 Z 3: Besucherinnen und Besucher, die in unter dem Erdgeschoß liegenden Räumlichkeiten gleichzeitig teilnehmen können. -/
  gleichzeitigUnterErdgeschoss : Nat
  /-- § 4 Abs 2 Z 1: Theateraufführung in Räumlichkeiten oder Zelten. -/
  theater : Bool
  /-- § 4 Abs 2 Z 1: Besucherinnen und Besucher der Theateraufführung, die gleichzeitig teilnehmen können. -/
  theaterGleichzeitig : Nat
  /-- § 4 Abs 2 Z 2: Betrieb eines Kinos. -/
  kino : Bool
  /-- § 4 Abs 2 Z 3: Filmvorführung oder ähnliche Projektion im Freien oder in Zelten. -/
  filmImFreienOderZelt : Bool
  /-- § 4 Abs 2 Z 4, erster Fall: Musikdarbietung im Freien oder in Zelten, bei der die Grenzwerte nach § 23 Abs 3 überschritten
      werden sollen. -/
  musikFreiesGrenzwertUeberschritten : Bool
  /-- § 4 Abs 2 Z 4, zweiter Fall: Musik in Räumen, bei der wegen der Lautstärke mit einer unzumutbaren Belästigung der
      Nachbarschaft zu rechnen ist (Wertung). -/
  musikRaumBelaestigung : Wertung := .offen
  /-- § 4 Abs 2 Z 5 und § 5 Z 4: Schaustellereinrichtung. -/
  schaustellereinrichtung : Bool
  /-- § 4 Abs 2 Z 5: im Umherziehen (§ 14) aufgestellt. -/
  imUmherziehen : Bool
  /-- § 4 Abs 2 Z 5 und § 5 Z 4: einfacher fliegender Bau oder einfache Anlage in einem Volksbelustigungsort ohne Gefährdung der
      Schutzinteressen des § 18 Abs 1 (Wertung, siehe Rechtsprechung Ra 2023/02/0015). -/
  einfacherBau : Wertung := .offen
  /-- § 4 Abs 2 Z 6: Betrieb einer Veranstaltungsstätte, die der regelmäßigen Durchführung sportlicher Veranstaltungen vor
      Publikum dient. -/
  sportstaette : Bool
  /-- § 4 Abs 2 Z 7: Zirkusvorführung oder Luftakrobatikveranstaltung. -/
  zirkusOderLuftakrobatik : Bool
  /-- § 4 Abs 2 Z 8: offenes Feuer, pyrotechnische Gegenstände, Laser oder Waffen werden verwendet (vorgesehen). -/
  feuerPyroLaserWaffen : Bool
  /-- § 4 Abs 2 Z 9: Striptease- oder Peepshow. -/
  stripteaseOderPeepshow : Bool
  /-- § 4 Abs 2 Z 10, erster Fall: besonderes Gefahrenpotenzial für die Schutzinteressen des § 18 Abs 1 (Wertung). -/
  besonderesGefahrenpotenzial : Wertung := .offen
  /-- § 4 Abs 2 Z 10, zweiter Fall: Aufbauten, Gegenstände oder technische Einrichtungen, für die besondere Sachkenntnisse erforderlich
      sind (Wertung). -/
  besondereSachkenntnisse : Wertung := .offen
  /-- § 5 Z 1: Musikdarbietung im Freien oder in Zelten. -/
  musikImFreienOderZelt : Bool
  /-- § 5 Z 1, § 23 Abs 8: Die Veranstaltungsstätte wurde bereits dafür (für Musik im Freien oder in Zelten) als geeignet festgestellt. -/
  staetteGeeignetFestgestellt : Bool
  /-- § 5 Z 2: Aufstellung einer bereits bewilligten mobilen Anlage im Rahmen einer Bewilligung nach § 13 Abs 1 Z 1. -/
  aufstellungBewilligteMobileAnlage : Bool
  /-- § 5 Z 3: Aufstellung von Unterhaltungsspielapparaten im Rahmen einer Bewilligung nach § 13 Abs 1 Z 2. -/
  aufstellungSpielapparate : Bool
  /-- § 15 Abs 6: Es werden ausschließlich Kinderunterhaltungsapparate, rein mechanische Geräte oder Apparate zum Zweck des sportlichen
      Wettbewerbs aufgestellt (dann löst die Aufstellung keine Anmeldung und keine Anzeige aus). -/
  nurApparateNachAbs6 : Bool
  /-- § 5 Z 4: Die Anlage steht in einem Volksbelustigungsort (§ 36). -/
  inVolksbelustigungsort : Bool

namespace Veranstaltung

/-- Ein Muster ohne jede Eigenschaft, dessen Wertungen alle verneint sind, damit Beispiele nur die Felder nennen müssen, auf die
    es ankommt. Keine Voreinstellung der Struktur, nur eine Vorlage für Beispiele und Tests. -/
def muster : Veranstaltung :=
  { am := ⟨2027, 1, 1⟩, strassenkunst := .nein, nurApparateNachAbs6 := false, allgemeinZugaenglich := true, beworben := true, mitgliedschaftNurFuerTeilnahme := false,
    familienfeier := false, firmenfeierImBetrieb := false, geladeneGaesteImHaushalt := false,
    ausnahmeAbs1Abs2 := .nein, betriebsanlageMitGenehmigung := .nein, buschenschankMusik := .nein,
    gleichzeitigGesamt := 0, gleichzeitigInRaeumenOderZelten := 0, gleichzeitigUnterErdgeschoss := 0,
    theater := false, theaterGleichzeitig := 0, kino := false, filmImFreienOderZelt := false,
    musikFreiesGrenzwertUeberschritten := false, musikRaumBelaestigung := .nein,
    schaustellereinrichtung := false, imUmherziehen := false, einfacherBau := .nein,
    sportstaette := false, zirkusOderLuftakrobatik := false, feuerPyroLaserWaffen := false,
    stripteaseOderPeepshow := false, besonderesGefahrenpotenzial := .nein, besondereSachkenntnisse := .nein,
    musikImFreienOderZelt := false, staetteGeeignetFestgestellt := false,
    aufstellungBewilligteMobileAnlage := false, aufstellungSpielapparate := false,
    inVolksbelustigungsort := false }

/-- **§ 1 Abs 2 und 3:** Öffentlich ist eine Veranstaltung, wenn einer der drei Fälle des Abs 2 vorliegt und kein Fall des Abs 3
    (nicht öffentlich „jedenfalls“) zutrifft. Der Vorrang des Abs 3 steht im Wortlaut („jedenfalls“); dass ohne einen Fall des Abs 2
    nicht öffentlich vorliegt, ist eine Lesart (siehe Dateikopf). -/
def oeffentlich (v : Veranstaltung) : Bool :=
  !(v.familienfeier || v.firmenfeierImBetrieb || v.geladeneGaesteImHaushalt) &&
    (v.allgemeinZugaenglich || v.beworben || v.mitgliedschaftNurFuerTeilnahme)

/-- **§ 2 Abs 3 und 4:** Betriebsanlage mit Genehmigung oder traditionelle Buschenschankmusik: weder Eignungsfeststellung noch
    Anmeldung noch Anzeige. -/
def befreit (v : Veranstaltung) : Wertung := oder v.betriebsanlageMitGenehmigung v.buschenschankMusik

/-- Sind die Zahlen überhaupt möglich (unter dem Erdgeschoß ⊂ Räume oder Zelte ⊂ insgesamt, Theaterbesucher ⊂ insgesamt, Grenzwerte
    im Freien nur bei Musik im Freien)? -/
def plausibel (v : Veranstaltung) : Bool :=
  decide (v.gleichzeitigUnterErdgeschoss ≤ v.gleichzeitigInRaeumenOderZelten) &&
    decide (v.gleichzeitigInRaeumenOderZelten ≤ v.gleichzeitigGesamt) &&
    (!v.theater || decide (v.theaterGleichzeitig ≤ v.gleichzeitigGesamt)) &&
    (!v.musikFreiesGrenzwertUeberschritten || v.musikImFreienOderZelt)

/-- Beantwortet das Modell die Veranstaltung: Stichtag ab 1. Juli 2025 und mögliche Zahlen. -/
def beantwortbar (v : Veranstaltung) : Bool := Geltung.seit2025 v.am && v.plausibel

/-- **§ 4 Abs 1:** Eine der drei Schwellen (300 gesamt, 200 in Räumen oder Zelten, 120 unter dem Erdgeschoß; jeweils „oder mehr“)
    ist erreicht. -/
def schwelleAbs1 (v : Veranstaltung) : Bool :=
  decide (300 ≤ v.gleichzeitigGesamt) || decide (200 ≤ v.gleichzeitigInRaeumenOderZelten) ||
    decide (120 ≤ v.gleichzeitigUnterErdgeschoss)

/-- **§ 4 Abs 2 Z 1, 2, 3, 4 (erster Fall), 6, 7, 8 und 9:** feststehende Fälle der Anmeldepflicht auch unter den Schwellen des
    Abs 1 (Theater: „mehr als 50“). -/
def festerFallAbs2 (v : Veranstaltung) : Bool :=
  (v.theater && decide (50 < v.theaterGleichzeitig)) || v.kino || v.filmImFreienOderZelt ||
    v.musikFreiesGrenzwertUeberschritten || v.sportstaette || v.zirkusOderLuftakrobatik ||
    v.feuerPyroLaserWaffen || v.stripteaseOderPeepshow

/-- **§ 4 Abs 2 Z 5 und § 5 Z 4:** Einfacher fliegender Bau oder einfache Anlage **in einem Volksbelustigungsort** (Ort und Wertung). -/
def einfacherBauImVolksbelustigungsort (v : Veranstaltung) : Wertung :=
  und (ofBool v.inVolksbelustigungsort) v.einfacherBau

/-- **§ 4 Abs 2 Z 5:** Schaustellereinrichtung, die weder im Umherziehen aufgestellt wird noch ein einfacher fliegender Bau ist
    (die Verneinung des einfachen Baus ist eine Wertung). -/
def schaustellereiAbs2Z5 (v : Veranstaltung) : Wertung :=
  und (ofBool (v.schaustellereinrichtung && !v.imUmherziehen)) (nicht (v.einfacherBauImVolksbelustigungsort))

/-- **§ 4 Abs 1 und 2:** Erfüllt die Veranstaltung einen Fall des § 4 Abs 1 oder Abs 2 (ohne Rücksicht auf Öffentlichkeit, Befreiung und
    Ausnahme)? Dreiwertig: ein feststehender Fall entscheidet, auch wenn Wertungen offen sind. -/
def anmeldeGrundW (v : Veranstaltung) : Wertung :=
  oder (ofBool (v.schwelleAbs1 || v.festerFallAbs2))
    (oder v.musikRaumBelaestigung
      (oder v.schaustellereiAbs2Z5 (oder v.besonderesGefahrenpotenzial v.besondereSachkenntnisse)))

/-- **§ 4 (Anmeldepflicht):** Muss die Veranstaltung vorher angemeldet werden? `ja`, wenn sie öffentlich ist, nicht befreit ist
    (§ 2 Abs 3 und 4), nicht unter eine Ausnahme nach § 2 Abs 1 und 2 fällt und einen Fall des § 4 Abs 1 oder Abs 2 erfüllt. Die
    Verknüpfung ist die dreiwertige Logik von `Grundlagen.Wertung`. -/
def anmeldepflichtW (v : Veranstaltung) : Wertung :=
  if v.beantwortbar then
    und (ofBool v.oeffentlich) (und (nicht v.strassenkunst) (und (nicht v.befreit) (und (nicht v.ausnahmeAbs1Abs2) v.anmeldeGrundW)))
  else .offen

/-- **§ 5 (Anzeigepflicht):** Muss der Behörde angezeigt werden? `ja`, wenn die Veranstaltung öffentlich, nicht befreit und nicht
    ausgenommen ist und einen Fall des § 5 erfüllt: Z 1 Musik im Freien oder in Zelten ohne bereits festgestellte Eignung der Stätte,
    die **nicht anmeldepflichtig** ist; Z 2 und 3 Aufstellung bewilligter Anlagen und Spielapparate; Z 4 einfacher fliegender Bau in
    einem Volksbelustigungsort (Wertung). „Nicht anmeldepflichtig“ steht nur in Z 1; Z 2 bis 4 gelten nach dem Wortlaut ohne diesen
    Vorbehalt (§ 14 Abs 3, § 15 Abs 3, § 36 Abs 4). Gegenlesart: § 3 Abs 1 teilt in anmelde- und anzeigepflichtige Veranstaltungen ein,
    als schlössen sie einander aus; dieser Lesart folgt das Modell nicht. -/
def anzeigepflichtW (v : Veranstaltung) : Wertung :=
  if v.beantwortbar then
    und (ofBool v.oeffentlich)
      (und (nicht v.strassenkunst)
        (und (und (nicht v.befreit) (nicht v.ausnahmeAbs1Abs2))
          (oder (und (ofBool (v.musikImFreienOderZelt && !v.staetteGeeignetFestgestellt)) (nicht v.anmeldeGrundW))
            (oder (ofBool (v.aufstellungBewilligteMobileAnlage || (v.aufstellungSpielapparate && !v.nurApparateNachAbs6)))
              v.einfacherBauImVolksbelustigungsort))))
  else .offen

end Veranstaltung

open Veranstaltung

/-! ## Sätze -/

/-- **Satz (Monotonie):** Wird eine offene Wertung entschieden, kann die Anmeldepflicht nur von `offen` zu `ja` oder `nein` werden,
    sie wird nie von `ja` zu `nein`: Entscheidet jemand die Wertungen (Ausnahme nach § 2 Abs 1 und 2, Lärm, einfacher Bau, Gefahrenpotenzial,
    Sachkenntnisse; die Befreiung bleibt unverändert), bleibt
    ein schon entschiedenes Ergebnis stehen. -/
theorem anmeldepflicht_monoton (v v' : Veranstaltung)
    (h1 : v.ausnahmeAbs1Abs2 ⊑ v'.ausnahmeAbs1Abs2) (h2 : v.musikRaumBelaestigung ⊑ v'.musikRaumBelaestigung)
    (h3 : v.einfacherBau ⊑ v'.einfacherBau) (h4 : v.besonderesGefahrenpotenzial ⊑ v'.besonderesGefahrenpotenzial)
    (h5 : v.besondereSachkenntnisse ⊑ v'.besondereSachkenntnisse) (h6 : v.strassenkunst ⊑ v'.strassenkunst)
    (hp : v.beantwortbar = v'.beantwortbar)
    (hf : v.oeffentlich = v'.oeffentlich) (hb : v.befreit = v'.befreit) (hs : v.schwelleAbs1 = v'.schwelleAbs1)
    (hz : v.festerFallAbs2 = v'.festerFallAbs2) (hu : v.imUmherziehen = v'.imUmherziehen)
    (hsch : v.schaustellereinrichtung = v'.schaustellereinrichtung) (hv : v.inVolksbelustigungsort = v'.inVolksbelustigungsort) :
    v.anmeldepflichtW ⊑ v'.anmeldepflichtW := by
  unfold anmeldepflichtW anmeldeGrundW schaustellereiAbs2Z5 einfacherBauImVolksbelustigungsort
  rw [hp, hf, hb, hs, hz, hu, hsch, hv]
  split
  · exact und_mono (verfeinert_refl _) (und_mono (nicht_mono h6) (und_mono (verfeinert_refl _)
      (und_mono (nicht_mono h1)
        (oder_mono (verfeinert_refl _)
          (oder_mono h2 (oder_mono (und_mono (verfeinert_refl _) (nicht_mono (und_mono (verfeinert_refl _) h3)))
            (oder_mono h4 h5)))))))
  · exact verfeinert_refl _

/-- **Satz (feststehend schlägt offen):** Ist die Veranstaltung beantwortbar, keine Straßenkunst, öffentlich, nicht befreit und nicht ausgenommen und steht ein fester
    Fall des § 4 Abs 1 oder Abs 2 fest, ist die Anmeldepflicht `ja`, gleichgültig, wie die Wertungen zu Lärm, einfachem Bau, Gefahrenpotenzial und Sachkenntnissen ausgehen. -/
theorem anmeldepflicht_feststehend_schlaegt_offen (v : Veranstaltung) (hp : v.beantwortbar = true) (hk : v.strassenkunst = .nein)
    (ho : v.oeffentlich = true) (hb : v.befreit = .nein)
    (hn : v.ausnahmeAbs1Abs2 = .nein) (hf : v.schwelleAbs1 = true ∨ v.festerFallAbs2 = true) :
    v.anmeldepflichtW = .ja := by
  unfold anmeldepflichtW anmeldeGrundW
  have hfest : (v.schwelleAbs1 || v.festerFallAbs2) = true := by
    rcases hf with h | h <;> simp [h]
  rw [hp, hk, ho, hb, hn, hfest]
  simp [und, oder, nicht, ofBool]

/-- **Satz (Straßenkunst):** Straßenkunst ist nie anmelde- oder anzeigepflichtig (§ 35 Abs 4), sobald die Veranstaltung beantwortbar ist. -/
theorem strassenkunst_nie_pflichtig (v : Veranstaltung) (hp : v.beantwortbar = true) (hk : v.strassenkunst = .ja) :
    v.anmeldepflichtW = .nein ∧ v.anzeigepflichtW = .nein := by
  unfold anmeldepflichtW anzeigepflichtW
  rw [hp, hk]
  cases v.oeffentlich <;> simp [und, nicht, ofBool]

/-- **Satz (Ausnahme offen):** Ist eine öffentliche, nicht befreite Veranstaltung an einer festen Schwelle oder in einem festen Fall
    und die Ausnahme nach § 2 Abs 1 und 2 offen, ist die Anmeldepflicht `offen`: Auch bei 5 000 Personen (fester Fall des Abs 1) steht sie erst fest, wenn die Ausnahme entschieden ist. -/
theorem ausnahme_offen_laesst_anmeldung_offen (v : Veranstaltung) (hp : v.beantwortbar = true) (hk : v.strassenkunst = .nein)
    (ho : v.oeffentlich = true) (hb : v.befreit = .nein)
    (hn : v.ausnahmeAbs1Abs2 = .offen) (hf : v.schwelleAbs1 = true ∨ v.festerFallAbs2 = true) :
    v.anmeldepflichtW = .offen := by
  unfold anmeldepflichtW anmeldeGrundW
  have hfest : (v.schwelleAbs1 || v.festerFallAbs2) = true := by
    rcases hf with h | h <;> simp [h]
  rw [hp, hk, ho, hb, hn, hfest]
  simp [und, oder, nicht, ofBool]

/-- **Satz (§ 1 Abs 3, nicht öffentlich „jedenfalls“):** Eine Familienfeier, eine Firmenfeier im Betrieb oder eine Feier im privaten
    Haushalt ist für jede Besucherzahl und jede Ausgestaltung nicht anmeldepflichtig und nicht anzeigepflichtig. -/
theorem nicht_oeffentlich_nie_anmeldepflichtig (v : Veranstaltung) (hp : v.beantwortbar = true)
    (h : v.familienfeier = true ∨ v.firmenfeierImBetrieb = true ∨ v.geladeneGaesteImHaushalt = true) :
    v.anmeldepflichtW = .nein ∧ v.anzeigepflichtW = .nein := by
  have ho : v.oeffentlich = false := by
    unfold oeffentlich
    rcases h with h | h | h <;> simp [h]
  unfold anmeldepflichtW anzeigepflichtW
  rw [hp, ho]
  simp [und, ofBool]

/-- **Satz (§ 2 Abs 3 und 4):** Steht die Befreiung fest, ist die Veranstaltung weder anmelde- noch anzeigepflichtig. -/
theorem befreit_nie_anmeldepflichtig (v : Veranstaltung) (hp : v.beantwortbar = true) (h : v.befreit = .ja) :
    v.anmeldepflichtW = .nein ∧ v.anzeigepflichtW = .nein := by
  unfold anmeldepflichtW anzeigepflichtW
  rw [hp, h]
  cases v.oeffentlich <;> cases v.strassenkunst <;> simp [und, nicht, ofBool]

/-- **Satz (§ 5 Z 1):** Wo nur die Musik im Freien (Z 1) in Betracht kommt (keine Aufstellung nach Z 2 bis 4), ist eine Veranstaltung nie
    zugleich anmelde- und anzeigepflichtig. -/
theorem musik_nie_beide (v : Veranstaltung) (h2 : v.aufstellungBewilligteMobileAnlage = false) (h3 : v.aufstellungSpielapparate = false)
    (h4 : v.inVolksbelustigungsort = false) : ¬ (v.anmeldepflichtW = .ja ∧ v.anzeigepflichtW = .ja) := by
  intro ⟨ha, hz⟩
  unfold anmeldepflichtW at ha
  unfold anzeigepflichtW einfacherBauImVolksbelustigungsort at hz
  rw [h2, h3, h4] at hz
  simp only [Bool.false_and, Bool.or_self] at hz
  split at ha
  case isFalse => exact absurd ha (by decide)
  case isTrue hp =>
  rw [ite_eq_left hp] at hz
  generalize nicht v.strassenkunst = s at ha hz
  generalize ofBool v.oeffentlich = a at ha hz
  generalize nicht v.befreit = f at ha hz
  generalize nicht v.ausnahmeAbs1Abs2 = b at ha hz
  generalize v.anmeldeGrundW = g at ha hz
  generalize ofBool (v.musikImFreienOderZelt && !v.staetteGeeignetFestgestellt) = m at hz
  generalize v.einfacherBau = e at hz
  revert ha hz
  cases a <;> cases s <;> cases f <;> cases b <;> cases g <;> cases m <;> cases e <;> decide

/-- **Satz (feststehend schlägt offen, Anzeige):** Steht ein fester Fall des § 4 fest und kommt nur Z 1 in Betracht, ist die Veranstaltung
    nicht anzeigepflichtig, auch wenn Befreiung und Ausnahme offen sind. -/
theorem anzeigepflicht_feststehend_nein (v : Veranstaltung) (hp : v.beantwortbar = true) (h2 : v.aufstellungBewilligteMobileAnlage = false)
    (h3 : v.aufstellungSpielapparate = false) (h4 : v.inVolksbelustigungsort = false)
    (hf : v.schwelleAbs1 = true ∨ v.festerFallAbs2 = true) : v.anzeigepflichtW = .nein := by
  have hg : v.anmeldeGrundW = .ja := by
    unfold anmeldeGrundW
    have hfest : (v.schwelleAbs1 || v.festerFallAbs2) = true := by
      rcases hf with h | h <;> simp [h]
    rw [hfest]
    simp [oder, ofBool]
  unfold anzeigepflichtW einfacherBauImVolksbelustigungsort
  rw [hp, hg, h2, h3, h4]
  simp only [Bool.false_and, Bool.or_self]
  generalize v.befreit = f
  generalize v.ausnahmeAbs1Abs2 = b
  generalize v.strassenkunst = s
  generalize ofBool (v.musikImFreienOderZelt && !v.staetteGeeignetFestgestellt) = m
  generalize v.einfacherBau = e
  cases v.oeffentlich <;> cases s <;> cases f <;> cases b <;> cases m <;> cases e <;> decide

/-- **Satz (§ 4 Abs 1 Z 1):** Ist bei `n` Personen eine Schwelle des Abs 1 erreicht, dann auch bei `m ≥ n` (nur die Schwelle, nicht die
    Anmeldepflicht insgesamt). -/
theorem schwelle_mono_besucher (v : Veranstaltung) (n m : Nat) (h : n ≤ m)
    (hs : { v with gleichzeitigGesamt := n }.schwelleAbs1 = true) :
    { v with gleichzeitigGesamt := m }.schwelleAbs1 = true := by
  unfold schwelleAbs1 at *
  simp only [decide_eq_true_eq, Bool.or_eq_true] at *
  omega

/-! ## Grenzen beidseitig -/

/-- § 4 Abs 1 Z 1: 300 Personen gleichzeitig („oder mehr“) sind anmeldepflichtig, 299 nicht. -/
theorem grenze_gesamt_300 :
    (muster.anmeldepflichtW = .nein) ∧
    ({ muster with gleichzeitigGesamt := 299 }.anmeldepflichtW = .nein) ∧
    ({ muster with gleichzeitigGesamt := 300 }.anmeldepflichtW = .ja) := by
  decide

/-- § 4 Abs 1 Z 2: 200 Personen in Räumen oder Zelten sind anmeldepflichtig, 199 nicht. -/
theorem grenze_raeume_200 :
    ({ muster with gleichzeitigGesamt := 199, gleichzeitigInRaeumenOderZelten := 199 }.anmeldepflichtW = .nein) ∧
    ({ muster with gleichzeitigGesamt := 200, gleichzeitigInRaeumenOderZelten := 200 }.anmeldepflichtW = .ja) := by
  decide

/-- § 4 Abs 1 Z 3: 120 Personen in Räumen unter dem Erdgeschoß sind anmeldepflichtig, 119 nicht. -/
theorem grenze_keller_120 :
    ({ muster with gleichzeitigGesamt := 119, gleichzeitigInRaeumenOderZelten := 119, gleichzeitigUnterErdgeschoss := 119 }.anmeldepflichtW = .nein) ∧
    ({ muster with gleichzeitigGesamt := 120, gleichzeitigInRaeumenOderZelten := 120, gleichzeitigUnterErdgeschoss := 120 }.anmeldepflichtW = .ja) := by
  decide

/-- § 4 Abs 2 Z 1: Ein Theater mit 50 Besucherinnen und Besuchern ist nicht anmeldepflichtig („mehr als 50“), eines mit 51 schon. -/
theorem grenze_theater_50 :
    ({ muster with theater := true, theaterGleichzeitig := 50, gleichzeitigGesamt := 50 }.anmeldepflichtW = .nein) ∧
    ({ muster with theater := true, theaterGleichzeitig := 51, gleichzeitigGesamt := 51 }.anmeldepflichtW = .ja) := by
  decide

/-! ## Nicht-Leerheit: jeder Ausgang jeder Entscheidung -/

/-- Beispiel: Eine Familienfeier mit 400 geladenen Gästen im Festsaal ist nach § 1 Abs 3 nicht öffentlich, also weder anmelde- noch
    anzeigepflichtig; dieselbe Feier öffentlich beworben (kein Fall des Abs 3) ist anmeldepflichtig. -/
theorem beispiel_familienfeier :
    let feier : Veranstaltung := { muster with familienfeier := true, gleichzeitigGesamt := 400 }
    feier.oeffentlich = false ∧ feier.anmeldepflichtW = .nein ∧ feier.anzeigepflichtW = .nein ∧
    { muster with gleichzeitigGesamt := 400 }.anmeldepflichtW = .ja := by
  decide

/-- Beispiel (Z 8, Ra 2026/02/0041): Eine Veranstaltung mit 80 Personen und vorgesehener Pyrotechnik ist anmeldepflichtig,
    obwohl sie unter allen Schwellen des Abs 1 bleibt. Anwendung der Rechtsprechung auf eine kleine Veranstaltung. -/
theorem pyro_vorgesehen_anmeldepflichtig :
    { muster with gleichzeitigGesamt := 80, feuerPyroLaserWaffen := true }.anmeldepflichtW = .ja := by
  decide

/-- Beispiel (§ 5 Z 1): Ein Konzert im Freien mit 150 Personen und ohne festgestellte Eignung ist anzeigepflichtig; mit festgestellter
    Eignung der Stätte nicht. Bei 300 Personen ist es anmeldepflichtig, nicht anzeigepflichtig. -/
theorem beispiel_musik_im_freien :
    let k : Veranstaltung := { muster with musikImFreienOderZelt := true, gleichzeitigGesamt := 150 }
    k.anzeigepflichtW = .ja ∧ k.anmeldepflichtW = .nein ∧
    { k with staetteGeeignetFestgestellt := true }.anzeigepflichtW = .nein ∧
    { k with gleichzeitigGesamt := 300 }.anmeldepflichtW = .ja ∧
    { k with gleichzeitigGesamt := 300 }.anzeigepflichtW = .nein := by
  decide

/-- Beispiel (Ra 2023/02/0015): Eine Kindereisenbahn (Schaustellereinrichtung, nicht im Umherziehen, im Volksbelustigungsort):
    Solange die Einordnung als einfacher Bau offen ist, ist die Pflicht offen; ist sie `ja`, besteht Anzeigepflicht; ist sie `nein`,
    Anmeldepflicht. -/
theorem einfacherBau_anzeige :
    let kb : Veranstaltung :=
      { muster with schaustellereinrichtung := true, inVolksbelustigungsort := true, einfacherBau := .offen }
    kb.anmeldepflichtW = .offen ∧ kb.anzeigepflichtW = .offen ∧
    { kb with einfacherBau := .ja }.anzeigepflichtW = .ja ∧ { kb with einfacherBau := .ja }.anmeldepflichtW = .nein ∧
    { kb with einfacherBau := .nein }.anmeldepflichtW = .ja := by
  decide

/-- Beispiel (§ 4 Abs 2 Z 5): Ist die Schaustellereinrichtung kein einfacher Bau (Wertung `nein`), ist sie anmeldepflichtig; im
    Umherziehen aufgestellt nicht (dort gilt § 14 mit der persönlichen Bewilligung). -/
theorem schaustellerei_ohne_einfachen_bau_anmeldepflichtig :
    let s : Veranstaltung := { muster with schaustellereinrichtung := true, einfacherBau := .nein }
    s.anmeldepflichtW = .ja ∧ { s with imUmherziehen := true }.anmeldepflichtW = .nein ∧
    { s with einfacherBau := .ja }.anmeldepflichtW = .ja ∧
    { s with einfacherBau := .ja, inVolksbelustigungsort := true }.anmeldepflichtW = .nein := by
  decide

/-- Beispiel (§ 2 Abs 3 und 4): In einer Betriebsanlage mit passender Genehmigung ist auch eine Veranstaltung mit 500 Personen
    weder anmelde- noch anzeigepflichtig; dasselbe gilt für Buschenschankmusik. -/
theorem beispiel_betriebsanlage :
    { muster with gleichzeitigGesamt := 500, betriebsanlageMitGenehmigung := .ja }.anmeldepflichtW = .nein ∧
    { muster with musikImFreienOderZelt := true, buschenschankMusik := .ja }.anzeigepflichtW = .nein ∧
    { muster with gleichzeitigGesamt := 500, betriebsanlageMitGenehmigung := .offen }.anmeldepflichtW = .offen := by
  decide

/-- Beispiel (Anzeige bei offener Ausnahme): 300 Personen und Musik im Freien, Ausnahme nach § 2 Abs 1 und 2 offen: Die Anmeldepflicht ist
    offen, die Anzeigepflicht aber entschieden `nein` (entweder ausgenommen oder anmeldepflichtig). -/
theorem beispiel_anzeige_bei_offener_ausnahme :
    let k : Veranstaltung :=
      { muster with musikImFreienOderZelt := true, gleichzeitigGesamt := 300, ausnahmeAbs1Abs2 := .offen }
    k.anmeldepflichtW = .offen ∧ k.anzeigepflichtW = .nein := by
  decide

/-- Beispiel (Ausnahme offen): Ein öffentliches Fest mit 400 Personen, bei dem offen ist, ob es unter eine Ausnahme nach § 2 Abs 1
    und 2 fällt: Die Anmeldepflicht ist offen. -/
theorem beispiel_ausnahme_offen_wrvg :
    { muster with gleichzeitigGesamt := 400, ausnahmeAbs1Abs2 := .offen }.anmeldepflichtW = .offen ∧
    { muster with gleichzeitigGesamt := 400, ausnahmeAbs1Abs2 := .ja }.anmeldepflichtW = .nein := by
  decide

/-- Beispiel (§ 5 Z 2 gegen Z 1): Eine bewilligte mobile Anlage, die 300 Personen fasst, ist nach dem Wortlaut anmeldepflichtig und
    anzuzeigen; Musik im Freien mit 300 Personen ist nur anmeldepflichtig. -/
example : { muster with aufstellungBewilligteMobileAnlage := true, gleichzeitigGesamt := 300 }.anmeldepflichtW = .ja ∧
    { muster with aufstellungBewilligteMobileAnlage := true, gleichzeitigGesamt := 300 }.anzeigepflichtW = .ja ∧
    { muster with musikImFreienOderZelt := true, gleichzeitigGesamt := 300 }.anzeigepflichtW = .nein := by decide

/-- Beispiel (§ 5 Z 3): Spielapparate bei 300 Personen: anmeldepflichtig und anzuzeigen. -/
example : { muster with aufstellungSpielapparate := true, gleichzeitigGesamt := 300 }.anmeldepflichtW = .ja ∧
    { muster with aufstellungSpielapparate := true, gleichzeitigGesamt := 300 }.anzeigepflichtW = .ja := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Stichtag, Straßenkunst, Spielapparate nach § 15 Abs 6, unmögliche Zahlen): Vor dem 1. Juli 2025 und bei mehr Personen in
    Räumen als insgesamt gibt es keine Antwort; Straßenmusik ist weder anmelde- noch anzeigepflichtig, ungeklärt bleibt sie offen; rein
    mechanische Geräte lösen die Anzeige nach § 5 Z 3 nicht aus. -/
theorem beispiel_stichtag_und_strassenkunst :
    { muster with am := ⟨2025, 6, 30⟩, gleichzeitigGesamt := 400 }.anmeldepflichtW = .offen ∧
    { muster with am := ⟨2025, 7, 1⟩, gleichzeitigGesamt := 400 }.anmeldepflichtW = .ja ∧
    { muster with gleichzeitigGesamt := 100, gleichzeitigInRaeumenOderZelten := 200 }.anmeldepflichtW = .offen ∧
    { muster with musikImFreienOderZelt := true, strassenkunst := .ja }.anzeigepflichtW = .nein ∧
    { muster with musikImFreienOderZelt := true, strassenkunst := .offen }.anzeigepflichtW = .offen ∧
    { muster with aufstellungSpielapparate := true }.anzeigepflichtW = .ja ∧
    { muster with aufstellungSpielapparate := true, nurApparateNachAbs6 := true }.anzeigepflichtW = .nein := by decide

example : { muster with strassenkunst := .ja, gleichzeitigGesamt := 400 }.anmeldepflichtW = .nein :=
  (strassenkunst_nie_pflichtig _ (by decide) rfl).1

/-! ## Die allgemeinen Sätze an Daten -/

/-- Ein öffentliches Fest mit 400 Personen. -/
def beispielFest : Veranstaltung := { muster with gleichzeitigGesamt := 400 }

example : beispielFest.anmeldepflichtW ⊑ beispielFest.anmeldepflichtW :=
  anmeldepflicht_monoton _ _ (verfeinert_refl _) (verfeinert_refl _) (verfeinert_refl _) (verfeinert_refl _) (verfeinert_refl _)
    (verfeinert_refl _) rfl rfl rfl rfl rfl rfl rfl rfl
example : beispielFest.anmeldepflichtW = .ja :=
  anmeldepflicht_feststehend_schlaegt_offen _ (by decide) rfl rfl rfl rfl (Or.inl rfl)
example : { beispielFest with ausnahmeAbs1Abs2 := .offen }.anmeldepflichtW = .offen :=
  ausnahme_offen_laesst_anmeldung_offen _ (by decide) rfl rfl rfl rfl (Or.inl rfl)
example : { beispielFest with familienfeier := true }.anmeldepflichtW = .nein :=
  (nicht_oeffentlich_nie_anmeldepflichtig _ (by decide) (Or.inl rfl)).1
example : { beispielFest with buschenschankMusik := .ja }.anzeigepflichtW = .nein :=
  (befreit_nie_anmeldepflichtig _ (by decide) rfl).2
example : ¬ (beispielFest.anmeldepflichtW = .ja ∧ beispielFest.anzeigepflichtW = .ja) := musik_nie_beide _ rfl rfl rfl
example : beispielFest.anzeigepflichtW = .nein := anzeigepflicht_feststehend_nein _ (by decide) rfl rfl rfl (Or.inl rfl)
example : { muster with gleichzeitigGesamt := 450 }.schwelleAbs1 = true :=
  schwelle_mono_besucher muster 300 450 (by decide) (by decide)

/-! ## Grenzfälle -/

/-- Mehr Theaterbesucher als Besucher insgesamt sind nicht möglich; vor dem 1. Juli 2025 antwortet auch die Anzeigepflicht nicht. -/
example : { muster with theater := true, theaterGleichzeitig := 60 }.plausibel = false := by decide
example : { muster with am := ⟨2025, 6, 30⟩ }.anzeigepflichtW = .offen := by decide

end AustrianLawLean.WrVG.Anmeldung

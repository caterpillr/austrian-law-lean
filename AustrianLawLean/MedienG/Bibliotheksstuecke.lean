import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichtexemplare: Druckwerke und sonstige Medienwerke (§§ 43, 43a, 44, 45 MedienG, Pflichtablieferungsverordnung)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. MedienG (Gesetzesnummer `10000719`): § 1 (`NOR40104327`), § 43
(`NOR40065033`), § 43a (`NOR40277088`), § 44 (`NOR40104332`), § 45 (`NOR40139212`), § 50 (`NOR40229363`).

Pflichtablieferungsverordnung, BGBl. II Nr. 271/2009 in der Fassung BGBl. II Nr. 95/2010 (Gesetzesnummer `20006424`): § 1
(`NOR40116928`), § 2 (`NOR40109610`), § 3 (`NOR40109611`), § 4 (`NOR40109612`), § 5 (`NOR40109613`), § 6 (`NOR40109614`), § 7
(`NOR40109615`), § 8 (`NOR40109616`), § 9 (`NOR40109617`), § 10 (`NOR40109618`), § 11 (`NOR40109619`), § 12 (`NOR40109620`).

**Ab wann:** Das Modul rechnet die geltende Fassung; Fristen beantwortet es nur für einen Beginn ab dem 27. März 2010 (§ 1 der
Verordnung in der heutigen Fassung). Davor antwortet es nicht.

Zitate:
* **§ 1 Abs 1 Z 3 MedienG:** „„Medienwerk“: ein zur Verbreitung an einen größeren Personenkreis bestimmter, in einem
  Massenherstellungsverfahren in Medienstücken vervielfältigter Träger von Mitteilungen oder Darbietungen mit gedanklichem Inhalt“.
* **§ 1 Abs 1 Z 5 MedienG:** „„periodisches Medienwerk oder Druckwerk“: ein Medienwerk oder Druckwerk, das unter demselben Namen in
  fortlaufenden Nummern wenigstens viermal im Kalenderjahr in gleichen oder ungleichen Abständen erscheint und dessen einzelne
  Nummern, mag auch jede ein in sich abgeschlossenes Ganzes bilden, durch ihren Inhalt im Zusammenhang stehen“.
* **§ 1 Abs 1 Z 8 lit b MedienG:** „sonst die inhaltliche Gestaltung eines Medienwerks besorgt und dessen Herstellung und
  Verbreitung entweder besorgt oder veranlasst“.
* **§ 43 Abs 1 MedienG:** „Von jedem Druckwerk, das im Inland verlegt wird oder erscheint, hat der Medieninhaber eine durch
  Verordnung zu bestimmende Anzahl von Stücken“.
* **§ 43 Abs 2 MedienG:** „Die Anbietungs- und Ablieferungspflicht nach Abs. 1 trifft den Hersteller eines Druckwerkes, wenn dieses
  im Ausland verlegt wird und erscheint, jedoch im Inland hergestellt wird.“
* **§ 43 Abs 3 MedienG:** „Der Anbietungspflicht bei periodischen Druckwerken wird auch dadurch entsprochen, daß das Druckwerk beim
  erstmaligen Erscheinen zum laufenden Bezug angeboten wird.“
* **§ 43 Abs 4 Satz 3 MedienG:** „Die Stückzahl darf insgesamt bei periodischen Druckwerken nicht mehr als zwölf, sonst nicht mehr
  als sieben betragen.“
* **§ 43a Abs 1 MedienG:** „Der Anbietungs- und Ablieferungspflicht gemäß § 43 unterliegen auch sonstige Medienwerke mit Ausnahme
  von Schallträgern und Trägern von Laufbildern (Filmwerken oder kinematographischen Erzeugnissen).“
* **§ 43a Abs 4 MedienG:** „§ 43 Abs. 4 ist mit der Maßgabe anzuwenden, dass insgesamt die Anzahl der abzuliefernden Stücke nicht
  mehr als fünf betragen darf.“
* **§ 44 Abs 1 MedienG:** „Der Ablieferungspflicht nach § 43 Abs. 1 Z 1 und § 43a hat der Medieninhaber binnen einem Monat nach
  Beginn der Verbreitung, der Hersteller in den Fällen des § 43 Abs. 2 binnen einem Monat ab Herstellung nachzukommen.“ Und:
  „dem Verlangen der Bibliotheken nach Übermittlung ist binnen einem weiteren Monat ab Einlangen der Aufforderung zu entsprechen.“
* **§ 44 Abs 3 MedienG:** „Werden Druckwerke, deren Ladenpreis den Betrag von 145 Euro übersteigt, nicht binnen sechs Wochen
  zurückgestellt, so hat die empfangsberechtigte Stelle die Hälfte des Ladenpreises zu vergüten.“
* **§ 44 Abs 4 MedienG:** „Werden sonstige Medienwerke, deren Ladenpreis den Betrag von 72 Euro übersteigt, nicht binnen sechs
  Wochen zurückgestellt, so hat die empfangsberechtigte Stelle die Hälfte des Ladenpreises zu vergüten.“
* **§ 45 Abs 2 MedienG:** „Wer der ihm nach § 43, § 43a oder aufgrund eines nach Abs. 1 erlassenen Bescheides obliegenden
  Ablieferungs- oder Anbietungspflicht nicht nachkommt, begeht eine Verwaltungsübertretung“; „mit Geldstrafe bis zu 2 180 Euro zu
  bestrafen.“
* **§ 45 Abs 4 MedienG:** „Eine Strafbarkeit nach Abs. 2 oder 3 besteht nicht, wenn die Tat mit gerichtlicher Strafe bedroht ist.“
* **§ 1 Pflichtablieferungsverordnung:** „folgende Anzahl von Bibliotheksstücken auf eigene Kosten abzuliefern“ (Tabelle in
  `stellenDruck`).
* **§ 5 Pflichtablieferungsverordnung:** „Für die im § 50 Z 4 MedienG angeführten Druckwerke gelten die §§ 1 bis 4 nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 24. Dezember 2026 (`ris.py judikatur "MedienG §43"`, `§43a`, `§44`, `§45` bei OGH, VwGH, VfGH und LVwG; Volltextsuchen
»Pflichtablieferung«, »Ablieferungspflicht Nationalbibliothek«, »Bibliotheksstücke Mediengesetz«):
* **VwGH 98/01/0290** (7. 9. 2000, `ECLI:AT:VWGH:2000:1998010290.X02`), zur Verordnung 1981 und zum Betrag in Schilling: »Von diesem
  Ausnahmefall abgesehen ist demnach kostenlos, AUF EIGENE KOSTEN iSd § 1 der Verordnung BGBl Nr 544/1981, abzuliefern«
  (`vwgh_eigene_kosten`).
* **LVwG NÖ LVwG-AV-1123/001-2023** (9. 12. 2023, `ECLI:AT:LVWGNI:2023:LVwG.AV.1123.001.2023`): Der Bescheid, der die Ablieferung
  aufträgt, muss eine Frist zur Erfüllung bestimmen; ohne Frist wurde er aufgehoben. Nicht modelliert.

## Befunde

* **Sieben Stück bei Zeitschriften, fünf bei Büchern, drei bei Datenträgern** (`stueckzahl_druck`, `stueckzahl_medien`): In jedem
  Bundesland gehen periodische Druckwerke mit 7 Stück, sonstige Druckwerke mit 5 Stück an drei Stellen; dazu kommen die beiden
  Angebote an die Parlamentsbibliothek und die Bibliothek des Bundeskanzleramts. Auch mit den Angeboten bleiben die gesetzlichen
  Höchstzahlen (12, 7, 5) eingehalten (`hoechstzahlen`).
* **Vorarlberg und Tirol teilen sich eine Universitätsbibliothek** (`vorarlberg_universitaet`).
* **Kleine Werke gehen nur an die Nationalbibliothek** (`kleinwerk_nur_nationalbibliothek`): Für Schülerzeitungen, Vereins- und
  Amtsblätter als Hilfsmittel und ähnliches gelten die §§ 1 bis 4 der Verordnung nicht.
* **Bücher nur bei hohem Preis vergütet** (`keine_verguetung_bis_grenze`): Bis 145 Euro (sonstige Medienwerke: 72 Euro) gibt es für das
  abgelieferte Stück nichts, außer beim Datenträger der nachgewiesene Lizenzaufwand. Für kleine Werke nach § 50 Z 4 gilt § 44 nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 50 MedienG wendet auf kleine Werke der Z 4 nur § 43 Abs 4 an, nicht die §§ 44 und 45; die Verordnung ordnet für einige davon
  dennoch die Ablieferung an die Nationalbibliothek an, ohne eine eigene Frist zu nennen. Das Modell rechnet: keine Vergütung nach § 44,
  keine Strafe nach § 45 (beide Bestimmungen sind nicht anzuwenden); die Frist bleibt offen (`frist_kleinwerk_offen`).
  Gegenlesart zur Strafe: Die Ablieferung werde über § 43 Abs 4 Satz 2 doch zu einer Pflicht »nach § 43«, die § 45 Abs 2 erfasst. Das
  Modell folgt ihr nicht, weil § 50 die Strafbestimmung selbst nicht anwendet und eine Strafe eine anwendbare Strafnorm braucht.
* § 43 Abs 2 verpflichtet den Hersteller bei Verlag im Ausland; § 50 Z 1 nimmt Medien ausländischer Medienunternehmen aus, außer sie
  werden fast nur im Inland verbreitet. Bei einem ausländischen Medienunternehmen ohne diese Ausnahme antwortet das Modell mit ‚keine
  Pflicht‘ (§ 50 wendet die §§ 43 bis 45 dann nicht an); bei unentschiedener Verbreitung offen.
* Ob die angebotenen Stücke in die Höchstzahlen des § 43 Abs 4 zählen, sagt der Wortlaut nicht; beide Lesarten sind eingehalten.

## Nicht modelliert

* Die Verwaltungsbehörde und das Verfahren nach § 45 Abs 1 (Bescheid auf Antrag der Bibliothek) und die Strafe für Bibliotheken
  (§ 45 Abs 3); Ausstattungsfragen (§ 4 der Verordnung), Mehrteiligkeit nach unterschiedlichen Datenträgern (§ 11).
* Ob ein Werk als Hilfsmittel dient, ob es an einen größeren Personenkreis bestimmt ist, und die Einordnung als sonstiges Medienwerk,
  wenn die Verordnung sie nicht nennt (§ 43a Abs 3: Feststellung auf Antrag).
* Landesgesetze und Studienrecht (Abschlussarbeiten).
* @nicht-modelliert 10000719/p45/abs1, 10000719/p45/abs3: Verfahren vor der Behörde und Strafe der Bibliotheken.
* @nicht-modelliert 10000719/p1/abs1/satz1, 10000719/p1/abs1/z1, 10000719/p1/abs1/z1a, 10000719/p1/abs1/z2, 10000719/p1/abs1/z4, 10000719/p1/abs1/z5a, 10000719/p1/abs1/z6, 10000719/p1/abs1/z7, 10000719/p1/abs1/z9, 10000719/p1/abs1/z10, 10000719/p1/abs1/z11, 10000719/p1/abs1/z12, 10000719/p1/abs2: Begriffsbestimmungen, die hier nicht rechnen; ‚periodisches elektronisches Medium‘ siehe `MedienG/Impressum`, die Art des Werks ist Eingabe.
* @nicht-modelliert 10000719/p43/abs4/satz1, 10000719/p43/abs4/satz2: Richtlinien für die Verordnung; die Ergebnisse stehen in der Verordnung.
* @nicht-modelliert 10000719/p43a/abs2: Verordnungsermächtigung.
* @nicht-modelliert 10000719/p44/abs2: Ausstattung der abzuliefernden Stücke.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 43a, 44, 45 MedienG, Pflichtablieferungsverordnung, VwGH 98/01/0290 | `stueckzahl_druck`, `hoechstzahlen`, `vorarlberg_universitaet`, `kleinwerk_nur_nationalbibliothek`, `keine_verguetung_bis_grenze`, `strafe_hoechstens_pflichtexemplar`

namespace AustrianLawLean.MedienG.Bibliotheksstuecke

open AustrianLawLean.Grundlagen (Bundesland Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)

/-- Die Bibliotheken, die §§ 1, 2, 8 und 9 der Verordnung und § 43 Abs 1 MedienG nennen. -/
inductive Bibliothek where
  | nationalbibliothek
  | parlamentsbibliothek
  /-- Administrative Bibliothek des Bundeskanzleramtes (§ 43 Abs 1 Z 2; Verordnung: ‚des Bundes‘). -/
  | administrativeBibliothek
  | landesbibliothekBurgenland
  | landesbibliothekKaernten
  | landesbibliothekNiederoesterreich
  | landesbibliothekOberoesterreich
  | landesarchivSalzburg
  | landesbibliothekSteiermark
  | landesarchivTirol
  | landesbibliothekVorarlberg
  | wienbibliothek
  | universitaetWien
  | universitaetKlagenfurt
  | universitaetLinz
  | universitaetSalzburg
  | universitaetGraz
  | universitaetInnsbruck
  deriving DecidableEq, Repr

/-- § 1 der Verordnung: je Bundesland die Bibliotheken mit der Stückzahl für periodische und für sonstige Druckwerke.
@key 20006424/p1 -/
def stellenDruck : Bundesland → List (Bibliothek × Nat × Nat)
  | .burgenland => [(.nationalbibliothek, 2, 2), (.landesbibliothekBurgenland, 3, 2), (.universitaetWien, 2, 1)]
  | .kaernten => [(.nationalbibliothek, 2, 2), (.landesbibliothekKaernten, 2, 1), (.universitaetKlagenfurt, 3, 2)]
  | .niederoesterreich => [(.nationalbibliothek, 2, 2), (.landesbibliothekNiederoesterreich, 3, 2), (.universitaetWien, 2, 1)]
  | .oberoesterreich => [(.nationalbibliothek, 2, 2), (.landesbibliothekOberoesterreich, 3, 2), (.universitaetLinz, 2, 1)]
  | .salzburg => [(.nationalbibliothek, 2, 2), (.landesarchivSalzburg, 2, 1), (.universitaetSalzburg, 3, 2)]
  | .steiermark => [(.nationalbibliothek, 2, 2), (.landesbibliothekSteiermark, 2, 1), (.universitaetGraz, 3, 2)]
  | .tirol => [(.nationalbibliothek, 2, 2), (.landesarchivTirol, 2, 1), (.universitaetInnsbruck, 3, 2)]
  | .vorarlberg => [(.nationalbibliothek, 2, 2), (.landesbibliothekVorarlberg, 3, 2), (.universitaetInnsbruck, 2, 1)]
  | .wien => [(.nationalbibliothek, 2, 2), (.wienbibliothek, 2, 1), (.universitaetWien, 3, 2)]

/-- § 8 der Verordnung: sonstige Medienwerke gehen an die Nationalbibliothek und zwei Bibliotheken des Landes, je ein Stück.
@key 20006424/p8 -/
def stellenMedien : Bundesland → List (Bibliothek × Nat)
  | l => (stellenDruck l).map fun x => (x.1, 1)

/-- §§ 2 Abs 1 und 9 Abs 1 der Verordnung: je ein Stück an die Parlamentsbibliothek und die Administrative Bibliothek anbieten.
@key 20006424/p2/abs1, 20006424/p9/abs1 -/
def angebote : List (Bibliothek × Nat) := [(.parlamentsbibliothek, 1), (.administrativeBibliothek, 1)]

/-- Art des Werks. Schallträger und Träger von Laufbildern (Filme) sind nach § 43a Abs 1 ausgenommen. -/
inductive Werkart where
  /-- Periodisches Druckwerk (Zeitung, Zeitschrift; § 1 Abs 1 Z 4 und 5). -/
  | periodischesDruckwerk
  /-- Sonstiges Druckwerk (Buch, Broschüre; § 1 Abs 1 Z 4). -/
  | druckwerk
  /-- Sonstiges Medienwerk, das der Ablieferung unterliegt (§ 43a, §§ 6 und 7 der Verordnung: etwa CD-ROM, DVD). -/
  | sonstigesMedienwerk
  /-- Reiner Schallträger oder Träger von Laufbildern (§ 43a Abs 1). -/
  | tonOderFilmtraeger
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 5: ‚periodisch‘ setzt denselben Namen, fortlaufende Nummern, mindestens vier Ausgaben im Kalenderjahr und inhaltlichen
    Zusammenhang voraus; der Zusammenhang ist eine Wertung.
@key 10000719/p1/abs1/z5 -/
def periodisch (gleicherName fortlaufendeNummern : Bool) (ausgabenImJahr : Nat) (zusammenhang : Wertung) : Wertung :=
  if gleicherName && fortlaufendeNummern && decide (4 ≤ ausgabenImJahr) then zusammenhang else .nein

/-- § 1 Abs 1 Z 3 und Z 8 lit b: Ist, wer ein Werk selbst gestaltet und Herstellung und Verbreitung besorgt oder veranlasst, Medieninhaber
    eines Medienwerks? Ob das Werk für einen größeren Personenkreis bestimmt ist und in Massenherstellung vervielfältigt wird, ist eine
    Wertung. Bei Gestaltung oder Veranlassung durch andere sagt lit b nichts Nein (andere lit), daher `offen`.
@key 10000719/p1/abs1/z3, 10000719/p1/abs1/z8 -/
def selbstverlegerIstMedieninhaber (gestaltet herstellungUndVerbreitungVeranlasst : Bool)
    (groessererPersonenkreis massenherstellung : Wertung) : Wertung :=
  if gestaltet && herstellungUndVerbreitungVeranlasst then
    match groessererPersonenkreis, massenherstellung with
    | .nein, _ => .nein
    | _, .nein => .nein
    | .ja, .ja => .ja
    | _, _ => .offen
  else .offen

/-- §§ 6 und 7 der Verordnung: elektronische Datenträger. -/
inductive Datentraeger where
  /-- Weiterentwicklung eines Druckwerks: Schrift oder Standbilder, daneben auch Wort, Ton oder Laufbilder. -/
  | druckwerkWeiterentwicklung
  /-- Computerspiel mit pädagogischer oder wissensvermittelnder Ausrichtung. -/
  | lernspiel
  /-- Nur Anwendungs- und Betriebsprogramme. -/
  | nurProgramme
  /-- Primär reine Unterhaltung, ohne gedankliche Inhalte mitzuteilen (§ 7 der Verordnung). -/
  | unterhaltungOhneMitteilung
  /-- Reiner Schallträger oder Träger von Laufbildern. -/
  | tonOderFilm
  /-- Von der Verordnung nicht genannt. -/
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis zur Einordnung eines Datenträgers. -/
inductive Einordnung where
  | ablieferungspflichtig
  | ausgenommen
  /-- § 43a Abs 3: Der Bundesminister stellt auf Antrag fest, ob die Pflicht besteht. -/
  | feststellungAufAntrag
  deriving DecidableEq, Repr

/-- § 43a Abs 1 bis 3 MedienG, §§ 6 und 7 der Verordnung.
@key 10000719/p43a/abs1, 10000719/p43a/abs3, 20006424/p6, 20006424/p7 -/
def einordnung : Datentraeger → Einordnung
  | .druckwerkWeiterentwicklung => .ablieferungspflichtig
  | .lernspiel => .ablieferungspflichtig
  | .nurProgramme => .ausgenommen
  | .unterhaltungOhneMitteilung => .ausgenommen
  | .tonOderFilm => .ausgenommen
  | .andere => .feststellungAufAntrag

/-- § 50 MedienG: Werke, auf die die Ablieferung nicht anzuwenden ist.
@key 10000719/p50/t1, 10000719/p50/z1, 10000719/p50/z2, 10000719/p50/z3, 10000719/p50/s1 -/
inductive Herkunft where
  | gewoehnlich
  /-- Z 1: Medium eines ausländischen Medienunternehmens; die Wertung sagt, ob es fast nur im Inland verbreitet wird. -/
  | auslaendischesMedienunternehmen (fastNurImInland : Wertung)
  /-- Z 2: von einem fremden Staat oder einer zwischenstaatlichen Einrichtung. -/
  | fremderStaatOderOrganisation
  /-- Z 3: amtliche Werke der Gesetzgebung, Hoheitsverwaltung oder Gerichtsbarkeit. -/
  | amtlich
  deriving DecidableEq, Repr

/-- Kleine Werke nach § 50 Z 4, für die nach §§ 5 und 12 der Verordnung nur die Nationalbibliothek zählt.
@key 10000719/p50/z4 -/
inductive Kleinwerk where
  | schuelerzeitung
  /-- Kursbuch oder Fahrplan, nicht vorwiegend innerbetrieblich. -/
  | kursbuchOderFahrplan
  /-- Zum Anschlagen bestimmtes Druckwerk des geselligen Lebens (nur Druckwerke, § 5 Z 3). -/
  | aushang
  /-- Hilfsmittel im kulturellen, wissenschaftlichen, religiösen Leben oder im Vereinsleben. -/
  | vereinsOderKulturHilfsmittel
  /-- Hilfsmittel im Wirtschaftsleben außer Werbeprospekten und Beilagen (nur Druckwerke, § 5 Z 5). -/
  | wirtschaftHilfsmittel
  /-- Werbeprospekte, Preislisten, Preis- und Auktionskataloge zum Buch-, Kunst-, Landkarten-, Musikalien-, Antiquitäten- und
      Briefmarkenhandel und zum Handel mit Ton- und Bildträgern (§ 5 Z 6, § 12 Z 4). -/
  | handelskatalog
  /-- Werbematerial, Preisinformationen und Auktionskataloge zum Tourismus (§ 12 Z 4; nur als sonstiges Medienwerk). -/
  | tourismusWerbung
  /-- Hilfsmittel eines Amtes oder einer Interessenvertretung, nicht zum inneren Dienstgebrauch gekennzeichnet. -/
  | amtlichesHilfsmittel
  /-- Anderes Hilfsmittel des § 50 Z 4 (etwa häusliches oder geselliges Leben, Verkehr, Fahrscheine). -/
  | sonstigesHilfsmittel
  deriving DecidableEq, Repr

/-- §§ 5 und 12 der Verordnung: Geht das kleine Werk trotzdem an die Nationalbibliothek? Aushänge und Wirtschaftshilfsmittel nennt nur
    § 5 (Druckwerke), den Tourismus nur § 12 (sonstige Medienwerke).
@key 20006424/p5, 20006424/p12 -/
def kleinwerkAnNationalbibliothek (druckwerk : Bool) : Kleinwerk → Bool
  | .schuelerzeitung | .kursbuchOderFahrplan | .vereinsOderKulturHilfsmittel | .handelskatalog | .amtlichesHilfsmittel => true
  | .aushang | .wirtschaftHilfsmittel => druckwerk
  | .tourismusWerbung => !druckwerk
  | .sonstigesHilfsmittel => false

/-- Die Angaben zu einem Werk, das veröffentlicht wird. -/
structure Werk where
  art : Werkart
  herkunft : Herkunft
  /-- Kleines Werk nach § 50 Z 4, oder keines. -/
  klein : Option Kleinwerk
  /-- Wird das Werk im Inland verlegt oder erscheint es hier? -/
  inlandVerlegtOderErscheint : Bool
  /-- Wird es im Inland hergestellt? -/
  inlandHergestellt : Bool
  /-- Bundesland des ersten inländischen Verlags- oder Erscheinungsorts, beim Hersteller des Herstellungsorts (§§ 1, 3, 8, 10 der
      Verordnung). -/
  land : Bundesland

/-- Wer verpflichtet ist. -/
inductive Pflichtiger where
  | medieninhaber
  | hersteller
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 2 (für sonstige Medienwerke über § 43a): der Medieninhaber bei Verlag oder Erscheinen im Inland, sonst der
    Hersteller bei Herstellung im Inland. `none`: Diese Bestimmungen begründen keine Pflicht.
@key 10000719/p43/abs1/satz1, 10000719/p43/abs2 -/
def pflichtiger (inlandVerlegtOderErscheint inlandHergestellt : Bool) : Option Pflichtiger :=
  if inlandVerlegtOderErscheint then some .medieninhaber
  else if inlandHergestellt then some .hersteller else none

/-- Ergebnis: was abzuliefern und anzubieten ist. -/
inductive Umfang where
  /-- Nach den §§ 43 bis 45 MedienG und der Verordnung nichts. -/
  | keine
  /-- Das Modell entscheidet nicht (Verbreitung nach § 50 Z 1 unentschieden). -/
  | offen
  | pflicht (wer : Pflichtiger) (abliefern anbieten : List (Bibliothek × Nat))
  deriving DecidableEq, Repr

/-- Die Ablieferungsstellen nach Art des Werks. -/
def abzuliefern (art : Werkart) (land : Bundesland) : List (Bibliothek × Nat) :=
  match art with
  | .periodischesDruckwerk => (stellenDruck land).map fun x => (x.1, x.2.1)
  | .druckwerk => (stellenDruck land).map fun x => (x.1, x.2.2)
  | .sonstigesMedienwerk => stellenMedien land
  | .tonOderFilmtraeger => []

/-- Zum Nationalbibliotheksanteil: nur das, was an die Nationalbibliothek geht. -/
def nurNationalbibliothek (l : List (Bibliothek × Nat)) : List (Bibliothek × Nat) :=
  l.filter fun x => x.1 == .nationalbibliothek

/-- Die Ablieferungs- und Anbietungspflicht für ein Werk. Reine Ton- und Filmträger (§ 43a Abs 1), amtliche und fremdstaatliche Werke
    (§ 50 Z 2 und 3) lösen nichts aus; kleine Werke (§ 50 Z 4) nur die Ablieferung an die Nationalbibliothek, wo die Verordnung sie nennt.
@key 10000719/p43/abs1/z1, 10000719/p43/abs1/z2 -/
def pflicht (w : Werk) : Umfang :=
  match w.art with
  | .tonOderFilmtraeger => .keine
  | _ =>
    match pflichtiger w.inlandVerlegtOderErscheint w.inlandHergestellt with
    | none => .keine
    | some wer =>
      match w.herkunft with
      | .fremderStaatOderOrganisation => .keine
      | .amtlich => .keine
      | .auslaendischesMedienunternehmen .nein => .keine
      | .auslaendischesMedienunternehmen .offen => .offen
      | _ =>
        match w.klein with
        | none => .pflicht wer (abzuliefern w.art w.land) angebote
        | some k =>
          if kleinwerkAnNationalbibliothek (decide (w.art ≠ .sonstigesMedienwerk)) k then
            .pflicht wer (nurNationalbibliothek (abzuliefern w.art w.land)) []
          else .keine

/-- Zahl der Stücke in einer Liste. -/
def summe (l : List (Bibliothek × Nat)) : Nat := (l.map Prod.snd).sum

/-- In jedem Bundesland sind von einem periodischen Druckwerk 7 und von einem anderen Druckwerk 5 Stück abzuliefern, an je drei Stellen,
    darunter die Nationalbibliothek mit 2 Stück. -/
theorem stueckzahl_druck (l : Bundesland) :
    summe (abzuliefern .periodischesDruckwerk l) = 7 ∧ summe (abzuliefern .druckwerk l) = 5 ∧
    (abzuliefern .druckwerk l).length = 3 ∧ (.nationalbibliothek, 2) ∈ abzuliefern .druckwerk l := by
  cases l <;> decide

/-- Von einem sonstigen Medienwerk sind es überall drei Stück (je eines an drei Stellen). -/
theorem stueckzahl_medien (l : Bundesland) :
    summe (abzuliefern .sonstigesMedienwerk l) = 3 ∧ (abzuliefern .sonstigesMedienwerk l).length = 3 := by
  cases l <;> decide

/-- Die gesetzlichen Höchstzahlen (§ 43 Abs 4: 12 und 7; § 43a Abs 4: 5) sind auch dann eingehalten, wenn die beiden angebotenen Stücke
    mitgezählt werden.
@key 10000719/p43/abs4/satz3, 10000719/p43a/abs4 -/
theorem hoechstzahlen (l : Bundesland) :
    summe (abzuliefern .periodischesDruckwerk l) + summe angebote ≤ 12 ∧
    summe (abzuliefern .druckwerk l) + summe angebote ≤ 7 ∧
    summe (abzuliefern .sonstigesMedienwerk l) + summe angebote ≤ 5 := by
  cases l <;> decide

/-- Alle neun Länder in der Reihenfolge der Verordnung. -/
def alleLaender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Die Stellen nach der Nationalbibliothek: je Land die Landesstelle und die Universitätsbibliothek. Kein Land teilt seine Landesstelle
    mit einem anderen; die Universitätsbibliothek Wien bekommt das Stück aus Burgenland, Niederösterreich und Wien, die
    Universitätsbibliothek Innsbruck das aus Tirol und Vorarlberg. -/
theorem zuordnung_je_land :
    alleLaender.map (fun l => (stellenDruck l).map Prod.fst) =
      [[.nationalbibliothek, .landesbibliothekBurgenland, .universitaetWien],
       [.nationalbibliothek, .landesbibliothekKaernten, .universitaetKlagenfurt],
       [.nationalbibliothek, .landesbibliothekNiederoesterreich, .universitaetWien],
       [.nationalbibliothek, .landesbibliothekOberoesterreich, .universitaetLinz],
       [.nationalbibliothek, .landesarchivSalzburg, .universitaetSalzburg],
       [.nationalbibliothek, .landesbibliothekSteiermark, .universitaetGraz],
       [.nationalbibliothek, .landesarchivTirol, .universitaetInnsbruck],
       [.nationalbibliothek, .landesbibliothekVorarlberg, .universitaetInnsbruck],
       [.nationalbibliothek, .wienbibliothek, .universitaetWien]] := by
  decide

/-- Angeboten wird je ein Stück an die Parlamentsbibliothek und an die Administrative Bibliothek. -/
theorem angebot_an_beide :
    angebote = [(.parlamentsbibliothek, 1), (.administrativeBibliothek, 1)] ∧ summe angebote = 2 := by
  decide

/-- Das Universitätsstück aus Vorarlberg geht nach Innsbruck, wie das aus Tirol. -/
theorem vorarlberg_universitaet :
    (.universitaetInnsbruck, 1) ∈ abzuliefern .druckwerk .vorarlberg ∧
    (.universitaetInnsbruck, 2) ∈ abzuliefern .druckwerk .tirol := by
  decide

/-- Ein kleines Werk geht höchstens an die Nationalbibliothek und wird nie dem Parlament angeboten. -/
theorem kleinwerk_nur_nationalbibliothek (w : Werk) (k : Kleinwerk) (h : w.klein = some k) (wer : Pflichtiger)
    (a b : List (Bibliothek × Nat)) (p : pflicht w = .pflicht wer a b) :
    b = [] ∧ ∀ x ∈ a, x.1 = .nationalbibliothek := by
  unfold pflicht at p
  rw [h] at p
  split at p
  · cases p
  split at p
  · cases p
  split at p <;> try (cases p; done)
  simp only at p
  split at p
  · cases p
    refine ⟨rfl, fun x hx => ?_⟩
    simp only [nurNationalbibliothek, List.mem_filter] at hx
    simpa using hx.2
  · cases p

/-- Ohne Verlag, Erscheinen und Herstellung im Inland besteht keine Pflicht. -/
theorem ohne_inland_keine (w : Werk) (h1 : w.inlandVerlegtOderErscheint = false) (h2 : w.inlandHergestellt = false)
    : pflicht w = .keine := by
  unfold pflicht
  split
  · rfl
  simp [pflichtiger, h1, h2]

/-- Ein im Ausland verlegtes, hier hergestelltes Werk trifft den Hersteller. -/
theorem auslandsverlag_hersteller (w : Werk) (h1 : w.inlandVerlegtOderErscheint = false) (h2 : w.inlandHergestellt = true)
    (hk : w.herkunft = .gewoehnlich) (hn : w.klein = none) (ha : w.art = .druckwerk) :
    pflicht w = .pflicht .hersteller (abzuliefern .druckwerk w.land) angebote := by
  simp [pflicht, hk, pflichtiger, h1, h2, hn, ha]

/-- Ein Muster: ein Buch im Selbstverlag aus Wien. -/
def musterBuch : Werk :=
  { art := .druckwerk, herkunft := .gewoehnlich, klein := none, inlandVerlegtOderErscheint := true, inlandHergestellt := true,
    land := .wien }

/-- Beispiele für jeden Ausgang. -/
example :
    pflicht musterBuch =
      .pflicht .medieninhaber [(.nationalbibliothek, 2), (.wienbibliothek, 1), (.universitaetWien, 2)] angebote ∧
    pflicht { musterBuch with art := .periodischesDruckwerk, land := .steiermark } =
      .pflicht .medieninhaber [(.nationalbibliothek, 2), (.landesbibliothekSteiermark, 2), (.universitaetGraz, 3)] angebote ∧
    pflicht { musterBuch with art := .tonOderFilmtraeger } = .keine ∧
    pflicht { musterBuch with herkunft := .amtlich } = .keine ∧
    pflicht { musterBuch with herkunft := .fremderStaatOderOrganisation } = .keine ∧
    pflicht { musterBuch with herkunft := .auslaendischesMedienunternehmen .nein } = .keine ∧
    pflicht { musterBuch with herkunft := .auslaendischesMedienunternehmen .offen } = .offen ∧
    (pflicht { musterBuch with herkunft := .auslaendischesMedienunternehmen .ja }) = pflicht musterBuch ∧
    pflicht { musterBuch with art := .periodischesDruckwerk, klein := some .vereinsOderKulturHilfsmittel } =
      .pflicht .medieninhaber [(.nationalbibliothek, 2)] [] ∧
    pflicht { musterBuch with klein := some .sonstigesHilfsmittel } = .keine ∧
    pflicht { musterBuch with klein := some .tourismusWerbung } = .keine ∧
    (pflicht { musterBuch with art := .sonstigesMedienwerk, klein := some .tourismusWerbung }) =
      .pflicht .medieninhaber [(.nationalbibliothek, 1)] [] ∧
    pflicht (Werk.mk .druckwerk (.auslaendischesMedienunternehmen .offen) none false false .wien) = .keine ∧
    pflicht { musterBuch with art := .sonstigesMedienwerk, klein := some .wirtschaftHilfsmittel } = .keine ∧
    (pflicht { musterBuch with klein := some .wirtschaftHilfsmittel }) =
      .pflicht .medieninhaber [(.nationalbibliothek, 2)] [] := by
  decide

example :
    periodisch true true 4 .ja = .ja ∧ periodisch true true 3 .ja = .nein ∧ periodisch false true 12 .ja = .nein ∧
    periodisch true false 12 .ja = .nein ∧ periodisch true true 12 .offen = .offen ∧
    selbstverlegerIstMedieninhaber true true .ja .ja = .ja ∧ selbstverlegerIstMedieninhaber true true .nein .ja = .nein ∧
    selbstverlegerIstMedieninhaber true true .ja .nein = .nein ∧ selbstverlegerIstMedieninhaber true true .offen .ja = .offen ∧
    selbstverlegerIstMedieninhaber false true .ja .ja = .offen ∧ einordnung .lernspiel = .ablieferungspflichtig ∧
    einordnung .druckwerkWeiterentwicklung = .ablieferungspflichtig ∧ einordnung .nurProgramme = .ausgenommen ∧
    einordnung .unterhaltungOhneMitteilung = .ausgenommen ∧ einordnung .tonOderFilm = .ausgenommen ∧
    einordnung .andere = .feststellungAufAntrag := by
  decide

/-! ## Angebot, Fristen -/

/-- § 43 Abs 3, §§ 2 Abs 2 und 9 Abs 2 der Verordnung: Bei periodischen Werken genügt es auch, das Werk beim ersten Erscheinen zum
    laufenden Bezug anzubieten. `none`: Weder so noch als Einzelangebot angeboten.
@key 10000719/p43/abs3, 20006424/p2/abs2, 20006424/p9/abs2 -/
def angebotErfuellt (periodischesWerk einzelnAngeboten beimErstenErscheinenZumBezug : Bool) : Bool :=
  einzelnAngeboten || (periodischesWerk && beimErstenErscheinenZumBezug)

/-- Ein Einzelbuch wird nicht durch ein Bezugsangebot erfüllt, eine Zeitschrift schon. -/
theorem bezugsangebot_nur_periodisch :
    angebotErfuellt false false true = false ∧ angebotErfuellt true false true = true ∧
    angebotErfuellt false true false = true ∧ angebotErfuellt true false false = false := by
  decide

/-- § 1 der Verordnung in der heutigen Fassung. -/
def fassungAb : Datum := ⟨2010, 3, 27⟩

/-- Das Ende einer Monatsfrist ab einem Tag: derselbe Tag im Folgemonat, bei freiem Tag nach Art 5 EuFrÜb der nächste Werktag
    (Karfreitag offen). `none`: Beginn vor der heutigen Fassung. -/
def monatsfristEnde (ab : Datum) : Option Ende :=
  if Datum.lt ab fassungAb then none
  else some (Regel.art5.ende (argKalender .offen) (Datum.plusMonate ab 1).toTag)

/-- § 44 Abs 1 Satz 1: Ablieferungsfrist ab Beginn der Verbreitung (Medieninhaber) oder ab Herstellung (Hersteller). § 44 Abs 1 Satz 2
    zweiter Halbsatz verwendet dieselbe Rechnung ab Einlangen der Aufforderung zur Übermittlung.
@key 10000719/p44/abs1 -/
def ablieferungsfristEnde (wer : Pflichtiger) (beginnVerbreitung herstellung : Datum) : Option Ende :=
  match wer with
  | .medieninhaber => monatsfristEnde beginnVerbreitung
  | .hersteller => monatsfristEnde herstellung

/-- § 44 Abs 1 Satz 2: dem Verlangen nach Übermittlung binnen eines weiteren Monats ab Einlangen. -/
def uebermittlungsfristEnde (einlangen : Datum) : Option Ende := monatsfristEnde einlangen

/-- War die Ablieferung rechtzeitig? `offen` bei offenem Fristende, vor der heutigen Fassung keine Antwort. -/
def rechtzeitig (frist : Option Ende) (tag : Datum) : Option Wertung :=
  frist.map fun e => e.rechtzeitig tag.toTag

/-- Was das Modell zur Frist eines Werks sagt: die drei Lagen ohne Ende bleiben auseinander. -/
inductive Fristlage where
  /-- Nach den §§ 43 bis 45 und der Verordnung ist nichts abzuliefern. -/
  | keinePflicht
  /-- Schon die Pflicht ist offen (§ 50 Z 1). -/
  | pflichtOffen
  /-- Kleines Werk: § 5 der Verordnung nennt keine Frist, § 50 wendet § 44 nicht an. -/
  | kleinwerkFristOffen
  /-- Beginn vor der heutigen Fassung. -/
  | vorFassung
  | ende (e : Ende)
  deriving DecidableEq, Repr

/-- Die Frist eines Werks nach § 44 Abs 1, soweit das Modell eine kennt. -/
def fristFuer (w : Werk) (beginnVerbreitung herstellung : Datum) : Fristlage :=
  match pflicht w with
  | .keine => .keinePflicht
  | .offen => .pflichtOffen
  | .pflicht wer _ _ =>
    match w.klein with
    | some _ => .kleinwerkFristOffen
    | none =>
      match ablieferungsfristEnde wer beginnVerbreitung herstellung with
      | none => .vorFassung
      | some e => .ende e

/-- Für kleine Werke gibt das Modell nie ein Fristende. -/
theorem frist_kleinwerk_offen (w : Werk) (k : Kleinwerk) (h : w.klein = some k) (a b : Datum) (e : Ende) :
    fristFuer w a b ≠ .ende e := by
  unfold fristFuer
  split <;> simp [h]

/-- Beispiele: Verbreitung ab 15. Jänner 2027 (Montag, 15. Februar), ab 26. November 2026 (Ende am Samstag, 26. Dezember: nächster
    Werktag Montag, 28. Dezember) und ab 31. Jänner 2027 (Ende 28. Februar ist Sonntag, also 1. März); Hersteller ab Herstellung. -/
example :
    ablieferungsfristEnde .medieninhaber ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    ablieferungsfristEnde .medieninhaber ⟨2026, 11, 26⟩ ⟨2026, 11, 1⟩ = some (.am (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    ablieferungsfristEnde .medieninhaber ⟨2027, 1, 31⟩ ⟨2027, 1, 1⟩ = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧
    ablieferungsfristEnde .hersteller ⟨2027, 1, 15⟩ ⟨2027, 1, 4⟩ = some (.am (Datum.toTag ⟨2027, 2, 4⟩)) ∧
    ablieferungsfristEnde .medieninhaber ⟨2010, 3, 26⟩ ⟨2010, 3, 1⟩ = none ∧
    ablieferungsfristEnde .medieninhaber ⟨2010, 3, 27⟩ ⟨2010, 3, 1⟩ = some (.am (Datum.toTag ⟨2010, 4, 27⟩)) ∧
    ablieferungsfristEnde .medieninhaber ⟨2027, 2, 26⟩ ⟨2027, 2, 1⟩ =
      some (.offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩)) ∧
    rechtzeitig (ablieferungsfristEnde .medieninhaber ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩) ⟨2027, 2, 15⟩ = some .ja ∧
    rechtzeitig (ablieferungsfristEnde .medieninhaber ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩) ⟨2027, 2, 16⟩ = some .nein ∧
    uebermittlungsfristEnde ⟨2027, 3, 1⟩ = some (.am (Datum.toTag ⟨2027, 4, 1⟩)) ∧
    fristFuer musterBuch ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = .ende (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    fristFuer musterBuch ⟨2010, 3, 26⟩ ⟨2010, 3, 1⟩ = .vorFassung ∧
    fristFuer { musterBuch with klein := some .schuelerzeitung } ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = .kleinwerkFristOffen ∧
    fristFuer { musterBuch with klein := some .sonstigesHilfsmittel } ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = .keinePflicht ∧
    fristFuer { musterBuch with herkunft := .auslaendischesMedienunternehmen .offen } ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = .pflichtOffen := by
  decide

/-! ## Vergütung -/

/-- § 44 Abs 3 und 4: Die Grenze des Ladenpreises in Cent (Druckwerke 145 Euro, sonstige Medienwerke 72 Euro). -/
def grenzeCent : Werkart → Nat
  | .sonstigesMedienwerk => 7200
  | _ => 14500

/-- Was die empfangsberechtigte Stelle zahlt. -/
inductive Verguetung where
  | keine
  /-- Die Hälfte dieses Ladenpreises (in Cent). -/
  | haelfte (ladenpreisCent : Nat)
  /-- Ersatz des nachgewiesenen Lizenzaufwands an Dritte (in Cent; § 44 Abs 4 Satz 3). -/
  | lizenzaufwand (cent : Nat)
  deriving DecidableEq, Repr

/-- § 44 Abs 3 und 4 für ein Werk oder einen einzeln verkäuflichen Teil (Abs 3 Satz 2, Abs 4 Satz 2). `klein`: kleines Werk nach
    § 50 Z 4 (§ 44 ist dann nicht anzuwenden). `zurueckgestellt`: binnen sechs Wochen zurückgestellt. `lizenzCent`: nachgewiesene Lizenzvergütung an Dritte, sonst 0.
@key 10000719/p44/abs3, 10000719/p44/abs4 -/
def verguetung (art : Werkart) (klein : Bool) (ladenpreisCent lizenzCent : Nat) (zurueckgestellt : Bool) : Verguetung :=
  if klein then .keine
  else if art = .tonOderFilmtraeger then .keine
  else if zurueckgestellt then .keine
  else if grenzeCent art < ladenpreisCent then .haelfte ladenpreisCent
  else if art = .sonstigesMedienwerk ∧ 0 < lizenzCent then .lizenzaufwand lizenzCent
  else .keine

/-- Bis zur Grenze gibt es bei Druckwerken nichts. -/
theorem keine_verguetung_bis_grenze (art : Werkart) (klein : Bool) (preis lizenz : Nat) (zurueck : Bool) (h : preis ≤ grenzeCent art)
    (ha : art ≠ .sonstigesMedienwerk) : verguetung art klein preis lizenz zurueck = .keine := by
  simp [verguetung, ha]
  omega

/-- Wird das Stück rechtzeitig zurückgestellt, ist nie etwas zu zahlen. -/
theorem zurueckgestellt_keine (art : Werkart) (klein : Bool) (preis lizenz : Nat) :
    verguetung art klein preis lizenz true = .keine := by
  cases klein <;> cases art <;> simp [verguetung]

/-- **VwGH 98/01/0290** (zur früheren Verordnung): Außer im Vergütungsfall trägt der Ablieferer die Kosten selbst. Bei einem Buch bis
    145 Euro, das nicht zurückkommt, zahlt die Stelle nichts. -/
theorem vwgh_eigene_kosten (preis lizenz : Nat) (h : preis ≤ 14500) : verguetung .druckwerk false preis lizenz false = .keine :=
  keine_verguetung_bis_grenze .druckwerk false preis lizenz false h (by decide)

/-- Grenzfälle beidseitig: 145,00 gegen 145,01 Euro; 72,00 gegen 72,01 Euro; Lizenzaufwand nur bei Datenträgern; kleine Werke nichts. -/
example :
    verguetung .druckwerk false 14500 0 false = .keine ∧ verguetung .druckwerk false 14501 0 false = .haelfte 14501 ∧
    verguetung .periodischesDruckwerk false 14501 0 false = .haelfte 14501 ∧
    verguetung .sonstigesMedienwerk false 7200 0 false = .keine ∧ verguetung .sonstigesMedienwerk false 7201 0 false = .haelfte 7201 ∧
    verguetung .sonstigesMedienwerk false 7200 500 false = .lizenzaufwand 500 ∧
    verguetung .sonstigesMedienwerk false 7200 1 false = .lizenzaufwand 1 ∧ verguetung .druckwerk false 7200 500 false = .keine ∧
    verguetung .tonOderFilmtraeger false 50000 0 false = .keine ∧ verguetung .druckwerk true 20000 0 false = .keine ∧
    verguetung .sonstigesMedienwerk true 20000 500 false = .keine := by
  decide

/-! ## Strafe -/

/-- Woher die verletzte Pflicht kommt. -/
inductive Pflichtgrund where
  /-- § 43 oder § 43a. -/
  | gesetz
  /-- Ein Bescheid nach § 45 Abs 1 (auch zur Ablieferung nach § 43b). -/
  | bescheid
  /-- Nur § 43b, ohne Bescheid (§ 45 Abs 2 nennt § 43b nicht). -/
  | onlineOhneBescheid
  /-- Kleines Werk, das nur die Verordnung zur Ablieferung nennt: § 50 wendet § 45 nicht an (Gegenlesart im Kopf). -/
  | kleinesWerk
  deriving DecidableEq, Repr

/-- Ergebnis zur Strafbarkeit nach § 45 Abs 2. -/
inductive Strafe where
  | geldstrafeBis (euro : Nat)
  /-- § 45 Abs 2 oder 4, § 50: keine Verwaltungsübertretung nach § 45. -/
  | keine
  deriving DecidableEq, Repr

/-- § 45 Abs 2 und 4: Wer die Pflicht nicht erfüllt, begeht eine Verwaltungsübertretung mit bis zu 2 180 Euro, außer die Tat ist gerichtlich
    strafbar.
@key 10000719/p45/abs2, 10000719/p45/abs4 -/
def strafe (grund : Pflichtgrund) (nichtErfuellt gerichtlichStrafbar : Bool) : Strafe :=
  if !nichtErfuellt then .keine
  else if gerichtlichStrafbar then .keine
  else
    match grund with
    | .gesetz | .bescheid => .geldstrafeBis 2180
    | .onlineOhneBescheid | .kleinesWerk => .keine

/-- Die Strafe wegen Pflichtexemplaren beträgt nie mehr als 2 180 Euro. -/
theorem strafe_hoechstens_pflichtexemplar (g : Pflichtgrund) (n s : Bool) (e : Nat) (h : strafe g n s = .geldstrafeBis e) :
    e ≤ 2180 := by
  unfold strafe at h
  split at h
  · cases h
  split at h
  · cases h
  cases g <;> cases h <;> omega

example :
    strafe .gesetz true false = .geldstrafeBis 2180 ∧ strafe .bescheid true false = .geldstrafeBis 2180 ∧
    strafe .gesetz false false = .keine ∧ strafe .gesetz true true = .keine ∧
    strafe .onlineOhneBescheid true false = .keine ∧ strafe .kleinesWerk true false = .keine := by
  decide

end AustrianLawLean.MedienG.Bibliotheksstuecke

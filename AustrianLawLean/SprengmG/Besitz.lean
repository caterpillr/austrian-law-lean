import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sprengmittelgesetz 2010 (Gesetzesnummer 20006570): Verlässlichkeit, Sprengmittelschein und Strafen (Sprengmittel)

Fassung: RIS, Bundesrecht, Sprengmittelgesetz 2010 (Gesetzesnummer 20006570), geltende Fassung am 30. Dezember 2026.
Dokumentnummern der geltenden Fassungen (`.ris-cache/GF_20006570_2026-12-30.html`):
§ 5 `NOR40112189` (seit 1. 1. 2010), § 22 `NOR40175950` (seit 1. 4. 2016), § 24 `NOR40112208` (seit 1. 1. 2010),
§ 43 `NOR40154759` (seit 1. 1. 2014, § 47 Abs 5), § 44 `NOR40189721` (seit 1. 1. 2017, § 47 Abs 8).

Modelliert wird der Sprengmittel-Teil: die Verlässlichkeit nach § 5 (Abs 1 bis 6, als Eingaben), der Sprengmittelschein
nach § 22 und § 24 Abs 2 und 3 (Voraussetzungen und Befristung) und die Strafbarkeit nach § 43 (gerichtlich) und § 44
(Verwaltungsübertretung). Die Schießmittel (§§ 23, 24 Abs 1, 44 Abs 1 Z 1, § 48 Abs 8), Herstellung und Handel, Verbringung,
Lager, Kennzeichnung, Verzeichnisse und die Marktüberwachung sind nicht modelliert (siehe „Nicht modelliert“).

Die Tatfragen (ob eine Verurteilung vorliegt, ob ein Verhalten gesetzt wurde, ob eine Tatsache zutrifft) sind Eingaben vom
Typ `Wertung`; das Modell rechnet sie nicht nach. Ein Ergebnis `offen` heißt: nicht entschieden, nie „nein“.

## Geltungsbeginn

Für Taten vor dem 1. 1. 2014 (§ 43) und vor dem 1. 1. 2017 (§ 44) antwortet das Modell `nichtModelliert`: die früheren Fassungen
(`NOR40112227`, `NOR40154760`, `NOR40139058` und ältere) sind nicht gelesen. Für § 5 und § 24 steht im RIS keine frühere Fassung.
Für § 22 gab es eine frühere Fassung (`NOR40112206`, bis 31. 3. 2016), die nicht gelesen ist: Die Funktion `gerichtlich` prüft den
Schein ohne Datum, das ist nur für Taten ab 1. 4. 2016 belegt.

## Rechtsprechung

Die Titelsuche im RIS ergab Entscheidungen zum Schieß- und Sprengmittelgesetz 1935 (BGBl. Nr. 196/1935; Vwgh
90/04/0024, 82/01/0011, 88/13/0169, 2515/78 u. a.) und eine Justiz-Entscheidung zu § 1 des Vorgängergesetzes (2 Ob 79/98a,
RS0111717). Sie betreffen das Vorgängergesetz und sind hier nicht zitiert. Weitere Suche am 30. Dezember 2026: Volltext beim Lvwg und
Vwgh zum Sprengmittelgesetz 2010; ein Treffer (LVwG-AV-57/001-2015, zu § 42, nicht gelesen), keiner zu §§ 5, 24, 43 oder 44. Keine
Rechtssätze eingebunden.

## Befunde

* **Verlässlichkeit (`verlaesslichkeit`):** Ein einziger sicherer Grund (`ja`) macht unverlässlich, auch wenn andere offen sind.
  Verlässlich ist die Person nur, wenn alle Gründe verneint sind; sonst `offen`.
* **Schein (`anspruchSprengmittelschein`):** Die vier Voraussetzungen des § 24 Abs 2 und das Mindestalter des § 4 Abs 1 sind notwendig. Fehlt eine, besteht kein
  Anspruch nach Abs 2 (`nein`). Sind alle erfüllt, ist der Schein auszustellen (`ja`); die Höchstmenge und die Auflagen nach
  Abs 3 sind nicht modelliert.
* **Befristung (`befristungEingehalten`):** Lesart: die Gültigkeit für den Erwerb endet spätestens am Tag, der fünf Jahre nach dem
  Beginn liegt (`Datum.plusJahre`, 29. Februar wird zum 28. Februar).
* **Strafbarkeit nach § 43:** Fahrlässigkeit genügt. Eine Tat ist gerichtlich strafbar, wenn ein Tatbestand des Abs 1 sicher
  zutrifft und die freiwillige Übergabe nach Abs 2 nicht sicher vorliegt (`gerichtlich`). Ein Verhalten ohne Tatbestand ist
  `keinTatbestand`, das heißt nicht „erlaubt“.
* **Verwaltungsstrafe nach § 44 (`verwaltung`):** Greift § 43, ist § 44 nicht anzuwenden (Abs 1a: „sofern das Verhalten nicht nach
  § 43 … zu ahnden ist“). Eine Tat nach Abs 1 wird mit Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen bestraft;
  ein sonstiger Verstoß nach Abs 1a mit Geldstrafe bis 3 600 Euro. Die Untergrenze fehlt. Die Beträge stehen im Text; das Ergebnis
  nennt sie nicht als Zahl. Lesart: die Subsidiarität des Abs 1a („sofern das Verhalten nicht nach § 43 oder § 44 Abs. 1 zu ahnden ist“) gilt nach dem Satzbau auch
  für die Strafe nach Abs 1.
* **Versuch:** § 44 Abs 2 erklärt den Versuch für strafbar; die Funktion trennt Versuch und Vollendung nicht (gleicher Rahmen),
  die Eingabe `verstoss` muss den Versuch einschließen. Für § 43 regelt der Text den Versuch nicht; das Modell nimmt ihn dort nicht an
  (Lesart).

## Nicht modelliert

* § 2 Abs 1 und 7 (Pyrotechnik, Kennzeichnung), § 4 Abs 2 und 3 (Ausbildung) als eigene Eingaben nur in der Ausnahme `ausnahme`;
  § 6 Abs 6 (Erlöschen durch Tod) nicht modelliert.
* § 5 Abs 1 bis 3 mit den Tatfragen selbst: Ob eine Tatsache zutrifft, ob eine Verurteilung wegen einer Tat nach Abs 3 Z 1 die
  Schwelle von mehr als zwei Monaten Freiheitsstrafe oder 120 Tagessätzen überschreitet, und welche Tat unter Z 1 fällt, sind
  Eingaben. Die Tilgung (Abs 4) ist in die Eingaben eingerechnet.
* § 22 für Schießmittel, § 23 (Schießmittelschein), § 24 Abs 1 und Abs 4 (Mitführen), § 25 (juristische Personen), § 26 (Beauftragter).
* § 24 Abs 3 Höchstmenge und Auflagen.
* § 43 Abs 3 (Verfall) und § 42 (Entziehung).
* § 44 Abs 1 Z 2 bis 13 (Bestellungen, Meldungen, Lager, Kennzeichnung, Verbringung): Sie sind als Eingabe `abs1Liste` zu setzen; die
  einzelnen Tatbestände sind nicht aufgegliedert.
* Verjährung (§ 31 VStG), Strafbemessung (§ 19 VStG), Tagessatzhöhe (§ 19 StGB), günstigeres späteres Recht (§ 1 Abs 2 VStG),
  Ersatzfreiheitsstrafe (§ 16 VStG) sind nicht geprüft.
* Die Frage, ob ein Gegenstand ein Sprengmittel im Sinne des § 3 ist (Begriffsbestimmung), ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 22, 24, 43, 44 Sprengmittelgesetz 2010 (Verlässlichkeit, Schein, Strafen) | `verlaesslichkeit`, `anspruchSprengmittelschein`, `gerichtlich`, `verwaltung`

namespace AustrianLawLean.SprengmG.Besitz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 5: Verlässlichkeit -/

/-- Eingaben zur Verlässlichkeit nach § 5. Jede Wertung sagt, ob der Umstand zutrifft (`ja`), nicht zutrifft (`nein`) oder
    unbekannt ist (`offen`). Tatsachen haben keine Voreinstellung. -/
structure Person where
  /-- § 5 Abs 1 Z 1: Tatsachen rechtfertigen die Annahme, dass die Person mit Schieß- und Sprengmitteln unsachgemäß umgehen wird. -/
  unsachgemaess : Wertung
  /-- § 5 Abs 1 Z 2: Tatsachen rechtfertigen die Annahme, dass sie missbräuchlich oder leichtfertig umgehen wird. -/
  missbrauch : Wertung
  /-- § 5 Abs 1 Z 3: Tatsachen rechtfertigen die Annahme, dass sie Schieß- und Sprengmittel Menschen überlässt, die zum Besitz nicht berechtigt sind. -/
  ueberlassung : Wertung
  /-- § 5 Abs 2 Z 1: die Person ist suchtkrank („keinesfalls verlässlich“). -/
  suchtkrank : Wertung
  /-- § 5 Abs 2 Z 2: die Person ist psychisch krank oder geistig beeinträchtigt. -/
  psychischKrank : Wertung
  /-- § 5 Abs 2 Z 3: die Person ist durch ein körperliches Gebrechen nicht in der Lage, sachgemäß damit umzugehen. -/
  koerperlichUnfaehig : Wertung
  /-- § 5 Abs 3 Z 1: Verurteilung wegen einer Tat mit Gewalt oder Androhung von Gewalt, mit Gemeingefahr, eines Angriffs gegen den
      Staat oder den öffentlichen Frieden, von Zuhälterei, Menschenhandel, Schlepperei oder Tierquälerei zu mehr als zwei Monaten
      Freiheitsstrafe oder mehr als 120 Tagessätzen Geldstrafe, nicht getilgt (Abs 4). Tatfrage, die Schwelle ist Eingabe. -/
  gewaltVerurteilung : Wertung
  /-- § 5 Abs 3 Z 2: Verurteilung wegen gewerbsmäßigen, bandenmäßigen oder bewaffneten Schmuggels, nicht getilgt. -/
  schmuggelVerurteilung : Wertung
  /-- § 5 Abs 3 Z 3: Verurteilung wegen einer durch Gefährdung durch Schieß- und Sprengmittel erfolgten Verletzung oder Gefährdung
      von Menschen oder fremdem Eigentum in großem Ausmaß, nicht getilgt. -/
  gefaehrdungVerurteilung : Wertung
  /-- § 5 Abs 3 Z 4, erster Teil: eine Verurteilung wegen einer Tat nach Z 1 liegt vor. -/
  verurteilungZ1 : Wertung
  /-- § 5 Abs 3 Z 4, zweiter Teil: die Person ist bereits zweimal wegen einer Tat nach Z 1 verurteilt worden (nicht getilgt).
      Lesart: „bereits zweimal“ zählt die Verurteilungen vor der nun vorliegenden; Strafhöhe und Tilgung sind in den Eingaben. -/
  zweiteVerurteilungZ1 : Wertung
  /-- § 5 Abs 5: öfter als zweimal wegen einer im Zustand der Berauschung begangenen schwerwiegenden Verwaltungsübertretung
      bestraft, keine dieser Bestrafungen getilgt. -/
  berauschungMehrfach : Wertung
  /-- § 5 Abs 6: die Feststellung des für die Verlässlichkeit maßgeblichen Sachverhalts war aus Gründen in der Person nicht möglich. -/
  feststellungUnmoeglich : Wertung
  deriving Repr

/-- Ergebnis der Verlässlichkeit nach § 5. -/
inductive Verlaesslichkeit where
  /-- Kein Grund des § 5 trifft zu (Abs 1 bis 6 alle verneint). -/
  | verlaesslich
  /-- Mindestens ein Grund trifft sicher zu: die Person ist nicht verlässlich. -/
  | nichtVerlaesslich
  /-- Kein Grund trifft sicher zu, aber mindestens einer ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Gründe des § 5, jeweils mit `ja` = Grund trifft zu. Abs 1 (Tatsachen), Abs 2 (keinesfalls), Abs 3 (Verurteilung, nicht getilgt),
    Abs 5 (Berauschung) und Abs 6 (Feststellung unmöglich) machen die Person jeweils nicht verlässlich. -/
def Person.gruende (p : Person) : List Wertung :=
  [ p.unsachgemaess, p.missbrauch, p.ueberlassung,
    p.suchtkrank, p.psychischKrank, p.koerperlichUnfaehig,
    p.gewaltVerurteilung, p.schmuggelVerurteilung, p.gefaehrdungVerurteilung,
    Wertung.und p.verurteilungZ1 p.zweiteVerurteilungZ1,
    p.berauschungMehrfach, p.feststellungUnmoeglich ]

/-- § 5 Abs 1 bis 6: Ein sicherer Grund macht unverlässlich. Verlässlich ist die Person nur, wenn alle Gründe verneint sind.
    Sonst ist es offen. Die sicheren Gründe gehen vor den offenen (feststehend schlägt offen). -/
def verlaesslichkeit (p : Person) : Verlaesslichkeit :=
  if p.gruende.any (fun w => w == .ja) then .nichtVerlaesslich
  else if p.gruende.all (fun w => w == .nein) then .verlaesslich
  else .offen

/-- Muster: keiner der Gründe trifft zu. -/
def musterUnauffaellig : Person :=
  { unsachgemaess := .nein, missbrauch := .nein, ueberlassung := .nein,
    suchtkrank := .nein, psychischKrank := .nein, koerperlichUnfaehig := .nein,
    gewaltVerurteilung := .nein, schmuggelVerurteilung := .nein, gefaehrdungVerurteilung := .nein,
    verurteilungZ1 := .nein, zweiteVerurteilungZ1 := .nein,
    berauschungMehrfach := .nein, feststellungUnmoeglich := .nein }

/-! ## § 22 und § 24: Sprengmittelschein -/

/-- Eingaben zum Antrag auf einen Sprengmittelschein für eine natürliche Person (§ 24 Abs 2). -/
structure Antrag where
  /-- § 24 Abs 2 Z 1: die Person ist verlässlich (§ 5). -/
  verlaesslichkeit : Verlaesslichkeit
  /-- § 4 Abs 1: die Person hat das 21. Lebensjahr vollendet (vor Vollendung ist Besitz und Erwerb von Sprengmitteln verboten). Eingabe. -/
  mindestalter21 : Wertung
  /-- § 24 Abs 2 Z 2: Nachweis der Fachkenntnisse zur Durchführung von Sprengarbeiten (§§ 62 f. ASchG). Tatfrage. -/
  fachkenntnisse : Wertung
  /-- § 24 Abs 2 Z 3: ein sachlich berechtigtes Interesse an der Durchführung von Sprengarbeiten ist glaubhaft gemacht. -/
  interesse : Wertung
  /-- § 24 Abs 2 Z 4: für eine sichere Lagerung ist Vorsorge getroffen. -/
  lagerung : Wertung
  deriving Repr

/-- Die Voraussetzungen des § 24 Abs 2 (Z 1 bis 4) und das Mindestalter des § 4 Abs 1 als Wertung. `ja`: alle erfüllt, der Schein ist auszustellen. `nein`: eine fehlt,
    kein Anspruch nach Abs 2 (die Voraussetzungen sind notwendig). Sonst `offen`. -/
def anspruchSprengmittelschein (a : Antrag) : Wertung :=
  let v : Wertung := match a.verlaesslichkeit with
    | .verlaesslich => .ja
    | .nichtVerlaesslich => .nein
    | .offen => .offen
  Wertung.und v (Wertung.und a.mindestalter21 (Wertung.und a.fachkenntnisse (Wertung.und a.interesse a.lagerung)))

/-- § 24 Abs 3 Satz 2: Die Gültigkeit hinsichtlich des Erwerbs ist auf höchstens fünf Jahre zu befristen. Lesart: das Ende darf
    nicht nach dem Tag liegen, der fünf Jahre nach dem Beginn ist (Jahrestag, `Datum.plusJahre`). -/
def befristungEingehalten (beginn ende : Datum) : Bool :=
  ende.le (beginn.plusJahre 5)

/-! ## § 43: gerichtlich strafbare Handlungen -/

/-- Eingaben zu § 43 Abs 1 und 2 (Sprengmittel). -/
structure GerichtsTat where
  /-- Tatzeit. Vor dem 1. 1. 2014 gilt eine frühere Fassung, die hier nicht modelliert ist. -/
  tatzeit : Datum
  /-- § 43 Abs 1 Z 1: ohne erforderliche Bewilligung Sprengmittel herstellt oder damit handelt. Tatfrage (die Bewilligung ist hier eingerechnet). -/
  herstellenOderHandeln : Wertung
  /-- § 43 Abs 1 Z 2, erster Teil: die Person besitzt Sprengmittel. -/
  besitzt : Wertung
  /-- § 22: für den Besitz liegt ein Sprengmittelschein vor (`nein` = ohne Schein). Eingabe. -/
  scheinVorhanden : Wertung
  /-- § 4 Abs 1: die Person ist unter 21 Jahre alt; Besitz ist dann auch mit Schein verboten (§ 4 Abs 2 und 3 ausgenommen). Eingabe. -/
  unter21 : Wertung
  /-- Eine Ausnahme vom Geltungsbereich oder vom Besitzverbot greift: § 2 Abs 2 (Amtstätigkeit, völkerrechtliche Befugnis), § 2 Abs 4
      (Beschäftigte im Rahmen der Geschäftstätigkeit des befugten Unternehmers), § 2 Abs 5 und 6 (Transport), § 4 Abs 2 und 3
      (Ausbildung). Tatfrage; `ja` schließt das Gesetz für diesen Fall aus. -/
  ausnahme : Wertung
  /-- § 43 Abs 1 Z 3: Sprengmittel werden einer Person überlassen, die nicht zu deren Besitz befugt ist. Tatfrage. -/
  ueberlassungAnUnbefugte : Wertung
  /-- § 43 Abs 2: freiwillige Übergabe oder Bekanntgabe, bevor eine Strafverfolgungsbehörde (§ 151 Abs 3 StGB) vom Verschulden erfahren hat. -/
  freiwilligVorErfahrung : Wertung
  deriving Repr

/-- Ergebnis nach § 43. -/
inductive GerichtsErgebnis where
  /-- Vom ordentlichen Gericht mit Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 360 Tagessätzen zu bestrafen. -/
  | strafbar
  /-- Nicht zu bestrafen nach § 43 Abs 2 (rechtzeitige freiwillige Übergabe). Die Tat bleibt tatbestandsmäßig. -/
  | straflosFreiwillig
  /-- Kein Tatbestand des § 43 Abs 1. Das heißt nicht, dass das Verhalten erlaubt ist. -/
  | keinTatbestand
  /-- Eine Tatfrage oder die freiwillige Übergabe ist offen. -/
  | offen
  /-- Tat vor dem 1. 1. 2014: die frühere Fassung des § 43 ist hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Beginn der Fassung des § 43 Abs 1 nach § 47 Abs 5 (BGBl. I Nr. 161/2013): 1. 1. 2014. -/
def stichtag43 : Datum := ⟨2014, 1, 1⟩

/-- Tatbestand des § 43 Abs 1 als Wertung (drei Alternativen, außer bei einer Ausnahme). Der Besitz ist tatbestandsmäßig ohne Schein
    oder unter 21 Jahren (§ 4 Abs 1). -/
def GerichtsTat.tatbestand (t : GerichtsTat) : Wertung :=
  Wertung.und
    (Wertung.oder t.herstellenOderHandeln
      (Wertung.oder (Wertung.und t.besitzt (Wertung.oder (Wertung.nicht t.scheinVorhanden) t.unter21))
        t.ueberlassungAnUnbefugte))
    (Wertung.nicht t.ausnahme)

/-- § 43: gerichtliche Strafbarkeit. Ein feststehender Tatbestand, der nicht durch die freiwillige Übergabe entfällt, ist strafbar;
    fehlt der Tatbestand sicher, ist es `keinTatbestand`, auch wenn die Übergabe offen ist. -/
def gerichtlich (t : GerichtsTat) : GerichtsErgebnis :=
  if t.tatzeit.lt stichtag43 then .nichtModelliert
  else match t.tatbestand with
    | .nein => .keinTatbestand
    | .offen => .offen
    | .ja => match t.freiwilligVorErfahrung with
      | .ja => .straflosFreiwillig
      | .nein => .strafbar
      | .offen => .offen

/-! ## § 44: Verwaltungsübertretungen -/

/-- Eingaben zu § 44 Abs 1 und 1a. -/
structure VerwTat where
  /-- Tatzeit. Vor dem 1. 1. 2017 gilt eine frühere Fassung des § 44, die hier nicht modelliert ist. -/
  tatzeit : Datum
  /-- § 44 Abs 1 Z 1 bis 13: das Verhalten erfüllt einen der Tatbestände dieser Liste. Tatfrage; setzt einen Verstoß voraus. -/
  abs1Liste : Wertung
  /-- Verstoß gegen dieses Bundesgesetz oder eine Verordnung nach ihm (einschließlich des Versuchs, § 44 Abs 2). Tatfrage. -/
  verstoss : Wertung
  /-- Ergebnis des § 43 für dieselbe Tat. -/
  gericht : GerichtsErgebnis
  deriving Repr

/-- Ergebnis nach § 44. -/
inductive VerwErgebnis where
  /-- Nach § 43 zu ahnden: § 44 greift nicht (Abs 1a). -/
  | gerichtlich
  /-- Verwaltungsübertretung nach § 44 Abs 1: Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen. -/
  | verwaltung1
  /-- Sonstiger Verstoß nach § 44 Abs 1a: Geldstrafe bis 3 600 Euro. -/
  | verwaltung1a
  /-- Kein Verstoß gegen dieses Gesetz. -/
  | keinVerstoss
  /-- Eine Tatfrage ist offen. -/
  | offen
  /-- Tat vor dem 1. 1. 2017: die frühere Fassung des § 44 ist hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Beginn der Fassung des § 44 Abs 1 (BGBl. I Nr. 120/2016, Z 1 ab 1. 1. 2017; RIS-Dokument `NOR40189721`). -/
def stichtag44 : Datum := ⟨2017, 1, 1⟩

/-- § 44 Abs 1 und 1a: Lesart. Greift § 43 (strafbar), entfällt § 44. Bei freiwilliger Übergabe nach § 43 Abs 2 bleibt die Frage
    offen, ob „nach § 43 zu ahnden“ auch dann gilt (Lesart: `offen`). -/
def verwaltung (t : VerwTat) : VerwErgebnis :=
  if t.tatzeit.lt stichtag44 then .nichtModelliert
  else match t.gericht with
    | .strafbar => .gerichtlich
    | .straflosFreiwillig => .offen
    | .offen => .offen
    | .nichtModelliert => .nichtModelliert
    | .keinTatbestand => match t.verstoss with
      | .nein => .keinVerstoss
      | .offen => .offen
      | .ja => match t.abs1Liste with
        | .ja => .verwaltung1
        | .nein => .verwaltung1a
        | .offen => .offen

/-! ## Nicht-Leerheit: jeder Ausgang wird erreicht -/

example : befristungEingehalten ⟨2026, 1, 1⟩ ⟨2031, 1, 1⟩ = true := by decide
example : befristungEingehalten ⟨2026, 1, 1⟩ ⟨2031, 1, 2⟩ = false := by decide
example : befristungEingehalten ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = true := by decide

example : verlaesslichkeit musterUnauffaellig = .verlaesslich := by decide
example : verlaesslichkeit { musterUnauffaellig with suchtkrank := .ja } = .nichtVerlaesslich := by decide
example : verlaesslichkeit { musterUnauffaellig with feststellungUnmoeglich := .offen } = .offen := by decide

example : anspruchSprengmittelschein ⟨.verlaesslich, .ja, .ja, .ja, .ja⟩ = .ja := by decide
example : anspruchSprengmittelschein ⟨.verlaesslich, .ja, .ja, .nein, .ja⟩ = .nein := by decide
example : anspruchSprengmittelschein ⟨.offen, .ja, .ja, .ja, .ja⟩ = .offen := by decide
example : anspruchSprengmittelschein ⟨.offen, .ja, .nein, .ja, .ja⟩ = .nein := by decide

example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .strafbar := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .ja⟩ = .straflosFreiwillig := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ = .keinTatbestand := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .offen, .nein, .nein, .nein, .nein⟩ = .offen := by decide
example : gerichtlich ⟨⟨2013, 6, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nichtModelliert := by decide

example : verwaltung ⟨⟨2021, 1, 1⟩, .ja, .ja, .keinTatbestand⟩ = .verwaltung1 := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .nein, .ja, .keinTatbestand⟩ = .verwaltung1a := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .nein, .nein, .keinTatbestand⟩ = .keinVerstoss := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .ja, .ja, .strafbar⟩ = .gerichtlich := by decide
example : verwaltung ⟨⟨2016, 1, 1⟩, .ja, .ja, .keinTatbestand⟩ = .nichtModelliert := by decide

end AustrianLawLean.SprengmG.Besitz

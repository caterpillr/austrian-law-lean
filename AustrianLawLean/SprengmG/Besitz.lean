import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sprengmittelgesetz 2010 (Gesetzesnummer 20006570): Verlässlichkeit, Sprengmittelschein und Strafen (Sprengmittel)

Fassung: RIS, Bundesrecht, Sprengmittelgesetz 2010 (Gesetzesnummer `20006570`), geltende Fassung am 30. Dezember 2026.
Dokumentnummern der geltenden Fassungen (`.ris-cache/GF_20006570_2026-12-30.html`):
§ 4 (`NOR40112188`), § 5 `NOR40112189` (seit 1. 1. 2010), § 22 `NOR40175950` (seit 1. 4. 2016), § 24 `NOR40112208` (seit 1. 1. 2010),
§ 43 `NOR40154759` (seit 1. 1. 2014, § 47 Abs 5), § 44 `NOR40189721` (seit 1. 1. 2017, § 47 Abs 8).
Frühere Fassungen, gelesen: § 22 `NOR40112206` (bis 31. 3. 2016) und § 43 `NOR40112227` (bis 31. 12. 2013).
Für die Ausnahmen vom Besitzverbot sind §§ 2, 4 und 6 herangezogen, für die Überlassung § 28.

Modelliert wird der Sprengmittel-Teil: die Verlässlichkeit nach § 5 (Abs 1 bis 6, als Eingaben), der Sprengmittelschein
nach § 22 und § 24 Abs 2 und 3 (Voraussetzungen und Befristung) und die Strafbarkeit nach § 43 (gerichtlich) und § 44
(Verwaltungsübertretung). Die Schießmittel (§§ 23, 24 Abs 1, 44 Abs 1 Z 1, § 48 Abs 8), Herstellung und Handel, Verbringung,
Lager, Kennzeichnung, Verzeichnisse und die Marktüberwachung sind nicht modelliert (siehe „Nicht modelliert“).

Die Tatfragen (ob eine Verurteilung vorliegt, ob ein Verhalten gesetzt wurde, ob eine Tatsache zutrifft) sind Eingaben vom
Typ `Wertung`; das Modell rechnet sie nicht nach. Ein Ergebnis `offen` heißt: nicht entschieden, nie „nein“.

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2010 (§ 47 Abs 1). § 43 Abs 1 und 2 lauten seither im Tatbestand und im Strafrahmen gleich
(`NOR40112227` sagt „vom Gericht“, die geltende Fassung „vom ordentlichen Gericht“); auch § 22 lautete bis 31. 3. 2016 in den
ersten Sätzen wie heute. Das Modell beantwortet § 43 ab dem 1. 1. 2010, davor `nichtModelliert` (Schieß- und Sprengmittelgesetz
1935). Für § 44 antwortet es vor dem 1. 1. 2017 `nichtModelliert`: die früheren Fassungen (`NOR40154760`, `NOR40139058` und
ältere) sind nicht gelesen. Für § 5 und § 24 steht im RIS keine frühere Fassung. Bewilligungen, die vor dem 1. 1. 2010 erteilt
wurden, gelten als Bewilligungen nach diesem Gesetz (§ 48 Abs 1); sie zählen bei `scheinVorhanden`.

## Rechtsprechung

Normsuchen im RIS am 30. 12. 2026 zu „SprengmG 2010“ §§ 5, 22, 24, 43 und 44 (Justiz und VwGH, zu § 5 auch LVwG): kein
Rechtssatz. Die Suche in den Entscheidungstexten zu § 43 (Justiz) und § 5 (VwGH) ergab nichts; bei der Justiz erfasst diese
Suche neuere Texte kaum. Die Titelsuche ergab nur Entscheidungen zum Schieß- und Sprengmittelgesetz 1935 (Vorgängergesetz, nicht
zitiert).

## Befunde

* **Verlässlichkeit (`verlaesslichkeit`):** Ein einziger sicherer Grund (`ja`) macht unverlässlich, auch wenn andere offen sind.
  Verlässlich ist die Person nur, wenn alle Gründe verneint sind; sonst `offen`.
* **Schein (`anspruchSprengmittelschein`):** Die vier Voraussetzungen des § 24 Abs 2 und das Mindestalter des § 4 Abs 1 sind notwendig. Fehlt eine, besteht kein
  Anspruch nach Abs 2 (`nein`). Sind alle erfüllt, ist der Schein auszustellen (`ja`); die Höchstmenge und die Auflagen nach
  Abs 3 sind nicht modelliert.
* **Befristung (`befristungEingehalten`):** Vor dem fünften Jahrestag des Beginns eingehalten, danach nicht; am Jahrestag offen.
* **Strafbarkeit nach § 43:** Fahrlässigkeit genügt (nach dem Gesetzestext; das Verschulden ist nicht modelliert). Eine Tat ist gerichtlich strafbar, wenn ein Tatbestand des Abs 1 sicher
  zutrifft und die freiwillige Übergabe nach Abs 2 sicher nicht vorliegt (`gerichtlich`); ist sie offen, ist das Ergebnis `offen`. Ein Verhalten ohne Tatbestand ist
  `keinTatbestand`, das heißt nicht „erlaubt“.
* **Ausnahmen:** Die Ausnahmen nach § 2 Abs 1 und 2 (das Gesetz gilt nicht) betreffen alle drei Tatbestände
  (`ausgenommen`). Die Ausnahmen nach § 2 Abs 4 bis 6 (Beschäftigte, Transport) und § 6 Abs 6 (Obhut im Nachlass, Erben und
  Vermächtnisnehmer) betreffen nur den Besitz (`besitzAusnahme`), nicht das Herstellen, Handeln oder Überlassen.
* **Alter unter 21:** Wer einen Schein hat, besitzt nicht „ohne erforderliche Bewilligung“; der Verstoß gegen § 4 Abs 1 ist
  nach § 44 Abs 1a zu ahnden, nicht nach § 43 (Lesart).
* **Verwaltungsstrafe nach § 44 (`verwaltung`):** Greift § 43, ist § 44 nicht anzuwenden: für Abs 1a sagt es der Text
  („sofern das Verhalten nicht nach § 43 … zu ahnden ist“), für Abs 1 folgt es aus § 22 Abs 1 VStG (`NOR40147707`). Eine Tat
  nach Abs 1 wird mit Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen bestraft; ein sonstiger Verstoß gegen das
  Gesetz nach Abs 1a mit Geldstrafe bis 3 600 Euro. Ein Verstoß nur gegen eine Verordnung, der unter keine Z des Abs 1 fällt,
  ist nach § 44 nicht strafbar: Abs 1a nennt nur das Bundesgesetz (`verwaltung_nur_verordnung`). Untergrenzen nennt das Gesetz
  nicht.
* **Versuch nach § 44:** Abs 2 erklärt den Versuch für strafbar; die Funktion trennt Versuch und Vollendung nicht (gleicher
  Rahmen), die Eingaben zum Verstoß müssen den Versuch einschließen.

## Nicht modelliert

* § 2 Abs 3 (Lager und Anlagen nach MinroG, Munitionslagergesetz und § 2 Abs 16 GewO sind ausgenommen; das betrifft den Verstoß
  nach § 44 Abs 1 Z 9, bei dessen Eingabe es zu berücksichtigen ist) und § 2 Abs 7 (Kennzeichnung). § 4 Abs 2 und 3 (Innehabung in der Ausbildung) heben nur das Altersverbot auf, nicht die
  Bewilligungspflicht; ob die beaufsichtigte Innehabung ein Besitz ist, entscheidet die Eingabe `besitzt`.
* § 6 Abs 1 bis 5 (Anzeige, Sicherstellung, Entschädigung nach einem Todesfall). Ob der Besitz während der vier Wochen nach
  Entziehung der Bewilligung (§ 42 Abs 2) erlaubt ist, sagt der Text nicht; die Eingabe `besitzAusnahme` ist dann `offen`.
* § 28 Abs 2 und 3 (Vermerk auf dem Schein) sind als Verstoß gegen das Gesetz einzugeben.
* Versuch bei § 43 (allgemeiner Teil des StGB): nicht modelliert.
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
      Lesart: „bereits zweimal“ zählt die Verurteilungen vor der nun vorliegenden. Anders als Z 1 nennt Z 4 keine Strafhöhe; die
      Tilgung (Abs 4) ist in den Eingaben. -/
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
    Sonst ist es offen. Die sicheren Gründe gehen vor den offenen (feststehend schlägt offen).
    @key 20006570/p5/abs1
    @key 20006570/p5/abs2
    @key 20006570/p5/abs3
    @key 20006570/p5/abs5
    @key 20006570/p5/abs6
    @nicht-modelliert 20006570/p5/abs4: Tilgung ist in die Eingaben eingerechnet (keine getilgte Verurteilung eingeben) -/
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

/-! ## § 4 Abs 1: Mindestalter -/

/-- Sprengmittel oder Schießmittel. -/
inductive Stoff where
  | sprengmittel
  | schiessmittel
  deriving DecidableEq, Repr

/-- § 4 Abs 1: das Alter in vollendeten Jahren, vor dem Erwerb und Besitz verboten sind. Die Ausnahmen für die Ausbildung (Abs 2 und 3)
    heben nur das Altersverbot für die beaufsichtigte Innehabung auf.
    @key 20006570/p4/abs1
    @nicht-modelliert 20006570/p4/abs2: Ausnahme für die Innehabung in Lehre oder Praktikum unter Aufsicht, Tatfrage
    @nicht-modelliert 20006570/p4/abs3: Ausnahme für die Fachkenntnisausbildung ab 18 Jahren, Tatfrage -/
def mindestalter : Stoff → Nat
  | .sprengmittel => 21
  | .schiessmittel => 18

example : mindestalter .sprengmittel = 21 ∧ mindestalter .schiessmittel = 18 := by decide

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
    kein Anspruch nach Abs 2 (die Voraussetzungen sind notwendig). Sonst `offen`.
    @key 20006570/p24/abs2
    @nicht-modelliert 20006570/p24/abs1: Schießmittelschein, in diesem Paket nicht ausgearbeitet
    @nicht-modelliert 20006570/p24/abs3/satz1: Höchstmenge je Lagermöglichkeit und Verwendungszweck, ohne Maß im Text
    @nicht-modelliert 20006570/p24/abs4: Mitführpflicht beim Transport; als Verstoß Eingabe `abs1Liste`
    @nicht-modelliert 20006570/p22/t1/satz2: Form der Bewilligung durch Ausstellung des Scheins
    @nicht-modelliert 20006570/p22/t1/satz3: Muster des Scheins -/
def anspruchSprengmittelschein (a : Antrag) : Wertung :=
  let v : Wertung := match a.verlaesslichkeit with
    | .verlaesslich => .ja
    | .nichtVerlaesslich => .nein
    | .offen => .offen
  Wertung.und v (Wertung.und a.mindestalter21 (Wertung.und a.fachkenntnisse (Wertung.und a.interesse a.lagerung)))

/-- § 24 Abs 3 Satz 2: Die Gültigkeit hinsichtlich des Erwerbs ist auf höchstens fünf Jahre zu befristen. Endet sie vor dem
    fünften Jahrestag des Beginns, ist das eingehalten (`ja`), nach ihm nicht (`nein`). Am Jahrestag selbst ist es `offen`: Der
    Text sagt nicht, ob der Beginntag mitzählt. Für einen Beginn am 29. Februar ist der Jahrestag der 28. Februar. Liegt das Ende vor
    dem Beginn, ist die Eingabe unmöglich: `offen`.
    @key 20006570/p24/abs3/satz2 -/
def befristungEingehalten (beginn ende : Datum) : Wertung :=
  if ende.lt beginn then .offen
  else if ende.lt (beginn.plusJahre 5) then .ja
  else if ende.le (beginn.plusJahre 5) then .offen
  else .nein

/-! ## § 43: gerichtlich strafbare Handlungen -/

/-- Eingaben zu § 43 Abs 1 und 2 (Sprengmittel). -/
structure GerichtsTat where
  /-- Tatzeit. Vor dem 1. 1. 2010 galt das Schieß- und Sprengmittelgesetz 1935, das hier nicht modelliert ist. -/
  tatzeit : Datum
  /-- § 43 Abs 1 Z 1: ohne erforderliche Bewilligung Sprengmittel herstellt oder damit handelt. Tatfrage (die Bewilligung ist hier eingerechnet). -/
  herstellenOderHandeln : Wertung
  /-- § 43 Abs 1 Z 2, erster Teil: die Person besitzt Sprengmittel. -/
  besitzt : Wertung
  /-- § 22: für den Besitz liegt ein Sprengmittelschein vor, der Art und Menge deckt (`nein` = ohne Schein). Bei Überschreitung der
      bewilligten Höchstmenge ist die Eingabe `.offen`. Die Befristung des § 24 Abs 3 betrifft nur den Erwerb. -/
  scheinVorhanden : Wertung
  /-- Das Gesetz gilt für den Fall nicht: § 2 Abs 1 (Gegenstände, auf die ein anderes Gesetz anzuwenden ist) oder § 2 Abs 2
      (Gebietskörperschaften, Amtstätigkeit, Berechtigung nach Völkerrecht oder anderen Gesetzen). Betrifft alle Tatbestände. -/
  ausgenommen : Wertung
  /-- Ausnahme nur für den Besitz: § 2 Abs 4 (Beschäftigte im Rahmen der Geschäftstätigkeit, soweit der Unternehmer besitzen
      darf), § 2 Abs 5 und 6 (Transport), § 6 Abs 6 (Obhut im Nachlass; Erbe oder Vermächtnisnehmer bis zur Sicherstellung). -/
  besitzAusnahme : Wertung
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
  /-- Tat vor dem 1. 1. 2010 (vor diesem Gesetz): hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Inkrafttreten des Gesetzes (§ 47 Abs 1). § 43 Abs 1 und 2 lauten seither im Tatbestand und Strafrahmen gleich. -/
def stichtag43 : Datum := ⟨2010, 1, 1⟩

/-- Tatbestand des § 43 Abs 1 als Wertung: drei Alternativen, wenn das Gesetz gilt. Die Besitzausnahmen wirken nur auf Z 2. -/
def GerichtsTat.tatbestand (t : GerichtsTat) : Wertung :=
  Wertung.und
    (Wertung.oder t.herstellenOderHandeln
      (Wertung.oder
        (Wertung.und t.besitzt (Wertung.und (Wertung.nicht t.scheinVorhanden) (Wertung.nicht t.besitzAusnahme)))
        t.ueberlassungAnUnbefugte))
    (Wertung.nicht t.ausgenommen)

/-- § 43: gerichtliche Strafbarkeit. Ein feststehender Tatbestand, der nicht durch die freiwillige Übergabe entfällt, ist strafbar;
    fehlt der Tatbestand sicher, ist es `keinTatbestand`, auch wenn die Übergabe offen ist.
    @key 20006570/p43/abs1
    @key 20006570/p43/abs2
    @key 20006570/p22/t1/satz1
    @nicht-modelliert 20006570/p43/abs3: Verfall der übergebenen Mittel und Entschädigung, nicht ausgearbeitet -/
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
  /-- Verstoß gegen dieses Bundesgesetz (einschließlich des Versuchs, § 44 Abs 2). Tatfrage. -/
  verstossGesetz : Wertung
  /-- Verstoß gegen eine Verordnung nach diesem Bundesgesetz (einschließlich des Versuchs). Tatfrage. -/
  verstossVerordnung : Wertung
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
  /-- Weder Abs 1 noch Abs 1a ist erfüllt. Das heißt nicht, dass das Verhalten erlaubt ist. -/
  | keinVerstoss
  /-- Eine Tatfrage ist offen. -/
  | offen
  /-- Tat vor dem 1. 1. 2017: die frühere Fassung des § 44 ist hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Beginn der Fassung des § 44 Abs 1 (BGBl. I Nr. 120/2016, Z 1 ab 1. 1. 2017; RIS-Dokument `NOR40189721`). -/
def stichtag44 : Datum := ⟨2017, 1, 1⟩

/-- § 44 Abs 1 und 1a. Greift § 43 (strafbar), entfällt § 44 (Abs 1a nach dem Text, Abs 1 nach § 22 Abs 1 VStG). Bei
    freiwilliger Übergabe nach § 43 Abs 2 bleibt offen, ob die Tat noch „nach § 43 zu ahnden“ ist (Lesart: `offen`).
    Abs 1 erfasst Verstöße gegen das Gesetz und gegen Verordnungen, Abs 1a nur Verstöße gegen das Gesetz.
@key 20006570/p44/abs1
@key 20006570/p44/abs1a
@nicht-modelliert 20006570/p44/abs2: Versuch ist strafbar; er ist in die Eingaben zum Verstoß einzuschließen -/
def verwaltung (t : VerwTat) : VerwErgebnis :=
  if t.tatzeit.lt stichtag44 then .nichtModelliert
  else match t.gericht with
    | .strafbar => .gerichtlich
    | .straflosFreiwillig => .offen
    | .offen => .offen
    | .nichtModelliert => .nichtModelliert
    | .keinTatbestand => match t.abs1Liste with
      | .ja => match Wertung.oder t.verstossGesetz t.verstossVerordnung with
        | .ja => .verwaltung1
        | .nein => .keinVerstoss
        | .offen => .offen
      | .nein => match t.verstossGesetz with
        | .ja => .verwaltung1a
        | .nein => .keinVerstoss
        | .offen => .offen
      | .offen => match Wertung.oder t.verstossGesetz t.verstossVerordnung with
        | .nein => .keinVerstoss
        | _ => .offen

/-- Liegt kein Tatbestand des § 43 vor, ist ein Verstoß nur gegen eine Verordnung, der unter keine Z des § 44 Abs 1 fällt, nach § 44 nicht strafbar, gleich wann ab
    dem 1. 1. 2017 er begangen wurde. -/
theorem verwaltung_nur_verordnung (d : Datum) (v : Wertung) (h : d.lt stichtag44 = false) :
    verwaltung ⟨d, .nein, .nein, v, .keinTatbestand⟩ = .keinVerstoss := by
  simp [verwaltung, h]

example : verwaltung ⟨⟨2026, 3, 1⟩, .nein, .nein, .ja, .keinTatbestand⟩ = .keinVerstoss :=
  verwaltung_nur_verordnung ⟨2026, 3, 1⟩ .ja (by decide)

/-- Die Ausnahmen für den Besitz (§ 2 Abs 4 bis 6, § 6 Abs 6) befreien nicht vom Verbot der Überlassung an Unbefugte: Ist der
    Tatbestand der Z 3 sicher erfüllt und gilt das Gesetz, bleibt die Tat ohne freiwillige Übergabe strafbar. -/
theorem ueberlassung_trotz_besitzausnahme (d : Datum) (h b s a : Wertung) (hd : d.lt stichtag43 = false) :
    gerichtlich ⟨d, h, b, s, .nein, a, .ja, .nein⟩ = .strafbar := by
  cases h <;> cases b <;> cases s <;> cases a <;> simp [gerichtlich, GerichtsTat.tatbestand, hd, Wertung.und, Wertung.oder, Wertung.nicht]

example : gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .nein, .ja, .ja, .nein⟩ = .strafbar :=
  ueberlassung_trotz_besitzausnahme ⟨2026, 3, 1⟩ .nein .ja .nein .ja (by decide)

/-! ## Nicht-Leerheit: jeder Ausgang wird erreicht -/

example : befristungEingehalten ⟨2026, 1, 1⟩ ⟨2030, 12, 31⟩ = .ja := by decide
example : befristungEingehalten ⟨2026, 1, 1⟩ ⟨2031, 1, 1⟩ = .offen := by decide
example : befristungEingehalten ⟨2026, 1, 1⟩ ⟨2031, 1, 2⟩ = .nein := by decide
example : befristungEingehalten ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .offen := by decide

example : verlaesslichkeit musterUnauffaellig = .verlaesslich := by decide
example : verlaesslichkeit { musterUnauffaellig with suchtkrank := .ja } = .nichtVerlaesslich := by decide
example : verlaesslichkeit { musterUnauffaellig with feststellungUnmoeglich := .offen } = .offen := by decide

example : anspruchSprengmittelschein ⟨.verlaesslich, .ja, .ja, .ja, .ja⟩ = .ja := by decide
example : anspruchSprengmittelschein ⟨.verlaesslich, .ja, .ja, .nein, .ja⟩ = .nein := by decide
example : anspruchSprengmittelschein ⟨.offen, .ja, .ja, .ja, .ja⟩ = .offen := by decide
example : anspruchSprengmittelschein ⟨.offen, .ja, .nein, .ja, .ja⟩ = .nein := by decide

/- Reihenfolge: Tatzeit, herstellen/handeln, besitzt, Schein, ausgenommen, Besitzausnahme, Überlassung, freiwillig. -/
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .strafbar := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .ja⟩ = .straflosFreiwillig := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .ja, .nein, .nein, .nein, .nein⟩ = .keinTatbestand := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein, .ja, .nein, .nein⟩ = .keinTatbestand := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .ja, .ja, .nein, .ja, .nein, .ja, .nein⟩ = .keinTatbestand := by decide
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein, .offen, .nein, .nein⟩ = .offen := by decide
example : gerichtlich ⟨⟨2010, 1, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .strafbar := by decide
example : gerichtlich ⟨⟨2009, 12, 31⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nichtModelliert := by decide

/- Reihenfolge: Tatzeit, Z-Liste des Abs 1, Verstoß gegen das Gesetz, gegen eine Verordnung, Ergebnis des § 43. -/
example : verwaltung ⟨⟨2021, 1, 1⟩, .ja, .ja, .nein, .keinTatbestand⟩ = .verwaltung1 := by decide
/- Unter 21 mit Schein (Lesart): kein Tatbestand des § 43, der Verstoß gegen § 4 Abs 1 fällt unter § 44 Abs 1a. -/
example : gerichtlich ⟨⟨2021, 1, 1⟩, .nein, .ja, .ja, .nein, .nein, .nein, .nein⟩ = .keinTatbestand ∧
    verwaltung ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .keinTatbestand⟩ = .verwaltung1a := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .ja, .nein, .ja, .keinTatbestand⟩ = .verwaltung1 := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .keinTatbestand⟩ = .verwaltung1a := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .nein, .nein, .nein, .keinTatbestand⟩ = .keinVerstoss := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .offen, .ja, .nein, .keinTatbestand⟩ = .offen := by decide
example : verwaltung ⟨⟨2021, 1, 1⟩, .ja, .ja, .nein, .strafbar⟩ = .gerichtlich := by decide
example : verwaltung ⟨⟨2017, 1, 1⟩, .ja, .ja, .nein, .keinTatbestand⟩ = .verwaltung1 := by decide
example : verwaltung ⟨⟨2016, 12, 31⟩, .ja, .ja, .nein, .keinTatbestand⟩ = .nichtModelliert := by decide

end AustrianLawLean.SprengmG.Besitz

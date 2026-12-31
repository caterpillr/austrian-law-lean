import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.KAKuG.Haftpflicht
import AustrianLawLean.KAKuG.OeffentlicheSpitaeler

/-!
# Alte Spitäler und alte Bewilligungen (§§ 63, 64a bis 67 KAKuG und Artikel der Novellen)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 63 (`NOR12130430`), § 64a (`NOR40010414`), § 65 (`NOR40192588`), § 65a (`NOR40179640`), § 65b (`NOR40271165`), § 65c (`NOR40161736`), § 66 (`NOR12130433`), § 67 (`NOR40242600`), Art. 1 (`NOR40015125`, `NOR40060907`, `NOR40093982`), Art. 2 (`NOR40011648`, `NOR40011629`, `NOR40031582`, `NOR40051473`), Art. 3 (`NOR40011628`, `NOR40010415`), Art. 4 (`NOR40011631`, `NOR40011646`, `NOR40011640`), Art. 5 (`NOR40011630`), Art. 6 (`NOR40011636`), Art. 18 (`NOR40024212`), Art. 21 (`NOR40029752`).

* **Alte Bewilligungen:** Was ein Spital vor dem heutigen Gesetz an Rechten, Bewilligungen und Genehmigungen bekommen hat, bleibt durch dieses Gesetz unberührt.
* **Alte gemeinnützige Privatspitäler:** Sie bleiben gemeinnützig, auch wenn mehr als ein Viertel der Betten zur Sonderklasse gehört. Sie müssen schon vor dem Stichtag nach ihrer eigenen Satzung gemeinnützig betrieben worden sein und die übrigen Merkmale erfüllen.
* **Alte Abteilungsformen:** Die Länder mussten vorsehen, dass bestimmte Einrichtungen bis 2015, 2020 oder 2021 umgewandelt werden, etwa Departments für Unfallchirurgie.
* **Verfahren ab 1. März 2011:** Die Länder mussten vorsehen, dass für neue Spitäler und Ambulatorien jedenfalls ihr Recht nach der Novelle von 2010 gilt.
* **Haftpflichtversicherung:** Private Häuser, die es damals schon gab, hatten ein Jahr Zeit dafür.
* **Grundsatzgesetz:** Bei Gemeinnützigkeit, Umwandlung, Bewilligung und Versicherung gibt der Bund nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.

Die Merkmale der Gemeinnützigkeit stehen in `KAKuG/OeffentlicheSpitaeler.lean`, die Versicherung in `KAKuG/Haftpflicht.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 in den Rechtssätzen und im Volltext: VwGH, OGH und VfGH zu §§ 63, 65a und 65b.

* **VwGH 24. 7. 2013, 2011/11/0049 (im Volltext gelesen):** „bisher“ meint in Wien den 30. Jänner 1958, den Tag, an dem das Wiener Krankenanstaltengesetz in Kraft trat. Es zählt die Satzung des Spitals, nicht die des Vereins, der es betreibt. Entscheidend ist nicht der Name, sondern eine Urkunde über Organisation, Aufgaben, Verwaltung und Betrieb. Aus ihr muss sich die Gemeinnützigkeit ergeben. Die übrigen Merkmale müssen trotzdem erfüllt sein.
* **VwGH 24. 7. 2013, 2010/11/0195 (einschlägige Stelle gelesen):** Die Bestimmungen der Novelle von 2010 zur Bedarfsprüfung sind Grundsätze. Ohne Landesgesetz waren sie noch nicht anzuwenden. Die sechs Monate für die Länder zählt der VwGH ab der Kundmachung am 18. August 2010.
* **VwGH 16. 9. 2025, Ra 2024/11/0087 (einschlägige Stelle gelesen):** Auch § 65b Abs 15 richtet sich an die Länder. Eine Übergangsregel in Vorarlberg half der Zahnärztekammer im Verfahren vor dem VwGH nicht.

## Zweifel

* **Stichtag in anderen Ländern:** Nach § 65 Abs 1 gilt das Gesetz in jedem Land erst mit dem Ausführungsgesetz. Der Tag ist deshalb eine Eingabe. Geprüft ist nur der Wiener Tag.
* **Bewilligung oder Betrieb genau am Stichtag:** Ob das noch „bisher“ ist, sagt das Gesetz nicht. Das Ergebnis ist `offen`.
* **Spital ganz ohne allgemeine Klasse:** § 63 Abs 2 erlässt nur die Grenze von einem Viertel. § 16 Abs 2 kennt die Sonderklasse aber nur neben der allgemeinen Gebührenklasse. Gehören alle Betten zur Sonderklasse, ist das Ergebnis `offen`.
* **Unterbrochener Betrieb und neuer Eigentümer:** Ob ein Spital den alten Schutz damit verliert, ist nicht geregelt und hier nicht modelliert.
* **Umwandlung zu spät:** Welche Folgen das hat, sagt das Bundesgesetz nicht. Das Modell nennt nur den letzten Tag. Ob er sich an einem freien Tag verschiebt, ist `offen`.
* **Verweis ins Leere:** § 65 Abs 4h verweist für Satellitendepartments auf § 2a Abs 5 Z 1 lit a. Diese Bestimmung hob BGBl. I Nr. 13/2019 auf. Was mit Satellitendepartments geschieht, regelt § 65b Abs 11.
* **Verfahren vor dem 1. März 2011:** Das Gesetz sagt „jedenfalls“ nur für spätere. Für frühere entscheidet das Land, das Ergebnis ist `offen`.
* **Beginn des Jahres für die Versicherung:** § 65a Abs 3 stellt auf das Inkrafttreten „dieses Bundesgesetzes“ in der Fassung der Novelle ab. Nach dem Wortlaut beginnt das Jahr also am 19. August 2010. Dagegen spricht, dass der Absatz eine Grundsatzbestimmung ist: Ohne Landesgesetz band er die Spitäler vielleicht noch nicht, dann begänne das Jahr erst mit dem Landesgesetz. Das Modell rechnet beide Lesarten. Weichen sie voneinander ab, ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p63/abs3: Vorbehalt für das ASVG, keine eigene Regel.
* @nicht-modelliert 10010285/p64a/t1: Personenbezeichnungen gelten für Frauen und Männer, reine Auslegungsregel.
* @nicht-modelliert 10010285/p65/abs1: Inkrafttreten. Der Tag im Land ist im Modell eine Eingabe.
* @nicht-modelliert 10010285/p65/abs2, 10010285/p65/abs3, 10010285/p65/abs4, 10010285/p65/abs4a/satz1, 10010285/p65/abs4b/satz2, 10010285/p65/abs4c, 10010285/p65/abs4d, 10010285/p65/abs4e, 10010285/p65/abs4f, 10010285/p65/abs4g, 10010285/p65/abs4j, 10010285/p65/abs4k, 10010285/p65/abs7/satz2: Auftrag an die Länder, Ausführungsgesetze zu erlassen. Er bindet nur den Landesgesetzgeber.
* @nicht-modelliert 10010285/p65/abs4a/satz2: Die Länder mussten sicherstellen, dass alte Blutdepots die Anforderungen bis 8. November 2005 erfüllen. Was sie heute erfüllen müssen, steht in `KAKuG/BlutUndMuttermilch.lean`.
* @nicht-modelliert 10010285/p65/abs4b/satz1, 10010285/p65/abs7/satz1: Inkrafttreten einzelner Novellen.
* @nicht-modelliert 10010285/p65/abs5, 10010285/p65/abs6: Welcher Minister die Rechte des Bundes gegenüber den Ländern wahrnimmt.
* @nicht-modelliert 10010285/p65a/abs1, 10010285/p65a/abs4: Auftrag an die Länder, Ausführungsgesetze zu erlassen.
* @nicht-modelliert 10010285/p65b/abs1, 10010285/p65b/abs4, 10010285/p65b/abs8, 10010285/p65b/abs9/satz2, 10010285/p65b/abs10, 10010285/p65b/abs12/satz2, 10010285/p65b/abs15, 10010285/p65b/abs16/satz2, 10010285/p65b/abs17/satz2: Auftrag an die Länder, Ausführungsgesetze zu erlassen. Den Absatz 10 gibt es zweimal, der erste regelt auch ein Inkrafttreten.
* @nicht-modelliert 10010285/p65b/abs2, 10010285/p65b/abs6, 10010285/p65b/abs9/satz1, 10010285/p65b/abs12/satz1, 10010285/p65b/abs13, 10010285/p65b/abs14, 10010285/p65b/abs16/satz1, 10010285/p65b/abs17/satz1: Inkrafttreten und Außerkrafttreten einzelner Novellen.
* @nicht-modelliert 10010285/p65b/abs3, 10010285/p65b/abs7: Übergang des Vermögens auf die neue Bundesgesundheitsagentur, betrifft nur diese.
* @nicht-modelliert 10010285/p65c/t1: Hinweis auf die umgesetzte Richtlinie 2011/24/EU.
* @nicht-modelliert 10010285/p66: Aufhebung von Vorschriften aus den Jahren 1864 bis 1939.
* @nicht-modelliert 10010285/p67: Welcher Minister das Gesetz vollzieht.
* @nicht-modelliert 10010285/art1@NOR40015125, 10010285/art1@NOR40060907, 10010285/art1@NOR40093982: Schlussteile der Novellen 2000, 2005 und 2007: Vermögen, Beschlüsse und Mitglieder früherer Einrichtungen des Bundes, Aufträge an die Länder, Inkrafttreten, Vollziehung. Für Ersatzansprüche gegen Mitglieder der Bundesgesundheitskommission verweist die Novelle 2007 auf das Dienstnehmerhaftpflichtgesetz.
* @nicht-modelliert 10010285/art2@NOR40011648, 10010285/art2@NOR40011629: Auftrag an die Länder, Zuständigkeit, Inkrafttreten.
* @nicht-modelliert 10010285/art2@NOR40031582, 10010285/art2@NOR40051473: Schlussteile der Novellen 2002 und 2004. Verfahren vor Ethikkommissionen, die damals schon liefen, waren in alter Zusammensetzung oder nach altem Recht zu beenden. Der Rest ist Auftrag an die Länder, Inkrafttreten und Vollziehung.
* @nicht-modelliert 10010285/art3@NOR40011628, 10010285/art3@NOR40010415, 10010285/art4@NOR40011631, 10010285/art4@NOR40011646, 10010285/art4@NOR40011640: Auftrag an die Länder, Zuständigkeit, Inkrafttreten, Vollziehung.
* @nicht-modelliert 10010285/art5, 10010285/art6, 10010285/art18, 10010285/art21: Auftrag an die Länder, Zuständigkeit, Inkrafttreten und Außerkrafttreten, Vollziehung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 63, 64a bis 67 KAKuG und Artikel der Novellen: alte Bewilligungen, alte gemeinnützige Privatspitäler, Umwandlung alter Departments, Übergang zum Recht von 2010 | `alte_bewilligung_bleibt`, `altes_privatspital_bleibt_gemeinnuetzig`, `alte_departments_umwandeln`

namespace AustrianLawLean.KAKuG.Uebergang

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Alte Rechte (§ 63) -/

/-- Liegt `tag` vor dem Stichtag, an dem das heutige Gesetz im Land in Kraft trat? Am Stichtag selbst ist das Ergebnis `offen`, ebenso bei einem Stichtag vor 1957, denn das Gesetz stammt aus diesem Jahr. -/
def vorStichtag (tag stichtag : Datum) : Wertung :=
  if stichtag.jahr < 1957 || tag == stichtag then .offen else ofBool (tag.lt stichtag)

/-- Tag, an dem das erste Wiener Gesetz zum KAG in Kraft trat (VwGH 2011/11/0049). -/
def stichtagWien : Datum := ⟨1958, 1, 30⟩

/-- § 63 Abs 1: Lässt das KAKuG diese alte Bewilligung unberührt? `verliehen`: Tag der Bewilligung. `wirksamVerliehen`: Sie wurde nach den damaligen Vorschriften erteilt. Bei `nein` hilft dieser Absatz nicht, die Bewilligung kann nach dem neuen Recht gelten.
    * @key 10010285/p63/abs1 -/
def altbewilligungUnberuehrt (verliehen stichtag : Datum) (wirksamVerliehen : Wertung) : Wertung :=
  und wirksamVerliehen (vorStichtag verliehen stichtag)

/-- **Alte Bewilligung:** Eine Bewilligung von 1950 bleibt in Wien durch das Gesetz unberührt, eine von 1960 schützt dieser Absatz nicht. -/
theorem alte_bewilligung_bleibt :
    altbewilligungUnberuehrt ⟨1950, 5, 2⟩ stichtagWien .ja = .ja ∧ altbewilligungUnberuehrt ⟨1958, 1, 29⟩ stichtagWien .ja = .ja ∧
    altbewilligungUnberuehrt stichtagWien stichtagWien .ja = .offen ∧ altbewilligungUnberuehrt ⟨1958, 1, 31⟩ stichtagWien .ja = .nein ∧
    altbewilligungUnberuehrt ⟨1950, 5, 2⟩ stichtagWien .nein = .nein ∧ altbewilligungUnberuehrt ⟨1950, 5, 2⟩ ⟨1956, 12, 31⟩ .ja = .offen ∧
    altbewilligungUnberuehrt ⟨1950, 5, 2⟩ ⟨1957, 12, 31⟩ .ja = .ja := by decide

/-- Ein privates Spital, das sich auf die alte Gemeinnützigkeit beruft. -/
structure Altspital where
  /-- Seit wann es betrieben wird. -/
  betriebenSeit : Datum
  /-- Tag, an dem das erste Ausführungsgesetz im Land in Kraft trat. -/
  stichtag : Datum
  /-- Vor dem Stichtag gab es eine Satzung des Spitals, nicht nur des Trägers, aus der sich die Gemeinnützigkeit ergibt, und es wurde so betrieben. -/
  gemeinnuetzigLautSatzung : Wertung
  /-- Wie es heute betrieben wird. -/
  heute : OeffentlicheSpitaeler.Spital
  deriving DecidableEq, Repr

/-- § 63 Abs 2: Gilt das private Spital weiterhin als gemeinnützig? Es muss § 16 Abs 1 lit a bis f erfüllen. Die Grenze für die Sonderklasse (lit g) zählt nicht, deshalb setzt das Modell diese Betten auf null. Gehören alle Betten zur Sonderklasse, ist das Ergebnis höchstens `offen`.
    * @key 10010285/p63/abs2 -/
def weiterhinGemeinnuetzig (s : Altspital) : Wertung :=
  und (vorStichtag s.betriebenSeit s.stichtag) <| und s.gemeinnuetzigLautSatzung <|
    und (if s.heute.bettenSonderklasse < s.heute.bettenGesamt then .ja else .offen) <|
      OeffentlicheSpitaeler.gemeinnuetzig { s.heute with bettenSonderklasse := 0 }

/-- **Altes gemeinnütziges Privatspital:** Es bleibt gemeinnützig, auch wenn mehr als ein Viertel der Betten zur Sonderklasse gehört. Ein neues Spital mit denselben Betten ist nicht gemeinnützig. Ob auch ein Spital ganz ohne allgemeine Klasse geschützt ist, bleibt offen. Ohne passende Satzung oder ohne die übrigen Merkmale hilft das Alter nicht. -/
theorem altes_privatspital_bleibt_gemeinnuetzig :
    let heute : OeffentlicheSpitaeler.Spital := ⟨.ja, .ja, .ja, .ja, .ja, true, 60, 100⟩
    weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, heute⟩ = .ja ∧ weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, { heute with bettenGesamt := 2, bettenSonderklasse := 1 }⟩ = .ja ∧ weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, { heute with bettenSonderklasse := 100 }⟩ = .offen ∧ OeffentlicheSpitaeler.gemeinnuetzig heute = .nein ∧
    weiterhinGemeinnuetzig ⟨⟨1970, 1, 1⟩, stichtagWien, .ja, heute⟩ = .nein ∧ weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .nein, heute⟩ = .nein ∧
    weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, { heute with ohneGewinnabsicht := .nein }⟩ = .nein ∧
    weiterhinGemeinnuetzig ⟨⟨1947, 1, 1⟩, stichtagWien, .ja, { heute with personalNimmtKeinGeld := false }⟩ = .nein := by decide

/-! ## Umwandlung alter Einrichtungen (§ 65 Abs 4h und 4i, § 65b Abs 5 und 11) -/

/-- Einrichtungen, die es nach dem Willen des Bundes nicht mehr geben soll. -/
inductive Alteinrichtung where
  /-- Department für Unfallchirurgie in einer Abteilung für Chirurgie. -/
  | unfallDepartment
  /-- Department für Mund-, Kiefer- und Gesichtschirurgie in einer Abteilung für Chirurgie. -/
  | kieferDepartment
  /-- Standardkrankenanstalt der Basisversorgung. -/
  | basisversorgung
  /-- Satellitendepartment für Unfallchirurgie. -/
  | unfallSatellit
  /-- Department für Plastische, Ästhetische und Rekonstruktive Chirurgie. -/
  | plastischeChirurgie
  deriving DecidableEq, Repr

/-- Die Pflicht trifft Einrichtungen, die es vor diesem Tag gab. -/
def bestandVor : Alteinrichtung → Datum
  | .unfallDepartment | .kieferDepartment => ⟨2012, 1, 1⟩
  | .basisversorgung => ⟨2017, 1, 1⟩
  | .unfallSatellit | .plastischeChirurgie => ⟨2018, 1, 1⟩

/-- Letzter Tag für die Umwandlung. -/
def umwandelnBis : Alteinrichtung → Datum
  | .unfallDepartment | .kieferDepartment => ⟨2015, 12, 31⟩
  | .basisversorgung => ⟨2020, 1, 1⟩
  | .unfallSatellit | .plastischeChirurgie => ⟨2021, 1, 1⟩

/-- Was daraus werden soll. -/
inductive Ziel where
  /-- Satellitendepartment für Unfallchirurgie. -/
  | satellit
  | fachschwerpunkt
  /-- Standardkrankenanstalt nach § 2a Abs 1 lit a. -/
  | standardspital
  /-- Jede Form, die das Gesetz erlaubt. -/
  | zulaessigeForm
  deriving DecidableEq, Repr

/-- § 65 Abs 4h und 4i, § 65b Abs 5 und Abs 11: In welche Form war die Einrichtung umzuwandeln?
    * @key 10010285/p65/abs4h
    * @key 10010285/p65/abs4i
    * @key 10010285/p65b/abs5
    * @key 10010285/p65b/abs11 -/
def ziel : Alteinrichtung → Ziel
  | .unfallDepartment => .satellit
  | .kieferDepartment => .fachschwerpunkt
  | .basisversorgung => .standardspital
  | .unfallSatellit | .plastischeChirurgie => .zulaessigeForm

/-- § 65 Abs 4h und 4i, § 65b Abs 5 und Abs 11 (der zweite mit dieser Nummer, der erste regelt nur ein Inkrafttreten): Ist die Zeit für die Umwandlung am Tag `heute` vorbei? `seit`: Seit wann es die Einrichtung gibt. Für jüngere Einrichtungen sagt diese Übergangsregel nichts, dann ist das Ergebnis `offen`, ebenso wenn `heute` vor `seit` liegt. -/
def umwandlungszeitVorbei (a : Alteinrichtung) (seit heute : Datum) : Wertung :=
  if !seit.lt (bestandVor a) || !seit.le heute then .offen
  else (MaterielleFrist.inFristVerschiebungOffen Fristende.argKalender (umwandelnBis a) heute).nicht

/-- **Alte Departments:** Die Zeit ist für alle Einrichtungen vorbei, die es schon 2010 gab. Beim Satellitendepartment lief sie Anfang 2021 ab, wegen des Feiertags und des Wochenendes sind die drei folgenden Tage offen. Der 31. Dezember 2015 war ein Donnerstag, danach folgte der Neujahrstag. -/
theorem alte_departments_umwandeln :
    [Alteinrichtung.unfallDepartment, .kieferDepartment, .basisversorgung, .unfallSatellit, .plastischeChirurgie].all (fun a => umwandlungszeitVorbei a ⟨2010, 1, 1⟩ ⟨2026, 12, 28⟩ == .ja) = true ∧
    [⟨2021, 1, 1⟩, ⟨2021, 1, 2⟩, ⟨2021, 1, 4⟩, ⟨2021, 1, 5⟩].map (umwandlungszeitVorbei .unfallSatellit ⟨2016, 1, 1⟩) = [.nein, .offen, .offen, .ja] ∧
    [⟨2015, 12, 31⟩, ⟨2016, 1, 1⟩].map (umwandlungszeitVorbei .kieferDepartment ⟨2010, 1, 1⟩) = [.nein, .ja] ∧
    [⟨2020, 1, 1⟩, ⟨2020, 1, 2⟩, ⟨2020, 1, 3⟩].map (umwandlungszeitVorbei .basisversorgung ⟨2010, 1, 1⟩) = [.nein, .offen, .ja] ∧
    umwandlungszeitVorbei .kieferDepartment ⟨2012, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧ umwandlungszeitVorbei .kieferDepartment ⟨2011, 12, 31⟩ ⟨2026, 1, 1⟩ = .ja ∧
    umwandlungszeitVorbei .basisversorgung ⟨2017, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧ umwandlungszeitVorbei .basisversorgung ⟨2016, 12, 31⟩ ⟨2026, 1, 1⟩ = .ja ∧
    umwandlungszeitVorbei .plastischeChirurgie ⟨2018, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧ umwandlungszeitVorbei .plastischeChirurgie ⟨2017, 12, 31⟩ ⟨2026, 1, 1⟩ = .ja ∧
    umwandlungszeitVorbei .kieferDepartment ⟨2010, 1, 1⟩ ⟨2009, 1, 1⟩ = .offen := by decide +kernel

/-- **Zweimal umbauen:** Ein Department für Unfallchirurgie war bis Ende 2015 in ein Satellitendepartment umzuwandeln, und dieses bis 1. Jänner 2021 in eine andere zulässige Form. -/
theorem unfallchirurgie_zweimal_umwandeln :
    ziel .unfallDepartment = .satellit ∧ umwandelnBis .unfallDepartment = ⟨2015, 12, 31⟩ ∧ ziel .unfallSatellit = .zulaessigeForm ∧ umwandelnBis .unfallSatellit = ⟨2021, 1, 1⟩ ∧
    ziel .kieferDepartment = .fachschwerpunkt ∧ ziel .basisversorgung = .standardspital := by decide

/-! ## Novelle 2010: Bewilligung und Versicherung (§ 65a) -/

/-- § 65a Abs 2: Mussten die Länder vorsehen, dass über ein neues Spital mit Betten oder ein selbständiges Ambulatorium nach ihrem Recht zur Novelle von 2010 zu entscheiden ist? `anhaengigSeit`: Beginn des Verfahrens. Spätere Novellen berücksichtigt die Funktion nicht.
    * @key 10010285/p65a/abs2 -/
def rechtVon2010 (anhaengigSeit : Datum) : Wertung := if anhaengigSeit.lt ⟨2011, 3, 1⟩ then .offen else .ja

/-- **Altes oder neues Bewilligungsrecht:** Für Verfahren ab 1. März 2011 mussten die Länder jedenfalls das neue Recht vorsehen, für ältere entscheidet das Land. -/
theorem bewilligung_ab_maerz_2011 : rechtVon2010 ⟨2011, 3, 1⟩ = .ja ∧ rechtVon2010 ⟨2011, 2, 28⟩ = .offen := by decide

/-- Tag, an dem die Novelle BGBl. I Nr. 61/2010 im Bund in Kraft trat. -/
def novelle2010 : Datum := ⟨2010, 8, 19⟩

/-- § 65a Abs 3, wenn das Jahr am Tag `beginn` anfängt: Ist es am Tag `heute` noch nicht vorbei, und war das Haus bei `beginn` schon rechtskräftig bewilligt? -/
def versicherungsjahrLaeuft (beginn bewilligtSeit heute : Datum) : Wertung :=
  und (ofBool (bewilligtSeit.le beginn)) (MaterielleFrist.inFristVerschiebungOffen Fristende.argKalender (beginn.plusJahre 1) heute)

/-- § 65a Abs 3: Hat das alte Haus noch Zeit, die vorgeschriebene Haftpflichtversicherung abzuschließen und der Landesregierung nachzuweisen? Nach dem Wortlaut beginnt das Jahr am 19. August 2010 (`novelle2010`). `landesgesetz`: Tag, an dem das Landesgesetz zu dieser Novelle in Kraft trat, für die Gegenlesart. `ja` und `nein` nur, wenn beide Lesarten dasselbe ergeben, sonst `offen`. `bewilligtSeit`: seit wann die Betriebsbewilligung rechtskräftig ist. `offen` auch, wenn `landesgesetz` oder `heute` vor der Novelle liegt oder `heute` vor `bewilligtSeit`.
    * @key 10010285/p65a/abs3 -/
def nochZeitFuerVersicherung (b : Haftpflicht.Betreiber) (landesgesetz bewilligtSeit heute : Datum) : Wertung :=
  if landesgesetz.lt novelle2010 || heute.lt novelle2010 || heute.lt bewilligtSeit then .offen
  else
    let wortlaut := versicherungsjahrLaeuft novelle2010 bewilligtSeit heute
    und (Haftpflicht.noetig b) (if wortlaut == versicherungsjahrLaeuft landesgesetz bewilligtSeit heute then wortlaut else .offen)

/-- **Ein Jahr für die Versicherung:** Ein Privatspital mit alter Bewilligung hatte bis 19. August 2011 Zeit, heute nicht mehr. Trat das Landesgesetz erst am 1. März 2011 in Kraft, ist die Zeit bis 1. März 2012 offen. Ebenso offen ist sie für ein Haus, das zwischen den beiden Tagen bewilligt wurde. Ein späteres Haus hatte diese Zeit nie. Fällt das Ende auf einen Sonntag, ist auch der Montag offen. -/
theorem ein_jahr_fuer_die_versicherung :
    [⟨2010, 8, 18⟩, ⟨2010, 8, 19⟩, ⟨2011, 8, 19⟩, ⟨2011, 8, 20⟩, ⟨2026, 12, 28⟩].map (nochZeitFuerVersicherung .anderer novelle2010 ⟨2000, 1, 1⟩) = [.offen, .ja, .ja, .nein, .nein] ∧
    [⟨2010, 9, 1⟩, ⟨2011, 8, 19⟩, ⟨2011, 8, 20⟩, ⟨2012, 3, 1⟩, ⟨2012, 3, 2⟩, ⟨2026, 12, 28⟩].map (nochZeitFuerVersicherung .anderer ⟨2011, 3, 1⟩ ⟨2000, 1, 1⟩) = [.ja, .ja, .offen, .offen, .nein, .nein] ∧
    [⟨2011, 10, 16⟩, ⟨2011, 10, 17⟩, ⟨2011, 10, 18⟩].map (nochZeitFuerVersicherung .anderer ⟨2010, 10, 16⟩ ⟨2000, 1, 1⟩) = [.offen, .offen, .nein] ∧
    [⟨2010, 8, 19⟩, ⟨2010, 8, 20⟩, ⟨2011, 3, 1⟩, ⟨2011, 3, 2⟩, ⟨2011, 4, 2⟩].map (nochZeitFuerVersicherung .anderer ⟨2011, 3, 1⟩ · ⟨2011, 4, 1⟩) = [.ja, .offen, .offen, .nein, .offen] ∧
    nochZeitFuerVersicherung .gebietskoerperschaft novelle2010 ⟨2000, 1, 1⟩ ⟨2010, 9, 1⟩ = .nein ∧
    nochZeitFuerVersicherung .anderer ⟨2010, 8, 18⟩ ⟨2000, 1, 1⟩ ⟨2010, 9, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.KAKuG.Uebergang

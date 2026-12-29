import AustrianLawLean.Heilvorkommen.Fristen

/-!
# NÖ Heilvorkommen- und Kurortegesetz 1978 (NÖ HKG): Nachweise, Fristen, Kurort-Arzt, Ausbildung, Erste Hilfe, Sperre, Zurücknahme, Strafe

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer `20000627`, Stand der Abfrage 29. Dezember 2026.
Dokumentnummern der hier zitierten Bestimmungen: § 2 `LNO40045041` (seit 1. Januar 2020), § 6 `LNO40045045` (seit 1. Januar 2020),
§ 8 `LNO40045047` (seit 1. Januar 2020), § 11 `LNO40052165` (seit 18. November 2020), § 12 `LNO40052166` (seit 18. November
2020), § 13 `LNO40045052` (seit 1. Januar 2020), § 15 `LNO40005159` (seit 1. Januar 2015), § 16 `LNO40045055`, § 23
`LNO40045062` (beide seit 1. Januar 2020), § 26 `LNO40005171`, § 28 `LNO40005175` (beide seit 1. Januar 2015).

Zitate (wörtlich nach dem RIS-Text):
* **§ 2 Abs 3 NÖ HKG:** „Die Nachweise dürfen im Zeitpunkte der Antragstellung nicht älter als ein Jahr sein.“
* **§ 6 Abs 3 NÖ HKG:** „Die Nachweise dürfen im Zeitpunkte der Antragstellung nicht älter als drei Monate sein.“
* **§ 11 Abs 2 lit e NÖ HKG:** „insbesondere ein Zertifikat der Österreichischen Ärztekammer über eine fachspezifische Ausbildung in der Dauer von zumindest 2 Wochen“
* **§ 11 Abs 6 NÖ HKG:** „Die Bezirksverwaltungsbehörde hat die Sperre von Kuranstalten oder Kureinrichtungen zu verfügen, wenn diese ohne die im Abs. 1 oder 8 vorgeschriebene Bewilligung, entgegen den Bestimmungen des § 12, entgegen den Bestimmungen der Anstaltsordnung oder ohne eine solche oder unter Mißachtung der nach Abs. 5 festgesetzten Bedingungen und Auflagen betrieben werden.“
* **§ 11 Abs 2 lit g NÖ HKG:** „als fachlich qualifiziert gelten Personen, die einen Erste Hilfe Kurs im Ausmaß von 16 Stunden und einen Sanitätsgrundkurs im Ausmaß von 40 Stunden absolviert haben“
* **§ 23 Abs 1 und 2 NÖ HKG:** Zurücknahme „ist […] zurückzunehmen“, wenn „eine für die Anerkennung oder Erteilung der Bewilligung vorgeschriebene Voraussetzung weggefallen ist oder ein ursprünglich bestandener und noch fortdauernder Mangel nachträglich hervorkommt“; sie „können […] zurückgenommen werden“, wenn „sonstige schwerwiegende Mängel, die geeignet sind, die erwartete Heilwirkung zu beeinträchtigen, trotz Aufforderung innerhalb einer festgesetzten angemessenen Frist nicht behoben werden“.
* **§ 26 Abs 2 NÖ HKG:** „mit Geld bis zu € 2.200,-, im Falle der Uneinbringlichkeit der Geldstrafe mit Arrest bis 1 Monat zu bestrafen.“
* **§ 8 Abs 3 lit d Z 3 NÖ HKG:** „bei einer Jahresfrequenz von weniger als 500 Kurgästen die dauernde Anwesenheit eines Arztes wenigstens während der Saison“
* **§ 12 Abs 3 NÖ HKG:** „ein geeigneter Stellvertreter binnen einer Frist von drei Monaten, gerechnet vom Tode des bisher Berechtigten, nicht bestellt“
* **§ 13 Abs 3 NÖ HKG:** „Die Kuranstaltenordnung und jede wesentliche Änderung derselben ist der Bezirksverwaltungsbehörde zwei Monate vor Inkrafttreten anzuzeigen.“
* **§ 15 Abs 1 NÖ HKG:** „mindestens alle zwanzig Jahre eine Vollanalyse (Anhänge III, IV und VI) und mindestens alle fünf Jahre eine Kontrollanalyse“
* **§ 16 Abs 1 und 2 NÖ HKG:** „binnen sechs Monaten nach Anerkennung als Heilvorkommen“, „ein höchstens sechs Monate altes Gutachten“; „soweit die Landesregierung nicht binnen sechs Monaten nach Erhalt der Meldung deren Anführung oder Anwendung untersagt“
* **§ 28 Abs 2 NÖ HKG** (Altbestand): Anerkennung oder Nutzung „kann von der Landesregierung zurückgenommen bzw. untersagt werden“.

Annahmen (Lesarten):
(1) Monate werden kalendarisch gerechnet, mit der Klemmregel des Grundlagenmoduls (fehlt der Tag im Zielmonat, gilt der letzte Tag dieses Monats).
(2) „Nicht älter als“ wird wie im Modul zum K-HKG gelesen: am Jahrestag (bzw. am Tag drei Monate später) noch nicht älter (Grenze eingeschlossen). Lesart.
(3) § 11 Abs 2 lit e nennt das Zertifikat mit „insbesondere“: es ist ein Beispiel für den Nachweis der Kenntnisse, nicht der einzige. Ohne Zertifikat ist die Kenntnis nicht widerlegt, sondern offen.
(4) § 11 Abs 2 lit g sagt „gelten als“ nur für die Kurse; andere Nachweise schließt der Satz nicht aus. Ohne die beiden Kurse ist die Qualifikation daher offen, nicht verneint.
(5) § 23 Abs 1 nennt die Landesregierung für Anerkennungen und Bewilligungen nach §§ 2, 6, 8, 17 und die Bezirksverwaltungsbehörde für § 11 Abs 1. Die Zuständigkeit ist nicht Teil dieses Moduls.
(6) Nachweis-, Frist- und Strafefunktionen geben für Sachverhalte vor den Fassungsdaten `none` aus; die übrigen Funktionen haben keinen Stichtag.
(7) Fristenden an freien Tagen und das Frühjahr 2020 behandelt `Heilvorkommen.Fristen`. Die Vorlauffristen („mindestens … vorher“) rechnen das Frühjahr 2020 nicht. Das Nachweisalter ist keine laufende Frist und wird nicht verschoben.
(8) § 28 Abs 2 reiht die Gründe mit Beistrichen; das Modell liest drei Alternativen: versiegt oder aufgebraucht, so verändert, dass der Charakter verloren ist, oder nicht gesetzmäßige Anlagen bzw. Tätigkeit, deren aufgetragene Behebung nicht erfolgt ist.
Fiktion und Unterlagen: § 16 Abs 1 verlangt zur Anzeige ein höchstens sechs Monate altes Gutachten. Ob eine Eingabe ohne diese Unterlagen die Frist auslöst, sagt das Gesetz nicht. Eine
Fiktion gibt das Modell daher nur, wenn die Vollständigkeit feststeht (Eingabe); sonst ist sie offen.

## Geltungsbeginn

§ 2, § 6, § 8, § 13, § 16 und § 23 gelten seit 1. Januar 2020, § 11 und § 12 seit 18. November 2020, § 15, § 26 und § 28 seit 1. Januar 2015 (Fassungsdaten der RIS-Dokumente). Für frühere Sachverhalte geben die Frist-, Nachweis- und Strafefunktionen `none` aus.

**Altbestand (§ 28 Abs 1 und 2):** Was beim Inkrafttreten behördlich anerkannt war, braucht keine neue Anerkennung oder Bewilligung; für die Zurücknahme gilt dann nicht § 23, sondern die Befugnis des § 28 Abs 2 (`zuruecknahmeAltbestand`).

## Rechtsprechung

Abgefragt im RIS unter dem Titel des Gesetzes (Stand 29. Dezember 2026). Zitiert wird nur eine Entscheidung als Quelle, kein Rechtssatz: LVwG Niederösterreich, 27. Juli 2023, LVwG-S-1918/001-2022, ECLI:AT:LVWGNI:2023:LVwG.S.1918.001.2022. Sie hebt eine Geldstrafe nach § 26 Abs 1 lit f und Abs 2 auf und stellt das Verfahren ein. Nach den Entscheidungsgründen ist der Betrieb einer Kuranstalt ohne ärztliche Leitung im Katalog des § 26 Abs 1 nicht unter Strafe gestellt; die Tatbestände sind nicht modelliert, daher stützt sich kein Satz dieses Moduls auf die Entscheidung. Ein Rechtssatz VwGH 25. 2. 1966, 0954/65 (Auflagen nach § 8 Abs 4 auch bei heilklimatischen Kurorten, Gesetz LGBl Nr 228/1963) betrifft keine der modellierten Funktionen.

## Befunde

* **Ein Nachweis hat in Niederösterreich zwei verschiedene Fristen:** ein Jahr für die Vollanalyse (§ 2 Abs 3), drei Monate für die Nutzungsbewilligung (§ 6 Abs 3). Die Grenze der drei Monate ist am Monatsende nach der Klemmregel zu rechnen (`nachweisDrei_klemme`; Grenze in `nachweisDrei_grenze`).
* **Das Zertifikat der Ärztekammer ist ein Beispiel, kein Erfordernis** (§ 11 Abs 2 lit e): ohne es bleibt die Kenntnis offen (`kenntnisArzt_grenze`).
* **Die Zurücknahme nach § 23 (für Anerkennungen nach diesem Gesetz) kennt drei Ausgänge:** Pflicht bei Wegfall oder fortdauerndem Mangel, Befugnis bei schweren Mängeln nach Aufforderung, sonst nichts. „Nicht geboten“ ist nicht „nein“ (`zuruecknahme_nie_pflicht_ohne_grund`). Für Altbestand gibt es nur die Befugnis (`altbestand_nie_pflicht_noe`).

## Nicht modelliert

* § 1 bis § 5 (Begriffe, Anerkennung als Heilquelle, Heilpeloid, sonstige Vorkommen mit den Anhängen I bis VII): Analysen und Mindestgehalte sind Tatsachen, nicht modelliert.
* § 6 Abs 2 lit a, b und d (Anerkennung, Fassung, Entzug von Inhaltsstoffen): Tatsachen; lit c nur mit der Schwelle für Säuerlinge (`Heilvorkommen.Fristen.saeuerlingBadekurGenuegt`).
* § 7 (Bezeichnung), § 8 bis § 10 außer der Arzt-Schwelle (Anerkennung als Kurort, Klimafaktoren): Wertungen und Gutachten.
* § 11 Abs 1, 2 lit a bis d, f, h bis l, Abs 3 bis 5, 7 und 8 (Betriebsbewilligung, Aufhebung der Sperre auf Antrag, Änderungen): außer lit e, lit g und der Sperre des Abs 6 Tatsachen oder Wertungen ohne Zahl.
* **Mutmaßlicher Verweisfehler (nicht geprüft):** § 12 verlangt die Eignung nach „§ 11 Abs. 2 lit.f“, die persönlichen Voraussetzungen stehen heute in lit h. Ebenso verweisen § 26 Abs 1 lit g auf „§ 25 Abs. 3“ (§ 25 hat keine Absätze) und lit i auf „§ 16 Abs. 3“ (die Untersagung steht in Abs 2). Die Fassungsgeschichte ist nicht geprüft.
* § 12 Abs 1 und 2 (Anzeige, Stellvertreter), § 13 Abs 1, 2 und 4 (Inhalt der Kuranstaltsordnung), § 14 (Verschwiegenheit), § 16 Abs 3 außer dem Fristbeginn und Abs 4 (sinngemäße Anwendung), § 17 (Vertrieb), § 19 und § 20 (Kurkommission), § 24 und § 25 (Enteignung, Verfahren): Wertungen und Organisation; §§ 18, 21, 22 sind entfallen. Die Zehn-Jahres-Gutachten des § 15 Abs 2 sind wie in Salzburg zu rechnen und nicht eigens modelliert.
* § 26 Abs 1 (Tatbestände der Verwaltungsübertretung) und Abs 3 (Verfall): nicht modelliert.
* § 27a (Notifizierung): ohne Rechtsfolge für die Bürger.
* § 28 Abs 3 bis 5 (einmalige Jahres- und Halbjahresfristen ab dem Inkrafttreten): abgelaufen. § 29, § 30 (Schluss).
* Die Fassungen vor den genannten Daten (Nachweise nach 2015 und 2019) sind nicht gelesen.
Keine Rechtsauskunft. Siehe README.

## Stellen ohne Rechenregel

@nicht-modelliert 20000627/p11/abs1: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p11/abs3: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p11/abs4: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p11/abs5: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p11/abs7: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p11/abs8: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p11/abs9: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p12/abs1: Anzeige und Stellvertreter: Tatsachen
@nicht-modelliert 20000627/p12/abs2: Anzeige und Stellvertreter: Tatsachen
@nicht-modelliert 20000627/p13/abs1: Inhalt der Kuranstaltsordnung
@nicht-modelliert 20000627/p13/abs2: Inhalt der Kuranstaltsordnung
@nicht-modelliert 20000627/p13/abs4: Inhalt der Kuranstaltsordnung
@nicht-modelliert 20000627/p16/abs4: sinngemäße Anwendung
@nicht-modelliert 20000627/p2/abs1: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p2/abs2: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p2/abs4: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p23/abs3: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 20000627/p26/abs1: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 20000627/p26/abs3: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 20000627/p28/abs1: einmalige Fristen ab Inkrafttreten, abgelaufen
@nicht-modelliert 20000627/p28/abs3: einmalige Fristen ab Inkrafttreten, abgelaufen
@nicht-modelliert 20000627/p28/abs4: einmalige Fristen ab Inkrafttreten, abgelaufen
@nicht-modelliert 20000627/p28/abs5: einmalige Fristen ab Inkrafttreten, abgelaufen
@nicht-modelliert 20000627/p6/abs1: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p6/abs2: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 20000627/p6/abs4: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
-/
-- Modultabelle: §§ 2, 6, 8, 11, 12, 13, 15, 16, 23, 26, 28 NÖ HKG | `nachweisDrei_grenze`, `kenntnisArzt_grenze`

namespace AustrianLawLean.NoeHKG.Heilvorkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Heilvorkommen.Fristen

/-- Geltungsbeginn der Fassung der Nachweisregel (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnNachweis : Datum := ⟨2020, 1, 1⟩

/-- Geltungsbeginn der Fassung der Strafvorschrift (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnStrafe : Datum := ⟨2015, 1, 1⟩

/-- § 2 Abs 3 NÖ HKG: Nachweise zum Zeitpunkt der Antragstellung nicht älter als ein Jahr (Fassung seit 1. Januar 2020).
@key p2/abs3/satz2 -/
def nachweisEinJahr (nachweis antrag : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis antrag then nichtAelterAlsMonate 12 nachweis antrag else none

/-- § 6 Abs 3 NÖ HKG: Nachweise zum Zeitpunkt der Antragstellung nicht älter als drei Monate (Fassung seit 1. Januar 2020).
@key p6/abs3 -/
def nachweisDreiMonate (nachweis antrag : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis antrag then nichtAelterAlsMonate 3 nachweis antrag else none

/-- Grenzen der drei Monate: am Tag drei Monate später noch aktuell, einen Tag danach nicht mehr. -/
theorem nachweisDrei_grenze :
    nachweisDreiMonate ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = some true ∧
    nachweisDreiMonate ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some false := by decide

/-- Klemmregel: ein Nachweis vom 30. November ist drei Monate später am 28. Februar (2027) noch aktuell. -/
theorem nachweisDrei_klemme :
    nachweisDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = some true ∧
    nachweisDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = some false := by decide

/-- Beispiel: ein Jahr gilt für die Vollanalyse, drei Monate sind enger. -/
example : nachweisEinJahr ⟨2026, 3, 15⟩ ⟨2026, 9, 1⟩ = some true ∧
    nachweisDreiMonate ⟨2026, 3, 15⟩ ⟨2026, 9, 1⟩ = some false := by decide

/-- Ergebnis der Kenntnis-Frage nach § 11 Abs 2 lit e. `zertifikatTage` sind die Tage eines fachspezifischen Zertifikats der Ärztekammer (Annahme: Aussteller und Fachbezug werden nicht geprüft). Zwei Wochen gelten als 14 Kalendertage (Lesart). `none` heißt offen: der Zertifikats-Nachweis ist nur ein Beispiel.
@key p11/abs2/lite -/
def kenntnisArzt (zertifikatTage : Nat) : Option Bool :=
  if 14 ≤ zertifikatTage then some true else none

/-- Grenze der Ausbildungsdauer: zwei Wochen (14 Tage) genügen, 13 Tage belegen die Kenntnis nicht im Modell. -/
theorem kenntnisArzt_grenze : kenntnisArzt 14 = some true ∧ kenntnisArzt 13 = none := by decide

/-- § 11 Abs 2 lit g NÖ HKG: „gelten als“ fachlich qualifiziert bei 16 Stunden Erste Hilfe und 40 Stunden Sanitätsgrundkurs.
@key p11/abs2/litg -/
def ersteHilfeQualifiziert (ersteHilfeStunden sanitaetStunden : Nat) : Option Bool :=
  if 16 ≤ ersteHilfeStunden && 40 ≤ sanitaetStunden then some true else none

/-- Grenzen der Kursdauer: genau 16 und 40 Stunden genügen, eine Stunde weniger nicht im Modell. -/
theorem ersteHilfe_grenze :
    ersteHilfeQualifiziert 16 40 = some true ∧
    ersteHilfeQualifiziert 15 40 = none ∧
    ersteHilfeQualifiziert 16 39 = none := by decide

/-- Ergebnis der Zurücknahme nach § 23 NÖ HKG. `nichtGeboten` heißt: der Text verlangt keine Zurücknahme. -/
inductive Zuruecknahme where
  | pflicht
  | kann
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 2 NÖ HKG. Eingaben sind Tatsachen: Wegfall einer Voraussetzung, fortdauernder Mangel,
schwerer Mangel nach fruchtloser Aufforderung.
@key p23/abs1, p23/abs2 -/
def zuruecknahme (wegfall fortdauernderMangel schwererMangelNichtBehoben : Bool) : Zuruecknahme :=
  if wegfall || fortdauernderMangel then .pflicht
  else if schwererMangelNichtBehoben then .kann
  else .nichtGeboten

/-- Ohne Wegfall und ohne fortdauernden Mangel gibt es keine Pflicht zur Zurücknahme (§ 23 Abs 1). -/
theorem zuruecknahme_nie_pflicht_ohne_grund : ∀ x : Bool, zuruecknahme false false x ≠ .pflicht := by decide

/-- Beispiel: der schwere Mangel allein gibt die Befugnis, nicht die Pflicht. -/
example : zuruecknahme false false true = .kann := by decide

/-- § 26 Abs 2 NÖ HKG: Geldstrafe bis 2.200 Euro (in Cent), Arrest bis einen Monat bei Uneinbringlichkeit.
`none` für Taten vor dem 1. Januar 2015 (frühere Fassung nicht gelesen).
@key p26/abs2 -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginnStrafe tat then some 220000 else none

/-- Vor 2015 ist der Strafrahmen im Modell nicht angegeben. -/
theorem strafrahmen_vor_2015 : strafrahmen ⟨2014, 12, 31⟩ = none := by decide

/-- Beispiel: Tat am 1. Januar 2015. -/
example : strafrahmen ⟨2015, 1, 1⟩ = some 220000 := by decide

/-- Ergebnis der Sperre nach § 11 Abs 6 NÖ HKG. -/
inductive Sperre where
  | pflicht
  | erstFristSetzen
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 11 Abs 6 NÖ HKG: Sperre zu verfügen bei Betrieb ohne Bewilligung, entgegen § 12, entgegen oder ohne Anstaltsordnung
oder unter Missachtung von Bedingungen und Auflagen; im letzten Fall ist vorher eine Frist zur Behebung unter Androhung
der Sperre einzuräumen (`fristUngenutzt`: sie ist eingeräumt und ungenutzt verstrichen).
@key p11/abs6 -/
def sperre (ohneBewilligung entgegenSec12 ordnungVerletzt auflagenMissachtet fristUngenutzt : Bool) : Sperre :=
  if ohneBewilligung || entgegenSec12 || ordnungVerletzt then .pflicht
  else if auflagenMissachtet then (if fristUngenutzt then .pflicht else .erstFristSetzen)
  else .nichtGeboten

/-- Bei bloßer Missachtung von Auflagen geht die Frist der Sperre voraus. -/
theorem sperre_auflagen_erst_frist : sperre false false false true false = .erstFristSetzen ∧
    sperre false false false true true = .pflicht := by decide

/-- Beispiel: ohne Bewilligung wird sofort gesperrt. -/
example : sperre true false false false false = .pflicht := by decide

/-- § 28 Abs 2 NÖ HKG: Zurücknahme von Anerkennung oder Nutzung aus der Zeit vor dem Gesetz. Sie „kann“ erfolgen; eine
Pflicht nennt die Bestimmung nicht (Annahme 8).
@key p28/abs2 -/
def zuruecknahmeAltbestand (versiegt charakterVerloren mangelNichtBehoben : Bool) : Zuruecknahme :=
  if versiegt || charakterVerloren || mangelNichtBehoben then .kann else .nichtGeboten

/-- Für den Altbestand gibt es keine Pflicht zur Zurücknahme. -/
theorem altbestand_nie_pflicht_noe : ∀ x y z : Bool, zuruecknahmeAltbestand x y z ≠ .pflicht := by decide

/-- Beispiel: auch ein versiegtes altes Vorkommen gibt nur die Befugnis. -/
example : zuruecknahmeAltbestand true false false = .kann ∧ zuruecknahme true false false = .pflicht := by decide

/-- § 12 Abs 3 NÖ HKG: Ist der Stellvertreter am Tag `bestellung` rechtzeitig bestellt (binnen drei Monaten ab dem Tod)?
@key p12/abs3 -/
def stellvertreterRechtzeitig (tod bestellung : Datum) : Option Wertung :=
  if Datum.le ⟨2020, 11, 18⟩ tod then monatsfrist tod 3 bestellung else none

/-- § 13 Abs 3 NÖ HKG: Ist die Anzeige der Kuranstaltsordnung rechtzeitig vor dem Inkrafttreten?
@key p13/abs3/satz1 -/
def ordnungAnzeigeRechtzeitig (anzeige inkrafttreten : Datum) : Option Wertung :=
  if Datum.le ⟨2020, 1, 1⟩ anzeige then some (vorlauf anzeige inkrafttreten 2) else none

/-- § 13 Abs 3 NÖ HKG: Ist ein Bescheid der Behörde am Tag `bescheid` noch innerhalb der zwei Monate? Eine Rechtsfolge
des Fristablaufs nennt der Text nicht.
@key p13/abs3/satz2 -/
def beanstandungRechtzeitig (einlangen bescheid : Datum) : Option Wertung :=
  if Datum.le ⟨2020, 1, 1⟩ einlangen then monatsfrist einlangen 2 bescheid else none

/-- § 16 Abs 1 und 3 NÖ HKG: Ist die Anzeige der Indikationen rechtzeitig (binnen sechs Monaten)? `fristbeginn` ist nach Abs 1 die
Anerkennung als Heilvorkommen; bei Luft- und heilklimatischen Kurorten und bei Kuranstalten außerhalb solcher Kurorte nach Abs 3
der Erhalt der Entscheidung über die Anerkennung als Kurort bzw. über die Betriebsbewilligung.
@key p16/abs1/satz1, p16/abs3 -/
def indikationenAnzeigeRechtzeitig (fristbeginn anzeige : Datum) : Option Wertung :=
  if Datum.le geltungsbeginnNachweis fristbeginn then monatsfrist fristbeginn 6 anzeige else none

/-- § 16 Abs 1 NÖ HKG: Das Gutachten zur Anzeige ist „höchstens sechs Monate“ alt.
@key p16/abs1/satz2 -/
def indikationsgutachtenAktuell (gutachten anzeige : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis anzeige then nichtAelterAlsMonate 6 gutachten anzeige else none

/-- § 16 Abs 2 NÖ HKG: Die Indikationen gelten als anerkannt, soweit die Landesregierung nicht binnen sechs Monaten nach
Erhalt der Meldung untersagt.
@key p16/abs1 -/
def indikationsStand (einlangen : Datum) (untersagungAm : Option Datum) (pruefTag : Datum)
    (unterlagenVollstaendig : Wertung) : Option Stand :=
  if Datum.le geltungsbeginnNachweis einlangen then (monatsFiktion einlangen 6 untersagungAm pruefTag).map (nurVollstaendig unterlagenVollstaendig) else none

/-- Beispiele zu §§ 12, 13 und 16: letzter Tag und der Tag danach. -/
example : stellvertreterRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    stellvertreterRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    ordnungAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧
    ordnungAnzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 2⟩ = some .nein ∧
    beanstandungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    beanstandungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    indikationenAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .nein ∧
    indikationsgutachtenAktuell ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some true ∧
    indikationsgutachtenAktuell ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some false ∧
    indikationsStand ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ .ja = some .fiktion := by decide +kernel

/-- Die engere Gegenlesart des § 28 Abs 2: nur versiegt oder verändert **und** dazu nicht behobene Mängel. -/
def zuruecknahmeAltbestandEng (versiegt charakterVerloren mangelNichtBehoben : Bool) : Zuruecknahme :=
  if (versiegt || charakterVerloren) && mangelNichtBehoben then .kann else .nichtGeboten

/-- Die Lesarten gehen bei einem bloß versiegten Vorkommen auseinander; eine Pflicht gibt keine. -/
theorem altbestand_lesarten_noe : zuruecknahmeAltbestand true false false ≠ zuruecknahmeAltbestandEng true false false := by
  decide

/-- Ohne feststehende Vollständigkeit keine Fiktion (§ 16 Abs 1: Gutachten zur Anzeige). -/
example : indikationsStand ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ .nein = some .fraglich ∧
    indikationsStand ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ .nein = some .nochOffen := by decide +kernel

/-- Geltungsbeginn: am Tag davor keine Antwort, ab dem ersten Tag eine; dazu letzter Tag und Tag danach der einzelnen Fristen. -/
theorem geltung_und_fristen_noe :
    nachweisEinJahr ⟨2019, 6, 1⟩ ⟨2019, 12, 31⟩ = none ∧ nachweisEinJahr ⟨2019, 6, 1⟩ ⟨2020, 1, 1⟩ = some true ∧
    nachweisEinJahr ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧ nachweisEinJahr ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false ∧
    nachweisDreiMonate ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some true ∧ nachweisDreiMonate ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some false ∧
    indikationsgutachtenAktuell ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = some true ∧ indikationsgutachtenAktuell ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = some false ∧
    strafrahmen ⟨2014, 12, 31⟩ = none ∧ strafrahmen ⟨2015, 1, 1⟩ = some 220000 ∧
    stellvertreterRechtzeitig ⟨2020, 11, 17⟩ ⟨2020, 12, 1⟩ = none ∧ stellvertreterRechtzeitig ⟨2020, 11, 18⟩ ⟨2020, 12, 1⟩ = some .ja ∧
    beanstandungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 3, 12⟩ = some .ja ∧ beanstandungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 3, 15⟩ = some .nein ∧
    indikationenAnzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = some .ja ∧
    indikationsStand ⟨2019, 12, 31⟩ none ⟨2021, 1, 1⟩ .ja = none := by decide +kernel

end AustrianLawLean.NoeHKG.Heilvorkommen

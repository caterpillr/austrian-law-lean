import AustrianLawLean.Heilvorkommen.Fristen

/-!
# Oö. Heilvorkommen- und Kurortegesetz (Oö. HKG): Nachweise, Fristen, Werbung, Sperre, Zurücknahme, Strafe

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer `10000048`, Stand der Abfrage 29. Dezember 2026.
Dokumentnummern: § 2 `LOO40004911`, § 8 `LOO40004914`, § 11 `LOO40021089` (seit 25. April 2020), § 12 `LOO40012378` (seit 1. Juli 2012), § 13 `LOO40004909`, § 15 `LOO40004916`, § 16 `LOO40004918`, § 18 `LOO40004919`,
§ 21 `LOO40004922` (alle seit 30. August 2003), § 20 `LOO40021090` (seit 25. April 2020).

Zitate (wörtlich nach dem RIS-Text):
* **§ 2 Abs 3 Oö. HKG:** „Die Nachweise dürfen nicht älter als ein Jahr sein.“
* **§ 16 Abs 1 Oö. HKG:** „Werbung für ein Heilvorkommen und dessen Produkte darf nur für ein gemäß § 2 Abs. 1 anerkanntes Heilvorkommen und dessen Produkte erfolgen“
* **§ 16 Abs 2 Oö. HKG:** „darf weder Aussagen noch bildliche Darstellungen enthalten, die 1. dem Heilvorkommen eine über seine tatsächliche Wirkung hinausgehende Wirkung beimessen, 2. fälschlich den Eindruck erwecken, dass ein Erfolg regelmäßig erwartet werden kann, oder 3. im Widerspruch zur Bezeichnung (§ 7) stehen.“
* **§ 18 Oö. HKG:** Anerkennungen und Bewilligungen „sind von der Behörde zurückzunehmen, wenn 1. das Heilvorkommen versiegt oder aufgebraucht ist oder 2. eine Voraussetzung für die Anerkennung oder Bewilligung weggefallen ist oder 3. ein ursprünglich bestandener und noch fortdauernder Mangel […] nachträglich hervorkommt oder 4. sonstige schwere Mängel, die geeignet sind, die erwartete Heilwirkung zu beeinträchtigen, trotz Aufforderung innerhalb einer festgesetzten angemessenen Frist nicht behoben werden.“
* **§ 11 Abs 5 Oö. HKG:** „Die Sperre einer Kuranstalt ist von der Behörde anzuordnen, wenn 1. die Kuranstalt ohne Bewilligung betrieben wird oder 2. Voraussetzungen für die Erteilung der Bewilligung nicht erfüllt sind und aus diesem Grund ein gesicherter Betrieb der Kuranstalt nicht gewährleistet ist.“
* **§ 12 Abs 3 Oö. HKG:** Bestellung eines Stellvertreters „binnen einer Frist von acht Wochen, gerechnet vom Tode“.
* **§ 20 Abs 2 Oö. HKG:** „Verwaltungsübertretungen gemäß Abs. 1 sind mit Geldstrafe bis zu 2.200 Euro zu bestrafen.“
* **§ 2 Abs 4 und 5 Oö. HKG:** „Der Anzeige ist ein Gutachten eines medizinischen Sachverständigen für Balneologie, das nicht älter als ein Jahr sein darf, anzuschließen.“ „binnen drei Monaten ab Einlangen der Anzeige gemäß Abs. 4 zu versagen, wenn sie den Erkenntnissen der medizinischen Wissenschaft widersprechen, andernfalls gilt die Anerkennung als erteilt.“
* **§ 13 Abs 3 Oö. HKG:** „hat die Behörde binnen drei Monaten ab Einlangen der Anzeige die Genehmigung zu versagen; andernfalls gilt die Kuranstaltsordnung oder deren Änderung als genehmigt.“
* **§ 15 Abs 1 Oö. HKG:** „mindestens alle zwanzig Jahre eine Vollanalyse (Anhänge III, IV, VI) und mindestens alle fünf Jahre eine Kontrollanalyse“
* **§ 21 Abs 1 und 2 Oö. HKG** (Altbestand): Was bereits behördlich anerkannt ist, „bedürfen der nach § 2 Abs. 1 oder § 8 Abs. 1 vorgesehenen Anerkennung nicht“; die vorliegende Anerkennung „kann von der Behörde zurückgenommen bezw. untersagt werden“.

Annahmen (Lesarten):
(1) § 2 Abs 3 nennt keinen Zeitpunkt, von dem an das Jahr gerechnet wird. Das Modell verlangt den Bezugstag als Eingabe; es gibt keine Voreinstellung. Die Lesart „Antragstellung“ ist im Modul nur als Beispiel benutzt, nicht als Regel.
(2) Monate und Jahre sind kalendarisch gerechnet (Klemmregel des Grundlagenmoduls). Der Jahrestag zählt noch als aktuell (Grenze eingeschlossen; Lesart).
(3) § 16 Abs 1 und 2 sind notwendige Bedingungen („darf nur“, „darf weder“). Erfüllt eine Werbung sie nicht, ist sie unzulässig. Erfüllt sie alle (einschließlich des deutlich erkennbaren Werbecharakters nach Abs 1), folgt daraus nur, dass § 16 einer Werbung nicht entgegensteht; ob sie sonst zulässig ist (andere Vorschriften), sagt dieses Modul nicht.
(4) § 18 nennt vier Gründe; nur Z 4 verlangt eine fruchtlose Aufforderung. Anders als in Niederösterreich („kann“ bei schweren Mängeln) ist die Zurücknahme hier in allen vier Fällen Pflicht.
(5) Die Fassung von § 20 gilt seit 25. April 2020 (LGBl. Nr. 36/2020). Für frühere Taten ist die frühere Fassung nicht gelesen; die Funktion gibt dann `none` aus.
(6) Fristenden an freien Tagen und das Frühjahr 2020 behandelt `Heilvorkommen.Fristen`. Das Nachweisalter ist keine laufende Frist und wird nicht verschoben.
(7) § 21 Abs 2 reiht die Gründe mit Beistrichen; das Modell liest drei Alternativen: versiegt oder aufgebraucht, Charakter verloren, oder nicht gesetzmäßige Anlagen bzw. Tätigkeit ohne die aufgetragene Behebung.
(8) Ob für Altbestand, der nach § 21 Abs 1 keine Anerkennung braucht, geworben werden darf, obwohl § 16 Abs 1 eine Anerkennung „gemäß § 2 Abs. 1“ verlangt, ist offen.
Fiktion und Unterlagen: § 2 Abs 4 verlangt zur Anzeige ein höchstens ein Jahr altes Gutachten; bei § 13 Abs 3 ist die Kuranstaltsordnung selbst vorzulegen. Ob eine Eingabe ohne diese Unterlagen die Frist auslöst, sagt das Gesetz nicht. Eine
Fiktion gibt das Modell daher nur, wenn die Vollständigkeit feststeht (Eingabe); sonst ist sie offen.

## Geltungsbeginn

§ 2, § 8, § 13, § 15, § 16, § 18 und § 21 gelten in der Fassung seit 30. August 2003, § 20 seit 25. April 2020 (LGBl. Nr. 36/2020). Die Frist-, Nachweis- und Strafefunktionen geben für ältere Sachverhalte `none` aus; die Funktionen zu § 11 (Sperre), § 16 und § 18 haben keinen Stichtag und geben die heutige Regel.

**Altbestand (§ 21 Abs 1 und 2):** Für beim Inkrafttreten anerkannte Vorkommen gilt die Zurücknahme nach § 21 Abs 2 („kann“), nicht die Pflicht des § 18 (`zuruecknahmeAltbestand`).

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Stand 29. Dezember 2026): keine Entscheidung, auf die ein Satz dieses Moduls gestützt ist.

## Befunde

* **Der Bezugstag der Nachweis-Frist fehlt im Text** (§ 2 Abs 3): das Modell verlangt ihn als Eingabe, statt ihn festzulegen (`nachweisBezug_grenze`).
* **Bei Anerkennungen nach diesem Gesetz ist die Zurücknahme nach § 18 in allen vier Fällen Pflicht** (im Modell; als Beispiel gezeigt für Z 4), anders als in Niederösterreich (dort „kann“ bei schweren Mängeln); für Altbestand gibt es nur die Befugnis (`altbestand_nie_pflicht_ooe`).
* **Die Werbung steht § 16 nur dann nicht entgegen, wenn die Anerkennung vorliegt, der Werbecharakter deutlich ist und keine der drei Aussagen gemacht wird; das ist eine notwendige Bedingung und keine Erlaubnis** (`werbung_kein_hindernis_nur_bei_allen`).

## Nicht modelliert

* § 1 bis § 6 (Begriffe, Anerkennung als Heilquelle, Peloid, sonstiges Vorkommen mit den Analysen): Tatsachen und Gutachten, nicht modelliert.
* § 7 (Bezeichnung), § 8 bis § 10 außer Arzt- und Apotheken-Schwelle (Kurort, heilklimatischer Kurort, Bezeichnung): Wertungen und Gutachten (`Heilvorkommen.Fristen.arztGanzjaehrig`, `Heilvorkommen.Fristen.apothekeGenuegt`).
* § 11 Abs 1 bis 4 (Bewilligung und ihre Voraussetzungen), § 12 Abs 1 und 2 (Anzeige, Stellvertreter), § 13 Abs 1, 2 und 4 (Inhalt der Kuranstaltsordnung), § 14 (Verschwiegenheit): Wertungen und Verfahren. § 15 Abs 2 (Klimagutachten alle zehn Jahre) wie in Salzburg zu rechnen, nicht eigens modelliert.
* § 16 Abs 3 (unsachliche oder unwahre Informationen über Kuranstalten): Wertung; strafbar nach § 20 Abs 1 Z 1.
* § 17 (Vertrieb der Produkte): nicht modelliert.
* § 18a bis § 19 (sanitäre Aufsicht, Behörden): Verfahren, nicht modelliert.
* § 20 Abs 1 (Tatbestände der Verwaltungsübertretung, Z 1 bis 7): nicht modelliert; Abs 2 nur mit dem Strafrahmen.
* § 21 Abs 3 bis 5 (einmalige Jahres- und Halbjahresfristen ab dem Inkrafttreten): abgelaufen. § 20 Abs 1 verweist auf die „Übergangsbestimmungen des § 22“, die in § 21 stehen (§ 22 sind die Schlussbestimmungen).
* Die Fassungen vor den genannten Daten sind nicht gelesen.
Keine Rechtsauskunft. Siehe README.

## Stellen ohne Rechenregel

@nicht-modelliert 10000048/p11/abs1: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10000048/p11/abs2: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10000048/p11/abs3: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10000048/p11/abs4: Betriebsbewilligung: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10000048/p12/abs1: Anzeige und Stellvertreter: Tatsachen
@nicht-modelliert 10000048/p12/abs2: Anzeige und Stellvertreter: Tatsachen
@nicht-modelliert 10000048/p13/t1: Anzeige und Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000048/p13/abs1: Anzeige und Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000048/p13/abs2: Anzeige und Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000048/p13/abs4: Anzeige und Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000048/p16/t1: unsachliche Information: Wertung
@nicht-modelliert 10000048/p16/abs3: unsachliche Information: Wertung
@nicht-modelliert 10000048/p2/t1: Anerkennung und Nachweise als Tatsachen
@nicht-modelliert 10000048/p2/abs1: Anerkennung und Nachweise als Tatsachen
@nicht-modelliert 10000048/p2/abs2: Anerkennung und Nachweise als Tatsachen
@nicht-modelliert 10000048/p2/abs4: Anerkennung und Nachweise als Tatsachen
@nicht-modelliert 10000048/p20/abs1: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 10000048/p20/abs3: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 10000048/p21/t1: Anerkennung und Fristen für den Altbestand sind abgelaufen oder Tatsachen
@nicht-modelliert 10000048/p21/abs1: Anerkennung und Fristen für den Altbestand sind abgelaufen oder Tatsachen
@nicht-modelliert 10000048/p21/abs3: Anerkennung und Fristen für den Altbestand sind abgelaufen oder Tatsachen
@nicht-modelliert 10000048/p21/abs4: Anerkennung und Fristen für den Altbestand sind abgelaufen oder Tatsachen
@nicht-modelliert 10000048/p21/abs5: Anerkennung und Fristen für den Altbestand sind abgelaufen oder Tatsachen
-/
-- Modultabelle: §§ 2, 8, 11, 12, 13, 15, 16, 18, 20, 21 Oö. HKG | `nachweisBezug_grenze`, `altbestand_nie_pflicht_ooe`

namespace AustrianLawLean.OoeHKG.Heilvorkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Heilvorkommen.Fristen

/-- Geltungsbeginn der Fassung der Nachweisregel (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnNachweis : Datum := ⟨2003, 8, 30⟩

/-- Geltungsbeginn der Fassung der Strafvorschrift (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnStrafe : Datum := ⟨2020, 4, 25⟩

/-- § 2 Abs 3 Oö. HKG: die Nachweise dürfen nicht älter als ein Jahr sein; der Bezugstag ist eine Eingabe
(Annahme 1). `none`, wenn der Bezugstag vor dem Fassungsdatum liegt oder der Nachweis nach dem Bezugstag datiert ist.
@key p2/abs3/satz2 -/
def nachweisAktuell (nachweis bezugstag : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis bezugstag then nichtAelterAlsMonate 12 nachweis bezugstag else none

/-- Grenze am Jahrestag, Bezugstag als Eingabe: derselbe Nachweis ist am Jahrestag aktuell, einen Tag später nicht mehr. -/
theorem nachweisBezug_grenze :
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false := by decide

/-- Die Antwort hängt am Bezugstag: derselbe Nachweis ist zur Antragstellung aktuell, zum späteren Zeitpunkt der Vorlage nicht. -/
example : nachweisAktuell ⟨2026, 3, 1⟩ ⟨2026, 10, 1⟩ = some true ∧
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ = some false := by decide

/-- § 16 Abs 1 und 2 Oö. HKG: Werbung ist nur für ein anerkanntes Heilvorkommen zulässig, muss den Werbecharakter
deutlich zeigen und darf keine der drei Aussagen des Abs 2 enthalten. Das Ergebnis ist nur „steht nicht entgegen“, nie
„zulässig“ (Annahme 3); für Altbestand ohne Anerkennung nach § 2 Abs 1 ist es `offen` (Annahme 8). -/
inductive WerbungStand where
  | unzulaessig
  | offen
  | stehtNichtEntgegen
  deriving DecidableEq, Repr

/-- Die drei Aussagen des § 16 Abs 2 Z 1 bis 3 sind Tatsachen der Werbung. `altbestand`: beim Inkrafttreten bereits
behördlich anerkannt (§ 21 Abs 1).
@key p16/abs1, p16/abs2 -/
def werbungStand (anerkannt altbestand werbecharakter uebertreibung erfolgserwartung widerspruchZurBezeichnung : Bool) :
    WerbungStand :=
  if !werbecharakter || uebertreibung || erfolgserwartung || widerspruchZurBezeichnung then .unzulaessig
  else if anerkannt then .stehtNichtEntgegen
  else if altbestand then .offen
  else .unzulaessig

/-- Werbung für ein nicht anerkanntes Vorkommen, das kein Altbestand ist, ist unzulässig (§ 16 Abs 1). -/
theorem werbung_ohne_anerkennung : ∀ w x y z : Bool, werbungStand false false w x y z = .unzulaessig := by decide

/-- Beispiel: eine Werbung mit einer Erfolgserwartung steht entgegen (§ 16 Abs 2 Z 2), auch bei Altbestand. -/
example : werbungStand true false true false true false = .unzulaessig ∧
    werbungStand false true true false true false = .unzulaessig := by decide

/-- Beispiele: anerkannt und sachlich steht nicht entgegen; Altbestand ist offen; getarnte Werbung steht entgegen. -/
example : werbungStand true false true false false false = .stehtNichtEntgegen ∧
    werbungStand false true true false false false = .offen ∧
    werbungStand true false false false false false = .unzulaessig := by decide

/-- § 16 Abs 1 und 2: Bei anerkanntem Vorkommen steht nichts entgegen genau dann, wenn Werbecharakter vorliegt und keine
der drei Aussagen gemacht wird. -/
theorem werbung_kein_hindernis_nur_bei_allen : ∀ a w x y z : Bool,
    werbungStand true a w x y z = .stehtNichtEntgegen ↔ (w = true ∧ x = false ∧ y = false ∧ z = false) := by decide

/-- Ergebnis der Zurücknahme. -/
inductive Zuruecknahme where
  | pflicht
  | kann
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 18 Oö. HKG (Anerkennungen und Bewilligungen nach diesem Gesetz): Zurücknahme bei Versiegen, Wegfall einer
Voraussetzung, fortdauerndem Mangel oder schwerem Mangel nach fruchtloser Aufforderung. In jedem dieser Fälle ist sie
Pflicht. `schwerNichtBehoben` (Z 4): ein schwerer Mangel, der die erwartete Heilwirkung beeinträchtigen kann und trotz
Aufforderung nicht in der gesetzten angemessenen Frist behoben wurde.
@key p18 -/
def zuruecknahme (versiegt wegfall fortdauernderMangel schwerNichtBehoben : Bool) : Zuruecknahme :=
  if versiegt || wegfall || fortdauernderMangel || schwerNichtBehoben then .pflicht else .nichtGeboten

/-- § 21 Abs 2 Oö. HKG: Anerkennung, Betrieb oder Versand aus der Zeit vor dem Gesetz „kann“ zurückgenommen bzw.
untersagt werden (Annahme 7).
@key p21/abs2 -/
def zuruecknahmeAltbestand (versiegt charakterVerloren mangelNichtBehoben : Bool) : Zuruecknahme :=
  if versiegt || charakterVerloren || mangelNichtBehoben then .kann else .nichtGeboten

/-- Für den Altbestand gibt es keine Pflicht zur Zurücknahme. -/
theorem altbestand_nie_pflicht_ooe : ∀ x y z : Bool, zuruecknahmeAltbestand x y z ≠ .pflicht := by decide

/-- Ausgewiesen: Bei Anerkennungen nach diesem Gesetz ist der schwere Mangel allein eine Pflicht; ein versiegtes altes
Vorkommen gibt nur die Befugnis. -/
theorem zuruecknahme_oe_pflicht : zuruecknahme false false false true = .pflicht ∧
    zuruecknahmeAltbestand true false false = .kann := by decide

/-- Ohne einen der vier Gründe gibt es keine Pflicht zur Zurücknahme. -/
theorem zuruecknahme_ohne_grund : zuruecknahme false false false false = .nichtGeboten := by decide

/-- § 2 Abs 5 Oö. HKG: Anerkennung angezeigter neuer Indikationen; versagt die Behörde nicht binnen drei Monaten, gilt
sie als erteilt. `versagtAm` ist der Tag der Versagung oder des Bescheides, der statt der Untersagung Auflagen oder
Bedingungen vorschreibt (Satz 2).
@key p2/abs5 -/
def indikationsStand (einlangen : Datum) (versagtAm : Option Datum) (pruefTag : Datum)
    (unterlagenVollstaendig : Wertung) : Option Stand :=
  if Datum.le geltungsbeginnNachweis einlangen then (monatsFiktion einlangen 3 versagtAm pruefTag).map (nurVollstaendig unterlagenVollstaendig) else none

/-- § 13 Abs 3 Oö. HKG: Die angezeigte Kuranstaltsordnung gilt als genehmigt, wenn die Behörde nicht binnen drei Monaten
die Genehmigung versagt.
@key p13/abs3/satz2 -/
def kuranstaltsordnungStand (einlangen : Datum) (versagtAm : Option Datum) (pruefTag : Datum)
    (unterlagenVollstaendig : Wertung) : Option Stand :=
  if Datum.le geltungsbeginnNachweis einlangen then (monatsFiktion einlangen 3 versagtAm pruefTag).map (nurVollstaendig unterlagenVollstaendig) else none

/-- Anzeige am 31. März 2026: bis 30. Juni offen, ab 1. Juli gilt die Anerkennung als erteilt. -/
example : indikationsStand ⟨2026, 3, 31⟩ none ⟨2026, 6, 30⟩ .ja = some .nochOffen ∧
    indikationsStand ⟨2026, 3, 31⟩ none ⟨2026, 7, 1⟩ .ja = some .fiktion ∧
    kuranstaltsordnungStand ⟨2026, 3, 31⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 7, 1⟩ .ja = some .erledigt ∧
    indikationsStand ⟨2003, 8, 29⟩ none ⟨2004, 1, 1⟩ .ja = none := by decide +kernel

/-- § 20 Abs 2 Oö. HKG: Geldstrafe bis 2.200 Euro (in Cent) für Taten ab dem 25. April 2020; davor `none`.
@key p20/abs2 -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginnStrafe tat then some 220000 else none

/-- Vor dem 25. April 2020 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung_ooe : strafrahmen ⟨2020, 4, 24⟩ = none := by decide

/-- Beispiel: Tat am Tag des Inkrafttretens der Fassung. -/
example : strafrahmen ⟨2020, 4, 25⟩ = some 220000 := by decide

/-- Die engere Gegenlesart des § 21 Abs 2: versiegt oder verändert **und** dazu nicht behobene Mängel. -/
def zuruecknahmeAltbestandEng (versiegt charakterVerloren mangelNichtBehoben : Bool) : Zuruecknahme :=
  if (versiegt || charakterVerloren) && mangelNichtBehoben then .kann else .nichtGeboten

/-- Die Lesarten gehen bei einem bloß versiegten Vorkommen auseinander; eine Pflicht gibt keine. -/
theorem altbestand_lesarten_ooe : zuruecknahmeAltbestand true false false ≠ zuruecknahmeAltbestandEng true false false := by
  decide

/-- Ergebnis der Sperre nach § 11 Abs 5 Oö. HKG. -/
inductive Sperre where
  | pflicht
  | erstAndrohen
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 11 Abs 5 Oö. HKG: Sperre bei Betrieb ohne Bewilligung oder wenn Bewilligungsvoraussetzungen fehlen und deshalb der
gesicherte Betrieb nicht gewährleistet ist; im zweiten Fall geht eine Androhung mit Frist voraus
(`fristUngenutzt`: angedroht und ungenutzt verstrichen).
@key p11/abs5 -/
def sperre (ohneBewilligung voraussetzungFehlt betriebUngesichert fristUngenutzt : Bool) : Sperre :=
  if ohneBewilligung then .pflicht
  else if voraussetzungFehlt && betriebUngesichert then (if fristUngenutzt then .pflicht else .erstAndrohen)
  else .nichtGeboten

/-- Fehlende Voraussetzungen führen erst zur Androhung. -/
theorem sperre_erst_androhen : sperre false true true false = .erstAndrohen ∧ sperre false true true true = .pflicht ∧
    sperre false true false true = .nichtGeboten := by decide

/-- § 12 Abs 3 Oö. HKG: Ist der Stellvertreter rechtzeitig bestellt (binnen acht Wochen ab dem Tod)?
@key p12/abs3/satz1 -/
def stellvertreterRechtzeitig (tod bestellung : Datum) : Option Wertung :=
  if Datum.le ⟨2012, 7, 1⟩ tod then wochenfrist tod 8 bestellung else none

/-- Acht Wochen ab 5. Jänner 2026: der 2. März ist rechtzeitig, der 3. März nicht. -/
example : stellvertreterRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    stellvertreterRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel

/-- Ohne feststehende Vollständigkeit keine Fiktion (§ 2 Abs 4: Gutachten zur Anzeige). -/
example : indikationsStand ⟨2026, 3, 31⟩ none ⟨2026, 7, 1⟩ .nein = some .fraglich ∧
    kuranstaltsordnungStand ⟨2026, 3, 31⟩ none ⟨2026, 7, 1⟩ .offen = some .fraglich := by decide +kernel

/-- Geltungsbeginn: am Tag davor keine Antwort, ab dem ersten Tag eine; dazu letzter Tag und Tag danach der einzelnen Fristen. -/
theorem geltung_und_fristen_ooe :
    nachweisAktuell ⟨2003, 6, 1⟩ ⟨2003, 8, 29⟩ = none ∧ nachweisAktuell ⟨2003, 6, 1⟩ ⟨2003, 8, 30⟩ = some true ∧
    strafrahmen ⟨2020, 4, 25⟩ = some 220000 ∧
    indikationsStand ⟨2003, 8, 30⟩ none ⟨2004, 1, 1⟩ .ja = some .fiktion ∧
    kuranstaltsordnungStand ⟨2003, 8, 29⟩ none ⟨2004, 1, 1⟩ .ja = none ∧ kuranstaltsordnungStand ⟨2003, 8, 30⟩ none ⟨2004, 1, 1⟩ .ja = some .fiktion ∧
    kuranstaltsordnungStand ⟨2026, 3, 31⟩ none ⟨2026, 6, 30⟩ .ja = some .nochOffen ∧
    stellvertreterRechtzeitig ⟨2012, 6, 30⟩ ⟨2012, 7, 2⟩ = none ∧ stellvertreterRechtzeitig ⟨2012, 7, 1⟩ ⟨2012, 7, 2⟩ = some .ja := by decide +kernel

end AustrianLawLean.OoeHKG.Heilvorkommen

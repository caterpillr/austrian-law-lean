import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Militärstrafgesetz 1970: Strafrahmen der Einberufung, der unerlaubten Abwesenheit, der Desertion und des Ungehorsams (§§ 7 bis 9, 12, 14, 17) und gesetzliche Wirkungen einer Verurteilung (§ 6)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361 (MilStG). Gilt nur für Soldaten (§ 1), die allgemeinen Strafgesetze gelten daneben, soweit das
MilStG nichts Besonderes bestimmt. Die Strafdrohungen sind hier als Freiheitsstrafe in ganzen Monaten modelliert; die alternative
Geldstrafe in Tagessätzen, die §§ 7, 8, 10, 11, 23, 27 und 37 ebenfalls nennen, ist nicht modelliert.

Modellierte Bestimmungen und Fassungen (Stand Abruf 2026-12-30):
* § 6 (`NOR40095506`, seit 1. Jänner 2008, Abs 1 in der Fassung BGBl. I Nr. 112/2007, § 39 Abs 2): gesetzliche Wirkungen.
* § 7 (`NOR40095507`, seit 1. Jänner 2008; Vorfassung seit 1998 nicht gelesen): Nichtbefolgung der Einberufung, Abs 1 bis 3.
* § 8 (`NOR12059522`, seit 1975, Lesart: ein Tag = 24 Stunden): unerlaubte Abwesenheit.
* § 9 (`NOR12059523`, seit 1. Jänner 1998): Desertion, Abs 1 und Abs 2.
* § 12 (`NOR12059526`, seit 1975) und § 14 (`NOR12059528`, seit 1975): Ungehorsam, schwerer Ungehorsam.
* § 17 (`NOR12059531`, seit 1971): Straflosigkeit der Nichtbefolgung von Befehlen.

## Geltungsbeginn

Alle Funktionen geben `offen` für eine Tat oder Verurteilung vor dem 1. Jänner 2008 (`geltungsbeginn`). Das ist eine einheitliche,
vorsichtige Grenze: Für § 6 und § 7 hat die Fassung vom 1. Jänner 2008 die frühere ersetzt, und die Vorfassungen der anderen Paragraphen
(1971, 1975, 1998) sind hier nicht gelesen. Die Übergangsbestimmungen (Art. 12, Art. 24) sind nicht gerechnet; das Modell fragt nach dem
Tag der Tat bzw. der Verurteilung.

## Jugendliche und junge Erwachsene

Für Täter unter 21 Jahren ändert das Jugendgerichtsgesetz die Strafrahmen und bei Jugendlichen die Rechtsfolgen (§§ 5, 19 JGG). Das ist
nicht gerechnet: Die Eingabe `unter21` führt zu `offen`, wo eine Tatsache für den Tatbestand nicht schon fehlt.

## Zitate

* **§ 7 Abs 1 MilStG (Ausschnitt):** „Wer der Einberufung zum Grundwehrdienst … nicht Folge leistet, ist mit Freiheitsstrafe bis zu drei Monaten
  oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“ (Ausgelassen ist die Aufzählung der übrigen
  Einberufungen; die Strafdrohung gilt für alle.)
* **§ 7 Abs 2 MilStG:** „Wer der Einberufung zum Grundwehrdienst länger als 30 Tage nicht Folge leistet, ist mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“
* **§ 7 Abs 3 MilStG:** „Wer der Einberufung … zu einer Milizübung oder … länger als acht Tage nicht Folge leistet, ist mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“
* **§ 8 MilStG:** „… entzieht er sich aber dem Dienst für länger als acht Tage, mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“ (Der erste Satz
  nennt „länger als vierundzwanzig Stunden“ und „Freiheitsstrafe bis zu sechs Monaten“.)
* **§ 9 Abs 2 MilStG:** „Wer jedoch ohne Beziehung auf einen Einsatz nach § 2 Abs. 1 lit. a WG das erste Mal desertiert ist, sich binnen sechs
  Wochen aus freien Stücken stellt und bereit ist, seine Dienstpflicht zu erfüllen, ist nicht wegen Desertion, sondern wegen unerlaubter
  Abwesenheit nach § 8 zu bestrafen.“
* **§ 6 Abs 1 MilStG (Eingangssatz, Ausschnitt):** „… zu einer mehr als einjährigen Freiheitsstrafe oder einer nicht bedingt nachgesehenen
  sechs Monate übersteigenden Freiheitsstrafe oder einer Verurteilung auch oder ausschließlich wegen des Vergehens des Missbrauchs eines
  Autoritätsverhältnisses (§ 212 StGB) …“

## Rechtsprechung

* OGH RS0087207 (9Os108/76; 10Os195/77; 10Os42/78; 11Os101/91, 29. 10. 1991): »Argumentis „Desertion“ (Überschrift), „desertiert“ und „nach § 8
  bestraft“ ist und bleibt auch ein nach § 9 Abs 2 MilStG privilegiertes Verhalten eine Desertion; es ändert sich nichts am … Tatbestand, nur die
  Strafe ist dem § 8 MilStG zu entnehmen.« Deshalb gibt `desertionRahmen` für den Fall des Abs 2 `nachParagraph8` zurück, und die Strafe ist
  die des § 8 (Rechtssatz, Auslegung über den Wortlaut hinaus).
* OGH RS0087218 (12Os14/89 u. a., 23. 2. 1989): »Nach § 12 Abs 1 Z 2 MilStG ist nicht schon die Befehlsverweigerung als solche gerichtlich strafbar,
  sondern erst das Verharren im Ungehorsam trotz Abmahnung. Nach Verstreichen eines … Zeitraumes … ist die Tat selbst dann strafbar, wenn dem
  Befehl nachträglich (verspätet) doch noch entsprochen wird.« Die Eingabe `ungehorsamFestgestellt` muss diesen Zeitraum schon enthalten.
* OGH RS0087180 (10Os199/83; 10Os4/87, 3. 3. 1987): »Die Dauer der vom Täter noch zu verrichtenden Dienstzeit, der er sich für immer zu entziehen
  sucht, ist für den Tatbestand nicht von Belang.« Deshalb ist die Restdauer keine Eingabe von `desertionRahmen`.
* OGH RS0087163 (10Os69/77, 25. 5. 1977): »Abs 2 des § 7 MilStG enthält einen eigenen Tatbestand und nicht bloß eine Qualifikation zu Abs 1 MilStG.«
  Deshalb gilt bei mehr als 30 Tagen Abs 2 an Stelle von Abs 1 (das Ergebnis ist dasselbe wie beim höheren Maß).
* OGH RS0087167 (12Os50/76, 3. 3. 1977): »Dauert die Truppenübung, zu der die Einberufung ergeht, nicht länger als dreißig Tage, dann ist es
  begrifflich ausgeschlossen, dem Befehl länger als dreißig Tage nicht Folge zu leisten.« Deshalb verlangt `einberufungHoechstMonate` die Dauer
  der Einberufung als eigene Eingabe. Die Übertragung auf Abs 3 (acht Tage) ist eine Analogie.
* OGH RS0087165 (13Os31/72 u. a., 25. 5. 1977): »Die Nichtbefolgung des Einberufungsbefehles nach § 7 MilStG stellt ein Dauerdelikt dar.«
  Für die Tatzeit eines Dauerdelikts sagt der Satz nichts; das Modell fragt nach dem Tag, den die Eingabe `tat` angibt. Ob eine über den
  1. Jänner 2008 hinaus dauernde Nichtbefolgung die neue Fassung erfasst, ist nicht entschieden (Eingabe-Tag bestimmt, Lesart).
* OGH RS0049628 (13Os31/72, 9. 5. 1972): »Die Einberufung wird mit der Zustellung des Einberufungsbefehles wirksam.« Die Zustellung ist
  deshalb eine Eingabe von `einberufungRahmen`.
* OGH RS0087170 (13Os31/72, 9. 5. 1972): bedingter Vorsatz genügt für § 7 Abs 2. Der Vorsatz ist deshalb Eingabe.
* OGH RS0087176 (9Os107/83, 9. 8. 1983): »Für die Dauer der Entziehung vom Dienst sind nicht nur die Zeiten des täglichen Dienstes im engeren
  Sinn maßgebend, sondern auch jene, während welcher dem Soldaten an sich das Recht auf Ausgang … zusteht.« Die Eingabe `stunden` von § 8
  zählt deshalb auch die dienstfreien Zeiten mit Ausgangsrecht.
* OGH RS0082607 (13Os42/72 u. a., 13. 8. 1980): § 9 unterscheidet sich von § 8 durch ein subjektives Moment: der Deserteur löst sich
  »innerlich und endgültig« vom Heer. Die Eingabe `zuEntziehenSucht` (Absicht) trägt diese Unterscheidung.
* OGH RS0087248 (12Os56/79, 20. 9. 1979): Die Verletzung der Menschenwürde (§ 17 Z 1) ist die unmenschliche oder erniedrigende Behandlung
  im Sinne des Art. 3 MRK; körperliche Gewalt genügt nur, wenn die gröbliche Missachtung der Person hinzutritt.

Judikatur-Abfragen (Stand 29. 12. 2026, gezielt je Norm, nur Rechtssätze): „MilStG § 6“ VwGH 1 Treffer (Ra 2020/04/0083, nicht zur Strafhöhe),
Justiz 0; „MilStG § 7“ Justiz 10, VwGH 2; „MilStG § 8“ Justiz 6, VwGH 0; „MilStG § 12“ Justiz 11 (10 gezeigt), VwGH 0; „MilStG § 14“ 0 und 0;
„MilStG § 17“ Justiz 1, VwGH 0; „MilStG“ allgemein VwGH 3, Justiz 10 (§§ 9, 11, 12, 24), Lvwg 0, Vfgh 0. Zu § 9 und § 12 zusätzlich die
Rechtssätze RS0087207, RS0087218 und RS0087180 oben.

## Befunde

* **Einberufung (§ 7):** Ein Grundwehrdienst mit mehr als 30 Tagen Nichtbefolgung führt zu bis zu einem Jahr (Abs 2), andere Einberufungen mit
  mehr als acht Tagen zu bis zu einem Jahr (Abs 3). Die Nichtbefolgung kann nicht länger dauern als die Einberufung selbst (RS0087167); die
  Dauer der Einberufung ist deshalb eine Eingabe, und die Schwelle gilt nur, wenn beide Zahlen über der Schwelle liegen. Für Abs 3 ist das eine
  Analogie. Zugestellt (RS0049628) und vorsätzlich (RS0087170) sind Eingaben; sonst erfasst § 7 die Tat nicht.
* **Abwesenheit (§ 8):** Die Schwelle „länger als 24 Stunden“ ist streng; 24 Stunden ergeben `keinTatbestand`, 25 Stunden bis zu sechs Monate.
  Die Schwelle „länger als acht Tage“ ist 192 Stunden: genau 192 Stunden ergeben sechs Monate, 193 Stunden bis zu einem Jahr.
  Lesart: ein Tag hat 24 Stunden (keine Rundung auf Kalendertage). Die Dauer zählt auch dienstfreie Zeiten mit Ausgangsrecht (RS0087176).
  Nach RS0082614 ist die zivile Ausbildungsstätte eines zur beruflichen Bildung befohlenen Soldaten ein zugewiesener Aufenthaltsort; das
  Verlassen ist Eingabe.
* **Desertion (§ 9):** Der Strafrahmen von sechs Monaten bis zu fünf Jahren gilt für die Absicht, sich für immer oder im Einsatz nach § 2 Abs 1 lit a oder b WG zu entziehen (die Eingabe `zuEntziehenSucht` ist so zu verstehen).
  Die Privilegierung nach Abs 2 greift nur, wenn alle vier Eingaben zutreffen (erstes Mal, ohne Einsatzbezug, binnen sechs Wochen gestellt, bereit).
  Die Frist von sechs Wochen ist nicht gerechnet; ihr Ende ist eine Eingabe.
* **Gesetzliche Wirkungen (§ 6):** Eine Verurteilung mit mehr als zwölf Monaten Freiheitsstrafe löst die Wirkungen aus, auch wenn sie bedingt
  nachgesehen ist. Eine unbedingte Freiheitsstrafe von mehr als sechs Monaten löst sie aus. Der Missbrauch eines Autoritätsverhältnisses (§ 212 StGB)
  löst sie auch ohne Freiheitsstrafe aus. Entlassung (Z 1) nur bei Dienstverhältnis zum Bund, Degradierung (Z 2) nur bei Offizieren,
  Unteroffizieren und Chargen, Beförderungsunfähigkeit (Z 3) auch für Nichtsoldaten (Abs 2).
* **Ungehorsam (§§ 12, 14, 17):** Der Strafrahmen gilt, soweit ein Grund des § 17 nicht zutrifft. Andere Gründe (Rechtfertigung, Notstand,
  Absehen nach § 3 Abs 2) sind hier nicht geprüft. Bei § 12 Abs 1 Z 2 ist die Eingabe `ungehorsamFestgestellt` erst wahr, wenn der Ungehorsam
  nach der Abmahnung einen Zeitraum angedauert hat (RS0087218); eine spätere Befolgung ändert daran nichts. Die Menschenwürde (§ 17 Z 1) ist im
  Sinne des Art. 3 MRK zu verstehen (RS0087248: unmenschliche oder erniedrigende Behandlung); die Eingabe `menschenwuerdeVerletzt` folgt diesem Maßstab.

## Nicht modelliert

* **Geldstrafe in Tagessätzen** (§§ 7, 8, 10, 11, 23, 27, 37): Alternative zur Freiheitsstrafe, nicht gerechnet.
* **Ausnahmen anderer Gesetze:** Die bedingte Nachsicht der Rechtsfolgen (§ 44 Abs 2 StGB), die teilbedingte Strafe und das
  Jugendgerichtsgesetz sind nicht gerechnet; die Eingaben `rechtsfolgenNachgesehen`, `teilbedingt` und `unter21` führen zu `offen`.
* **§ 15** (verspätete oder mangelhafte Befolgung eines Befehls): nicht modelliert; `ungehorsamFestgestellt` muss das Nichtbefolgen selbst enthalten.
* **§ 38 Abs 1 bis 5** (Einsatz): nicht modelliert; die Funktionen gelten außerhalb der Qualifikationen.
* **§§ 10, 11** (Herbeiführung der Dienstuntauglichkeit, Dienstentziehung durch Täuschung): gleiche Struktur wie § 8 und § 9; eigene Eingaben.
* **§ 2 Z 2 und § 38** (Einsatz nach § 2 Abs 1 lit a WG, Qualifikationen): die Eigenschaft „im Einsatz“ ist Eingabe, die Qualifikation des § 38 nicht.
* **§ 3** (Befolgung strafgesetzwidriger Befehle, Absehen von der Verfolgung): nicht gerechnet, die Zurechnung nach § 3 Abs 1 ist keine Straflosigkeit.
* **§ 13, 15, 16, 18 bis 37** (Fahrlässigkeit, Verabredung, Meuterei, Körperverletzung von Vorgesetzten, Wachen, Geheimnis, Diebstahl,
  Fürsorgepflichten, Eingaben): nicht modelliert. Die Strafdrohungen stehen im Gesetz; keine ist in diesem Modul gerechnet.
* **Art. 12, Art. 24 und § 39** (Übergangs- und Inkrafttretensbestimmungen): siehe Geltungsbeginn.
* **§ 5** (Weisungen und Erziehungsmaßnahmen): nicht modelliert.
* **Fristen des § 9 Abs 2 und des § 7**: nicht gerechnet; Eingaben. Die Verschiebung an Samstag, Sonntag oder Feiertag (§ 903 ABGB, § 33 AVG) ist nicht geprüft.
* **COVID-19-Fristenregeln (22. 3. bis 30. 4. 2020)**: nicht geprüft; sie könnten nur die sechs Wochen des § 9 Abs 2 berühren, die Eingabe sind.

## Fassung und Rechnung

Monate in ganzen Zahlen. „Mehr als zwölf Monate“ ist `12 < monate`; eine bedingt nachgesehene Strafe von genau einem Jahr löst die
Wirkungen nicht aus, eine unbedingte schon (sechs Monate übersteigend). Angebrochene Monate und Stunden sind
aufzurunden: 24 Stunden und 30 Minuten sind als 25 einzugeben, zwölf Monate und eine Woche als 13. So bleiben die Schwellen genau.
-/

namespace AustrianLawLean.MilStG.Strafrahmen

open AustrianLawLean.Grundlagen

/-- Beginn der einheitlich modellierten Fassung: 1. Jänner 2008. Vorher `offen`, weil die Vorfassungen nicht gelesen sind. -/
def geltungsbeginn : Datum := ⟨2008, 1, 1⟩

/-- Art der Einberufung nach § 7 Abs 1 bis 3 (Z 2 ist aufgehoben). -/
inductive Einberufung where
  | grundwehr
  | milizuebung
  | einsatzPraesenz
  | ausserordentlicheUebung
  | aufschubPraesenz
  deriving DecidableEq, Repr

/-- Ergebnis eines Strafrahmens. Freiheitsstrafe in ganzen Monaten; die Geldstrafe ist nicht modelliert. -/
inductive Ergebnis where
  /-- Freiheitsstrafe bis zu so vielen Monaten. -/
  | bisZu (monate : Nat)
  /-- Freiheitsstrafe von `von` bis `bis` Monaten. -/
  | vonBis (von bis : Nat)
  /-- § 9 Abs 2: nicht wegen Desertion, sondern nach § 8 zu bestrafen (Tatbestand bleibt Desertion, RS0087207). -/
  | nachParagraph8
  /-- Der Paragraph erfasst die Tat nicht, weil eine Tatsache fehlt. Andere Paragraphen bleiben offen. -/
  | keinTatbestand
  /-- Offen: Tat vor dem Geltungsbeginn oder Täter unter 21. -/
  | offen
  deriving DecidableEq, Repr

/-- Höchstmaß der Freiheitsstrafe bei Nichtbefolgung einer Einberufung nach § 7 Abs 1 bis 3, in Monaten, ohne Datum.
    Abs 1: bis zu drei Monate für alle Einberufungen. Abs 2 (Grundwehrdienst, länger als 30 Tage): bis zu einem Jahr.
    Abs 3 (andere Einberufungen, länger als acht Tage): bis zu einem Jahr. Eigene Tatbestände (RS0087163), nicht Qualifikation.
    `tage`: Tage der Nichtbefolgung; `dauer`: Dauer der Einberufung in Tagen. Die Nichtbefolgung kann nicht länger dauern als die
    Einberufung (RS0087167): Die Schwelle gilt nur, wenn beide Zahlen über ihr liegen. RS0087167 spricht von Truppenübungen (Abs 2); die Übertragung auf Abs 3 ist eine Analogie. -/
def einberufungHoechstMonate (art : Einberufung) (tage dauer : Nat) : Nat :=
  if art = .grundwehr then (if 30 < tage ∧ 30 < dauer then 12 else 3)
  else (if 8 < tage ∧ 8 < dauer then 12 else 3)

/-- § 7 Abs 1 bis 3 mit Tag der Tat; `offen` vor dem Geltungsbeginn und bei Tätern unter 21. `wirksam`: die Einberufung ist wirksam
    geworden (mit Zustellung des Einberufungsbefehls, RS0049628; andere Wege des Wehrgesetzes sind nicht gelesen); `vorsaetzlich`: die Nichtbefolgung geschieht vorsätzlich, bedingter Vorsatz genügt (RS0087170). Fehlt eines, erfasst § 7
    die Tat nicht.

@key 10005361/p7/abs1
@key 10005361/p7/abs2
@key 10005361/p7/abs3 -/
def einberufungRahmen (tat : Datum) (art : Einberufung) (tage dauer : Nat) (wirksam vorsaetzlich unter21 : Bool) : Ergebnis :=
  if Datum.lt tat geltungsbeginn then .offen
  else if !wirksam || !vorsaetzlich then .keinTatbestand
  else if unter21 then .offen
  else .bisZu (einberufungHoechstMonate art tage dauer)

/-- § 8 unerlaubte Abwesenheit. `verlassen`: der Soldat hat die Truppe oder den Aufenthaltsort verlassen oder ist ferngeblieben
    (Tatsache); `vorsaetzlich`: das geschieht vorsätzlich; `unter21`: Täter unter 21 (dann `offen`). `stunden`: Dauer der Entziehung vom Dienst in Stunden, angebrochene aufgerundet (Lesart: ein Tag hat 24 Stunden).
    Länger als 24 Stunden: bis zu sechs Monate; länger als acht Tage (192 Stunden): bis zu einem Jahr.

@key 10005361/p8/t1 -/
def abwesenheitRahmen (tat : Datum) (verlassen vorsaetzlich unter21 : Bool) (stunden : Nat) : Ergebnis :=
  if Datum.lt tat geltungsbeginn then .offen
  else if !verlassen || !vorsaetzlich || decide (stunden ≤ 24) then .keinTatbestand
  else if unter21 then .offen
  else if 24 * 8 < stunden then .bisZu 12
  else .bisZu 6

/-- § 9 Abs 1 und 2 (Desertion). `zuEntziehenSucht`: der Soldat sucht sich dem Dienst im Bundesheer für immer oder im Einsatz zu entziehen
    (Absicht, Tatsache); `aufWeiseDesParagraph8`: er tut das auf die in § 8 angeführte Weise, verlässt also die Truppe oder den Aufenthaltsort
    oder bleibt fern. `ohneEinsatzBezug`: ohne Beziehung auf einen Einsatz nach § 2 Abs 1 lit a WG. Die Eingaben des Abs 2 müssen alle zutreffen: `erstmals` (das erste Mal desertiert), `ohneEinsatzBezug`,
    `gestelltInSechsWochen` (aus freien Stücken binnen sechs Wochen gestellt; die Frist ist nicht gerechnet), `bereit` (bereit, die Dienstpflicht zu erfüllen).
    Sonst sechs Monate bis zu fünf Jahre. Die Dauer der restlichen Dienstzeit ist nicht Eingabe (RS0087180).

@key 10005361/p9/abs1
@key 10005361/p9/abs2 -/
def desertionRahmen (tat : Datum) (zuEntziehenSucht aufWeiseDesParagraph8 erstmals ohneEinsatzBezug gestelltInSechsWochen bereit unter21 : Bool) :
    Ergebnis :=
  if Datum.lt tat geltungsbeginn then .offen
  else if !zuEntziehenSucht || !aufWeiseDesParagraph8 then .keinTatbestand
  else if unter21 then .offen
  else if erstmals && ohneEinsatzBezug && gestelltInSechsWochen && bereit then .nachParagraph8
  else .vonBis 6 60

/-- Tatsachen einer Verurteilung, die § 6 Abs 1 anspricht. `freiheitsstrafeMonate` in Monaten, angebrochene aufgerundet; `unbedingt`: nicht bedingt
    nachgesehen; `vorsaetzlich`: die Tat ist mit Vorsatz begangen; `autoritaetsmissbrauch`: Verurteilung auch oder ausschließlich
    wegen des Vergehens nach § 212 StGB. -/
structure Verurteilung where
  datum : Datum
  vorsaetzlich : Bool
  freiheitsstrafeMonate : Nat
  unbedingt : Bool
  autoritaetsmissbrauch : Bool
  /-- Ein Teil der Strafe ist bedingt nachgesehen, ein Teil nicht. -/
  teilbedingt : Bool
  /-- Das Gericht hat die Rechtsfolgen bedingt nachgesehen (§ 44 Abs 2 StGB). -/
  rechtsfolgenNachgesehen : Bool
  /-- Der Täter war bei der Tat unter 21 (Jugendgerichtsgesetz). -/
  unter21 : Bool
  deriving DecidableEq, Repr

/-- Löst die Verurteilung die Wirkungen des § 6 Abs 1 aus? (a) wegen vorsätzlicher Taten zu mehr als einjähriger Freiheitsstrafe
    (`12 < monate`, bedingt oder nicht); (b) wegen vorsätzlicher Taten zu einer nicht bedingt nachgesehenen, sechs Monate
    übersteigenden Freiheitsstrafe (`unbedingt` und `6 < monate`); (c) auch oder ausschließlich wegen § 212 StGB. -/
def wirkungsausloesend (v : Verurteilung) : Bool :=
  v.autoritaetsmissbrauch || (v.vorsaetzlich && (12 < v.freiheitsstrafeMonate || (v.unbedingt && 6 < v.freiheitsstrafeMonate)))

/-- Wirkungen kraft Gesetzes nach § 6 Abs 1 Z 1 bis 3 und Abs 2. -/
structure Wirkungen where
  entlassung : Grundlagen.Wertung.Wertung
  degradierung : Grundlagen.Wertung.Wertung
  befoerderungsunfaehig : Grundlagen.Wertung.Wertung
  deriving DecidableEq, Repr

/-- Die Wirkung im Einzelfall: `offen`, wo eine nicht gerechnete Regel sie aufheben (Nachsicht, Jugendrecht) oder auslösen kann
    (teilbedingte Strafe über sechs Monate). -/
def wirkungFuer (v : Verurteilung) : Grundlagen.Wertung.Wertung :=
  if wirkungsausloesend v then (if v.rechtsfolgenNachgesehen || v.unter21 then .offen else .ja)
  else if v.teilbedingt && v.vorsaetzlich && decide (6 < v.freiheitsstrafeMonate) then .offen
  else .nein

/-- § 6 Abs 1 Z 1 bis 3 und Abs 2 für eine Verurteilung. `bundesdienst`: Soldat in einem Dienstverhältnis zum Bund (Z 1);
    `charge`: Offizier, Unteroffizier oder Charge (Z 2). Die Beförderungsunfähigkeit (Z 3, Abs 2) gilt auch für Nichtsoldaten.
    Vor dem Geltungsbeginn der Verurteilung ist alles `offen`.

@key 10005361/p6/abs1
@key 10005361/p6/abs2 -/
def wirkungen (bundesdienst charge : Bool) (v : Verurteilung) : Wirkungen :=
  if Datum.lt v.datum geltungsbeginn then
    { entlassung := .offen, degradierung := .offen, befoerderungsunfaehig := .offen }
  else
    { entlassung := if bundesdienst then wirkungFuer v else .nein,
      degradierung := if charge then wirkungFuer v else .nein,
      befoerderungsunfaehig := wirkungFuer v }

/-- Tatsachen, die § 17 nennt (jeweils wahr oder nicht). -/
structure BefehlMangel where
  menschenwuerdeVerletzt : Bool
  unzustaendig : Bool
  durchAnderenBefehlUnwirksam : Bool
  ueberholtMitGefahr : Bool
  ohneDienstbezug : Bool
  ordnetStrafbareHandlungAn : Bool
  deriving DecidableEq, Repr

/-- Ein Grund des § 17 Z 1 bis 6 trifft zu. Dann bleibt die Handlung nach §§ 12 bis 16 straflos (der Befehl selbst ist nicht straflos).

@key 10005361/p17/t1
@key 10005361/p17/z1
@key 10005361/p17/z2
@key 10005361/p17/z3
@key 10005361/p17/z4
@key 10005361/p17/z5
@key 10005361/p17/z6 -/
def befehlStraflosFestgestellt (m : BefehlMangel) : Bool :=
  m.menschenwuerdeVerletzt || m.unzustaendig || m.durchAnderenBefehlUnwirksam || m.ueberholtMitGefahr
    || m.ohneDienstbezug || m.ordnetStrafbareHandlungAn

/-- §§ 12 und 14 (Ungehorsam, schwerer Ungehorsam). `ungehorsamFestgestellt`: der Soldat hat den Befehl nicht befolgt, nach § 12 Abs 1
    (Auflehnung oder Verharren trotz Abmahnung) oder Abs 2 (Gefahr), und zwar vorsätzlich; `gemeinschaftOderEinsatz`: in Gemeinschaft mit mehreren anderen
    Soldaten oder im Einsatz (§ 14). Bis zu zwei Jahre (§ 12), sechs Monate bis zu fünf Jahre (§ 14). Trifft ein Grund des § 17 zu,
    erfasst der Paragraph die Tat nicht.

@key 10005361/p12/abs1
@key 10005361/p12/abs2
@key 10005361/p14/t1 -/
def ungehorsamRahmen (tat : Datum) (ungehorsamFestgestellt gemeinschaftOderEinsatz unter21 : Bool) (m : BefehlMangel) :
    Ergebnis :=
  if Datum.lt tat geltungsbeginn then .offen
  else if !ungehorsamFestgestellt || befehlStraflosFestgestellt m then .keinTatbestand
  else if unter21 then .offen
  else if gemeinschaftOderEinsatz then .vonBis 6 60
  else .bisZu 24

/-! ## Sätze und Beispiele -/

/-- Ein Grundwehrdienst mit mehr als 30 Tagen Nichtbefolgung führt zu bis zu einem Jahr. -/
theorem einberufung_grundwehr_mehr_als_dreissig (tage dauer : Nat) (h : 30 < tage) (hd : 30 < dauer) :
    einberufungHoechstMonate .grundwehr tage dauer = 12 := by
  simp [einberufungHoechstMonate, h, hd]

/-- Andere Einberufungen bis acht Tage: nur das Grundmaß von drei Monaten (Abs 1). -/
theorem einberufung_ausser_grundwehr_bis_acht (art : Einberufung) (h : art ≠ .grundwehr) (tage dauer : Nat) (ht : tage ≤ 8) :
    einberufungHoechstMonate art tage dauer = 3 := by
  simp [einberufungHoechstMonate, h, Nat.not_lt.mpr ht]

/-- Beispiel: 30 Tage Grundwehr sind noch drei Monate, 31 Tage sind ein Jahr; acht Tage Miliz sind drei Monate, neun Tage zwölf. -/
example : einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 30 180 true true false = .bisZu 3 := by decide
example : einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 31 180 true true false = .bisZu 12 := by decide
example : einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 31 30 true true false = .bisZu 3 := by decide
example : einberufungRahmen ⟨2026, 3, 1⟩ .milizuebung 8 30 true true false = .bisZu 3 := by decide
example : einberufungRahmen ⟨2026, 3, 1⟩ .milizuebung 9 30 true true false = .bisZu 12 := by decide
example : einberufungRahmen ⟨2026, 3, 1⟩ .milizuebung 9 30 false true false = .keinTatbestand := by decide
example : einberufungRahmen ⟨2026, 3, 1⟩ .grundwehr 31 180 true true true = .offen := by decide
example : einberufungRahmen ⟨2007, 12, 31⟩ .grundwehr 31 180 true true false = .offen := by decide

/-- Eine Abwesenheit bis 24 Stunden erfüllt § 8 nicht (für jede Dauer bis dahin, bei Tat nach dem Geltungsbeginn). -/
theorem abwesenheit_bis_24 (tat : Datum) (hT : Datum.lt tat geltungsbeginn = false) (j : Bool) (s : Nat) (hs : s ≤ 24) :
    abwesenheitRahmen tat true true j s = .keinTatbestand := by
  simp [abwesenheitRahmen, hT, hs]

example : abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 24 = .keinTatbestand := by decide
example : abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 25 = .bisZu 6 := by decide
example : abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 192 = .bisZu 6 := by decide
example : abwesenheitRahmen ⟨2026, 3, 1⟩ true true false 193 = .bisZu 12 := by decide
example : abwesenheitRahmen ⟨2026, 3, 1⟩ false true false 500 = .keinTatbestand := by decide
example : abwesenheitRahmen ⟨2026, 3, 1⟩ true false false 500 = .keinTatbestand := by decide
example : abwesenheitRahmen ⟨2026, 3, 1⟩ true true true 500 = .offen := by decide

/-- Ohne die Absicht, sich dem Dienst für immer oder im Einsatz nach § 2 Abs 1 lit a oder b WG zu entziehen, erfüllt § 9 die Tat nicht. -/
theorem desertion_ohne_absicht (tat : Datum) (hT : Datum.lt tat geltungsbeginn = false) (w e o g b j : Bool) :
    desertionRahmen tat false w e o g b j = .keinTatbestand := by
  simp [desertionRahmen, hT]

/-- Trifft jede Eingabe des Abs 2 zu, gilt § 8 (RS0087207); sonst sechs Monate bis zu fünf Jahre. -/
example : desertionRahmen ⟨2026, 3, 1⟩ true true true true true true false = .nachParagraph8 := by decide
example : desertionRahmen ⟨2026, 3, 1⟩ true true true true true false false = .vonBis 6 60 := by decide
example : desertionRahmen ⟨2026, 3, 1⟩ true true false true true true false = .vonBis 6 60 := by decide
example : desertionRahmen ⟨2026, 3, 1⟩ true false true true true true false = .keinTatbestand := by decide
example : desertionRahmen ⟨2026, 3, 1⟩ true true true true true true true = .offen := by decide
example : desertionRahmen ⟨2007, 3, 1⟩ true true true true true true false = .offen := by decide

/-- Beispiel: § 6 Abs 1 mit zwölf Monaten bedingt (Vorsatz) löst keine Entlassung aus; mit dreizehn Monaten bedingt schon. -/
def beispielZwoelfBedingt : Verurteilung := ⟨⟨2026, 3, 1⟩, true, 12, false, false, false, false, false⟩
def beispielDreizehnBedingt : Verurteilung := ⟨⟨2026, 3, 1⟩, true, 13, false, false, false, false, false⟩
def beispielSiebenUnbedingt : Verurteilung := ⟨⟨2026, 3, 1⟩, true, 7, true, false, false, false, false⟩
def beispielSiebenBedingt : Verurteilung := ⟨⟨2026, 3, 1⟩, true, 7, false, false, false, false, false⟩
def beispielMissbrauch : Verurteilung := ⟨⟨2026, 3, 1⟩, false, 1, false, true, false, false, false⟩

example : wirkungen true true beispielZwoelfBedingt =
    { entlassung := .nein, degradierung := .nein, befoerderungsunfaehig := .nein } := by decide
example : wirkungen true true beispielDreizehnBedingt =
    { entlassung := .ja, degradierung := .ja, befoerderungsunfaehig := .ja } := by decide
example : wirkungen true true beispielSiebenUnbedingt =
    { entlassung := .ja, degradierung := .ja, befoerderungsunfaehig := .ja } := by decide
example : wirkungen true true beispielSiebenBedingt =
    { entlassung := .nein, degradierung := .nein, befoerderungsunfaehig := .nein } := by decide
example : wirkungen true true beispielMissbrauch =
    { entlassung := .ja, degradierung := .ja, befoerderungsunfaehig := .ja } := by decide
/-- Nichtsoldat: die Beförderungsunfähigkeit gilt trotzdem (Abs 2), Entlassung und Degradierung nicht. -/
example : wirkungen false false beispielDreizehnBedingt =
    { entlassung := .nein, degradierung := .nein, befoerderungsunfaehig := .ja } := by decide

/-- Teilbedingte Strafe, bedingt nachgesehene Rechtsfolgen und Täter unter 21 bleiben offen. -/
example : (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 12, false, false, true, false, false⟩).entlassung = .offen ∧
    (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 13, false, false, false, true, false⟩).entlassung = .offen ∧
    (wirkungen true true ⟨⟨2026, 3, 1⟩, true, 13, false, false, false, false, true⟩).entlassung = .offen := by decide

/-- Eine Verurteilung wegen vorsätzlicher Tat mit mehr als zwölf Monaten löst die Wirkungen aus, bedingt oder nicht. -/
theorem wirkung_ueber_zwoelf (v : Verurteilung) (hv : v.vorsaetzlich = true) (hm : 12 < v.freiheitsstrafeMonate) :
    wirkungsausloesend v = true := by
  simp [wirkungsausloesend, hv, hm]

/-- Wer einen Befehl nicht befolgt, der die Menschenwürde verletzt, bleibt straflos (§ 17 Z 1). -/
theorem ungehorsam_befehl_menschenwuerde (tat : Datum) (hT : Datum.lt tat geltungsbeginn = false) (u g j : Bool) (m : BefehlMangel)
    (h : m.menschenwuerdeVerletzt = true) :
    ungehorsamRahmen tat u g j m = .keinTatbestand := by
  simp [ungehorsamRahmen, befehlStraflosFestgestellt, hT, h]

example : ungehorsamRahmen ⟨2026, 3, 1⟩ true false false
    { menschenwuerdeVerletzt := false, unzustaendig := false, durchAnderenBefehlUnwirksam := false,
      ueberholtMitGefahr := false, ohneDienstbezug := false, ordnetStrafbareHandlungAn := false } = .bisZu 24 := by decide
example : ungehorsamRahmen ⟨2026, 3, 1⟩ true true false
    { menschenwuerdeVerletzt := false, unzustaendig := false, durchAnderenBefehlUnwirksam := false,
      ueberholtMitGefahr := false, ohneDienstbezug := false, ordnetStrafbareHandlungAn := false } = .vonBis 6 60 := by decide
example : ungehorsamRahmen ⟨2026, 3, 1⟩ true false false
    { menschenwuerdeVerletzt := false, unzustaendig := false, durchAnderenBefehlUnwirksam := false,
      ueberholtMitGefahr := false, ohneDienstbezug := true, ordnetStrafbareHandlungAn := false } = .keinTatbestand := by decide

end AustrianLawLean.MilStG.Strafrahmen

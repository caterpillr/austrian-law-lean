import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Oö. Jagdgesetz 2024: Jagdliche Legitimationen (§§ 30 bis 33, 35)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). Oö. Jagdgesetz 2024 (Kurztitel; das RIS-Feld `Abkuerzung`
ist leer), Gesetzesnummer 20001285: § 30 (`LOO40024754`), § 31 (`LOO40024755`), § 32 (`LOO40024756`), § 33
(`LOO40024757`), § 35 (`LOO40024759`), § 83 (`LOO40024807`).

Zitate:
* **§ 30 Abs 1 Satz 1:** „Niemand darf, ohne im Besitz einer gültigen Jagdkarte bzw. Jagdgastkarte zu sein, die Jagd
  ausüben.“
* **§ 30 Abs 3 Satz 1 und 2:** „Die Jagdkarte bzw. Jagdgastkarte gibt keine Berechtigung ohne Zustimmung der oder des
  Jagdausübungsberechtigten zu jagen. Wer nicht in Begleitung der oder des Jagdausübungsberechtigten bzw. deren oder
  dessen Jagdschutzorgans die Jagd ausübt, muss sich neben der Jagdkarte bzw. Jagdgastkarte noch mit einer auf ihren oder
  seinen Namen lautenden, von der oder dem Jagdausübungsberechtigten erteilten schriftlichen Bewilligung
  (Jagderlaubnisschein) ausweisen können.“
* **§ 30 Abs 4:** „Abweichend von Abs. 3 ist für die berechtigte Teilnahme an Bewegungsjagden kein Jagderlaubnisschein
  erforderlich.“
* **§ 30 Abs 5 Satz 1:** „Vor Vollendung des 18. Lebensjahres dürfen Besitzerinnen und Besitzer von jagdlichen
  Legitimationen die Jagd nur in Begleitung einer voll geschäftsfähigen Person, die im Besitz einer gültigen Jagdkarte und
  einer Berechtigung zur Jagdausübung im betreffenden Jagdgebiet (Abs. 3) ist, ausüben.“
* **§ 31 Abs 1:** „Die Jagdausübungsberechtigten können Jagdgastkarten ausstellen 1. an Personen, die bereits in einem
  anderen Bundesland eine nach den dort geltenden Bestimmungen gültige Jagdkarte besitzen, 2. an Personen, die im Besitz
  einer gültigen jagdlichen Legitimation eines EU- oder EWR-Mitgliedstaates oder der Schweizerischen Eidgenossenschaft
  sind sowie 3. an Personen, die im Besitz einer - erforderlichenfalls in beglaubigter Form übersetzten - gültigen
  jagdlichen Legitimation eines anderen als in Z 2 angeführten Staates sind.“
* **§ 31 Abs 2 Satz 1:** „Personen, die über keine jagdliche Legitimation verfügen, weil in ihrem Wohnsitzstaat für die
  Jagdausübung keine jagdliche Legitimation erforderlich ist und Personen gemäß Abs. 1 Z 3 dürfen die Jagd nur in
  Begleitung der oder des Jagdausübungsberechtigten bzw. deren oder dessen Jagdschutzorgans ausüben.“
* **§ 31 Abs 3:** „Die gemäß Abs. 1 an die Jagdgäste ausgestellten Jagdgastkarten gelten für das ganze Land für die Dauer
  von vier Wochen.“
* **§ 32 Abs 3:** „Die Landesjägermeisterin bzw. der Landesjägermeister darf die Jagdkarte einer Bewerberin oder einem
  Bewerber nur ausstellen, wenn das Strafregister keine Verurteilungen aufweist, sie oder er schriftlich erklärt, dass
  keine Verweigerungsgründe im Sinn des § 33 Abs. 3 vorliegen und der Erlag des Mitgliedsbeitrags an den Oö.
  Landesjagdverband (§ 79 Abs. 1) und der Prämie für die Jagdhaftpflichtversicherung (§ 33 Abs. 2) nachgewiesen wird. Fehlt
  eine der genannten Voraussetzungen, hat die Ausstellung zu unterbleiben.“
* **§ 33 Abs 1:** „Voraussetzung für die Erlangung einer Jagdkarte ist der Nachweis 1. der im Zusammenhang mit der
  Jagdausübung erforderlichen Verlässlichkeit, 2. einer ausreichenden Jagdhaftpflichtversicherung (Abs. 2), 3. der
  jagdlichen Eignung (§ 34) und 4. dass kein Verweigerungsgrund im Sinn des Abs. 3 vorliegt.“
* **§ 33 Abs 3 (Auszug):** „Die Ausstellung der Jagdkarte ist zu verweigern: 1. Personen, die auf Grund einer geistigen
  und/oder körperlichen Beeinträchtigung unfähig sind, Jagdwaffen sicher zu führen oder deren bisheriges Verhalten
  Bedenken aufkommen lässt, dass die öffentliche Sicherheit gefährdet werden könnte; 2. Personen vor Vollendung des 16.
  Lebensjahres; 3. Personen, die wegen einer oder mehrerer mit Vorsatz begangener gerichtlich strafbarer Handlungen gegen die
  Sicherheit der Person oder des Eigentums zu einer mehr als einjährigen Freiheitsstrafe oder wegen vorsätzlicher
  Schädigung des Tierbestands gemäß § 181f StGB verurteilt wurden; 4. Personen, die wegen einer sonstigen gerichtlich
  strafbaren Handlung verurteilt wurden; 5. Personen, die wegen einer tierschutzrechtlichen Verwaltungsübertretung oder auf
  Grund des § 89 bestraft wurden, im Fall des § 89 Abs. 6 für die Dauer, für die auf Verlust der Fähigkeit, eine Jagdkarte
  zu erlangen, erkannt wurde; […] 8. Personen, bezüglich derer ein Waffenverbot nach den waffenrechtlichen Bestimmungen
  besteht, für die Dauer des Waffenverbots; 9. Personen, denen in einem anderen Bundesland die Jagdkarte rechtskräftig
  entzogen oder deren Ausstellung rechtskräftig verweigert wurde, wenn der Grund für die Entziehung oder Verweigerung auch
  nach diesem Landesgesetz maßgeblich ist.“
* **§ 33 Abs 4:** „Der Verweigerungsgrund gemäß Abs. 3 Z 2 gilt nicht, wenn für Schülerinnen und Schüler einer HBLA für
  Forstwirtschaft die Schulleitung bzw. für Berufsjägerlehrlinge die Leitung des Ausbildungsbetriebs um die Ausstellung der
  Jagdkarte ansucht.“
* **§ 33 Abs 5:** „Die Ausstellung der Jagdkarte ist aus den Gründen des Abs. 3 Z 4 oder 5 nur dann zu verweigern, wenn nach
  der Art der strafbaren Handlung die Verlässlichkeit der Bewerberin oder des Bewerbers (Abs. 1 Z 1) nicht zweifelsfrei
  erwiesen ist. Dies gilt jedoch nicht, wenn in einem Straferkenntnis gemäß § 89 Abs. 6 zugleich die Jagdkarte entzogen
  wird.“
* **§ 35 Abs 1 Satz 1:** „Die Jagdkarte ist durch die Bezirksverwaltungsbehörde, in deren örtlichen Zuständigkeitsbereich die
  Inhaberin oder der Inhaber ihren oder seinen Hauptwohnsitz hat, mit Bescheid zu entziehen, wenn sich nach Ausstellung der
  Jagdkarte herausstellt, dass die Inhaberin oder der Inhaber die Voraussetzungen für die Ausstellung der Jagdkarte (§ 33)
  ursprünglich nicht erfüllt hat bzw. nicht mehr erfüllt.“
* **§ 35 Abs 5 Satz 1:** „Während der Dauer des Jagdkartenentzugs darf an die betroffene Person keine Jagdgastkarte
  ausgestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu „JagdG OÖ 2024 §33“, „JagdG OÖ 2024 §32“, „Oö. JagdG 2024 §33“ und „Oö. Jagdgesetz §33“
beim VwGH, zu „JagdG OÖ 2024 §33“ beim Landesverwaltungsgericht: jeweils 0 Treffer (das Gesetz gilt erst seit 1. April
2024). Keine Rechtsprechung zitiert. Die Auslegung der verwandten Bestimmung des NÖ Jagdgesetzes 1974 ist **keine**
Rechtsprechung zum Oö. Jagdgesetz 2024 und wird hier nicht übertragen.

## Befunde

* **Unter 16 nie (`unter_sechzehn_nie`):** Wer das 16. Lebensjahr nicht vollendet hat, bekommt nie eine Jagdkarte, außer für
  Schüler einer HBLA für Forstwirtschaft und Berufsjägerlehrlinge, für die die Schulleitung bzw. der Ausbildungsbetrieb ansucht
  (Abs 4; `forstschueler_unter_sechzehn`).
* **Waffenverbot verweigert (`waffenverbot_verweigert_immer`):** Besteht ein Waffenverbot, ist die Ausstellung zu verweigern
  (Abs 3 Z 8), gleich wie die übrigen Angaben lauten.
* **Sonstige Verurteilung nur bei Zweifel an der Verlässlichkeit (`sonstige_verurteilung_nur_bei_zweifel`):** Eine Verurteilung nach
  Z 4 verweigert die Jagdkarte nur, wenn die Verlässlichkeit nach der Art der Tat nicht zweifelsfrei erwiesen ist (Abs 5).
* **Spannung im Wortlaut (`strafregister_sperrt_trotz_abs5`), Lesart ohne Rechtsprechung:** § 32 Abs 3 Satz 1 erlaubt die Ausstellung
  nur, wenn das Strafregister keine Verurteilungen aufweist. Danach scheitert auch eine zweifelsfrei unbedenkliche sonstige
  Verurteilung, die nach § 33 Abs 5 keinen Verweigerungsgrund bildet. Das Modell setzt beide Bestimmungen nebeneinander um; wie sie
  sich zueinander verhalten (etwa durch Beschränkung der Auskunft aus dem Strafregister), sagt der Wortlaut nicht. Zu bedenken ist das Tilgungsgesetz (`TilgG.Auskunft`): Getilgte Verurteilungen
  erscheinen nie, und über beschränkt auskunftspflichtige Verurteilungen (§ 6 Abs 2 und 3 TilgG) darf nur den in § 6 Abs 1 TilgG
  genannten Stellen Auskunft erteilt werden; die Landesjägermeisterin bzw. der Landesjägermeister gehört dort nicht zu den
  genannten Stellen (im Modell `Empfaenger.sonstige`, `beschraenktErlaubt = false`). Ob und wie der Strafregisterauszug im Verfahren
  nach § 32 Abs 3 zustande kommt, ist nicht geprüft; das Modell kennt dazu nur den Parameter `strafregisterLeer`.
  Was das Strafregister im Sinn dieses Gesetzes zeigt, bestimmt § 83 Abs 1 Z 6: „Strafregister: Daten über nicht
  getilgte strafgerichtliche Verurteilungen, die keiner Auskunftsbeschränkung unterliegen, nach § 9 Abs. 1
  Strafregistergesetz 1968“. Die Materialien klären das Verhältnis nicht: Zu § 32 heißt es „Abs. 3 bleibt inhaltlich
  weitgehend unverändert“ (der Vorgänger § 37 Abs 3 Oö. Jagdgesetz 1964 hatte dieselbe Strafregisterregel, damals mit
  vorgelegter Bescheinigung), und zu § 33 Abs 5 verlangen sie „eine Einzelfallprüfung dahingehend […], ob die betreffende
  Person trotz der rechtskräftigen Bestrafung als verlässlich im Zusammenhang mit der Jagdausübung anzusehen ist“
  (Oö. Landtag, Beilage 732/2024, Bericht des Ausschusses für Standortentwicklung, Seite 45 und 47; gleichlautend
  Beilage 674/2023, Vorlage der Landesregierung, Seite 39 und 41, dort mit anderer Paragraphenzählung). Eine
  Rechtsprechung zum Zusammenspiel gibt es nicht (zum Vorgänger: nur Ro 2016/03/0003 zu § 39 Abs 3 Oö. Jagdgesetz 1964, ohne
  Aussage zum Strafregister). Offen bleibt, ob die Landesjägermeisterin bzw. der Landesjägermeister bei nicht leerem
  Strafregister nur nicht ausstellen darf und die Bezirksverwaltungsbehörde dann nach § 32 Abs 4 (keine Ausstellung binnen vier
  Wochen) über die Verlässlichkeit nach § 33 Abs 5 entscheidet. Das ist eine **Lesart**, die das Modell nicht abbildet:
  `ausstellbar` meint die Ausstellung durch die Landesjägermeisterin bzw. den Landesjägermeister.
* **Abgefragt (Issue #72, Stand 9. 12. 2026), ohne Treffer:** RIS Judikatur Landesverwaltungsgerichte (Volltext „Jagdgesetz Jagdkarte“,
  „Oö. Jagdgesetz §33“, Norm „JagdG OÖ 2024“; einziger oberösterreichischer Treffer LVwG-552823/3/KLe/HK vom 22. 2. 2024 betrifft
  § 48 Abs 3 Oö. Jagdgesetz und nicht die Jagdkarte), VwGH (Volltext „Jagdkarte Verlässlichkeit Oö. Jagdgesetz“, „Jagdkarte
  Strafregisterbescheinigung“, Norm „JagdG OÖ 1964 §37 Abs 3“: 0 Treffer; zu § 37 Abs 1 lit a nur der Rechtssatz 97/03/0341 vom
  20. 5. 1998 ohne Aussage zum Strafregister). Die Beilagen des Oö. Landtags liegen auf einem hier nicht erreichbaren Host.
  Beispiel im Modell: `getilgte_verurteilung_beispiel` (getilgt: Strafregister leer, ausstellbar) und
  `nicht_getilgte_verurteilung_beispiel` (nicht getilgt, nach § 33 Abs 5 verlässlich, nicht ausstellbar durch die Landesjägermeisterin
  bzw. den Landesjägermeister, aber ohne Verweigerungsgrund nach § 33 Abs 3).
* **Jagdgastkarte vier Wochen (`gastkarte_28_tage`):** Die Gastkarte gilt vier Wochen, also 28 Tage (§ 31 Abs 3). Das ist mehr als die
  längste niederösterreichische Karte (14 Tage; siehe `Jagd.laengsteGastkarteTage`) und länger als die Gastfischerkarte desselben
  Landes (drei Wochen).
* **Minderjährige nur in Begleitung (`minderjaehrig_nur_begleitet`):** Vor Vollendung des 18. Lebensjahres darf man nur in Begleitung
  einer voll geschäftsfähigen Person jagen, die selbst Jagdkarte und Jagdberechtigung im Gebiet hat (§ 30 Abs 5).

**Annahmen:** Die Tatsachen der Verweigerungsgründe sind Parameter des Sachverhalts. Die Lebensjahre folgen § 903 ABGB (`Lebensalter`,
Analogie). „Vier Wochen“ sind 28 Tage mit Ausstellungstag als Tag 0 (Lesart).

## Nicht modelliert

* Zuständigkeiten (Landesjägermeister, Bezirksverwaltungsbehörde, § 32 Abs 2 und 4), Beiträge und Fälligkeit (§ 32 Abs 5 und 6), Ungültigkeit
  der Karte (§ 32 Abs 7), Jagdliche Eignung und Prüfung im Einzelnen (§ 34), Sachkundenachweis für die Beizjagd (§ 30 Abs 2), Wirkung
  fremder Jagdkarten (§ 30 Abs 1 Satz 2), Jagdgastkarten-Ausgabe im Einzelnen (§ 31 Abs 4 und 5), Entziehung im Einzelnen und
  Untersagung (§ 35 Abs 2 bis 6), Verweigerungsgründe Z 6 und 7 des Abs 3.
* Was „Verlässlichkeit“ ist (kein Gesetzestext, Parameter); Straftaten, die eine Verweigerung nach Z 3 und Z 4 tragen (Sachverhalt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeJagdG.Jagdkarte

open Grundlagen

/-- § 33 Abs 3 Z 2: Mindestalter für die Jagdkarte (vollendetes 16. Lebensjahr). -/
def mindestalter : Nat := 16

/-- § 30 Abs 5: Bis zur Vollendung des 18. Lebensjahres darf man nur in Begleitung jagen. -/
def begleitungBis : Nat := 18

/-- Angaben zur Bewerberin oder zum Bewerber. Voreinstellung: unauffällig, mit allen Nachweisen. -/
structure Bewerber where
  /-- Geburtsdatum. -/
  geb : Datum
  /-- § 33 Abs 1 Z 1: Verlässlichkeit nachgewiesen (und nach Art der Taten zweifelsfrei erwiesen, Abs 5). -/
  verlaesslich : Bool := true
  /-- § 33 Abs 1 Z 2: ausreichende Jagdhaftpflichtversicherung. -/
  haftpflicht : Bool := true
  /-- § 33 Abs 1 Z 3: jagdliche Eignung (§ 34). -/
  eignung : Bool := true
  /-- § 32 Abs 3: Das Strafregister weist keine Verurteilungen auf. -/
  strafregisterLeer : Bool := true
  /-- § 32 Abs 3: Erlag des Mitgliedsbeitrags und der Versicherungsprämie nachgewiesen. -/
  beitraegeNachgewiesen : Bool := true
  /-- Abs 3 Z 1: Unfähigkeit, Jagdwaffen sicher zu führen, oder Bedenken gegen die öffentliche Sicherheit. -/
  unfaehigOderBedenken : Bool := false
  /-- Abs 3 Z 3: Verurteilung zu mehr als einem Jahr Freiheitsstrafe wegen vorsätzlicher Taten gegen Person oder Eigentum,
      oder nach § 181f StGB. -/
  schwereVerurteilung : Bool := false
  /-- Abs 3 Z 4: Verurteilung wegen einer sonstigen gerichtlich strafbaren Handlung. -/
  sonstigeVerurteilung : Bool := false
  /-- Abs 3 Z 5: Bestrafung wegen tierschutzrechtlicher Verwaltungsübertretung oder nach § 89. -/
  tierschutzBestrafung : Bool := false
  /-- Abs 5 Satz 2: Im Straferkenntnis nach § 89 Abs 6 wird die Jagdkarte zugleich entzogen. -/
  entzugImStraferkenntnis : Bool := false
  /-- Abs 3 Z 8: Waffenverbot besteht. -/
  waffenverbot : Bool := false
  /-- Abs 3 Z 9: In einem anderen Bundesland entzogen oder verweigert, und der Grund gilt auch hier. -/
  anderesBundesland : Bool := false
  /-- Abs 4: Die Schulleitung (HBLA für Forstwirtschaft) bzw. der Ausbildungsbetrieb (Berufsjägerlehrling) sucht an. -/
  ausbildungsansuchen : Bool := false
  deriving DecidableEq, Repr

/-- Die Verweigerungsgründe des § 33 Abs 3 (ohne Z 6 und 7). -/
inductive Grund where
  | z1 | z2 | z3 | z4 | z5 | z8 | z9
  deriving DecidableEq, Repr

/-- § 33 Abs 3 mit Abs 4 und 5: Die Verweigerungsgründe, die bei `b` am `stichtag` vorliegen. Z 2: das 16. Lebensjahr ist nicht vollendet,
    es sei denn, das Ansuchen nach Abs 4 liegt vor. Z 4 und Z 5 nur, wenn die Verlässlichkeit nicht zweifelsfrei erwiesen ist, oder
    wenn das Straferkenntnis nach § 89 Abs 6 die Jagdkarte zugleich entzieht (Abs 5). -/
def gruende (b : Bewerber) (stichtag : Datum) : List Grund :=
  (if b.unfaehigOderBedenken then [Grund.z1] else []) ++
  (if !Datum.vollendetAmAnfang b.geb stichtag mindestalter && !b.ausbildungsansuchen then [Grund.z2] else []) ++
  (if b.schwereVerurteilung then [Grund.z3] else []) ++
  (if b.sonstigeVerurteilung && (!b.verlaesslich || b.entzugImStraferkenntnis) then [Grund.z4] else []) ++
  (if b.tierschutzBestrafung && (!b.verlaesslich || b.entzugImStraferkenntnis) then [Grund.z5] else []) ++
  (if b.waffenverbot then [Grund.z8] else []) ++
  (if b.anderesBundesland then [Grund.z9] else [])

/-- § 33 Abs 1: Voraussetzungen der Erlangung: Verlässlichkeit, Haftpflichtversicherung, Eignung und kein Verweigerungsgrund. -/
def voraussetzungen (b : Bewerber) (stichtag : Datum) : Bool :=
  b.verlaesslich && b.haftpflicht && b.eignung && (gruende b stichtag).isEmpty

/-- § 32 Abs 3: Die Jagdkarte darf nur ausgestellt werden, wenn das Strafregister keine Verurteilungen aufweist, die
    Erklärung (kein Verweigerungsgrund) abgegeben wird und die Beiträge nachgewiesen sind; sonst hat die Ausstellung zu
    unterbleiben. Die Erklärung gilt als abgegeben und richtig, wenn `gruende` leer ist. -/
def ausstellungZulaessig (b : Bewerber) (stichtag : Datum) : Bool :=
  b.strafregisterLeer && (gruende b stichtag).isEmpty && b.beitraegeNachgewiesen

/-- Die Jagdkarte wird (von der Landesjägermeisterin bzw. dem Landesjägermeister) ausgestellt, wenn § 32 Abs 3 und § 33 Abs 1
    erfüllt sind. Der Übergang der Zuständigkeit auf die Bezirksverwaltungsbehörde (§ 32 Abs 4) ist nicht modelliert. -/
def ausstellbar (b : Bewerber) (stichtag : Datum) : Bool :=
  ausstellungZulaessig b stichtag && voraussetzungen b stichtag

/-- § 35 Abs 1 Satz 1: Zu entziehen, wenn die Voraussetzungen des § 33 nicht (mehr) erfüllt sind. -/
def zuEntziehen (b : Bewerber) (stichtag : Datum) : Bool := !voraussetzungen b stichtag

/-- § 31 Abs 1: Herkunft der Legitimation des Jagdgastes. -/
inductive Gastart where
  /-- Z 1: gültige Jagdkarte eines anderen Bundeslandes. -/
  | anderesBundesland
  /-- Z 2: gültige jagdliche Legitimation eines EU- oder EWR-Mitgliedstaates oder der Schweiz. -/
  | euEwrCh
  /-- Z 3: gültige Legitimation eines anderen Staates. -/
  | andererStaat
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Satz 1: Muss der Gast in Begleitung der oder des Jagdausübungsberechtigten bzw. des Jagdschutzorgans jagen? Ja
    bei Gästen nach Abs 1 Z 3 und bei Personen, deren Wohnsitzstaat keine Legitimation verlangt (`ohneLegitimation`). -/
def begleitungErforderlich (g : Gastart) (ohneLegitimation : Bool) : Bool :=
  g == .andererStaat || ohneLegitimation

/-- § 31 Abs 3: Geltungsdauer der Jagdgastkarte in Tagen (vier Wochen). -/
def gastkarteTage : Nat := 28

/-- § 31 Abs 3: Ist die Gastkarte `tage` Tage nach der Ausstellung (Ausstellungstag = 0) noch gültig? (Lesart.) -/
def gastkarteGueltig (tage : Nat) : Bool := decide (tage < gastkarteTage)

/-- Wer jagt, und womit? Für die Prüfung der Rechte nach § 30 Abs 1, 3 bis 5. -/
structure Jagdausuebung where
  /-- Gültige Jagdkarte bzw. Jagdgastkarte (Abs 1). -/
  legitimation : Bool
  /-- In Begleitung der oder des Jagdausübungsberechtigten bzw. des Jagdschutzorgans (Abs 3 Satz 2). -/
  begleitetVonBerechtigtem : Bool := false
  /-- Jagderlaubnisschein auf den eigenen Namen (Abs 3). -/
  erlaubnisschein : Bool := false
  /-- Berechtigte Teilnahme an einer Bewegungsjagd (Abs 4). -/
  bewegungsjagd : Bool := false
  /-- Das 18. Lebensjahr ist vollendet. -/
  volljaehrig : Bool := true
  /-- Begleitung durch eine voll geschäftsfähige Person mit gültiger Jagdkarte und Berechtigung im Jagdgebiet (Abs 5). -/
  begleitpersonMitKarte : Bool := false
  deriving DecidableEq, Repr

/-- § 30 Abs 1, 3, 4 und 5: Darf die Person jagen? Sie braucht die Legitimation; ohne Begleitung des Berechtigten braucht sie den
    Jagderlaubnisschein, bei Bewegungsjagden nicht; Minderjährige brauchen zusätzlich die Begleitperson. -/
def darfJagen (j : Jagdausuebung) : Bool :=
  j.legitimation && (j.begleitetVonBerechtigtem || j.erlaubnisschein || j.bewegungsjagd) &&
  (j.volljaehrig || j.begleitpersonMitKarte)

/-- Ein unauffälliger Bewerber, geboren am 1. 1. 2000. -/
def beispiel : Bewerber := { geb := ⟨2000, 1, 1⟩ }

/-- Stichtag der Beispiele. -/
def stichtag : Datum := ⟨2026, 12, 5⟩

/-- Beispiele: Karte ja; Waffenverbot nein; Strafregister nein; 15 Jahre nein; 15 Jahre mit Ansuchen ja; Entziehung. -/
example :
    ausstellbar beispiel stichtag = true ∧
    ausstellbar { beispiel with waffenverbot := true } stichtag = false ∧
    ausstellbar { beispiel with strafregisterLeer := false } stichtag = false ∧
    ausstellbar { beispiel with geb := ⟨2011, 6, 1⟩ } stichtag = false ∧
    ausstellbar { beispiel with geb := ⟨2011, 6, 1⟩, ausbildungsansuchen := true } stichtag = true ∧
    zuEntziehen { beispiel with waffenverbot := true } stichtag = true ∧
    zuEntziehen beispiel stichtag = false := by
  decide

/-- Befund (§ 33 Abs 3 Z 2): Wer das 16. Lebensjahr nicht vollendet hat und für wen nicht nach Abs 4 angesucht wird, bekommt nie
    eine Jagdkarte. -/
theorem unter_sechzehn_nie (b : Bewerber) (st : Datum)
    (h : Datum.vollendetAmAnfang b.geb st 16 = false) (h2 : b.ausbildungsansuchen = false) :
    ausstellbar b st = false := by
  simp [ausstellbar, voraussetzungen, gruende, h, h2, mindestalter]

/-- Befund (§ 33 Abs 4): Mit dem Ansuchen der Schulleitung bzw. des Ausbildungsbetriebs kann auch ein 15-Jähriger, geboren am
    1. 6. 2011, bei sonst vollständigen Nachweisen die Jagdkarte bekommen. -/
theorem forstschueler_unter_sechzehn :
    ausstellbar { geb := ⟨2011, 6, 1⟩, ausbildungsansuchen := true } stichtag = true := by
  decide

/-- Befund (§ 33 Abs 3 Z 8): Besteht ein Waffenverbot, wird die Jagdkarte nie ausgestellt und ist zu entziehen. -/
theorem waffenverbot_verweigert_immer (b : Bewerber) (st : Datum) (h : b.waffenverbot = true) :
    ausstellbar b st = false ∧ zuEntziehen b st = true := by
  simp [ausstellbar, ausstellungZulaessig, zuEntziehen, voraussetzungen, gruende, h]

/-- Befund (§ 33 Abs 3 Z 4 und Abs 5): Eine sonstige Verurteilung ist nur dann ein Verweigerungsgrund, wenn die Verlässlichkeit
    nicht zweifelsfrei erwiesen ist oder im Straferkenntnis zugleich die Jagdkarte entzogen wird. -/
theorem sonstige_verurteilung_nur_bei_zweifel (b : Bewerber) (st : Datum) (h : b.sonstigeVerurteilung = true) :
    Grund.z4 ∈ gruende b st ↔ (b.verlaesslich = false ∨ b.entzugImStraferkenntnis = true) := by
  simp [gruende, h]

/-- Befund (Lesart, § 32 Abs 3 mit § 33 Abs 5): Eine zweifelsfrei unbedenkliche sonstige Verurteilung ist nach § 33 Abs 5 kein
    Verweigerungsgrund, aber weil das Strafregister dann eine Verurteilung aufweist, darf die Landesjägermeisterin bzw. der
    Landesjägermeister die Jagdkarte nach § 32 Abs 3 Satz 1 nicht ausstellen. -/
theorem strafregister_sperrt_trotz_abs5 :
    gruende { beispiel with sonstigeVerurteilung := true, strafregisterLeer := false } stichtag = [] ∧
    ausstellbar { beispiel with sonstigeVerurteilung := true, strafregisterLeer := false } stichtag = false := by
  decide

/-- Beispiel (Issue #72): Eine getilgte Verurteilung erscheint nicht im Strafregister im Sinn von § 83 Abs 1 Z 6 (`strafregisterLeer`);
    die Jagdkarte ist ausstellbar. Eine nicht getilgte, nach § 33 Abs 5 unbedenkliche sonstige Verurteilung ist kein Verweigerungsgrund
    (`gruende` leer, `voraussetzungen` erfüllt), sperrt aber die Ausstellung nach § 32 Abs 3; ist die Verlässlichkeit zweifelhaft,
    liegt zusätzlich Z 4 vor. -/
theorem getilgte_verurteilung_beispiel :
    ausstellbar { beispiel with sonstigeVerurteilung := true, strafregisterLeer := true, verlaesslich := true } stichtag = true := by
  decide

theorem nicht_getilgte_verurteilung_beispiel :
    voraussetzungen { beispiel with sonstigeVerurteilung := true, strafregisterLeer := false } stichtag = true ∧
    ausstellbar { beispiel with sonstigeVerurteilung := true, strafregisterLeer := false } stichtag = false ∧
    gruende { beispiel with sonstigeVerurteilung := true, strafregisterLeer := false, verlaesslich := false } stichtag
      = [Grund.z4] := by
  decide

/-- Beispiele für die Gastkarte: Dauer, Begleitung. -/
example :
    gastkarteGueltig 27 = true ∧ gastkarteGueltig 28 = false ∧
    begleitungErforderlich .andererStaat false = true ∧ begleitungErforderlich .euEwrCh false = false ∧
    begleitungErforderlich .euEwrCh true = true := by
  decide

/-- Befund (§ 31 Abs 3): Vier Wochen sind 28 Tage; nach 28 Tagen ist die Gastkarte nie mehr gültig. -/
theorem gastkarte_28_tage (tage : Nat) (h : 28 ≤ tage) : gastkarteGueltig tage = false := by
  exact decide_eq_false (by simp only [gastkarteTage]; omega)

/-- Beispiele für § 30: Alle Ausgänge von `darfJagen`. -/
example :
    darfJagen { legitimation := true, begleitetVonBerechtigtem := true } = true ∧
    darfJagen { legitimation := true } = false ∧
    darfJagen { legitimation := true, erlaubnisschein := true } = true ∧
    darfJagen { legitimation := true, bewegungsjagd := true } = true ∧
    darfJagen { legitimation := false, erlaubnisschein := true } = false ∧
    darfJagen { legitimation := true, erlaubnisschein := true, volljaehrig := false } = false ∧
    darfJagen { legitimation := true, erlaubnisschein := true, volljaehrig := false, begleitpersonMitKarte := true }
      = true := by
  decide

/-- Befund (§ 30 Abs 5): Wer jagt, ohne das 18. Lebensjahr vollendet zu haben, tut es nur mit Begleitperson mit Jagdkarte
    und Berechtigung im Jagdgebiet. -/
theorem minderjaehrig_nur_begleitet (j : Jagdausuebung) (h : j.volljaehrig = false)
    (hd : darfJagen j = true) : j.begleitpersonMitKarte = true := by
  simp [darfJagen, h] at hd
  exact hd.2

end AustrianLawLean.OoeJagdG.Jagdkarte

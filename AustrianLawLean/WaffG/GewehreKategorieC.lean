import AustrianLawLean.WaffG.Besitzverbot
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewehre der Kategorie C: haben, weitergeben, tragen (§§ 33a, 34, 35, 47 Abs 4b bis 4e WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 33a (`NOR40211257`) in Kraft ab 14. Dezember 2019. § 34 (`NOR40271915`), § 35 (`NOR40271917`), § 47 (`NOR40271946`) in Kraft ab 28. April 2026.

* **Papier nötig:** Seit 28. April 2026 braucht man für Gewehre der Kategorie C, etwa eine Repetierbüchse, eine Waffenbesitzkarte, einen Waffenpass oder eine gültige Jagdkarte. Unter 18 genügt das nicht: Ab 16 braucht es eine eigene Bewilligung (§ 11 Abs 2). Ein Waffenverbot geht immer vor.
* **Weitergeben** darf man sie nur an jemanden mit so einem Papier. Privat verkaufen oder verschenken geht nur mit einem ermächtigten Waffenhändler.
* **Führen,** also bei sich haben, darf man sie mit Waffenpass oder Jagdkarte. Ausnahmen gibt es für den Weg zur Schießstätte und für traditionelle Schützen.
* **Jagdkarte weg:** Ist sie abgelaufen, hat man 18 Monate für einen Antrag oder die Weitergabe. Wurde sie entzogen, sind es drei. Weist die Behörde den Antrag ab, bleiben zwei Wochen ab Rechtskraft (§ 44c Abs 4).

Welche Waffe zu Kategorie C gehört, steht in `WaffG.Kategorien`.

Aus § 47 rechnet das Modell nur Abs 4b, 4c und 4e. Herangezogen: § 58 Abs 31 bis 36 (alte Gewehre), § 44c Abs 4 (zwei Wochen nach einem abgelehnten Antrag).

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 33a, 34 und 35 WaffG. Zu §§ 33a und 34 gibt es keine Treffer.

* **VwGH Ra 2020/03/0035** (`ECLI:AT:VWGH:2020:RA2020030035.L01`): Früher bedurften »der Erwerb und der Besitz von Schusswaffen der Kategorie C aber keiner behördlichen Bewilligungen«. Seit 28. April 2026 stimmt das nicht mehr.
* **LVwG Tirol LVwG-2014/45/2937-2** (`ECLI:AT:LVWGTI:2014:LVwG.2014.45.2937.2`): Ein Jäger mit gültiger Tiroler Jagdkarte darf Repetierbüchsen der Kategorie C führen. Das Strafverfahren wurde eingestellt.
* **VwGH 2007/06/0198** (Dokumentnummer `JWR_2007060198_20091021X01`): Ins Gerichtsgebäude darf auch nicht mit Waffe, wer sie sonst führen darf. Das Gerichtsorganisationsgesetz geht vor.

## Befunde

* **Ab 18 genügt die Jagdkarte** (`waffg_c_papier`), ebenso eine Waffenbesitzkarte für Pistolen.
* **Mit 16 oder 17 genügt sie nicht** (`waffg_c_verbote`). Dann ist der Besitz ohne Bewilligung nach § 11 Abs 2 verboten.
* **Traditionelle Schützen brauchen kein Papier** (`waffg_c_schuetzen`): Ab 18 genügt es, wenn ihre Vereinigung bestätigt, dass das Gewehr für das feierliche Ausrücken verwendet wird. Die Vereinigung ist dann für die sichere Verwahrung verantwortlich (§ 47 Abs 4e). Mit einem Waffenverbot gilt das nicht.
* **Waffenbesitzkarte schon ab 18** (`waffg_c_mindestalter`): Sportschützen nach § 11b und Soldaten im Dienstverhältnis haben mit einer Rechtfertigung schon ab 18 Anspruch, andere erst ab 21. § 47 Abs 4b nennt dazu auch Offiziere und Unteroffiziere der Miliz.
* **Kein privater Verkauf ohne Händler** (`waffg_c_weitergabe`), auch nicht an die eigenen Kinder.
* **Nichtig beim Händler** (`waffg_c_weitergabe`): Zeigt die Abfrage ein Waffenverbot gegen den Käufer, ist der Kauf beim Händler nichtig. Für Kategorie B und für den Verkauf unter Privaten steht das so nicht im Gesetz.
* **Die Waffenbesitzkarte erlaubt nicht das Führen** (`waffg_c_fuehren`). Auf dem Weg zur genehmigten Schießstätte genügt sie, wenn das Gewehr ungeladen ist. Ganz ohne Berechtigung darf man es auch dort nicht tragen.
* **18 Monate oder drei** (`waffg_jagdkarte_weg`): Wer rechtzeitig einen Antrag stellt, darf das Gewehr bis zur Entscheidung behalten (`waffg_jagdkarte_antrag`).
* **Das Gewehr auf eine Reise mitnehmen** ist nicht zu melden (`waffg_c_verbleib`). Gemeldet wird nur, wer es im Ausland weggibt.

## Auslegung

* **Verschenken melden:** Nach § 34 Abs 8 meldet, wer den Besitz „anders als durch Veräußerung“ aufgibt. Eine Schenkung kann man als Veräußerung verstehen. Die Regierungsvorlage 2018 (ErläutRV 379 BlgNR XXVI. GP) zählt aber ‚insbesondere Fälle der unentgeltlichen Überlassung‘ zu den meldepflichtigen. Deshalb rechnet das Modell hier `offen`. Wer meldet, ist auf der sicheren Seite.
* **Alte Gewehre:** Wer am 28. April 2026 mindestens 21 war oder eine gültige Jagdkarte hatte und sein Gewehr schon mehr als zwei Jahre vor der Kundmachung der Novelle 2025 registriert hat, darf es ohne Papier behalten (§ 58 Abs 31). Neue Gewehre darf man ihm nach dem Ausschussbericht (AB 204 BlgNR XXVIII. GP) nicht überlassen. Für andere Besitzer gibt es Übergangsfristen. Endete die Jagdkarte vor dem 28. April 2026, sagt das Modell deshalb `offen`.
* **Frist nach der Jagdkarte:** Das Modell zählt Kalendermonate ab dem Tag, an dem die Jagdkarte endet oder entzogen ist. Der letzte Tag gehört noch dazu. Ist er ein Samstag, Sonntag oder Feiertag, zählt der nächste Werktag. Das gilt für Fristen im Verfahren (§ 33 Abs 2 AVG) wie für andere (Art 5 des Europäischen Fristenübereinkommens); nur am Karfreitag und am 24. Dezember gehen die Regeln auseinander, dann ist es `offen`.
* **Früh abgewiesen:** § 35 Abs 3 erlaubt den Besitz bis zum Ende der Frist „oder bis zur Entscheidung über diesen Antrag“. § 44c Abs 4 verlangt die Weitergabe zwei Wochen nach der Rechtskraft. Ob man das Gewehr nach einer frühen Abweisung bis zum Ende der 18 Monate behalten darf, ist `offen`.
* **Mindestalter nach § 47 Abs 4b und 4c:** Dort gilt für § 35 Abs 1 das vollendete 18. Lebensjahr. Im Ermessen steht die Karte ohnehin allen ab 18 offen. Das Modell bezieht die Ausnahme deshalb auf den Anspruch, der sonst mit 21 beginnt.
* **Miliz:** Der Gesetzestext nennt auch Offiziere und Unteroffiziere der Miliz. Der Ausschussbericht (AB 204 BlgNR XXVIII. GP) sagt dagegen: ‚Milizsoldaten sollen von dieser Norm jedoch nicht umfasst sein.‘ Das Modell folgt dem Gesetzestext.
* **Traditionelle Schützen mit Waffenverbot:** § 47 Abs 4e erwähnt das Waffenverbot nicht. Nach dem Ausschussbericht dürfen sie auch dann ‚keine Schusswaffen besitzen‘. Das folgt schon aus § 12.
* **Beruflicher Bedarf unter 21:** Auch eine Polizistin mit 20 bekommt den Waffenpass für Kategorie C nur nach Ermessen, weil der Anspruch erst mit 21 beginnt.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Bis dahin durfte man Gewehre der Kategorie C ab 18 ohne Bewilligung kaufen und musste sie nur registrieren lassen.

## Nicht modelliert

* Die Registrierung und die Wartefrist (§§ 33, 41f) sowie Munition für Kategorie C (§ 31); siehe `WaffG.Registrierung`. Wer ein Gewehr länger als drei Werktage borgt, muss es auf sich registrieren lassen.
* Was der Händler beim privaten Verkauf prüft (§ 34 Abs 4 Satz 2 bis 4). Es ist dasselbe wie bei Kategorie B, siehe `WaffG.UeberlassenKategorieB`.
* Luftdruckgewehre unter 6 mm und andere Waffen nach § 45: Für sie gilt § 34 nur beim Führen.
* Wann Jugendliche ab 16 eine Bewilligung bekommen (§ 11 Abs 2); siehe `WaffG.Jugendliche`.
* Die übrigen Ausnahmen des § 47: Behörden und Dienstwaffen, Waffengewerbe, Lehre und Ausbildung.
* Übergangsregeln (§ 58) und Strafen (§§ 50, 51).

@nicht-modelliert p33a/abs3: Einsicht der Behörde in das Register
@nicht-modelliert p34/abs4/satz2: gleich wie § 28 Abs 3 Satz 2, dort modelliert
@nicht-modelliert p34/abs4/satz3: Entgelt des Händlers
@nicht-modelliert p34/abs4/satz4: gleich wie § 28 Abs 3 Satz 3, dort modelliert
@nicht-modelliert p35/abs1/satz2: Rechtfertigung bei befristeter Waffenbesitzkarte
@nicht-modelliert p47/abs1: Ausnahme, die nicht das Mindestalter oder traditionelle Schützen betrifft
@nicht-modelliert p47/abs2: Ausnahme, die nicht das Mindestalter oder traditionelle Schützen betrifft
@nicht-modelliert p47/abs3: Ausnahme, die nicht das Mindestalter oder traditionelle Schützen betrifft
@nicht-modelliert p47/abs4: Ausnahme, die nicht das Mindestalter oder traditionelle Schützen betrifft
@nicht-modelliert p47/abs4a: Ausnahme, die nicht das Mindestalter oder traditionelle Schützen betrifft
@nicht-modelliert p47/abs4b/s1/satz2: Nachweis gegenüber der Behörde
@nicht-modelliert p47/abs4c/satz1: Mindestalter für Kategorie B
@nicht-modelliert p47/abs4d: Lehre und Ausbildung
@nicht-modelliert p47/abs4e/satz2: Verantwortung der Vereinigung für die Verwahrung
@nicht-modelliert p47/abs4e/satz3: Verweis auf die Registrierung
@nicht-modelliert p47/abs5: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33a, 34, 35, 47 (Abs 4b, 4c, 4e) WaffG, VwGH Ra 2020/03/0035, 2007/06/0198, LVwG Tirol 2014/45/2937-2 | `waffg_c_papier`, `waffg_c_verbote`, `waffg_c_schuetzen`, `waffg_c_mindestalter`, `waffg_besitzkarte_allgemein`, `waffg_c_ueberlassen`, `waffg_c_weitergabe`, `waffg_c_fuehren`, `waffg_c_fuehren_dann_besitz`, `waffg_c_kein_fuehren_ohne_besitz`, `waffg_c_verbleib`, `waffg_vereinsregister`, `waffg_waffenbesitzkarte_c`, `waffg_waffenpass_c`, `waffg_jagdkarte_weg`, `waffg_jagdkarte_antrag`

namespace AustrianLawLean.WaffG.GewehreKategorieC

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open Dokumente (Entscheidung)
open Besitzverbot (Mensch erwachsen)

/-! ### Erwerben, besitzen, bekommen (§ 34 Abs 1, 3 und 5) -/

/-- Papier, das jemand hat. -/
inductive Papier where
  | waffenpass (fuerKategorieC : Bool)
  | waffenbesitzkarte (fuerKategorieC : Bool)
  | jagdkarte (gueltig : Bool)
  /-- Bewilligung für Kriegsmaterial, die sich auf eine Schusswaffe bezieht (§ 18 Abs 2). -/
  | kriegsmaterialbewilligung
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Darf man damit Gewehre der Kategorie C erwerben und besitzen? Auch Papiere für Kategorie A oder B genügen.
    * @key p34/abs1/satz1
    * @key p34/abs1/satz2
    * @key p34/abs1/satz3
    * @key p34/abs1/z1
    * @key p34/abs1/z2
    * @key p34/abs1/z3 -/
def Papier.besitz : Papier → Bool
  | .jagdkarte gueltig => gueltig
  | .waffenpass _ | .waffenbesitzkarte _ | .kriegsmaterialbewilligung => true

/-- Wer ein Gewehr der Kategorie C haben will. -/
structure Person extends Mensch where
  papiere : List Papier
  /-- Angehöriger einer traditionellen Schützenvereinigung. -/
  schuetze : Bool
  /-- Die Vereinigung bestätigt, dass das Gewehr für das Ausrücken aus feierlichem oder festlichem Anlass verwendet wird (§ 47 Abs 4e). -/
  bestaetigt : Bool
  /-- Er darf ein Gewehr, das er schon hat, aus einem anderen Grund behalten, etwa in der Frist nach dem Ende der Jagdkarte (`nochErlaubt`) oder nach § 58 Abs 31. -/
  darfBehalten : Bool
  deriving DecidableEq, Repr

/-- § 47 Abs 4e: Darf ein Angehöriger einer traditionellen Schützenvereinigung das Gewehr auch ohne Papier haben?
    * @key p47/abs4e/satz1 -/
def Person.schuetzeOhnePapier (p : Person) : Bool := 18 ≤ p.alter && p.schuetze && p.bestaetigt

/-- § 34 Abs 1 mit §§ 11, 11a, 12 und § 47 Abs 4e: Darf er ein Gewehr der Kategorie C erwerben? Unter 18 zählt nur die Ausnahme nach § 11 Abs 2, keine Jagdkarte. -/
def Person.darfErwerben (p : Person) : Wertung :=
  und (nicht (p.toMensch.verboten (.schusswaffe .c))) (ofBool (decide (p.alter < 18) || p.papiere.any Papier.besitz || p.schuetzeOhnePapier))

/-- Darf er ein Gewehr besitzen, das er schon hat? -/
def Person.darfBesitzen (p : Person) : Wertung := oder p.darfErwerben (und (nicht (p.toMensch.verboten (.schusswaffe .c))) (ofBool p.darfBehalten))

/-- Wo der Empfänger lebt und was er dem Überlasser vorlegt. -/
inductive Lebt where
  | inOesterreich
  /-- In einem anderen EU-Staat. `erklaerung`: schriftlich und begründet, dass er die Waffe nur in Österreich besitzen will.
      `sofortHeim`: Er macht glaubhaft, dass er sie sofort nach Hause bringt, etwa mit einem Erlaubnisschein nach § 37. -/
  | inAnderemEuStaat (erklaerung : Bool) (sofortHeim : Wertung)
  /-- Außerhalb der EU. -/
  | inDrittstaat
  deriving DecidableEq, Repr

/-- § 34 Abs 5: Ist die Zusatzregel für Menschen aus anderen EU-Staaten erfüllt? Für andere gilt sie nicht.
    * @key p34/abs5 -/
def Lebt.zusatzErfuellt : Lebt → Wertung
  | .inAnderemEuStaat erklaerung sofortHeim => oder (ofBool erklaerung) sofortHeim
  | _ => ja

/-- § 34 Abs 3 und 5: Darf man ihm ein Gewehr der Kategorie C überlassen?
    * @key p34/abs3 -/
def Person.darfBekommen (p : Person) (lebt : Lebt) : Wertung := und p.darfErwerben lebt.zusatzErfuellt

/-- Wie das Gewehr weitergegeben wird. -/
inductive Weitergabe where
  | geborgt
  /-- Verkauf oder Geschenk unter Privaten. -/
  | privatUebereignet
  /-- Verkauf im Betrieb eines Waffenhändlers. `waffenverbot`: Die Abfrage zeigt ein Waffenverbot gegen den Käufer (§ 33 Abs 3). -/
  | beimHaendler (waffenverbot : Bool)
  deriving DecidableEq, Repr

/-- § 34 Abs 4: Muss ein ermächtigter Waffenhändler mitwirken?
    * @key p34/abs4/satz1 -/
def Weitergabe.brauchtHaendler : Weitergabe → Bool
  | .privatUebereignet => true
  | _ => false

/-- § 34 Abs 6: Ist das Geschäft wegen eines Waffenverbots nichtig? `none`: Das Gesetz regelt nur den Kauf beim Händler.
    * @key p34/abs6 -/
def Weitergabe.nichtig : Weitergabe → Option Bool
  | .beimHaendler waffenverbot => some waffenverbot
  | _ => none

/-! ### Führen (§ 34 Abs 1 und 2) -/

/-- Wobei jemand das Gewehr bei sich hat. -/
inductive Anlass where
  /-- Eine traditionelle Schützenvereinigung rückt feierlich oder festlich aus oder übt dafür. `mitglied`: Er gehört ihr an. Das Gewehr kann ihm oder der Vereinigung gehören. -/
  | ausruecken (mitglied : Bool)
  /-- Ein Schießsportausübender auf dem Weg zur genehmigten Schießstätte oder zurück. -/
  | wegZurSchiessstaette (geladen : Bool)
  | sonst
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Satz 2, Abs 2 Z 1 und 2: Erlaubt schon das Papier das Führen? Jeder Waffenpass genügt.
    * @key p34/abs2/satz1
    * @key p34/abs2/z1
    * @key p34/abs2/z2 -/
def Papier.fuehren : Papier → Bool
  | .waffenpass _ => true
  | .jagdkarte gueltig => gueltig
  | .waffenbesitzkarte _ | .kriegsmaterialbewilligung => false

/-- § 34 Abs 2 Z 3 und 4: Erlaubt der Anlass das Führen, auch ohne Waffenpass und Jagdkarte?
    * @key p34/abs2/z3
    * @key p34/abs2/z4 -/
def Anlass.erlaubt : Anlass → Bool
  | .ausruecken mitglied => mitglied
  | .wegZurSchiessstaette geladen => !geladen
  | .sonst => false

/-- § 34 Abs 2: Darf er das Gewehr führen? Nur, wenn er es auch besitzen darf. -/
def Person.darfFuehren (p : Person) (anlass : Anlass) : Wertung := und p.darfBesitzen (ofBool (p.papiere.any Papier.fuehren || anlass.erlaubt))

/-! ### Melden und nachweisen (§§ 33a, 34 Abs 7 bis 9) -/

/-- Was mit dem Gewehr geschehen ist. -/
inductive Verbleib where
  | behalten
  /-- Im Inland verkauft; darum kümmern sich Händler und Käufer. -/
  | imInlandVerkauft
  /-- Im Inland verschenkt, also ohne Entgelt an jemand anderen übereignet. -/
  | imInlandVerschenkt
  /-- Vernichtet oder sonst ohne Verkauf weg. -/
  | vernichtet
  /-- Im Ausland jemand anderem überlassen oder auf Dauer dorthin weggegeben. -/
  | insAusland
  /-- Auf eine Reise mitgenommen, etwa zur Jagd im Ausland. Er behält das Gewehr. -/
  | aufReise
  deriving DecidableEq, Repr

/-- § 34 Abs 8 und 9: Muss der bisherige Besitzer es der Behörde unverzüglich melden? Beim Verschenken ist es `offen` (siehe „Auslegung“).
    * @key p34/abs8
    * @key p34/abs9 -/
def Verbleib.melden : Verbleib → Wertung
  | .vernichtet | .insAusland => ja
  | .behalten | .imInlandVerkauft | .aufReise => nein
  | .imInlandVerschenkt => offen

/-- § 34 Abs 7: Hat der Besitzer der Behörde genug nachgewiesen, wenn sie danach fragt? Die Registrierung oder, dass die Frist dafür noch läuft.
    * @key p34/abs7 -/
def nachweisGenuegt (registriert fristLaeuftNoch : Bool) : Bool := registriert || fristLaeuftNoch

/-- § 33a Abs 1: Muss das Gewehr einer traditionellen Schützenvereinigung nicht eigens registriert werden?
    * @key p33a/abs1 -/
def vereinsregisterGenuegt (kategorieC imElektronischenRegister demMinisterAngezeigt : Bool) : Bool := kategorieC && imElektronischenRegister && demMinisterAngezeigt

/-- § 33a Abs 2: Hat die Vereinigung neue Gewehre und neue Verantwortliche rechtzeitig gemeldet? Zwischen zwei Meldungen liegen höchstens sechs Monate.
    * @key p33a/abs2 -/
def vereinsmeldungRechtzeitig (letzteMeldung meldung : Datum) : Wertung := rechtzeitigAvgOderArt5 (letzteMeldung.plusMonate 6) meldung

/-! ### Waffenpass und Ende der Jagdkarte (§ 35) -/

/-- Für wen beim Anspruch auf die Waffenbesitzkarte ein eigenes Mindestalter gilt. -/
inductive Gruppe where
  | allgemein
  /-- Soldaten im Dienstverhältnis, Offiziere und Unteroffiziere der Miliz sowie Frauen mit so einem Rang in der Einsatzorganisation (§ 47 Abs 4b). -/
  | militaer
  /-- Sportschützen nach § 11b, siehe `WaffG.SportschuetzeUndSchiessstaette` (§ 47 Abs 4c). -/
  | sportschuetze
  deriving DecidableEq, Repr

/-- § 35 Abs 1 mit § 47 Abs 4b und 4c: Ab welchem Alter besteht Anspruch auf die Waffenbesitzkarte für Kategorie C?
    * @key p47/abs4b/satz1
    * @key p47/abs4b/z1
    * @key p47/abs4b/z2
    * @key p47/abs4b/z3
    * @key p47/abs4b/s1/satz1
    * @key p47/abs4c/satz2 -/
def Gruppe.anspruchAb : Gruppe → Nat
  | .allgemein => 21
  | .militaer | .sportschuetze => 18

/-- § 35 Abs 1 mit § 47 Abs 4b und 4c: Waffenbesitzkarte für Kategorie C. Ohne Anspruch bleibt das Ermessen wie in `WaffG.Dokumente`. -/
def besitzkarteC (gruppe : Gruppe) (alter : Nat) (verlaesslich rechtfertigt : Bool) (erforderlich : Wertung) : Entscheidung :=
  if verlaesslich && rechtfertigt && gruppe.anspruchAb ≤ alter then .anspruch
  else Dokumente.waffenbesitzkarteC alter verlaesslich rechtfertigt erforderlich

/-- § 35 Abs 2: Waffenpass für Kategorie C. `berufsgruppe`: Bedarf nach § 22 Abs 2 Z 2 bis 4, etwa Polizei; das ist immer auch beruflicher Bedarf. `beruflicherBedarf`: anderer nachgewiesener Bedarf im Beruf.
    * @key p35/abs2/satz1
    * @key p35/abs2/satz2 -/
def waffenpassC (alter : Nat) (verlaesslich berufsgruppe : Bool) (beruflicherBedarf : Wertung) : Entscheidung :=
  if !verlaesslich then .versagt
  else if 21 ≤ alter && berufsgruppe then .anspruch
  else if 18 ≤ alter then
    match oder (ofBool berufsgruppe) beruflicherBedarf with
    | .ja => .ermessen
    | .nein => .versagt
    | .offen => .offen
  else .versagt

/-- Wie die Jagdkarte wegfiel. -/
inductive JagdkarteWeg where
  | abgelaufen
  | entzogen
  deriving DecidableEq, Repr

/-- § 35 Abs 3 und 4: Wie viele Monate hat man für den Antrag oder die Weitergabe?
    * @key p35/abs3/satz1
    * @key p35/abs4/satz1 -/
def JagdkarteWeg.monate : JagdkarteWeg → Nat
  | .abgelaufen => 18
  | .entzogen => 3

/-- Wie es um den Antrag auf eine Waffenbesitzkarte oder einen Waffenpass steht. -/
inductive Antragsstand where
  | laeuft
  | bewilligt
  /-- Abgewiesen; `rechtskraft`: Tag, an dem die Abweisung rechtskräftig wurde. -/
  | abgewiesen (rechtskraft : Datum)
  deriving DecidableEq, Repr

/-- Seit diesem Tag gelten § 35 Abs 3 und 4. -/
def inKraft : Datum := ⟨2026, 4, 28⟩

/-- § 35 Abs 3 und 4 mit § 44c Abs 4: Darf man Gewehre der Kategorie C und Munition noch behalten?
    `antrag`: Tag des Antrags und wie es um ihn steht. `altesGewehr`: § 58 Abs 31 erlaubt den Besitz auf Dauer.
    Endete die Jagdkarte vor dem 28. April 2026, gelten Übergangsregeln, und es ist `offen`.
    * @key p35/abs3/satz2
    * @key p35/abs3/satz3
    * @key p35/abs3/satz4
    * @key p35/abs4/satz2
    * @key p35/abs4/satz3
    * @key p35/abs4/satz4 -/
def nochErlaubt (weg : JagdkarteWeg) (seit heute : Datum) (antrag : Option (Datum × Antragsstand)) (altesGewehr : Bool) : Wertung :=
  if altesGewehr then ja
  else if Datum.lt seit inKraft then offen
  else
    let inDerFrist := rechtzeitigAvgOderArt5 (seit.plusMonate weg.monate)
    match antrag with
    | none => inDerFrist heute
    | some (_, .bewilligt) => ja
    | some (am, .laeuft) => oder (inDerFrist heute) (inDerFrist am)
    | some (am, .abgewiesen rechtskraft) =>
      if inDerFrist am == nein then inDerFrist heute
      else match rechtzeitigAvgOderArt5 (rechtskraft.plusTage 14) heute with
        | .ja => inDerFrist am
        | .offen => offen
        | .nein => und (inDerFrist heute) offen

/-! ### Sätze -/

/-- Ein Erwachsener ohne jedes Papier. -/
def ohnePapier : Person := { erwachsen with papiere := [], schuetze := false, bestaetigt := false, darfBehalten := false }

/-- Eine Erwachsene mit gültiger Jagdkarte. -/
def mitJagdkarte : Person := { ohnePapier with papiere := [.jagdkarte true] }

/-- Befund: Für ein Gewehr der Kategorie C braucht man ein Papier. Ab 18 genügt die gültige Jagdkarte, auch eine Waffenbesitzkarte für Pistolen. -/
theorem waffg_c_papier :
    ohnePapier.darfErwerben = nein ∧ mitJagdkarte.darfErwerben = ja ∧ { ohnePapier with papiere := [.jagdkarte false] }.darfErwerben = nein ∧ { ohnePapier with papiere := [.waffenbesitzkarte false] }.darfErwerben = ja ∧
    { ohnePapier with papiere := [.waffenpass true] }.darfErwerben = ja ∧ { ohnePapier with papiere := [.kriegsmaterialbewilligung] }.darfErwerben = ja ∧ { ohnePapier with papiere := [.jagdkarte false, .waffenbesitzkarte true] }.darfErwerben = ja := by
  decide

/-- Befund: Unter 18 genügt die Jagdkarte nicht, es braucht ab 16 eine eigene Bewilligung der Behörde. Ein Waffenverbot geht jedem Papier vor. -/
theorem waffg_c_verbote :
    { mitJagdkarte with alter := 18 }.darfErwerben = ja ∧ { mitJagdkarte with alter := 17 }.darfErwerben = nein ∧ { mitJagdkarte with alter := 17 }.darfBekommen .inOesterreich = nein ∧ { mitJagdkarte with alter := 17 }.darfFuehren .sonst = nein ∧
    { mitJagdkarte with alter := 16, ausnahme := some .jagd }.darfErwerben = ja ∧ { ohnePapier with alter := 16, ausnahme := some .sport }.darfErwerben = ja ∧ { ohnePapier with alter := 17, ausnahme := some .sport }.darfErwerben = ja ∧ { ohnePapier with alter := 18 }.darfErwerben = nein ∧ { mitJagdkarte with alter := 15, ausnahme := some .jagd }.darfErwerben = nein ∧
    { mitJagdkarte with waffenverbot := true }.darfErwerben = nein ∧ { mitJagdkarte with waffenverbot := true, darfBehalten := true }.darfBesitzen = nein ∧ { mitJagdkarte with verbot11a := ja }.darfErwerben = nein ∧ { mitJagdkarte with verbot11a := offen }.darfErwerben = offen := by
  decide

/-- Befund: Wer einer traditionellen Schützenvereinigung angehört, darf ab 18 mit ihrer Bestätigung ein Gewehr der Kategorie C auch ohne Papier haben. -/
theorem waffg_c_schuetzen :
    { ohnePapier with alter := 18, schuetze := true, bestaetigt := true }.darfErwerben = ja ∧ { ohnePapier with alter := 17, schuetze := true, bestaetigt := true }.darfErwerben = nein ∧
    { ohnePapier with schuetze := true }.darfErwerben = nein ∧ { ohnePapier with bestaetigt := true }.darfErwerben = nein ∧ { ohnePapier with schuetze := true, bestaetigt := true, waffenverbot := true }.darfErwerben = nein ∧
    { ohnePapier with schuetze := true, bestaetigt := true }.darfBekommen .inOesterreich = ja ∧ { ohnePapier with alter := 17, schuetze := true, bestaetigt := true }.schuetzeOhnePapier = false := by
  decide

/-- Befund: Sportschützen und Soldaten im Dienstverhältnis haben schon ab 18 Anspruch auf die Waffenbesitzkarte für Kategorie C, wenn sie verlässlich sind und eine Rechtfertigung haben. -/
theorem waffg_c_mindestalter :
    besitzkarteC .sportschuetze 18 true true nein = .anspruch ∧ besitzkarteC .militaer 18 true true nein = .anspruch ∧ besitzkarteC .allgemein 20 true true nein = .versagt ∧ besitzkarteC .allgemein 21 true true nein = .anspruch ∧
    besitzkarteC .sportschuetze 17 true true ja = .versagt ∧ besitzkarteC .sportschuetze 18 false true ja = .versagt ∧ besitzkarteC .sportschuetze 18 true false ja = .ermessen := by
  decide

/-- Ohne besondere Gruppe ist es dieselbe Regel wie in `WaffG.Dokumente`. -/
theorem waffg_besitzkarte_allgemein (alter : Nat) (v r : Bool) (e : Wertung) :
    besitzkarteC .allgemein alter v r e = Dokumente.waffenbesitzkarteC alter v r e := by
  cases v <;> cases r <;> by_cases h : 21 ≤ alter <;> simp [besitzkarteC, Dokumente.waffenbesitzkarteC, Gruppe.anspruchAb, h]

/-- Befund: Wer in einem anderen EU-Staat lebt, muss zusätzlich etwas erklären oder glaubhaft machen. -/
theorem waffg_c_ueberlassen :
    mitJagdkarte.darfBekommen .inOesterreich = ja ∧ ohnePapier.darfBekommen .inOesterreich = nein ∧ mitJagdkarte.darfBekommen (.inAnderemEuStaat false nein) = nein ∧
    mitJagdkarte.darfBekommen (.inAnderemEuStaat true nein) = ja ∧ mitJagdkarte.darfBekommen (.inAnderemEuStaat false ja) = ja ∧ mitJagdkarte.darfBekommen (.inAnderemEuStaat false offen) = offen ∧
    ohnePapier.darfBekommen (.inAnderemEuStaat true ja) = nein ∧ mitJagdkarte.darfBekommen .inDrittstaat = ja ∧ { ohnePapier with darfBehalten := true }.darfBekommen .inOesterreich = nein := by
  decide

/-- Befund: Auch ein Gewehr kann man privat nur über einen ermächtigten Waffenhändler verkaufen oder verschenken. Borgen geht ohne ihn. -/
theorem waffg_c_weitergabe :
    Weitergabe.privatUebereignet.brauchtHaendler = true ∧ Weitergabe.geborgt.brauchtHaendler = false ∧ (Weitergabe.beimHaendler false).brauchtHaendler = false ∧
    (Weitergabe.beimHaendler true).nichtig = some true ∧ (Weitergabe.beimHaendler false).nichtig = some false ∧ Weitergabe.geborgt.nichtig = none ∧ Weitergabe.privatUebereignet.nichtig = none := by
  decide

/-- Befund: Mit Waffenpass oder Jagdkarte darf man ein Gewehr führen. Mit bloßer Waffenbesitzkarte nur ungeladen auf dem Weg zur Schießstätte oder beim Ausrücken der eigenen Schützenvereinigung. Wer das Gewehr nicht besitzen darf, darf es auch nicht führen. -/
theorem waffg_c_fuehren :
    { ohnePapier with papiere := [.waffenpass false] }.darfFuehren .sonst = ja ∧ mitJagdkarte.darfFuehren .sonst = ja ∧ { ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren .sonst = nein ∧
    { ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren (.wegZurSchiessstaette false) = ja ∧ { ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren (.wegZurSchiessstaette true) = nein ∧
    { ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren (.ausruecken true) = ja ∧ { ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren (.ausruecken false) = nein ∧
    { ohnePapier with papiere := [.kriegsmaterialbewilligung] }.darfFuehren .sonst = nein ∧ ohnePapier.darfFuehren (.wegZurSchiessstaette false) = nein ∧ ohnePapier.darfFuehren (.ausruecken true) = nein ∧
    { ohnePapier with schuetze := true, bestaetigt := true }.darfFuehren (.ausruecken true) = ja ∧ { ohnePapier with papiere := [.jagdkarte false], darfBehalten := true }.darfBesitzen = ja ∧
    { ohnePapier with papiere := [.jagdkarte false], darfBehalten := true }.darfFuehren .sonst = nein ∧ { ohnePapier with papiere := [.jagdkarte false], darfBehalten := true }.darfFuehren (.wegZurSchiessstaette false) = ja := by
  decide

/-- Wer das Gewehr nicht besitzen darf, darf es nie führen. -/
theorem waffg_c_kein_fuehren_ohne_besitz (p : Person) (a : Anlass) (h : p.darfBesitzen = nein) : p.darfFuehren a = nein := by
  simp only [Person.darfFuehren, h]
  cases (p.papiere.any Papier.fuehren || a.erlaubt) <;> decide

/-- Wer mit seinem Papier führen darf, darf auch besitzen. -/
theorem waffg_c_fuehren_dann_besitz (p : Papier) (h : p.fuehren = true) : p.besitz = true := by
  cases p <;> simp_all [Papier.fuehren, Papier.besitz]

/-- Befund: Wer ein Gewehr vernichtet oder ins Ausland bringt, muss das melden. Ob auch der Schenker melden muss, ist offen. -/
theorem waffg_c_verbleib :
    Verbleib.vernichtet.melden = ja ∧ Verbleib.insAusland.melden = ja ∧ Verbleib.imInlandVerkauft.melden = nein ∧ Verbleib.imInlandVerschenkt.melden = offen ∧ Verbleib.behalten.melden = nein ∧ Verbleib.aufReise.melden = nein ∧
    nachweisGenuegt true false = true ∧ nachweisGenuegt false true = true ∧ nachweisGenuegt false false = false := by
  decide

/-- § 33a: Das eigene Register der Schützenvereinigung genügt nur für Kategorie C und nur, wenn der Minister davon weiß. -/
theorem waffg_vereinsregister :
    vereinsregisterGenuegt true true true = true ∧ vereinsregisterGenuegt false true true = false ∧ vereinsregisterGenuegt true false true = false ∧ vereinsregisterGenuegt true true false = false ∧
    vereinsmeldungRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 7, 7⟩ = ja ∧ vereinsmeldungRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 7, 8⟩ = nein := by
  decide

/-- § 35 Abs 1 (gerechnet in `WaffG.Dokumente`): Ab 21 besteht mit einer Rechtfertigung Anspruch auf die Waffenbesitzkarte für Kategorie C. Ab 18 liegt es im Ermessen, etwa bei nachgewiesener Jagd oder Schießsport.
    * @key p35/abs1/satz1
    * @key p35/abs1/satz3 -/
theorem waffg_waffenbesitzkarte_c :
    Dokumente.waffenbesitzkarteC 21 true true nein = .anspruch ∧ Dokumente.waffenbesitzkarteC 19 true true nein = .versagt ∧ Dokumente.waffenbesitzkarteC 19 true true ja = .ermessen ∧ Dokumente.waffenbesitzkarteC 17 true true ja = .versagt := by
  decide

/-- § 35 Abs 2: Anspruch auf den Waffenpass für Kategorie C haben ab 21 nur bestimmte Berufsgruppen, sonst liegt es ab 18 im Ermessen. -/
theorem waffg_waffenpass_c :
    waffenpassC 21 true true nein = .anspruch ∧ waffenpassC 20 true true ja = .ermessen ∧ waffenpassC 20 true true nein = .ermessen ∧ waffenpassC 40 true false ja = .ermessen ∧ waffenpassC 40 true false nein = .versagt ∧
    waffenpassC 18 true false offen = .offen ∧ waffenpassC 17 true true ja = .versagt ∧ waffenpassC 40 false true ja = .versagt := by
  decide

/-- Befund: Läuft die Jagdkarte ab, hat man 18 Monate Zeit, wird sie entzogen, nur drei. Fällt das Ende auf einen freien Tag, zählt der nächste Werktag. -/
theorem waffg_jagdkarte_weg :
    nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2028, 7, 31⟩ none false = ja ∧ nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2028, 8, 1⟩ none false = nein ∧
    nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ none false = ja ∧ nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ none false = nein ∧
    nochErlaubt .entzogen ⟨2027, 2, 1⟩ ⟨2027, 5, 3⟩ none false = ja ∧ nochErlaubt .entzogen ⟨2027, 2, 1⟩ ⟨2027, 5, 4⟩ none false = nein ∧
    nochErlaubt .abgelaufen ⟨2025, 1, 1⟩ ⟨2026, 12, 1⟩ none false = offen ∧ nochErlaubt .entzogen ⟨2026, 4, 27⟩ ⟨2026, 12, 1⟩ none false = offen ∧ nochErlaubt .abgelaufen ⟨2026, 4, 28⟩ ⟨2029, 1, 2⟩ none false = nein ∧ nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2030, 1, 1⟩ none true = ja := by
  decide +kernel

/-- Befund: Ein rechtzeitiger Antrag erlaubt den Besitz bis zur Entscheidung. Nach einer Abweisung bleiben zwei Wochen ab Rechtskraft. Kam sie früh, ist offen, ob die 18 oder drei Monate weiterlaufen. Endet eine Frist am 24. Dezember, ist der nächste Werktag `offen`. -/
theorem waffg_jagdkarte_antrag :
    nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 1⟩ (some (⟨2027, 4, 15⟩, .laeuft)) false = ja ∧ nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 1⟩ (some (⟨2027, 4, 16⟩, .laeuft)) false = nein ∧
    nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 20⟩ (some (⟨2027, 4, 1⟩, .bewilligt)) false = ja ∧
    nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 15⟩ (some (⟨2027, 4, 1⟩, .abgewiesen ⟨2027, 9, 1⟩)) false = ja ∧ nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 16⟩ (some (⟨2027, 4, 1⟩, .abgewiesen ⟨2027, 9, 1⟩)) false = nein ∧
    nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 10⟩ (some (⟨2027, 4, 16⟩, .abgewiesen ⟨2027, 9, 1⟩)) false = nein ∧
    nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2027, 9, 15⟩ (some (⟨2027, 4, 1⟩, .abgewiesen ⟨2027, 9, 1⟩)) false = ja ∧ nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2027, 9, 16⟩ (some (⟨2027, 4, 1⟩, .abgewiesen ⟨2027, 9, 1⟩)) false = offen ∧
    nochErlaubt .entzogen ⟨2027, 9, 24⟩ ⟨2028, 3, 10⟩ (some (⟨2027, 12, 27⟩, .abgewiesen ⟨2028, 3, 1⟩)) false = offen ∧ nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 12, 27⟩ (some (⟨2027, 4, 1⟩, .abgewiesen ⟨2027, 12, 10⟩)) false = offen := by
  decide +kernel

end AustrianLawLean.WaffG.GewehreKategorieC

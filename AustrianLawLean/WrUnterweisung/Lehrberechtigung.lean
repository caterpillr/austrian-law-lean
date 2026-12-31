import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Gesetz über die Unterweisung in Wintersportarten: Lehrberechtigung, Erwerbsmäßigkeit und Zulassungsalter (§§ 1, 2, 10 bis 18, 20, 21, 24)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Unterweisung in Wintersportarten, Gesetzesnummer 20000195, Gesamtfassung am 31. Dezember 2026.
Fassung: § 1 (`LWI40003694`), § 2 (`LWI40003695`), § 10 (`LWI40003697`), § 11 (`LWI40003698`), § 12 (`LWI40003699`),
§ 13 (`LWI40003700`), § 14 (`LWI40003701`), § 15 (`LWI40003702`), § 16 (`LWI40003703`), § 17 (`LWI40003704`),
§ 18 (`LWI40003705`), § 20 (`LWI40003707`), § 21 (`LWI40003708`), § 24 (`LWI40003711`), Gesetzesnummer 20000195.

## Geltungsbeginn

Modelliert ist die Fassung vom 31. Dezember 2026 (Stand der Gesamtfassung; die Einzelnormen gelten seit 26. März 2011, § 24 Ende
ebenso). Frühere Fassungen des Gesetzes sind nicht modelliert; die Funktionen prüfen keinen Zeitpunkt und gelten nicht für Sachverhalte vor 2011.

## Rechtsprechung

Abfrage im RIS am 31. Dezember 2026 (Vwgh, LVwG, VfGH, OGH; Stichworte Schilehrer, Schischulenverordnung, Wintersportarten, Landessportgesetz, Helmpflicht, Sportförderung): keine Entscheidung zu dieser Vorschrift gefunden. Zitiert wird nur VwGH 84/03/0354 (Lebensjahr, Strafmündigkeit), ein Entscheidungstext, der die Regel des Geburtstags stützt.

## Befunde

* Die Unterweisung im Schilauf gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils darf nur geben,
  wer eine Ausbildung nach dem 3. Abschnitt hat (§ 1 Abs 2 und 3). Ein Verein, dessen Mitglieder unterrichtet werden,
  fällt unter die Ausnahme des § 2 Z 5, wenn zum nicht auf Gewinn gerichteten Vereinszweck die körperliche Ertüchtigung
  der Mitglieder gehört und sich die Tätigkeit ausschließlich auf den Mitgliederkreis beschränkt.
* Die Schiführerausbildung allein berechtigt nur zur alpinen Tourenführung, nicht zur Unterweisung (§ 10 Abs 2 Z 3 und 4).
* Der Text sagt für alle Ausbildungen „dürfen nur Personen zugelassen werden, die …“. Fehlt etwas, ist die Zulassung
  ausgeschlossen; sind alle Voraussetzungen erfüllt, folgt daraus noch keine Zusage (`zulassung_nie_ja`).
* Das Mindestalter ist 20 Jahre für die Diplomausbildungen (§ 11 Abs 1 Z 2, § 12 Abs 1 Z 2), 16 Jahre für die Landes-,
  Langlauf- und Alternativausbildung (§ 15 bis § 18 Z 2). Die Prüfung der Landes-, Langlauf- und Alternativlehrer darf erst nach
  dem 18. Geburtstag abgelegt werden (Schlussteil dieser Paragraphen). Für Schiführer und Snowboardführer nennt der Text kein Alter.

## Annahmen

* Das Mindestalter „vollendet haben“ rechnet das Modell ab Beginn des Geburtstags (Zivilrecht, § 903 ABGB, `lebensjahrErreicht`).
  Die VwGH-Lesart (84/03/0354, Ablauf des Tages) bleibt außen vor; sie betrifft Strafmündigkeit und Rechtsverlust.
* „Nicht älter als 3 Monate“ (§ 11 Abs 2, § 12 Abs 2): Der Antrag ist zulässig, wenn er nicht nach dem Tag liegt, an dem drei
  Monate nach der Ausstellung (`plusMonate`, bei Monatsenden der letzte Tag des Zielmonats) vollendet sind. Das ist die
  Lesart, der Text sagt zum Tag des Ablaufs nichts; das Modell nimmt den Ablauftag als noch gültig.
* Die Eingaben „Staatsbürgerschaft“, „Verlässlichkeit“ und „Vorausbildung“ sind Wertungen; das Modell prüft sie nicht selbst.

## Nicht modelliert

* § 1 Abs 1 (Begriff des Schilaufs) und Abs 3 Schlussteil: Begriffsbestimmung, im Modell als Wahl „erwerbsmäßig“ geführt.
* § 2 Z 1 bis 4 und 6 und 7 (Bundesheer, Schulen, Schinationalmannschaften, ausländische Schulen): Ausnahmen mit Fachbezug,
  als Eingabe `ausnahme` gedacht, nicht als eigene Liste.
* § 10 Abs 1 (Lehrgang oder Kurs als Voraussetzung): Die Lehrgänge selbst sind nicht gerechnet; Abs 1 stellt nicht auf die
  Erwerbsmäßigkeit ab, `verstossErwerb` beantwortet nur § 1 Abs 2.
* § 11 Abs 1 Z 4, § 12 Abs 1 Z 4, § 13 Z 2 bis 4, § 14 Z 2 bis 4 (Prüfungszeugnisse, Alpinkenntnisse, Tourenberichte): Tatsachen,
  als Eingaben vorgesehen; hier nicht ausgeführt. § 13 Z 2 verlangt das Prüfungszeugnis der Diplomschilehrerausbildung: wer die
  Schiführerausbildung absolviert, hat diese Berechtigung in aller Regel bereits, das Modell trennt aber die Ausbildungen.
* § 2 Z 5 (Verein): Die Ausnahme verlangt zusätzlich einen nicht auf Gewinn gerichteten Vereinszweck, die Ertüchtigung der
  Mitglieder und die Beschränkung auf den Mitgliederkreis; das Modell führt das als Eingabe `ausnahme` und prüft es nicht.
* § 10 Abs 3 (Gliederung in Grund-, Prüfungs- und Alpinkurs; mit dem Grundkurs besteht die Lehrberechtigung nur in
  diesem Umfang) und die Anwerbung (§ 1 Abs 2 zweiter Halbsatz) sind nicht gesondert gerechnet.
* § 19 Abs 1 bis 6 (Prüfungskommission, Fachprüfer, Verordnung): Verfahren ohne Rechtsfolge für den Einzelnen. Abs 7
  (Zulassungsprüfung) ist als Eingabe `zulassungsPruefung` in den Zulassungen berücksichtigt.
* § 20 und § 21 (Anerkennung von Diplomen aus anderen Ländern und EWR-Staaten): Gleichstellung als Eingabe, keine Rechnung.
* § 22 (Fortbildung alle drei Jahre): Die Frist ist an eine Ausnahme gebunden (gesundheitliche, berufliche oder persönliche
  Gründe) und an die Ausschreibung des nächsten Lehrgangs; die Zählweise am Ablauftag ist nicht festgelegt. Nicht gerechnet.
* § 24 Abs 2 (Geldstrafe bis 2 100 Euro, Ersatzfreiheitsstrafe bis zwei Wochen): Betrag ohne Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 10, 11, 12, 13, 15, 16, 17, 18 WrUnterweisung (Unterweisung in Wintersportarten, Wien) | `berechtigung`, `fuehrer_nicht_unterweisung`, `verstossErwerb`, `zeugnisJung`, `zulassungDiplom`

namespace AustrianLawLean.WrUnterweisung.Lehrberechtigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Ausbildungen nach § 10 Abs 2 Z 1 bis 8. -/
inductive Ausbildung where
  | diplomSchilehrer
  | diplomSnowboardlehrer
  | schiFuehrer
  | snowboardFuehrer
  | landesschilehrer
  | landessnowboardlehrer
  | langlauflehrer
  | alternativschilehrer
  deriving DecidableEq, Repr

/-- Die Sparten, in denen unterrichtet wird (§ 1 Abs 1 und § 10 Abs 2). -/
inductive Sparte where
  | schilauf
  | snowboard
  | langlauf
  | alternativ
  deriving DecidableEq, Repr

/-- Die Berechtigung, die eine Ausbildung verschafft: Unterweisung in einer Sparte oder alpine Tourenführung. -/
inductive Berechtigung where
  | unterweisung (s : Sparte)
  | tourenfuehrung
  deriving DecidableEq, Repr

/-- § 10 Abs 2 Z 1 bis 8: welche Berechtigung die Ausbildung verschafft. -/
def berechtigung : Ausbildung → Berechtigung
  | .diplomSchilehrer => .unterweisung .schilauf
  | .diplomSnowboardlehrer => .unterweisung .snowboard
  | .schiFuehrer => .tourenfuehrung
  | .snowboardFuehrer => .tourenfuehrung
  | .landesschilehrer => .unterweisung .schilauf
  | .landessnowboardlehrer => .unterweisung .snowboard
  | .langlauflehrer => .unterweisung .langlauf
  | .alternativschilehrer => .unterweisung .alternativ

/-- Die Schiführer- und die Snowboardführerausbildung berechtigen nicht zur Unterweisung, nur zur alpinen Tourenführung
    (§ 10 Abs 2 Z 3 und 4). Gemeint ist die Berechtigung der Ausbildung, nicht die Person, die sie zusätzlich hat. -/
theorem fuehrer_nicht_unterweisung (a : Ausbildung) (s : Sparte)
    (h : a = Ausbildung.schiFuehrer ∨ a = Ausbildung.snowboardFuehrer) :
    berechtigung a ≠ Berechtigung.unterweisung s := by
  rcases h with rfl | rfl <;> simp [berechtigung]

/-- Erwerbsmäßigkeit (§ 1 Abs 3 Z 1 und 2): gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils. -/
def erwerbsmaessig (entgelt vorteil : Wertung) : Wertung := oder entgelt vorteil

/-- § 1 Abs 2 mit § 2: Erwerbsmäßige Unterweisung ist nur Personen gestattet, die eine Ausbildung nach dem 3. Abschnitt haben.
    `ja`: die Tätigkeit verstößt gegen die Regel (erwerbsmäßig, nicht von § 2 ausgenommen, ohne Berechtigung).
    `nein`: kein Verstoß gegen § 1 Abs 2; ob § 10 Abs 1 (Tätigkeit erst nach dem Lehrgang oder Kurs, ohne das Wort
    ‚erwerbsmäßig‘) entgegensteht, prüft die Funktion nicht. `offen`: die Frage ist nicht entschieden. -/
def verstossErwerb (erwerb ausnahme ausgebildet : Wertung) : Wertung :=
  und (und erwerb (nicht ausnahme)) (nicht ausgebildet)

/-- Mindestalter für die Zulassung zur Ausbildung (§ 11 Abs 1 Z 2, § 12 Abs 1 Z 2, § 15 bis § 18 Z 2). `none` bei
    Schiführer und Snowboardführer: der Text nennt dort kein Alter. -/
def mindestalterZulassung : Ausbildung → Option Nat
  | .diplomSchilehrer => some 20
  | .diplomSnowboardlehrer => some 20
  | .schiFuehrer => none
  | .snowboardFuehrer => none
  | _ => some 16

/-- Mindestalter für die Prüfung (Schlussteil der § 15, § 16, § 17 und § 18): nach dem 18. Geburtstag. -/
def mindestalterPruefung : Ausbildung → Option Nat
  | .landesschilehrer => some 18
  | .landessnowboardlehrer => some 18
  | .langlauflehrer => some 18
  | .alternativschilehrer => some 18
  | _ => none

/-- Ein Lebensjahr am Stichtag als Wertung (Regel des Grundlagenmoduls, siehe Kopf). -/
def lebensjahrVollendet (geb stichtag : AustrianLawLean.Grundlagen.Datum) (n : Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetNachAblauf geb stichtag n then ja
  else if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geb stichtag n then offen
  else nein

/-- Ein Mindestalter „vollendet haben“ (Zulassung): nach dem Grundlagenmodul ab Beginn des Geburtstags (§ 903 Satz 1 ABGB):
    `ja` ab dem Geburtstag, `nein` davor. -/
def lebensjahrErreicht (geb stichtag : AustrianLawLean.Grundlagen.Datum) (n : Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geb stichtag n then ja else nein

/-- Das Alter für die Zulassung als Wertung; `none`, wenn der Text für diese Ausbildung kein Alter nennt. -/
def altersZulassung (a : Ausbildung) (geb stichtag : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  (mindestalterZulassung a).map (fun n => lebensjahrErreicht geb stichtag n)

/-- Ärztliches Zeugnis „nicht älter als 3 Monate“ (§ 11 Abs 2, § 12 Abs 2). Lesart: gültig, solange der Antragstag nicht nach
    dem Tag liegt, an dem drei Monate nach der Ausstellung vollendet sind (`plusMonate`). -/
def zeugnisJung (ausgestellt antrag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le antrag (AustrianLawLean.Grundlagen.Datum.plusMonate ausgestellt 3) then ja else nein

/-- Die Angaben über den Antragsteller. Alle Felder sind Eingaben ohne Voreinstellung. -/
structure Antrag where
  /-- Geburtsdatum. -/
  geburt : AustrianLawLean.Grundlagen.Datum
  /-- Tag des Antrags. -/
  antrag : AustrianLawLean.Grundlagen.Datum
  /-- § 11 Abs 1 Z 1 und § 12 Abs 1 Z 1, § 15 Z 1: österreichische Staatsbürgerschaft oder EWR-Angehörige. -/
  staatsbuergerschaft : Wertung
  /-- Verlässlichkeit „unter Bedachtnahme auf ihr Vorleben“ (§ 11 Abs 1 Z 1). -/
  verlaesslich : Wertung
  /-- § 11 Abs 2: ärztliches Zeugnis vorhanden. -/
  zeugnisVorhanden : Wertung
  /-- § 11 Abs 2: Ausstellungsdatum des ärztlichen Zeugnisses. -/
  zeugnisAusgestellt : AustrianLawLean.Grundlagen.Datum
  /-- § 11 Abs 1 Z 3 und § 12 Abs 1 Z 3: gesundheitliche Eignung. -/
  gesundheit : Wertung
  /-- § 11 Abs 1 Z 4, § 12 Abs 1 Z 4: Prüfungszeugnis der Vorausbildung oder gleichwertiges (§§ 20, 21). -/
  vorausbildung : Wertung
  /-- § 19 Abs 7: Fertigkeiten in der Zulassungsprüfung des Wiener Schi- und Snowboardlehrerverbandes nachgewiesen (Eingabe). -/
  zulassungsPruefung : Wertung
  /-- § 13 Z 3 und § 14 Z 3: Kenntnisse der Alpinistik für die Tourenführung. -/
  alpinistik : Wertung
  /-- § 13 Z 4 und § 14 Z 4: ausreichende Alpinpraxis mit bestätigten Tourenberichten. -/
  alpinpraxis : Wertung

/-- §§ 11 bis 18: „dürfen nur Personen zugelassen werden“. Fehlt eine Voraussetzung, ist die Zulassung ausgeschlossen
    (`nein`); sind alle erfüllt, folgt daraus kein Anspruch (`offen`), ebenso bei ungeklärten Voraussetzungen. -/
def nurNotwendig (v : Wertung) : Wertung := if v = nein then nein else offen

/-- Die Voraussetzungen der Diplomschilehrer- oder Diplomsnowboardlehrer-Ausbildung (§ 11 Abs 1 und 2, § 12 Abs 1 und 2): 20
    Jahre (Mindestalter ab Beginn des Geburtstags), Staatsbürgerschaft, Verlässlichkeit, Zeugnis nicht älter als 3 Monate,
    gesundheitliche Eignung, Vorausbildung und die Zulassungsprüfung nach § 19 Abs 7. `ja` heißt: alle erfüllt. -/
def voraussetzungenDiplom (a : Antrag) : Wertung :=
  und (und (und (und (und (und a.staatsbuergerschaft a.verlaesslich)
    (lebensjahrErreicht a.geburt a.antrag 20))
    (und a.zeugnisVorhanden (zeugnisJung a.zeugnisAusgestellt a.antrag)))
    a.gesundheit) a.vorausbildung) a.zulassungsPruefung

/-- Zulassung zur Diplomausbildung: nie `ja` (§ 11 Abs 1, § 12 Abs 1: „nur“). -/
def zulassungDiplom (a : Antrag) : Wertung := nurNotwendig (voraussetzungenDiplom a)

/-- Die Voraussetzungen der Landesschilehrer-, Landessnowboard-, Langlauf- oder Alternativausbildung (§ 15 bis § 18):
    Staatsbürgerschaft, Verlässlichkeit, 16 Jahre und die Zulassungsprüfung nach § 19 Abs 7. -/
def voraussetzungenLandes (a : Antrag) : Wertung :=
  und (und (und a.staatsbuergerschaft a.verlaesslich) (lebensjahrErreicht a.geburt a.antrag 16)) a.zulassungsPruefung

/-- Zulassung zur Landes-, Langlauf- oder Alternativausbildung: nie `ja`. -/
def zulassungLandes (a : Antrag) : Wertung := nurNotwendig (voraussetzungenLandes a)

/-- Die Voraussetzungen der Schiführerausbildung (§ 13): Staatsbürgerschaft, Verlässlichkeit, Diplom, Alpinistik,
    Alpinpraxis, Zulassungsprüfung. Kein Alter. -/
def voraussetzungenFuehrer (a : Antrag) : Wertung :=
  und (und (und (und (und a.staatsbuergerschaft a.verlaesslich) a.vorausbildung) a.alpinistik) a.alpinpraxis) a.zulassungsPruefung

/-- Zulassung zur Schiführerausbildung: nie `ja`. -/
def zulassungFuehrer (a : Antrag) : Wertung := nurNotwendig (voraussetzungenFuehrer a)

/-- Aus den bloß notwendigen Voraussetzungen folgt nie ein Anspruch. -/
theorem zulassung_nie_ja (a : Antrag) : zulassungDiplom a ≠ ja ∧ zulassungLandes a ≠ ja ∧ zulassungFuehrer a ≠ ja := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [zulassungDiplom, zulassungLandes, zulassungFuehrer, nurNotwendig] <;> split <;> simp

/-- Beispiel (Ja): ein Antrag am Tag nach dem 20. Geburtstag, Zeugnis einen Monat alt, alle Eingaben festgestellt. -/
def musterAntrag : Antrag :=
  { geburt := ⟨2000, 3, 10⟩, antrag := ⟨2020, 3, 11⟩,
    staatsbuergerschaft := ja, verlaesslich := ja, zeugnisVorhanden := ja,
    zeugnisAusgestellt := ⟨2020, 2, 10⟩, gesundheit := ja, vorausbildung := ja,
    alpinistik := ja, alpinpraxis := ja, zulassungsPruefung := ja }

example : voraussetzungenDiplom musterAntrag = ja ∧ zulassungDiplom musterAntrag = offen := by decide

/-- Beispiel (Nein): ein Zeugnis, das am Antragstag vier Monate alt ist, gilt nicht mehr (`nein`), auch wenn alles andere offen ist. -/
example : zeugnisJung ⟨2020, 2, 10⟩ ⟨2020, 6, 11⟩ = nein := by decide

/-- Beispiel (Ja am Geburtstag): das Mindestalter „vollendet haben“ gilt ab Beginn des Geburtstags (Zivilrecht). -/
example : voraussetzungenDiplom { musterAntrag with antrag := ⟨2020, 3, 10⟩ } = ja := by decide

/-- Vor dem 20. Geburtstag ist die Zulassung ausgeschlossen. -/
example : zulassungDiplom { musterAntrag with antrag := ⟨2020, 3, 9⟩ } = nein := by decide

/-- 16 Jahre: am Geburtstag erfüllt, davor ausgeschlossen (§ 15 bis § 18 Z 2). -/
example : voraussetzungenLandes { musterAntrag with geburt := ⟨2004, 3, 11⟩, antrag := ⟨2020, 3, 11⟩ } = ja ∧
    zulassungLandes { musterAntrag with geburt := ⟨2004, 3, 12⟩, antrag := ⟨2020, 3, 11⟩ } = nein ∧
    zulassungLandes musterAntrag = offen := by decide

/-- Schiführer: ohne Alpinpraxis ausgeschlossen, mit allen Nachweisen nicht zugesprochen. -/
example : zulassungFuehrer { musterAntrag with alpinpraxis := nein } = nein ∧ voraussetzungenFuehrer musterAntrag = ja ∧
    zulassungFuehrer musterAntrag = offen := by decide

/-- Beispiel (Offen): ohne Zulassungsprüfung bleibt die Zulassung offen, auch am Tag nach dem Geburtstag. -/
example : zulassungDiplom { musterAntrag with zulassungsPruefung := offen } = offen := by decide

/-- Grenztag Zeugnis: ausgestellt am 1. März 2020, gilt am 1. Juni 2020 noch (`ja`), am 2. Juni nicht mehr (`nein`). -/
example : zeugnisJung ⟨2020, 3, 1⟩ ⟨2020, 6, 1⟩ = ja := by decide
example : zeugnisJung ⟨2020, 3, 1⟩ ⟨2020, 6, 2⟩ = nein := by decide

/-- Monatsende: ausgestellt am 31. August 2026 gilt am 30. November 2026 noch, am 1. Dezember nicht mehr (`plusMonate` klemmt). -/
example : zeugnisJung ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = ja := by decide
example : zeugnisJung ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = nein := by decide

/-- Beispiel: Der Schiführer braucht kein Alter; der Text nennt keines (`none`). -/
example : altersZulassung Ausbildung.schiFuehrer ⟨2000, 3, 10⟩ ⟨2020, 3, 11⟩ = none := by decide

/-- Beispiel: Das Landesschilehrer-Mindestalter 16 ist am Geburtstag erreicht (Zivilrecht). -/
example : altersZulassung Ausbildung.landesschilehrer ⟨2004, 3, 10⟩ ⟨2020, 3, 10⟩ = some ja := by decide

/-- Beispiel: Die Unterweisung ohne Ausbildung ist ein Verstoß (`ja`), wenn sie erwerbsmäßig ist und nicht ausgenommen. -/
example : verstossErwerb ja nein nein = ja := by decide

/-- Beispiel: Der Verein unterrichtet nur seine Mitglieder (§ 2 Z 5); kein Verstoß. -/
example : verstossErwerb nein ja nein = nein := by decide

end AustrianLawLean.WrUnterweisung.Lehrberechtigung

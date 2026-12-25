import AustrianLawLean.IO.ForderungenMitverpflichtete
import AustrianLawLean.IO.Pruefungsprozess
import AustrianLawLean.IO.Rechnungslegung
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Verteilung an die Insolvenzgläubiger (§§ 128, 129, 130, 131, 133, 134, 135 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 128 (`NOR40236967`), § 129 (`NOR40236968`), § 130 (`NOR40236969`), § 131 (`NOR40236970`), § 133 (`NOR40236972`), § 134 (`NOR40236973`), § 135 (`NOR40236974`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Klagefrist (§ 110) in `IO.Pruefungsprozess`, bedingte Forderungen (§ 16) in `IO.ForderungenMitverpflichtete`, Pfandgläubiger (§ 132) und Schlussverteilung (§§ 136 bis 138) in `IO.Schlussverteilung`.

* **§ 128 Abs 1 und 2:** Verteilt wird „erst nach der allgemeinen Prüfungstagsatzung“, dann „so oft“ genug Geld da ist.
* **§ 128 Abs 2a:** Wer schon im Ausland eine Quote bekommen hat, nimmt erst teil, „wenn die anderen Insolvenzgläubiger die gleiche Quote erlangt haben“.
* **§ 129:** In einfachen Fällen genehmigt das Gericht einen Vorschlag formlos; sonst legt der Verwalter einen „vom Gläubigerausschuß genehmigten Verteilungsentwurf“ vor.
* **§ 130:** Der Entwurf und die Quote werden öffentlich bekannt gemacht. Schuldner und Gläubiger können „binnen 14 Tagen ihre Erinnerungen“ anbringen.
* **§ 131:** Bei bestrittenen Forderungen wird der Anteil bei Gericht erlegt, aber nur, wenn die Klagefrist noch läuft oder rechtzeitig vor dem Antrag auf Verteilung geklagt wurde.
* **§ 133:** Auch bei Sicherstellungs-, Ausfall- und bedingten Forderungen wird der Betrag „bei Gericht“ erlegt.
* **§ 134:** Wer wegen verspäteter Anmeldung leer ausging, bekommt bei der nächsten Verteilung „einen Betrag voraus“, bis er gleichgestellt ist.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 128 0/0, § 129 0/2, § 130 2/11, § 131 0/8, § 133 0/4, § 134 0/2, § 135 0/0; VwGH und VfGH zur IO: je 0. Alle diese Rechtssätze sind gelesen; dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 104/18d, 8 Ob 84/18p, 5 Ob 356/87, 5 Ob 172/72, 8 Ob 21/90, 8 Ob 288/98f, OLG Innsbruck 1 R 161/26z.

* **OGH 8 Ob 104/18d, RS0132529** (2018): Der Schuldner ist zwingend zu verständigen. Schickt ihm nur der Verwalter den Entwurf, setzt das die 14 Tage nicht in Gang. Das Verfahren ist auch nachzuholen, wenn der Verwalter vorzeitig ausgezahlt hat.
* **OGH 5 Ob 356/87, RS0065197, RS0065206** (zur KO, zuletzt 1998 und 2018): Das Gericht muss den Entwurf »von Amts wegen prüfen«, auch ohne Erinnerungen. Die Genehmigung ist immer öffentlich bekannt zu machen.
* **OGH 8 Ob 84/18p, RS0112866** (zuletzt 2018): Läuft die Klagefrist noch, kann trotzdem verteilt werden; der Anteil wird sichergestellt.
* **OGH 5 Ob 172/72, RS0065187** (zur KO, 1972): Es kommt auf den Tag des Antrags auf Verteilung an, nicht auf den Tag der endgültigen Feststellung des Entwurfs.
* **OGH RS0065207** (zur KO, 1956): Eine verspätete Klage genügt, wenn sie spätestens an diesem Tag eingebracht wird, und zwar für den vollen Betrag.
* **OGH RS0065587** (zur KO, zuletzt 1982): Wer zu spät klagt, verliert nur den Vorausbetrag; an der nächsten Verteilung nimmt er wie die anderen teil.
* **OGH RS0064161** (zur KO, zuletzt 1974): Der Erlag für bedingte Forderungen ist zur gleichen Zeit und in den gleichen Raten vorzunehmen wie die Auszahlung an die anderen.
* **OGH 8 Ob 21/90, RS0065203** (zur KO, 1990): Über Erinnerungen muss das Gericht verhandeln; sie nur vorzulesen genügt nicht.
* **OLG Innsbruck 1 R 161/26z** (2026): Insolvenzgläubiger können die Genehmigung auch ohne vorherige Erinnerungen bekämpfen. Ein Pfandgläubiger, der nicht zugleich Insolvenzgläubiger ist, kann es nicht. Der Erlös seiner Pfandsache wird gesondert verteilt.

**Materialien** (Auslegungshilfe): ErläutRV 734 BlgNR XX. GP: Auch Massegläubiger dürfen seither Erinnerungen erheben, damit ‚Rechtsmittel, die das Verfahren verzögern und die Konkursaufhebung verhindern, vermieden‘ werden. Davor konnten sie nur Rekurs erheben (8 Ob 288/98f).

## Befunde

* **Eine Quote aus dem Ausland wird angerechnet** (`io_auslandsquote`): Zuerst holen die anderen auf, dann wird gleichmäßig verteilt.
* **Bestritten heißt nicht verloren** (`io_verteilung_bestritten`): Der Anteil liegt bei Gericht, bis entschieden ist.
* **Spät angemeldet, später nachgeholt** (`io_verteilung_nachholen`), solange noch etwas verteilt wird.

## Auslegung

* **14 Tage** (§ 130 Abs 1): ab der Verständigung, mit der Verschiebung nach § 126 Abs 2 ZPO (§ 252 IO). Ohne Verständigung läuft die Frist gegen den Schuldner nicht.
* **Auslandsquote:** Das Modell rechnet die gemeinsame Quote aus, die mit dem Geld im Inland erreichbar ist. Wer im Ausland schon mehr hat, bekommt nichts, muss nach § 128 Abs 2a aber auch nichts zurückzahlen. Beträge sind auf Cent abgerundet.
* **Insolvenzverfahren in einem anderen Mitgliedstaat der EU:** Dort gilt Art 23 Abs 2 EuInsVO 2015 unmittelbar. Er vergleicht nur Gläubiger desselben Ranges oder derselben Gruppe. Das Ergebnis ist dasselbe, wenn die Liste nur Gläubiger eines Ranges enthält; davon geht `mitVorherigerQuote` aus.
* **Nachrangige Forderungen** (§ 131 Abs 2): Sie kommen erst dran, wenn der volle Betrag der bestrittenen vorrangigen Forderung erlegt ist.

## Zeitlicher Bereich

* Für Verfahren ab 1. Juli 2010 gilt die IO (§ 273 Abs 1, `NOR40118062`); inhaltlich änderte sich dabei an diesen Paragraphen nichts. § 128 Abs 2a (`mitVorherigerQuote`) steht erst seit 1. Juli 2003 im Gesetz (`NOR40041857`). Massegläubiger können Erinnerungen (`erinnern`) erst seit der Fassung vom 1. Oktober 1997 anbringen (`NOR12039514`, davor `NOR12023372`). Die Funktionen kennen diese Stichtage nicht.

**Frühjahr 2020:** Die 14 Tage für die Erinnerung rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Der Inhalt des Verteilungsentwurfs (§ 129 Abs 3), das Verfahren bei Masseunzulänglichkeit (`IO.Masseunzulaenglichkeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128 bis 131, 133 bis 135 IO (Verteilung an die Insolvenzgläubiger, Auslandsquote, Verteilungsentwurf, Erinnerungen, bestrittene und bedingte Forderungen, nachträgliche Gleichstellung), OGH 8 Ob 104/18d, 8 Ob 84/18p, 5 Ob 356/87 | `io_verteilung_beginn`, `io_auslandsquote`, `io_verteilung_weg`, `io_verteilung_erinnerung`, `io_verteilung_genehmigung`, `io_verteilung_bestritten`, `io_verteilung_nachrang`, `io_verteilung_erlag`, `io_verteilung_nachholen`

namespace AustrianLawLean.IO.Verteilung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.ForderungenMitverpflichtete (Bedingung hoechstesBegehren)
open AustrianLawLean.IO.Pruefungsprozess (beiVerteilung verteilungMitTitel)
open AustrianLawLean.IO.Rechnungslegung (Erledigung erledigung verstaendigen)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wann und wie viel (§ 128) -/

/-- § 128 Abs 1 und 2: Muss jetzt an die Insolvenzgläubiger verteilt werden? `pruefung`: Tag der allgemeinen Prüfungstagsatzung. `genugGeld`: Ein hinreichendes Massevermögen ist da. Am Tag der Tagsatzung selbst kommt es auf die Uhrzeit an: `offen`.
    * @key p128/abs1
    * @key p128/abs2
    * @nicht-modelliert p128/abs3: Anhörung des Ausschusses und Zustimmung des Gerichts. -/
def verteilen (pruefung tag : Datum) (genugGeld : Wertung) : Ausgang :=
  if Datum.lt tag pruefung then .ausgeschlossen else folgeWenn (genugGeld.und (if tag = pruefung then .offen else .ja))

/-- Vor der Prüfung der Forderungen fließt nichts. -/
theorem io_verteilung_beginn : verteilen ⟨2027, 6, 10⟩ ⟨2027, 6, 9⟩ .ja = .ausgeschlossen ∧ verteilen ⟨2027, 6, 10⟩ ⟨2027, 6, 11⟩ .ja = .besteht ∧ verteilen ⟨2027, 6, 10⟩ ⟨2027, 6, 11⟩ .nein = .nichtGeregelt ∧ verteilen ⟨2027, 6, 10⟩ ⟨2027, 6, 10⟩ .ja = .offen := by
  decide

/-- Ein Insolvenzgläubiger, der schon etwas bekommen hat, in Cent. -/
structure Teilnehmer where
  /-- Seine Forderung. -/
  forderung : Nat
  /-- Was er schon bekommen hat, etwa im Ausland. -/
  erhalten : Nat
  deriving DecidableEq, Repr

/-- Die gemeinsame Quote als Bruch (Zähler, Nenner), wenn `masse` und alles bisher Erhaltene auf diese Gläubiger verteilt würde. Alle haben denselben Rang. -/
def gemeinsameQuote (masse : Nat) (l : List Teilnehmer) : Nat × Nat := (masse + (l.map (·.erhalten)).sum, (l.map (·.forderung)).sum)

/-- Lässt weg, wer schon mehr hat als die gemeinsame Quote. -/
def ohneVoraus (masse : Nat) (l : List Teilnehmer) : List Teilnehmer :=
  let q := gemeinsameQuote masse l
  l.filter fun t => decide (t.erhalten * q.2 ≤ q.1 * t.forderung)

/-- § 128 Abs 2a: Was jeder aus der Masse bekommt, in Cent: so viel, bis alle bei der gemeinsamen Quote stehen, höchstens die Forderung.
    * @key p128/abs2a -/
def mitVorherigerQuote (masse : Nat) (l : List Teilnehmer) : List Nat :=
  let q := gemeinsameQuote masse (Nat.repeat (ohneVoraus masse) l.length l)
  l.map fun t => min (t.forderung * q.1 / q.2) t.forderung - t.erhalten

/-- Zwei Forderungen über je 1.000 Euro, der erste Gläubiger hat im Ausland schon 100 Euro bekommen. Bei 300 Euro Masse bekommt er 100 und der andere 200 Euro. Bei 50 Euro Masse geht alles an den anderen. -/
theorem io_auslandsquote :
    mitVorherigerQuote 30000 [⟨100000, 10000⟩, ⟨100000, 0⟩] = [10000, 20000] ∧ mitVorherigerQuote 5000 [⟨100000, 10000⟩, ⟨100000, 0⟩] = [0, 5000] ∧ mitVorherigerQuote 10000 [⟨100000, 10000⟩, ⟨100000, 0⟩] = [0, 10000] ∧ mitVorherigerQuote 30000 [⟨100000, 0⟩, ⟨200000, 0⟩] = [10000, 20000] ∧ mitVorherigerQuote 500000 [⟨100000, 10000⟩, ⟨100000, 0⟩] = [90000, 100000] ∧ mitVorherigerQuote 6000 [⟨100000, 50000⟩, ⟨100000, 10000⟩, ⟨100000, 0⟩] = [0, 0, 6000] := by
  decide

/-! ## Entwurf und Erinnerungen (§§ 129, 130) -/

/-- Wie die Verteilung genehmigt wird. -/
inductive Weg where
  /-- Formlos, ohne vorherige Verständigung der Gläubiger. -/
  | formlos
  /-- Mit einem Verteilungsentwurf. -/
  | entwurf
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 129 Abs 1 und 2, § 136 Abs 2: `einfach`: Der Fall ist einfach. `ausfall`: Ein Gläubiger nimmt nur mit dem Ausfall teil. `bedenken`: Das Gericht hat Bedenken. `schlussverteilung`: Es ist die Schlussverteilung.
    * @key p129/abs1
    * @key p129/abs2
    * @nicht-modelliert p129/abs3: Inhalt des Entwurfs. -/
def weg (einfach : Wertung) (ausfall bedenken schlussverteilung : Bool) : Weg := if ausfall || bedenken || schlussverteilung then .entwurf else match einfach with
  | .ja => .formlos
  | .nein => .entwurf
  | .offen => .offen

/-- Die Schlussverteilung braucht immer einen Entwurf. -/
theorem io_verteilung_weg : weg .ja false false false = .formlos ∧ weg .ja false false true = .entwurf ∧ weg .ja false true false = .entwurf ∧ weg .ja true false false = .entwurf ∧ weg .nein false false false = .entwurf ∧ weg .offen false false false = .offen := by
  decide

/-- Wer sich gegen den Entwurf wendet. -/
inductive Einwender where
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Insolvenzgläubiger. -/
  | insolvenzglaeubiger
  /-- Ein Massegläubiger. -/
  | masseglaeubiger
  /-- Ein Pfandgläubiger, der weder Insolvenz- noch Massegläubiger ist. -/
  | nurPfandglaeubiger
  deriving DecidableEq, Repr

/-- § 130 Abs 1: Ist seine Erinnerung zulässig und rechtzeitig? `verstaendigt`: Tag, an dem ihn das Gericht verständigt hat; `none`: Die Frist läuft noch nicht.
    * @key p130/abs1/satz1
    * @nicht-modelliert p130/abs1/satz2: Bekanntgabe der Tagsatzung. -/
def erinnern (e : Einwender) (verstaendigt : Option Datum) (tag : Datum) : Ausgang :=
  if e = .nurPfandglaeubiger then .ausgeschlossen else befugnis (Wertung.ofBool (verstaendigt.all fun v => decide (tag.toTag ≤ tagesfristEnde (argKalender .offen) v.toTag 14)))

/-- Verständigt am 1. Juni 2027: bis 15. Juni. Vom Gericht nie verständigt: Es ist noch nicht zu spät. -/
theorem io_verteilung_erinnerung :
    erinnern .schuldner (some ⟨2027, 6, 1⟩) ⟨2027, 6, 15⟩ = .besteht ∧ erinnern .schuldner (some ⟨2027, 6, 1⟩) ⟨2027, 6, 16⟩ = .ausgeschlossen ∧ erinnern .schuldner none ⟨2027, 9, 1⟩ = .besteht ∧ erinnern .masseglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 10⟩ = .besteht ∧ erinnern .insolvenzglaeubiger (some ⟨2027, 6, 5⟩) ⟨2027, 6, 21⟩ = .besteht ∧ erinnern .nurPfandglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = .ausgeschlossen := by
  decide +kernel

/-- § 130 Abs 2 und 3: Wie das Gericht entscheidet. Zurückgezogene Erinnerungen zählen nicht. Dieselbe Regel wie bei der Rechnung.
    * @key p130/abs2
    * @key p130/abs3 -/
def entwurfErledigen (bedenken : Wertung) (vorgebracht zurueckgezogen : Nat) : Erledigung := erledigung bedenken (decide (zurueckgezogen < vorgebracht))

/-- § 130 Abs 4 Satz 2 und 3: Einzelne Verständigung der Gläubiger wie bei der Rechnung.
    * @nicht-modelliert p130/abs4/satz1: Öffentliche Bekanntmachung und Zustellung.
    * @key p130/abs4/satz2
    * @key p130/abs4/satz3
    * @nicht-modelliert p130/abs5: Erlag strittiger Beträge bis zur Rechtskraft. -/
def glaeubigerVerstaendigen (erfolg eigeneVerworfen : Bool) : Ausgang := verstaendigen erfolg eigeneVerworfen

/-- Auch ohne Erinnerungen genehmigt das Gericht nicht, wenn es selbst Bedenken hat. -/
theorem io_verteilung_genehmigung :
    entwurfErledigen .nein 0 0 = .genehmigen ∧ entwurfErledigen .nein 2 2 = .genehmigen ∧ entwurfErledigen .nein 2 1 = .nachErhebungen ∧ entwurfErledigen .ja 0 0 = .nachErhebungen ∧ glaeubigerVerstaendigen false false = .ausgeschlossen ∧ glaeubigerVerstaendigen false true = .besteht := by
  decide

/-! ## Bestrittene Forderungen (§ 131) -/

/-- Eine bestrittene Forderung bei der Verteilung. -/
structure Bestritten where
  /-- Sie ist vollstreckbar; dann muss der Bestreitende klagen, sonst der Gläubiger. -/
  vollstreckbar : Bool
  /-- Letzter Tag der Klagefrist. -/
  frist : Datum
  /-- Tag der Klage. -/
  klage : Option Datum
  deriving DecidableEq, Repr

/-- § 131 Abs 1, 3 und 4: Was mit dem Anteil `anteilCent` geschieht: (ausgezahlt, bei Gericht erlegt), in Cent. `antrag`: Tag des Antrags auf Verteilung. `none`: noch nicht geklärt.
    * @key p131/abs1
    * @key p131/abs3
    * @key p131/abs4 -/
def anteilBestritten (b : Bestritten) (antrag : Datum) (anteilCent : Nat) : Option (Nat × Nat) :=
  match (if b.vollstreckbar then verteilungMitTitel else beiVerteilung) b.frist b.klage antrag with
  | .sicherstellen => some (0, anteilCent)
  | .nichtBeruecksichtigt => some (0, 0)
  | .wieUnbestritten => some (anteilCent, 0)
  | .offen => none

/-- Klagefrist bis 10. Juni 2027, Antrag auf Verteilung am 1. September. -/
theorem io_verteilung_bestritten :
    let b : Bestritten := ⟨false, ⟨2027, 6, 10⟩, none⟩
    anteilBestritten b ⟨2027, 9, 1⟩ 50000 = some (0, 0) ∧ anteilBestritten b ⟨2027, 6, 10⟩ 50000 = some (0, 50000) ∧ anteilBestritten { b with klage := some ⟨2027, 9, 1⟩ } ⟨2027, 9, 1⟩ 50000 = some (0, 50000) ∧ anteilBestritten { b with vollstreckbar := true } ⟨2027, 9, 1⟩ 50000 = some (50000, 0) ∧ anteilBestritten { b with vollstreckbar := true, klage := some ⟨2027, 6, 5⟩ } ⟨2027, 9, 1⟩ 50000 = some (0, 50000) ∧ anteilBestritten { b with vollstreckbar := true } ⟨2027, 6, 1⟩ 50000 = none := by
  decide

/-- § 131 Abs 2: Können nachrangige Forderungen schon bedient werden? In Cent.
    * @key p131/abs2 -/
def nachrangigeBedienen (bestrittenVoll erlegt : Nat) : Ausgang := if bestrittenVoll ≤ erlegt then .besteht else .ausgeschlossen

/-- Erst wenn 10.000 Euro ganz erlegt sind. -/
theorem io_verteilung_nachrang : nachrangigeBedienen 1000000 1000000 = .besteht ∧ nachrangigeBedienen 1000000 999999 = .ausgeschlossen := by
  decide

/-! ## Erlag, Nachholen, Nachweis (§§ 133, 134, 135) -/

/-- Eine Forderung, deren Betrag vielleicht nicht ausgezahlt wird. -/
inductive Sonderfall where
  /-- Bestritten. -/
  | bestritten
  /-- Nur auf Sicherheitsleistung gerichtet. -/
  | nurSicherheit
  /-- Nach § 132 Abs 4 nur mit dem Ausfall zu berücksichtigen. -/
  | nurAusfall
  /-- Bedingt. `leistetSicherheit`: Der Gläubiger leistet Sicherheit. -/
  | bedingt (b : Bedingung) (leistetSicherheit : Bool)
  /-- Keiner dieser Fälle. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 133: Muss der Verwalter den Betrag bei Gericht erlegen, statt ihn auszuzahlen? Für bedingte Forderungen dieselbe Regel wie in § 16.
    * @key p133/abs1
    * @key p133/abs2
    * @nicht-modelliert p135/t1/satz1: Der Verwalter weist dem Gericht den Vollzug nach. -/
def erlegen : Sonderfall → Bool
  | .bestritten | .nurSicherheit | .nurAusfall => true
  | .bedingt b s => hoechstesBegehren b s = .sicherstellung
  | .keiner => false

/-- Nur bei auflösender Bedingung und Sicherheit wird ausgezahlt. -/
theorem io_verteilung_erlag :
    erlegen .bestritten = true ∧ erlegen .nurSicherheit = true ∧ erlegen .nurAusfall = true ∧ erlegen (.bedingt .aufloesend true) = false ∧ erlegen (.bedingt .aufloesend false) = true ∧ erlegen (.bedingt .aufschiebend true) = true ∧ erlegen .keiner = false := by
  decide

/-- § 134: Der Vorausbetrag bei der folgenden Verteilung in Cent. Die anderen haben auf `andereForderung` schon `andereErhalten` bekommen. `verspaeteteKlage`: Er ging nur wegen zu später Klage leer aus.
    * @key p134/abs1
    * @key p134/abs2 -/
def vorausCent (forderung andereForderung andereErhalten : Nat) (verspaeteteKlage : Bool) : Nat := if verspaeteteKlage then 0 else forderung * andereErhalten / andereForderung

/-- Die anderen haben 5 % bekommen: Auf 10.000 Euro gibt es 500 Euro voraus. -/
theorem io_verteilung_nachholen : vorausCent 1000000 10000000 500000 false = 50000 ∧ vorausCent 1000000 10000000 500000 true = 0 := by
  decide

end AustrianLawLean.IO.Verteilung

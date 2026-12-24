import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.IO.Sanierung
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Antrag auf einen Sanierungsplan und Vorprüfung durch das Gericht (§§ 140, 141, 142 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 140 (`NOR40117962`), § 141 (`NOR40117963`), § 142 (`NOR40117964`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Quote in Promille, Flucht, fehlendes Vermögensverzeichnis und juristische Personen (§ 141 Abs 1 bis 3) in `IO.Sanierung` (`angebotZulaessig`, `antragUnzulaessig`), Ersatz für den Gläubigerausschuss (§ 90) in `IO.Glaeubigerausschuss`, Zustimmung der Gesellschafter oder Erben (§ 164, `NOR40117997`).

* **§ 140 Abs 1:** Der Schuldner kann den Sanierungsplan mit dem Eröffnungsantrag „oder danach bis zur Aufhebung des Insolvenzverfahrens“ beantragen. Er muss angeben, „in welcher Weise die Gläubiger befriedigt oder sichergestellt werden sollen“.
* **§ 140 Abs 2:** Weist das Gericht den Antrag nicht zurück, kann es nach Einvernehmung von Verwalter und Ausschuss anordnen, „dass mit der Verwertung der Insolvenzmasse bis zur Beschlussfassung durch die Gläubigerversammlung innegehalten wird“.
* **§ 141 Abs 1:** Die Quote ist „innerhalb von längstens zwei Jahren vom Tag der Annahme des Sanierungsplans zu zahlen“, bei natürlichen Personen ohne Unternehmen in höchstens fünf Jahren.
* **§ 141 Abs 2 Z 2 und 6:** Unzulässig ist der Antrag nach einer Verurteilung „wegen betrügerischer Krida“ und wenn die Erfüllung „offensichtlich nicht möglich sein wird“.
* **§ 142:** Das Gericht kann den Antrag in drei Fällen zurückweisen: früheres Verfahren in den letzten fünf Jahren, kein „hinreichenden Überblick“ über das Vermögen, ein schon gescheiterter Plan.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 140 0/6, § 141 3/5, § 142 2/1; VwGH und VfGH zur IO: je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet, der Plan hieß dort Zwangsausgleich. Im Volltext gelesen: 8 Ob 123/11p, 8 Ob 10/22m, 8 Ob 327/99t, 8 Ob 70/11v, 8 Ob 75/24y, OLG Wien 6 R 161/24a, 6 R 176/24g, 6 R 199/26t, 6 R 221/26b (alle vier zu § 141 Abs 2 Z 6).

* **OGH 8 Ob 123/11p, RS0127558** (2011): § 142 Z 3 erster Fall meint, dass »ein früherer Sanierungsplan von den Gläubigern bereits abgelehnt wurde«. Für den dritten Fall verlangt sie beiläufig »einen rechtskräftigen Versagungsbeschluss«. Maßstab sind die »gemeinsamen Interessen der Gläubiger«; das Gericht hat einen »(gebundener) Ermessensspielraum«. Die Gründe des § 154 gelten in der Vorprüfung nicht.
* **OGH 8 Ob 10/22m, RS0134010** (2022): Zwischen der Krida und der jetzigen Insolvenz muss ein »(wirtschaftlicher) Zusammenhang« bestehen.
* **OGH 8 Ob 327/99t, RS0113705, RS0113712** (zur KO, 2000): Für juristische Personen stellen die vertretungsbefugten Organe den Antrag; dürfen sie nach der Satzung nur gemeinsam vertreten, müssen sie ihn gemeinsam stellen. Ob sie intern zugestimmt bekommen haben, ist »belanglos«. Das Gericht darf eine Verbesserung auftragen.
* **OLG Wien 6 R 161/24a, 6 R 176/24g, RW0001112** (2024), **6 R 199/26t** und **6 R 221/26b** (2026): Der Antrag muss auch sagen, woher das Geld kommen soll. Eine Bescheinigung ist nicht nötig. Dass die Erfüllung bloß überwiegend unwahrscheinlich ist, macht den Antrag nicht unzulässig; »muss von der offensichtlichen Unerfüllbarkeit« ausgegangen werden, wenn die Quote auch bei günstigster Betrachtung nicht darstellbar ist.
* **OGH RS0127774** (8 Ob 70/11v, 8 Ob 75/24y): Hebt die zweite Instanz die Zurückweisung auf, können der Verwalter und einzelne Gläubiger nicht zum OGH.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Die ganze Quote, nicht nur die Mindestquote, muss innerhalb der Höchstfrist gezahlt werden.

## Befunde

* **Das Gericht darf einen zweiten Versuch ablehnen, muss aber nicht** (`io_plan_vorpruefung`): Es kommt darauf an, was allen Gläubigern gemeinsam nützt.
* **Zweifel an der Erfüllung genügen nicht** (`io_plan_unerfuellbar`): Unzulässig ist der Plan erst, wenn praktisch feststeht, dass er scheitert.
* **Eine alte Verurteilung schadet nur bei Zusammenhang** (`io_plan_krida`).

## Auslegung

* **„in den letzten fünf Jahren“** (§ 142 Z 1): Das Gesetz sagt nicht, von welchem Tag zurückgerechnet wird. Das Modell rechnet vom Antrag und von der Entscheidung; gehen die Antworten auseinander, ist es offen (`inFuenfJahren`).
* **Zahlungsfrist** (§ 141 Abs 1): Gerechnet ab dem Tag der Annahme; der gleiche Kalendertag zwei oder fünf Jahre später zählt noch, und wenn er auf einen Samstag, Sonntag oder Feiertag fällt, der nächste Werktag (`Grundlagen.Fristende`).
* **Verurteilung am selben Tag** (§ 141 Abs 2 Z 2): Das Gesetz verlangt sie „nach Eintritt der Zahlungsunfähigkeit“. Fällt beides auf einen Tag, ist es `offen`.
* **Gemeinsames Interesse** bei § 142 Z 1 und 2: 8 Ob 123/11p betraf nur Z 3. Die Begründung stützt sich allgemein auf das Ermessen nach § 142; das Modell nimmt den Maßstab daher für alle drei Fälle.
* **Als zurückgezogen geltender Antrag** (§ 145 Abs 3): Er ist im Modell ein zurückgezogener.

## Spannungen

### Verurteilung wegen betrügerischer Krida schadet nur bei Zusammenhang
**Art:** Einschränkung

**Wortlaut:** § 141 Abs 2 Z 2 (`NOR40117963`): „wenn der Schuldner nach Eintritt der Zahlungsunfähigkeit wegen betrügerischer Krida rechtskräftig verurteilt worden ist“.

**Rechtsprechung:** OGH 8 Ob 10/22m, RS0134010 (2022): Es »ist ein (wirtschaftlicher) Zusammenhang zwischen den der strafgerichtlichen Verurteilung des Schuldners wegen betrügerischer Krida zugrundeliegenden Handlungen und dem zur Insolvenzeröffnung führenden Vermögensfall zu verlangen«.

**Modell:** `kridaHindert` folgt der Entscheidung (`io_plan_krida`).

### Der Antrag muss auch die Finanzierung erklären
**Art:** Ergänzung

**Wortlaut:** § 140 Abs 1 (`NOR40117962`): „Im Antrag ist anzugeben, in welcher Weise die Gläubiger befriedigt oder sichergestellt werden sollen.“

**Rechtsprechung:** OLG Wien 6 R 221/26b (2026): Aus dieser Stelle »folgt neben der Notwendigkeit eines Sanierungsplanvorschlags auch das Erfordernis von Angaben über die Finanzierung der Erfüllung des Sanierungsplans«.

**Modell:** `angabenGenuegen` folgt der Entscheidung (`io_plan_angaben`).

## Zeitlicher Bereich

* §§ 140 bis 142 gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 bei Gericht eingelangt ist (§ 273 Abs 5, `NOR40118062`; `neuesRecht`). Für ältere Anträge galt die KO mit dem Zwangsausgleich (§ 140 `NOR12039517`, § 141 `NOR40045385`, § 142 `NOR12023384`). Die übrigen Funktionen kennen diesen Stichtag nicht.
* § 142 Z 2 in der alten Fassung (Ausgleichsverfahren in den letzten fünf Jahren) gilt daneben für alle Verfahren weiter, „die vor dem 1. Juli 2015 eröffnet werden“ (§ 273 Abs 5 Satz 2; `alteZiffer2`, `zurueckweisungsgrund`).

## Nicht modelliert

* Missbrauch und Verschleppung (§ 141 Abs 2 Z 5) nur als Eingabe in `IO.Sanierung`; Zustimmung der unbeschränkt haftenden Gesellschafter oder der Erben (§ 164 Abs 1); Rechtsmittel im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 140, 141, 142 IO (Antrag, Zahlungsfrist, Verurteilung, Unerfüllbarkeit, Vorprüfung), OGH 8 Ob 123/11p, 8 Ob 10/22m, OLG Wien 6 R 221/26b | `io_plan_stichtag`, `io_plan_antragsteller`, `io_plan_angaben`, `io_plan_innehalten`, `io_plan_zahlungsfrist`, `io_plan_zahlungsfrist_monate`, `io_plan_krida`, `io_plan_unerfuellbar`, `io_plan_fuenf_jahre`, `io_plan_vorpruefung`, `io_plan_alter_ausgleich`, `io_plan_zurueckweisen`

namespace AustrianLawLean.IO.SanierungsplanAntrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)

/-! ## Der Antrag (§ 140) -/

/-- § 273 Abs 5: Gilt für diesen Antrag das Recht seit dem IRÄG 2010? `eingelangt`: Tag, an dem der Antrag bei Gericht eingelangt ist. -/
def neuesRecht (eingelangt : Datum) : Bool := Datum.lt ⟨2010, 6, 30⟩ eingelangt

/-- Beide Grenztage. -/
theorem io_plan_stichtag : neuesRecht ⟨2010, 6, 30⟩ = false ∧ neuesRecht ⟨2010, 7, 1⟩ = true := by
  decide

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Der Schuldner selbst, eine natürliche Person. -/
  | schuldner
  /-- Wer für eine juristische Person handelt. `vertretungsbefugt`: Es handeln so viele Organmitglieder gemeinsam, wie es die Satzung für die Vertretung verlangt. `internGenehmigt`: Ein intern nötiger Beschluss liegt vor. -/
  | organ (vertretungsbefugt internGenehmigt : Bool)
  /-- Ein Gläubiger oder der Insolvenzverwalter. -/
  | andere
  deriving DecidableEq, Repr

/-- § 140 Abs 1 Satz 1 mit 8 Ob 327/99t: Kann er an diesem Tag einen Sanierungsplan beantragen? `aufgehoben`: Tag, an dem das Verfahren rechtskräftig aufgehoben ist.
    * @key p140/abs1/satz1 -/
def beantragen (aufgehoben : Option Datum) (tag : Datum) (a : Antragsteller) : Ausgang :=
  if aufgehoben.any (Datum.le · tag) then .ausgeschlossen
  else match a with
    | .schuldner | .organ true _ => .besteht
    | .organ false _ | .andere => .ausgeschlossen

/-- Der Geschäftsführer kann es auch ohne Beschluss der Gesellschafter, ein Gläubiger nie. Nach der Aufhebung ist es zu spät. -/
theorem io_plan_antragsteller :
    let b := beantragen (some ⟨2027, 9, 1⟩)
    b ⟨2027, 8, 31⟩ .schuldner = .besteht ∧ b ⟨2027, 9, 1⟩ .schuldner = .ausgeschlossen ∧ beantragen none ⟨2027, 9, 1⟩ .schuldner = .besteht ∧ b ⟨2027, 8, 31⟩ (.organ true false) = .besteht ∧ b ⟨2027, 8, 31⟩ (.organ true true) = .besteht ∧ b ⟨2027, 8, 31⟩ (.organ false true) = .ausgeschlossen ∧ b ⟨2027, 8, 31⟩ .andere = .ausgeschlossen := by
  decide

/-- Was mit einem Antrag geschieht, dem Angaben fehlen. -/
inductive BeiAngaben where
  /-- Die Angaben genügen. -/
  | genuegt
  /-- Das Gericht kann eine Verbesserung auftragen. -/
  | verbessern
  /-- Dafür ist es nach der Abstimmung zu spät. -/
  | zuSpaet
  deriving DecidableEq, Repr

/-- § 140 Abs 1 Satz 2 mit OLG Wien 6 R 221/26b und 6 R 161/24a, 8 Ob 327/99t: Genügen die Angaben? `befriedigung`: Der Antrag sagt, wie die Gläubiger bezahlt oder sichergestellt werden. `finanzierung`: Er sagt, woher das Geld kommt; belegen muss er es nicht. `abgestimmt`: Die Gläubiger haben schon abgestimmt.
    * @key p140/abs1/satz2 -/
def angabenGenuegen (befriedigung finanzierung abgestimmt : Bool) : BeiAngaben :=
  if befriedigung && finanzierung then .genuegt else if abgestimmt then .zuSpaet else .verbessern

/-- 100 Prozent in zwei Jahren anzubieten, ohne ein Wort zum Geld, genügt nicht. -/
theorem io_plan_angaben : angabenGenuegen true true false = .genuegt ∧ angabenGenuegen true true true = .genuegt ∧ angabenGenuegen true false false = .verbessern ∧ angabenGenuegen false true false = .verbessern ∧ angabenGenuegen true false true = .zuSpaet := by
  decide

/-- § 140 Abs 2 mit § 90: Kann das Gericht den Verkauf der Masse vorläufig stoppen? `zurueckgewiesen`: Der Antrag wurde als unzulässig zurückgewiesen. `verwalterGehoert`: Der Verwalter wurde einvernommen. `ausschussGehoert`: ob der Gläubigerausschuss einvernommen wurde; `none`, wenn es keinen gibt, dann tritt das Gericht an seine Stelle.
    * @key p140/abs2 -/
def innehalten (zurueckgewiesen verwalterGehoert : Bool) (ausschussGehoert : Option Bool) : Ausgang :=
  if zurueckgewiesen then .nichtGeregelt else if verwalterGehoert && ausschussOderGericht ausschussGehoert true then .besteht else .ausgeschlossen

/-- Erst fragen, dann stoppen. -/
theorem io_plan_innehalten : innehalten false true (some true) = .besteht ∧ innehalten false true none = .besteht ∧ innehalten false true (some false) = .ausgeschlossen ∧ innehalten false false (some true) = .ausgeschlossen ∧ innehalten true true (some true) = .nichtGeregelt := by
  decide

/-! ## Unzulässige Pläne (§ 141) -/

/-- § 141 Abs 1: Liegt die letzte Zahlung noch in der erlaubten Zeit? `annahme`: Tag, an dem die Gläubiger den Plan annehmen. `privat`: Der Schuldner ist eine natürliche Person, die kein Unternehmen betreibt.
    * @key p141/abs1/satz1
    * @key p141/abs1/satz3
    * @nicht-modelliert p141/abs1/satz2: Mindestquote, siehe `IO.Sanierung.angebotZulaessig`.
    * @nicht-modelliert p141/abs3: Juristische Personen, siehe `IO.Sanierung.antragUnzulaessig`. -/
def inDerZahlungsfrist (annahme letzteZahlung : Datum) (privat : Bool) : Wertung := (Fristfunktion.zivilrecht.ende (argKalender .offen) (annahme.plusJahre (if privat then 5 else 2)).toTag).rechtzeitig letzteZahlung.toTag

/-- Angenommen am 10. März 2027: Private zahlen bis 10. März 2032. Bei Firmen ist der 10. März 2029 ein Samstag, es geht also noch bis Montag, 12. März. Angenommen am 11. März 2027: Der 11. März 2029 ist ein Sonntag, das Ende ist auch der 12. Angenommen am 30. März 2027, zwei Jahre später ist Karfreitag: Für den Dienstag nach Ostern ist es offen. -/
theorem io_plan_zahlungsfrist :
    let z := inDerZahlungsfrist ⟨2027, 3, 10⟩
    z ⟨2029, 3, 12⟩ false = .ja ∧ z ⟨2029, 3, 13⟩ false = .nein ∧ z ⟨2032, 3, 10⟩ true = .ja ∧ z ⟨2032, 3, 11⟩ true = .nein ∧ inDerZahlungsfrist ⟨2027, 3, 11⟩ ⟨2029, 3, 12⟩ false = .ja ∧ inDerZahlungsfrist ⟨2027, 3, 30⟩ ⟨2029, 3, 30⟩ false = .ja ∧ inDerZahlungsfrist ⟨2027, 3, 30⟩ ⟨2029, 4, 3⟩ false = .offen := by
  decide +kernel

/-- Dieselben Grenzen wie in `IO.Sanierung.angebotZulaessig`, das in Monaten rechnet: 24 Monate für alle, 60 für Private. -/
theorem io_plan_zahlungsfrist_monate :
    let gleich := fun (monate : Nat) (privat : Bool) => inDerZahlungsfrist ⟨2027, 3, 10⟩ ((⟨2027, 3, 10⟩ : Datum).plusMonate monate) privat = Wertung.ofBool (Sanierung.angebotZulaessig ⟨200, monate, privat⟩)
    gleich 24 false ∧ gleich 25 false ∧ gleich 25 true ∧ gleich 60 true ∧ gleich 61 true := by
  decide +kernel

/-- § 141 Abs 2 Z 2 mit 8 Ob 10/22m: Hindert eine rechtskräftige Verurteilung wegen betrügerischer Krida den Plan? `zahlungsunfaehig`: Tag, an dem der Schuldner zahlungsunfähig wurde. `verurteilt`: Tag, an dem die Verurteilung rechtskräftig wurde. `zusammenhang`: Die Taten hängen wirtschaftlich mit dieser Insolvenz zusammen.
    * @key p141/abs2/z2 -/
def kridaHindert (zahlungsunfaehig verurteilt : Datum) (zusammenhang : Wertung) : Ausgang := ausschlussWenn ((if zahlungsunfaehig = verurteilt then Wertung.offen else Wertung.ofBool (Datum.lt zahlungsunfaehig verurteilt)).und zusammenhang)

/-- Eine Verurteilung wegen einer ganz anderen Firmenpleite schadet nicht. -/
theorem io_plan_krida :
    let k := kridaHindert ⟨2027, 1, 10⟩
    k ⟨2027, 5, 1⟩ .ja = .ausgeschlossen ∧ k ⟨2027, 5, 1⟩ .nein = .nichtGeregelt ∧ k ⟨2027, 5, 1⟩ .offen = .offen ∧ k ⟨2027, 1, 9⟩ .ja = .nichtGeregelt ∧ k ⟨2027, 1, 11⟩ .ja = .ausgeschlossen ∧ k ⟨2027, 1, 10⟩ .ja = .offen ∧ k ⟨2027, 1, 10⟩ .nein = .nichtGeregelt := by
  decide

/-- Wie die Aussichten stehen, dass der Plan erfüllt wird. Forderungen aus Eigenkapital ersetzenden Leistungen zählen dabei nicht (§ 141 Abs 2 Z 6). -/
inductive Aussicht where
  /-- Auch bei günstigster Betrachtung ist die Quote nicht aufzubringen. -/
  | aussichtslos
  /-- Es ist überwiegend wahrscheinlich, dass es nicht gelingt. -/
  | unwahrscheinlich
  /-- Unsicher, aber möglich. -/
  | unsicher
  /-- Gesichert. -/
  | gesichert
  deriving DecidableEq, Repr

/-- § 141 Abs 2 Z 6 mit RW0001112 und OLG Wien 6 R 221/26b: Ist der Plan offensichtlich nicht erfüllbar?
    * @key p141/abs2/z6
    * @nicht-modelliert p141/abs2/satz1: Einleitungssatz.
    * @nicht-modelliert p141/abs2/z1: Flucht, siehe `IO.Sanierung.antragUnzulaessig`.
    * @nicht-modelliert p141/abs2/z3: Vermögensverzeichnis, ebenda.
    * @nicht-modelliert p141/abs2/z4: Verstoß gegen zwingendes Recht, dort als Eingabe.
    * @nicht-modelliert p141/abs2/z5: Missbrauch, dort als Eingabe. -/
def offensichtlichUnerfuellbar (a : Aussicht) : Bool := a = .aussichtslos

/-- Ein riskanter Plan ist zulässig, ein aussichtsloser nicht. Eingesetzt in `IO.Sanierung.antragUnzulaessig`. -/
theorem io_plan_unerfuellbar :
    let u := fun a => Sanierung.antragUnzulaessig false [Sanierung.sauber] ⟨false, false, offensichtlichUnerfuellbar a⟩
    u .aussichtslos = true ∧ u .unwahrscheinlich = false ∧ u .unsicher = false ∧ u .gesichert = false := by
  decide

/-! ## Vorprüfung (§ 142) -/

/-- § 142 Z 1: Liegt das frühere Ereignis in den letzten fünf Jahren? Gerechnet vom Antrag und von der Entscheidung zurück; gehen die Antworten auseinander, ist es offen. -/
def inFuenfJahren (frueher antrag entscheidung : Datum) : Wertung :=
  let bis := frueher.plusJahre 5
  if Datum.le entscheidung bis then .ja else if Datum.le antrag bis then .offen else .nein

/-- Früheres Verfahren am 1. März 2022 eröffnet. -/
theorem io_plan_fuenf_jahre :
    let f := inFuenfJahren ⟨2022, 3, 1⟩
    f ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ f ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧ f ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧ f ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide

/-- Was aus einem früheren Sanierungsplan geworden ist. -/
inductive FruehererPlan where
  /-- Die Gläubiger haben ihn abgelehnt. -/
  | abgelehnt
  /-- Der Schuldner hat ihn zurückgezogen, oder er gilt als zurückgezogen. `nachBekanntmachung`: erst nach der öffentlichen Bekanntmachung der Tagsatzung. -/
  | zurueckgezogen (nachBekanntmachung : Bool)
  /-- Das Gericht hat die Bestätigung versagt. `rechtskraeftig`: Der Beschluss ist rechtskräftig. -/
  | nichtBestaetigt (rechtskraeftig : Bool)
  deriving DecidableEq, Repr

/-- § 142 Z 3 mit 8 Ob 123/11p: Gibt dieser frühere Plan einen Grund zur Zurückweisung? -/
def FruehererPlan.grund : FruehererPlan → Bool
  | .abgelehnt => true
  | .zurueckgezogen nachBekanntmachung => nachBekanntmachung
  | .nichtBestaetigt rechtskraeftig => rechtskraeftig

/-- § 273 Abs 5 Satz 2: Zählt auch ein Ausgleichsverfahren nach der Ausgleichsordnung? `eroeffnet`: Tag, an dem dieses Insolvenzverfahren eröffnet wurde. Nur bei Verfahren, die vor dem 1. Juli 2015 eröffnet wurden, gilt § 142 Z 2 in der alten Fassung weiter. -/
def alteZiffer2 (eroeffnet : Datum) : Bool := Datum.lt eroeffnet ⟨2015, 7, 1⟩

/-- § 142 mit § 273 Abs 5 Satz 2: Liegt einer der Gründe vor? `fruehereVerfahren`: Tage, an denen ein Insolvenzverfahren eröffnet oder mangels Vermögens nicht eröffnet wurde. `ausgleichsverfahren`: Tage, an denen ein Ausgleichsverfahren eingestellt oder beendet wurde. `ueberblick`: Die geschäftlichen Aufzeichnungen geben einen hinreichenden Überblick.
    * @key p142/z1
    * @key p142/z2
    * @key p142/z3 -/
def zurueckweisungsgrund (eroeffnet antrag entscheidung : Datum) (fruehereVerfahren ausgleichsverfahren : List Datum) (ueberblick : Wertung) (plaene : List FruehererPlan) : Wertung :=
  let fruehere := fruehereVerfahren ++ (if alteZiffer2 eroeffnet then ausgleichsverfahren else [])
  ((fruehere.map (inFuenfJahren · antrag entscheidung)).foldr Wertung.oder .nein).oder (ueberblick.nicht.oder (Wertung.ofBool (plaene.any (·.grund))))

/-- Jeder Grund für sich genügt. Ein Rückzug vor der Bekanntmachung schadet nicht. -/
theorem io_plan_vorpruefung :
    let g := fun fruehere => zurueckweisungsgrund ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ fruehere []
    g [] .ja [] = .nein ∧ g [⟨2024, 1, 1⟩] .ja [] = .ja ∧ g [⟨2015, 1, 1⟩] .ja [] = .nein ∧ g [⟨2015, 1, 1⟩, ⟨2022, 3, 15⟩] .ja [] = .offen ∧ g [] .nein [] = .ja ∧ g [] .offen [] = .offen ∧
    g [] .ja [.abgelehnt] = .ja ∧ g [] .ja [.zurueckgezogen true] = .ja ∧ g [] .ja [.zurueckgezogen false] = .nein ∧ g [] .ja [.nichtBestaetigt true] = .ja ∧ g [] .ja [.nichtBestaetigt false] = .nein := by
  decide

/-- Ausgleichsverfahren am 1. Dezember 2010 beendet. In einem Verfahren, das am 30. Juni 2015 eröffnet wurde, ist es ein Grund, in einem vom 1. Juli 2015 nicht mehr. -/
theorem io_plan_alter_ausgleich :
    let g := fun eroeffnet => zurueckweisungsgrund eroeffnet ⟨2015, 8, 1⟩ ⟨2015, 9, 1⟩ [] [⟨2010, 12, 1⟩] .ja []
    g ⟨2015, 6, 30⟩ = .ja ∧ g ⟨2015, 7, 1⟩ = .nein := by
  decide

/-- § 142 mit 8 Ob 123/11p und § 90: Kann das Gericht den Antrag zurückweisen? `gegenGemeinsamesInteresse`: Das Verfahren über den Plan widerspricht aus diesem Grund dem gemeinsamen Interesse der Gläubiger. Die beiden letzten Angaben wie bei `innehalten`.
    * @key p142/t1 -/
def zurueckweisen (grund gegenGemeinsamesInteresse : Wertung) (verwalterGehoert : Bool) (ausschussGehoert : Option Bool) : Ausgang :=
  if verwalterGehoert && ausschussOderGericht ausschussGehoert true then befugnis (grund.und gegenGemeinsamesInteresse) else .ausgeschlossen

/-- Das gemeinsame Interesse allein genügt nicht, der Grund allein auch nicht. -/
theorem io_plan_zurueckweisen :
    zurueckweisen .ja .ja true (some true) = .besteht ∧ zurueckweisen .ja .ja true none = .besteht ∧ zurueckweisen .nein .ja true none = .ausgeschlossen ∧ zurueckweisen .ja .nein true none = .ausgeschlossen ∧ zurueckweisen .ja .offen true none = .offen ∧ zurueckweisen .ja .ja false none = .ausgeschlossen ∧ zurueckweisen .ja .ja true (some false) = .ausgeschlossen := by
  decide

end AustrianLawLean.IO.SanierungsplanAntrag

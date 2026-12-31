import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.Darbietungen
import AustrianLawLean.UrhG.Nutzung
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Veranstalter und Rundfunkunternehmer (§§ 72, 76a UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 72 (`NOR40173333`), § 76a (`NOR40241418`).

* **Veranstalter (§ 72):** Neben den Künstlern das Recht, aufzunehmen, abrufbar zu machen, zu senden und außerhalb des Ortes wiederzugeben; fünfzig Jahre.
* **Rundfunk (§ 76a):** Weitersenden, Zeigen in Räumen mit Eintritt, Aufnehmen, Vervielfältigen, Verbreiten; fünfzig Jahre.

* **Geltung:** Heutige Fassung; § 72 seit 1. Oktober 2015, § 76a seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft.

Zitate:
* **§ 72 Abs 1 UrhG:** „Der Veranstalter, der die Darbietung angeordnet hat, hat mit den von diesem Bundesgesetz bestimmten Beschränkungen neben dem ausübenden Künstler das
  ausschließliche Recht, …“
* **§ 72 Abs 3 Satz 3 UrhG:** „In jedem Fall hat der Veranstalter, mit dessen Einwilligung eine Darbietung festgehalten werden soll, hievon die Mitwirkenden, auch wenn sie
  zur Mitwirkung verpflichtet sind, vorher auf angemessene Art in Kenntnis zu setzen.“
* **§ 72 Abs 4 Satz 1 UrhG:** „Die Verwertungsrechte der Veranstalter erlöschen fünfzig Jahre nach der Darbietung, wenn aber vor dem Ablauf dieser Frist eine Aufzeichnung
  der Darbietung veröffentlicht wird, fünfzig Jahre nach der Veröffentlichung.“
* **§ 76a Abs 4 UrhG:** „Das Schutzrecht an Rundfunksendungen erlischt fünfzig Jahre nach der Sendung. Die Frist ist nach § 64 zu berechnen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §72"`: kein Treffer (Justiz). Zu § 76a (15 Treffer, zehn gelesen, nur als Rechtssatz):
* **RS0132197:** »Senden (§ 17 UrhG) und damit auch Weitersenden durch den Erstsender (§ 76a UrhG) sind nach den unionsrechtlichen Vorgaben Anwendungsfälle der öffentlichen
  Wiedergabe von Rundfunksendungen (hier Fernsehen) durch Ausstrahlen bzw Verbreiten der Sendesignale über eine Sendeanlage (Rundfunknetz).«
* **RS0077207:** »Der Eingreifende kann sich zur Rechtfertigung nicht auf ein Zitatrecht berufen, weil diese eine Ausnahme von der Ausschließlichkeit originärer
  Verwertungsrechte bildende frei Werknutzung in der Verweisungsbestimmung des § 76 a Abs 5 UrhG nicht erwähnt wird.« Die Entscheidung ist von 1990 zur alten
  Fassung; heute verweist § 76a Abs 5 auf § 71 Abs 3, dessen Satz 3 das Zitat erfasst. Der Satz trägt die heutige Fassung nicht.

## Zweifel

* **Gastwirtschaft ohne Eintritt:** § 76a gibt dem Sender dort kein Wiedergaberecht. Die Rechte der Urheber (§ 18) und von Filmherstellern sind nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10001848/p72/abs3/satz1: Ob Mitwirkende mitwirken und die Verwertung gestatten müssen, richtet sich nach ihrem Vertrag; kein Maßstab im Gesetz.
* @nicht-modelliert 10001848/p72/abs3/satz2: Auch das besondere Entgelt richtet sich nach Vertrag und Vorschriften; kein Maßstab im Gesetz.
* @nicht-modelliert 10001848/p72/abs4/satz2: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p72/abs5: Entsprechende Geltung der Bestimmungen für Künstler; gerechnet sind sie in `UrhG.Darbietungen`.
* @nicht-modelliert 10001848/p76a/abs1/satz2: Begriffsausdehnung der Vervielfältigung (Übertragung einer Wiedergabe auf einen anderen Träger); in `rundfunkEinwilligungNoetig` unter `aufnehmenUndVerwerten` enthalten.
* @nicht-modelliert 10001848/p76a/abs4/satz2: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p76a/abs5: Liste der entsprechend geltenden Bestimmungen, darunter § 71 Abs 3 (Zitat, gerechnet in `UrhG.DarbietungenFrei`).

Mutation: der überlebende Mutant vertauscht die Summanden in `letztesJahr` und ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 76a UrhG: Veranstalter, Rundfunkunternehmer, Schutzdauer, OGH RS0132197, RS0077207 | `veranstalter_und_sender`

namespace AustrianLawLean.UrhG.VeranstalterUndSendung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG.Schutzdauer (endeAbSchaffung letztesJahr)
open AustrianLawLean.UrhG.Darbietungen (Nutzung Traeger einwilligungNoetig)

/-- § 72 Abs 1 und 2: Braucht diese Nutzung die Einwilligung des Veranstalters? Er muss die Darbietung angeordnet haben. Anders als beim Künstler nennt § 72 Abs 1 Z 1 nur Festhalten und
    Abrufbarmachen; die Ausnahmen für rechtmäßige Träger und Sendungen sind wie in § 68. `nein` heißt nur: dieses Recht besteht nicht.
    * @key 10001848/p72/abs1/satz1
    * @key 10001848/p72/abs1/z1
    * @key 10001848/p72/abs1/z2
    * @key 10001848/p72/abs1/z3
    * @key 10001848/p72/abs2 -/
def veranstalterEinwilligungNoetig (angeordnet : Wertung) (n : Nutzung) (t : Traeger) (zulaessigeRundfunksendung : Bool) : Wertung :=
  und angeordnet (ofBool (einwilligungNoetig n t zulaessigeRundfunksendung))

/-- § 72 Abs 3 Satz 3: Hat der Veranstalter seine Pflicht verletzt, die Mitwirkenden vorher zu informieren? Nur wenn er der Aufnahme zustimmt. `ja` = verletzt.
    * @key 10001848/p72/abs3/satz3 -/
def informationspflichtVerletzt (aufnahmeMitEinwilligungDesVeranstalters vorherAngemessenInformiert : Wertung) : Wertung :=
  und aufnahmeMitEinwilligungDesVeranstalters vorherAngemessenInformiert.nicht

/-- § 72 Abs 4 Satz 1: letztes Jahr des Veranstalterrechts: fünfzig Jahre ab Darbietung oder, wenn vor Ablauf veröffentlicht, ab Veröffentlichung.
    * @key 10001848/p72/abs4/satz1 -/
def veranstalterEnde (darbietung : Nat) (veroeffentlicht : Option Nat) : Nat := endeAbSchaffung 50 darbietung veroeffentlicht

/-- Was mit der Sendung geschieht. -/
inductive SendeNutzung where
  /-- Gleichzeitig über eine andere Sendeanlage senden. -/
  | weitersenden
  /-- Öffentlich wiedergeben (etwa Fernseher im Lokal). -/
  | oeffentlichZeigen
  /-- Aufnehmen, vervielfältigen, verbreiten oder zum Abruf nutzen. -/
  | aufnehmenUndVerwerten
  deriving DecidableEq, Repr

/-- § 76a Abs 1 und 2: Braucht diese Nutzung die Einwilligung des Rundfunkunternehmers? Weitersenden und Aufnehmen stets, das öffentliche Zeigen nur an Orten mit Eintrittsgeld
    oder mit einem unrechtmäßig hergestellten Träger (Abs 2). `nein` heißt nur: § 76a verlangt nichts.
    * @key 10001848/p76a/abs1/satz1
    * @key 10001848/p76a/abs2 -/
def rundfunkEinwilligungNoetig (n : SendeNutzung) (eintrittsgeld unrechtmaessigerTraeger : Bool) : Bool :=
  match n with
  | .weitersenden | .aufnehmenUndVerwerten => true
  | .oeffentlichZeigen => eintrittsgeld || unrechtmaessigerTraeger

/-- § 76a Abs 3 Satz 1: Darf die Sendung privat aufgenommen werden? Natürliche Person, privat, nicht kommerziell, einzelne Stücke; § 42 Abs 5 gilt entsprechend (Satz 2).
    * @key 10001848/p76a/abs3/satz1
    * @key 10001848/p76a/abs3/satz2 -/
def sendungPrivatAufnehmen (natuerlichePerson privat kommerziell einzelne : Bool) (vorlageOffensichtlichRechtswidrig : Wertung) : Wertung :=
  AustrianLawLean.UrhG.allesErfuellt [ofBool (natuerlichePerson && privat && !kommerziell && einzelne), vorlageOffensichtlichRechtswidrig.nicht]

/-- § 76a Abs 4 Satz 1: letztes Jahr des Schutzes, fünfzig Jahre nach der Sendung.
    * @key 10001848/p76a/abs4/satz1 -/
def sendungsEnde (sendung : Nat) : Nat := letztesJahr sendung 50

/-- **Vereinsfest und Fernseher:** Aufnehmen braucht die Einwilligung des Veranstalters; ein Fernseher im Lokal ohne Eintritt ist keine Sache des § 76a, mit Eintritt schon. -/
theorem veranstalter_und_sender :
    veranstalterEinwilligungNoetig ja .festhaltenOderAbrufbar .keiner true = ja ∧ veranstalterEinwilligungNoetig nein .festhaltenOderAbrufbar .keiner true = nein ∧
    veranstalterEinwilligungNoetig ja .sendung .mitEinwilligung false = nein ∧
    veranstalterEinwilligungNoetig ja .wiedergabeAusserhalbDesOrtes .keiner true = nein ∧ veranstalterEinwilligungNoetig ja .wiedergabeAusserhalbDesOrtes .keiner false = ja ∧ informationspflichtVerletzt ja nein = ja ∧ informationspflichtVerletzt ja ja = nein ∧
    informationspflichtVerletzt nein nein = nein ∧ veranstalterEnde 1970 none = 2020 ∧ veranstalterEnde 1970 (some 1980) = 2030 ∧ veranstalterEnde 1970 (some 2021) = 2020 ∧
    rundfunkEinwilligungNoetig .oeffentlichZeigen false false = false ∧ rundfunkEinwilligungNoetig .oeffentlichZeigen true false = true ∧ rundfunkEinwilligungNoetig .oeffentlichZeigen false true = true ∧
    rundfunkEinwilligungNoetig .weitersenden false false = true ∧ rundfunkEinwilligungNoetig .aufnehmenUndVerwerten false false = true ∧
    sendungPrivatAufnehmen true true false true nein = ja ∧ sendungPrivatAufnehmen false true false true nein = nein ∧ sendungPrivatAufnehmen true false false true nein = nein ∧
    sendungPrivatAufnehmen true true true true nein = nein ∧ sendungPrivatAufnehmen true true false false nein = nein ∧ sendungPrivatAufnehmen true true false true ja = nein ∧
    sendungsEnde 1976 = 2026 := by decide

end AustrianLawLean.UrhG.VeranstalterUndSendung

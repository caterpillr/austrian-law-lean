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

* **Geltung:** Heutige Fassung; § 72 seit 1. Oktober 2015, § 76a seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft; bei Sendungen vor 1965 ist `sendungsEnde` nur der späteste Wert (die Verlängerung von
  dreißig auf fünfzig Jahre durch BGBl Nr 151/1996 erfasste nur noch geschützte). Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht gerechnet.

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

Zu § 72 findet die Rechtssatzsuche nichts, die Volltextsuche eine Entscheidung (ganz gelesen): **4 Ob 141/21w** vom 23. Februar 2022, ein Theater gegen Medien wegen eines heimlich aufgenommenen Videos einer Aufführung.
Die Pflicht zur Rechnungslegung wurde bestätigt; Auskunft über die Herkunft des Videos war wegen des Redaktionsgeheimnisses (§ 31 MedienG) im Einzelfall nicht geschuldet. Zu § 76a (15 Treffer, zehn gelesen, nur als Rechtssatz):
* **RS0132197:** »Senden (§ 17 UrhG) und damit auch Weitersenden durch den Erstsender (§ 76a UrhG) sind nach den unionsrechtlichen Vorgaben Anwendungsfälle der öffentlichen
  Wiedergabe von Rundfunksendungen (hier Fernsehen) durch Ausstrahlen bzw Verbreiten der Sendesignale über eine Sendeanlage (Rundfunknetz).«
* **RS0077207:** »Der Eingreifende kann sich zur Rechtfertigung nicht auf ein Zitatrecht berufen, weil diese eine Ausnahme von der Ausschließlichkeit originärer
  Verwertungsrechte bildende frei Werknutzung in der Verweisungsbestimmung des § 76 a Abs 5 UrhG nicht erwähnt wird.« Die Entscheidung ist von 1990 zur alten
  Fassung; heute verweist § 76a Abs 5 auf § 71 Abs 3, dessen Satz 3 das Zitat erfasst. Der Satz trägt die heutige Fassung nicht.

## Zweifel

* **Gastwirtschaft ohne Eintritt:** § 76a gibt dem Sender dort kein Wiedergaberecht. Die Rechte der Urheber (§ 18) und von Filmherstellern sind nicht gerechnet.

* **Vervielfältigen beim Veranstalter:** § 72 Abs 1 nennt Vervielfältigen und Verbreiten nicht; ob die Verweisung des Abs 5 auf die Regeln der Künstler daran etwas ändert, ist nicht geklärt.
  `veranstalterVorbehalt` folgt dem Wortlaut des Abs 1.

## Nicht modelliert

* @nicht-modelliert 10001848/p72/abs3/satz1: Ob Mitwirkende mitwirken und die Verwertung gestatten müssen, richtet sich nach ihrem Vertrag; kein Maßstab im Gesetz.
* @nicht-modelliert 10001848/p72/abs3/satz2: Auch das besondere Entgelt richtet sich nach Vertrag und Vorschriften; kein Maßstab im Gesetz.
* @nicht-modelliert 10001848/p72/abs4/satz2: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p72/abs5: Entsprechende Geltung der Bestimmungen für Künstler; gerechnet sind sie in `UrhG.Darbietungen`.
* @nicht-modelliert 10001848/p76a/abs1/satz2: Begriffsausdehnung der Vervielfältigung (Übertragung einer Wiedergabe auf einen anderen Träger); in `rundfunkVorbehalt` unter `festhaltenVervielfaeltigenAbrufbar` enthalten.
* @nicht-modelliert 10001848/p76a/abs4/satz2: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p76a/abs5: Liste der entsprechend geltenden Bestimmungen, darunter § 71 Abs 3 (Zitat, gerechnet in `UrhG.DarbietungenFrei`).

Mutation: der überlebende Mutant vertauscht die Argumente von `letztesJahr` und ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 76a UrhG: Veranstalter, Rundfunkunternehmer, Schutzdauer, OGH RS0132197, RS0077207 | `veranstalter_und_sender`

namespace AustrianLawLean.UrhG.VeranstalterUndSendung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG.Schutzdauer (endeAbSchaffung letztesJahr)
open AustrianLawLean.UrhG.Darbietungen (Nutzung Traeger kuenstlerVorbehalt)

/-- § 72 Abs 1 und 2: Ist diese Nutzung dem Veranstalter vorbehalten? Er muss die Darbietung angeordnet haben, und sein Recht muss noch laufen (`veranstalterEnde`). Anders als beim Künstler nennt Abs 1 Z 1 nur
    Festhalten und Abrufbarmachen, nicht Vervielfältigen und Verbreiten (dazu der Zweifel oben); Sendung und Wiedergabe folgen den Regeln wie in § 68 (Abs 2: unrechtmäßige Träger dürfen zu keiner Wiedergabe dienen).
    `ja` heißt: vorbehalten, soweit keine freie Werknutzung greift. `nein` heißt nur: dieses Recht besteht nicht.
    * @key 10001848/p72/abs1/satz1
    * @key 10001848/p72/abs1/z1
    * @key 10001848/p72/abs1/z2
    * @key 10001848/p72/abs1/z3
    * @key 10001848/p72/abs2 -/
def veranstalterVorbehalt (angeordnet : Wertung) (n : Nutzung) (t : Traeger) (zulaessigeRundfunksendung : Bool) (erschoepft schutzLaeuft : Wertung) : Wertung :=
  und angeordnet (match n with
    | .vervielfaeltigen | .verbreiten => nein
    | _ => kuenstlerVorbehalt n t zulaessigeRundfunksendung erschoepft schutzLaeuft)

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
  /-- Festhalten, vervielfältigen oder zum Abruf benutzen. -/
  | festhaltenVervielfaeltigenAbrufbar
  /-- Den Träger verbreiten. -/
  | verbreiten
  deriving DecidableEq, Repr

/-- § 76a Abs 1, 2 und 5: Ist diese Nutzung dem Rundfunkunternehmer vorbehalten? `schutzLaeuft`: die Sendung ist noch geschützt (`sendungsEnde`). Weitersenden, Festhalten, Vervielfältigen und Abrufbarmachen stets; das öffentliche
    Zeigen nur an Orten mit Eintrittsgeld oder mit einem unrechtmäßig hergestellten Träger (Abs 2); das Verbreiten nicht mehr bei erschöpften Stücken (Abs 5 mit § 16 Abs 3). `ja` heißt: vorbehalten, soweit keine freie
    Werknutzung greift (private Aufnahme: `sendungPrivatAufnehmen`). `nein` heißt nur: § 76a verlangt nichts.
    * @key 10001848/p76a/abs1/satz1
    * @key 10001848/p76a/abs2 -/
def rundfunkVorbehalt (n : SendeNutzung) (eintrittsgeld unrechtmaessigerTraeger : Bool) (erschoepft schutzLaeuft : Wertung) : Wertung :=
  und schutzLaeuft (match n with
    | .weitersenden | .festhaltenVervielfaeltigenAbrufbar => ja
    | .verbreiten => erschoepft.nicht
    | .oeffentlichZeigen => ofBool (eintrittsgeld || unrechtmaessigerTraeger))

/-- § 76a Abs 3 Satz 1: Darf die Sendung privat aufgenommen werden? Natürliche Person, privat, nicht kommerziell, einzelne Stücke; § 42 Abs 5 gilt entsprechend (Satz 2).
    * @key 10001848/p76a/abs3/satz1
    * @key 10001848/p76a/abs3/satz2 -/
def sendungPrivatAufnehmen (natuerlichePerson privat kommerziell einzelne : Bool) (vorlageOffensichtlichRechtswidrig : Wertung) : Wertung :=
  AustrianLawLean.UrhG.allesErfuellt [ofBool (natuerlichePerson && privat && !kommerziell && einzelne), vorlageOffensichtlichRechtswidrig.nicht]

/-- § 76a Abs 4 Satz 1: letztes Jahr des Schutzes, fünfzig Jahre nach der Sendung; vor 1965 nur der späteste Wert (siehe Geltung).
    * @key 10001848/p76a/abs4/satz1 -/
def sendungsEnde (sendung : Nat) : Nat := letztesJahr sendung 50

/-- **Vereinsfest und Fernseher:** Aufnehmen ist dem Veranstalter vorbehalten, ein Nachpressen nicht; ein Fernseher im Lokal ohne Eintritt ist keine Sache des § 76a, mit Eintritt schon; nach dem Schutzende nichts mehr. -/
theorem veranstalter_und_sender :
    veranstalterVorbehalt ja .festhalten .keiner true nein ja = ja ∧ veranstalterVorbehalt ja .zurVerfuegungStellen .keiner true nein ja = ja ∧ veranstalterVorbehalt nein .festhalten .keiner true nein ja = nein ∧
    veranstalterVorbehalt ja .vervielfaeltigen .keiner true nein ja = nein ∧ veranstalterVorbehalt ja .verbreiten .ohneEinwilligung true nein ja = nein ∧
    veranstalterVorbehalt ja .sendung .mitEinwilligung false nein ja = nein ∧ veranstalterVorbehalt ja .sendung .ohneEinwilligung false nein ja = ja ∧
    veranstalterVorbehalt ja .wiedergabeAusserhalbDesOrtes .keiner true nein ja = nein ∧ veranstalterVorbehalt ja .wiedergabeAusserhalbDesOrtes .keiner false nein ja = ja ∧
    veranstalterVorbehalt ja .wiedergabeAmOrt .ohneEinwilligung false nein ja = ja ∧ veranstalterVorbehalt ja .festhalten .keiner true nein nein = nein ∧ veranstalterVorbehalt ja .festhalten .keiner true nein Wertung.offen = Wertung.offen ∧
    informationspflichtVerletzt ja nein = ja ∧ informationspflichtVerletzt ja ja = nein ∧
    informationspflichtVerletzt nein nein = nein ∧ veranstalterEnde 1970 none = 2020 ∧ veranstalterEnde 1970 (some 1980) = 2030 ∧ veranstalterEnde 1970 (some 2021) = 2020 ∧
    rundfunkVorbehalt .oeffentlichZeigen false false nein ja = nein ∧ rundfunkVorbehalt .oeffentlichZeigen true false nein ja = ja ∧ rundfunkVorbehalt .oeffentlichZeigen false true nein ja = ja ∧
    rundfunkVorbehalt .weitersenden false false nein ja = ja ∧ rundfunkVorbehalt .festhaltenVervielfaeltigenAbrufbar false false ja ja = ja ∧
    rundfunkVorbehalt .verbreiten false false nein ja = ja ∧ rundfunkVorbehalt .verbreiten false false ja ja = nein ∧ rundfunkVorbehalt .verbreiten false false Wertung.offen ja = Wertung.offen ∧
    rundfunkVorbehalt .weitersenden false false nein nein = nein ∧ rundfunkVorbehalt .weitersenden false false nein Wertung.offen = Wertung.offen ∧
    sendungPrivatAufnehmen true true false true nein = ja ∧ sendungPrivatAufnehmen false true false true nein = nein ∧ sendungPrivatAufnehmen true false false true nein = nein ∧
    sendungPrivatAufnehmen true true true true nein = nein ∧ sendungPrivatAufnehmen true true false false nein = nein ∧ sendungPrivatAufnehmen true true false true ja = nein ∧
    sendungsEnde 1976 = 2026 := by decide

end AustrianLawLean.UrhG.VeranstalterUndSendung

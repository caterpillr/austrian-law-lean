import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Wann die Behörde Strafen gegen Versicherungsvermittler im Internet veröffentlicht (§ 360a GewO 1994)

Wer Versicherungen vermittelt und gegen die Berufsregeln (§§ 137 bis 138) verstößt, kann nach einer rechtskräftigen Entscheidung mit Namen auf der Homepage der Behörde stehen. Die Behörde kann stattdessen
verschieben, anonym veröffentlichen oder verzichten, wenn das Nennen des Namens unverhältnismäßig wäre. Nach spätestens fünf Jahren ist der Eintrag zu entfernen.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 360a (`NOR40212639`), seit 28. Jänner 2019 (BGBl. I Nr. 112/2018; § 382 Abs 104). Davor gibt das Modul keine
Antwort.

Zitate:
* **§ 360a GewO 1994:**
  * § 360a Abs 1 Satz 1: „Rechtskräftige Entscheidungen, mit denen eine verwaltungsrechtliche Sanktion oder Maßnahme wegen des Verstoßes gegen die Bestimmungen der §§ 137 bis 138 oder die Standesregeln für Versicherungsvermittlung verhängt werden, sind von der Behörde unverzüglich auf ihrer Homepage zu veröffentlichen.“
  * § 360a Abs 1 Satz 2: „Dabei werden mindestens Art und Wesen des Verstoßes und die Identität der verantwortlichen Person bekanntgemacht.“
  * § 360a Abs 1 Satz 3: „Dies gilt nicht im Fall von Entscheidungen, mit denen Maßnahmen mit Ermittlungscharakter verhängt werden.“
  * § 360a Abs 1 Satz 4: „Hält die Behörde nach einer fallbezogenen Prüfung der Verhältnismäßigkeit der Veröffentlichung der Identität oder personenbezogener Daten der verantwortlichen Personen die Veröffentlichung dieser Daten für unverhältnismäßig oder gefährdet die Veröffentlichung dieser Daten die Stabilität von Finanzmärkten oder laufende Ermittlungen, so hat die Behörde zu entscheiden,“
  * § 360a Abs 1 Z 1: „die Bekanntmachung zu verschieben,“
  * § 360a Abs 1 Z 2: „die Verwaltungsstrafen auf anonymer Basis bekannt zu machen oder“
  * § 360a Abs 1 Z 3: „von der Bekanntmachung abzusehen.“
  * § 360a Abs 2 Satz 1: „Der von einer Veröffentlichung Betroffene kann eine Überprüfung der Rechtmäßigkeit der Veröffentlichung in einem mit Bescheid zu erledigenden Verfahren bei der Behörde beantragen.“
  * § 360a Abs 2 Satz 2: „Die Behörde hat in diesem Falle die Einleitung eines solchen Verfahrens in gleicher Weise bekannt zu machen wie die ursprüngliche Veröffentlichung.“
  * § 360a Abs 2 Satz 3: „Wird im Rahmen dieser Überprüfung die Rechtswidrigkeit der Veröffentlichung festgestellt, so hat die Behörde die Veröffentlichung richtig zu stellen oder auf Antrag des Betroffenen entweder zu widerrufen oder von ihrer Homepage zu entfernen.“
  * § 360a Abs 2 Satz 4: „Soweit nicht bereits eine Entfernung gemäß dem dritten Satz oder auf Grund einer Entscheidung der Datenschutzbehörde erfolgt ist, hat Behörde die Veröffentlichung spätestens mit Ablauf von fünf Jahren nach Eintritt der Rechtskraft der Entscheidung gemäß Abs. 1 erster Satz von ihrer Homepage zu entfernen.“
  * § 360a Abs 3 Satz 1: „Wurde gegen eine Entscheidung, eine Verwaltungsstrafe oder eine andere Maßnahme zu verhängen, ein Rechtsmittel eingelegt, hat die Behörde dies und alle weiteren Informationen über das Ergebnis des Rechtsmittelverfahrens unverzüglich auf ihrer Homepage bekannt zu machen.“
  * § 360a Abs 3 Satz 2: „Ferner ist jede Entscheidung, mit der eine frühere bekannt gemachte Entscheidung über die Verhängung einer Verwaltungsstrafe oder einer anderen Maßnahme für ungültig erklärt wird, ebenfalls bekannt zu machen.“
  * § 360a Abs 4: „Die Behörde hat die EIOPA über alle Verwaltungsstrafen und andere Maßnahmen, die zwar verhängt, im Einklang mit Abs. 1 aber nicht bekannt gemacht wurden, sowie über alle Rechtsmittel in Verbindung mit diesen Verwaltungsstrafen und die Ergebnisse der Rechtsmittelverfahren zu unterrichten.“
  * § 360a Abs 5 Satz 1: „Im Falle von Versicherungsvermittlern, die den Wohlverhaltensregeln gemäß den Standesregeln für Versicherungsvermittlung beim Vertrieb von Versicherungsanlageprodukten nicht genügen, hat die Behörde die folgenden Maßnahmen zu verhängen:“
  * § 360a Abs 5 Z 1: „die öffentliche Bekanntgabe der verantwortlichen natürlichen oder juristischen Person und der Art des Verstoßes,“
  * § 360a Abs 5 Z 2: „eine Anordnung, wonach die verantwortliche natürliche oder juristische Person die Verhaltensweise einzustellen und von einer Wiederholung abzusehen hat.“
  * § 360a Abs 6 Satz 1: „Im Falle von“
  * § 360a Abs 6 Z 1: „Versicherungsvermittlern, die ihre Vertriebstätigkeiten nicht gemäß §§ 137b und 137c in Verbindung mit §§ 365a und 365b eintragen lassen,“
  * § 360a Abs 6 Z 2: „Versicherungsvermittlern, die Versicherungsvertriebsdienstleistungen von Personen nach Z 1 in Anspruch nehmen,“
  * § 360a Abs 6 Z 3: „Versicherungsvermittlern, die eine Eintragung aufgrund falscher Erklärungen oder auf sonstige rechtswidrige Weise unter Verstoß gegen §§ 137b und 137c in Verbindung mit §§ 365a und 365b erlangt haben,“
  * § 360a Abs 6 Z 4: „Versicherungsvermittlern, die den Bestimmungen der §§ 136a und 137 bis 138 nicht genügen, oder“
  * § 360a Abs 6 Z 5: „Versicherungsvermittlern, die Standesregeln für Versicherungsvermittlung beim Vertrieb anderer Versicherungsprodukte als Versicherungsanlageprodukten nicht genügen,“
  * § 360a Abs 6 Schlussteil: „hat die Behörde unbeschadet § 367 Z 54 und Z 58 anzuordnen, dass die verantwortliche natürliche oder juristische Person die Verhaltensweise einzustellen und von einer Wiederholung abzusehen hat.“
  * § 360a Abs 7 Satz 1: „Die Behörde hat die EIOPA wie folgt zu informieren:“
  * § 360a Abs 7 Z 1: „über die Verwaltungssanktionen und anderen Maßnahmen, die verhängt, aber nicht gemäß Abs. 1 öffentlich bekannt gemacht wurden,“
  * § 360a Abs 7 Z 2: „wenn die Behörde eine Verwaltungssanktion oder andere Maßnahme der Öffentlichkeit bekannt gemacht hat, gleichzeitig mit der Veröffentlichung und“
  * § 360a Abs 7 Z 3: „durch Übermittlung einer jährlichen Zusammenfassung von Informationen über alle gemäß § 366c verhängten Verwaltungssanktionen und anderen Maßnahmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* Abs 1 nennt ‚die verantwortliche Person‘, Abs 5 gilt nur beim Vertrieb von Versicherungsanlageprodukten, Abs 6 Z 5 beim Vertrieb anderer Produkte. `Verstoss` hält die Fälle getrennt; `massnahmenAbs5Und6` ordnet sie zu.

## Befunde

* **Die Entscheidung selbst wird erst nach Rechtskraft veröffentlicht, Ermittlungsmaßnahmen nie (`veroeffentlichung_erst_rechtskraeftig`).**
* **Ein Rechtsmittel und sein Ergebnis gibt die Behörde aber unverzüglich bekannt, also auch schon vor Rechtskraft (`rechtsmittel_sofort_bekannt`).**
* **Wäre das Nennen des Namens unverhältnismäßig, hat die Behörde drei Wege (`drei_wege`).**
* **Spätestens fünf Jahre nach Rechtskraft muss der Eintrag weg (`nach_fuenf_jahren_weg`).**

## Annahmen

* ‚Mit Ablauf von fünf Jahren‘ heißt: am Jahrestag der Rechtskraft darf der Eintrag noch stehen.
* Die Behörde beurteilt Verhältnismäßigkeit, Stabilität der Finanzmärkte und Ermittlungen; das sind Eingaben.

## Nicht modelliert

Die Unterrichtung der EIOPA (Abs 4 und Abs 7) ist eine Meldung unter Behörden ohne Folge für den Betrieb.

@nicht-modelliert 10007517/p360a/abs4: Unterrichtung der EIOPA, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p360a/abs7/z1: Unterrichtung der EIOPA, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p360a/abs7/z2: Unterrichtung der EIOPA, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p360a/abs7/z3: Unterrichtung der EIOPA, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p360a/abs7/satz1: Unterrichtung der EIOPA, Verfahren zwischen Behörden

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 360a GewO 1994 | `veroeffentlichung_erst_rechtskraeftig`, `rechtsmittel_sofort_bekannt`, `drei_wege`, `nach_fuenf_jahren_weg`, `unterlassungsanordnung`

namespace AustrianLawLean.GewO.Veroeffentlichung360a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 360a. -/
def fassung360a : Datum := ⟨2019, 1, 28⟩

/-- Die Entscheidung, die veröffentlicht werden könnte. -/
structure Entscheidung where
  /-- Wegen Verstoßes gegen §§ 137 bis 138 oder die Standesregeln für Versicherungsvermittlung. -/
  betrifftVersicherungsvermittlung : Bool
  rechtskraeftig : Bool
  /-- Maßnahme mit Ermittlungscharakter. -/
  ermittlungscharakter : Bool

/-- **§ 360a Abs 1 Satz 1 und 3:** Zu veröffentlichen sind rechtskräftige Sanktionen und Maßnahmen dieser Art, nicht Maßnahmen mit Ermittlungscharakter.
    * @key 10007517/p360a/abs1/satz1
    * @key 10007517/p360a/abs1/satz3 -/
def veroeffentlichungspflicht (tag : Datum) (e : Entscheidung) : Option (Aussage Bool) :=
  seit fassung360a tag (
    if !e.betrifftVersicherungsvermittlung then .nichtGeregelt
    else .gilt (e.rechtskraeftig && !e.ermittlungscharakter))

/-- Was mindestens bekannt gemacht wird. -/
inductive Angabe where
  | artUndWesenDesVerstosses
  | identitaet
  deriving DecidableEq, Repr

/-- **§ 360a Abs 1 Satz 2:** Mindestens diese Angaben.
    * @key 10007517/p360a/abs1/satz2 -/
def mindestangaben (tag : Datum) : Option (List Angabe) := seit fassung360a tag [.artUndWesenDesVerstosses, .identitaet]

/-- Die drei Wege des § 360a Abs 1 Z 1 bis 3. -/
inductive Weg where
  | verschieben
  | anonym
  | absehen
  deriving DecidableEq, Repr

/-- Muss die Behörde einen der drei Wege wählen? -/
inductive Entscheidungsbedarf where
  | einerDerDreiWege (wege : List Weg)
  /-- Normale Veröffentlichung mit Namen. -/
  | mitIdentitaet
  | offen
  deriving DecidableEq, Repr

/-- **§ 360a Abs 1 Satz 4:** Unverhältnismäßig oder gefährdet: Die Behörde hat zwischen den drei Wegen zu entscheiden.
    * @key 10007517/p360a/abs1/satz4
    * @key 10007517/p360a/abs1/z1
    * @key 10007517/p360a/abs1/z2
    * @key 10007517/p360a/abs1/z3 -/
def entscheidungsbedarf (tag : Datum) (unverhaeltnismaessig stabilitaetOderErmittlungenGefaehrdet : Wertung) : Option Entscheidungsbedarf :=
  seit fassung360a tag (
    match Wertung.oder unverhaeltnismaessig stabilitaetOderErmittlungenGefaehrdet with
    | .ja => .einerDerDreiWege [.verschieben, .anonym, .absehen]
    | .nein => .mitIdentitaet
    | .offen => .offen)

/-- Was die Behörde nach festgestellter Rechtswidrigkeit tut. -/
inductive Korrektur where
  | richtigstellen
  | widerrufenOderEntfernen
  /-- Abs 2 Satz 3 greift nicht. -/
  | nichtNachDiesemSatz
  deriving DecidableEq, Repr

/-- **§ 360a Abs 2 Satz 1 bis 3:** Die Betroffene Person kann die Überprüfung beantragen; die Behörde macht die Einleitung bekannt. Ist die Veröffentlichung rechtswidrig, stellt sie richtig oder widerruft oder
    entfernt auf Antrag.
    * @key 10007517/p360a/abs2/satz1
    * @key 10007517/p360a/abs2/satz2
    * @key 10007517/p360a/abs2/satz3 -/
def korrektur (tag : Datum) (ueberpruefungBeantragt rechtswidrig antragAufWiderrufOderEntfernung : Bool) : Option Korrektur :=
  seit fassung360a tag (
    if ueberpruefungBeantragt && rechtswidrig then (if antragAufWiderrufOderEntfernung then .widerrufenOderEntfernen else .richtigstellen)
    else .nichtNachDiesemSatz)

/-- Die Einleitung eines Überprüfungsverfahrens ist bekannt zu machen (Abs 2 Satz 2), wenn die betroffene Person es beantragt hat. -/
def einleitungBekanntzumachen (tag : Datum) (ueberpruefungBeantragt : Bool) : Option (Aussage Bool) :=
  seit fassung360a tag (if ueberpruefungBeantragt then .gilt true else .nichtGeregelt)

/-- **§ 360a Abs 2 Satz 4:** Darf der Eintrag am Tag `heute` noch stehen? Entfernt ist er spätestens fünf Jahre nach Rechtskraft, oder früher nach Abs 2 Satz 3 oder durch die Datenschutzbehörde.
    * @key 10007517/p360a/abs2/satz4 -/
def darfNochStehen (tag : Datum) (rechtskraft heute : Datum) (schonEntfernt : Bool) : Option Bool :=
  seit fassung360a tag (!schonEntfernt && Datum.le heute (Datum.plusJahre rechtskraft 5))

/-- Was die Behörde nach Abs 3 bekannt macht. -/
inductive Ereignis where
  | rechtsmittelEingelegt
  | ergebnisRechtsmittel
  | frueherBekanntgemachteFuerUngueltigErklaert
  deriving DecidableEq, Repr

/-- **§ 360a Abs 3:** Was bekannt zu machen ist. Satz 1: Ist gegen die Entscheidung ein Rechtsmittel eingelegt, das Rechtsmittel und sein Ergebnis, „unverzüglich“ und ohne Rücksicht auf die Rechtskraft. Satz 2: die
    Entscheidung, die eine früher bekannt gemachte für ungültig erklärt.
    * @key 10007517/p360a/abs3/satz1
    * @key 10007517/p360a/abs3/satz2 -/
def bekanntmachungenAbs3 (tag : Datum) (rechtsmittelEingelegt ergebnisLiegtVor fruehereFuerUngueltigErklaert : Bool) : Option (List Ereignis) :=
  seit fassung360a tag (
    (if rechtsmittelEingelegt then [.rechtsmittelEingelegt] ++ (if ergebnisLiegtVor then [.ergebnisRechtsmittel] else []) else [])
    ++ (if fruehereFuerUngueltigErklaert then [.frueherBekanntgemachteFuerUngueltigErklaert] else []))

/-! ## Abs 5 und 6: Anordnungen -/

/-- Die Verstöße der Abs 5 und 6. -/
inductive Verstoss where
  /-- Abs 5: Wohlverhaltensregeln beim Vertrieb von Versicherungsanlageprodukten. -/
  | anlageprodukteWohlverhalten
  /-- Abs 6 Z 1: Vertrieb ohne Eintragung. -/
  | vertriebOhneEintragung
  /-- Abs 6 Z 2: Nutzt die Dienste von Personen der Z 1. -/
  | nutztNichtEingetragene
  /-- Abs 6 Z 3: Eintragung durch falsche Erklärungen oder sonst rechtswidrig erlangt. -/
  | eintragungRechtswidrigErlangt
  /-- Abs 6 Z 4: §§ 136a und 137 bis 138 nicht erfüllt. -/
  | paragraphen136a137bis138
  /-- Abs 6 Z 5: Standesregeln beim Vertrieb anderer Produkte als Versicherungsanlageprodukte. -/
  | standesregelnAndereProdukte
  deriving DecidableEq, Repr

/-- Die Maßnahmen. -/
inductive Massnahme where
  /-- Abs 5 Z 1: öffentliche Bekanntgabe der Person und der Art des Verstoßes. -/
  | oeffentlicheBekanntgabe
  /-- Abs 5 Z 2 und Abs 6 Schlussteil: Unterlassungsanordnung. -/
  | einstellenUndNichtWiederholen
  deriving DecidableEq, Repr

/-- **§ 360a Abs 5 und 6:** Welche Maßnahmen die Behörde zu verhängen hat.
    * @key 10007517/p360a/abs5/satz1
    * @key 10007517/p360a/abs5/z1
    * @key 10007517/p360a/abs5/z2
    * @key 10007517/p360a/abs6/satz1
    * @key 10007517/p360a/abs6/z1
    * @key 10007517/p360a/abs6/z2
    * @key 10007517/p360a/abs6/z3
    * @key 10007517/p360a/abs6/z4
    * @key 10007517/p360a/abs6/z5
    * @key 10007517/p360a/abs6/s1 -/
def massnahmenAbs5Und6 (tag : Datum) (v : Verstoss) : Option (List Massnahme) :=
  seit fassung360a tag (match v with
    | .anlageprodukteWohlverhalten => [.oeffentlicheBekanntgabe, .einstellenUndNichtWiederholen]
    | .vertriebOhneEintragung | .nutztNichtEingetragene | .eintragungRechtswidrigErlangt
    | .paragraphen136a137bis138 | .standesregelnAndereProdukte => [.einstellenUndNichtWiederholen])

/-! ## Sätze -/

/-- **§ 360a Abs 1:** Nur rechtskräftig und nicht bei Ermittlungsmaßnahmen; außerhalb der Versicherungsvermittlung regelt der Absatz nichts. -/
theorem veroeffentlichung_erst_rechtskraeftig :
    let t := fassung360a
    veroeffentlichungspflicht t ⟨true, true, false⟩ = some (.gilt true) ∧ veroeffentlichungspflicht t ⟨true, false, false⟩ = some (.gilt false) ∧
    veroeffentlichungspflicht t ⟨true, true, true⟩ = some (.gilt false) ∧ veroeffentlichungspflicht t ⟨false, true, false⟩ = some .nichtGeregelt ∧
    mindestangaben t = some [.artUndWesenDesVerstosses, .identitaet] ∧
    veroeffentlichungspflicht ⟨2019, 1, 27⟩ ⟨true, true, false⟩ = none ∧ mindestangaben ⟨2019, 1, 27⟩ = none := by decide

/-- **§ 360a Abs 3:** Das Rechtsmittel wird bekannt gemacht, solange es noch offen ist; das Ergebnis, sobald es vorliegt. -/
theorem rechtsmittel_sofort_bekannt :
    let t := fassung360a
    bekanntmachungenAbs3 t true false false = some [.rechtsmittelEingelegt] ∧
    bekanntmachungenAbs3 t true true false = some [.rechtsmittelEingelegt, .ergebnisRechtsmittel] ∧
    bekanntmachungenAbs3 t false false false = some [] ∧ bekanntmachungenAbs3 t false true false = some [] ∧
    bekanntmachungenAbs3 t false false true = some [.frueherBekanntgemachteFuerUngueltigErklaert] ∧
    bekanntmachungenAbs3 ⟨2019, 1, 27⟩ true true true = none := by decide

/-- **§ 360a Abs 1 Satz 4:** Eine der beiden Voraussetzungen genügt. -/
theorem drei_wege :
    let t := fassung360a
    entscheidungsbedarf t .ja .nein = some (.einerDerDreiWege [.verschieben, .anonym, .absehen]) ∧
    entscheidungsbedarf t .nein .ja = some (.einerDerDreiWege [.verschieben, .anonym, .absehen]) ∧
    entscheidungsbedarf t .nein .nein = some .mitIdentitaet ∧ entscheidungsbedarf t .offen .nein = some .offen ∧
    entscheidungsbedarf ⟨2019, 1, 27⟩ .ja .ja = none := by decide

/-- Fünf Jahre nach Rechtskraft, samt Tag davor und danach; Korrektur bei Rechtswidrigkeit. -/
theorem nach_fuenf_jahren_weg :
    let t := fassung360a
    let rk : Datum := ⟨2027, 3, 1⟩
    darfNochStehen t rk ⟨2032, 3, 1⟩ false = some true ∧ darfNochStehen t rk ⟨2032, 3, 2⟩ false = some false ∧
    darfNochStehen t rk ⟨2028, 1, 1⟩ true = some false ∧ darfNochStehen ⟨2019, 1, 27⟩ rk rk false = none ∧
    korrektur t true true false = some .richtigstellen ∧ korrektur t true true true = some .widerrufenOderEntfernen ∧
    korrektur t true false true = some .nichtNachDiesemSatz ∧ korrektur t false true true = some .nichtNachDiesemSatz ∧
    einleitungBekanntzumachen t true = some (.gilt true) ∧ einleitungBekanntzumachen t false = some .nichtGeregelt ∧
    korrektur ⟨2019, 1, 27⟩ true true true = none := by decide

/-- **§ 360a Abs 5 und 6:** Nur beim Vertrieb von Versicherungsanlageprodukten wird auch öffentlich bekannt gegeben. -/
theorem unterlassungsanordnung :
    let t := fassung360a
    massnahmenAbs5Und6 t .anlageprodukteWohlverhalten = some [.oeffentlicheBekanntgabe, .einstellenUndNichtWiederholen] ∧
    massnahmenAbs5Und6 t .vertriebOhneEintragung = some [.einstellenUndNichtWiederholen] ∧
    massnahmenAbs5Und6 t .nutztNichtEingetragene = some [.einstellenUndNichtWiederholen] ∧
    massnahmenAbs5Und6 t .eintragungRechtswidrigErlangt = some [.einstellenUndNichtWiederholen] ∧
    massnahmenAbs5Und6 t .paragraphen136a137bis138 = some [.einstellenUndNichtWiederholen] ∧
    massnahmenAbs5Und6 t .standesregelnAndereProdukte = some [.einstellenUndNichtWiederholen] ∧
    massnahmenAbs5Und6 ⟨2019, 1, 27⟩ .vertriebOhneEintragung = none := by decide

set_option maxRecDepth 20000 in
/-- § 360a ab 28. Jänner 2019. -/
theorem beginn_360a :
    (mindestangaben ⟨2019, 1, 28⟩).isSome = true ∧ (mindestangaben ⟨2019, 1, 27⟩).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Veroeffentlichung360a

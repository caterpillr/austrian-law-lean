import AustrianLawLean.WaffG.Besitzverbot
import AustrianLawLean.WaffG.Dokumente
import AustrianLawLean.Grundlagen.Fristende

/-!
# Waffen im Nachlass (§ 43 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 43 (`NOR40271925`) in Kraft ab 28. April 2026.

* **Sofort melden:** Wer nach einem Todesfall Schusswaffen der Kategorie B oder C, verbotene Waffen oder Kriegsmaterial in Obhut hat, meldet das der Behörde. Das gilt auch, wenn jemand anderer erbt.
* **Zwölf Monate Zeit:** So lange kann der Erbe ab dem Erwerb des Eigentums nachweisen, dass er die Waffe besitzen darf. Er kann auch jemanden nennen, der sie haben darf.
* **Die Erbschaft genügt als Grund** für die Waffenbesitzkarte, wenn die Behörde die Waffe sichergestellt hat. Alter und Verlässlichkeit braucht man trotzdem.
* **Zu Hause behalten** darf man eine nicht sichergestellte Waffe ohne Bewilligung höchstens zwölf Monate. Unter 18 oder mit einem Waffenverbot geht das nicht.

Wie schnell zu melden ist, steht auch in `WaffG.Meldungen`. Herangezogen: §§ 11, 12 (Verbote, siehe `WaffG.Besitzverbot`), §§ 21, 35 (Waffenbesitzkarte, siehe `WaffG.Dokumente`), § 45 (minderwirksame Waffen).

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach § 43 WaffG und nach Waffen in der Verlassenschaft. Alle Entscheidungen betreffen frühere Fassungen; damals waren es sechs Monate, und Kategorie C war nicht erfasst.

* **VwGH 2005/03/0127** (Dokumentnummern `JWR_2005030127_20060328X01`, `JWR_2005030127_20060328X02`): Eine Meldung, »die mehr als zwei Tage nach Auffinden der Waffe im Nachlass erstattet wird«, ist ohne »besonderes unüberwindbares Hindernis« nicht mehr unverzüglich. Dass die Waffe im Tresor eines berechtigten Rechtsanwalts lag, ändert daran nichts.
* **VwGH 2005/03/0127** (Dokumentnummer `JWR_2005030127_20060328X05`): Wer einen Rechtsanwalt mit der Meldung beauftragt, muss nachfragen. Zwei Monate Zuwarten waren zu lang.
* **VwGH 2006/03/0114** (Dokumentnummer `JWR_2006030114_20080528X02`): Für verbotene Waffen und Kriegsmaterial »ändert sich daher auch im Erbfall nichts an der Rechtslage«. Es braucht eine Ausnahmebewilligung. Ebenso VwGH Ra 2024/03/0036 (`ECLI:AT:VWGH:2025:RA2024030036.L04`) zur geerbten Pumpgun, auch wenn der Erbe mit dem Verstorbenen damit Sport betrieben hat.
* **VwGH 2006/03/0076** (Dokumentnummer `JWR_2006030076_20090701X02`): Nach der damaligen Fassung half die Erleichterung nur, wenn »der Verstorbene den Gegenstand besitzen durfte«. Im heutigen Abs 4 steht diese Bedingung nicht mehr, nur noch bei der Entschädigung (Abs 3).

## Befunde

* **Melden muss, wer die Waffe hat** (`waffg_erbe_melden`), nicht wer erbt. Für Minderjährige meldet der gesetzliche Vertreter.
* **Luftdruckgewehre unter 6 mm und Säbel** sind nicht zu melden (`waffg_erbe_melden`).
* **Geerbt, aber zu jung** (`waffg_erbe_besitzkarte`): Eine Tochter von 23 bekommt für die Pistole ihres Vaters in der Regel keine Waffenbesitzkarte, weil dafür das 25. Lebensjahr gilt. Sie kann jemanden nennen, der die Pistole haben darf.
* **Mit Waffenverbot nicht behalten** (`waffg_erbe_verbote`): Die Frist von zwölf Monaten hilft dann nicht.
* **Kein Nachweis, keine genannte Person** (`waffg_erbe_ausfolgen`): Die sichergestellte Waffe fällt an den Bund. Entschädigung gibt es auf Verlangen, wenn der Verstorbene die Waffe haben durfte (`waffg_erbe_entschaedigung`).

## Auslegung

* **Nicht sichergestellt:** Abs 4 erleichtert die Bewilligung nur für einen „gemäß Abs. 1 sichergestellten“ Gegenstand. Die Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) macht diesen Unterschied nicht und sieht allgemein den Willen, das Erbe antreten zu wollen, als Rechtfertigung an. Das Modell sagt `offen`.
* **Langes Verfahren:** Nach Abs 5 ist die Waffe binnen zwei Wochen ab Rechtskraft abzuliefern oder zu überlassen, „spätestens binnen zwölf Monaten“. Ab wann diese zwölf Monate zählen, sagt der Satz nicht; das Modell zählt wie Abs 2 ab dem Erwerb des Eigentums. Die Vorlage 1996 will den Besitz bis zur Rechtskraft erlauben. Dauert das Verfahren länger, ist es `offen`.
* **Waffenverbot und Alter:** Abs 5 erlaubt den Besitz, wenn dem Erben „keine Bewilligung zum Besitz erteilt“ ist. Das Modell versteht das nur als Ersatz für die Bewilligung. Die Verbote der §§ 11, 11a und 12 bleiben. Abs 6 verweist für Minderjährige ausdrücklich auf § 11 Abs 2. Eine Entscheidung dazu wurde nicht gefunden.
* **Vor der Einantwortung** hat die Frist noch nicht begonnen. Das Modell erlaubt den Besitz so lange; die Behörde kann die Waffe aber sicherstellen oder die Verwahrung vorschreiben.
* **Bis zwei Tage:** Ob eine Meldung am ersten oder zweiten Tag „unverzüglich“ ist, hängt vom Fall ab; das Modell sagt `offen`.
* **Benannte Person:** Für die Nennung steht keine Frist im Gesetz. Fällt die Waffe an den Bund, ist es zu spät. Das Modell verlangt sie deshalb in derselben Frist.
* **Genug Plätze:** Nach dem Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP) sollen Erben ‚ausreichend zusätzliche Plätze‘ auf der Waffenbesitzkarte für alle Schusswaffen der Kategorie B im Nachlass bekommen.
* **Fristende:** Ist der letzte Tag ein Samstag, Sonntag oder Feiertag, zählt der nächste Werktag.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Vorher waren es sechs statt zwölf Monate, und für Kategorie C genügte die Registrierung. § 58 enthält keine eigene Übergangsregel für Erbfälle.

## Nicht modelliert

* Wem die Waffe nach dem Erbrecht gehört und wann (ABGB).
* Ausnahmebewilligungen für geerbte verbotene Waffen und Kriegsmaterial (§§ 17, 18); siehe `WaffG.Kategorien`.
* Das niedrigere Mindestalter für Jäger, Sportschützen, Soldaten und bestimmte Berufe bei `besitzkarteFuerErben`; siehe `WaffG.Dokumente` und `WaffG.AusnahmenVomWaffengesetz`.
* Strafen (§§ 50, 51).

@nicht-modelliert p43/abs1/satz2: Maßnahmen der Behörde zur Verwahrung
@nicht-modelliert p43/abs2/s1/satz1: Meldung nach § 28 durch die Behörde
@nicht-modelliert p43/abs3/satz3: Zuständigkeit für die Entschädigung bei Kriegsmaterial

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 43 WaffG, VwGH 2005/03/0127, 2006/03/0114, 2006/03/0076, Ra 2024/03/0036 | `waffg_erbe_melden`, `waffg_erbe_unverzueglich`, `waffg_erbe_grund`, `waffg_erbe_besitzkarte`, `waffg_erbe_nachweis`, `waffg_erbe_ausfolgen`, `waffg_erbe_entschaedigung`, `waffg_erbe_zu_hause`, `waffg_erbe_verbote`, `waffg_erbe_registrieren`

namespace AustrianLawLean.WaffG.WaffenErben

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open Dokumente (Entscheidung)
open Besitzverbot (Mensch erwachsen)

/-! ### Melden (§ 43 Abs 1 und 6) -/

/-- Was im Nachlass ist. -/
inductive Nachlassstueck where
  | kategorieB
  | kategorieC
  /-- Verbotene Waffe, zum Beispiel ein Schlagring oder eine Pumpgun. -/
  | verboten
  | kriegsmaterial
  /-- Minderwirksame Waffe nach § 45, etwa ein Luftdruckgewehr unter 6 mm oder ein Gewehr von 1860. § 43 gilt für sie nicht. -/
  | minderwirksam
  /-- Andere Waffe, etwa ein Säbel. -/
  | andereWaffe
  deriving DecidableEq, Repr

/-- Wo der Fund im Nachlass zu melden ist. -/
inductive Meldestelle where
  | keine
  | waffenbehoerde
  | militaerOderSicherheitsdienststelle
  deriving DecidableEq, Repr

/-- § 43 Abs 1: Wo ist es zu melden?
    * @key p43/abs1/satz1 -/
def Nachlassstueck.meldenBei : Nachlassstueck → Meldestelle
  | .kategorieB | .kategorieC | .verboten => .waffenbehoerde
  | .kriegsmaterial => .militaerOderSicherheitsdienststelle
  | .minderwirksam | .andereWaffe => .keine

/-- § 43 Abs 1: War die Meldung noch „unverzüglich“? `tage`: Tage, seit die Waffe im Nachlass gefunden wurde. `hindernis`: Ein besonderes unüberwindbares Hindernis stand im Weg.
    Nach mehr als zwei Tagen ist es ohne so ein Hindernis zu spät (VwGH 2005/03/0127). Davor kommt es auf den Fall an. -/
def unverzueglich (tage : Nat) (hindernis : Wertung) : Wertung :=
  if tage = 0 then ja else if tage ≤ 2 then offen else und hindernis offen

/-- Wer melden muss. -/
inductive Meldepflichtiger where
  | werDieWaffeHat
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 6: Wer muss melden? Es kommt auf die Obhut an, nicht darauf, wer erbt.
    * @key p43/abs6/satz1 -/
def werMeldet (alterDesObhutTraegers : Nat) : Meldepflichtiger := if alterDesObhutTraegers < 18 then .gesetzlicherVertreter else .werDieWaffeHat

/-! ### Bewilligung für Erben (§ 43 Abs 4) -/

/-- § 43 Abs 4 Satz 1: Genügt die Erbschaft als Grund für die Bewilligung? Der Wortlaut nennt nur sichergestellte Gegenstände. Für andere ist es `offen` (siehe „Auslegung“).
    * @key p43/abs4/satz1 -/
def Nachlassstueck.erbschaftGenuegt (stueck : Nachlassstueck) (sichergestellt : Bool) : Wertung :=
  match stueck with
  | .kategorieB | .kategorieC => if sichergestellt then ja else offen
  | _ => nein

/-- Bekommt der Erbe die Waffenbesitzkarte? Die Erbschaft ersetzt nur die Rechtfertigung. Alter und Verlässlichkeit braucht er wie jeder andere.
    `gefaehrdung`: Tatsachen sprechen für einen verfassungsgefährdenden Angriff (nur für Kategorie B). -/
def besitzkarteFuerErben (stueck : Nachlassstueck) (sichergestellt : Bool) (alter : Nat) (ewr verlaesslich : Bool) (gefaehrdung : Wertung) : Entscheidung :=
  let mit (grund : Bool) : Entscheidung := match stueck with
    | .kategorieB => Dokumente.waffenbesitzkarte { alter := alter, ewr := ewr, verlaesslich := verlaesslich, verfassungsgefaehrdung := gefaehrdung, sonstigeRechtfertigung := grund, berufErforderlich := nein, jagdErforderlich := nein }
    | .kategorieC => Dokumente.waffenbesitzkarteC alter verlaesslich grund nein
    | _ => .versagt
  match stueck.erbschaftGenuegt sichergestellt with
  | .ja => mit true
  | .nein => mit false
  | .offen => if mit true = mit false then mit true else .offen

/-! ### Fristen (§ 43 Abs 2 bis 5) -/

/-- Rechnerisches Ende der zwölf Monate ab dem Erwerb des Eigentums, in der Regel ab der Einantwortung. -/
def jahresfrist (eigentumSeit : Datum) : Datum := eigentumSeit.plusMonate 12

/-- § 43 Abs 2 Z 1 und Abs 4 Satz 2: Kann der Erbe seine Berechtigung noch nachweisen? `antrag`: Tag des Antrags. `entschieden`: Tag der Entscheidung darüber.
    * @key p43/abs2/z1
    * @key p43/abs4/satz2 -/
def nachweisMoeglich (eigentumSeit heute : Datum) (antrag entschieden : Option Datum) : Wertung :=
  let inDerFrist := rechtzeitigAvgOderArt5 (jahresfrist eigentumSeit)
  match antrag, entschieden with
  | none, _ => inDerFrist heute
  | some a, none => oder (inDerFrist heute) (inDerFrist a)
  | some a, some e => oder (inDerFrist heute) (und (inDerFrist a) (ofBool (Datum.le heute e)))

/-- Was mit sichergestellten Waffen geschieht. -/
inductive Ausgang where
  | anErben
  | anBenanntePerson
  /-- Die Behörde verwahrt sie weiter, weil die Frist noch läuft. -/
  | abwarten
  /-- Das Eigentum geht auf den Bund über (§ 43 Abs 3). -/
  | anBund
  deriving DecidableEq, Repr

/-- § 43 Abs 2 und 3: Wer bekommt die sichergestellte Waffe? `erbeBerechtigt`: Der Erbe hat in der Frist nachgewiesen, dass er sie besitzen darf.
    `benannterBerechtigt`: Er hat in der Frist jemanden genannt, der sie besitzen darf. `fristLaeuft`: siehe `nachweisMoeglich`.
    * @key p43/abs2/satz1
    * @key p43/abs2/z2
    * @key p43/abs3/satz1 -/
def ausfolgen (erbeBerechtigt benannterBerechtigt fristLaeuft : Bool) : Ausgang :=
  if benannterBerechtigt then .anBenanntePerson else if erbeBerechtigt then .anErben else if fristLaeuft then .abwarten else .anBund

/-- § 43 Abs 3: Bekommt der Erbe eine Entschädigung, wenn die Waffe an den Bund fällt?
    * @key p43/abs3/satz2 -/
def entschaedigung (verstorbenerDurfteBesitzen : Bool) (eigentumBundSeit verlangtAm : Datum) : Wertung :=
  und (ofBool verstorbenerDurfteBesitzen) (rechtzeitigAvgOderArt5 (eigentumBundSeit.plusMonate 12) verlangtAm)

/-! ### Darf die Waffe zu Hause bleiben? (§ 43 Abs 5) -/

/-- Stand eines Antrags auf eine Bewilligung. -/
inductive Antragsstand where
  | keiner
  | laeuft
  /-- Abgelehnt; `rechtskraft`: Tag, an dem die Ablehnung rechtskräftig wurde. -/
  | abgelehnt (rechtskraft : Datum)
  deriving DecidableEq, Repr

/-- § 43 Abs 5: Ist der Besitz ohne Bewilligung noch erlaubt? `eigentumSeit`: `none`, solange dem Erben die Waffe noch nicht gehört.
    Dauert das Verfahren länger als zwölf Monate, ist es `offen` (siehe „Auslegung“).
    * @key p43/abs5/satz1
    * @key p43/abs5/satz2 -/
def ohneBewilligungErlaubt (eigentumSeit : Option Datum) (heute : Datum) (antrag : Antragsstand) : Wertung :=
  match eigentumSeit with
  | none => ja
  | some seit =>
    let imJahr := rechtzeitigAvgOderArt5 (jahresfrist seit) heute
    match antrag with
    | .keiner => imJahr
    | .laeuft => oder imJahr offen
    | .abgelehnt r => und (rechtzeitigAvgOderArt5 (r.plusTage 14) heute) (oder imJahr offen)

/-- Wer eine Waffe aus einem Nachlass zu Hause hat. -/
structure Erbe extends Mensch where
  stueck : Nachlassstueck
  /-- Er darf solche Waffen schon besitzen, etwa ein Gewehr der Kategorie C mit gültiger Jagdkarte. -/
  berechtigt : Bool
  eigentumSeit : Option Datum
  antrag : Antragsstand
  deriving DecidableEq, Repr

/-- Als welche Sache das Stück bei den Verboten zählt. -/
def Nachlassstueck.sache : Nachlassstueck → Jugendliche.Sache
  | .kategorieB => .schusswaffe .b
  | .kategorieC => .schusswaffe .c
  | .verboten | .kriegsmaterial => .schusswaffe .a
  | .minderwirksam => .minderwirksam
  | .andereWaffe => .andereWaffe

/-- Darf er die nicht sichergestellte Waffe heute zu Hause haben? § 43 Abs 5 ersetzt nur die fehlende Bewilligung. Die Verbote unter 18 und bei einem Waffenverbot bleiben (siehe „Auslegung“).
    * @key p43/abs6/satz2 -/
def Erbe.darfBehalten (e : Erbe) (heute : Datum) : Wertung :=
  und (nicht (e.toMensch.verboten e.stueck.sache))
    (if e.berechtigt || e.stueck.meldenBei = .keine then ja else ohneBewilligungErlaubt e.eigentumSeit heute e.antrag)

/-- § 43 Abs 7: Ist die Registrierung eines Gewehrs der Kategorie C noch rechtzeitig?
    * @key p43/abs7 -/
def registrierungRechtzeitig (eigentumSeit registriertAm : Datum) : Wertung := rechtzeitigAvgOderArt5 (jahresfrist eigentumSeit) registriertAm

/-! ### Sätze -/

/-- Eine Erwachsene ohne Papiere hat seit 1. Februar 2027 die Pistole ihres Vaters geerbt. -/
def tochterMitPistole : Erbe := { erwachsen with stueck := .kategorieB, berechtigt := false, eigentumSeit := some ⟨2027, 2, 1⟩, antrag := .keiner }

/-- Befund: Pistole und Gewehr sind der Waffenbehörde zu melden, Kriegsmaterial der Polizei oder dem Bundesheer, das Luftdruckgewehr gar nicht. -/
theorem waffg_erbe_melden :
    Nachlassstueck.kategorieB.meldenBei = .waffenbehoerde ∧ Nachlassstueck.kategorieC.meldenBei = .waffenbehoerde ∧ Nachlassstueck.verboten.meldenBei = .waffenbehoerde ∧
    Nachlassstueck.kriegsmaterial.meldenBei = .militaerOderSicherheitsdienststelle ∧ Nachlassstueck.minderwirksam.meldenBei = .keine ∧ Nachlassstueck.andereWaffe.meldenBei = .keine ∧
    werMeldet 17 = .gesetzlicherVertreter ∧ werMeldet 18 = .werDieWaffeHat := by
  decide

/-- Befund: Mehr als zwei Tage nach dem Auffinden ist die Meldung im Regelfall zu spät, auch wenn die Waffe gut verwahrt ist. -/
theorem waffg_erbe_unverzueglich :
    unverzueglich 0 nein = ja ∧ unverzueglich 1 nein = offen ∧ unverzueglich 2 nein = offen ∧ unverzueglich 3 nein = nein ∧ unverzueglich 3 ja = offen ∧ unverzueglich 3 offen = offen := by
  decide

/-- Befund: Für sichergestellte Pistolen und Gewehre genügt die Erbschaft als Grund für die Bewilligung, für verbotene Waffen und Kriegsmaterial nicht. -/
theorem waffg_erbe_grund :
    Nachlassstueck.kategorieB.erbschaftGenuegt true = ja ∧ Nachlassstueck.kategorieC.erbschaftGenuegt true = ja ∧ Nachlassstueck.kategorieB.erbschaftGenuegt false = offen ∧ Nachlassstueck.kategorieC.erbschaftGenuegt false = offen ∧
    Nachlassstueck.verboten.erbschaftGenuegt true = nein ∧ Nachlassstueck.kriegsmaterial.erbschaftGenuegt true = nein ∧ Nachlassstueck.minderwirksam.erbschaftGenuegt true = nein := by
  decide

/-- Befund: Auch wer erbt, bekommt die Waffenbesitzkarte für eine Pistole in der Regel erst ab 25, für ein Gewehr der Kategorie C ab 21. -/
theorem waffg_erbe_besitzkarte :
    besitzkarteFuerErben .kategorieB true 25 true true nein = .anspruch ∧ besitzkarteFuerErben .kategorieB true 24 true true nein = .versagt ∧ besitzkarteFuerErben .kategorieB true 25 true false nein = .versagt ∧
    besitzkarteFuerErben .kategorieB true 25 false true nein = .ermessen ∧ besitzkarteFuerErben .kategorieB true 25 true true offen = .offen ∧ besitzkarteFuerErben .kategorieB false 25 true true nein = .offen ∧ besitzkarteFuerErben .kategorieB false 24 true true nein = .versagt ∧
    besitzkarteFuerErben .kategorieC true 21 true true nein = .anspruch ∧ besitzkarteFuerErben .kategorieC true 20 true true nein = .versagt ∧ besitzkarteFuerErben .kategorieC false 21 true true nein = .offen ∧ besitzkarteFuerErben .kategorieC true 21 true false nein = .versagt ∧
    besitzkarteFuerErben .verboten true 40 true true nein = .versagt := by
  decide

/-- Befund: Der Erbe hat zwölf Monate für den Nachweis. Ein Antrag in dieser Zeit verlängert die Frist bis zur Entscheidung, ein verspäteter nicht. Endet die Frist an einem Samstag, geht es noch am Montag. -/
theorem waffg_erbe_nachweis :
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ none none = ja ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ none none = nein ∧
    nachweisMoeglich ⟨2027, 1, 15⟩ ⟨2028, 1, 17⟩ none none = ja ∧ nachweisMoeglich ⟨2027, 1, 15⟩ ⟨2028, 1, 18⟩ none none = nein ∧
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 2⟩ (some ⟨2028, 2, 1⟩) none = ja ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 2⟩ (some ⟨2028, 2, 2⟩) none = nein ∧
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 2⟩ (some ⟨2028, 1, 3⟩) (some ⟨2028, 5, 2⟩) = ja ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 3⟩ (some ⟨2028, 1, 3⟩) (some ⟨2028, 5, 2⟩) = nein ∧
    nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2028, 5, 2⟩ (some ⟨2028, 2, 2⟩) (some ⟨2028, 5, 2⟩) = nein ∧ nachweisMoeglich ⟨2027, 2, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 3, 1⟩) (some ⟨2027, 6, 1⟩) = ja := by
  decide +kernel

/-- Befund: Der Erbe kann auch jemand anderen nennen, der die Waffe haben darf. Sonst fällt sie nach Ablauf der Frist an den Bund. -/
theorem waffg_erbe_ausfolgen :
    ausfolgen true false true = .anErben ∧ ausfolgen true false false = .anErben ∧ ausfolgen false true true = .anBenanntePerson ∧ ausfolgen true true true = .anBenanntePerson ∧ ausfolgen false false true = .abwarten ∧ ausfolgen false false false = .anBund := by
  decide

/-- Befund: Eine Entschädigung gibt es nur, wenn der Verstorbene die Waffe haben durfte, und nur auf Verlangen binnen zwölf Monaten. -/
theorem waffg_erbe_entschaedigung :
    entschaedigung true ⟨2028, 3, 1⟩ ⟨2029, 3, 1⟩ = ja ∧ entschaedigung true ⟨2028, 3, 1⟩ ⟨2029, 3, 2⟩ = nein ∧ entschaedigung false ⟨2028, 3, 1⟩ ⟨2028, 4, 3⟩ = nein := by
  decide +kernel

/-- Befund: Ohne Bewilligung darf die Waffe höchstens zwölf Monate zu Hause bleiben. Nach einer Ablehnung sind es zwei Wochen ab Rechtskraft. -/
theorem waffg_erbe_zu_hause :
    tochterMitPistole.darfBehalten ⟨2028, 2, 1⟩ = ja ∧ tochterMitPistole.darfBehalten ⟨2028, 2, 2⟩ = nein ∧ { tochterMitPistole with eigentumSeit := none }.darfBehalten ⟨2028, 2, 2⟩ = ja ∧
    { tochterMitPistole with antrag := .laeuft }.darfBehalten ⟨2028, 2, 1⟩ = ja ∧ { tochterMitPistole with antrag := .laeuft }.darfBehalten ⟨2028, 2, 2⟩ = offen ∧
    { tochterMitPistole with antrag := .abgelehnt ⟨2027, 6, 1⟩ }.darfBehalten ⟨2027, 6, 15⟩ = ja ∧ { tochterMitPistole with antrag := .abgelehnt ⟨2027, 6, 1⟩ }.darfBehalten ⟨2027, 6, 16⟩ = nein ∧
    { tochterMitPistole with antrag := .abgelehnt ⟨2028, 6, 1⟩ }.darfBehalten ⟨2028, 6, 14⟩ = offen ∧ { tochterMitPistole with berechtigt := true }.darfBehalten ⟨2030, 1, 1⟩ = ja := by
  decide +kernel

/-- Befund: Unter 18 oder mit einem Waffenverbot darf auch ein Erbe die Waffe nicht behalten. Das gilt auch für das Luftdruckgewehr. -/
theorem waffg_erbe_verbote :
    { tochterMitPistole with alter := 17 }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧ { tochterMitPistole with alter := 18 }.darfBehalten ⟨2027, 3, 1⟩ = ja ∧ { tochterMitPistole with waffenverbot := true }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧
    { tochterMitPistole with waffenverbot := true, berechtigt := true }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧ { tochterMitPistole with stueck := .minderwirksam }.darfBehalten ⟨2030, 1, 1⟩ = ja ∧ { tochterMitPistole with stueck := .andereWaffe }.darfBehalten ⟨2030, 1, 1⟩ = ja ∧
    { tochterMitPistole with stueck := .minderwirksam, waffenverbot := true }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧ { tochterMitPistole with alter := 16, ausnahme := some .jagd, stueck := .kategorieC }.darfBehalten ⟨2027, 3, 1⟩ = ja ∧
    { tochterMitPistole with alter := 16, ausnahme := some .jagd }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧ { tochterMitPistole with alter := 16, ausnahme := some .jagd, stueck := .verboten }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧
    { tochterMitPistole with alter := 16, ausnahme := some .jagd, stueck := .minderwirksam }.darfBehalten ⟨2027, 3, 1⟩ = ja ∧ { tochterMitPistole with alter := 16, ausnahme := some .jagd, stueck := .andereWaffe }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧
    { tochterMitPistole with stueck := .verboten }.darfBehalten ⟨2028, 2, 2⟩ = nein ∧ { tochterMitPistole with stueck := .kriegsmaterial }.darfBehalten ⟨2028, 2, 2⟩ = nein := by
  decide +kernel

/-- § 43 Abs 7: Ein geerbtes Gewehr der Kategorie C ist binnen zwölf Monaten zu registrieren. -/
theorem waffg_erbe_registrieren :
    registrierungRechtzeitig ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ = ja ∧ registrierungRechtzeitig ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ = nein := by
  decide +kernel

end AustrianLawLean.WaffG.WaffenErben

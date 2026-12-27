import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Was Schüler selbst dürfen, was die Eltern tun und wer den Brief bekommt (§§ 67 bis 69, 72, 72a SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 67 (`NOR40212114`), § 68 (`NOR40212124`), § 69 (`NOR40212116`), § 72 (`NOR40212118`), § 72a (`NOR40264636`).

* **Grundsatz:** Für minderjährige Schüler handeln die Eltern.
* **Ab der 9. Schulstufe:** Der Schüler kann viele Anträge selbst stellen und sich etwa selbst entschuldigen. Die Eltern müssen davon nachweislich wissen. Sie können darauf schriftlich verzichten.
* **Die Liste ist abschließend.** Der Widerspruch gegen Noten oder das Nichtaufsteigen steht nicht darauf. Ihn müssen die Eltern erheben.
* **Tut der Schüler nichts,** dürfen die Eltern handeln, nach dem Ende einer Frist noch drei Werktage lang.
* **Bescheide und Entscheidungen** gehen an die Eltern, nachweislich. Eine Nachricht in einer privaten App genügt nicht.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §67` bis `§69`, `§72`, `§72a` und dieselben mit `SchUG 1986` beim VwGH, `SchulunterrichtsG` beim VfGH, `SchUG` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): § 67 beim VwGH 5 und 2 Treffer, beim BVwG 6; § 68 beim VwGH 4 und 2; § 72 beim BVwG 7; § 72a beim BVwG 2; sonst keine. Gelesen sind die hier genannten.

* **VwGH 84/10/0272, 10. 6. 1985** (`ECLI:AT:VWGH:1985:1984100272.X03`): § 68 enthält »eine abschließende Aufzählung«. Ein Rechtsmittel gegen das Nichtaufsteigen gehört nicht dazu. Ebenso VwGH 88/10/0208, 26. 6. 1989 (`ECLI:AT:VWGH:1989:1988100208.X03`).
* **VwGH 88/10/0208, 26. 6. 1989** (`ECLI:AT:VWGH:1989:1988100208.X04`): Wird das Nichtaufsteigen nur dem minderjährigen Schüler verkündet, ist die Entscheidung »rechtlich nicht existent geworden«. Die Eltern treten als Vertreter auf. Im eigenen Namen können sie nicht Beschwerde erheben (`ECLI:AT:VWGH:1989:1988100208.X01`).
* **BVwG W277 2317256-1, 5. 9. 2025** (`ECLI:AT:BVWG:2025:W277.2317256.1.00`): Hat ein minderjähriger Schüler selbst Widerspruch erhoben, muss die Behörde den Eltern zuerst Gelegenheit geben, ihn zu genehmigen. Sie darf ihn nicht gleich zurückweisen.
* **BVwG W227 2318711-2, 8. 9. 2026** (`ECLI:AT:BVWG:2026:W227.2318711.2.00`): Eine Nachricht über »SchoolFox« ist keine nachweisliche Zustellung, auch nicht mit Lesebestätigung. Die Frist beginnt dann erst, wenn die Entscheidung den Eltern tatsächlich zugekommen ist. Das muss die Behörde beweisen.

## Zweifel

* **Drei Werktage (§ 69):** Ob der Samstag und der Karfreitag als Werktage zählen, sagt das Gesetz nicht. Liegt so ein Tag dazwischen, ist das Ende `offen`.
* **Handeln beide (§ 69):** Die Handlung der Eltern geht vor, wenn der Schüler untätig war. Hat der Schüler schon gehandelt, sind die Eltern in dieser Sache nicht mehr befugt; so liest das Modell den ersten Satz.

## Nicht modelliert

* Elektronische Kommunikation (§ 70a, `NOR40230639`): Nach Abs 1 können auch Zustellungen elektronisch erfolgen. Das ersetzt den Nachweis nach §§ 72 und 72a nicht. Abs 1 bis 3 ändern sich am 1. September 2027.
* @nicht-modelliert 10009600/p72/abs3/satz3: Vermerk zur Novelle, keine Regel.
* @nicht-modelliert 10009600/p72a/abs1/satz2: Hinweis per E-Mail auf eine Zustellung im Bildungsportal.
* @nicht-modelliert 10009600/p72a/abs1/satz3: Eine falsche E-Mail-Adresse ändert an der Zustellung nichts.
* @nicht-modelliert 10009600/p72a/abs3: Archiv für Urkunden im Bildungsportal.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 67 bis 69, 72, 72a SchUG: selbständiges Handeln ab der 9. Schulstufe, Eltern, Zustellung | `selbst_ab_neunter_stufe`, `aufsteigen_nur_eltern`, `drei_werktage`, `eltern_gehen_vor`, `app_ist_keine_zustellung`

namespace AustrianLawLean.SchUG.Handlungsfaehigkeit

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (Ende Regel argKalender)

/-- Worum es geht: die 24 Angelegenheiten des § 68 und alles andere. -/
inductive Angelegenheit where
  /-- lit a: Befreiung von Pflichtgegenständen für außerordentliche Schüler (§ 4 Abs 4). -/
  | befreiungAusserordentlich
  /-- lit b: Aufnahmsprüfung im Herbst oder später. -/
  | aufnahmspruefungSpaeter
  /-- lit c: Zeugnis über die Aufnahmsprüfung. -/
  | aufnahmspruefungZeugnis
  /-- lit d: Wahl und Wechsel von Wahlpflichtfächern und Fremdsprachen, Befreiung von Fächern. -/
  | faecherwahl
  /-- lit e: Freigegenstände, unverbindliche Übungen, Förderunterricht. -/
  | freigegenstand
  /-- lit f: Anmeldung zu schulbezogenen Veranstaltungen. -/
  | veranstaltung
  /-- lit g: Beurteilung bei fremder Muttersprache. -/
  | beurteilungFremdsprachig
  /-- lit h: Aufschub der Feststellungsprüfung, Wiederholung der Nachtragsprüfung. -/
  | nachtragspruefung
  /-- lit i: Prüfung über praktischen Unterricht. -/
  | praktischePruefung
  /-- lit j: vorläufiges Jahreszeugnis. -/
  | vorlaeufigesZeugnis
  /-- lit k: Schulbesuchsbestätigung. -/
  | besuchsbestaetigung
  /-- lit l: Beurteilung als außerordentlicher Schüler. -/
  | beurteilungAusserordentlich
  /-- lit m: Überspringen einer Schulstufe. -/
  | ueberspringen
  /-- lit n: freiwilliges Wiederholen einer Schulstufe. -/
  | wiederholen
  /-- lit o: Aufschub der Aufnahmsprüfung beim Übertritt. -/
  | aufschubUebertritt
  /-- lit p: Verlängerung der Höchstdauer. -/
  | hoechstdauer
  /-- lit q: erster Antritt zur Matura im nächsten Termin. -/
  | maturaNaechsterTermin
  /-- lit r: Wiederholung von Teilen der Matura. -/
  | maturaWiederholung
  /-- lit s: Zusatzprüfungen zur Matura. -/
  | zusatzpruefung
  /-- lit t: Zulassung zur Externistenprüfung und ihrer Wiederholung. -/
  | externistenpruefung
  /-- lit u: Entschuldigung und Erlaubnis zum Fernbleiben. -/
  | fernbleiben
  /-- lit v: Nostrifikation ausländischer Zeugnisse. -/
  | nostrifikation
  /-- lit w: Ersatz für ein verlorenes Zeugnis. -/
  | verlorenesZeugnis
  /-- lit x: Zustimmung zum niedrigeren Leistungsniveau in der Berufsschule. -/
  | niedrigeresNiveau
  /-- Alles, was nicht auf der Liste steht, etwa ein Widerspruch oder die Abmeldung von der Schule. -/
  | andere
  deriving DecidableEq, Repr

/-- § 68 lit a bis x: Steht die Angelegenheit auf der Liste?
    * @key 10009600/p68/lita
    * @key 10009600/p68/litb
    * @key 10009600/p68/litc
    * @key 10009600/p68/litd
    * @key 10009600/p68/lite
    * @key 10009600/p68/litf
    * @key 10009600/p68/litg
    * @key 10009600/p68/lith
    * @key 10009600/p68/liti
    * @key 10009600/p68/litj
    * @key 10009600/p68/litk
    * @key 10009600/p68/litl
    * @key 10009600/p68/litm
    * @key 10009600/p68/litn
    * @key 10009600/p68/lito
    * @key 10009600/p68/litp
    * @key 10009600/p68/litq
    * @key 10009600/p68/litr
    * @key 10009600/p68/lits
    * @key 10009600/p68/litt
    * @key 10009600/p68/litu
    * @key 10009600/p68/litv
    * @key 10009600/p68/litw
    * @key 10009600/p68/litx -/
def aufDerListe (a : Angelegenheit) : Bool := a != .andere

/-- Was die Eltern wissen oder erklärt haben. -/
structure Kenntnis where
  /-- Die Eltern haben nachweislich von dieser Handlung erfahren. -/
  nachgewiesen : Bool
  /-- Die Eltern haben gegenüber dem Klassenvorstand schriftlich für diese Angelegenheit verzichtet und das nicht schriftlich widerrufen. -/
  verzichtet : Bool
  deriving DecidableEq, Repr

/-- § 68 Satz 1 bis 3: Ist die Voraussetzung der Kenntnisnahme erfüllt? An Berufsschulen mit Lehrgängen entfällt sie. Auf die Kenntnis vom niedrigeren Leistungsniveau (lit x) kann man nicht verzichten.
    * @key 10009600/p68/t1/satz2
    * @key 10009600/p68/t1/satz3 -/
def kenntnisErfuellt (berufsschuleMitLehrgaengen : Bool) (k : Kenntnis) (a : Angelegenheit) : Bool :=
  berufsschuleMitLehrgaengen || k.nachgewiesen || (k.verzichtet && a != .niedrigeresNiveau)

/-- § 67 und § 68 Satz 1: Kann der Schüler in dieser Sache selbst handeln? `entscheidungsfaehig`: Er kann verstehen, worum es geht, und danach handeln.
    * @key 10009600/p67
    * @key 10009600/p68/t1/satz1 -/
def handeltSelbst (volljaehrig : Bool) (schulstufe : Nat) (entscheidungsfaehig : Wertung) (berufsschuleMitLehrgaengen : Bool) (k : Kenntnis) (a : Angelegenheit) : Wertung :=
  if volljaehrig then .ja
  else if 9 ≤ schulstufe && aufDerListe a && kenntnisErfuellt berufsschuleMitLehrgaengen k a then entscheidungsfaehig
  else .nein

/-! ### Untätigkeit des Schülers (§ 69) -/

/-- Der dritte Tag nach `t`, für den `frei` nicht gilt; gesucht wird in den nächsten 20 Tagen. -/
def dritterWerktag (frei : Nat → Bool) (t : Nat) : Nat := (((List.range 20).map (t + 1 + ·)).filter (!frei ·))[2]?.getD t

/-- § 69 Satz 2: Bis wann die Eltern noch handeln können, wenn die Frist des Schülers am Tag `fristende` abgelaufen ist: drei Werktage danach. Früheste Lesart: Samstag und Karfreitag sind Werktage; späteste: sie sind es nicht.
    * @key 10009600/p69/t1/satz2 -/
def elternBis (fristende : Datum) : Ende :=
  Ende.aus (dritterWerktag (Regel.abgb903.frei argKalender false) fristende.toTag) (dritterWerktag (Regel.art5.frei argKalender true) fristende.toTag)

/-- Wer gehandelt hat. -/
inductive Ablauf where
  | nurSchueler
  | nurEltern
  | zuerstSchueler
  | zuerstEltern
  deriving DecidableEq, Repr

/-- Wessen Handlung zählt. -/
inductive Wer where
  | schueler
  | eltern
  deriving DecidableEq, Repr

/-- § 69 Satz 1 und 3: Wessen Handlung zählt, wenn der Schüler in dieser Sache selbst handeln darf? `religionBerufsschule`: Anmeldung zum Freigegenstand Religion an einer Berufsschule.
    * @key 10009600/p69/t1/satz1
    * @key 10009600/p69/t1/satz3 -/
def massgeblich (religionBerufsschule : Bool) : Ablauf → Wer
  | .nurSchueler | .zuerstSchueler => .schueler
  | .nurEltern => .eltern
  | .zuerstEltern => if religionBerufsschule then .schueler else .eltern

/-! ### Zustellung (§§ 72, 72a) -/

/-- Wer eine schriftliche Entscheidung bekommt. -/
structure Empfaenger where
  schueler : Bool
  eltern : Bool
  deriving DecidableEq, Repr

/-- § 72 Abs 1 und 3: An wen ist zuzustellen? `schuelerBefugt`: Er darf in dieser Sache selbst handeln (`handeltSelbst`). `elternVerlangen`: Die Eltern haben rechtzeitig verlangt, auch selbst zugestellt zu bekommen.
    * @key 10009600/p72/abs1
    * @key 10009600/p72/abs3/satz1 -/
def empfaenger (volljaehrig schuelerBefugt elternVerlangen : Bool) : Empfaenger :=
  if volljaehrig then ⟨true, false⟩ else if schuelerBefugt then ⟨true, elternVerlangen⟩ else ⟨false, true⟩

/-- § 72 Abs 3 Satz 2 mit § 74: Bis wann die Eltern das verlangen können: zwei Wochen ab Beginn des Schuljahres.
    * @key 10009600/p72/abs3/satz2 -/
def verlangenBis (schuljahresbeginn : Datum) : Ende := Regel.art5.ende argKalender (schuljahresbeginn.toTag + 14)

/-- Wie die Entscheidung zu den Eltern kommt. -/
inductive Weg where
  /-- Mit einem Zustellnachweis, etwa eingeschrieben mit Rückschein. -/
  | mitNachweis
  /-- Der Schüler bringt sie mit. `bestaetigt`: Die Eltern haben den Empfang schriftlich bestätigt. -/
  | ueberSchueler (bestaetigt : Bool)
  /-- Über einen zugelassenen elektronischen Zustelldienst. -/
  | zustelldienst
  /-- Über das Bildungsportal des Ministeriums. -/
  | bildungsportal
  /-- Über eine private App der Schule. -/
  | privateApp
  deriving DecidableEq, Repr

/-- § 72 Abs 1 und 2, § 72a Abs 1 und 2: Ist das eine nachweisliche Zustellung, wie sie für Entscheidungen nach § 70 Abs 1 und § 71 Abs 2 nötig ist?
    * @key 10009600/p72/abs2
    * @key 10009600/p72a/abs1/satz1
    * @key 10009600/p72a/abs2 -/
def nachweislich : Weg → Bool
  | .mitNachweis | .zustelldienst => true
  | .ueberSchueler b => b
  | .bildungsportal | .privateApp => false

/-! ### Sätze -/

/-- **Ab der 9. Schulstufe:** Eine Schülerin der 5. Klasse Gymnasium entschuldigt sich selbst, wenn die Eltern davon wissen oder verzichtet haben. In der 4. Klasse geht das nicht. An Berufsschulen mit Lehrgängen müssen die Eltern nichts wissen. -/
theorem selbst_ab_neunter_stufe :
    handeltSelbst false 9 .ja false ⟨true, false⟩ .fernbleiben = .ja ∧ handeltSelbst false 9 .ja false ⟨false, true⟩ .fernbleiben = .ja ∧
    handeltSelbst false 9 .ja false ⟨false, false⟩ .fernbleiben = .nein ∧ handeltSelbst false 8 .ja false ⟨true, true⟩ .fernbleiben = .nein ∧
    handeltSelbst false 10 .ja true ⟨false, false⟩ .freigegenstand = .ja ∧ handeltSelbst false 9 .nein false ⟨true, false⟩ .fernbleiben = .nein ∧
    handeltSelbst false 9 .offen false ⟨true, false⟩ .fernbleiben = .offen := by decide

/-- **Was nicht auf der Liste steht, etwa ein Widerspruch, machen bei Minderjährigen immer die Eltern.** Volljährige handeln immer selbst. -/
theorem aufsteigen_nur_eltern (stufe : Nat) (e : Wertung) (b v : Bool) (k : Kenntnis) (a : Angelegenheit) :
    handeltSelbst false stufe e b k .andere = .nein ∧ handeltSelbst true stufe e v k a = .ja := by
  simp [handeltSelbst, aufDerListe]

/-- **Niedrigeres Leistungsniveau:** Hier hilft ein Verzicht der Eltern nicht, sie müssen davon wissen. -/
theorem verzicht_nicht_beim_niveau :
    handeltSelbst false 10 .ja false ⟨false, true⟩ .niedrigeresNiveau = .nein ∧ handeltSelbst false 10 .ja false ⟨true, true⟩ .niedrigeresNiveau = .ja := by decide

/-- **Drei Werktage für die Eltern:** Endet die Frist am Montag, 11. Jänner 2027, können sie bis Donnerstag, 14. Jänner, handeln. Endet sie am Donnerstag, ist offen, ob bis Montag oder Dienstag. Vor Weihnachten zählen die Feiertage nicht: vom 22. Dezember 2026 bis Montag, 28. Dezember. -/
theorem drei_werktage :
    elternBis ⟨2027, 1, 11⟩ = .am (Datum.toTag ⟨2027, 1, 14⟩) ∧ elternBis ⟨2027, 1, 14⟩ = .offen (Datum.toTag ⟨2027, 1, 18⟩) (Datum.toTag ⟨2027, 1, 19⟩) ∧
    elternBis ⟨2026, 12, 22⟩ = .am (Datum.toTag ⟨2026, 12, 28⟩) ∧ elternBis ⟨2027, 3, 23⟩ = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) := by decide +kernel

/-- **Eltern gehen vor,** wenn der Schüler untätig war. Bei der Anmeldung zu Religion an der Berufsschule kann er danach noch anders entscheiden. -/
theorem eltern_gehen_vor :
    massgeblich false .zuerstEltern = .eltern ∧ massgeblich true .zuerstEltern = .schueler ∧ massgeblich false .zuerstSchueler = .schueler ∧
    massgeblich false .nurSchueler = .schueler ∧ massgeblich true .nurEltern = .eltern := by decide

/-- **Wer den Brief bekommt:** bei Minderjährigen die Eltern. Darf der Schüler selbst handeln, bekommt ihn der Schüler, die Eltern nur auf Verlangen. -/
theorem schulentscheidung_empfaenger :
    empfaenger false false false = ⟨false, true⟩ ∧ empfaenger false true false = ⟨true, false⟩ ∧ empfaenger false true true = ⟨true, true⟩ ∧ empfaenger true false true = ⟨true, false⟩ := by decide

/-- Beginnt das Schuljahr am Montag, 7. September 2026, können die Eltern das bis 21. September verlangen, bei einem Beginn am Dienstag bis 22. September. -/
theorem verlangen_beispiel :
    verlangenBis ⟨2026, 9, 7⟩ = .am (Datum.toTag ⟨2026, 9, 21⟩) ∧ verlangenBis ⟨2026, 9, 8⟩ = .am (Datum.toTag ⟨2026, 9, 22⟩) := by decide +kernel

/-- **Eine App ist keine Zustellung:** Eine private App genügt nicht, das Bildungsportal auch nicht. Bringt das Kind die Entscheidung mit, müssen die Eltern den Empfang schriftlich bestätigen. -/
theorem app_ist_keine_zustellung :
    nachweislich .privateApp = false ∧ nachweislich .bildungsportal = false ∧ nachweislich (.ueberSchueler false) = false ∧ nachweislich (.ueberSchueler true) = true ∧
    nachweislich .mitNachweis = true ∧ nachweislich .zustelldienst = true := by decide

end AustrianLawLean.SchUG.Handlungsfaehigkeit

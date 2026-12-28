import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bildschirmarbeit: Pausen, Augenuntersuchung, Brille, Homeoffice (§§ 67, 68 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 67 (`NOR40144429`), § 68 (`NOR40026465`).

Dazu aus der Bildschirmarbeitsverordnung (BGBl. II Nr. 124/1998): § 1 (`NOR12115552`), § 10 (`NOR12115561`), § 11 (`NOR12115562`), § 12 (`NOR12115563`).

* **Wer die Rechte hat:** alle, die im Schnitt mehr als zwei Stunden ohne Unterbrechung oder mehr als drei Stunden am Tag am Bildschirm arbeiten.
* **Pausen:** nach 50 Minuten am Bildschirm 10 Minuten Pause oder eine andere Tätigkeit, die entlastet. Das gilt nicht, wenn jemand am Tag höchstens zwei Stunden ohne Unterbrechung am Bildschirm arbeitet. Die Pausen sind Arbeitszeit.
* **Augen:** Untersuchung vor Beginn, dann alle drei Jahre und bei Beschwerden durch die Bildschirmarbeit. Der Arbeitgeber zahlt.
* **Bildschirmbrille:** wenn sie nach der Untersuchung nötig ist und eine normale Brille nicht genügt. Der Arbeitgeber zahlt, was die Sozialversicherung nicht übernimmt.
* **Homeoffice:** Geräte vom Arbeitgeber müssen ergonomisch sein. Einen Tisch und einen Sessel muss er dort nicht bereitstellen.
* **Seit wann:** § 67 gilt in dieser Fassung seit 1. Jänner 2013, § 68 seit 1. Jänner 2002. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §67` und `§68`. Der VfGH hat keinen Treffer.

* **OGH 5. 11. 1996, 10 ObS 2355/96p** (RS0106682): »Bei zweistündigen oder mehrstündigen Arbeitsperioden am Bildschirmgerät ist etwa nach fünfzig Minuten eine Pause oder andere Tätigkeit in der Dauer von zehn Minuten vorzusehen.« Das war vor der Verordnung.
* **OGH 6. 9. 2000, 9 ObA 63/00f** (RS0114096): Vom Arbeitgeber gibt es nur den Teil der Kosten einer Bildschirmbrille, der den Tarif der Sozialversicherung übersteigt.
* **VwGH 7. 8. 2002, 99/08/0101, und 24. 7. 2013, 2011/11/0196:** Beide betreffen das Nachtschwerarbeitsgesetz. Wer nur Anzeigen überwacht, leistet danach keine Arbeit mit dem Bildschirmgerät. Für die Rechte nach dem ASchG ist das nicht entschieden.

## Zweifel

* **Genau zwei Stunden:** Der OGH nennt Pausen schon ab zwei Stunden. Die Verordnung nimmt höchstens zwei Stunden aus. Das Modell folgt der Verordnung, sie ist jünger.
* **Pause verschieben:** Wenn die Arbeit es erfordert, darf die Pause in die zweite Stunde rutschen. Bis zu welcher Minute, sagt die Verordnung nicht.
* **Laptop nur ab und zu am Arbeitsplatz:** Die Regeln über Ergonomie gelten für tragbare Geräte nur, wenn sie regelmäßig am Arbeitsplatz verwendet werden. Bei seltener Verwendung ist das Ergebnis `nein`. Allgemeine Schutzpflichten gelten weiter.

## Nicht modelliert

* @nicht-modelliert 10008910/p67/abs1: Begriffe Bildschirmgerät und Bildschirmarbeitsplatz.
* @nicht-modelliert 10008910/p68/abs1: Gefahren für Augen, Körper und Psyche ermitteln, siehe `ASchG.Gefahrenermittlung`.
* @nicht-modelliert 10008910/p68/abs2/z1: Software passt zur Aufgabe.
* @nicht-modelliert 10008910/p68/abs2/z2: Software ist benutzerfreundlich.
* @nicht-modelliert 10008910/p68/abs2/z3: Software zeigt, was gerade abläuft.
* @nicht-modelliert 10008910/p68/abs2/z4: Format und Tempo der Anzeige.
* @nicht-modelliert 10008910/p68/abs2/z5: Ergonomie der Informationsverarbeitung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 67, 68 ASchG: Pausen bei Bildschirmarbeit, Augenuntersuchung alle drei Jahre, Bildschirmbrille, Homeoffice | `rechte_ab_zwei_oder_drei_stunden`, `zehn_minuten_nach_fuenfzig`, `brille_zahlt_der_arbeitgeber`, `homeoffice_ohne_tisch`

namespace AustrianLawLean.ASchG.Bildschirmarbeit

open Grundlagen Grundlagen.Wertung

/-- § 68 Abs 3 mit § 1 Abs 4 der Bildschirmarbeitsverordnung: Ist die Arbeit am Bildschirm ein nicht unwesentlicher Teil der normalen Arbeit? Beide Angaben in Minuten und im Durchschnitt: `amStueck` ohne Unterbrechung, `amTag` insgesamt.
    * @key 10008910/p68/abs3/satz1 -/
def nichtUnwesentlich (amStueck amTag : Nat) : Bool := amStueck > 120 || amTag > 180

/-- Gerät oder Einrichtung nach § 67. -/
inductive Geraet where
  /-- Gewöhnlicher Bildschirmarbeitsplatz. -/
  | arbeitsplatz
  /-- Laptop oder Tablet. `regelmaessig`: Es wird regelmäßig am Arbeitsplatz eingesetzt. -/
  | tragbar (regelmaessig : Bool)
  /-- Abs 5 Z 1: Fahrer- oder Bedienungsstand eines Fahrzeugs. -/
  | fahrzeugstand
  /-- Abs 5 Z 1: Bedienungsstand einer Maschine. -/
  | maschinenstand
  /-- Abs 5 Z 2: Anlage an Bord eines Verkehrsmittels. -/
  | bordanlage
  /-- Abs 5 Z 3: Gerät, das hauptsächlich die Öffentlichkeit benutzt, etwa ein Fahrkartenautomat. -/
  | oeffentlich
  /-- Abs 5 Z 4 und 5: Registrierkasse, Rechenmaschine, kleines Messgerät, Display-Schreibmaschine. -/
  | kleineAnzeige
  deriving DecidableEq, Repr

/-- § 67 Abs 5: Einrichtungen, bei denen nötige Abweichungen zulässig sind. -/
def abweichungMoeglich : Geraet → Bool
  | .arbeitsplatz | .tragbar _ => false
  | _ => true

/-- § 67 Abs 2 bis 5: Muss dieser Punkt der Ergonomie am Arbeitsplatz erfüllt sein? `abweichungNoetig`: Art oder Zweck der Einrichtung oder der Arbeitsvorgang machen eine Abweichung davon erforderlich. Das zählt nur bei den Einrichtungen des Abs 5.
    * @key 10008910/p67/abs3
    * @key 10008910/p67/abs4
    * @key 10008910/p67/abs5 -/
def ergonomiePflicht (g : Geraet) (abweichungNoetig : Wertung) : Wertung :=
  match g with
  | .tragbar false => .nein
  | g => if abweichungMoeglich g then abweichungNoetig.nicht else .ja

/-- § 68 Abs 2, 5 und 6 Satz 1: Muss der Arbeitgeber die Anforderungen an die Software beachten? `stehtEntgegen`: Art oder Zweck der Einrichtung oder der Arbeitsvorgang stehen entgegen.
    * @key 10008910/p68/abs2/satz1
    * @key 10008910/p68/abs5
    * @key 10008910/p68/abs6/satz1 -/
def softwarePflicht (g : Geraet) (stehtEntgegen : Wertung) : Wertung :=
  match g with
  | .tragbar false => .nein
  | g => if abweichungMoeglich g then stehtEntgegen.nicht else .ja

/-- § 68 Abs 3 Z 1 und Abs 6 Satz 2: Muss der Arbeitgeber die Arbeit so einteilen, dass sie regelmäßig durch Pausen oder andere Tätigkeiten unterbrochen wird? Ausnahmen sind nur bei Fahrzeugen und Verkehrsmitteln möglich.
    * @key 10008910/p68/abs3/z1
    * @key 10008910/p68/abs6/satz2 -/
def unterbrechungPflicht (g : Geraet) (wesentlich : Bool) (stehtEntgegen : Wertung) : Wertung :=
  if !wesentlich then .nein else match g with
  | .fahrzeugstand | .bordanlage => stehtEntgegen.nicht
  | _ => .ja

/-- § 10 der Bildschirmarbeitsverordnung: Minuten für Pausen oder andere Tätigkeiten in einem Block von `dauer` Minuten, die Unterbrechungen eingerechnet. Höchstens zwei Stunden ohne Unterbrechung sind ausgenommen. -/
def pausenMinuten (dauer : Nat) : Nat := if dauer ≤ 120 then 0 else dauer / 60 * 10

/-- Anlass für eine Untersuchung der Augen. -/
inductive Anlass where
  | vorAufnahme
  /-- Seit der letzten Untersuchung ist Zeit vergangen. -/
  | regelmaessig (letzte heute : Datum)
  /-- `durchBildschirm`: Die Beschwerden können auf die Bildschirmarbeit zurückgeführt werden. -/
  | sehbeschwerden (durchBildschirm : Wertung)
  deriving DecidableEq, Repr

/-- § 68 Abs 3 Z 2 mit § 11 Abs 1 der Bildschirmarbeitsverordnung: Muss der Arbeitgeber jetzt eine Untersuchung der Augen anbieten?
    * @key 10008910/p68/abs3/z2 -/
def augenuntersuchung (wesentlich : Bool) (a : Anlass) : Wertung :=
  if !wesentlich then .nein else match a with
  | .vorAufnahme => .ja
  | .regelmaessig letzte heute => Wertung.ofBool ((letzte.plusJahre 3).le heute)
  | .sehbeschwerden d => d

/-- § 68 Abs 3 Z 3: Gibt es Anspruch auf eine Untersuchung beim Augenarzt? `erforderlich`: Das ergibt die erste Untersuchung.
    * @key 10008910/p68/abs3/z3 -/
def augenarzt (wesentlich : Bool) (erforderlich : Wertung) : Wertung := Wertung.und (Wertung.ofBool wesentlich) erforderlich

/-- Wer die Untersuchung nach § 11 Abs 2 der Bildschirmarbeitsverordnung macht. -/
inductive Untersucher where
  | augenarzt
  /-- Arzt für Arbeitsmedizin oder mit anerkannter arbeitsmedizinischer Ausbildung. -/
  | arbeitsmediziner
  /-- Augenoptiker mit Meisterprüfung. -/
  | optikermeister
  | hausarzt
  deriving DecidableEq, Repr

/-- § 11 Abs 2 der Bildschirmarbeitsverordnung: Können Beschäftigte diese Person in Anspruch nehmen? `nurSehschaerfe`: Es geht nur um die Sehschärfe. -/
def untersucherMoeglich (u : Untersucher) (nurSehschaerfe : Bool) : Bool :=
  match u with
  | .augenarzt | .arbeitsmediziner => true
  | .optikermeister => nurSehschaerfe
  | .hausarzt => false

/-- § 68 Abs 3 Z 4 mit § 12 Abs 1 der Bildschirmarbeitsverordnung: Gibt es Anspruch auf eine Bildschirmbrille? `noetig`: Die Untersuchung ergibt, dass eine Sehhilfe nötig ist. `normaleBrilleGenuegt`: Eine normale Brille kann am Bildschirm verwendet werden.
    * @key 10008910/p68/abs3/z4 -/
def bildschirmbrille (wesentlich : Bool) (noetig normaleBrilleGenuegt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool wesentlich) (Wertung.und noetig normaleBrilleGenuegt.nicht)

/-- Aufteilung der Kosten in Cent. -/
structure Kosten where
  arbeitgeber : Nat
  sozialversicherung : Nat
  beschaeftigter : Nat
  deriving DecidableEq, Repr

/-- § 68 Abs 4 mit § 12 Abs 3 der Bildschirmarbeitsverordnung: Wer zahlt die Bildschirmbrille? `preis`: tatsächlicher Preis. `noetig`: Kosten, die ausschließlich durch den nötigen Schutz am Bildschirm entstehen. `kasse`: Das übernimmt die Sozialversicherung davon. Was jemand darüber hinaus auf eigenen Wunsch kauft, ist keine Maßnahme nach Abs 3.
    * @key 10008910/p68/abs4 -/
def brillenkosten (preis noetig kasse : Nat) : Kosten :=
  let gedeckt := min preis noetig
  ⟨gedeckt - kasse, min gedeckt kasse, preis - gedeckt⟩

/-- Inhalt der Pflichten bei Bildschirmarbeit. -/
inductive Inhalt where
  /-- Ergonomische Geräte nach dem Stand der Technik (§ 67 Abs 2 Satz 1 und 2). -/
  | geraete
  /-- Tisch und Sessel bereitstellen (§ 67 Abs 2 Satz 3). -/
  | tischUndSessel
  /-- Genug Platz, gutes Licht, keine Blendung (§ 67 Abs 3). -/
  | platzUndLicht
  /-- Passende Software (§ 68 Abs 2). -/
  | software
  deriving DecidableEq, Repr

/-- § 67 Abs 2 und 6, § 68 Abs 7: Trifft diese Pflicht den Arbeitgeber? `ausserhalb`: Arbeit außerhalb der Arbeitsstätte mit Geräten vom Arbeitgeber, etwa im Homeoffice.
    * @key 10008910/p67/abs2
    * @key 10008910/p67/abs6
    * @key 10008910/p68/abs7 -/
def pflicht (ausserhalb : Bool) : Inhalt → Bool
  | .geraete | .software => true
  | .tischUndSessel | .platzUndLicht => !ausserhalb

/-- **Ab wann die Rechte gelten:** mehr als zwei Stunden am Stück oder mehr als drei Stunden am Tag. Genau zwei und genau drei Stunden genügen nicht. -/
theorem rechte_ab_zwei_oder_drei_stunden :
    nichtUnwesentlich 120 180 = false ∧ nichtUnwesentlich 121 121 = true ∧ nichtUnwesentlich 30 181 = true := by decide

/-- **Pausen:** In drei Stunden am Bildschirm sind 30 Minuten Unterbrechung enthalten, in vier Stunden 40. Bei zwei Stunden schreibt die Verordnung keine vor. -/
theorem zehn_minuten_nach_fuenfzig : pausenMinuten 180 = 30 ∧ pausenMinuten 240 = 40 ∧ pausenMinuten 120 = 0 ∧ pausenMinuten 121 = 20 ∧ pausenMinuten 179 = 20 := by decide

/-- **Pausen einteilen:** Das ist Pflicht des Arbeitgebers. Ausnahmen gibt es nur in Fahrzeugen und Verkehrsmitteln, an der Kassa nicht. -/
theorem unterbrechung_ist_pflicht :
    unterbrechungPflicht .arbeitsplatz true .ja = .ja ∧ unterbrechungPflicht .arbeitsplatz false .nein = .nein ∧ unterbrechungPflicht .kleineAnzeige true .ja = .ja ∧
    unterbrechungPflicht .fahrzeugstand true .ja = .nein ∧ unterbrechungPflicht .bordanlage true .nein = .ja ∧ unterbrechungPflicht .bordanlage true .ja = .nein ∧ unterbrechungPflicht .maschinenstand true .ja = .ja := by decide

/-- **Augenuntersuchung:** vor Beginn, alle drei Jahre und bei Beschwerden durch den Bildschirm. Nach einer Untersuchung am 10. Februar 2024 ist die nächste am 10. Februar 2027 anzubieten. -/
theorem augen_alle_drei_jahre :
    augenuntersuchung true .vorAufnahme = .ja ∧ augenuntersuchung true (.regelmaessig ⟨2024, 2, 10⟩ ⟨2027, 2, 9⟩) = .nein ∧ augenuntersuchung true (.regelmaessig ⟨2024, 2, 10⟩ ⟨2027, 2, 10⟩) = .ja ∧
    augenuntersuchung true (.sehbeschwerden .ja) = .ja ∧ augenuntersuchung true (.sehbeschwerden .nein) = .nein ∧ augenuntersuchung false .vorAufnahme = .nein := by decide +kernel

/-- **Wer untersucht:** Augenarzt oder Arbeitsmediziner. Der Optikermeister darf nur die Sehschärfe prüfen. -/
theorem optiker_nur_sehschaerfe :
    untersucherMoeglich .augenarzt false = true ∧ untersucherMoeglich .arbeitsmediziner false = true ∧ untersucherMoeglich .optikermeister false = false ∧ untersucherMoeglich .optikermeister true = true ∧ untersucherMoeglich .hausarzt true = false := by decide

/-- **Augenarzt:** nur, wenn die erste Untersuchung das ergibt. -/
theorem augenarzt_nach_befund : augenarzt true .ja = .ja ∧ augenarzt true .nein = .nein ∧ augenarzt false .ja = .nein := by decide

/-- **Bildschirmbrille:** Reicht die normale Brille auch am Bildschirm, gibt es keinen Anspruch. -/
theorem brille_nur_wenn_normale_nicht_reicht :
    bildschirmbrille true .ja .nein = .ja ∧ bildschirmbrille true .ja .ja = .nein ∧ bildschirmbrille true .nein .nein = .nein ∧ bildschirmbrille false .ja .nein = .nein ∧ bildschirmbrille true .ja .offen = .offen := by decide

/-- **Wer die Brille zahlt:** Kostet die nötige Brille 150 Euro und zahlt die Kasse 30, zahlt der Arbeitgeber 120. Wer eine Fassung um 100 Euro mehr will, zahlt diese 100 Euro selbst. -/
theorem brille_zahlt_der_arbeitgeber :
    brillenkosten 15000 15000 3000 = ⟨12000, 3000, 0⟩ ∧ brillenkosten 25000 15000 3000 = ⟨12000, 3000, 10000⟩ ∧ brillenkosten 15000 15000 0 = ⟨15000, 0, 0⟩ ∧ brillenkosten 2000 15000 3000 = ⟨0, 2000, 0⟩ := by decide

/-- Für die nötige Brille zahlen Beschäftigte nie etwas, egal wie viel die Kasse übernimmt. -/
theorem noetige_brille_kostet_nichts (preis noetig kasse : Nat) (h : preis ≤ noetig) : (brillenkosten preis noetig kasse).beschaeftigter = 0 := by
  simp [brillenkosten, Nat.min_eq_left h]

/-- Die drei Teile ergeben immer den ganzen Preis. -/
theorem brillenkosten_vollstaendig (preis noetig kasse : Nat) :
    (brillenkosten preis noetig kasse).arbeitgeber + (brillenkosten preis noetig kasse).sozialversicherung + (brillenkosten preis noetig kasse).beschaeftigter = preis := by
  simp only [brillenkosten]; omega

/-- **Homeoffice:** Laptop und Bildschirm vom Arbeitgeber müssen ergonomisch sein, die Software muss passen. Tisch und Sessel muss er dort nicht stellen. -/
theorem homeoffice_ohne_tisch :
    pflicht true .geraete = true ∧ pflicht true .software = true ∧ pflicht true .tischUndSessel = false ∧ pflicht true .platzUndLicht = false ∧ pflicht false .tischUndSessel = true ∧ pflicht false .platzUndLicht = true := by decide

/-- **Laptop:** Wer ihn regelmäßig am Arbeitsplatz verwendet, hat Anspruch auf einen ergonomischen Platz wie bei jedem anderen Computer. -/
theorem laptop_wie_computer :
    ergonomiePflicht (.tragbar true) .ja = .ja ∧ ergonomiePflicht (.tragbar false) .nein = .nein ∧ ergonomiePflicht .arbeitsplatz .ja = .ja ∧
    softwarePflicht (.tragbar true) .ja = .ja ∧ softwarePflicht (.tragbar false) .nein = .nein ∧ softwarePflicht .arbeitsplatz .ja = .ja := by decide

/-- **Kassa, Lenkerplatz, Maschine:** Abweichungen sind erlaubt, aber nur soweit sie nötig sind. -/
theorem kassa_nur_noetige_abweichungen :
    [Geraet.fahrzeugstand, .maschinenstand, .bordanlage, .oeffentlich, .kleineAnzeige].map (ergonomiePflicht · .ja) = [.nein, .nein, .nein, .nein, .nein] ∧
    [Geraet.fahrzeugstand, .maschinenstand, .bordanlage, .oeffentlich, .kleineAnzeige].map (ergonomiePflicht · .nein) = [.ja, .ja, .ja, .ja, .ja] ∧
    softwarePflicht .kleineAnzeige .ja = .nein ∧ softwarePflicht .kleineAnzeige .nein = .ja := by decide

end AustrianLawLean.ASchG.Bildschirmarbeit

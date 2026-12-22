import AustrianLawLean.EO.Antraege50
import AustrianLawLean.EO.Widerspruch397
import AustrianLawLean.EO.Verfuegungskosten393

/-!
# Begleitregelungen zur EuSchMaVO (§§ 420 und 421 EO)

Welches Bezirksgericht über ausländische Schutzmaßnahmen entscheidet, und wie das Verfahren zur Anpassung läuft: Angabe der begehrten Anpassung, keine Anhörung, Widerspruch, Kosten. Die Gerichtsstände rechnen über `JN.Zustaendigkeit`, der Widerspruch über `Widerspruch397.ordnungsgemaess397`, die Kosten über `ZPO.Kostenersatz41.anspruch41`.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 420 (`NOR40187900`), § 421 (`NOR40187901`).

Zitierte Normen außerhalb der Fassung: EO § 51 (`NOR40237072`, über `ausschliesslich51`), § 393 (`NOR40233911`, über `gewaltKosten393`), § 397 Abs 2 (`NOR40234183`, über `ordnungsgemaess397`); ZPO (Gesetzesnummer `10001699`) § 41 (`NOR12020172`, über `anspruch41`), § 126 Abs 2 (`NOR40138482`, über `ordnungsgemaess397`); JN (Gesetzesnummer `10001697`) § 66 (`NOR12020845`, über `allgemeineGerichtsstaende`). Die EuSchMaVO ist nicht gelesen.

Zitate:
* **§ 420 EO:**
  * § 420 Abs 1 Satz 1: „Das Bezirksgericht, bei dem die geschützte Person ihren allgemeinen Gerichtsstand in Streitsachen hat, ist zuständig für“
  * § 420 Abs 1 Z 1: „die Anordnung der Vollstreckung einer ausländischen Schutzmaßnahme nach der Verordnung (EU) Nr. 606/2013 über die gegenseitige Anerkennung von Schutzmaßnahmen in Zivilsachen (EuSchMaVO) und die Entscheidung über den Exekutionsantrag aufgrund einer solchen Schutzmaßnahme sowie“
  * § 420 Abs 1 Z 2: „die Anpassung nach Art. 11 EuSchMaVO.“
  * § 420 Abs 1 Schlussteil: „Hat die geschützte Person ihren allgemeinen Gerichtsstand in Streitsachen nicht im Inland, so ist das Bezirksgericht Innere Stadt Wien zuständig.“
  * § 420 Abs 2 Satz 1: „Das Bezirksgericht, das die Vollstreckung einer Schutzmaßnahme angeordnet oder das die Exekution bewilligt hat, ist zuständig für“
  * § 420 Abs 2 Z 1: „die Versagung der Anerkennung oder der Vollstreckung nach Art. 13 EuSchMaVO und“
  * § 420 Abs 2 Z 2: „die Aufhebung der Anerkennung oder der Vollstreckung nach Art. 14 Abs. 2 EuSchMaVO.“
* **§ 421 EO:**
  * § 421 Abs 1: „Die geschützte Person hat im Antrag auf Anpassung der Schutzmaßnahme (Art. 11 EuSchMaVO) die begehrte Anpassung anzugeben.“
  * § 421 Abs 2: „Das Gericht hat über den Antrag ohne Anhörung der gefährdenden Person zu entscheiden; diese kann gegen den Beschluss auf Anpassung Widerspruch im Sinne des § 397 Abs. 2 erheben.“
  * § 421 Abs 3: „Die Kostenersatzpflicht im Verfahren über die Anpassung der Schutzmaßnahme richtet sich nach den Bestimmungen der ZPO.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 420 (0 Treffer), § 421 (0 Treffer). Das heißt nur, dass unter diesen Normen nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 2 nennt ‚das Gericht, das die Vollstreckung einer Schutzmaßnahme angeordnet oder das die Exekution bewilligt hat‘: Sind es zwei verschiedene, nennt der Text keinen Vorrang; `zustaendig420` gibt für jedes der beiden 'besteht'.
* Abs 2 des § 421 verweist auf § 397 Abs 2 (Frist und Gericht des Antrags), nicht auf § 397 Abs 1 (Ausschluss der schon Einvernommenen) und nicht auf § 397 Abs 3 (keine Hemmung).
* § 421 Abs 1 nennt keine Folge, wenn die Angabe fehlt.

## Befunde

* Für jede Art der Verfügung nach §§ 382b bis 382d rechnet § 421 Abs 3 die Kosten wie § 393 Abs 2; für die übrigen Verfügungen kennt § 393 Abs 2 den Anspruch nicht, § 421 Abs 3 dagegen schon (`kosten421_wie_393`, `kosten421_gegen_393`).

**Annahmen:**
* **Übergangsrecht:** Die Gesamtreform 2021 hat diese Bestimmungen im Wortlaut nicht geändert, der Stichtag des § 502 Abs 1 EO (`Uebergang502`) ändert das Ergebnis also nicht. Sie gelten seit 2. Jänner 2017 (§ 498 Abs 2 EO); gefragt ist nach einem Tag danach.
* Allgemeiner Gerichtsstand sind die Sprengel des Wohnsitzes und des gewöhnlichen Aufenthalts (§ 66 JN); der Sprengel des Bezirksgerichts Innere Stadt Wien ist Eingabe.
* Die Gerichtsstände sind Gerichtsstände der EO und darum ausschließliche (§ 51 EO, Folgerung).
* Die Frist des Widerspruchs beginnt mit der Zustellung des Beschlusses auf Anpassung.

## Mutationstest

Lauf am 22. Dezember 2026 (`-j 1`, Verzeichnis `~/scratch/mut/eo/Schutzmassnahmen420/`): 19 Mutanten, 11 gültig, 10 getötet, 1 überlebt, 8 ungültig. Der Überlebende vertauscht in `widerspruch421` die beiden Gerichte; `ordnungsgemaess397` vergleicht sie nur auf Gleichheit (gleichwertig). Ein erster Lauf hatte zwei weitere Überlebende in `zustaendig420` (vertauschte Sprengel), dafür stehen nun die Fälle mit dem Sprengel 3 in `zustaendig420_abs1`; die Zahlen gelten für den zweiten vollen Lauf. Ohne gültigen Werkzeug-Mutanten: `angabePflicht421`, `anhoerung421`, `kosten421`; dafür 5 Hand-Mutanten (beide Zweige von `angabePflicht421`, Zweig von `anhoerung421`, zwei in `kosten421`), alle getötet, sie brechen auch `angabePflicht421_beispiele`, `kosten421_wie_393` und `kosten421_gegen_393`.

## Nicht modelliert

Alle Stellen der §§ 420 und 421 sind durch `@key` belegt. Was die EuSchMaVO selbst regelt (Art. 11, 13 und 14 Abs. 2: Voraussetzungen der Anpassung, Versagung und Aufhebung), ist nicht gelesen und nicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 420, 421 EO | `kosten421_wie_393`, `zustaendig420_versagung`

namespace AustrianLawLean.EO.Schutzmassnahmen420

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsstandslage allgemeineGerichtsstaende)
open AustrianLawLean.EO.Antraege50 (ausschliesslich51)
open AustrianLawLean.EO.Widerspruch397 (ordnungsgemaess397)
open AustrianLawLean.EO.Verfuegungsgericht387 (Verfuegungsart387 gewaltArt387)
open AustrianLawLean.EO.Verfuegungskosten393 (gewaltKosten393)
open AustrianLawLean.ZPO.Kostenersatz41 (Seite Berechtigter anspruch41)

/-- Die Angelegenheit nach § 420, mit den Anknüpfungen. -/
inductive Angelegenheit420 where
  /-- Anordnung der Vollstreckung (Abs 1 Z 1). -/
  | anordnungVollstreckung (person : Gerichtsstandslage)
  /-- Entscheidung über den Exekutionsantrag (Abs 1 Z 1). -/
  | exekutionsantrag (person : Gerichtsstandslage)
  /-- Anpassung nach Art. 11 EuSchMaVO (Abs 1 Z 2). -/
  | anpassung (person : Gerichtsstandslage)
  /-- Versagung der Anerkennung oder Vollstreckung (Abs 2 Z 1), mit den Gerichten der Anordnung und der Bewilligung. -/
  | versagung (angeordnet bewilligt : Option Nat)
  /-- Aufhebung der Anerkennung oder Vollstreckung (Abs 2 Z 2). -/
  | aufhebung (angeordnet bewilligt : Option Nat)

/-- **§ 420 Abs 1 Satz 1 und Schlussteil:** Der allgemeine Gerichtsstand der geschützten Person, ohne inländischen: Innere Stadt Wien.
    * @key 10001700/p420/abs1/satz1
    * @key 10001700/p420/abs1/s1 -/
def nachPerson420 (person : Gerichtsstandslage) (wien g : Nat) : Ausgang :=
  if (allgemeineGerichtsstaende person).isEmpty then (if g = wien then .besteht else .ausgeschlossen)
  else if g ∈ allgemeineGerichtsstaende person then .besteht else .ausgeschlossen

/-- **§ 420 Abs 2 Satz 1:** Das Gericht, das angeordnet oder die Exekution bewilligt hat; gibt es keines, nicht geregelt.
    * @key 10001700/p420/abs2/satz1 -/
def nachVorentscheidung420 (angeordnet bewilligt : Option Nat) (g : Nat) : Ausgang :=
  if angeordnet = none ∧ bewilligt = none then .nichtGeregelt
  else if angeordnet = some g ∨ bewilligt = some g then .besteht else .ausgeschlossen

/-- **§ 420 Abs 1 und 2 mit § 51 EO:** Ist das Bezirksgericht `g` für die Angelegenheit zuständig (`wien`: Sprengel des Bezirksgerichts Innere Stadt Wien)? Die Gerichtsstände der EO sind ausschließliche.
    * @key 10001700/p420/abs1/z1
    * @key 10001700/p420/abs1/z2
    * @key 10001700/p420/abs2/z1
    * @key 10001700/p420/abs2/z2 -/
def zustaendig420 (a : Angelegenheit420) (wien g : Nat) : Ausgang :=
  let lage : Ausgang := match a with
    | .anordnungVollstreckung p => nachPerson420 p wien g
    | .exekutionsantrag p => nachPerson420 p wien g
    | .anpassung p => nachPerson420 p wien g
    | .versagung x y => nachVorentscheidung420 x y g
    | .aufhebung x y => nachVorentscheidung420 x y g
  match lage with
  | .nichtGeregelt => .nichtGeregelt
  | l => ausschliesslich51 .exekutionsverfahren true l

/-- **§ 421 Abs 1:** Trifft die geschützte Person die Pflicht, die begehrte Anpassung anzugeben? Im Antrag auf Anpassung; eine Folge des Unterlassens nennt der Text nicht.
    * @key 10001700/p421/abs1 -/
def angabePflicht421 (a : Angelegenheit420) : Ausgang :=
  match a with
  | .anpassung _ => .besteht
  | _ => .nichtGeregelt

/-- **§ 421 Abs 2 Satz 1:** Ist die gefährdende Person anzuhören, bevor entschieden wird? Über den Antrag auf Anpassung ausdrücklich nicht; sonst sagt der Satz nichts.
    * @key 10001700/p421/abs2 -/
def anhoerung421 (a : Angelegenheit420) : Ausgang :=
  match a with
  | .anpassung _ => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Wer den Widerspruch erhebt. -/
inductive Person421 where
  /-- Die gefährdende Person. -/
  | gefaehrdend
  /-- Die geschützte Person. -/
  | geschuetzt
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 421 Abs 2 mit § 397 Abs 2:** Ist der Widerspruch ordnungsgemäß erhoben? Den Widerspruch hat die gefährdende Person gegen den Beschluss auf Anpassung; er muss nach `ordnungsgemaess397` binnen vierzehn Tagen nach Zustellung beim Gericht des Antrags erhoben werden (sonst `ausgeschlossen`). Für andere Personen oder ohne Beschluss auf Anpassung nicht geregelt.
    * @key 10001700/p421/abs2 -/
def widerspruch421 (wer : Person421) (angepasst : Bool) (k : Fristkalender) (zustellung einbringung : KalenderTag)
    (gerichtDesAntrags bei : Nat) : Ausgang :=
  if wer ≠ .gefaehrdend ∨ !angepasst then .nichtGeregelt
  else match ordnungsgemaess397 k zustellung einbringung gerichtDesAntrags bei with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **§ 421 Abs 3:** Die Kostenersatzpflicht im Anpassungsverfahren nach den Bestimmungen der ZPO: der Anspruch nach § 41 ZPO.
    * @key 10001700/p421/abs3 -/
def kosten421 (verlierer : Option Seite) (b : Berechtigter) : Ausgang := anspruch41 verlierer b

/-! ## Sätze -/

theorem nachPerson420_beispiele :
    nachPerson420 { wohnsitze := [3] } 1 3 = .besteht ∧ nachPerson420 { wohnsitze := [3] } 1 1 = .ausgeschlossen ∧
    nachPerson420 { aufenthalte := [4] } 1 4 = .besteht ∧ nachPerson420 {} 1 1 = .besteht ∧ nachPerson420 {} 1 3 = .ausgeschlossen := by decide

theorem nachVorentscheidung420_beispiele :
    nachVorentscheidung420 (some 3) none 3 = .besteht ∧ nachVorentscheidung420 none (some 4) 4 = .besteht ∧
    nachVorentscheidung420 (some 3) (some 4) 3 = .besteht ∧ nachVorentscheidung420 (some 3) (some 4) 4 = .besteht ∧
    nachVorentscheidung420 (some 3) (some 4) 5 = .ausgeschlossen ∧ nachVorentscheidung420 none none 5 = .nichtGeregelt := by decide

/-- Abs 2: für die Versagung zählt nicht der Gerichtsstand der Person, sondern das Gericht der Anordnung oder Bewilligung. -/
theorem zustaendig420_versagung :
    zustaendig420 (.versagung (some 3) none) 1 3 = .besteht ∧ zustaendig420 (.versagung (some 3) none) 1 1 = .ausgeschlossen ∧
    zustaendig420 (.aufhebung none (some 4)) 1 4 = .besteht ∧ zustaendig420 (.aufhebung none none) 1 1 = .nichtGeregelt := by decide

theorem zustaendig420_abs1 :
    zustaendig420 (.anordnungVollstreckung { wohnsitze := [3] }) 1 3 = .besteht ∧
    zustaendig420 (.exekutionsantrag { wohnsitze := [3] }) 1 1 = .ausgeschlossen ∧
    zustaendig420 (.anpassung {}) 1 1 = .besteht ∧
    zustaendig420 (.exekutionsantrag { wohnsitze := [3] }) 1 3 = .besteht ∧
    zustaendig420 (.anpassung { wohnsitze := [3] }) 1 3 = .besteht := by decide

theorem angabePflicht421_beispiele :
    angabePflicht421 (.anpassung {}) = .besteht ∧ angabePflicht421 (.exekutionsantrag {}) = .nichtGeregelt ∧
    anhoerung421 (.anpassung {}) = .ausgeschlossen ∧ anhoerung421 (.anordnungVollstreckung {}) = .nichtGeregelt := by decide

/-- Zustellung 1. Dezember 2026: am 15. rechtzeitig, am 16. nicht; beim anderen Gericht nicht; nur die gefährdende Person gegen den Beschluss auf Anpassung. -/
theorem widerspruch421_beispiele :
    widerspruch421 .gefaehrdend true kalender2026 (kt 2026 12 1) (kt 2026 12 15) 3 3 = .besteht ∧
    widerspruch421 .gefaehrdend true kalender2026 (kt 2026 12 1) (kt 2026 12 16) 3 3 = .ausgeschlossen ∧
    widerspruch421 .gefaehrdend true kalender2026 (kt 2026 12 1) (kt 2026 12 15) 3 4 = .ausgeschlossen ∧
    widerspruch421 .gefaehrdend true kalender2026 (kt 2026 12 1) (kt 2026 11 30) 3 3 = .offen ∧
    widerspruch421 .geschuetzt true kalender2026 (kt 2026 12 1) (kt 2026 12 15) 3 3 = .nichtGeregelt ∧
    widerspruch421 .andere true kalender2026 (kt 2026 12 1) (kt 2026 12 15) 3 3 = .nichtGeregelt ∧
    widerspruch421 .gefaehrdend false kalender2026 (kt 2026 12 1) (kt 2026 12 15) 3 3 = .nichtGeregelt := by decide

/-- § 421 Abs 3 und § 393 Abs 2 geben für die Verfügungen nach §§ 382b bis 382d dieselbe Antwort (alle Arten, Unterlegenen und Berechtigten). -/
theorem kosten421_wie_393 (art : Verfuegungsart387) (v : Option Seite) (b : Berechtigter) (h : gewaltArt387 art = true) :
    kosten421 v b = gewaltKosten393 art v b := by
  simp [kosten421, gewaltKosten393, h]

theorem kosten421_gegen_393 :
    kosten421 (some .beklagter) (.partei .klaeger) = .besteht ∧ kosten421 (some .beklagter) (.partei .beklagter) = .nichtGeregelt ∧
    gewaltKosten393 .geld379 (some .beklagter) (.partei .klaeger) = .nichtGeregelt := by decide

end AustrianLawLean.EO.Schutzmassnahmen420

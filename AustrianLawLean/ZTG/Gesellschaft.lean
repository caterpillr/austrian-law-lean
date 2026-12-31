import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZTG.Erloeschen

/-!
# Ziviltechnikergesellschaften und interdisziplinäre Gesellschaften mit Ziviltechnikern (§§ 23 bis 30, 37a bis 37f ZTG 2019)

Fassung: RIS, Ziviltechnikergesetz 2019 (ZTG 2019, Gesetzesnummer 20010625, BGBl. I Nr. 29/2019, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 17. Dezember 2026, CC BY 4.0. Dokumentnummern: § 25 (`NOR40213951`), § 27 (`NOR40232106`), § 28 (`NOR40213954`), § 29 (`NOR40232107`), § 30 (`NOR40213956`), § 37a (`NOR40232121`), § 37c (`NOR40232123`), § 37f (`NOR40232126`). Das ZTG 2019 gilt seit 1. Juli 2019
(§ 115 Abs 1); §§ 27 und 29 in dieser Fassung und die §§ 37a bis 37f gelten seit 28. Juli 2021 (BGBl. I Nr. 160/2021, Inkrafttreten laut
den Paragraphenseiten des RIS).

## Geltungsbeginn

Verglichen mit der RIS-Fassung vom 27. Juli 2021: Damals mussten die Geschäftsführer gemeinsam mehr als die Hälfte der Gesellschaftsanteile
halten (ohne Stimmrechtsregel), ein Prokuraverbot fehlte, interdisziplinäre Gesellschaften waren nicht als Gesellschafter genannt und die
§§ 37a bis 37f gab es nicht. Gesellschafter, Anteile, Organe und Prokura beurteilt das Modell daher nur für Tage ab dem 28. Juli 2021
(`fassung2021`), davor `none`. § 25 hat die Dokumentnummer von 2019; das Ersatzfristmodell rechnet ab dem 1. Juli 2019.
§ 29 Abs 4 und 5 (Stellung in der Personengesellschaft, Satzung der Aktiengesellschaft) lauten in der Fassung vom 1. Juli 2019
gleich; `stellungZulaessigAm` und `satzungZulaessigAm` rechnen ab diesem Tag (bei interdisziplinären Gesellschaften die Stellung
erst ab dem 28. Juli 2021). `erlischtNach16Am` und `erlischtNach25Am` ebenso: Ziviltechnikergesellschaft ab 1. Juli 2019,
interdisziplinäre ab 28. Juli 2021. Die Regeln ohne Datum beschreiben den geltenden Text, nicht frühere Sachverhalte.

Zitate (wörtlich, Auszug):
* **§ 25 Abs 1 ZTG** (Auszug): „Die Befugnis erlischt: 1. mit Verlust der Rechtsfähigkeit oder 2. sechs Monate nach dem Wegfall einer
  der für die Erteilung vorausgesetzten Befugnisse, sofern diese nicht innerhalb dieser Frist ersetzt wird, oder 3. durch Änderungen
  des Gesellschaftsvertrages, die den Bestimmungen dieses Bundesgesetzes widersprechen, oder 4. wenn sonstige Umstände eingetreten
  sind, die den Bestimmungen dieses Abschnittes widersprechen.“
* **§ 27 Abs 2 ZTG:** „Gewerbetreibende, deren Tätigkeit der Befugnis einer Ziviltechnikergesellschaft fachlich entspricht, sowie
  geschäftsführungs- und vertretungsbefugte Gesellschafter oder leitende Angestellte solcher Gewerbetreibenden dürfen nicht
  Gesellschafter dieser Ziviltechnikergesellschaft sein.“
* **§ 28 ZTG:** „Gesellschafter müssen ihre Gesellschafterstellung im eigenen Namen und für eigene Rechnung innehaben und ausüben.
  Die treuhändige Übertragung und Ausübung von Gesellschaftsrechten ist unzulässig.“
* **§ 29 Abs 1 ZTG** (Auszug): „Geschäftsführer und organschaftliche Vertreter einer Ziviltechnikergesellschaft dürfen nur natürliche
  Personen sein, die Gesellschafter mit aufrechter Befugnis sind.“
* **§ 29 Abs 4 ZTG:** „Sofern Ziviltechnikergesellschaften eingetragene Personengesellschaften sind, dürfen Gesellschafter, die
  keine ausgeübte Befugnis haben, nur Kommanditisten sein.“
* **§ 29 Abs 6 ZTG:** „In einer Ziviltechnikergesellschaft kann die Prokura nicht wirksam erteilt werden.“
* **§ 37a Abs 3 ZTG:** „Mindestens 50 Prozent der Gesellschaftsanteile und Stimmrechte an einer interdisziplinären Gesellschaft mit
  Ziviltechnikern muss von Ziviltechnikern mit aufrechter Befugnis gehalten werden, unter Berücksichtigung von Gesellschaftsanteilen
  und Stimmrechten an allfällig beteiligten Ziviltechnikergesellschaften und interdisziplinären Gesellschaften mit Ziviltechnikern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 auf der RIS-Website: VwGH zu „ZTG 2019“, „ZTG 2019 § 12“ und „ZTG 1993“, VfGH und Justiz zu „ZTG 2019“: je
0 Treffer. VwGH zu „ZTKG“ (Vorgängergesetz, Disziplinarrecht): 39 Treffer; in den zehn neuesten Entscheidungstexten (2003 bis 2010)
kommt die Verjährung nicht vor. Die übrigen 29 sind nicht gelesen. Die Modelle folgen dem Wortlaut.

## Befunde

* **Halb genügt (`halb_genuegt`):** Genau 50 Prozent der Anteile und Stimmrechte reichen, weniger nicht; beides muss erreicht sein.
* **Keine Prokura (`prokura_nie`):** In der Ziviltechnikergesellschaft kann Prokura nicht wirksam erteilt werden.
* **Ersatzfrist von sechs Monaten (`ersatzfrist_grenzen`):** Die fehlende Befugnis muss innerhalb von sechs Monaten ersetzt werden.
* **Erlöschen bei Gesellschaften ist enger:** § 30 erklärt von § 16 Abs 1 nur die Z 1, 4 und 5
  für anwendbar; eine Verurteilung, der Verlust der Handlungsfähigkeit oder eine Disziplinarstrafe lassen die Befugnis nicht
  schon nach § 16 erlöschen.

**Annahmen (Lesarten):** (1) Anteile und Stimmrechte werden in Prozent (ganze Zahlen) eingegeben, die Anrechnung durch beteiligte
Ziviltechnikergesellschaften (§ 29 Abs 1, § 37a Abs 3) ist in den Eingaben enthalten. (2) Die Ersatzfrist des § 25 Abs 1 Z 2
endet am selben Tag sechs Monate später (Klemmregel); eine Ersetzung an diesem Tag ist rechtzeitig, an einem folgenden Werktag
nach einem freien Endtag offen. (3) Das Erlöschen nach
§ 25 Abs 1 Z 2 bis 4 folgt aus Tatsachen; ob Umstände dem Abschnitt widersprechen (Z 4), ist eine Wertung.

**COVID-19 (§ 119):** § 119 ermächtigte für die Jahre 2020 bis 2022 dazu, durch Verordnung Fristen zu hemmen. Ob eine Verordnung
erging, ist nicht geprüft; die Antworten dieses Moduls nehmen für diesen Zeitraum an, dass keine die Frist gehemmt hat (die
Unterbrechung des Frühjahrs 2020 bei § 94 Abs 4 steht in `Disziplinar` gesondert).

## Nicht modelliert

* § 24 (Antrag, Voraussetzungen der Verleihung nach Abs 2, Firmenbuchsperre, Vertragsänderungen), § 29 Abs 1 Satz 3
  (gemeinsames Handeln mehrerer Geschäftsführer), § 26 (Firma), § 37b (Firma), § 37d Abs 2 (Verzeichnis).
* § 29 Abs 2 und 3, § 37c Abs 3 (Entscheidungen in fachlichen Fragen und Standesregeln): Gestaltung des Gesellschaftsvertrags.
* § 37e (Berufsrecht, Kammermitgliedschaft, Interessenkollision).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 27 bis 30, 37a, 37c, 37f ZTG 2019 (Gesellschafter, Anteile, Organe, Prokura, Erlöschen) | `halb_genuegt`, `treuhand_nie`, `prokura_nie`, `ersatzfrist_grenzen`

namespace AustrianLawLean.ZTG.Gesellschaft

open Grundlagen
open Grundlagen.Wertung

/-- Die beiden Gesellschaftsarten des ZTG. -/
inductive Art where
  /-- §§ 23 bis 30: Ziviltechnikergesellschaft. -/
  | zt
  /-- §§ 37a bis 37f: interdisziplinäre Gesellschaft mit Ziviltechnikern. -/
  | interdisziplinaer
  deriving DecidableEq, Repr

/-! ## Gesellschafter (§§ 27, 37c) -/

/-- Wer Gesellschafter werden will. -/
inductive Bewerber where
  | natuerlichePerson
  /-- Berufsbefugte Ziviltechnikergesellschaft. -/
  | ztGesellschaft
  | interdisziplinaereGesellschaft
  /-- In der EU, im EWR oder in der Schweiz niedergelassene Gesellschaft, die freiberuflich Architektur oder Ingenieurkonsulentenleistungen ausübt
      und zu keiner ausführenden Tätigkeit berechtigt ist (§ 27 Abs 1 Z 4). -/
  | auslaendischeZtArt
  /-- Gesellschaft mit anderer befugt ausgeübter beruflicher Tätigkeit (§ 37c Abs 1 Z 4). -/
  | andereBerufsgesellschaft
  /-- Sonstige. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und § 37c Abs 1: Welche Rechtsträger dürfen Gesellschafter sein? § 37c Z 2 nennt „Gesellschaften, die berechtigt sind, einen
    Ziviltechnikerberuf auszuüben“, darunter fällt die Ziviltechnikergesellschaft; bei der ausländischen Gesellschaft ist
    nur § 27 Z 4 ausdrücklich. -/
def zugelassen : Art → Bewerber → Wertung
  | _, .natuerlichePerson => .ja
  | _, .ztGesellschaft => .ja
  | _, .interdisziplinaereGesellschaft => .ja
  | .zt, .auslaendischeZtArt => .ja
  | .interdisziplinaer, .auslaendischeZtArt => .offen
  | .zt, .andereBerufsgesellschaft => .nein
  | .interdisziplinaer, .andereBerufsgesellschaft => .ja
  | _, .sonstige => .nein

/-- Seit diesem Tag gelten §§ 27, 29 in der modellierten Fassung und §§ 37a bis 37f (BGBl. I Nr. 160/2021). -/
def fassung2021 (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2021, 7, 28⟩

/-- § 27 Abs 2 und § 37c Abs 2: Ausschlüsse neben der Art. `gewerblichVerflochten`: Gewerbetreibende mit fachlich
    entsprechender Tätigkeit oder deren geschäftsführende Gesellschafter oder leitende Angestellte (nur § 27 Abs 2, ZT);
    `sitzImEwr`: Hauptwohnsitz oder Firmensitz in EU, EWR oder Schweiz (§ 37c Abs 2, interdisziplinär);
    `eigenName`: Gesellschafterstellung im eigenen Namen und für eigene Rechnung (§ 28; bei interdisziplinären Gesellschaften nach
    § 37f nur für Gesellschafter mit aufrechter Ziviltechnikerbefugnis, `befugterZt`). `berufsrechtlich`: ob die Gesellschaft mit
    den weiteren Berufen nach deren Berufsrecht zulässig ist (§ 37a Abs 1, nur interdisziplinär). -/
def gesellschafterRegel (art : Art) (b : Bewerber) (gewerblichVerflochten sitzImEwr eigenName befugterZt : Bool)
    (berufsrechtlich : Wertung) : Wertung :=
  if eigenName = false ∧ (art = .zt ∨ befugterZt = true) then .nein
  else if art = .zt ∧ gewerblichVerflochten = true then .nein
  else if art = .interdisziplinaer ∧ sitzImEwr = false then .nein
  else if art = .interdisziplinaer then Wertung.und (zugelassen art b) berufsrechtlich
  else zugelassen art b

/-- `gesellschafterRegel` am Tag `stichtag`; vor dem 28. Juli 2021 `none`. -/
def gesellschafterZulaessig (stichtag : Datum) (art : Art) (b : Bewerber) (gewerblichVerflochten sitzImEwr eigenName befugterZt : Bool)
    (berufsrechtlich : Wertung) : Option Wertung :=
  if fassung2021 stichtag then some (gesellschafterRegel art b gewerblichVerflochten sitzImEwr eigenName befugterZt berufsrechtlich)
  else none

/-- Treuhand ist in der Ziviltechnikergesellschaft in der geltenden Regel immer unzulässig (§ 28). -/
theorem treuhand_nie (b : Bewerber) (g s z : Bool) (w : Wertung) : gesellschafterRegel .zt b g s false z w = .nein := by
  simp [gesellschafterRegel]

/-- In der interdisziplinären Gesellschaft ebenso für Ziviltechniker mit aufrechter Befugnis (§ 37f). -/
theorem treuhand_zt_nie (b : Bewerber) (g s : Bool) (w : Wertung) :
    gesellschafterRegel .interdisziplinaer b g s false true w = .nein := by
  simp [gesellschafterRegel]

/-- In der Ziviltechnikergesellschaft zählt das Berufsrecht anderer Berufe nicht (§ 37a Abs 1 gilt nur interdisziplinär). -/
theorem zt_ohne_berufsrecht (b : Bewerber) (g s e z : Bool) (v w : Wertung) :
    gesellschafterRegel .zt b g s e z v = gesellschafterRegel .zt b g s e z w := by
  simp [gesellschafterRegel]

example : gesellschafterRegel .zt .natuerlichePerson false false true true .nein = .ja := by decide
example : gesellschafterRegel .zt .natuerlichePerson true false true true .ja = .nein := by decide
example : gesellschafterRegel .interdisziplinaer .natuerlichePerson true true true false .ja = .ja := by decide
example : gesellschafterRegel .interdisziplinaer .natuerlichePerson false false true false .ja = .nein := by decide
example : gesellschafterRegel .interdisziplinaer .natuerlichePerson false true false false .ja = .ja := by decide
example : gesellschafterRegel .interdisziplinaer .natuerlichePerson false true true false .offen = .offen := by decide
example : gesellschafterRegel .zt .andereBerufsgesellschaft false true true false .ja = .nein := by decide
example : gesellschafterRegel .interdisziplinaer .andereBerufsgesellschaft false true true false .ja = .ja := by decide
example : gesellschafterRegel .interdisziplinaer .auslaendischeZtArt false true true false .ja = .offen := by decide
example : gesellschafterRegel .zt .sonstige false true true false .ja = .nein := by decide
example : gesellschafterRegel .zt .natuerlichePerson false true false false .ja = .nein := treuhand_nie _ _ _ _ _
example : gesellschafterRegel .interdisziplinaer .natuerlichePerson false true false true .ja = .nein :=
  treuhand_zt_nie _ _ _ _

/-- Am 27. Juli 2021 sagt das Modell nichts, am 28. Juli 2021 schon. -/
example : gesellschafterZulaessig ⟨2021, 7, 27⟩ .zt .natuerlichePerson false false true true .nein = none ∧
    gesellschafterZulaessig ⟨2021, 7, 28⟩ .zt .natuerlichePerson false false true true .nein = some .ja := by decide

/-! ## Anteile, Organe, Prokura (§§ 29, 37a) -/

/-- § 29 Abs 1 Satz 2 und § 37a Abs 3: Anteile und Stimmrechte der Ziviltechniker mit aufrechter Befugnis (in Prozent,
    mittelbare Beteiligungen eingerechnet). -/
def mehrheitErreicht (stichtag : Datum) (anteilProzent stimmenProzent : Nat) : Option Bool :=
  if fassung2021 stichtag then some (decide (50 ≤ anteilProzent) && decide (50 ≤ stimmenProzent)) else none

/-- Ab dem 28. Juli 2021 genügen genau 50 Prozent, 49 bei einem der beiden nicht. -/
theorem halb_genuegt (t : Datum) (h : fassung2021 t = true) :
    mehrheitErreicht t 50 50 = some true ∧ mehrheitErreicht t 49 100 = some false ∧
    mehrheitErreicht t 100 49 = some false := by
  simp [mehrheitErreicht, h]

example : mehrheitErreicht ⟨2026, 12, 28⟩ 50 50 = some true := (halb_genuegt _ (by decide)).1
example : mehrheitErreicht ⟨2021, 7, 27⟩ 100 100 = none := by decide

/-- Eine Person als Geschäftsführung oder organschaftliche Vertretung. -/
structure Organ where
  natuerlichePerson : Bool
  gesellschafter : Bool
  aufrechteBefugnis : Bool
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Satz 1 und § 37a Abs 4: nur natürliche Personen, die Gesellschafter mit aufrechter Befugnis sind (bei
    interdisziplinären Gesellschaften nur für den Bereich der Ziviltechnikertätigkeiten; für andere Bereiche sagt das Gesetz
    nichts, `offen`). `ztBereich`: Vertretung im Bereich der Ziviltechnikertätigkeit. -/
def organZulaessig (stichtag : Datum) (art : Art) (ztBereich : Bool) (o : Organ) : Option Wertung :=
  if fassung2021 stichtag then
    some (if art = .zt ∨ ztBereich = true then
      Wertung.ofBool (o.natuerlichePerson && o.gesellschafter && o.aufrechteBefugnis)
    else .offen)
  else none

/-- In der Ziviltechnikergesellschaft: ohne aufrechte Befugnis nie. -/
theorem organ_ohne_befugnis_nie (t : Datum) (ht : fassung2021 t = true) (o : Organ) (h : o.aufrechteBefugnis = false)
    (b : Bool) : organZulaessig t .zt b o = some .nein := by
  simp [organZulaessig, ht, h, Wertung.ofBool]

example : organZulaessig ⟨2026, 12, 28⟩ .zt false ⟨true, true, false⟩ = some .nein :=
  organ_ohne_befugnis_nie _ (by decide) _ rfl _
example : organZulaessig ⟨2026, 12, 28⟩ .zt false ⟨true, true, true⟩ = some .ja := by decide
example : organZulaessig ⟨2026, 12, 28⟩ .interdisziplinaer false ⟨true, false, false⟩ = some .offen := by decide
example : organZulaessig ⟨2026, 12, 28⟩ .interdisziplinaer true ⟨true, false, true⟩ = some .nein := by decide
example : organZulaessig ⟨2021, 7, 27⟩ .zt false ⟨true, true, true⟩ = none := by decide

/-- § 29 Abs 6 (auch für interdisziplinäre Gesellschaften, § 37f): Kann in der Gesellschaft am `stichtag` Prokura wirksam erteilt
    werden? Ob eine Person aus anderem Grund (etwa Handlungsvollmacht) vertreten darf, sagt die Bestimmung nicht. -/
def prokuraWirksam (stichtag : Datum) : Option Bool :=
  if fassung2021 stichtag then some false else none

/-- Zu keinem Tag sagt das Modell, dass Prokura wirksam erteilt werden kann. -/
theorem prokura_nie (t : Datum) : prokuraWirksam t ≠ some true := by
  unfold prokuraWirksam; split <;> simp

example : prokuraWirksam ⟨2026, 12, 28⟩ = some false ∧ prokuraWirksam ⟨2021, 7, 27⟩ = none := by
  decide

/-- Rechtsform der Gesellschaft. -/
inductive Rechtsform where
  /-- Eingetragene Personengesellschaft. -/
  | personengesellschaft
  /-- Aktiengesellschaft. -/
  | aktiengesellschaft
  | sonstigeKapitalgesellschaft
  deriving DecidableEq, Repr

/-- § 29 Abs 4: In der Personengesellschaft darf, wer keine ausgeübte Befugnis hat, nur Kommanditist sein. -/
def stellungZulaessig (form : Rechtsform) (ausgeuebteBefugnis kommanditist : Bool) : Bool :=
  if form = .personengesellschaft ∧ ausgeuebteBefugnis = false then kommanditist else true

/-- Die Beschränkung gilt nur für Personengesellschaften. -/
theorem komplementaer_braucht_befugnis :
    stellungZulaessig .personengesellschaft false false = false ∧
    stellungZulaessig .personengesellschaft false true = true ∧
    stellungZulaessig .personengesellschaft true false = true ∧
    stellungZulaessig .aktiengesellschaft false false = true := by decide

/-- § 29 Abs 5: In der Aktiengesellschaft ausschließlich Namensaktien, Übertragung an die Zustimmung der Hauptversammlung
    gebunden, und die Hauptversammlung darf nur unter Beachtung des ZTG und der Standesregeln zustimmen (Satz 3). -/
def satzungZulaessig (nurNamensaktien uebertragungZustimmung zustimmungGebunden : Bool) : Bool :=
  nurNamensaktien && uebertragungZustimmung && zustimmungGebunden

/-- Alle drei Vorgaben sind nötig. -/
theorem satzung_drei :
    satzungZulaessig true true true = true ∧ satzungZulaessig false true true = false ∧
    satzungZulaessig true false true = false ∧ satzungZulaessig true true false = false := by
  decide

/-! ## Erlöschen der Gesellschaftsbefugnis (§§ 25, 30, 37f) -/

/-- § 25 Abs 1 Z 2: Die wegfallende Befugnis wurde am `ersetzt` ersetzt (oder gar nicht); Ergebnis am Tag `heute`: `ja` =
    erloschen. Ob das Ende der sechs Monate an einem freien Tag auf den nächsten Werktag rückt, ist offen. Wegfall vor dem
    1. Juli 2019: `none` (§ 115 Abs 1). -/
def erlischtMangelsErsatz (wegfall : Datum) (ersetzt : Option Datum) (heute : Datum) : Option Wertung :=
  if Datum.lt wegfall ⟨2019, 7, 1⟩ then none
  else
    let tag := match ersetzt with
      | some e => if Datum.lt heute e then heute else e
      | none => heute
    some (Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wegfall 6) tag))

/-- Wegfall am 30. Juni 2026: die sechs Monate enden am Mittwoch, 30. Dezember 2026. Wegfall am 31. August 2026: rechnerisches
    Ende am Sonntag, 28. Februar 2027; der Montag, 1. März, ist offen, der 2. März zu spät. -/
theorem ersatzfrist_grenzen :
    erlischtMangelsErsatz ⟨2026, 6, 30⟩ none ⟨2026, 12, 30⟩ = some .nein ∧
    erlischtMangelsErsatz ⟨2026, 6, 30⟩ none ⟨2026, 12, 31⟩ = some .ja ∧
    erlischtMangelsErsatz ⟨2026, 8, 31⟩ (some ⟨2027, 2, 28⟩) ⟨2027, 6, 1⟩ = some .nein ∧
    erlischtMangelsErsatz ⟨2026, 8, 31⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ = some .offen ∧
    erlischtMangelsErsatz ⟨2026, 8, 31⟩ (some ⟨2027, 3, 2⟩) ⟨2027, 6, 1⟩ = some .ja ∧
    erlischtMangelsErsatz ⟨2019, 6, 30⟩ none ⟨2027, 1, 1⟩ = none := by decide +kernel

/-- § 30 und § 37f: Von den Gründen des § 16 Abs 1 gelten für Gesellschaften nur Z 1, 4 und 5. Die übrigen Gründe lassen die
    Befugnis nicht nach § 16 erlöschen (`nein`); § 25 Abs 1 bleibt daneben. -/
def erlischtNach16 : Erloeschen.Grund → Wertung
  | .verzicht => .ja
  | .konkurs e p h => Erloeschen.erlischtDurchKonkurs e p h
  | .mangelsVermoegen => .ja
  | _ => .nein

/-- Ausgewiesen (entfaltet die Definition): Verurteilung, Handlungsunfähigkeit und Disziplinarverlust wirken nur beim einzelnen Ziviltechniker nach § 16. -/
theorem gesellschaft_keine_verurteilung (v : Erloeschen.Verurteilung) (n : Bool) :
    erlischtNach16 (.verurteilung v n) = .nein ∧ erlischtNach16 .handlungsunfaehigkeit = .nein ∧
    erlischtNach16 .disziplinarverlust = .nein := ⟨rfl, rfl, rfl⟩

example : erlischtNach16 (.verurteilung .bereicherungsvorsatz false) = .nein ∧
    Erloeschen.erlischt (.verurteilung .bereicherungsvorsatz false) = .ja :=
  ⟨(gesellschaft_keine_verurteilung _ _).1, rfl⟩
example : erlischtNach16 .verzicht = .ja ∧ erlischtNach16 .mangelsVermoegen = .ja := by decide

/-- § 25 Abs 1: Erlischt die Befugnis der Gesellschaft? `rechtsfaehigkeitVerloren` (Z 1), `ersatzFehlt` (Z 2, siehe
    `erlischtMangelsErsatz`), `vertragWidrig` (Z 3), `sonstigesWiderspricht` (Z 4, Wertung). -/
def erlischtNach25 (rechtsfaehigkeitVerloren ersatzFehlt vertragWidrig : Bool) (sonstigesWiderspricht : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (rechtsfaehigkeitVerloren || ersatzFehlt || vertragWidrig)) sonstigesWiderspricht

/-- Eine feststehende Ziffer genügt, auch wenn Z 4 offen ist. -/
theorem ziffer_genuegt (a b c : Bool) (h : (a || b || c) = true) (w : Wertung) : erlischtNach25 a b c w = .ja := by
  unfold erlischtNach25
  rw [h]
  cases w <;> rfl

example : erlischtNach25 true false false .offen = .ja := ziffer_genuegt _ _ _ rfl _
example : erlischtNach25 false false false .offen = .offen ∧ erlischtNach25 false false false .nein = .nein ∧
    erlischtNach25 false false false .ja = .ja := by decide

/-! ## Datiert: Stellung, Satzung, Erlöschen -/

/-- Ab welchem Tag die Regeln der Gesellschaftsart gerechnet werden: Ziviltechnikergesellschaft ab dem 1. Juli 2019
    (§ 115 Abs 1), interdisziplinäre Gesellschaft ab dem 28. Juli 2021. -/
def artGiltAm (art : Art) (stichtag : Datum) : Bool :=
  match art with
  | .zt => Erloeschen.giltAm stichtag
  | .interdisziplinaer => fassung2021 stichtag

/-- `stellungZulaessig` am Tag `stichtag` (§ 29 Abs 4, § 37f). -/
def stellungZulaessigAm (stichtag : Datum) (art : Art) (form : Rechtsform) (ausgeuebteBefugnis kommanditist : Bool) :
    Option Bool :=
  if artGiltAm art stichtag then some (stellungZulaessig form ausgeuebteBefugnis kommanditist) else none

/-- `satzungZulaessig` einer Ziviltechniker-Aktiengesellschaft am Tag `stichtag` (§ 29 Abs 5; § 37f nennt Abs 5 nicht). -/
def satzungZulaessigAm (stichtag : Datum) (nurNamensaktien uebertragungZustimmung zustimmungGebunden : Bool) :
    Option Bool :=
  if Erloeschen.giltAm stichtag then some (satzungZulaessig nurNamensaktien uebertragungZustimmung zustimmungGebunden)
  else none

/-- `erlischtNach16` für ein Ereignis am `tag`. -/
def erlischtNach16Am (tag : Datum) (art : Art) (g : Erloeschen.Grund) : Option Wertung :=
  if artGiltAm art tag then some (erlischtNach16 g) else none

/-- `erlischtNach25` für Umstände am `tag`. -/
def erlischtNach25Am (tag : Datum) (art : Art) (rechtsfaehigkeitVerloren ersatzFehlt vertragWidrig : Bool)
    (sonstigesWiderspricht : Wertung) : Option Wertung :=
  if artGiltAm art tag then
    some (erlischtNach25 rechtsfaehigkeitVerloren ersatzFehlt vertragWidrig sonstigesWiderspricht)
  else none

/-- Die Grenztage je Gesellschaftsart. -/
example : stellungZulaessigAm ⟨2019, 6, 30⟩ .zt .personengesellschaft false false = none ∧
    stellungZulaessigAm ⟨2019, 7, 1⟩ .zt .personengesellschaft false false = some false ∧
    stellungZulaessigAm ⟨2021, 7, 27⟩ .interdisziplinaer .personengesellschaft false false = none ∧
    stellungZulaessigAm ⟨2021, 7, 28⟩ .interdisziplinaer .personengesellschaft false false = some false ∧
    satzungZulaessigAm ⟨2019, 6, 30⟩ true true true = none ∧ satzungZulaessigAm ⟨2019, 7, 1⟩ true true true = some true ∧
    erlischtNach16Am ⟨2019, 6, 30⟩ .zt .verzicht = none ∧ erlischtNach16Am ⟨2019, 7, 1⟩ .zt .verzicht = some .ja ∧
    erlischtNach16Am ⟨2021, 7, 27⟩ .interdisziplinaer .verzicht = none ∧
    erlischtNach25Am ⟨2019, 6, 30⟩ .zt true false false .nein = none ∧
    erlischtNach25Am ⟨2019, 7, 1⟩ .zt true false false .nein = some .ja ∧
    erlischtNach25Am ⟨2021, 7, 27⟩ .interdisziplinaer true false false .nein = none ∧
    erlischtNach25Am ⟨2021, 7, 28⟩ .interdisziplinaer true false false .nein = some .ja ∧
    erlischtNach25Am ⟨2026, 1, 1⟩ .zt false false false .nein = some .nein := by decide

end AustrianLawLean.ZTG.Gesellschaft

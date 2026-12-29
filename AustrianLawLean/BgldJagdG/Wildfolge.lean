import AustrianLawLean.BgldJagdG.Verbote

/-!
# Burgenländisches Jagdgesetz 2017: Wildfolge (§ 91)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Jagdgesetz 2017, Gesetzesnummer 20001124, abgefragt am 29. Dezember 2026:
§ 91 (`LBG40018979`), § 162 (`LBG40026696`).

Zitate:
* **§ 91 Abs 1:** „darf dort von der Schützin oder vom Schützen nicht weiter bejagt werden“
* **§ 91 Abs 3:** „Die Bestimmungen über die Wildfolge können durch die Beteiligten vertragsmäßig abgeändert werden (Wildfolgevertrag).“
* **§ 91 Abs 3 Z 4:** „beim Überschreiten der Grenze darf eine Langwaffe nicht mitgeführt werden“
* **§ 91 Abs 3 Z 5:** „das Recht auf die Trophäe steht der Schützin oder dem Schützen zu“
* **§ 162 Abs 1:** „mit einer Geldstrafe von 360 Euro bis 3 600 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von vier Tagen
  bis sechs Wochen zu bestrafen“
* **§ 162 Abs 2:** „mit einer Geldstrafe von 36 Euro bis 1 800 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von 24 Stunden
  bis zu vier Wochen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 91 gefunden (abgefragt am 29. Dezember 2026: VwGH und LVwG, Suche nach der Norm je 0 Treffer;
Volltext ‚Wildfolge Burgenland‘: Entscheidungen über die Abrundung von Jagdgebieten, meist zum Burgenländischen Jagdgesetz 2004,
eine (LVwG Burgenland E 025/10/2022.003/007) zu § 13 Abs 5 des Gesetzes 2017; keine zur Wildfolge selbst). Das belegt nicht, dass es keine gibt.

## Befunde

* **Nicht weiterjagen (`ohne_vertrag_nie_weiterbejagen`):** Ohne Wildfolgevertrag darf die Schützin oder der Schütze das
  übergewechselte Stück im fremden Revier nicht weiter bejagen. Eine Verordnung gegen Wildkrankheiten kann davon Ausnahmen
  anordnen (§ 94 Abs 2).
* **Wildbret und Trophäe (`erfolgreiche_nachsuche_teilt`):** Bringt die Schützin oder der Schütze das Schalenwild selbst zustande,
  gehört das Wildbret dem Revier, in dem es gefallen ist, die Trophäe aber der Schützin oder dem Schützen.

## Geltungsbeginn

§ 91 gilt seit 1. Mai 2017 unverändert. Die Strafrahmen sind die der seit 4. Juli 2024 geltenden Fassung des § 162. Die Form
`pflichtAm` gibt für frühere Tage `none`.

## Nicht modelliert

* Der Inhalt eines besonderen Wildfolgevertrags (er geht vor), § 91 Abs 2 zur Verständigung im Einzelnen, Abs 3 Z 6 (§ 20 Abs 4
  und 5, Flächen mit ruhender Jagd). Ausnahmen von § 91 Abs 1 durch Verordnung oder Bescheid gegen Wildkrankheiten (§ 94 Abs 2
  und 3). Verschulden, Strafbemessung, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 91 Burgenländisches Jagdgesetz 2017: Wildfolge: kein Weiterjagen im fremden Revier, Pflichten beim Verenden in Sichtweite, Wildbret und Trophäe | `ohne_vertrag_nie_weiterbejagen`, `erfolgreiche_nachsuche_teilt`

namespace AustrianLawLean.BgldJagdG.Wildfolge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, seit dem die hier gerechnete Regel gilt. -/
def geltungAb : Datum := ⟨2017, 5, 1⟩

/-- Gibt das Ergebnis nur für Tage ab `geltungAb` weiter; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if Datum.le geltungAb stichtag then some x else none

/-- § 91 Abs 3: Was die Nachbarn vereinbart haben. -/
inductive Vertrag where
  | keiner
  /-- Wildfolge nur grundsätzlich und ohne besondere Regelung eingeräumt. -/
  | grundsaetzlich
  /-- Besondere Regelung: Sie geht vor. -/
  | besonders
  deriving DecidableEq, Repr

/-- § 91 Abs 1: Darf die Schützin oder der Schütze das Stück im fremden Jagdgebiet weiter bejagen? Mit grundsätzlicher Einräumung
    und besonderer Regelung offen: Abs 3 regelt dann die Folge, nicht allgemein das Weiterbejagen. -/
def weiterbejagen : Vertrag → Wertung
  | .keiner => .nein
  | _ => .offen

/-- § 91 Abs 3 Z 4: Darf beim Überschreiten der Grenze eine Langwaffe mitgeführt werden? Nur für die grundsätzliche Einräumung
    geregelt; ohne Vertrag greift Abs 1, mit besonderer Regelung diese. -/
def langwaffeErlaubt : Vertrag → Option Bool
  | .grundsaetzlich => some false
  | _ => none

/-- Pflichten der Schützin oder des Schützen nach dem Schuss. -/
inductive Pflicht where
  /-- Abs 2: Anschuss, Fluchtrichtung und nach Möglichkeit die Übertrittsstelle kenntlich machen. Für die Verständigung des
      Jagdnachbarn und die Nachsuche muss die oder der Jagdausübungsberechtigte sorgen (§ 60 Abs 3). -/
  | kennzeichnen
  /-- Abs 3 Z 2: aufbrechen, versorgen, ohne Verzug benachrichtigen, bei Verderbsgefahr verwahren. -/
  | versorgenUndBenachrichtigen
  /-- Abs 3 Z 3: bergen, ehestens benachrichtigen, zur Verfügung halten. -/
  | bergenUndBenachrichtigen
  /-- Es gilt die besondere Regelung. -/
  | nachVertrag
  deriving DecidableEq, Repr

/-- § 91 Abs 2 und 3 Z 1 bis 3: Was ist zu tun? `verendetInSicht`: Das Stück verendet in Sichtweite der Schützin oder des
    Schützen; `schalenwild`: es ist Schalenwild. -/
def pflicht (v : Vertrag) (verendetInSicht schalenwild : Bool) : Pflicht :=
  match v with
  | .keiner => .kennzeichnen
  | .besonders => .nachVertrag
  | .grundsaetzlich =>
      if !verendetInSicht then .kennzeichnen
      else if schalenwild then .versorgenUndBenachrichtigen
      else .bergenUndBenachrichtigen

/-- `pflicht` zum Tag des Schusses. -/
def pflichtAm (tag : Datum) (v : Vertrag) (verendetInSicht schalenwild : Bool) : Option Pflicht :=
  amStichtag tag (pflicht v verendetInSicht schalenwild)

/-- Wem ein Teil des Stücks zusteht. -/
inductive Berechtigt where
  | revierDesFundes
  | schuetze
  deriving DecidableEq, Repr

/-- § 91 Abs 3 Z 5: Nach erfolgreicher Nachsuche der Schützin oder des Schützen auf Schalenwild: `(Wildbret, Trophäe)`; `none`: die
    Ziffer greift nicht. -/
def nachsucheAnteile (v : Vertrag) (schalenwild erfolgreichDurchSchuetzen : Bool) : Option (Berechtigt × Berechtigt) :=
  if v == .grundsaetzlich && schalenwild && erfolgreichDurchSchuetzen then some (.revierDesFundes, .schuetze) else none

/-- Ein Stück, das auf den Abschussplan anzurechnen ist (§ 91 Abs 3 Z 7). -/
structure Anrechnung where
  /-- Trophäenträger. -/
  trophaeentraeger : Bool
  /-- Gefunden, nicht mehr verwertbar und ohne Trophäe. -/
  unverwertbarOhneTrophaee : Bool
  /-- Die berechtigte Person des Gebiets, in dem angeschossen wurde, ist feststellbar. -/
  anschussFeststellbar : Bool

/-- Auf wessen Abschussplan das Stück kommt. -/
inductive Plan where
  | werDasStueckBekommt
  | werDieTrophaeeBekommt
  | revierDesAnschusses
  | revierDesFundes
  deriving DecidableEq, Repr

/-- § 91 Abs 3 Z 7 (nur für die grundsätzliche Einräumung). -/
def abschussplan (a : Anrechnung) : Plan :=
  if a.unverwertbarOhneTrophaee then (if a.anschussFeststellbar then .revierDesAnschusses else .revierDesFundes)
  else if a.trophaeentraeger then .werDieTrophaeeBekommt
  else .werDasStueckBekommt

/-- § 162 Abs 1 Z 9 und Abs 2 Z 16: Strafrahmen in Euro `(mindest, höchst)` bei Verstoß gegen § 91. Der höhere gilt für das
    Ausdehnen der Wildfolge auf fremdes Jagdgebiet, obwohl die Grenzen bekannt sein mussten. -/
def strafrahmen (ausgedehnt grenzenMusstenBekanntSein : Bool) : Nat × Nat :=
  if ausgedehnt && grenzenMusstenBekanntSein then (360, 3600) else (36, 1800)

/-- § 91 Abs 1: Ohne Vertrag nie. -/
theorem ohne_vertrag_nie_weiterbejagen (v : Vertrag) (h : v = .keiner) : weiterbejagen v = .nein := by
  subst h; rfl

/-- § 91 Abs 3 Z 5: Wildbret und Trophäe gehen an verschiedene Berechtigte. -/
theorem erfolgreiche_nachsuche_teilt (v : Vertrag) (s e : Bool) (a : Berechtigt × Berechtigt)
    (h : nachsucheAnteile v s e = some a) : a.1 ≠ a.2 := by
  unfold nachsucheAnteile at h
  split at h
  · cases h; decide
  · cases h

example : weiterbejagen .keiner = .nein ∧ weiterbejagen .grundsaetzlich = .offen ∧ weiterbejagen .besonders = .offen ∧
    langwaffeErlaubt .grundsaetzlich = some false ∧ langwaffeErlaubt .keiner = none := by decide

example : pflicht .keiner true true = .kennzeichnen ∧ pflicht .grundsaetzlich false true = .kennzeichnen ∧
    pflicht .grundsaetzlich true true = .versorgenUndBenachrichtigen ∧ pflicht .grundsaetzlich true false = .bergenUndBenachrichtigen ∧
    pflicht .besonders true true = .nachVertrag := by decide

example : nachsucheAnteile .grundsaetzlich true true = some (.revierDesFundes, .schuetze) ∧
    nachsucheAnteile .grundsaetzlich false true = none ∧ nachsucheAnteile .grundsaetzlich true false = none ∧
    nachsucheAnteile .keiner true true = none := by decide

example : abschussplan ⟨true, false, true⟩ = .werDieTrophaeeBekommt ∧ abschussplan ⟨false, false, true⟩ = .werDasStueckBekommt ∧
    abschussplan ⟨false, true, true⟩ = .revierDesAnschusses ∧ abschussplan ⟨false, true, false⟩ = .revierDesFundes := by decide

example : strafrahmen true true = (360, 3600) ∧ strafrahmen true false = (36, 1800) ∧ strafrahmen false true = (36, 1800) := by decide

example : pflichtAm ⟨2017, 4, 30⟩ .keiner false true = none ∧
    pflichtAm ⟨2017, 5, 1⟩ .keiner false true = some .kennzeichnen := by decide

end AustrianLawLean.BgldJagdG.Wildfolge

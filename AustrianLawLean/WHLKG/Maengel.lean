import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Mängelbehebung, Sanierung und Überwachung (§§ 25, 26)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 25 (`LWI40012106`), § 26 (`LWI40010927`).
Die Fassung des § 25 vom 5. Juni 2016 (`LWI40010926`) unterscheidet sich nur im Abschnittsverweis des Abs 3.

Zitate (wörtlich, gekürzt mit […]):
* **§ 25 Abs 3** (`LWI40012106`): „Werden die Grenzwerte gemäß dem 5. Abschnitt nicht eingehalten, ist die Feuerungsanlage oder
  das Blockheizkraftwerk innerhalb von längstens acht Wochen ab dem Zeitpunkt der Feststellung dieses Mangels zu sanieren. Diese
  Frist verlängert sich, falls die Behebung des Mangels nicht durch eine Wartung oder Reparatur erfolgen kann und es zu keinen
  unzumutbaren Belästigungen kommt:“ „auf höchstens zwei Jahre, wenn für die Sanierung die Anlage ganz oder ein wesentlicher
  Bauteil davon erneuert werden muss;“ „die Emissionsgrenzwerte um nicht mehr als 100 % und die Abgasverluste um nicht mehr als
  20 % überschritten werden und“
* **§ 25 Abs 5** (`LWI40012106`): „Nach Behebung der Mängel der Anlage ist diese innerhalb von vier Wochen einer neuerlichen
  Überprüfung gemäß § 23 zu unterziehen.“
* **§ 26 Abs 3** (`LWI40010927`): „Bei fruchtlosem Ablauf der Frist zur Behebung von Mängeln gemäß § 25 Abs. 3 ist die
  Stilllegung der Anlage aufzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist der Rechtsstand ab dem 5. Juni 2016; für die Feststellung eines Mangels davor liefert `sanierungEnde` `none`.
Die Sanierungsfrist ist eine Frist des Gesetzes für den Zustand der Anlage und keine Verfahrensfrist; die COVID-19-Regeln zu
Verfahrensfristen erfassen sie nicht. Ob Wiener Landesrecht im Frühjahr 2020 solche Fristen verlängert hat, wurde nicht
geprüft.

## Rechtsprechung

Am 29. Dezember 2026 abgefragt (Titel des Gesetzes, VwGH, LVwG und VfGH): kein Rechtssatz zu diesem Gesetz verzeichnet.
Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* **Z 2 vor Z 1.** Wer die Voraussetzungen der Z 2 (fünf Jahre) erfüllt, erfüllt auch die der Z 1 (zwei Jahre). Das Modell
  liest Z 2 als die besondere Regel.
* **Höchstfristen.** „längstens“ und „höchstens“ sind Obergrenzen: Die Frist im Prüfbericht (Abs 1) kann kürzer sein.
  `innerhalbHoechstfrist` sagt deshalb nur, ob die gesetzliche Obergrenze gewahrt ist.
* **Grenzwerte.** „um nicht mehr als 100 %“ liest das Modell als Messwert höchstens das Doppelte des Grenzwerts, „um nicht mehr
  als 20 %“ als Abgasverlust höchstens das 1,2-fache (relativ wie bei den Emissionen, nicht als 20 Prozentpunkte).
* **Ohne Überschreitung keine Sanierungsfrist.** Abs 3 gilt nur, wenn Grenzwerte nicht eingehalten werden; sonst
  `nichtErfasst`.

## Befunde

* Lässt sich der Mangel durch Wartung oder Reparatur beheben, bleibt es bei längstens acht Wochen
  (`wartbar_nur_acht_wochen`); länger ist die Frist nur, wenn zudem keine unzumutbaren Belästigungen entstehen und erneuert
  werden muss.

## Nicht modelliert

* § 25 Abs 1 und 2 (Vermerk im Prüfbericht, Meldung an die Behörde), Abs 4 (andere Mängel: Frist setzt das Prüforgan fest), § 26
  Abs 1, 4 und 5 (Kontrolle, Brennstofflager, Bescheidform), § 26 Abs 3 Satz 1 und 3.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 25 Abs 3 und 5, § 26 Abs 2 und 3 WHLKG 2015 | `wartbar_nur_acht_wochen`, `grosse_ueberschreitung_zwei_jahre`

namespace AustrianLawLean.WHLKG.Maengel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Die Tatsachen und Wertungen nach § 25 Abs 3. Messwert und Grenzwert je in derselben Einheit: `emission` für den am stärksten
überschrittenen Emissionsgrenzwert, `verlust` für den Abgasverlust. -/
structure Mangellage where
  /-- Kann der Mangel durch Wartung oder Reparatur behoben werden? -/
  wartungOderReparaturMoeglich : Wertung
  /-- Kommt es zu unzumutbaren Belästigungen? -/
  unzumutbareBelaestigung : Wertung
  /-- Muss die Anlage ganz oder ein wesentlicher Bauteil erneuert werden? -/
  erneuerungNoetig : Wertung
  emissionMess : Nat
  emissionGrenz : Nat
  verlustMess : Nat
  verlustGrenz : Nat
  deriving DecidableEq, Repr

/-- § 25 Abs 3 Z 2 lit a: Emissionsgrenzwerte um nicht mehr als 100 % und Abgasverluste um nicht mehr als 20 % überschritten.
@key 20000505/p25/abs3/z2 -/
def geringeUeberschreitung (l : Mangellage) : Bool :=
  decide (l.emissionMess ≤ 2 * l.emissionGrenz) && decide (5 * l.verlustMess ≤ 6 * l.verlustGrenz)

/-- Abgasverlust 12,1 % bei einem Grenzwert von 10,0 % (in Zehnteln): relativ gelesen sind das mehr als 20 % darüber, also nicht
gering. Nach der Gegenlesart in Prozentpunkten (2,1 Punkte) wäre es gering. -/
example : geringeUeberschreitung ⟨.nein, .nein, .ja, 0, 100, 121, 100⟩ = false ∧ 121 - 100 ≤ 200 := by decide

/-- Die gesetzliche Höchstfrist. -/
inductive Frist where
  | achtWochen
  | zweiJahre
  | fuenfJahre
  | offen
  /-- Kein Grenzwert überschritten: § 25 Abs 3 gilt nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 25 Abs 3: acht Wochen; verlängert nur, wenn die Behebung nicht durch Wartung oder Reparatur möglich ist und es zu keinen
unzumutbaren Belästigungen kommt und eine Erneuerung nötig ist. Feststehende Ausschlüsse gehen offenen Wertungen vor.
@key 20000505/p25/abs3
@nicht-modelliert 20000505/p25/abs1: Bekanntgabe und Vermerk im Prüfbericht
@nicht-modelliert 20000505/p25/abs2: Meldung an die Behörde beim Inverkehrbringen
@nicht-modelliert 20000505/p25/abs4: andere Mängel: die Frist setzt das Prüforgan fest
@nicht-modelliert 20000505/p26/abs1: Kontrolle durch die Überwachungsstelle, Brennstofflager
@nicht-modelliert 20000505/p26/abs4: Aufträge der Behörde außerhalb von Überprüfungen
@nicht-modelliert 20000505/p26/abs5: Bescheidform -/
def hoechstfrist (l : Mangellage) : Frist :=
  if l.emissionMess ≤ l.emissionGrenz ∧ l.verlustMess ≤ l.verlustGrenz then .nichtErfasst else
  match l.wartungOderReparaturMoeglich, l.unzumutbareBelaestigung, l.erneuerungNoetig with
  | .ja, _, _ => .achtWochen
  | _, .ja, _ => .achtWochen
  | _, _, .nein => .achtWochen
  | .nein, .nein, .ja => if geringeUeberschreitung l then .fuenfJahre else .zweiJahre
  | _, _, _ => .offen

/-- Beginn der Geltung. -/
def inKraft : Datum := ⟨2016, 6, 5⟩

/-- Der letzte Tag der Höchstfrist ab der Feststellung; `none` vor dem Inkrafttreten oder bei offener Frist. -/
def sanierungEnde (festgestellt : Datum) (f : Frist) : Option Datum :=
  if Datum.lt festgestellt inKraft then none
  else match f with
    | .achtWochen => some (festgestellt.plusTage 56)
    | .zweiJahre => some (festgestellt.plusJahre 2)
    | .fuenfJahre => some (festgestellt.plusJahre 5)
    | .offen => none
    | .nichtErfasst => none

/-- Ist die Sanierung am Tag `saniert` innerhalb der gesetzlichen Höchstfrist? `offen`, wenn der letzte Tag auf einen freien Tag
fällt und erst am nächsten Werktag saniert wird. -/
def innerhalbHoechstfrist (festgestellt : Datum) (f : Frist) (saniert : Datum) : Option Wertung :=
  (sanierungEnde festgestellt f).map (fun e => rechtzeitigMitOderOhneVerschiebung e saniert)

/-- § 25 Abs 5: letzter Tag der neuerlichen Überprüfung nach der Behebung.
@key 20000505/p25/abs5/satz1 -/
def nachpruefungBis (behoben : Datum) : Datum := behoben.plusTage 28

/-- Ist die neuerliche Überprüfung am `tag` rechtzeitig? `offen` über ein Ende an einem freien Tag. -/
def nachpruefungRechtzeitig (behoben tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (nachpruefungBis behoben) tag

/-- Die Gründe, aus denen die Überwachungsstelle nach § 26 Abs 2 anzeigen muss. -/
structure Feststellungen where
  ueberpruefungNachZeitraumVerweigert : Bool
  maengelNichtFristgerechtBehoben : Bool
  unzulaessigeBrennstoffeVerfeuertOderVorbereitet : Bool
  deriving DecidableEq, Repr

/-- § 26 Abs 2: Muss die Überwachungsstelle unverzüglich anzeigen? Jeder der drei Fälle genügt.
@key 20000505/p26/abs2 -/
def anzeigepflicht (f : Feststellungen) : Bool :=
  f.ueberpruefungNachZeitraumVerweigert || f.maengelNichtFristgerechtBehoben || f.unzulaessigeBrennstoffeVerfeuertOderVorbereitet

/-- § 26 Abs 3 Satz 2: Ist die Stilllegung aufzutragen? Nur nach fruchtlosem Ablauf einer Frist nach § 25 Abs 3.
@key 20000505/p26/abs3/satz2 -/
def stilllegungAufzutragen (fristAbgelaufen behobenBisFristende : Bool) : Bool := fristAbgelaufen && !behobenBisFristende

/-! ## Sätze -/

/-- Lässt sich der Mangel durch Wartung oder Reparatur beheben, bleibt es bei acht Wochen, auch wenn alles andere offen ist. -/
theorem wartbar_nur_acht_wochen (l : Mangellage) (hu : l.emissionGrenz < l.emissionMess)
    (h : l.wartungOderReparaturMoeglich = .ja) : hoechstfrist l = .achtWochen := by
  have : ¬ l.emissionMess ≤ l.emissionGrenz := by omega
  simp [hoechstfrist, this, h]

/-- Bei Überschreitung über die Grenzen der Z 2 hinaus, sonst feststehenden Verlängerungsgründen, sind es höchstens zwei Jahre. -/
theorem grosse_ueberschreitung_zwei_jahre (l : Mangellage) (h1 : l.wartungOderReparaturMoeglich = .nein)
    (h2 : l.unzumutbareBelaestigung = .nein) (h3 : l.erneuerungNoetig = .ja)
    (h4 : 2 * l.emissionGrenz < l.emissionMess) : hoechstfrist l = .zweiJahre := by
  have : ¬ l.emissionMess ≤ 2 * l.emissionGrenz := by omega
  have : ¬ l.emissionMess ≤ l.emissionGrenz := by omega
  simp [hoechstfrist, geringeUeberschreitung, *]

/-- Muster: nicht reparierbar, keine Belästigung, Erneuerung nötig; Grenzwert 100, Abgasverlustgrenze 10,0 %. -/
def musterSanierung (emission verlust : Nat) : Mangellage := ⟨.nein, .nein, .ja, emission, 100, verlust, 100⟩

example : hoechstfrist { musterSanierung 250 100 with wartungOderReparaturMoeglich := .ja, erneuerungNoetig := .offen } = .achtWochen :=
  wartbar_nur_acht_wochen _ (by decide) rfl
example : hoechstfrist (musterSanierung 201 100) = .zweiJahre :=
  grosse_ueberschreitung_zwei_jahre _ rfl rfl rfl (by decide)

/-- Die Grenzen der Z 2: das Doppelte des Emissionsgrenzwerts und das 1,2-fache des Abgasverlusts sind noch erfasst. -/
theorem fuenf_jahre_grenzen :
    hoechstfrist (musterSanierung 200 120) = .fuenfJahre ∧ hoechstfrist (musterSanierung 201 120) = .zweiJahre ∧
    hoechstfrist (musterSanierung 200 121) = .zweiJahre := by
  decide

/-- Belästigungen oder fehlende Erneuerung lassen es bei acht Wochen; offene Wertungen lassen die Frist offen. -/
theorem acht_wochen_oder_offen :
    hoechstfrist { musterSanierung 150 100 with unzumutbareBelaestigung := .ja } = .achtWochen ∧
    hoechstfrist { musterSanierung 150 100 with erneuerungNoetig := .nein } = .achtWochen ∧
    hoechstfrist { musterSanierung 150 100 with erneuerungNoetig := .offen } = .offen ∧
    hoechstfrist { musterSanierung 150 100 with unzumutbareBelaestigung := .offen } = .offen ∧
    hoechstfrist { musterSanierung 150 100 with wartungOderReparaturMoeglich := .offen } = .offen := by
  decide

/-- Ohne Überschreitung (auch genau am Grenzwert) gibt es keine Sanierungsfrist nach Abs 3; ein Punkt darüber genügt. -/
theorem grenzwert_eingehalten :
    hoechstfrist (musterSanierung 90 90) = .nichtErfasst ∧ hoechstfrist (musterSanierung 100 100) = .nichtErfasst ∧
    hoechstfrist (musterSanierung 101 100) = .fuenfJahre ∧ hoechstfrist (musterSanierung 100 101) = .fuenfJahre := by
  decide

/-- Feststellung am 4. Februar 2026: acht Wochen enden am 1. April, zwei und fünf Jahre am Jahrestag. -/
theorem sanierung_fristen :
    sanierungEnde ⟨2026, 2, 4⟩ .achtWochen = some ⟨2026, 4, 1⟩ ∧ sanierungEnde ⟨2026, 2, 4⟩ .zweiJahre = some ⟨2028, 2, 4⟩ ∧
    sanierungEnde ⟨2026, 2, 4⟩ .fuenfJahre = some ⟨2031, 2, 4⟩ ∧ sanierungEnde ⟨2026, 2, 4⟩ .offen = none ∧
    sanierungEnde ⟨2016, 6, 4⟩ .achtWochen = none := by
  decide +kernel

/-- Am letzten Tag ja, am Tag danach nein. -/
theorem sanierung_rechtzeitig :
    innerhalbHoechstfrist ⟨2026, 2, 4⟩ .achtWochen ⟨2026, 4, 1⟩ = some .ja ∧
    innerhalbHoechstfrist ⟨2026, 2, 4⟩ .achtWochen ⟨2026, 4, 2⟩ = some .nein ∧
    innerhalbHoechstfrist ⟨2026, 2, 4⟩ .offen ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Vier Wochen nach der Behebung am 1. April 2026 endet die Frist zur neuerlichen Überprüfung am 29. April. -/
theorem nachpruefung_beispiel : nachpruefungBis ⟨2026, 4, 1⟩ = ⟨2026, 4, 29⟩ ∧
    nachpruefungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 29⟩ = .ja ∧ nachpruefungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 30⟩ = .nein := by
  decide +kernel

/-- Jeder der drei Gründe des § 26 Abs 2 genügt für die Anzeige, ohne Grund keine. -/
theorem whlkg_anzeige_faelle :
    anzeigepflicht ⟨true, false, false⟩ = true ∧ anzeigepflicht ⟨false, true, false⟩ = true ∧
    anzeigepflicht ⟨false, false, true⟩ = true ∧ anzeigepflicht ⟨false, false, false⟩ = false := by
  decide

/-- Stilllegung nur nach abgelaufener Frist ohne Behebung. -/
theorem stilllegung_faelle :
    stilllegungAufzutragen true false = true ∧ stilllegungAufzutragen true true = false ∧ stilllegungAufzutragen false false = false := by
  decide

end AustrianLawLean.WHLKG.Maengel

import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Garagengesetz 2008: Ausgleichsabgabe, Fälligkeit, Erstattung und Strafen (§§ 55 bis 57 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026: § 55 `LWI40001325`, § 56 `LWI40001326` (Fassungsbeginn im
RIS 1. Jänner 2014), § 57 `LWI40013216` (seit 1. Jänner 2019; davor `LWI40001327` mit denselben Abs 1 und 2). Höhe der Abgabe
(§ 54) siehe `AustrianLawLean.WrGarG.Erfuellung` und `AustrianLawLean.GemeindeAbg.Ausgleichsabgaben`.

Zitate:
* **§ 55:** „Die Ausgleichsabgabe wird mit gesondertem Bescheid bemessen.“
* **§ 56 Abs 1:** „Die Ausgleichsabgabe ist binnen einem Monat nach Zustellung des Bemessungsbescheides zu entrichten.“
* **§ 56 Abs 5:** „Die Ansprüche nach Abs. 2 bis 4 sind spätestens bis zum Ablauf des dritten Kalenderjahres ab folgenden Stichtagen geltend zu machen:“
* **§ 56 Abs 6 Z 3:** „wer die Abgabe entrichtet hat, sofern keine andere Anspruchsberechtigung nach Z 1 und 2 besteht;“
* **§ 57 Abs 1:** „Handlungen oder Unterlassungen, durch welche die Ausgleichsabgabe verkürzt wird, sind als Verwaltungsübertretungen mit Geldstrafen bis 21.000 Euro zu bestrafen; für den Fall der Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe bis zu sechs Wochen festzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit `stichtag` geben vor dem 1. Jänner 2014 (Beginn der Fassungen im RIS) `none`; § 57 Abs 3 gibt es erst seit
1. Jänner 2019. § 57 Abs 1 und 2 lauten in der früheren Fassung gleich. Welche Fassung für eine Tat vor einer Änderung gilt,
richtet sich nach § 1 Abs 2 VStG; das prüft das Modell nicht.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim VwGH und beim LVwG Wien mit der Norm `"GaragenG Wr 2008"`; das LVwG Wien nennt § 55 in VGW-111/026/2854/2015
(9. 9. 2015, `ECLI:AT:LVWGWI:2015:VGW.111.026.2854.2015`), dort als Grundlage der gesonderten Vorschreibung bei fehlenden
Stellplätzen. Zu den Fristen des § 56 und zu § 57 wurde nichts Verwendbares gesehen.

## Befunde

* **Ein Monat auf den 24. Dezember endet später (`faellig_weihnachten`):** Fällt das Fristende auf den 24. Dezember oder einen
  freien Tag, ist die Abgabe erst am nächsten Werktag fällig (§ 108 Abs 3 BAO, als Verfahrensregel nach § 59 angewandt, Lesart).
* **Die Dreijahresfrist hat zwei Lesarten (`anspruchsfrist_grenzen`):** ‚Bis zum Ablauf des dritten Kalenderjahres ab‘ kann das
  Jahr des Ereignisses mitzählen oder nicht; dazwischen ist die Antwort offen.
* **Wer gezahlt hat, weicht dem, der den Stellplatz schafft (`zahler_weicht`):** Besteht eine Berechtigung nach Z 1 oder 2,
  hat der Zahler nach Z 3 keinen Anspruch, der Eigentümer nach Z 4 erst recht nicht.

## Nicht modelliert

* § 55: Bemessung mit gesondertem Bescheid, den eine Beschwerde nach § 52 Abs 1 nicht hindert: ohne eigene
  Voraussetzung, Zahl oder Frist.
* § 58 und § 59 (Behördenzuständigkeit und Verfahrensvorschriften: Verweise), § 60 (entfallen), § 61 (eigener Wirkungsbereich).
* Verjährung der Übertretung (§ 31 VStG) und der Abgabe.
* Die Erstattung nach § 56 Abs 4 Satz 2 nur auf Antrag: das Modell prüft die Voraussetzungen, nicht den Antrag.
* § 62 Abs 1 bis 7 und 9 (Übergang von 2009); Abs 8 und 10 gehören nicht zu dieser Abgabe.
-/
-- Modultabelle: §§ 55 bis 57 Wiener Garagengesetz 2008 | `faellig_weihnachten`, `anspruchsfrist_grenzen`, `zahler_weicht`

namespace AustrianLawLean.WrGarG.AbgabeVerfahren

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassungen im RIS. -/
def abRis (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2014, 1, 1⟩

/-! ## § 56 Abs 1: Fälligkeit -/

/-- § 56 Abs 1: letzter Tag der Entrichtung: ein Monat nach Zustellung des Bemessungsbescheides, verschoben nach § 108 Abs 3 BAO. -/
def faellig (zustellung : Datum) : Datum := fristendeBao108 (Datum.plusMonate zustellung 1)

/-- Rechtzeitig entrichtet? -/
def entrichtetRechtzeitig (stand zustellung tag : Datum) : Option Bool :=
  if !abRis stand then none else some (Datum.le tag (faellig zustellung))

/-- Zustellung am 24. November 2026: ein Monat endet am 24. Dezember, die Frist läuft bis Montag, 28. Dezember. Zustellung am
31. Jänner 2027: der 28. Februar (Sonntag) rückt auf den 1. März. -/
theorem faellig_weihnachten :
    faellig ⟨2026, 11, 24⟩ = ⟨2026, 12, 28⟩ ∧ faellig ⟨2027, 1, 31⟩ = ⟨2027, 3, 1⟩ ∧
    faellig ⟨2026, 3, 16⟩ = ⟨2026, 4, 16⟩ ∧
    entrichtetRechtzeitig ⟨2026, 11, 24⟩ ⟨2026, 11, 24⟩ ⟨2026, 12, 28⟩ = some true ∧
    entrichtetRechtzeitig ⟨2026, 11, 24⟩ ⟨2026, 11, 24⟩ ⟨2026, 12, 29⟩ = some false := by decide +kernel

/-! ## § 56 Abs 2 bis 4: Erstattungsgründe -/

/-- Was nach der Entrichtung geschehen ist. -/
inductive Grund where
  /-- Die Baubewilligung ist durch Verzicht oder Zeitablauf unwirksam geworden (Abs 2). -/
  | bewilligungErloschen
  /-- Nach Zahlung nach § 52 Abs 3 wurden fehlende Stellplätze ganz oder teilweise geschaffen oder vertraglich gesichert (Abs 3). -/
  | stellplaetzeNachgeschaffen
  /-- Eine Abänderung des Bauvorhabens mit Einfluss auf die Bemessungsgrundlage wurde bewilligt (Abs 4); `abgabeSinkt`: die
  geänderte Abgabe ist niedriger als die entrichtete. -/
  | vorhabenGeaendert (abgabeSinkt : Bool)
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 56 Abs 2 bis 4: Erstattungsanspruch nur, wenn die Abgabe entrichtet wurde. Beim Abs 4 wird zuerst der Bescheid von Amts
wegen geändert und dann ‚gegebenenfalls‘ erstattet: nur, wenn die Abgabe sinkt (Lesart von ‚gegebenenfalls‘). -/
def erstattungsgrund (entrichtet : Bool) (g : Grund) : Bool :=
  entrichtet && (match g with
    | .bewilligungErloschen | .stellplaetzeNachgeschaffen => true
    | .vorhabenGeaendert sinkt => sinkt
    | .keiner => false)

/-- § 56 Abs 4: Änderung von Amts wegen nach Zustellung des Bescheides, auch ohne Zahlung. -/
def bescheidAendern (bescheidZugestellt : Bool) : Grund → Bool
  | .vorhabenGeaendert _ => bescheidZugestellt
  | _ => false

theorem garagen_erstattung_beispiele :
    erstattungsgrund true .bewilligungErloschen = true ∧ erstattungsgrund false .bewilligungErloschen = false ∧
    erstattungsgrund true .keiner = false ∧ erstattungsgrund true (.vorhabenGeaendert true) = true ∧
    erstattungsgrund true (.vorhabenGeaendert false) = false ∧ bescheidAendern true (.vorhabenGeaendert false) = true ∧
    bescheidAendern true .stellplaetzeNachgeschaffen = false ∧ bescheidAendern false (.vorhabenGeaendert true) = false := by
  decide

/-! ## § 56 Abs 5: Frist für die Geltendmachung -/

/-- § 56 Abs 5: War der Anspruch am Tag `tag` noch rechtzeitig geltend gemacht? `ereignis` ist der Stichtag des jeweiligen
Absatzes (Erlöschen der Bewilligung, Einlangen der Mitteilung nach § 48 Abs 6, Rechtskraft des Bemessungsbescheides; ob bei einer Änderung nach Abs 4 der ursprüngliche oder der geänderte Bescheid gemeint
ist, sagt der Text nicht, die Eingabe wählt der Aufrufer).
Zählt das Jahr des Ereignisses mit, endet die Frist mit dem 31. Dezember von Jahr + 2; zählt es nicht, von Jahr + 3 (dort mit
der Verschiebung nach § 108 Abs 3 BAO, falls sie auf die Geltendmachung anzuwenden ist). Bis zum früheren Ende `ja`, nach dem
spätesten `nein`, dazwischen `offen`. Eine Geltendmachung vor dem Ereignis ist keine zulässige Eingabe (`none`). -/
def geltendMachungRechtzeitig (stand ereignis tag : Datum) : Option Wertung :=
  if !abRis stand || Datum.lt tag ereignis then none
  else if Datum.le tag ⟨ereignis.jahr + 2, 12, 31⟩ then some .ja
  else if Datum.lt (fristendeBao108 ⟨ereignis.jahr + 3, 12, 31⟩) tag then some .nein
  else some .offen

/-- Ereignis am 15. Mai 2026: bis 31. Dezember 2028 jedenfalls rechtzeitig, ab 1. Jänner 2030 nicht (31. Dezember 2029 ist ein
Montag, die Verschiebung ändert hier nichts), dazwischen offen. -/
theorem anspruchsfrist_grenzen :
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2028, 12, 31⟩ = some .ja ∧
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2029, 1, 1⟩ = some .offen ∧
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2029, 12, 31⟩ = some .offen ∧
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2030, 1, 1⟩ = some .nein ∧
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 5, 14⟩ = none ∧
    geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 5, 15⟩ = some .ja := by decide +kernel

/-! ## § 56 Abs 6: Anspruchsberechtigte -/

/-- Wer mit den Umständen zu tun hat. -/
structure Beteiligte where
  /-- Jemand hat einen fehlenden Stellplatz geschaffen (Z 1). -/
  schaffer : Bool
  /-- Jemand hat eine fehlende Einstellmöglichkeit nach § 51 vertraglich gesichert (Z 2). -/
  vertraglichGesichert : Bool
  /-- Jemand hat die Abgabe entrichtet. -/
  zahler : Bool
  deriving DecidableEq, Repr

/-- Die Berechtigten. -/
structure Berechtigt where
  schaffer : Bool
  vertragsSicherer : Bool
  zahler : Bool
  grundeigentuemer : Bool
  deriving DecidableEq, Repr

/-- § 56 Abs 6 Z 1 bis 4: Z 1 und 2 nebeneinander; Z 3 nur ohne Z 1 und 2; der Grundeigentümer nur ohne jede andere. -/
def berechtigte (b : Beteiligte) : Berechtigt :=
  let z12 := b.schaffer || b.vertraglichGesichert
  let z3 := !z12 && b.zahler
  { schaffer := b.schaffer, vertragsSicherer := b.vertraglichGesichert, zahler := z3,
    grundeigentuemer := !z12 && !z3 }

/-- Besteht eine Berechtigung nach Z 1 oder 2, hat weder der Zahler noch der Eigentümer einen Anspruch. -/
theorem zahler_weicht (b : Beteiligte) (h : b.schaffer = true ∨ b.vertraglichGesichert = true) :
    (berechtigte b).zahler = false ∧ (berechtigte b).grundeigentuemer = false := by
  rcases b with ⟨s, v, z⟩
  cases s <;> cases v <;> cases z <;> simp_all [berechtigte]

/-- Besteht ein Erstattungsanspruch, ist nach Abs 6 immer jemand berechtigt. -/
theorem immer_jemand (b : Beteiligte) :
    (berechtigte b).schaffer = true ∨ (berechtigte b).vertragsSicherer = true ∨ (berechtigte b).zahler = true ∨
      (berechtigte b).grundeigentuemer = true := by
  rcases b with ⟨s, v, z⟩
  cases s <;> cases v <;> cases z <;> decide

theorem garagen_berechtigte_beispiele :
    berechtigte ⟨false, false, true⟩ = ⟨false, false, true, false⟩ ∧ berechtigte ⟨false, false, false⟩ = ⟨false, false, false, true⟩ ∧
    berechtigte ⟨true, true, true⟩ = ⟨true, true, false, false⟩ := by decide

/-! ## § 57: Strafen -/

/-- Art der Übertretung. -/
inductive Uebertretung where
  /-- Handlung oder Unterlassung, durch die die Ausgleichsabgabe verkürzt wird (Abs 1). -/
  | verkuerzung
  /-- Sonstige Übertretung des Gesetzes oder der Verordnungen: Strafen nach der Bauordnung für Wien (Abs 2). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Höchststrafe in Cent und höchste Ersatzfreiheitsstrafe in Tagen (sechs Wochen = 42 Tage). -/
structure Rahmen where
  geldHoechstCent : Nat
  ersatzHoechstTage : Nat
  deriving DecidableEq, Repr

/-- § 57 Abs 1 und 2 am Stichtag: Rahmen für die Verkürzung der Ausgleichsabgabe; für sonstige Übertretungen richtet sich die
Strafe nach der Bauordnung für Wien, die nicht gelesen ist (`none`). -/
def strafrahmen (stichtag : Datum) : Uebertretung → Option Rahmen
  | .verkuerzung => if !abRis stichtag then none else some ⟨2100000, 42⟩
  | .sonstige => none

/-- Die verhängten Werte liegen im Rahmen (Geld in Cent, Ersatzfreiheit in Tagen). -/
def imRahmen (stichtag : Datum) (u : Uebertretung) (geldCent ersatzTage : Nat) : Option Bool :=
  (strafrahmen stichtag u).map (fun r => decide (geldCent ≤ r.geldHoechstCent) && decide (ersatzTage ≤ r.ersatzHoechstTage))

theorem garagen_strafrahmen_grenzen :
    imRahmen ⟨2026, 1, 1⟩ .verkuerzung 2100000 42 = some true ∧ imRahmen ⟨2026, 1, 1⟩ .verkuerzung 2100001 42 = some false ∧
    imRahmen ⟨2026, 1, 1⟩ .verkuerzung 2100000 43 = some false ∧ imRahmen ⟨2026, 1, 1⟩ .sonstige 1 1 = none ∧
    imRahmen ⟨2013, 1, 1⟩ .verkuerzung 1 1 = none := by decide

/-- § 57 Abs 3: § 33a VStG (Beraten statt Strafen) findet nur auf Übertretungen des § 13 Abs 2 in Verbindung mit § 135 BauO
Anwendung, seit 1. Jänner 2019. `true` heißt nur: § 33a VStG ist nicht ausgeschlossen. Vor 2019 gab es den Absatz nicht (`none`: das allgemeine VStG ist nicht gelesen). -/
def beratenNichtAusgeschlossen (tatTag : Datum) (verstossGegenParagraph13Abs2 : Bool) : Option Bool :=
  if Datum.lt tatTag ⟨2019, 1, 1⟩ then none else some verstossGegenParagraph13Abs2

theorem beraten_nur_pruefbuch :
    beratenNichtAusgeschlossen ⟨2019, 1, 1⟩ true = some true ∧ beratenNichtAusgeschlossen ⟨2019, 1, 1⟩ false = some false ∧
    beratenNichtAusgeschlossen ⟨2018, 12, 31⟩ true = none := by decide

-- § 56 Abs 5: Ereignis 2021, das spätere Fristende ist Dienstag, der 31. Dezember 2024; an diesem Tag noch offen.
example : geltendMachungRechtzeitig ⟨2026, 1, 1⟩ ⟨2021, 5, 15⟩ ⟨2024, 12, 31⟩ = some .offen := by decide +kernel

end AustrianLawLean.WrGarG.AbgabeVerfahren

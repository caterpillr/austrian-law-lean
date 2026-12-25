import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Persönliche Voraussetzungen (§ 6 Oö. SHG)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Oö. Sozialhilfegesetz 1998 (Gesetzesnummer 10000617).
Dokumentnummern: § 6 `LOO40020549` (Fassung LGBl. Nr. 107/2019, ab 1. Jänner 2020), § 7 `LOO40020550`, § 18
`LOO40026618` (ab 1. Februar 2026), § 19 `LOO40020553` (ab 1. Jänner 2020).

Zitate (wörtlich, Auszüge):
* **§ 6 Abs 1 Z 1:** „Soziale Hilfe kann, sofern dieses Landesgesetz nichts anderes bestimmt, nur Personen geleistet
  werden, die 1. a) sich tatsächlich im Land Oberösterreich aufhalten und b) ihren rechtmäßigen Aufenthalt in
  Österreich haben, es sei denn diese Person ist lediglich auf Grund eines Touristensichtvermerkes oder einer
  entsprechenden Ausnahme von der Sichtvermerkspflicht eingereist;“
* **§ 6 Abs 2:** „Soziale Hilfe kann auch Hilfebedürftigen ohne rechtmäßigen Aufenthalt, insbesondere wenn über die
  Rechtmäßigkeit ihres Aufenthaltes noch nicht rechtskräftig entschieden ist oder ihre Abschiebung aufgeschoben wurde,
  sowie den anderen gemäß Abs. 1 Z 1 lit. b ausgeschlossenen Personen auf der Grundlage des Privatrechtes geleistet
  werden, soweit dies zur Vermeidung besonderer Härten erforderlich ist.“
* **§ 6 Abs 3:** „Ist die hilfebedürftige Person Asylwerber, kann soziale Hilfe nur auf der Grundlage des Privatrechtes
  und nur soweit geleistet werden, als eine vergleichbare Leistung nicht auf Grund einer anderen gesetzlichen Grundlage
  geltend gemacht werden kann.“
* **§ 6 Abs 4:** „Abweichend von Abs. 1 kann soziale Hilfe gemäß §§ 18 und 19 unbeschadet zwingender völkerrechtlicher
  oder unionsrechtlicher Verpflichtungen nur an österreichische Staatsbürgerinnen bzw. Staatsbürger und Asylberechtigte
  sowie dauerhaft niedergelassene Fremde geleistet werden, die sich seit mindestens fünf Jahren dauerhaft, tatsächlich
  und rechtmäßig im Bundesgebiet aufhalten.“
* **§ 18 Abs 1 (Hilfe zur Arbeit):** „Arbeitsfähigen bezugsberechtigten Personen […], die trotz entsprechender Bemühungen
  keine Erwerbsmöglichkeit finden, kann an Stelle von Leistungen der Sozialhilfe […] Hilfe zur Arbeit angeboten werden,
  sofern keine Maßnahmen des Arbeitsmarktservice in Frage kommen.“
* **§ 19 Abs 1 (einmalige Hilfen):** „Hilfe in besonderen sozialen Lagen kann Personen im Sinn des § 5 Oö.
  Sozialhilfe-Ausführungsgesetz gewährt werden, die 1. auf Grund ihrer besonderen persönlichen, familiären oder
  wirtschaftlichen Verhältnisse oder 2. infolge außergewöhnlicher Ereignisse einer sozialen Gefährdung ausgesetzt sind
  und der Hilfe der Gemeinschaft bedürfen.“

Die Fünfjahresfrist des Abs 4 ist im Modell 60 volle Monate (Lesart). Die Leistungen des Lebensunterhalts liegen nach
diesem Gesetz im Oö. Sozialhilfe-Ausführungsgesetz (nicht modelliert); dieses Modul regelt nur, wer nach § 6 berechtigt
ist, nicht die Höhe.

## Geltungsbeginn

§ 6 Abs 4 (der engere Personenkreis für §§ 18 und 19) gilt in der geltenden Fassung seit 1. Jänner 2020 (LGBl. Nr. 107/2019). Die
Fassung davor (`LOO12009139`, gelesen zum 31. Dezember 2019) hatte keinen Abs 4; `personenkreis1819Am` antwortet deshalb für frühere
Tage `none`. Die Funktionen ohne Datum rechnen die geltende Fassung.

## Rechtsprechung

Abgefragt (17. 12. 2026, RIS): `judikatur "SHG Oö 1998 §6"` beim `Vwgh` (2 Rechtssätze, gelesen) und beim `Lvwg` (0 Treffer). Beide
Rechtssätze (VwGH 2006/10/0060, ECLI:AT:VWGH:2009:2006100060.X01 und .X02) betreffen Einkommen und Vermögen bei der Einstellung der
Hilfe (§§ 7, 9), nicht die hier modellierten Abs 2 bis 4; kein Rechtssatz ist hier zitiert.

## Befunde

* **Die Fünfjahresregel gilt nur für §§ 18 und 19 (`fuenf_jahre_nur_18_19`):** Die Rechtsform der Hilfe nach Abs 1 (`form`) hängt für
  jede Person unabhängig von der Aufenthaltsdauer ab (Allsatz); der Personenkreis für Hilfe zur Arbeit und einmalige Hilfen in besonderen
  sozialen Lagen (`personenkreis1819`) hängt von ihr ab. Einem Fremden mit zwei Jahren rechtmäßigem Aufenthalt kann also Soziale Hilfe nach
  Abs 1 öffentlich-rechtlich geleistet werden; für §§ 18 und 19 ist er nur dann im Personenkreis, wenn die Gleichstellung nach Abs 4 Satz 2
  festgestellt ist (ohne sie: nicht, offen: offen). Der Wortlaut sagt „Abweichend von Abs. 1“ und engt nur diese beiden ein.
  Dieser Befund gilt unter der Annahme, dass Notlage (§ 7) und Bereitschaft (§ 6 Abs 1 Z 3) erfüllt sind (nicht modelliert).
* **Asylwerber bekommen nur Privatrecht, und nur wenn nichts Vergleichbares anders besteht (`asylwerber_privat`):**
  Ein Asylwerber bekommt keine Hilfe in öffentlich-rechtlicher Form; Abs 3 lässt nur Leistungen auf privatrechtlicher Grundlage
  zu (`form` liefert für ihn nie `.oeffentlichRechtlich`). Hat er eine vergleichbare Leistung aus einer anderen gesetzlichen Grundlage, gibt es nichts.
* **Ohne rechtmäßigen Aufenthalt nur auf Härte, und dann privatrechtlich (`ohne_aufenthalt_nur_haerte`):** Die Wertung der
  Härte entscheidet; sie bleibt `offen`, solange niemand sie entscheidet.

## Nicht modelliert

* Die soziale Notlage (§ 7) und die Bereitschaft zur Abwendung (§ 8): Tatsachen ohne Modell.
* Die Gleichstellung nach § 6 Abs 4 Satz 2 (EU-, EWR-, Schweizer Bürger und Drittstaatsangehörige vor Ablauf der Frist, nur
  wenn zwingend geboten und festgestellt) im Einzelnen: als Wertung `gleichstellungAbs4` eingegeben, nicht hergeleitet; ebenso
  der Vorbehalt „unbeschadet zwingender völkerrechtlicher oder unionsrechtlicher Verpflichtungen“ in Satz 1.
* Der Begriff „rechtmäßiger Aufenthalt“ und die Frage, wann eine Ausnahme von der Sichtvermerkspflicht vorliegt: Eingaben.
* Die Leistungen des Lebensunterhalts und deren Höhe (Oö. Sozialhilfe-Ausführungsgesetz). Kostenbeitrag, Heimanspruch und Kosten
  Dritter stehen in `OoeSHG.Leistung`, Rückerstattung in `OoeSHG.Rueckerstattung`, Ersatz und Verjährung in `OoeSHG.Ersatz` und
  `OoeSHG.Verjaehrung` (§ 10 ist entfallen).
* Die Gesetzesstellen in § 18 Abs 2 bis 6 und § 19 Abs 2 bis 4 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Oö. SHG 1998 (persönliche Voraussetzungen, Rechtsform) | `fuenf_jahre_nur_18_19`, `asylwerber_privat`, `ohne_aufenthalt_nur_haerte`

namespace AustrianLawLean.OoeSHG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gruppen, die § 6 Oö. SHG unterscheidet. -/
inductive Status where
  /-- Österreichische Staatsbürger. -/
  | staatsbuerger
  /-- Asylberechtigte. -/
  | asylberechtigt
  /-- Asylwerber (§ 6 Abs 3). -/
  | asylwerber
  /-- Sonstige Fremde. -/
  | fremd
  deriving DecidableEq, Repr

/-- Eine Person mit den Tatsachen des § 6. Jedes Feld ist Pflicht. -/
structure Person where
  /-- Gruppe. -/
  status : Status
  /-- Tatsächlicher Aufenthalt im Land Oberösterreich (§ 6 Abs 1 Z 1 lit a). -/
  aufenthaltOoe : Bool
  /-- Rechtmäßiger Aufenthalt in Österreich (§ 6 Abs 1 Z 1 lit b). -/
  rechtmaessig : Bool
  /-- Einreise nur mit Touristensichtvermerk oder als Ausnahme davon (§ 6 Abs 1 Z 1 lit b, Ausnahme). -/
  touristeneinreise : Bool
  /-- Eine vergleichbare Leistung kann aus einer anderen gesetzlichen Grundlage geltend gemacht werden (§ 6 Abs 3). -/
  vergleichbarAnderswo : Bool
  /-- Dauer des dauerhaften, tatsächlichen und rechtmäßigen Aufenthalts in vollen Monaten (§ 6 Abs 4). -/
  monateAufenthalt : Nat
  /-- Dauerhaft niedergelassen (§ 6 Abs 4). -/
  dauerhaftNiedergelassen : Bool
  /-- Besondere Härte, die die Hilfe erfordert (§ 6 Abs 2). Wertung. -/
  haerte : Wertung
  /-- § 6 Abs 4 Satz 2: Vor Ablauf der Fünfjahresfrist ist die Gewährung auf Grund völkerrechtlicher oder unionsrechtlicher Vorschriften
      zwingend geboten und im Einzelfall nach Anhörung der Fremdenbehörde festgestellt (Gleichstellung). Wertung, keine Voreinstellung. -/
  gleichstellungAbs4 : Wertung

/-- Die Rechtsform, in der Hilfe nach § 6 geleistet werden kann. `offen` heißt: die Härte-Wertung ist nicht entschieden. -/
inductive Form where
  /-- Öffentlich-rechtlich: Hilfe nach dem Gesetz (Abs 1). -/
  | oeffentlichRechtlich
  /-- Nur auf der Grundlage des Privatrechtes (Abs 2 und 3). -/
  | privatrechtlich
  /-- Keine Hilfe nach diesem Gesetz (feststehend). -/
  | keine
  /-- Die Härte-Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 3: die Rechtsform der Hilfe. Feststehende Gründe (kein Aufenthalt in Oö.) gehen vor der Wertung; Asylwerber sind
    nur privatrechtlich und nur ohne vergleichbare Leistung. -/
def form (p : Person) : Form :=
  if !p.aufenthaltOoe then .keine
  else if p.status == .asylwerber then (if p.vergleichbarAnderswo then .keine else .privatrechtlich)
  else if p.rechtmaessig && !p.touristeneinreise then .oeffentlichRechtlich
  else match p.haerte with
    | ja => .privatrechtlich
    | nein => .keine
    | offen => .offen

/-- § 6 Abs 4: Für Hilfe zur Arbeit (§ 18) und einmalige Hilfen (§ 19) nur Staatsbürger, Asylberechtigte und dauerhaft niedergelassene
    Fremde mit fünf Jahren (Lesart: 60 Monate); vor Ablauf der Frist sind aufenthaltsberechtigte EU-, EWR-, Schweizer Bürger und
    Drittstaatsangehörige nach Satz 2 nur gleichgestellt, soweit die Gleichstellung zwingend geboten und festgestellt ist (Wertung
    `gleichstellungAbs4`; ob die Person zum Kreis des Satzes 2 gehört, entscheidet der Aufrufer mit dieser Wertung). `ja` heißt nur: der
    Personenkreis des Abs 4 ist gegeben (notwendige Bedingung, „nur …“), nicht schon „Hilfe nach §§ 18, 19“; `nein` heißt: er ist nicht
    gegeben. **Lesart zum Relativsatz:** Der Satzbau erlaubt zwei Lesarten, ob „die sich seit mindestens fünf Jahren … aufhalten“ nur die dauerhaft
    niedergelassenen Fremden oder alle drei Gruppen betrifft; hier die enge Lesart (nur Fremde), weil Satz 2 nur Fremde gleichstellt und
    Staatsbürger vor Ablauf der Frist sonst ohne Grund schlechter stünden. Die weite steht zum Vergleich in `personenkreis1819Weit`
    (`lesarten_abs4_unterschied`, `weite_lesart_tabelle`). -/
def personenkreis1819 (p : Person) : Wertung :=
  if p.status == .staatsbuerger || p.status == .asylberechtigt then ja
  else if p.status == .fremd && p.dauerhaftNiedergelassen && decide (60 ≤ p.monateAufenthalt) then ja
  else p.gleichstellungAbs4

/-- Weite Lesart zu Abs 4 (nur zum Vergleich, sachlich unplausibel): Die Fünfjahresfrist gilt für alle drei Gruppen (Staatsbürger,
    Asylberechtigte, Fremde). Staatsbürger und Asylberechtigte vor Ablauf der Frist sind dann nicht im Kreis (Satz 2 stellt nur Fremde
    gleich); Fremde vor Ablauf hängen an der Gleichstellung. -/
def personenkreis1819Weit (p : Person) : Wertung :=
  if decide (60 ≤ p.monateAufenthalt)
      && (p.status == .staatsbuerger || p.status == .asylberechtigt || (p.dauerhaftNiedergelassen && p.status == .fremd)) then ja
  else if p.status == .staatsbuerger || p.status == .asylberechtigt then nein
  else p.gleichstellungAbs4

/-- Muster: rechtmäßig aufhältige Fremde in Oberösterreich mit `m` Monaten, ohne Touristeneinreise, Härte offen, ohne Gleichstellung nach
    Abs 4 Satz 2 (verneint). -/
def musterFremd (m : Nat) : Person :=
  { status := .fremd, aufenthaltOoe := true, rechtmaessig := true, touristeneinreise := false,
    vergleichbarAnderswo := false, monateAufenthalt := m, dauerhaftNiedergelassen := true, haerte := offen,
    gleichstellungAbs4 := nein }

/-- Die Fünfjahresregel betrifft nur §§ 18 und 19: Die Rechtsform nach Abs 1 hängt für jede Person nicht von der Aufenthaltsdauer ab
    (Allsatz), der Personenkreis des Abs 4 schon. Beispiel: Eine Fremde mit zwei Jahren ohne Gleichstellung nach Abs 4 Satz 2 kann Hilfe
    nach Abs 1 öffentlich-rechtlich bekommen, ist aber für §§ 18 und 19 nicht im Personenkreis; mit 60 Monaten ist sie es. Ist die
    Gleichstellung offen, bleibt es vor Ablauf der Frist offen. -/
theorem fuenf_jahre_nur_18_19 :
    (∀ (p : Person) (m : Nat), form { p with monateAufenthalt := m } = form p) ∧
    form (musterFremd 24) = .oeffentlichRechtlich ∧ personenkreis1819 (musterFremd 24) = nein ∧
    personenkreis1819 (musterFremd 59) = nein ∧ personenkreis1819 (musterFremd 60) = ja ∧
    personenkreis1819 { musterFremd 24 with gleichstellungAbs4 := offen } = offen ∧
    personenkreis1819 { musterFremd 24 with gleichstellungAbs4 := ja } = ja := by
  refine ⟨fun p m => rfl, ?_⟩
  decide

/-- Staatsbürger und Asylberechtigte sind im Personenkreis des Abs 4 ohne Wartezeit (enge Lesart), auch mit 0 Monaten; Asylwerber und
    Fremde ohne fünf Jahre hängen an der Gleichstellung; wer nicht dauerhaft niedergelassen ist, auch nach 60 Monaten. -/
theorem personenkreis_je_status :
    personenkreis1819 { musterFremd 0 with status := .staatsbuerger } = ja ∧
    personenkreis1819 { musterFremd 0 with status := .asylberechtigt } = ja ∧
    personenkreis1819 { musterFremd 0 with status := .asylwerber } = nein ∧
    personenkreis1819 { musterFremd 60 with status := .asylwerber } = nein ∧
    personenkreis1819 { musterFremd 60 with dauerhaftNiedergelassen := false } = nein := by
  decide

/-- Die beiden Lesarten des Relativsatzes in Abs 4 gehen auseinander: Ein Staatsbürger mit 24 Monaten Aufenthalt zählt in der engen
    Lesart zum Kreis, in der weiten nicht. -/
theorem lesarten_abs4_unterschied :
    personenkreis1819 { musterFremd 24 with status := .staatsbuerger } = ja ∧
    personenkreis1819Weit { musterFremd 24 with status := .staatsbuerger } = nein := by
  decide

/-- Die weite Lesart im Einzelnen (damit ihre Zweige nicht ungeprüft bleiben): ab 60 Monaten sind Staatsbürger, Asylberechtigte und
    dauerhaft niedergelassene Fremde im Kreis, vorher nur Fremde mit festgestellter Gleichstellung; Staatsbürger und Asylberechtigte vor
    Ablauf der Frist nicht (auch bei Gleichstellung `ja`); Asylwerber und nicht dauerhaft niedergelassene Fremde hängen an der Gleichstellung. -/
theorem weite_lesart_tabelle :
    personenkreis1819Weit { musterFremd 60 with status := .staatsbuerger } = ja ∧
    personenkreis1819Weit { musterFremd 60 with status := .asylberechtigt } = ja ∧
    personenkreis1819Weit (musterFremd 60) = ja ∧
    personenkreis1819Weit (musterFremd 59) = nein ∧
    personenkreis1819Weit { musterFremd 59 with status := .staatsbuerger } = nein ∧
    personenkreis1819Weit { musterFremd 59 with status := .asylberechtigt } = nein ∧
    personenkreis1819Weit { musterFremd 59 with status := .staatsbuerger, gleichstellungAbs4 := ja } = nein ∧
    personenkreis1819Weit { musterFremd 59 with status := .asylberechtigt, gleichstellungAbs4 := ja } = nein ∧
    personenkreis1819Weit { musterFremd 24 with gleichstellungAbs4 := ja } = ja ∧
    personenkreis1819Weit { musterFremd 60 with status := .asylwerber } = nein ∧
    personenkreis1819Weit { musterFremd 60 with dauerhaftNiedergelassen := false } = nein ∧
    personenkreis1819Weit { musterFremd 60 with status := .staatsbuerger, dauerhaftNiedergelassen := false } = ja := by
  decide

/-- Allsatz: Ein Asylwerber bekommt nie Hilfe in öffentlich-rechtlicher Form (Abs 3). Das Modell entscheidet für ihn die Härte
    nach Abs 2 nicht (Lesart: Abs 3 geht vor; der Wortlaut lässt offen, ob Abs 2 mitgilt). -/
theorem asylwerber_nie_oeffentlich (p : Person) (h : p.status = .asylwerber) : form p ≠ .oeffentlichRechtlich := by
  unfold form
  by_cases a : p.aufenthaltOoe = true <;> by_cases v : p.vergleichbarAnderswo = true <;> simp [h, a, v]

/-- Touristeneinreise: nur auf Härte, wie ohne rechtmäßigen Aufenthalt (Abs 1 Z 1 lit b, Ausnahme). -/
theorem touristeneinreise_haerte :
    form { musterFremd 60 with touristeneinreise := true, haerte := ja } = .privatrechtlich ∧
    form { musterFremd 60 with touristeneinreise := true, haerte := nein } = .keine ∧
    form { musterFremd 60 with touristeneinreise := true, haerte := offen } = .offen := by
  decide

/-- Asylwerber: nur privatrechtlich, und nur ohne vergleichbare Leistung anderswo. -/
theorem asylwerber_privat :
    form { musterFremd 0 with status := .asylwerber } = .privatrechtlich ∧
    form { musterFremd 0 with status := .asylwerber, vergleichbarAnderswo := true } = .keine := by
  decide

/-- Ohne rechtmäßigen Aufenthalt (oder mit Touristeneinreise) nur bei einer Härte, und dann nur privatrechtlich; die Härte-Wertung
    bleibt offen, solange sie niemand entscheidet. -/
theorem ohne_aufenthalt_nur_haerte :
    form { musterFremd 60 with rechtmaessig := false, haerte := offen } = .offen ∧
    form { musterFremd 60 with rechtmaessig := false, haerte := ja } = .privatrechtlich ∧
    form { musterFremd 60 with rechtmaessig := false, haerte := nein } = .keine := by
  decide

/-- Feststehend schlägt offen: ohne Aufenthalt in Oberösterreich ist die Form `keine`, auch bei offener Härte. -/
theorem ohne_ooe_feststehend :
    form { musterFremd 60 with aufenthaltOoe := false, haerte := offen } = .keine := by
  decide

/-! ## Geltungsbeginn des Abs 4 -/

/-- Seit diesem Tag gilt § 6 mit Abs 4. -/
def giltAbAbs4 : AustrianLawLean.Grundlagen.Datum := ⟨2020, 1, 1⟩

/-- § 6 Abs 4 an einem `stichtag` (Tag, für den Hilfe nach §§ 18, 19 begehrt wird): vor dem 1. Jänner 2020 `none`, weil die frühere
    Fassung Abs 4 nicht hatte und das Modell sie nicht rechnet. -/
def personenkreis1819Am (stichtag : AustrianLawLean.Grundlagen.Datum) (p : Person) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag giltAbAbs4 then none else some (personenkreis1819 p)

/-- **Vor 2020 keine Antwort:** Am 31. Dezember 2019 rechnet das Modell nichts, am 1. Jänner 2020 die geltende Fassung. -/
theorem personenkreis_vor_2020 (p : Person) :
    personenkreis1819Am ⟨2019, 12, 31⟩ p = none ∧ personenkreis1819Am ⟨2020, 1, 1⟩ p = some (personenkreis1819 p) := by
  have h1 : AustrianLawLean.Grundlagen.Datum.lt ⟨2019, 12, 31⟩ giltAbAbs4 = true := by decide
  have h2 : AustrianLawLean.Grundlagen.Datum.lt ⟨2020, 1, 1⟩ giltAbAbs4 = false := by decide
  simp [personenkreis1819Am, h1, h2]

example : personenkreis1819Am ⟨2019, 12, 31⟩ (musterFremd 24) = none ∧
    personenkreis1819Am ⟨2026, 1, 1⟩ (musterFremd 24) = some .nein ∧
    personenkreis1819Am ⟨2026, 1, 1⟩ (musterFremd 60) = some .ja := by decide +kernel

end AustrianLawLean.OoeSHG.Anspruch

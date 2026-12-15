import AustrianLawLean.Grundlagen.Wertung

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

## Rechtsprechung

Nicht abgefragt. Keine Rechtssätze sind hier zitiert.

## Befunde

* **Die Fünfjahresregel gilt nur für §§ 18 und 19 (`fuenf_jahre_nur_18_19`):** Ein Fremder mit zwei Jahren rechtmäßigem
  Aufenthalt bekommt Soziale Hilfe nach Abs 1 in öffentlich-rechtlicher Form, aber weder Hilfe zur Arbeit noch einmalige
  Hilfen in besonderen sozialen Lagen. Der Wortlaut sagt „Abweichend von Abs. 1“ und engt nur diese beiden ein.
  Dieser Befund gilt unter der Annahme, dass Notlage (§ 7) und Bereitschaft (§ 6 Abs 1 Z 3) erfüllt sind (nicht modelliert).
* **Asylwerber bekommen nur Privatrecht, und nur wenn nichts Vergleichbares anders besteht (`asylwerber_privat`):**
  Ein Asylwerber ist nicht vom Leistungsanspruch im öffentlichen Recht ausgeschlossen, sondern nur in dieser Form
  beschränkt (Abs 3). Hat er eine vergleichbare Leistung aus einer anderen gesetzlichen Grundlage, gibt es nichts.
* **Ohne rechtmäßigen Aufenthalt nur auf Härte, und dann privatrechtlich (`ohne_aufenthalt_nur_haerte`):** Die Wertung der
  Härte entscheidet; sie bleibt `offen`, solange niemand sie entscheidet.

## Nicht modelliert

* Die soziale Notlage (§ 7) und die Bereitschaft zur Abwendung (§ 8): Tatsachen ohne Modell.
* Die Gleichstellung nach § 6 Abs 4 Satz 2 (EU/EWR-Bürger, Schweizer und Drittstaatsangehörige vor Ablauf der Frist, nur
  wenn zwingend geboten und festgestellt): Das Modell kennt keinen solchen Status; für §§ 18 und 19 ist die Antwort daher nur
  für Staatsbürger, Asylberechtigte und Fremde mit fünf Jahren richtig.
* Der Begriff „rechtmäßiger Aufenthalt“ und die Frage, wann eine Ausnahme von der Sichtvermerkspflicht vorliegt: Eingaben.
* Die Leistungen des Lebensunterhalts und deren Höhe (Oö. Sozialhilfe-Ausführungsgesetz), der Kostenbeitrag (§ 9) und die Rückersatz-
  pflicht (§ 10 f.).
* Die Gesetzesstellen in § 18 Abs 2 bis 6 und § 19 Abs 2 bis 4 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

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
  /-- Dauer des dauerhaften, tatsächlichen und rechtmäßigen Aufenthalts in Monaten (§ 6 Abs 4). -/
  monateAufenthalt : Nat
  /-- Dauerhaft niedergelassen (§ 6 Abs 4). -/
  dauerhaftNiedergelassen : Bool
  /-- Besondere Härte, die die Hilfe erfordert (§ 6 Abs 2). Wertung. -/
  haerte : Wertung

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
    Fremde mit fünf Jahren (Lesart: 60 Monate). -/
def fuenfJahreFuer1819 (p : Person) : Bool :=
  p.status == .staatsbuerger || p.status == .asylberechtigt
    || (p.dauerhaftNiedergelassen && decide (60 ≤ p.monateAufenthalt) && p.status == .fremd)

/-- Muster: rechtmäßig aufhältige Fremde in Oberösterreich mit `m` Monaten, ohne Touristeneinreise, Härte offen. -/
def musterFremd (m : Nat) : Person :=
  { status := .fremd, aufenthaltOoe := true, rechtmaessig := true, touristeneinreise := false,
    vergleichbarAnderswo := false, monateAufenthalt := m, dauerhaftNiedergelassen := true, haerte := offen }

/-- Die Fünfjahresregel betrifft nur §§ 18 und 19: eine Fremde mit zwei Jahren hat Hilfe nach Abs 1, aber nicht für §§ 18 und 19. -/
theorem fuenf_jahre_nur_18_19 :
    form (musterFremd 24) = .oeffentlichRechtlich ∧ fuenfJahreFuer1819 (musterFremd 24) = false ∧
    fuenfJahreFuer1819 (musterFremd 60) = true := by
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

end AustrianLawLean.OoeSHG.Anspruch

import AustrianLawLean.GGG.Eintragungsgebuehr
import AustrianLawLean.Grundlagen.Datum

/-!
# Eintragungsgebühr beim Erbe: Begünstigung nach § 26a GGG und der Zeitpunkt der Inanspruchnahme (GGG § 26a Abs 1 und 2, § 2 Z 4, Art VI Z 74)

Fassung: RIS, Gerichtsgebührengesetz (Gesetzesnummer 10002667). § 26a Art 1: Fassung bis 30. 4. 2022
(`NOR40214122`, abgefragt mit `--datum 2022-04-30`) und geltende Fassung am 6. Dezember 2026
(`NOR40243698`); § 2 Art 1: Fassung vom 30. 4. 2022 `NOR40237152`, heute `NOR40279819`; Art VI
Übergangsbestimmungen `NOR40279825` (Z 74).

Zitate (alle wörtlich):
* **§ 26a Abs 1 Satz 1 und Z 1 GGG (beide Fassungen gleich):** „Abweichend von § 26 ist für die Bemessung der
  Eintragungsgebühr bei den nachstehend angeführten begünstigten Erwerbsvorgängen der dreifache
  Einheitswert, maximal jedoch 30% des Werts des einzutragenden Rechts (§ 26 Abs. 1), heranzuziehen: 1. bei
  Übertragung einer Liegenschaft an den Ehegatten oder eingetragenen Partner während aufrechter Ehe
  (Partnerschaft) oder im Zusammenhang mit der Auflösung der Ehe (Partnerschaft), an den Lebensgefährten,
  sofern die Lebensgefährten einen gemeinsamen Hauptwohnsitz haben oder hatten, an einen Verwandten oder
  Verschwägerten in gerader Linie, an ein Stief-, Wahl- oder Pflegekind oder deren Kinder, Ehegatten oder
  eingetragenen Partner, oder an Geschwister, Nichten oder Neffen des Überträgers;“
* **§ 26a Abs 1 Satz 2 und 3 GGG:** „Für die Frage, ob eine begünstigte Übertragung vorliegt, ist auf das
  Verhältnis zwischen dem eingetragenen Vorberechtigten und jener Person abzustellen, zu deren Gunsten das
  Recht eingetragen werden soll. Eine begünstigte Übertragung liegt im Fall der Z 1 auch dann vor, wenn jeder
  Erwerb in der Erwerbskette, die zur Eintragung in das Grundbuch führt, zwischen Personen stattfindet, bei
  denen die Voraussetzungen für eine begünstigte Übertragung vorlägen.“
* **§ 26a Abs 2 Satz 1 GGG (bis 30. 4. 2022, `NOR40214122`):** „Eine Ermäßigung der Bemessungsgrundlage tritt
  nur ein, wenn sie eingangs der Eingabe unter Hinweis auf die gesetzliche Grundlage in Anspruch genommen
  wird.“
* **§ 26a Abs 2 Satz 1 GGG (heute, `NOR40243698`):** „Eine Ermäßigung der Bemessungsgrundlage tritt nur ein,
  wenn sie eingangs der Eingabe, spätestens aber anlässlich der Vorstellung gegen einen Zahlungsauftrag unter
  Hinweis auf die gesetzliche Grundlage in Anspruch genommen wird.“
* **§ 2 Z 4 GGG (beide Fassungen):** „4. hinsichtlich der Gebühren für die Eintragung in die öffentlichen
  Bücher oder in das Schiffsregister mit der Vornahme der Eintragung;“
* **Art VI Z 74 GGG:** „§ 2 Z 3, Z 6, Z 7 und Z 8, § 7 Abs. 1, § 8 Abs. 2, § 9 Abs. 1, § 10 Abs. 2, § 12 Abs.
  2, § 18, § 21 Abs. 2 und 2a, § 25 Abs. 5, § 26a Abs. 2, § 29a und die Tarifposten 1 bis 4, 6, 7, 14 und 15
  in der Fassung der Zivilverfahrens-Novelle 2022, BGBl. I Nr. 61/2022, treten mit 1. Mai 2022 in Kraft und
  sind auf Fälle anzuwenden, in denen die Gebührenpflicht nach dem 30. April 2022 entsteht; auf Fälle, in
  denen die Gebührenpflicht vor dem 1. Mai 2022 entstanden ist, sind die bis dahin geltenden Bestimmungen
  weiterhin anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GGG §26a" --gericht Vwgh` (32 Treffer) und `"GGG §26a Abs2"`. Alle Rechtssätze
zu Abs 2 betreffen die Fassung vor BGBl. I Nr. 61/2022 („idF 2013/I/001“).
* **VwGH Ra 2024/16/0006 vom 29. 7. 2025** (ECLI:AT:VWGH:2025:RA2024160006.L01, Stammrechtssatz): Die Ermäßigung nach § 26a Abs 2 (in der Fassung vor BGBl. I Nr. 61/2022) in Verbindung mit § 7 GGV 2014 setzt voraus, dass sie »eingangs der Eingabe, bei Einbringung im ERV in der Eingabe an leicht auffindbarer Stelle, unter Hinweis entweder auf § 26a Abs. 1 Z 1 GGG 1984 oder auf § 26a Abs. 1 Z 2 GGG 1984 und unter Bezifferung der ermäßigten Bemessungsgrundlage in Anspruch zu nehmen« ist. »Dies gilt auch bei einer
  vorgenommenen Selbstberechnung der Eintragungsgebühr«.
* **VwGH Ra 2024/16/0006** (ECLI:AT:VWGH:2025:RA2024160006.L05): »Die Inanspruchnahme der Ermäßigung nach § 26a
  Abs. 2 GGG erst in der Vorstellung ist verspätet (VwGH 26.5.2021, Ra 2021/16/0023).«
* **VwGH Ra 2025/16/0085 vom 17. 11. 2025** (ECLI:AT:VWGH:2025:RA2025160085.L02): »Die bloße ziffernmäßige
  Anführung der (ermäßigten) Bemessungsgrundlage im Grundbuchsgesuch genügt den Anforderungen des § 26a Abs. 2
  GGG nicht.«
* **VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L04, ebenso Ra 2026/16/0026 vom 22. 6. 2026, L02): »Bei
  der fehlenden Inanspruchnahme der Gebührenermäßigung nach § 26a Abs. 2 GGG eingangs der Eingabe handelt
  es sich um keinen verbesserungsfähigen Mangel iSd § 13 Abs. 3 AVG.«
* **VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L01): »Die Gebührenpflicht knüpft bewusst an formale
  äußere Tatbestände an.«
* Zum Erwerb durch Einantwortung und zur Erwerbskette (VwGH Ro 2015/16/0036, Ro 2018/16/0019) und zur
  GGG-Richtlinie TP 9 (Erlass) siehe `GGG/Eintragungsgebuehr`; das Modell übernimmt `Verhaeltnis` und
  `beguenstigt` von dort.
* **Zur neuen Fassung von Abs 2 (Vorstellung als spätester Zeitpunkt) wurde keine Entscheidung gefunden.**

## Befunde

* **Die Vorstellung rettet die Ermäßigung erst bei Eintragung ab 1. 5. 2022 (`vorstellung_erst_ab_mai_2022`):**
  Wer die Ermäßigung beim Erwerb durch Einantwortung erst in der Vorstellung gegen den Zahlungsauftrag verlangt,
  zahlt bei Eintragung bis 30. 4. 2022 den vollen Satz, danach den ermäßigten. Das folgt aus dem Wortlaut von
  Abs 2 beider Fassungen und aus Art VI Z 74; zur neuen Fassung gibt es keine Rechtsprechung.
* **Verlassenschaft dazwischen (`kette_ueber_verlassenschaft`):** Überträgt die Verlassenschaft vor der
  Einantwortung, ist die Ermäßigung für die Erben weg (VwGH Ro 2018/16/0019: dort Kinder als Erben; für Ehegatten
  und die übrigen Personen des § 26a Abs 1 Z 1 ist das die Übertragung desselben Gedankens nach dem Wortlaut, siehe
  `GGG/Eintragungsgebuehr`).
* **Ersparnis (`ermaessigung_nie_teurer`):** Die ermäßigte Gebühr ist nie höher als die volle; beim Erwerb des
  Hauses im Wert von 300 000 Euro (dreifacher Einheitswert 60 000 Euro) sind es 660 Euro statt 3 300 Euro.
* **Eingangs der Eingabe geht immer (`eingangs_immer`):** Wer die Ermäßigung im Gesuch verlangt (nach der
  Rechtsprechung mit Hinweis und Bezifferung), erhält sie in beiden Fassungen, wenn der Erwerber zum Personenkreis
  gehört und kein Zwischenerwerb der Verlassenschaft vorliegt.

**Annahmen:** Der Zeitpunkt der Vornahme der Eintragung (§ 2 Z 4) ist Eingabe. Ob die Ermäßigung „eingangs der
Eingabe“ im Sinn der Rechtsprechung (Hinweis auf Z 1 oder Z 2 und Bezifferung) verlangt wurde, ist ein
Wahrheitswert. Wert und dreifacher Einheitswert sind Eingaben.

## Nicht modelliert

Die Bescheinigung der Voraussetzungen durch Urkunden (Abs 2 Satz 2), die Wertermittlung nach § 26 Abs 1 bei
Erwerben von Todes wegen, Abs 1 Z 2 (Umgründung), § 7 GGV 2014 im Einzelnen, Vermächtnisnehmer (Legatare),
Erwerbe durch Einantwortung an mehrere Erben nach Quoten, die Verbesserung nach AVG (Rechtsprechung: kein
Verbesserungsmangel), Rechtsmittel und Selbstberechnung nach § 26 Abs 4a, die Grunderwerbsteuer beim Erbe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: GGG § 26a Abs 1 und 2, § 2 Z 4, Art VI Z 74 (Eintragungsgebühr beim Erbe, Zeitpunkt der Inanspruchnahme), VwGH Ra 2024/16/0006, Ra 2025/16/0085, Ra 2026/16/0026 | `vorstellung_erst_ab_mai_2022`, `kette_ueber_verlassenschaft`, `eingangs_immer`, `ermaessigung_nie_teurer`

namespace AustrianLawLean.GGG.ErwerbVonTodesWegen

open Grundlagen

/-- Die zwei Fassungen von § 26a Abs 2 GGG: bis 30. 4. 2022 und ab 1. 5. 2022 (Art VI Z 74). -/
inductive Fassung where
  /-- Bis 30. 4. 2022: Ermäßigung nur „eingangs der Eingabe“. -/
  | bisApril2022
  /-- Ab 1. 5. 2022: eingangs der Eingabe, spätestens aber in der Vorstellung. -/
  | abMai2022
  deriving DecidableEq, Repr

/-- Art VI Z 74 mit § 2 Z 4: die Fassung nach dem Tag, an dem die Gebührenpflicht entsteht (Vornahme der
    Eintragung). -/
def fassung (eintragung : Datum) : Fassung :=
  if Datum.lt ⟨2022, 4, 30⟩ eintragung then .abMai2022 else .bisApril2022

/-- Wann der Erwerber die Ermäßigung verlangt (§ 26a Abs 2). -/
inductive Geltendmachung where
  /-- Eingangs der Eingabe (mit Hinweis und Bezifferung). -/
  | eingangs
  /-- Erst anlässlich der Vorstellung gegen den Zahlungsauftrag. -/
  | erstInVorstellung
  /-- Nie. -/
  | nie
  deriving DecidableEq, Repr

/-- Der Weg des Eigentums vom Erblasser zum Erwerber (§ 26a Abs 1 Satz 2 und 3). -/
inductive Erwerbsweg where
  /-- Durch Einantwortung unmittelbar vom Erblasser an den Erben. -/
  | einantwortung
  /-- Die Verlassenschaft überträgt vor der Einantwortung. -/
  | ueberVerlassenschaft
  deriving DecidableEq, Repr

/-- Warum es beim vollen Wert bleibt. -/
inductive Grund where
  /-- Der Erwerber gehört nicht zum Personenkreis der Z 1. -/
  | keinBeguenstigter
  /-- Die Verlassenschaft liegt in der Erwerbskette. -/
  | verlassenschaftInKette
  /-- Die Ermäßigung wurde nicht rechtzeitig verlangt (Abs 2). -/
  | nichtRechtzeitig
  deriving DecidableEq, Repr

/-- Behandlung der Eintragung. -/
inductive Behandlung where
  /-- Dreifacher Einheitswert, höchstens 30 vH des Werts. -/
  | ermaessigt
  /-- Voller Wert (§ 26 Abs 1) aus dem genannten Grund. -/
  | voll (grund : Grund)
  deriving DecidableEq, Repr

/-- Ein Erwerb von Todes wegen mit Eintragung ins Grundbuch (Beträge in Cent). -/
structure Erwerb where
  /-- Verhältnis des Erben zum Erblasser (dem eingetragenen Vorberechtigten, Abs 1 Satz 2). -/
  verhaeltnis : Eintragungsgebuehr.Verhaeltnis
  /-- Der Weg des Eigentums. -/
  weg : Erwerbsweg := .einantwortung
  /-- Wann die Ermäßigung verlangt wurde. -/
  geltend : Geltendmachung := .eingangs
  /-- Tag der Vornahme der Eintragung (§ 2 Z 4). -/
  eintragung : Datum
  /-- Wert des einzutragenden Rechts (§ 26 Abs 1). -/
  wertCent : Nat
  /-- Dreifacher Einheitswert. -/
  dreifacherEinheitswertCent : Nat
  deriving DecidableEq, Repr

/-- § 26a Abs 2: Ist die Ermäßigung rechtzeitig verlangt? Eingangs immer; erst in der Vorstellung nur nach
    der Fassung ab 1. 5. 2022; nie: nein. -/
def rechtzeitig (f : Fassung) : Geltendmachung → Bool
  | .eingangs => true
  | .erstInVorstellung => f == .abMai2022
  | .nie => false

/-- § 26a Abs 1 und 2: Ermäßigt oder voll, und warum. Prüfreihenfolge: Personenkreis, Erwerbskette,
    Zeitpunkt der Inanspruchnahme. -/
def behandlung (e : Erwerb) : Behandlung :=
  if !Eintragungsgebuehr.beguenstigt e.verhaeltnis then .voll .keinBeguenstigter
  else if e.weg == .ueberVerlassenschaft then .voll .verlassenschaftInKette
  else if !rechtzeitig (fassung e.eintragung) e.geltend then .voll .nichtRechtzeitig
  else .ermaessigt

/-- Eintragungsgebühr für das Eigentum in Cent (Tarifpost 9 lit b Z 1 mit § 26a). -/
def gebuehr (e : Erwerb) : Nat :=
  Eintragungsgebuehr.eigentum
    (Eintragungsgebuehr.bemessung e.wertCent e.dreifacherEinheitswertCent (behandlung e == .ermaessigt))

/-! ## Sätze -/

/-- Befund (§ 26a Abs 2, Art VI Z 74): Wer die Ermäßigung erst in der Vorstellung verlangt, bekommt sie bei
    Eintragung am 30. 4. 2022 nicht, bei Eintragung am 1. 5. 2022 doch. -/
theorem vorstellung_erst_ab_mai_2022 (e : Erwerb) (h : e.verhaeltnis = .geradeLinie)
    (h2 : e.weg = .einantwortung) (h3 : e.geltend = .erstInVorstellung) :
    (e.eintragung = ⟨2022, 4, 30⟩ → behandlung e = .voll .nichtRechtzeitig) ∧
    (e.eintragung = ⟨2022, 5, 1⟩ → behandlung e = .ermaessigt) := by
  constructor <;> intro h4 <;> simp [behandlung, Eintragungsgebuehr.beguenstigt, rechtzeitig, fassung, h, h2, h3, h4,
    Datum.lt]

/-- Befund (§ 26a Abs 1 Satz 3): Überträgt die Verlassenschaft, ist die Ermäßigung weg, auch für ein Kind. -/
theorem kette_ueber_verlassenschaft (e : Erwerb) (h : e.verhaeltnis = .geradeLinie)
    (h2 : e.weg = .ueberVerlassenschaft) : behandlung e = .voll .verlassenschaftInKette := by
  simp [behandlung, Eintragungsgebuehr.beguenstigt, h, h2]

/-- Befund (§ 26a Abs 2): Eingangs der Eingabe geht in beiden Fassungen, wenn der Erwerber zum Personenkreis
    gehört und die Verlassenschaft nicht in der Kette liegt. -/
theorem eingangs_immer (e : Erwerb) (hb : Eintragungsgebuehr.beguenstigt e.verhaeltnis = true)
    (hw : e.weg = .einantwortung) (hg : e.geltend = .eingangs) : behandlung e = .ermaessigt := by
  simp [behandlung, hb, hw, hg, rechtzeitig]

/-- Befund (§ 26a Abs 1): Die Ermäßigung macht die Gebühr nie höher: Die Gebühr ist höchstens 1,1 vH des
    vollen Werts (auf volle Euro aufgerundet, § 6 Abs 2). -/
theorem ermaessigung_nie_teurer (e : Erwerb) :
    gebuehr e ≤ Eintragungsgebuehr.eigentum e.wertCent := by
  unfold gebuehr Eintragungsgebuehr.eigentum TarifBetraege.anteil
  have h := (Eintragungsgebuehr.beguenstigt_nie_teurer e.wertCent e.dreifacherEinheitswertCent
    (behandlung e == .ermaessigt)).1
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Der Vater stirbt, die Tochter erbt das Haus (Wert 300 000 Euro, dreifacher Einheitswert 60 000 Euro)
    durch Einantwortung. Eintragung am 10. 3. 2023: Ermäßigt: 660 Euro. Verlangt sie die Ermäßigung erst in
    der Vorstellung, ist es nach der Fassung ab Mai 2022 ebenso, bei Eintragung am 10. 3. 2021 dagegen
    3 300 Euro. Hat die Verlassenschaft übertragen oder ist der Erbe ein Fremder (Legatar ohne Verwandtschaft),
    gleichfalls 3 300 Euro; die geschiedene Ehegattin (kein aufrechtes Eheverhältnis) auch. -/
theorem erbe_beispiele :
    let e : Erwerb := { verhaeltnis := .geradeLinie, eintragung := ⟨2023, 3, 10⟩, wertCent := 30000000,
                        dreifacherEinheitswertCent := 6000000 }
    behandlung e = .ermaessigt ∧ gebuehr e = 66000 ∧
    behandlung { e with geltend := .erstInVorstellung } = .ermaessigt ∧
    behandlung { e with geltend := .erstInVorstellung, eintragung := ⟨2021, 3, 10⟩ } = .voll .nichtRechtzeitig ∧
    gebuehr { e with geltend := .erstInVorstellung, eintragung := ⟨2021, 3, 10⟩ } = 330000 ∧
    behandlung { e with weg := .ueberVerlassenschaft } = .voll .verlassenschaftInKette ∧
    behandlung { e with verhaeltnis := .sonstige } = .voll .keinBeguenstigter ∧
    behandlung { e with verhaeltnis := .ehegatte false } = .voll .keinBeguenstigter ∧
    behandlung { e with geltend := .nie } = .voll .nichtRechtzeitig ∧
    gebuehr { e with verhaeltnis := .sonstige } = 330000 := by
  decide

end AustrianLawLean.GGG.ErwerbVonTodesWegen

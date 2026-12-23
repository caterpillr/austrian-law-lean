import AustrianLawLean.StGB.Delikte
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Strafgesetzbuch — gemeinsame Bausteine: Strafrahmen, Wertgrenzen, Zusammenrechnung (§ 29), Qualifikation, Prüfstufen

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 29 (`NOR12029571`).

Dieses Modul sammelt kleine Bausteine, die die StGB-Module (Allgemeiner und Besonderer Teil) gemeinsam benutzen sollen, damit
nicht jedes Delikt eigene Strafrahmen, Wertgrenzen und Prüfreihenfolgen erfindet. Es baut auf `StGB.AllgemeinerTeil` (dort
`AllgemeinerTeil.Strafdrohung`, `AllgemeinerTeil.deliktsart` nach § 17 und `AllgemeinerTeil.verjaehrungsfrist` nach § 57) und
auf den Wertgrenzen in `StGB.Delikte` (`Delikte.wertgrenzeKleinCent`, `Delikte.wertgrenzeGrossCent`) auf und widerspricht
ihnen nicht (`strafdrohung_vonBis`, `wertgrenzen_wie_delikte`).

* **Strafrahmen** (`Strafrahmen`): Untergrenze und Obergrenze der Freiheitsstrafe in Monaten (Obergrenze auch lebenslang),
  wahlweise Geldstrafe bis zu so vielen Tagessätzen, oder Geldstrafe neben der Freiheitsstrafe (kumulativ). Abfragen „mit mehr
  als … bedroht“ (`Strafrahmen.mehrAls`) und „keine strengere als …“ (`Strafrahmen.hoechstens`), Übersetzung in
  `AllgemeinerTeil.Strafdrohung` und damit § 17 und § 57; Plausibilitätsprüfung `Strafrahmen.wohlgeformt` für die Strafdrohungen
  der Folgepakete.
* **Wertgrenzen** (`wertstufe`, allgemein `stufeNach` und `nachGrenzen`): Die Wertqualifikationen des Besonderen Teils stufen nach
  „5 000 Euro übersteigend“ und „300 000 Euro übersteigend“ (so etwa § 126 Abs 1 Z 7 und Abs 2, § 128 Abs 1 Z 5 und Abs 2, § 147
  Abs 2 und 3); andere Delikte nach anderen Grenzen, etwa § 304 Abs 2 nach 3 000, 50 000 und 300 000 Euro. Alle Grenzen sind
  streng („übersteigt“, „mehr als“), Geld in Cent.
* **§ 29 Zusammenrechnung** (`massgeblicherWert`): Bei mehreren Taten derselben Art zählt die Summe.
* **Qualifikation** (`qualifiziere`): Grundtatbestand und Stufen von der strengsten zur mildesten; die strengste erfüllte
  Stufe bestimmt den Strafrahmen, eine offene strengere Stufe lässt das Ergebnis offen.
* **Prüfstufen** (`Pruefung`, `Pruefung.ergebnis`, `Pruefung.strafbarW`): Tatbestand, Rechtswidrigkeit, Schuld,
  Strafaufhebungsgrund getrennt; „Tatbestand nicht erfüllt“ ist ein eigener Ausgang, nie „straflos“.
* **Schuldform nach § 7 Abs 1** (`Schuldform`, `schuldformStrafbar`): nur vorsätzliches Handeln ist strafbar, wenn das Gesetz
  nichts anderes bestimmt (Wortlaut in `StGB.AllgemeinerTeil`); fehlt die Angabe, ob die fahrlässige Begehung mit Strafe
  bedroht ist, ist das Ergebnis offen.

**Änderungen der Schnittstelle (Review Paket 1, 15. Dezember 2026):** `Strafrahmen` hat ein viertes Pflichtfeld
`geldstrafeNebenTagessaetze` (kumulative Geldstrafe; die Kurzformen setzen `none`, wer `⟨a, b, c⟩` schrieb, schreibt
`⟨a, b, c, none⟩`); `Strafrahmen.zulaessig` verlangt mindestens einen Monat (§ 18 Abs 2); neu sind `Strafrahmen.wohlgeformt`,
`Strafrahmen.bisUndGeld`, `stufeNach`, `nachGrenzen` und die Grenzen `grenze3000Cent`, `grenze50000Cent`. Alle bisherigen Namen und
Sätze bleiben.

Zitat:
* **§ 29 StGB:** „Hängt die Höhe der Strafdrohung von dem ziffernmäßig bestimmten Wert einer Sache, gegen die sich die Handlung richtet, oder von der ziffernmäßig bestimmten Höhe des Schadens ab, den sie verursacht oder auf den sich der Vorsatz des Täters erstreckt, so ist, wenn der Täter mehrere Taten derselben Art begangen hat, die Summe der Werte oder Schadensbeträge maßgebend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 29 (84 Treffer, alle zehn gelesen; mehr als zehn Treffer,
die übrigen nicht gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 29, OGH **RS0114927** (`ECLI:AT:OGH0002:2001:RS0114927`, 14Os26/01, zuletzt 2026-10-20): »Nach dem Zusammenrechnungsprinzip des § 29 StGB bilden alle in einem Verfahren demselben Täter angelasteten Diebstähle, mögen sie weder örtlich noch zeitlich zusammenhängen und jeder für sich rechtlich verschiedener Art sein, bei der rechtlichen Beurteilung eine Subsumtionseinheit«. „Derselben Art“ meint also das Delikt (Diebstahl), nicht dieselbe Qualifikation; im Modell ist die Art ein Parameter (`massgeblicherWert`).
* § 29, OGH **RS0132829** (`ECLI:AT:OGH0002:2019:RS0132829`, 14Os40/19t, zuletzt 2026-09-15): »Strafbarkeitsvoraussetzungen wie das Nichtvorliegen der Verjährung sind (bei Tatmehrheit) für jede Tat gesondert zu prüfen, woran auch die (allfällige) Anwendung des Zusammenrechnungsgrundsatzes nach § 29 StGB nichts ändert.« Das Modell rechnet nur die Werte zusammen (`massgeblicherWert`); Verjährung bleibt je Tat (`AllgemeinerTeil.verjaehrungsfrist`).
* § 29, OGH **RS0121981** (`ECLI:AT:OGH0002:2007:RS0121981`, 13Os17/07k, zuletzt 2026-09-22): »Seit der Einführung der Schadensqualifikation des § 302 Abs 2 zweiter Satz StGB durch BGBl I 2001/130 gilt für Amtsmissbrauch der Zusammenrechnungsgrundsatz nach § 29 StGB.« (Anwendungsfall: § 29 gilt für jede ziffernmäßige Schadensqualifikation.)
* § 29, OGH **RS0090687** (`ECLI:AT:OGH0002:1976:RS0090687`, 9Os65/76, zuletzt 2026-06-30): »Für gewerbsmäßigen schweren Betrug (zweiter Strafsatz) muss jede einzelne beabsichtigte wiederkehrende Begehung für sich allein ein schwerer Betrug (§ 147 StGB) sein.« Grenze der Zusammenrechnung bei der Gewerbsmäßigkeit (nicht modelliert, gehört zu § 148).
* Gelesen und gestrichen (Verfahrensrecht, nicht zu § 29 selbst): RS0117261 (Freispruch bei Subsumtionseinheit), RS0116734 (Teilrechtskraft), RS0113142 (Anklageüberschreitung), RS0120085 (§ 156), RS0113903 (Mängelrüge bei § 129), RS0120980 (Nichtigkeitsbeschwerde).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* „Mehrere Taten derselben Art“: Der Wortlaut sagt nicht, ob verschieden qualifizierte Taten (etwa einfacher Diebstahl und
  Einbruchsdiebstahl) „derselben Art“ sind; RS0114927 bejaht das für Diebstähle (RS0114927: »jeder für sich rechtlich verschiedener Art«).
  Das Modell überlässt die Einteilung in Arten dem Aufrufer.

## Befunde

* **Zusammenrechnung kippt die Wertstufe (`zusammenrechnung_kippt_wertstufe`):** Drei Diebstähle zu je 2 000 Euro bleiben
  einzeln unter der 5 000-Euro-Grenze, nach § 29 zählt die Summe (6 000 Euro), und die Wertstufe „5 000 Euro übersteigend“ ist
  erreicht. Taten anderer Art zählen nicht mit (`andere_art_zaehlt_nicht`).
* **Die Zusammenrechnung hebt die Stufe nie ab (`zusammenrechnung_monoton`):** Die maßgebliche Summe ist mindestens so groß wie
  jeder einzelne Wert derselben Art, die Wertstufe also mindestens so hoch wie die jeder Einzeltat.
* **Wertgrenzen streng (`wertstufe_grenzen`):** Genau 5 000 Euro bleiben in der untersten Stufe, ein Cent mehr nicht; ebenso bei
  300 000 Euro.
* **Feststehend schlägt offen bei der Strafbarkeit, nicht beim Grund (`strafbarW_nein_wenn_eine_stufe_nein`,
  `ergebnis_monoton`):** Steht ein Ausschluss auf irgendeiner Stufe fest, ist die Antwort auf „strafbar?“ `nein`, auch wenn eine
  frühere Stufe offen ist; der Grund (`Pruefung.ergebnis`) bleibt dann offen, bis die früheren Stufen entschieden sind.

**Annahmen:**
* Strafrahmen in ganzen Monaten (das Gesetz droht in Monaten und Jahren); die Untergrenze 0 heißt *keine besondere
  Untergrenze*. Die allgemeine Untergrenze von einem Tag (§ 18 Abs 2, in `StGB.AllgemeinerTeil`) ist in Monaten nicht
  darstellbar; `Strafrahmen.zulaessig` verlangt deshalb mindestens einen Monat, kürzere Strafen sind nicht abgebildet.
* `Strafrahmen.wohlgeformt` prüft nur die Form (Untergrenze höchstens Obergrenze, zeitliche Obergrenze höchstens 20 Jahre nach
  § 18 Abs 2, mindestens zwei Tagessätze nach § 19 Abs 1, höchstens 720 Tagessätze als in §§ 37 und 43a genannte Höchstzahl, nicht
  wahlweise und kumulativ zugleich, kumulativ nur neben Freiheitsstrafe); ob die Drohung so im Gesetz steht, prüft sie nicht.
* Welche Taten „derselben Art“ sind, entscheidet der Aufrufer (Parameter `art`).

## Nicht modelliert

* Die Zusammenrechnung als Subsumtionseinheit im Strafverfahren (§ 260 StPO) und die Gewerbsmäßigkeit (§ 70, § 148).
* Die Strafbemessung beim Zusammentreffen mehrerer strafbarer Handlungen (§ 28, nicht in diesem Paket).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29 StGB (Zusammenrechnung) und gemeinsame Bausteine des Strafrechts: Strafrahmen, Wertstufen 5 000/300 000 €, Qualifikationsstufen, Prüfstufen Tatbestand–Rechtswidrigkeit–Schuld, OGH RS0114927, RS0132829, RS0121981 | `verbrechen_gdw_mehrAls_36`, `wertstufe_grenzen`, `zusammenrechnung_kippt_wertstufe`, `qualifiziere_monoton`, `ergebnis_monoton`

namespace AustrianLawLean.StGB.Bausteine

open AustrianLawLean.StGB.AllgemeinerTeil
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Strafrahmen -/

/-- Obergrenze einer angedrohten Freiheitsstrafe: zeitlich (in Monaten) oder lebenslang. -/
inductive Obergrenze where
  /-- Zeitliche Freiheitsstrafe bis zu so vielen Monaten. -/
  | monate (n : Nat)
  /-- Lebenslange Freiheitsstrafe (auch *von zehn bis zu zwanzig Jahren oder lebenslang*). -/
  | lebenslang
  deriving DecidableEq, Repr

/-- Ein gesetzlicher Strafrahmen: Freiheitsstrafe von … bis …, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Strafrahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0, wo das Gesetz keine nennt). -/
  vonMonaten : Nat
  /-- Obergrenze der Freiheitsstrafe (`none`: das Gesetz droht keine Freiheitsstrafe an, nur Geldstrafe). -/
  freiheitsstrafeBis : Option Obergrenze
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen (*… oder mit Geldstrafe*; `none`, wo das Gesetz keine nennt). -/
  geldstrafeBisTagessaetze : Option Nat
  /-- Obergrenze einer Geldstrafe, die neben der Freiheitsstrafe angedroht ist (*… und mit Geldstrafe*, kumulativ; `none`, wo
      das Gesetz keine nennt). -/
  geldstrafeNebenTagessaetze : Option Nat
  deriving DecidableEq, Repr

namespace Strafrahmen

/-- *Freiheitsstrafe bis zu `m` Monaten*. -/
def bis (m : Nat) : Strafrahmen := ⟨0, some (.monate m), none, none⟩

/-- *Freiheitsstrafe von `a` bis zu `b` Monaten*. -/
def vonBis (a b : Nat) : Strafrahmen := ⟨a, some (.monate b), none, none⟩

/-- *Freiheitsstrafe bis zu `m` Monaten oder Geldstrafe bis zu `ts` Tagessätzen*. -/
def bisOderGeld (m ts : Nat) : Strafrahmen := ⟨0, some (.monate m), some ts, none⟩

/-- *Freiheitsstrafe bis zu `m` Monaten und Geldstrafe bis zu `ts` Tagessätzen* (kumulativ). -/
def bisUndGeld (m ts : Nat) : Strafrahmen := ⟨0, some (.monate m), none, some ts⟩

/-- *Freiheitsstrafe von zehn bis zu zwanzig Jahren oder lebenslange Freiheitsstrafe*. -/
def zehnBisZwanzigOderLebenslang : Strafrahmen := ⟨120, some .lebenslang, none, none⟩

/-- Ist die Tat *mit mehr als `m` Monaten Freiheitsstrafe bedroht*? Lebenslang ist mehr als jede zeitliche Strafe; nur Geldstrafe
    ist es nicht. -/
def mehrAls (r : Strafrahmen) (m : Nat) : Bool :=
  match r.freiheitsstrafeBis with
  | some .lebenslang => true
  | some (.monate b) => decide (m < b)
  | none => false

/-- Ist für die Tat *keine strengere Strafe als Freiheitsstrafe bis zu `m` Monaten angedroht*? Die Verneinung von `mehrAls`. -/
def hoechstens (r : Strafrahmen) (m : Nat) : Bool := !r.mehrAls m

/-- Die Untergrenze der Freiheitsstrafe beträgt mindestens `m` Monate (*mit Freiheitsstrafe von mindestens …*). -/
def mindestens (r : Strafrahmen) (m : Nat) : Bool := decide (m ≤ r.vonMonaten)

/-- Übersetzung in die Strafdrohung von `StGB.AllgemeinerTeil` (für § 17 und § 57). Ohne Freiheitsstrafe und ohne Geldstrafe ist
    keine Strafe angedroht (`straflos` dort heißt: keine Strafdrohung). -/
def strafdrohung (r : Strafrahmen) : Strafdrohung :=
  match r.freiheitsstrafeBis, r.geldstrafeBisTagessaetze with
  | some .lebenslang, _ => .lebenslang
  | some (.monate b), _ => .freiheitsstrafeMonate r.vonMonaten b
  | none, some _ => .nurGeldstrafe
  | none, none => .straflos

/-- § 17 StGB über `AllgemeinerTeil.deliktsart`: Verbrechen oder Vergehen. -/
def deliktsart (vorsaetzlich : Bool) (r : Strafrahmen) : Deliktsart :=
  AllgemeinerTeil.deliktsart vorsaetzlich r.strafdrohung

/-- Liegt eine zeitliche Freiheitsstrafe von `monate` Monaten im Rahmen (Untergrenze, mindestens ein Monat, weil § 18 Abs 2
    mindestens einen Tag verlangt und das Modell in Monaten rechnet, und zeitliche Obergrenze; bei lebenslang bis 20 Jahre,
    § 18 Abs 2)? -/
def zulaessig (r : Strafrahmen) (monate : Nat) : Bool :=
  match r.freiheitsstrafeBis with
  | some .lebenslang => decide (r.vonMonaten ≤ monate ∧ 0 < monate ∧ monate ≤ 240)
  | some (.monate b) => decide (r.vonMonaten ≤ monate ∧ 0 < monate ∧ monate ≤ b)
  | none => false

/-- Eine Tagessatzzahl als Obergrenze ist plausibel: mindestens zwei (§ 19 Abs 1 Satz 2), höchstens 720. -/
def tagessaetzePlausibel : Option Nat → Bool
  | none => true
  | some ts => decide (2 ≤ ts ∧ ts ≤ 720)

/-- Plausibilitätsprüfung einer Strafdrohung (siehe Annahmen): Untergrenze höchstens Obergrenze, zeitliche Obergrenze
    mindestens ein Monat und höchstens 240 Monate (§ 18 Abs 2), bei lebenslang Untergrenze höchstens 240 Monate; ohne
    Freiheitsstrafe keine Untergrenze und eine wahlweise Geldstrafe; Tagessätze plausibel; nicht wahlweise und kumulativ zugleich;
    kumulative Geldstrafe nur neben Freiheitsstrafe. -/
def wohlgeformt (r : Strafrahmen) : Bool :=
  (match r.freiheitsstrafeBis with
    | some (.monate b) => decide (r.vonMonaten ≤ b ∧ 0 < b ∧ b ≤ 240)
    | some .lebenslang => decide (r.vonMonaten ≤ 240)
    | none => decide (r.vonMonaten = 0) && r.geldstrafeBisTagessaetze.isSome && r.geldstrafeNebenTagessaetze.isNone) &&
  tagessaetzePlausibel r.geldstrafeBisTagessaetze && tagessaetzePlausibel r.geldstrafeNebenTagessaetze &&
  !(r.geldstrafeBisTagessaetze.isSome && r.geldstrafeNebenTagessaetze.isSome)

end Strafrahmen

/-- Ein „von … bis“-Rahmen wird in `AllgemeinerTeil` zur gleichen Freiheitsstrafdrohung. -/
theorem strafdrohung_vonBis (a b : Nat) :
    (Strafrahmen.vonBis a b).strafdrohung = .freiheitsstrafeMonate a b := rfl

/-- **Satz (§ 17 über den Baustein):** Eine vorsätzliche Tat ist genau dann ein Verbrechen, wenn sie mit mehr als dreijähriger
    (36 Monate) Freiheitsstrafe bedroht ist (lebenslang eingeschlossen). -/
theorem verbrechen_gdw_mehrAls_36 (r : Strafrahmen) :
    r.deliktsart true = .verbrechen ↔ r.mehrAls 36 = true := by
  rcases r with ⟨v, fb, g⟩
  cases fb with
  | none => cases g <;> simp [Strafrahmen.deliktsart, Strafrahmen.strafdrohung, Strafrahmen.mehrAls,
      AllgemeinerTeil.deliktsart]
  | some o =>
    cases o with
    | lebenslang => simp [Strafrahmen.deliktsart, Strafrahmen.strafdrohung, Strafrahmen.mehrAls,
        AllgemeinerTeil.deliktsart]
    | monate b =>
      by_cases h : 36 < b <;> simp [Strafrahmen.deliktsart, Strafrahmen.strafdrohung, Strafrahmen.mehrAls,
        AllgemeinerTeil.deliktsart, h]

/-- Fahrlässige Taten sind nie Verbrechen, wie hoch der Rahmen auch ist (§ 17 Abs 1: „vorsätzliche Handlungen“). -/
theorem fahrlaessig_nie_verbrechen (r : Strafrahmen) : r.deliktsart false = .vergehen := by
  simp [Strafrahmen.deliktsart, AllgemeinerTeil.deliktsart]

/-- Grenzfälle von `mehrAls` und `hoechstens`: drei Jahre sind nicht „mehr als drei Jahre“, drei Jahre und ein Monat schon;
    lebenslang ist mehr als jede zeitliche Strafe, bloße Geldstrafe nie. -/
theorem mehrAls_grenzen :
    (Strafrahmen.bis 36).mehrAls 36 = false ∧ (Strafrahmen.bis 37).mehrAls 36 = true ∧
    Strafrahmen.zehnBisZwanzigOderLebenslang.mehrAls 240 = true ∧
    (⟨0, none, some 360, none⟩ : Strafrahmen).mehrAls 0 = false ∧
    (Strafrahmen.bis 60).hoechstens 60 = true ∧ (Strafrahmen.bis 61).hoechstens 60 = false := by
  decide

/-- Grenzfälle von `zulaessig`: Unter- und Obergrenze sind eingeschlossen; bei lebenslang ist die zeitliche Strafe bis
    20 Jahre (240 Monate) zulässig, nicht mehr. -/
theorem zulaessig_grenzen :
    (Strafrahmen.vonBis 6 60).zulaessig 6 = true ∧ (Strafrahmen.vonBis 6 60).zulaessig 5 = false ∧
    (Strafrahmen.vonBis 6 60).zulaessig 60 = true ∧ (Strafrahmen.vonBis 6 60).zulaessig 61 = false ∧
    Strafrahmen.zehnBisZwanzigOderLebenslang.zulaessig 240 = true ∧
    Strafrahmen.zehnBisZwanzigOderLebenslang.zulaessig 241 = false ∧
    Strafrahmen.zehnBisZwanzigOderLebenslang.zulaessig 120 = true ∧
    Strafrahmen.zehnBisZwanzigOderLebenslang.zulaessig 119 = false ∧
    (⟨0, none, some 360, none⟩ : Strafrahmen).zulaessig 1 = false ∧
    (Strafrahmen.bis 12).zulaessig 0 = false ∧ (Strafrahmen.bis 12).zulaessig 1 = true ∧
    (⟨0, some .lebenslang, none, none⟩ : Strafrahmen).zulaessig 0 = false ∧
    (⟨0, some .lebenslang, none, none⟩ : Strafrahmen).zulaessig 1 = true := by
  decide

/-- **Beispiele (`wohlgeformt`):** Die Kurzformen sind wohlgeformt; ein Tippfehler (Untergrenze über Obergrenze, mehr als
    20 Jahre, eine Tagessatzzahl, wahlweise und kumulativ zugleich, kumulativ ohne Freiheitsstrafe) fällt auf; an den Grenzen
    beidseitig. -/
theorem wohlgeformt_beispiele :
    (Strafrahmen.bis 12).wohlgeformt = true ∧ (Strafrahmen.bisOderGeld 6 360).wohlgeformt = true ∧
    (Strafrahmen.bisUndGeld 60 720).wohlgeformt = true ∧ Strafrahmen.zehnBisZwanzigOderLebenslang.wohlgeformt = true ∧
    (Strafrahmen.vonBis 60 60).wohlgeformt = true ∧ (Strafrahmen.vonBis 61 60).wohlgeformt = false ∧
    (Strafrahmen.bis 240).wohlgeformt = true ∧ (Strafrahmen.bis 241).wohlgeformt = false ∧
    (Strafrahmen.bis 0).wohlgeformt = false ∧ (Strafrahmen.bis 1).wohlgeformt = true ∧
    (Strafrahmen.bisOderGeld 6 2).wohlgeformt = true ∧ (Strafrahmen.bisOderGeld 6 1).wohlgeformt = false ∧
    (Strafrahmen.bisOderGeld 6 720).wohlgeformt = true ∧ (Strafrahmen.bisOderGeld 6 721).wohlgeformt = false ∧
    (Strafrahmen.bisUndGeld 6 1).wohlgeformt = false ∧ (Strafrahmen.bisUndGeld 6 721).wohlgeformt = false ∧
    (⟨0, some (.monate 6), some 360, some 360⟩ : Strafrahmen).wohlgeformt = false ∧
    (⟨0, none, some 360, none⟩ : Strafrahmen).wohlgeformt = true ∧
    (⟨1, none, some 360, none⟩ : Strafrahmen).wohlgeformt = false ∧
    (⟨0, none, none, some 360⟩ : Strafrahmen).wohlgeformt = false ∧
    (⟨0, none, some 360, some 360⟩ : Strafrahmen).wohlgeformt = false ∧
    (⟨0, none, none, none⟩ : Strafrahmen).wohlgeformt = false ∧
    (⟨240, some .lebenslang, none, none⟩ : Strafrahmen).wohlgeformt = true ∧
    (⟨241, some .lebenslang, none, none⟩ : Strafrahmen).wohlgeformt = false := by
  decide

/-- **Beispiel:** Die Kurzformen ergeben die erwarteten Rahmen; *bis* beginnt bei null, *zehn bis zwanzig Jahre oder lebenslang*
    bei 120 Monaten. -/
theorem kurzformen :
    Strafrahmen.bis 12 = ⟨0, some (.monate 12), none, none⟩ ∧
    Strafrahmen.bisOderGeld 12 720 = ⟨0, some (.monate 12), some 720, none⟩ ∧
    Strafrahmen.bisUndGeld 12 720 = ⟨0, some (.monate 12), none, some 720⟩ ∧
    Strafrahmen.vonBis 6 60 = ⟨6, some (.monate 60), none, none⟩ ∧
    Strafrahmen.zehnBisZwanzigOderLebenslang = ⟨120, some .lebenslang, none, none⟩ := by
  decide

/-- `mindestens`: „mindestens fünf Jahre“ ist bei sechs Monaten bis fünf Jahren nicht erfüllt, bei fünf bis fünfzehn Jahren schon. -/
theorem mindestens_grenzen :
    (Strafrahmen.vonBis 6 60).mindestens 60 = false ∧ (Strafrahmen.vonBis 60 180).mindestens 60 = true ∧
    (Strafrahmen.vonBis 59 180).mindestens 60 = false := by
  decide

/-! ## Wertgrenzen (5 000 Euro, 300 000 Euro) -/

/-- Die Wertstufen der Vermögensdelikte: bis 5 000 Euro, über 5 000 Euro (bis 300 000 Euro), über 300 000 Euro. -/
inductive Wertstufe where
  /-- Höchstens 5 000 Euro. -/
  | bis5000
  /-- „5 000 Euro übersteigend“, höchstens 300 000 Euro. -/
  | ueber5000
  /-- „300 000 Euro übersteigend“. -/
  | ueber300000
  deriving DecidableEq, Repr

/-- Rang der Wertstufe (0, 1, 2) zum Vergleichen. -/
def Wertstufe.rang : Wertstufe → Nat
  | .bis5000 => 0
  | .ueber5000 => 1
  | .ueber300000 => 2

/-- Der Rang trennt die drei Stufen streng. -/
theorem rang_streng : Wertstufe.rang .bis5000 < Wertstufe.rang .ueber5000 ∧
    Wertstufe.rang .ueber5000 < Wertstufe.rang .ueber300000 := by
  decide

/-- Die Wertstufe eines Werts oder Schadens in Cent; beide Grenzen streng („übersteigt“). Die Grenzen sind die von
    `StGB.Delikte`. -/
def wertstufe (cent : Nat) : Wertstufe :=
  if Delikte.wertgrenzeGrossCent < cent then .ueber300000
  else if Delikte.wertgrenzeKleinCent < cent then .ueber5000
  else .bis5000

/-- Die Grenzen dieses Bausteins sind die von `StGB.Delikte`: 5 000 Euro und 300 000 Euro in Cent. -/
theorem wertgrenzen_wie_delikte :
    Delikte.wertgrenzeKleinCent = 500000 ∧ Delikte.wertgrenzeGrossCent = 30000000 := ⟨rfl, rfl⟩

/-- **Grenzfälle beidseitig:** genau 5 000 Euro bleiben in der untersten Stufe, 5 000,01 Euro nicht; genau 300 000 Euro bleiben
    in der mittleren Stufe, 300 000,01 Euro nicht. -/
theorem wertstufe_grenzen :
    wertstufe 500000 = .bis5000 ∧ wertstufe 500001 = .ueber5000 ∧
    wertstufe 30000000 = .ueber5000 ∧ wertstufe 30000001 = .ueber300000 ∧ wertstufe 0 = .bis5000 := by
  decide

/-- **Satz:** Die Wertstufe wächst mit dem Wert. -/
theorem wertstufe_monoton {a b : Nat} (h : a ≤ b) : (wertstufe a).rang ≤ (wertstufe b).rang := by
  unfold wertstufe
  by_cases h1 : Delikte.wertgrenzeGrossCent < a
  · have : Delikte.wertgrenzeGrossCent < b := Nat.lt_of_lt_of_le h1 h
    simp [h1, this, Wertstufe.rang]
  · by_cases h2 : Delikte.wertgrenzeKleinCent < a
    · have : Delikte.wertgrenzeKleinCent < b := Nat.lt_of_lt_of_le h2 h
      by_cases h3 : Delikte.wertgrenzeGrossCent < b <;> simp [h1, h2, this, h3, Wertstufe.rang]
    · simp only [h1, h2, ite_false, Wertstufe.rang]
      split <;> (try split) <;> simp

/-! ### Beliebige Wertgrenzen -/

/-- 3 000 Euro in Cent (etwa § 304 Abs 2 Satz 1). -/
def grenze3000Cent : Nat := 300000

/-- 50 000 Euro in Cent (etwa § 304 Abs 2 Satz 1, § 180 Abs 1 Z 4). -/
def grenze50000Cent : Nat := 5000000

/-- Allgemeine Wertstufe: wie viele der Grenzen (in Cent) der Wert übersteigt (streng). Für aufsteigende Grenzen ist das der
    Rang der Stufe (0: keine Grenze überschritten). -/
def stufeNach (grenzen : List Nat) (cent : Nat) : Nat :=
  (grenzen.filter (fun g => decide (g < cent))).length

/-- **Satz:** Die allgemeine Wertstufe wächst mit dem Wert, für jede Liste von Grenzen. -/
theorem stufeNach_monoton (grenzen : List Nat) {a b : Nat} (h : a ≤ b) : stufeNach grenzen a ≤ stufeNach grenzen b := by
  induction grenzen with
  | nil => simp [stufeNach]
  | cons g gs ih =>
    unfold stufeNach at *
    by_cases ha : g < a
    · have hb : g < b := Nat.lt_of_lt_of_le ha h
      simp [List.filter, ha, hb]; omega
    · by_cases hb : g < b
      · simp [List.filter, ha, hb]; omega
      · simp [List.filter, ha, hb]; omega

/-- **Satz:** `wertstufe` ist der Sonderfall der Grenzen 5 000 und 300 000 Euro. -/
theorem wertstufe_ist_stufeNach (c : Nat) :
    (wertstufe c).rang = stufeNach [Delikte.wertgrenzeKleinCent, Delikte.wertgrenzeGrossCent] c := by
  simp only [wertstufe, stufeNach, wertgrenzen_wie_delikte, List.filter]
  by_cases h1 : 30000000 < c
  · have h2 : 500000 < c := by omega
    simp [h1, h2, Wertstufe.rang]
  · by_cases h2 : 500000 < c <;> simp [h1, h2, Wertstufe.rang]

/-- Wählt den Strafrahmen nach aufsteigenden Grenzen (in Cent): `grund`, solange keine Grenze überschritten ist, sonst der Rahmen
    der höchsten überschrittenen Grenze. -/
def nachGrenzen (grund : Strafrahmen) : List (Nat × Strafrahmen) → Nat → Strafrahmen
  | [], _ => grund
  | (g, r) :: rest, cent => if g < cent then nachGrenzen r rest cent else grund

/-- **Beispiel (§ 304 Abs 2):** Bestechlichkeit, Grundtatbestand (§ 304 Abs 1, hier als Parameter `g`), über 3 000 Euro sechs
    Monate bis fünf Jahre, über 50 000 Euro ein bis zehn Jahre, über 300 000 Euro ein bis fünfzehn Jahre; jede Grenze beidseitig. -/
theorem beispiel_304_nachGrenzen (g : Strafrahmen) :
    let stufen := [(grenze3000Cent, Strafrahmen.vonBis 6 60), (grenze50000Cent, Strafrahmen.vonBis 12 120),
      (Delikte.wertgrenzeGrossCent, Strafrahmen.vonBis 12 180)]
    nachGrenzen g stufen 300000 = g ∧ nachGrenzen g stufen 300001 = .vonBis 6 60 ∧
    nachGrenzen g stufen 5000000 = .vonBis 6 60 ∧ nachGrenzen g stufen 5000001 = .vonBis 12 120 ∧
    nachGrenzen g stufen 30000000 = .vonBis 12 120 ∧ nachGrenzen g stufen 30000001 = .vonBis 12 180 ∧
    stufeNach (stufen.map Prod.fst) 5000001 = 2 := by
  simp [nachGrenzen, stufeNach, grenze3000Cent, grenze50000Cent, wertgrenzen_wie_delikte]

/-- Wählt den Strafrahmen nach der Wertstufe (Grundtatbestand, „5 000 Euro übersteigend“, „300 000 Euro übersteigend“). -/
def nachWert (grund mittel hoch : Strafrahmen) (cent : Nat) : Strafrahmen :=
  match wertstufe cent with
  | .bis5000 => grund
  | .ueber5000 => mittel
  | .ueber300000 => hoch

/-- **Satz:** `nachWert` ist `nachGrenzen` mit den Grenzen 5 000 und 300 000 Euro. -/
theorem nachWert_ist_nachGrenzen (g m h : Strafrahmen) (c : Nat) :
    nachWert g m h c = nachGrenzen g [(Delikte.wertgrenzeKleinCent, m), (Delikte.wertgrenzeGrossCent, h)] c := by
  simp only [nachWert, wertstufe, nachGrenzen, wertgrenzen_wie_delikte]
  by_cases h1 : 30000000 < c
  · have h2 : 500000 < c := by omega
    simp [h1, h2]
  · by_cases h2 : 500000 < c <;> simp [h1, h2]

/-- Wie `nachWert`, aber der Wert kann unbekannt sein: dann ist der Rahmen nicht bestimmt (`none`), nie der Grundtatbestand. -/
def nachWertOffen (grund mittel hoch : Strafrahmen) (cent : Option Nat) : Option Strafrahmen :=
  cent.map (nachWert grund mittel hoch)

/-- Ein fehlender Wert ergibt keinen Rahmen, ein bekannter den nach der Stufe. -/
theorem nachWertOffen_none (g m h : Strafrahmen) : nachWertOffen g m h none = none := rfl

/-- Beispiel Diebstahl (§ 127, § 128 Abs 1 Z 5 und Abs 2): bis 6 Monate oder 360 Tagessätze, über 5 000 Euro bis 3 Jahre,
    über 300 000 Euro 1 bis 10 Jahre; an beiden Grenzen beidseitig. -/
theorem beispiel_diebstahl_nachWert :
    nachWert (.bisOderGeld 6 360) (.bis 36) (.vonBis 12 120) 500000 = .bisOderGeld 6 360 ∧
    nachWert (.bisOderGeld 6 360) (.bis 36) (.vonBis 12 120) 500001 = .bis 36 ∧
    nachWert (.bisOderGeld 6 360) (.bis 36) (.vonBis 12 120) 30000001 = .vonBis 12 120 ∧
    nachWertOffen (.bisOderGeld 6 360) (.bis 36) (.vonBis 12 120) (some 30000000) = some (.bis 36) := by
  decide

/-! ## Zusammenrechnung der Werte und Schadensbeträge (§ 29) -/

/-- Eine Tat mit ihrer Art (vom Aufrufer bestimmt, etwa „Diebstahl“) und dem ziffernmäßig bestimmten Wert oder Schaden in Cent. -/
structure Tat (α : Type) where
  /-- Art der Tat (für „mehrere Taten derselben Art“). -/
  art : α
  /-- Wert der Sache oder Höhe des Schadens in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- Summe der Werte einer Liste von Taten. -/
def summeWerte {α : Type} : List (Tat α) → Nat
  | [] => 0
  | t :: ts => t.wertCent + summeWerte ts

/-- § 29 StGB: Für eine Tat der Art `art` ist, wenn der Täter mehrere Taten derselben Art begangen hat, die Summe der Werte oder
    Schadensbeträge aller Taten dieser Art maßgebend (bei nur einer Tat ihr eigener Wert).
    @key p29/t1 -/
def massgeblicherWert {α : Type} [DecidableEq α] (art : α) (taten : List (Tat α)) : Nat :=
  summeWerte (taten.filter (fun t => decide (t.art = art)))

/-- **Befund (§ 29):** Drei Diebstähle zu je 2 000 Euro: jeder bleibt einzeln in der untersten Stufe, die Summe (6 000 Euro)
    übersteigt 5 000 Euro. -/
theorem zusammenrechnung_kippt_wertstufe :
    let taten : List (Tat String) := [⟨"Diebstahl", 200000⟩, ⟨"Diebstahl", 200000⟩, ⟨"Diebstahl", 200000⟩]
    (taten.all fun t => wertstufe t.wertCent = .bis5000) = true ∧
    wertstufe (massgeblicherWert "Diebstahl" taten) = .ueber5000 := by
  decide

/-- **Befund (§ 29, „derselben Art“):** Eine Tat anderer Art zählt nicht mit. -/
theorem andere_art_zaehlt_nicht :
    massgeblicherWert "Diebstahl" [⟨"Diebstahl", 400000⟩, ⟨"Betrug", 400000⟩] = 400000 ∧
    wertstufe (massgeblicherWert "Diebstahl" [⟨"Diebstahl", 400000⟩, ⟨"Betrug", 400000⟩]) = .bis5000 := by
  decide

/-- Hilfssatz: Jeder Wert einer Tat derselben Art ist höchstens die maßgebliche Summe. -/
theorem einzelwert_le_massgeblich {α : Type} [DecidableEq α] (art : α) (taten : List (Tat α)) (t : Tat α)
    (ht : t ∈ taten) (ha : t.art = art) : t.wertCent ≤ massgeblicherWert art taten := by
  induction taten with
  | nil => cases ht
  | cons x xs ih =>
    unfold massgeblicherWert at *
    rcases List.mem_cons.mp ht with h | h
    · subst h
      simp [List.filter, ha, summeWerte]
    · have := ih h
      by_cases hx : x.art = art
      · simp [List.filter, hx, summeWerte]; omega
      · simp [List.filter, hx]; exact this

/-- **Befund (§ 29):** Die Zusammenrechnung senkt die Wertstufe nie: Die Stufe der maßgeblichen Summe ist mindestens die Stufe
    jeder einzelnen Tat derselben Art. -/
theorem zusammenrechnung_monoton {α : Type} [DecidableEq α] (art : α) (taten : List (Tat α)) (t : Tat α)
    (ht : t ∈ taten) (ha : t.art = art) :
    (wertstufe t.wertCent).rang ≤ (wertstufe (massgeblicherWert art taten)).rang :=
  wertstufe_monoton (einzelwert_le_massgeblich art taten t ht ha)

/-! ## Qualifikation: die strengste erfüllte Stufe -/

/-- Qualifikationsstufen, von der strengsten zur mildesten, je mit der Wertung „Qualifikation erfüllt“; ohne erfüllte Stufe gilt
    der Grundtatbestand. Ist eine strengere Stufe offen und keine noch strengere erfüllt, bleibt der Rahmen offen (`none`). -/
def qualifiziere (grund : Strafrahmen) : List (Wertung × Strafrahmen) → Option Strafrahmen
  | [] => some grund
  | (w, r) :: rest =>
    match w with
    | .ja => some r
    | .nein => qualifiziere grund rest
    | .offen => none

/-- Dieselbe Auswahl mit feststehenden Tatsachen (`Bool`). -/
def qualifiziereFest (grund : Strafrahmen) : List (Bool × Strafrahmen) → Strafrahmen
  | [] => grund
  | (b, r) :: rest => if b then r else qualifiziereFest grund rest

/-- Mit feststehenden Tatsachen ist `qualifiziere` nie offen und stimmt mit `qualifiziereFest` überein. -/
theorem qualifiziere_ofBool (grund : Strafrahmen) (stufen : List (Bool × Strafrahmen)) :
    qualifiziere grund (stufen.map fun p => (Wertung.ofBool p.1, p.2)) = some (qualifiziereFest grund stufen) := by
  induction stufen with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨b, r⟩
    cases b <;> simp_all [qualifiziere, qualifiziereFest, Wertung.ofBool]

/-- Stufenlisten verfeinern sich, wenn sie dieselben Rahmen tragen und jede Wertung verfeinert wird. -/
inductive StufenVerfeinert : List (Wertung × Strafrahmen) → List (Wertung × Strafrahmen) → Prop
  | nil : StufenVerfeinert [] []
  | cons {w w' : Wertung} {r : Strafrahmen} {rest rest' : List (Wertung × Strafrahmen)} :
      Wertung.Verfeinert w w' → StufenVerfeinert rest rest' → StufenVerfeinert ((w, r) :: rest) ((w', r) :: rest')

/-- **Satz (Monotonie):** Wer offene Stufen entscheidet, ändert einen schon bestimmten Rahmen nicht. -/
theorem qualifiziere_monoton (grund : Strafrahmen) (s s' : List (Wertung × Strafrahmen))
    (h : StufenVerfeinert s s') (r : Strafrahmen)
    (hr : qualifiziere grund s = some r) : qualifiziere grund s' = some r := by
  induction h with
  | nil => exact hr
  | @cons w w' rr rest rest' hw _ ih =>
    rcases hw with hw | hw
    · subst hw; simp [qualifiziere] at hr
    · subst hw
      cases w with
      | ja => simpa [qualifiziere] using hr
      | nein => simpa [qualifiziere] using ih (by simpa [qualifiziere] using hr)
      | offen => simp [qualifiziere] at hr

/-- Beispiel Sachbeschädigung (§ 125, § 126 Abs 1 und 2): Grundtatbestand bis 6 Monate oder 360 Tagessätze; Stufen 300 000 Euro
    (6 Monate bis 5 Jahre) und Z 1 bis 7 (bis 2 Jahre). Erfüllte strengere Stufe gewinnt; offene strengere Stufe lässt offen,
    auch wenn eine mildere erfüllt ist; verneinte Stufen fallen weg. -/
theorem beispiel_qualifiziere :
    qualifiziere (.bisOderGeld 6 360) [(.ja, .vonBis 6 60), (.ja, .bis 24)] = some (.vonBis 6 60) ∧
    qualifiziere (.bisOderGeld 6 360) [(.offen, .vonBis 6 60), (.ja, .bis 24)] = none ∧
    qualifiziere (.bisOderGeld 6 360) [(.nein, .vonBis 6 60), (.ja, .bis 24)] = some (.bis 24) ∧
    qualifiziere (.bisOderGeld 6 360) [(.nein, .vonBis 6 60), (.nein, .bis 24)] = some (.bisOderGeld 6 360) := by
  decide

/-! ## Schuldform (§ 7 Abs 1) -/

/-- Schuldform der Tat. -/
inductive Schuldform where
  | vorsatz
  | fahrlaessigkeit
  deriving DecidableEq, Repr

/-- § 7 Abs 1 StGB (Wortlaut in `StGB.AllgemeinerTeil`): Vorsätzliches Handeln ist strafbar; fahrlässiges nur, wenn das Gesetz
    die fahrlässige Begehung mit Strafe bedroht. `fahrlaessigBedroht` ist `ja`, `nein` oder unbekannt (`offen`). -/
def schuldformStrafbar (s : Schuldform) (fahrlaessigBedroht : Wertung) : Wertung :=
  match s with
  | .vorsatz => .ja
  | .fahrlaessigkeit => fahrlaessigBedroht

/-- Vorsatz ist nach § 7 Abs 1 nie das Hindernis; bei Fahrlässigkeit entscheidet allein, ob das Gesetz sie bedroht. -/
theorem schuldformStrafbar_faelle (w : Wertung) :
    schuldformStrafbar .vorsatz w = .ja ∧ schuldformStrafbar .fahrlaessigkeit w = w := ⟨rfl, rfl⟩

/-! ## Prüfstufen: Tatbestand, Rechtswidrigkeit, Schuld, Strafaufhebung -/

/-- Die vier Stufen der Prüfung als Wertungen. `rechtswidrig` ist `nein`, wenn ein Rechtfertigungsgrund feststeht;
    `schuldhaft` ist `nein`, wenn ein Schuldausschließungs- oder Entschuldigungsgrund feststeht (§ 4); `strafaufhebungsgrund` ist
    `ja`, wenn ein Strafaufhebungsgrund (etwa Rücktritt vom Versuch, § 16) feststeht. -/
structure Pruefung where
  tatbestand : Wertung := .offen
  rechtswidrig : Wertung := .offen
  schuldhaft : Wertung := .offen
  strafaufhebungsgrund : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung mit Grund. Kein Ausgang heißt „straflos“: Der Grund wird genannt. -/
inductive Ergebnis where
  | tatbestandNichtErfuellt
  | gerechtfertigt
  | entschuldigt
  | strafaufgehoben
  | strafbar
  /-- Eine Stufe ist offen, und keine frühere Stufe schließt aus. -/
  | offen
  deriving DecidableEq, Repr

/-- Prüfung der Stufen in ihrer Reihenfolge; der Grund steht erst fest, wenn alle früheren Stufen entschieden sind. -/
def Pruefung.ergebnis (p : Pruefung) : Ergebnis :=
  match p.tatbestand with
  | .nein => .tatbestandNichtErfuellt
  | .offen => .offen
  | .ja =>
    match p.rechtswidrig with
    | .nein => .gerechtfertigt
    | .offen => .offen
    | .ja =>
      match p.schuldhaft with
      | .nein => .entschuldigt
      | .offen => .offen
      | .ja =>
        match p.strafaufhebungsgrund with
        | .ja => .strafaufgehoben
        | .offen => .offen
        | .nein => .strafbar

/-- Die praktische Antwort „strafbar?“: Steht auf irgendeiner Stufe ein Ausschluss fest, ist sie `nein` (feststehend schlägt offen). -/
def Pruefung.strafbarW (p : Pruefung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.und p.tatbestand p.rechtswidrig) p.schuldhaft) (Wertung.nicht p.strafaufhebungsgrund)

/-- Prüfungen werden stufenweise verfeinert; entschieden ist eine Prüfung, wenn keine Stufe offen ist. -/
instance : Verfeinerbar Pruefung :=
  ⟨fun p q => Wertung.Verfeinert p.tatbestand q.tatbestand ∧ Wertung.Verfeinert p.rechtswidrig q.rechtswidrig ∧
      Wertung.Verfeinert p.schuldhaft q.schuldhaft ∧ Wertung.Verfeinert p.strafaufhebungsgrund q.strafaufhebungsgrund,
    fun p => p.tatbestand ≠ .offen ∧ p.rechtswidrig ≠ .offen ∧ p.schuldhaft ≠ .offen ∧ p.strafaufhebungsgrund ≠ .offen⟩

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Hilfssatz: Eine Verfeinerung lässt eine Wertung offen oder gleich. -/
theorem verfeinert_faelle (a b : Wertung) (h : Wertung.Verfeinert a b) : a = .offen ∨ b = a := by
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr h.symm

/-- **Satz (Monotonie):** Wer offene Stufen entscheidet, ändert keinen schon feststehenden Grund. -/
theorem ergebnis_monoton : Monoton Pruefung.ergebnis := by
  intro p q h
  rcases h with ⟨h1, h2, h3, h4⟩
  show p.ergebnis = .offen ∨ p.ergebnis = q.ergebnis
  rcases verfeinert_faelle _ _ h1 with e1 | e1
  · left; simp [Pruefung.ergebnis, e1]
  · cases ht : p.tatbestand
    · rcases verfeinert_faelle _ _ h2 with e2 | e2
      · left; simp [Pruefung.ergebnis, ht, e2]
      · cases hr : p.rechtswidrig
        · rcases verfeinert_faelle _ _ h3 with e3 | e3
          · left; simp [Pruefung.ergebnis, ht, hr, e3]
          · cases hs : p.schuldhaft
            · rcases verfeinert_faelle _ _ h4 with e4 | e4
              · left; simp [Pruefung.ergebnis, ht, hr, hs, e4]
              · right; simp [Pruefung.ergebnis, ht, hr, hs, e1, e2, e3, e4]
            · right; simp [Pruefung.ergebnis, ht, hr, hs, e1, e2, e3]
            · left; simp [Pruefung.ergebnis, ht, hr, hs]
        · right; simp [Pruefung.ergebnis, ht, hr, e1, e2]
        · left; simp [Pruefung.ergebnis, ht, hr]
    · right; simp [Pruefung.ergebnis, ht, e1]
    · left; simp [Pruefung.ergebnis, ht]

/-- **Satz (feststehend schlägt offen):** Steht auf einer Stufe ein Ausschluss fest, ist die Antwort `nein`, gleich wie die
    anderen Stufen stehen. -/
theorem strafbarW_nein_wenn_eine_stufe_nein (p : Pruefung)
    (h : p.tatbestand = .nein ∨ p.rechtswidrig = .nein ∨ p.schuldhaft = .nein ∨ p.strafaufhebungsgrund = .ja) :
    p.strafbarW = .nein := by
  rcases p with ⟨a, b, c, d⟩
  simp only at h
  revert h
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **Satz:** „Strafbar“ ist der Grund nur, wenn die Antwort `ja` ist, und umgekehrt. -/
theorem ergebnis_strafbar_gdw (p : Pruefung) : p.ergebnis = .strafbar ↔ p.strafbarW = .ja := by
  rcases p with ⟨a, b, c, d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Nicht-Leerheit: jeder Ausgang wird erreicht; bei offenem Tatbestand und feststehender Rechtfertigung ist der Grund offen,
    die Antwort aber `nein`. -/
theorem beispiele_pruefung :
    ({ tatbestand := .nein } : Pruefung).ergebnis = .tatbestandNichtErfuellt ∧
    ({ tatbestand := .ja, rechtswidrig := .nein } : Pruefung).ergebnis = .gerechtfertigt ∧
    ({ tatbestand := .ja, rechtswidrig := .ja, schuldhaft := .nein } : Pruefung).ergebnis = .entschuldigt ∧
    ({ tatbestand := .ja, rechtswidrig := .ja, schuldhaft := .ja, strafaufhebungsgrund := .ja } : Pruefung).ergebnis
      = .strafaufgehoben ∧
    ({ tatbestand := .ja, rechtswidrig := .ja, schuldhaft := .ja, strafaufhebungsgrund := .nein } : Pruefung).ergebnis
      = .strafbar ∧
    ({ tatbestand := .offen, rechtswidrig := .nein } : Pruefung).ergebnis = .offen ∧
    ({ tatbestand := .offen, rechtswidrig := .nein } : Pruefung).strafbarW = .nein := by
  decide

/-! ## Entschiedene Eingaben (Schnittstelle, Issue #948)

Das sind Aussagen über das Modell, nicht über das Recht. -/

/-- Ist keine der vier Stufen offen, ändert keine Verfeinerung die Prüfung
    (`Grundlagen.WertungSchnittstelle.EntschiedenMaximal`). -/
theorem pruefung_entschiedenMaximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal Pruefung := by
  refine ⟨fun x => ?_, fun x y hx hxy => ?_⟩
  · exact ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩
  obtain ⟨x0, x1, x2, x3⟩ := x
  obtain ⟨y0, y1, y2, y3⟩ := y
  obtain ⟨d0, d1, d2, d3⟩ := hx
  obtain ⟨h0, h1, h2, h3⟩ := hxy
  obtain rfl : y0 = x0 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d0 h0
  obtain rfl : y1 = x1 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d1 h1
  obtain rfl : y2 = x2 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d2 h2
  obtain rfl : y3 = x3 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d3 h3
  rfl

/-- Die Umkehrung dazu: Entschieden ist `Pruefung` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem pruefung_entschieden_gdw (x : Pruefung) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden x ↔ ∀ y, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => pruefung_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, Grundlagen.WertungSchnittstelle.entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h ⟨(Grundlagen.WertungSchnittstelle.entscheideWertung x.tatbestand .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.rechtswidrig .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.schuldhaft .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.strafaufhebungsgrund .ja)⟩
    ⟨Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg Pruefung.tatbestand he), ne (congrArg Pruefung.rechtswidrig he),
    ne (congrArg Pruefung.schuldhaft he), ne (congrArg Pruefung.strafaufhebungsgrund he)⟩

/-- Ist keine Stufe offen, nennt `Pruefung.ergebnis` einen Grund oder `strafbar`, nie `offen`. -/
theorem pruefung_ergebnis_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig Pruefung.ergebnis := by
  rintro ⟨a, b, c, d⟩ ⟨ha, hb, hc, hd⟩
  show Pruefung.ergebnis ⟨a, b, c, d⟩ ≠ .offen
  simp only at ha hb hc hd
  revert ha hb hc hd
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Nicht-Leerheit: Eine Prüfung mit vier entschiedenen Stufen. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (⟨.ja, .ja, .ja, .nein⟩ : Pruefung) :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : Pruefung) (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert
    (⟨.ja, .ja, .ja, .nein⟩ : Pruefung) y) :
    y = (⟨.ja, .ja, .ja, .nein⟩ : Pruefung) :=
  (pruefung_entschieden_gdw _).1 ⟨by decide, by decide, by decide, by decide⟩ y h

/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (Pruefung.ergebnis
    (⟨.ja, .ja, .ja, .nein⟩ : Pruefung)) :=
  pruefung_ergebnis_vollstaendig _ ⟨by decide, by decide, by decide, by decide⟩

end AustrianLawLean.StGB.Bausteine

import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Pflichten der Führer und Wanderführer (§§ 12 bis 16, 18 Abs 4, 19, 25)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026). Dokumentnummern: § 12 `LVB40011867`,
§ 13 `LVB40011868`, § 14 `LVB40011826`, § 15 `LVB40011827`, § 16 `LVB40011828`, § 19 `LVB40011831`, § 25 `LVB40011844` (je ab
13. Mai 2016), § 18 `LVB40039722` (ab 1. März 2020).

## Geltungsbeginn

Die Funktionen antworten vor dem 13. Mai 2016 mit `none` (§ 18 Abs 4: vor dem 1. März 2020).

## Wortlaut

* **§ 12 Abs 2:** „Die berechtigten Personen haben bei der Ausübung ihres Berufes den Ausweis mitzuführen.“
* **§ 13 Abs 1 Satz 2:** „Er hat die Führung von Personen, die offensichtlich den Schwierigkeiten der geplanten Tour nicht gewachsen
  oder mangelhaft ausgerüstet sind, abzulehnen und die Zahl der Teilnehmer entsprechend zu begrenzen oder dafür zu sorgen, dass weitere
  Führer oder Anwärter verpflichtet werden.“
* **§ 13 Abs 3:** „Der Bergführer, der Canyoning-Führer bzw. der Sportkletterlehrer ist verpflichtet, die zugesicherte Führung
  persönlich durchzuführen.“
* **§ 14 Abs 2:** „Der Bergführer, der Canyoning-Führer bzw. der Sportkletterlehrer hat eine Tour abzubrechen, wenn er deren
  Fortsetzung wegen besonderer Umstände nicht verantworten kann. Er kann eine Tour auch abbrechen, wenn die Teilnehmer seine
  berechtigten Anordnungen nicht befolgen. Er darf sich von den geführten Personen jedoch nur trennen, wenn diese dadurch keinen
  Gefahren ausgesetzt werden.“
* **§ 19 Satz 2:** „Der Bergführer, der Canyoning-Führer bzw. der Sportkletterlehrer hat in diesem Fall seinen Ausweis bei der
  Landesregierung zu hinterlegen.“
* **§ 25:** „Für die Wanderführer gelten sinngemäß § 13 Abs. 1 und 5 – Vorbereitung einer Bergtour, Canyoning-Tour sowie Klettertour –
  § 14 – Durchführung einer Bergtour, Canyoning-Tour sowie Klettertour – § 15 – Andere Pflichten des Bergführers, des
  Canyoning-Führers und des Sportkletterlehrers – § 16 – Versicherungspflicht – .“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 20. 12. 2024, Ra 2024/08/0138 (Entscheidungstext, ergangen zur Pflichtversicherung einer Canyoning-Führerin nach § 4 Abs 2 ASVG):

* ECLI:AT:VWGH:2024:RA2024080138.L00 zu § 13 Abs 3: »Dass die Touren gemäß § 13 Abs. 3 des Vorarlberger Bergführergesetzes persönlich durchzuführen sind, bedeutet zwar, dass für Bergführer stets die persönliche Arbeitspflicht zu bejahen ist.« Persönliche Abhängigkeit folgt daraus für sich noch nicht. Modelliert in
  `persoenlicheArbeitspflicht`; die Abhängigkeit selbst ist nicht gerechnet. Zu § 14 sagt der VwGH, die Bestimmung regle nur, wie für die Sicherheit zu sorgen ist, und schließe
  Weisungsgebundenheit nicht aus.

Suche im RIS am 27. 12. 2026 (‚Bergführergesetz UND Vorarlberg‘, Volltext der Entscheidungen): Justiz 0, VwGH 1 (diese), LVwG 1
(LVwG-1-1062/2024, zu § 46, siehe `VbgBergfG.Befugnis`), VfGH 2 (keine zum Bergführergesetz Vorarlberg).

## Lesarten

* „offensichtlich … nicht gewachsen oder mangelhaft ausgerüstet“: Schon eines von beiden genügt zur Ablehnung; ob es vorliegt, ist
  Wertung.
* § 14 Abs 2 Satz 1 („hat abzubrechen“) geht dem Satz 2 („kann“) vor; das Recht zum Abbruch nach Satz 2 wird zur Pflicht, sobald
  auch Satz 1 erfüllt ist.

## Befunde

* **Wanderführer und Ausweis:** § 25 verweist auf § 13 Abs 1 und 5, nicht auf § 13 Abs 2 (Ausweis vorlegen), § 13 Abs 3 (persönlich
  führen) oder § 12 Abs 2 (`wanderfuehrer_pflichten`).

## Nicht modelliert

* § 13 Abs 1 Satz 1 und Satz 2 über Teilnehmerzahl und weitere Führer, § 14 Abs 1 und 3, § 15 Abs 1 (nur als Pflicht benannt).
* § 12 Abs 1 und 3 (Ausstellung des Ausweises, Verordnung), § 15 Abs 2 bis 4 (nur als Pflicht benannt, ohne eigene Rechnung), § 16 Abs 2
  (Mindestversicherungssumme durch Verordnung, nicht gelesen), § 18 Abs 1 (Verzicht schriftlich).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12–16, 18, 19, 25 Vbg. Bergführergesetz, VwGH Ra 2024/08/0138 | `abbruch_faelle`, `wanderfuehrer_pflichten`

namespace AustrianLawLean.VbgBergfG.Fuehrerpflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2016 geltungsbeginn2020)

/-- § 13 Abs 1: Muss die Führung dieser Person abgelehnt werden? -/
def ablehnen (tag : Datum) (offensichtlichUeberfordert offensichtlichMangelhaftAusgeruestet : Wertung) : Option Wertung :=
  ab geltungsbeginn2016 tag (offensichtlichUeberfordert.oder offensichtlichMangelhaftAusgeruestet)

/-- Eines der beiden Merkmale genügt. -/
theorem ablehnen_faelle :
    ablehnen ⟨2026, 7, 1⟩ .ja .nein = some .ja ∧ ablehnen ⟨2026, 7, 1⟩ .nein .ja = some .ja ∧
    ablehnen ⟨2026, 7, 1⟩ .nein .nein = some .nein ∧ ablehnen ⟨2026, 7, 1⟩ .offen .nein = some .offen ∧
    ablehnen ⟨2016, 5, 12⟩ .ja .ja = none := by decide

/-- Was der Führer bei einer laufenden Tour nach § 14 Abs 2 tun muss oder darf. -/
inductive Abbruch where
  /-- Er hat abzubrechen. -/
  | pflicht
  /-- Er kann abbrechen. -/
  | befugnis
  /-- Weder Pflicht noch Befugnis nach § 14 Abs 2. -/
  | keiner
  /-- Die Wertungen entscheiden noch nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 14 Abs 2 Sätze 1 und 2: `unverantwortbar`: Fortsetzung wegen besonderer Umstände nicht zu verantworten; `anordnungenMissachtet`:
    berechtigte Anordnungen werden nicht befolgt. -/
def abbruch (tag : Datum) (unverantwortbar anordnungenMissachtet : Wertung) : Option Abbruch :=
  ab geltungsbeginn2016 tag <|
    match unverantwortbar, anordnungenMissachtet with
    | .ja, _ => .pflicht
    | .nein, .ja => .befugnis
    | .nein, .nein => .keiner
    | _, _ => .offen

/-- Die Ausgänge; die Pflicht geht vor. -/
theorem abbruch_faelle :
    abbruch ⟨2026, 7, 1⟩ .ja .ja = some .pflicht ∧ abbruch ⟨2026, 7, 1⟩ .nein .ja = some .befugnis ∧
    abbruch ⟨2026, 7, 1⟩ .nein .nein = some .keiner ∧ abbruch ⟨2026, 7, 1⟩ .offen .ja = some .offen ∧
    abbruch ⟨2026, 7, 1⟩ .nein .offen = some .offen ∧ abbruch ⟨2016, 5, 12⟩ .ja .nein = none := by decide

/-- § 14 Abs 2 Satz 2 und 1 zusammen: Steht fest, dass abgebrochen werden darf? Pflicht oder Befugnis genügt. -/
def darfAbbrechen (tag : Datum) (unverantwortbar anordnungenMissachtet : Wertung) : Option Wertung :=
  ab geltungsbeginn2016 tag (unverantwortbar.oder anordnungenMissachtet)

/-- Missachtete Anordnungen genügen, auch wenn die Verantwortbarkeit offen ist. -/
theorem darf_abbrechen_faelle :
    darfAbbrechen ⟨2026, 7, 1⟩ .offen .ja = some .ja ∧ darfAbbrechen ⟨2026, 7, 1⟩ .nein .nein = some .nein ∧
    darfAbbrechen ⟨2026, 7, 1⟩ .ja .nein = some .ja ∧ darfAbbrechen ⟨2016, 5, 12⟩ .ja .ja = none := by decide

/-- § 14 Abs 2 Satz 3 (‚nur … wenn‘): Werden die Geführten durch die Trennung Gefahren ausgesetzt, darf sich der Führer nicht trennen;
    sonst ist nicht ausgeschlossen, dass er darf, aber der Satz allein erlaubt es nicht (`offen`). -/
def trennen (tag : Datum) (gefahrFuerGefuehrte : Wertung) : Option Wertung :=
  ab geltungsbeginn2016 tag <|
    match gefahrFuerGefuehrte with
    | .ja => .nein
    | _ => .offen

/-- Gefahr schließt die Trennung aus. -/
theorem trennen_faelle :
    trennen ⟨2026, 7, 1⟩ .nein = some .offen ∧ trennen ⟨2026, 7, 1⟩ .ja = some .nein ∧ trennen ⟨2026, 7, 1⟩ .offen = some .offen := by
  decide

/-- Art der Führung. -/
inductive Art where
  | bergfuehrer
  | canyoningfuehrer
  | sportkletterlehrer
  | wanderfuehrer
  deriving DecidableEq, Repr

/-- Die Pflicht oder Befugnis aus §§ 12 bis 16. -/
inductive Vorschrift where
  | ausweisMitfuehren
  | p13Abs1
  | ausweisVorlegen
  | persoenlichFuehren
  | organisatorisches
  | paragraph14
  | paragraph15
  | versicherung
  deriving DecidableEq, Repr

/-- § 25 und §§ 12 bis 16: Gilt die Vorschrift für diese Art der Führung? Für Wanderführer nur die von § 25 genannten. -/
def gilt (tag : Datum) (a : Art) (v : Vorschrift) : Option Bool :=
  ab geltungsbeginn2016 tag <|
    match a with
    | .wanderfuehrer =>
      match v with
      | .p13Abs1 | .organisatorisches | .paragraph14 | .paragraph15 | .versicherung => true
      | .ausweisMitfuehren | .ausweisVorlegen | .persoenlichFuehren => false
    | _ => true

/-- § 25 (für in Vorarlberg berechtigte Wanderführer; im Ausflugsverkehr gilt § 12 Abs 2 nach § 23 Abs 6 sinngemäß): Wanderführer sind nur an § 13 Abs 1 und 5 sowie §§ 14 bis 16 gebunden. -/
theorem wanderfuehrer_pflichten :
    gilt ⟨2026, 7, 1⟩ .wanderfuehrer .p13Abs1 = some true ∧
    gilt ⟨2026, 7, 1⟩ .wanderfuehrer .paragraph14 = some true ∧
    gilt ⟨2026, 7, 1⟩ .wanderfuehrer .versicherung = some true ∧
    gilt ⟨2026, 7, 1⟩ .wanderfuehrer .ausweisVorlegen = some false ∧
    gilt ⟨2026, 7, 1⟩ .wanderfuehrer .persoenlichFuehren = some false ∧
    gilt ⟨2026, 7, 1⟩ .wanderfuehrer .ausweisMitfuehren = some false ∧
    gilt ⟨2026, 7, 1⟩ .bergfuehrer .persoenlichFuehren = some true ∧
    gilt ⟨2016, 5, 12⟩ .wanderfuehrer .p13Abs1 = none := by decide

/-- § 13 Abs 4: Darf zur Vorbereitung einer geplanten Schitour beim Schilaufen unterrichtet werden? Nur Bergführer, nur gegenüber den zu führenden Personen, und nur die für
    diese Schitour erforderlichen Fertigkeiten. -/
def schiunterricht (tag : Datum) (a : Art) (zuFuehrendePerson geplanteSchitour noetigDafuer : Bool) : Option Bool :=
  ab geltungsbeginn2016 tag (decide (a = .bergfuehrer) && zuFuehrendePerson && geplanteSchitour && noetigDafuer)

/-- Beide Voraussetzungen; andere Führer nicht. -/
theorem schiunterricht_faelle :
    schiunterricht ⟨2026, 1, 10⟩ .bergfuehrer false true true = some false ∧
    schiunterricht ⟨2026, 1, 10⟩ .bergfuehrer true true true = some true ∧
    schiunterricht ⟨2026, 1, 10⟩ .bergfuehrer true false true = some false ∧
    schiunterricht ⟨2026, 1, 10⟩ .bergfuehrer true true false = some false ∧
    schiunterricht ⟨2026, 1, 10⟩ .sportkletterlehrer true true true = some false := by decide

/-- Was mit dem Ausweis zu geschehen hat. -/
inductive Ausweisfolge where
  /-- § 18 Abs 4: zurückgeben (Verzicht oder Widerruf). -/
  | zurueckgeben
  /-- § 19 Satz 2: bei der Landesregierung hinterlegen (Ruhen). -/
  | hinterlegen
  deriving DecidableEq, Repr

/-- Anlass nach § 18 und § 19. -/
inductive Anlass where
  | verzicht
  | widerruf
  | ruhen
  deriving DecidableEq, Repr

/-- § 18 Abs 4 und § 19 Satz 2. -/
def ausweisfolge (tag : Datum) : Anlass → Option Ausweisfolge
  | .verzicht | .widerruf => ab geltungsbeginn2020 tag .zurueckgeben
  | .ruhen => ab geltungsbeginn2016 tag .hinterlegen

/-- Die drei Anlässe. -/
theorem ausweisfolge_faelle :
    ausweisfolge ⟨2026, 1, 1⟩ .verzicht = some .zurueckgeben ∧ ausweisfolge ⟨2026, 1, 1⟩ .widerruf = some .zurueckgeben ∧
    ausweisfolge ⟨2026, 1, 1⟩ .ruhen = some .hinterlegen ∧ ausweisfolge ⟨2020, 2, 29⟩ .widerruf = none ∧
    ausweisfolge ⟨2016, 5, 13⟩ .ruhen = some .hinterlegen := by decide

/-- VwGH Ra 2024/08/0138: § 13 Abs 3 begründet die persönliche Arbeitspflicht. Für Wanderführer (§ 25 verweist nicht auf § 13 Abs 3)
    antwortet das Modell mit `none`. Ob persönliche Abhängigkeit im Sinn des § 4 Abs 2 ASVG vorliegt, folgt daraus allein nicht und wird
    nicht gerechnet. -/
def persoenlicheArbeitspflicht (tag : Datum) (a : Art) : Option Bool :=
  if a = .wanderfuehrer then none else ab geltungsbeginn2016 tag true

/-- Ein Fall je Art. -/
theorem arbeitspflicht_faelle :
    persoenlicheArbeitspflicht ⟨2019, 7, 1⟩ .canyoningfuehrer = some true ∧
    persoenlicheArbeitspflicht ⟨2019, 7, 1⟩ .bergfuehrer = some true ∧
    persoenlicheArbeitspflicht ⟨2019, 7, 1⟩ .wanderfuehrer = none ∧
    persoenlicheArbeitspflicht ⟨2016, 5, 12⟩ .bergfuehrer = none := by decide

end AustrianLawLean.VbgBergfG.Fuehrerpflichten

import AustrianLawLean.Grundlagen.Datum

/-!
# Zuständigkeit, Vollziehung und Inkrafttreten (§§ 3, 4, 5 AGesVG, § 86 Abs 2 SPG)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, Anti-Gesichtsverhüllungsgesetz (AGesVG, BGBl. I Nr. 68/2017,
Gesetzesnummer `20009892`): § 3 (`NOR40193540`), § 4 (`NOR40193541`), § 5 (`NOR40193542`). § 86 SPG (Sicherheitspolizeigesetz,
BGBl. Nr. 566/1991) ist nur als Text gelesen (RIS, 21. Dezember 2026), es gibt dazu kein Modul in diesem Zweig.

Zitate:
* **§ 3 Satz 1 AGesVG:** „Die Durchführung des Verwaltungsstrafverfahrens wegen eines Verstoßes gegen § 2 obliegt den Bezirksverwaltungsbehörden, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, dieser.“
* **§ 3 Satz 2 AGesVG:** „§ 86 Abs. 2 Sicherheitspolizeigesetz (SPG), BGBl. Nr. 566/1991, gilt sinngemäß.“
* **§ 4 AGesVG:** „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Inneres betraut.“
* **§ 5 AGesVG:** „Dieses Bundesgesetz tritt mit 1. Oktober 2017 in Kraft.“
* **§ 86 Abs 2 SPG (nur zum Vergleich gelesen, so im RIS am 21. Dezember 2026; nicht gegen den Normtext dieses Moduls geprüft):** ‚Organe des öffentlichen Sicherheitsdienstes, die für den Bundesminister für Inneres oder die Landespolizeidirektion Exekutivdienst versehen, sind ermächtigt, Maßnahmen zur Verhinderung von Verwaltungsübertretungen nach diesem Teil oder zur Einleitung von Verwaltungsstrafverfahren zu setzen; sie schreiten hiebei als Organe der zuständigen Bezirksverwaltungsbehörde oder Landespolizeidirektion, insoweit diese für das Gebiet einer Gemeinde zugleich Sicherheitsbehörde erster Instanz ist, ein.‘

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (VwGH und VfGH, Rechtssätze zu ‚Anti-GesichtsverhüllungsG §3‘, ‚§4‘ und ‚§5‘): VwGH 0 Treffer; VfGH 2 Treffer je Paragraph
(VfGH E4003/2023 und E2000/2025; beide führen als Normen §§ 1 bis 5 des Gesetzes, ihr Inhalt betrifft nach dem Rechtssatz vor allem § 2). Justiz (OGH): 0 Treffer, was nur heißt, dass unter dieser Norm
nichts verzeichnet ist.
* **Kompetenz des Bundes.** VfGH 3. 10. 2024, E4003/2023 (ECLI:AT:VFGH:2024:E4003.2023): »Im Übrigen hat der VfGH auch keine kompetenzrechtlichen Bedenken gegen das AGesVG.« Der Rechtssatz ordnet das Gesetz dem Kompetenztatbestand der Aufrechterhaltung der öffentlichen Ordnung (Art 10 Abs 1 Z 7 B-VG) zu; die Landeszuständigkeit für Gesetzgebung und Vollziehung ist damit nicht berührt, und auch die Vollziehung ist Bundessache. Das Modell prüft keine Kompetenz, nur den Text des § 4.
* **Keine Aussage zu § 3.** VfGH 10. 3. 2026, E2000/2025 (ECLI:AT:VFGH:2026:E2000.2025): Der Rechtssatz betrifft die Verhüllung mit einer Maske und Art 10 EMRK (siehe Modul `Verhuellungsverbot`); zur Zuständigkeit nach § 3 sagt er nichts. VfGH E4697/2019 (ECLI:AT:VFGH:2021:E4697.2019) gehört nach der Normliste im RIS nicht zu §§ 3 bis 5 und ist hier nicht verwertet.
* **Zeitlicher Geltungsbereich:** Das Gesetz hat keine Novelle; die Entscheidungen von VwGH und VfGH betreffen die Fassung ab 1. 10. 2017 (siehe `Gesetzeskopf`). Rechtsprechung zu einer früheren Fassung gibt es nicht.

## Spannungen

Keine Abweichung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sinngemäß‘ (§ 3 Satz 2):** Wie weit § 86 Abs 2 SPG ‚sinngemäß‘ gilt, sagt der Text nicht. § 86 Abs 2 SPG spricht von ‚Verwaltungsübertretungen nach diesem Teil‘ (des SPG); das Modell liest die Verweisung so, dass an die Stelle dieses Teils des SPG das AGesVG tritt (Maßnahmen zur Verhinderung von Verwaltungsübertretungen nach dem AGesVG und zur Einleitung von Verwaltungsstrafverfahren wegen eines Verstoßes gegen § 2). Das ist eine Lesart ohne Rechtssatz (Annahme 1); das Modell führt sie als Eingabe (`SpgLesart`) und zeigt an einem Beispiel, was sie ändert (`einschreiten_lesarten_unterscheiden`): Bei der anderen Lesart bliebe der Gegenstand der Teil des SPG, und der Text sagt zu Maßnahmen nach dem AGesVG nichts.
* **‚Im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist‘ (§ 3 Satz 1):** Welche Gemeinden das sind, sagt § 3 nicht; es folgt aus dem SPG (Sicherheitsbehörden erster Instanz) und ist hier eine Tatsache als Eingabe, kein Modul.
* **‚Dieser‘ (§ 3 Satz 1):** Der Text sagt „dieser“ für die Landespolizeidirektion; das Modell liest, dass dort statt der Bezirksverwaltungsbehörde die Landespolizeidirektion zuständig ist.
* **Verhältnis zum Vermummungsverbot bei Versammlungen:** Welche Behörde zuständig ist, wenn dieselbe Vermummung unter § 2 AGesVG und unter § 9 VersG fällt, sagt keines der beiden Gesetze; siehe `Versammlung`.

## Befunde

* **Zuständigkeit (`zustaendig_lpd`, `zustaendig_bvb`):** Wo die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz für das Gemeindegebiet ist, führt sie das Verwaltungsstrafverfahren, sonst die Bezirksverwaltungsbehörde; genau eine von beiden (die Eingabe ist ein Bool, beide Ausgänge sind belegt).
* **Einschreiten der Organe (`einschreiten_fuer_zustaendige`, `einschreiten_nur_bei_exekutivdienst`, `einschreiten_lesarten_unterscheiden`):** Die Organe des öffentlichen Sicherheitsdienstes, die für den Bundesminister für Inneres oder die Landespolizeidirektion Exekutivdienst versehen, handeln bei den genannten Maßnahmen für die zuständige Behörde. Wo die Voraussetzung (Exekutivdienst) fehlt oder die Maßnahme eine andere ist, sagt der Text nichts (`none`), nicht „nein“. Die Lesart zu „sinngemäß“ ist Eingabe.
* **Inkrafttreten (`anwendbar_grenze`, `anwendbar_monoton`):** Das Gesetz ist am 30. 9. 2017 noch nicht, am 1. 10. 2017 in Kraft; ab da bleibt es anwendbar; das Datum stimmt mit dem im RIS-Kopf überein (gelesen, nicht als Zahl geführt).
* **Vollziehung (§ 4):** Der Text nennt nur das Organ; die Zuständigkeit im Einzelfall folgt aus § 3.

**Annahmen:** (1) „Sinngemäß“ in § 3 Satz 2 ist als Eingabe geführt; die Lesart ‚das AGesVG tritt an die Stelle dieses Teils des SPG‘ ist die, die dem Satz eine Wirkung gibt. (2) „Tritt mit 1. Oktober 2017 in Kraft“ heißt: Das Gesetz gilt vom Beginn dieses Tages an; ob eine Verhüllung am 30. 9. 2017 in einer Gemeinde bestraft worden wäre, regelt das Gesetz nicht (es gilt dann nicht). (3) Außerkrafttreten: Der Kopf nennt keines; das Modell kennt kein Ende der Geltung. (4) Das Modell gibt die Zuständigkeit für das Verfahren an; nicht modelliert sind Instanzenzug (Verwaltungsgericht) und Verjährung.

## Nicht modelliert

* @nicht-modelliert p4/t1: Vollziehungsklausel (Organisationsnorm) ohne Zahl, Frist oder Ausnahme; die Zuständigkeit im Einzelfall regelt § 3, der Bundesminister für Inneres als Vollziehungsorgan ist die einzige Aussage
* Welche Gemeinden eine Landespolizeidirektion als Sicherheitsbehörde erster Instanz haben (SPG): Eingabe (ob die Landespolizeidirektion für das Gebiet der Gemeinde zugleich Sicherheitsbehörde erster Instanz ist).
* Der Instanzenzug (Beschwerde an das Landesverwaltungsgericht, Revision) und das Verfahren nach dem VStG im Einzelnen.
* Die Befugnisse der Organe im Einzelnen (Identitätsfeststellung nach § 35 Abs 3 SPG, Anhalten): § 86 Abs 2 SPG nennt nur die Ermächtigung zu Maßnahmen zur Verhinderung und zur Einleitung. Auf die sicherheitsbehördlichen Befugnisse weist der VfGH im Rechtssatz zu § 2 hin (E4697/2019, siehe Modul `Verhuellungsverbot`); ein Modul zu § 35 SPG gibt es in diesem Zweig nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5 AGesVG (Zuständigkeit Bezirksverwaltungsbehörde oder Landespolizeidirektion, § 86 Abs 2 SPG sinngemäß, Inkrafttreten 1. 10. 2017), VfGH E4003/2023 | `zustaendig_lpd`, `einschreiten_fuer_zustaendige`, `einschreiten_lesarten_unterscheiden`, `anwendbar_grenze`, `anwendbar_monoton`

namespace AustrianLawLean.AGesVG.Vollziehung

open AustrianLawLean.Grundlagen

/-! ## § 3: Zuständigkeit -/

/-- Die Behörden des § 3 Satz 1. -/
inductive Behoerde where
  /-- Die Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  /-- Die Landespolizeidirektion. -/
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- § 3 Satz 1: Die Durchführung des Verwaltungsstrafverfahrens wegen eines Verstoßes gegen § 2 obliegt der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für
    das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, dieser. Die Eingabe sagt, ob die Landespolizeidirektion für das
    Gebiet der Gemeinde zugleich Sicherheitsbehörde erster Instanz ist (true heißt: ist es).
    @key p3/t1/satz1 -/
def zustaendigeBehoerde (lpdSicherheitsbehoerdeErsterInstanz : Bool) : Behoerde :=
  if lpdSicherheitsbehoerdeErsterInstanz then .landespolizeidirektion else .bezirksverwaltungsbehoerde

/-- Im Gebiet einer Gemeinde mit Landespolizeidirektion als Sicherheitsbehörde erster Instanz führt diese das Verfahren. -/
theorem zustaendig_lpd : zustaendigeBehoerde true = .landespolizeidirektion := rfl

/-- Sonst die Bezirksverwaltungsbehörde. -/
theorem zustaendig_bvb : zustaendigeBehoerde false = .bezirksverwaltungsbehoerde := rfl

/-! ## § 3 Satz 2: § 86 Abs 2 SPG sinngemäß -/

/-- Maßnahmen, die § 86 Abs 2 SPG nennt. -/
inductive Massnahme where
  /-- Maßnahmen zur Verhinderung von Verwaltungsübertretungen (hier: nach dem AGesVG). -/
  | verhinderungVonVerwaltungsuebertretungen
  /-- Maßnahmen zur Einleitung von Verwaltungsstrafverfahren. -/
  | einleitungVonVerwaltungsstrafverfahren
  /-- Jede andere Maßnahme. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ist die Maßnahme eine, zu der § 86 Abs 2 SPG ermächtigt? -/
def Massnahme.ermaechtigt : Massnahme → Bool
  | .verhinderungVonVerwaltungsuebertretungen | .einleitungVonVerwaltungsstrafverfahren => true
  | .sonstige => false

/-- Lesart zu „sinngemäß“ (§ 3 Satz 2): Worauf bezieht sich § 86 Abs 2 SPG nach dem Verweis? Eingabe, kein Vorgabewert. -/
inductive SpgLesart where
  /-- Das AGesVG tritt an die Stelle ‚dieses Teils des SPG‘: § 86 Abs 2 SPG ermächtigt auch zu Maßnahmen wegen Verwaltungsübertretungen nach dem AGesVG (die Lesart, die dem Satz 2 eine Wirkung gibt). -/
  | agesvgStattSpgTeil
  /-- Der Gegenstand bleibt ‚dieser Teil des SPG‘: Zu Maßnahmen wegen Übertretungen nach dem AGesVG ermächtigt § 86 Abs 2 SPG dann nicht; der Text sagt dazu nichts (`none`). -/
  | nurSpgTeil
  deriving DecidableEq, Repr

/-- § 3 Satz 2 mit § 86 Abs 2 SPG: Ein Organ des öffentlichen Sicherheitsdienstes, das für den Bundesminister für Inneres oder die Landespolizeidirektion Exekutivdienst versieht,
    ist zu den genannten Maßnahmen ermächtigt und schreitet als Organ der zuständigen Behörde ein (`some`), wenn der Verweis nach der Lesart (Eingabe) das AGesVG an die Stelle
    des SPG-Teils setzt. `none` heißt: Der Text sagt dazu nichts (kein „nein“; Beispiele: andere Organe, andere Maßnahmen, die andere Lesart).
    @key p3/t1/satz2 -/
def einschreiten (lesart : SpgLesart) (exekutivdienstFuerBmiOderLpd : Bool) (m : Massnahme) (lpdSicherheitsbehoerdeErsterInstanz : Bool) : Option Behoerde :=
  if lesart = .agesvgStattSpgTeil && exekutivdienstFuerBmiOderLpd && m.ermaechtigt then some (zustaendigeBehoerde lpdSicherheitsbehoerdeErsterInstanz) else none

/-- Ohne Exekutivdienst für den Bundesminister für Inneres oder die Landespolizeidirektion sagt § 86 Abs 2 SPG nichts (`none`), in jeder Lesart. -/
theorem einschreiten_nur_bei_exekutivdienst (s : SpgLesart) (m : Massnahme) (l : Bool) : einschreiten s false m l = none := by
  simp [einschreiten]

/-- Eine andere Maßnahme als die genannten: `none`, in jeder Lesart. -/
theorem einschreiten_andere_massnahme (s : SpgLesart) (e l : Bool) : einschreiten s e .sonstige l = none := by
  simp [einschreiten, Massnahme.ermaechtigt]

/-- Entfaltet die Definition (ausgewiesen), in der Lesart ‚AGesVG statt SPG-Teil‘: Bei Exekutivdienst und einer genannten Maßnahme handelt das Organ für die nach Satz 1 zuständige Behörde. -/
theorem einschreiten_fuer_zustaendige (m : Massnahme) (hm : m ≠ .sonstige) (l : Bool) :
    einschreiten .agesvgStattSpgTeil true m l = some (zustaendigeBehoerde l) := by
  cases m <;> simp_all [einschreiten, Massnahme.ermaechtigt]

/-- **Satz (Unterschied der Lesarten):** Dasselbe Einschreiten wegen einer Übertretung nach dem AGesVG (Exekutivdienst, Maßnahme zur Verhinderung, Gebiet mit Landespolizeidirektion):
    Bei ‚AGesVG statt SPG-Teil‘ handelt das Organ für die Landespolizeidirektion, bei ‚nur SPG-Teil‘ sagt der Text nichts. Die Lesart ist also keine Nebensache; das Modell entscheidet sie nicht. -/
theorem einschreiten_lesarten_unterscheiden :
    einschreiten .agesvgStattSpgTeil true .verhinderungVonVerwaltungsuebertretungen true = some .landespolizeidirektion ∧
    einschreiten .nurSpgTeil true .verhinderungVonVerwaltungsuebertretungen true = none := by decide

/-- Beispiele (Lesart ‚AGesVG statt SPG-Teil‘): beide genannten Maßnahmen und beide Ausgänge der Zuständigkeit. -/
theorem einschreiten_beispiele :
    einschreiten .agesvgStattSpgTeil true .verhinderungVonVerwaltungsuebertretungen true = some .landespolizeidirektion ∧
    einschreiten .agesvgStattSpgTeil true .einleitungVonVerwaltungsstrafverfahren false = some .bezirksverwaltungsbehoerde ∧
    einschreiten .agesvgStattSpgTeil false .verhinderungVonVerwaltungsuebertretungen true = none ∧ einschreiten .agesvgStattSpgTeil true .sonstige true = none := by decide

/-! ## § 5: Inkrafttreten und zeitlicher Geltungsbereich -/

/-- Inkrafttreten laut § 5: „1. Oktober 2017“.
    @key p5/t1 -/
def inkrafttretenParagraph5 : Datum := ⟨2017, 10, 1⟩

/-- Gilt das Gesetz am Stichtag? Es gilt vom Tag des Inkrafttretens an (der Tag selbst gehört dazu). -/
def anwendbar (stichtag : Datum) : Bool := Datum.le inkrafttretenParagraph5 stichtag

/-- Grenzfälle beidseitig: 30. 9. 2017 nicht, 1. 10. 2017 und 2. 10. 2017 ja; ein Jahr davor nein, ein Jahr danach ja. -/
theorem anwendbar_grenze :
    anwendbar ⟨2017, 9, 30⟩ = false ∧ anwendbar ⟨2017, 10, 1⟩ = true ∧ anwendbar ⟨2017, 10, 2⟩ = true ∧
    anwendbar ⟨2016, 10, 1⟩ = false ∧ anwendbar ⟨2018, 10, 1⟩ = true ∧ anwendbar ⟨2017, 1, 1⟩ = false := by decide

/-- **Satz (Monotonie):** Gilt das Gesetz an einem Tag, gilt es an jedem späteren (das Gesetz endet nicht). -/
theorem anwendbar_monoton (a b : Datum) (hab : Datum.le a b = true) (ha : anwendbar a = true) : anwendbar b = true := by
  unfold anwendbar inkrafttretenParagraph5 at *
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

end AustrianLawLean.AGesVG.Vollziehung

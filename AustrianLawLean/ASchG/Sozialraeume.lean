import AustrianLawLean.Grundlagen.Wertung

/-!
# Toiletten, Waschräume, Garderobe und Pausenraum im Betrieb (§§ 27 bis 29, 31, 32 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 27 (`NOR12108924`), § 28 (`NOR12115192`), § 29 (`NOR12108926`), § 31 (`NOR40026124`), § 32 (`NOR40166427`).

Dazu aus der Arbeitsstättenverordnung (BGBl. II Nr. 368/1998): § 33 (`NOR12115155`), § 34 (`NOR12115156`), § 35 (`NOR12115157`), § 36 (`NOR12115158`).

* **Immer:** Trinkwasser, Toilette, Waschgelegenheit, ein versperrbarer Platz für die eigenen Sachen und ein Sitzplatz mit Tisch zum Essen, dazu etwas zum Wärmen und Kühlen des Essens.
* **Ab 13 Beschäftigten:** ein Waschraum und ein Pausenraum. Ein Umkleideraum, wenn mehr als zwölf besondere Arbeitskleidung tragen.
* **Kleinere Betriebe:** Einen Pausenraum braucht es auch dort, wenn Sicherheit oder Gesundheit es erfordern, etwa bei Lärm oder langer Arbeit im Freien.
* **Toiletten:** mindestens eine Zelle je 15 gleichzeitig Anwesende. Getrennt nach Geschlecht ab je fünf Männern und Frauen.
* **Seit wann:** § 28 gilt in dieser Fassung seit 1. Jänner 1999, § 27 seit 1. Jänner 1995.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §27` bis `§32`.

* **VwGH 2011/02/0227, 22. 2. 2013** (`ECLI:AT:VWGH:2013:2011020227.X01`, `X02`): Sitzplätze, Tische sowie Geräte zum Wärmen und Kühlen muss es auch für Beschäftigte geben, denen keine Ruhepause zusteht.
* **VwGH 95/02/0605, 29. 3. 1996** (`ECLI:AT:VWGH:1996:1995020605.X02`): Zu § 27 Abs 4 galt damals noch eine ältere Verordnung weiter. Seit 1999 regelt das die Arbeitsstättenverordnung.
* **OGH 9 ObA 164/90, 11. 7. 1990** (RS0050639): Den versperrbaren Kasten kann ein Vertrag nicht ausschließen. Der Rechtssatz betrifft das frühere Arbeitnehmerschutzgesetz.

## Zweifel

* **Beschäftigt oder anwesend:** Das Gesetz zählt, wer in der Arbeitsstätte „regelmäßig“ beschäftigt ist. Die Verordnung zählt nur, wer gleichzeitig dort ist. Hat ein Betrieb mehr als zwölf Leute, aber nie mehr als zwölf zugleich, ist das Ergebnis `offen`. Dasselbe gilt für die Trennung nach Geschlecht.
* **Alte Betriebe:** Für Arbeitsstätten, die es schon vor bestimmten Stichtagen gab, hat die Verordnung Ausnahmen (§ 47). Sie sind hier nicht geprüft.
* **Büro und Verkauf:** Statt eines eigenen Kastens genügt dort nach der Verordnung eine andere versperrbare Möglichkeit für Kleidung und Sachen.

## Nicht modelliert

* @nicht-modelliert 10008910/p27/abs2/satz2: getrennte Benutzung gemeinsamer Waschräume.
* @nicht-modelliert 10008910/p27/abs3/satz2: Waschgelegenheit bei der Toilette.
* @nicht-modelliert 10008910/p27/abs4/satz2: Straßenkleidung getrennt verwahren.
* @nicht-modelliert 10008910/p27/abs5/satz2: getrennte Benutzung gemeinsamer Umkleideräume.
* @nicht-modelliert 10008910/p27/abs6: Lage der Waschräume.
* @nicht-modelliert 10008910/p27/abs7: Größe und Ausstattung.
* @nicht-modelliert 10008910/p28/abs4: Lage der Pausenräume.
* @nicht-modelliert 10008910/p28/abs5: Größe und Ausstattung.
* @nicht-modelliert 10008910/p28/abs7/satz1: Zustand von Wohn- und Schlafräumen.
* @nicht-modelliert 10008910/p31/abs1: Schiffe und schwimmende Anlagen.
* @nicht-modelliert 10008910/p31/abs2: Einrichtungen in Verkehrsmitteln.
* @nicht-modelliert 10008910/p31/abs3: Waschen, Umkleiden und Pausen dort.
* @nicht-modelliert 10008910/p31/abs5: behindertengerechte Gestaltung dort.
* @nicht-modelliert 10008910/p32: Auftrag an den Minister, Verordnungen zu erlassen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27 bis 29, 31, 32 ASchG, §§ 33 bis 36 Arbeitsstättenverordnung: Toiletten, Waschraum, Garderobe, Pausenraum, Trinkwasser | `pausenraum_ab_dreizehn`, `eine_toilette_je_fuenfzehn`, `immer_noetig_im_betrieb`

namespace AustrianLawLean.ASchG.Sozialraeume

open Grundlagen.Wertung (Wertung)

/-- Eine Zahl von Beschäftigten, gezählt nach dem Gesetz und nach der Verordnung. -/
structure Zahl where
  /-- Regelmäßig in der Arbeitsstätte beschäftigt (Gesetz). -/
  beschaeftigt : Nat
  /-- Davon regelmäßig gleichzeitig anwesend (Verordnung). -/
  gleichzeitig : Nat
  deriving DecidableEq, Repr

/-- Sind es mindestens so viele? `offen`, wenn nur das Gesetz mitzählt und die Verordnung nicht (siehe Zweifel). -/
def mindestens (grenze : Nat) (z : Zahl) : Wertung := if grenze ≤ z.gleichzeitig then .ja else if grenze ≤ z.beschaeftigt then .offen else .nein

/-- Lage im Betrieb, soweit §§ 27 und 28 unterscheiden. -/
structure Betrieb where
  alle : Zahl
  /-- Davon mit besonderer Arbeits- oder Schutzkleidung. -/
  mitArbeitskleidung : Zahl
  /-- Art der Arbeit, Hygiene oder Gesundheit erfordern einen Waschraum. -/
  waschraumErforderlich : Wertung
  /-- Hygiene, Gesundheit oder Sittlichkeit erfordern einen Umkleideraum. -/
  umkleideraumErforderlich : Wertung
  /-- Sicherheit oder Gesundheit erfordern einen Pausenraum. -/
  pausenraumErforderlich : Wertung
  deriving DecidableEq, Repr

inductive Einrichtung where
  | trinkwasser
  | toilette
  | waschgelegenheit
  /-- Versperrbarer Kasten oder andere geeignete versperrbare Einrichtung. -/
  | versperrbarerKasten
  /-- Sitzplatz mit Lehne und Tisch, dazu etwas zum Wärmen und Kühlen von Speisen. -/
  | essplatz
  | waschraum
  | umkleideraum
  | pausenraum
  deriving DecidableEq, Repr

/-- § 27 Abs 1, 3, 4 und 9, § 28 Abs 1 und 2: Muss der Betrieb das haben? Alte Arbeitsstätten: siehe Zweifel.
    * @key 10008910/p27/abs1/satz1
    * @key 10008910/p27/abs1/satz2
    * @key 10008910/p27/abs1/z1
    * @key 10008910/p27/abs1/z2
    * @key 10008910/p27/abs3/satz1
    * @key 10008910/p27/abs4/satz1
    * @key 10008910/p27/abs4/satz3
    * @key 10008910/p27/abs4/z1
    * @key 10008910/p27/abs4/z2
    * @key 10008910/p27/abs9
    * @key 10008910/p28/abs1/satz1
    * @key 10008910/p28/abs1/z1
    * @key 10008910/p28/abs1/z2
    * @key 10008910/p28/abs2 -/
def noetig (b : Betrieb) : Einrichtung → Wertung
  | .waschraum => Wertung.oder (mindestens 13 b.alle) b.waschraumErforderlich
  | .umkleideraum => Wertung.oder (mindestens 13 b.mitArbeitskleidung) b.umkleideraumErforderlich
  | .pausenraum => Wertung.oder (mindestens 13 b.alle) b.pausenraumErforderlich
  | _ => .ja

/-- § 27 Abs 2, 3 und 5: Müssen Toiletten, vorgeschriebene Waschräume und vorgeschriebene Umkleideräume nach Geschlecht getrennt sein? Ab je fünf Männern und Frauen.
    * @key 10008910/p27/abs2/satz1
    * @key 10008910/p27/abs3/satz3
    * @key 10008910/p27/abs5/satz1 -/
def getrennt (maenner frauen : Zahl) : Wertung := Wertung.und (mindestens 5 maenner) (mindestens 5 frauen)

/-- § 33 Abs 1 und 4 der Verordnung: Mindestzahl der Toilettzellen für so viele regelmäßig gleichzeitig Anwesende. Toiletten für Kunden zählen nicht mit. Bei Trennung nach Geschlecht ist für Männer und Frauen je eigens zu rechnen. -/
def toilettzellen (gleichzeitig : Nat) : Nat := (gleichzeitig + 14) / 15

/-- § 27 Abs 8, § 28 Abs 6, § 29 Abs 3: Zahl der Beschäftigten, nach der gemeinsame Räume mehrerer Arbeitgeber zu bemessen sind: alle zusammen.
    * @key 10008910/p27/abs8/satz1
    * @key 10008910/p27/abs8/satz2
    * @key 10008910/p28/abs6/satz1
    * @key 10008910/p28/abs6/satz2
    * @key 10008910/p29/abs3/satz1
    * @key 10008910/p29/abs3/satz2 -/
def gemeinsamBemessen (jeArbeitgeber : List Nat) : Nat := jeArbeitgeber.sum

/-- § 28 Abs 3: Braucht es einen eigenen Bereitschaftsraum? `vielBereitschaft`: regelmäßig und in erheblichem Umfang Arbeitsbereitschaft. `andererRaumErlaubt`: Man darf sich dabei in Aufenthaltsräumen oder anderen geeigneten Räumen aufhalten. `erforderlich`: Gesundheit oder Sicherheit erfordern den Raum.
    * @key 10008910/p28/abs3/satz1
    * @key 10008910/p28/abs3/z1
    * @key 10008910/p28/abs3/z2 -/
def bereitschaftsraum (vielBereitschaft : Wertung) (andererRaumErlaubt : Bool) (erforderlich : Wertung) : Wertung := Wertung.und (Wertung.und vielBereitschaft (Wertung.ofBool (!andererRaumErlaubt))) erforderlich

/-- § 28 Abs 7 Satz 2 und Abs 8: Muss es in einem Quartier vom Arbeitgeber Dusche, Waschgelegenheit und Toilette geben? `werkswohnung`: Für Werks- und Dienstwohnungen gilt Abs 7 nicht.
    * @key 10008910/p28/abs7/satz2
    * @key 10008910/p28/abs8 -/
def quartierMitDusche (vomArbeitgeber werkswohnung : Bool) : Bool := vomArbeitgeber && !werkswohnung

/-- § 29 Abs 1 und 2: Was muss es auf der Baustelle geben? Trinkwasser immer, das Übrige nur, soweit Lage, Dauer und Zahl der Beschäftigten es erfordern.
    * @key 10008910/p29/abs1
    * @key 10008910/p29/abs2 -/
def aufBaustelle (e : Einrichtung) (erforderlich : Wertung) : Wertung := if e == .trinkwasser then .ja else erforderlich

/-- **Immer:** Schon mit einem einzigen Beschäftigten braucht der Betrieb Trinkwasser, Toilette, Waschgelegenheit, einen versperrbaren Kasten und einen Platz zum Essen. Einen Wasch- oder Pausenraum noch nicht. -/
theorem immer_noetig_im_betrieb :
    [Einrichtung.trinkwasser, .toilette, .waschgelegenheit, .versperrbarerKasten, .essplatz].all (fun e => noetig ⟨⟨1, 1⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ e == .ja) = true ∧
    [Einrichtung.waschraum, .umkleideraum, .pausenraum].all (fun e => noetig ⟨⟨1, 1⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ e == .nein) = true := by decide

/-- **Pausenraum:** ab 13 Beschäftigten. In einem kleineren Betrieb nur, wenn Sicherheit oder Gesundheit ihn erfordern. Sind nie mehr als zwölf zugleich da, bleibt es offen. -/
theorem pausenraum_ab_dreizehn :
    noetig ⟨⟨13, 13⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ .pausenraum = .ja ∧ noetig ⟨⟨12, 12⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ .pausenraum = .nein ∧ noetig ⟨⟨13, 12⟩, ⟨0, 0⟩, .nein, .nein, .nein⟩ .pausenraum = .offen ∧ noetig ⟨⟨5, 5⟩, ⟨0, 0⟩, .nein, .nein, .ja⟩ .pausenraum = .ja := by decide

/-- **Waschraum und Garderobe:** Der Waschraum ab 13 Beschäftigten oder bei schmutziger Arbeit. Der Umkleideraum, wenn 13 oder mehr Arbeitskleidung tragen oder Hygiene und Sitte ihn erfordern. -/
theorem waschraum_und_umkleideraum :
    noetig ⟨⟨13, 13⟩, ⟨12, 12⟩, .nein, .nein, .nein⟩ .waschraum = .ja ∧ noetig ⟨⟨12, 12⟩, ⟨12, 12⟩, .ja, .nein, .nein⟩ .waschraum = .ja ∧ noetig ⟨⟨12, 12⟩, ⟨12, 12⟩, .nein, .ja, .ja⟩ .waschraum = .nein ∧
    noetig ⟨⟨13, 13⟩, ⟨12, 12⟩, .nein, .nein, .nein⟩ .umkleideraum = .nein ∧ noetig ⟨⟨13, 13⟩, ⟨13, 13⟩, .nein, .nein, .nein⟩ .umkleideraum = .ja ∧ noetig ⟨⟨3, 3⟩, ⟨3, 3⟩, .nein, .ja, .nein⟩ .umkleideraum = .ja := by decide

/-- **Getrennte Toiletten:** ab je fünf Männern und Frauen. Mit vier Frauen müssen sie nicht getrennt sein. -/
theorem getrennte_toiletten_ab_fuenf :
    getrennt ⟨5, 5⟩ ⟨5, 5⟩ = .ja ∧ getrennt ⟨20, 20⟩ ⟨4, 4⟩ = .nein ∧ getrennt ⟨4, 4⟩ ⟨20, 20⟩ = .nein ∧ getrennt ⟨5, 4⟩ ⟨5, 5⟩ = .offen := by decide

/-- **Zahl der Toiletten:** eine bis 15 Anwesende, zwei bis 30. -/
theorem eine_toilette_je_fuenfzehn : toilettzellen 1 = 1 ∧ toilettzellen 15 = 1 ∧ toilettzellen 16 = 2 ∧ toilettzellen 30 = 2 ∧ toilettzellen 31 = 3 ∧ toilettzellen 0 = 0 := by decide

/-- **Gemeinsame Räume:** Teilen sich zwei Betriebe mit 8 und 10 Leuten den Pausenraum, muss er für 18 reichen. -/
theorem gemeinsamer_pausenraum : gemeinsamBemessen [8, 10] = 18 := by decide

/-- **Bereitschaft:** Einen eigenen Raum braucht es nur, wenn kein anderer benutzt werden darf und Gesundheit oder Sicherheit ihn erfordern. -/
theorem bereitschaftsraum_noetig :
    bereitschaftsraum .ja false .ja = .ja ∧ bereitschaftsraum .ja true .ja = .nein ∧ bereitschaftsraum .ja false .nein = .nein ∧ bereitschaftsraum .nein false .ja = .nein := by decide

/-- **Quartier und Baustelle:** Ein Quartier vom Arbeitgeber braucht eine Dusche, eine Werkswohnung fällt nicht darunter. Trinkwasser muss es auch auf jeder Baustelle geben. -/
theorem quartier_und_baustelle :
    quartierMitDusche true false = true ∧ quartierMitDusche true true = false ∧ quartierMitDusche false false = false ∧ aufBaustelle .trinkwasser .nein = .ja ∧ aufBaustelle .toilette .ja = .ja ∧ aufBaustelle .toilette .nein = .nein := by decide

end AustrianLawLean.ASchG.Sozialraeume

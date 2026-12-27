import AustrianLawLean.SPG.Behoerden

/-!
# Was darf ich verlangen, wenn die Polizei einschreitet? (§§ 30, 31 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 30 (`NOR12063332`) und § 31 (`NOR12063333`) in Kraft ab 1. Mai 1993.
Dazu die Richtlinien-Verordnung (RLV, Gesetzesnummer `10005857`): § 4 (`NOR12064329`), § 6 (`NOR12064331`), § 8 (`NOR12064333`) und § 9 (`NOR12064334`), alle in Kraft ab 1. Mai 1993.

* **Dienstnummer:** Auf Verlangen muss der Polizist sie nennen, in der Regel mit einer Karte. Seinen Namen muss er nicht sagen.
* **Grund:** Auf Verlangen muss die Polizei sagen, warum und wozu sie einschreitet.
* **Vertrauensperson:** Man darf jemanden beiziehen und eigene Tatsachen festhalten lassen.
* **Aufschub:** Solange das den Einsatz gefährden würde, darf die Polizei warten. Danach muss sie es nachholen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 30 und 31 SPG; die neuesten und die meistzitierten Rechtssätze gelesen.

* **VwGH Ra 2024/01/0035** (`ECLI:AT:VWGH:2025:RA2024010035.L06`): Der Vorbehalt »betrifft jedoch nur den Zeitpunkt, in welchem dem Verlangen entsprochen werden muss. Den Anspruch als solchen lässt sie unberührt.«
* **VwGH Ra 2024/01/0035** (`ECLI:AT:VWGH:2025:RA2024010035.L13`): Ob der Einsatz gefährdet wäre, beurteilen zuerst die Beamten; überprüft wird aus ihrer Sicht zum Zeitpunkt des Einschreitens.
* **VwGH Ra 2024/01/0035** (`ECLI:AT:VWGH:2025:RA2024010035.L12`): Es steht »nicht im Belieben der Organe des öffentlichen Sicherheitsdienstes, ohne Vorliegen besonderer Umstände« auf die Karte zu verzichten.
* **VwGH Ro 2021/01/0008** (`ECLI:AT:VWGH:2021:RO2021010008.J07`): Wird die Nummer anders bekannt gegeben, muss sie »ein Gutwilliger« ausreichend verstehen können.
* **VwGH Ra 2024/01/0035** (`ECLI:AT:VWGH:2025:RA2024010035.L03`): Die Beschwerde wegen verletzter Richtlinien ist »auch auf Amtshandlungen anwendbar, die nicht unter den Begriff der Sicherheitsverwaltung fallen«, wenn die Richtlinien-Verordnung sie erfasst.
* **VwGH Ra 2022/01/0226** (`ECLI:AT:VWGH:2022:RA2022010226.L02`): Kann sich die Polizei ohnehin auf eine gesetzliche Ermächtigung stützen, nimmt sie keine Freiwilligkeit in Anspruch.
* **VfGH B1128/02 ua** (Dokumentnummer `JFR_09968991_02B01128_01`): Wer vorbringt, nur wegen der Hautfarbe durchsucht worden zu sein, dessen Vorwurf muss geprüft werden. § 5 Abs 1 der Richtlinien-Verordnung verbietet, was »den Eindruck von Voreingenommenheit« erwecken kann.
* **VfGH B251/09** (Dokumentnummer `JFR_09889691_09B00251_01`), Telefonierverbot bei einer Verkehrskontrolle: Dass den Polizisten in einem Punkt geglaubt wurde und in einem anderen nicht, war »nicht nachvollziehbar« begründet.
* **VfGH G26/07 ua** (Dokumentnummer `JFR_09919379_07G00026_01`): Die Ermächtigung zur Richtlinien-Verordnung in § 31 ist verfassungsgemäß, wenn man sie einschränkend auslegt.
* **VfGH G533/2023 ua** (`ECLI:AT:VFGH:2024:G533.2023`): § 89 Abs 4 wurde aufgehoben, weil nicht immer die Landesverwaltungsgerichte über Beschwerden wegen verletzter Richtlinien entscheiden dürfen. Die Entscheidungen G193/2014 ua und G363/2020 betreffen ebenfalls nur das Verfahren nach § 89.

## Befunde

* **Auch bei der Verkehrskontrolle** (`spg_dienstnummer_verkehr`): § 30 SPG gilt dort nicht, weil die Verkehrskontrolle nicht zur Sicherheitsverwaltung gehört. Die Dienstnummer muss der Polizist trotzdem nennen, das folgt aus der Richtlinien-Verordnung.
* **Aufgeschoben ist nicht aufgehoben** (`spg_rechte`): Ist der Einsatz vorbei, muss die Polizei die Dienstnummer noch bekannt geben.
* **Nur auf Verlangen** (`spg_rechte`): Von sich aus muss sie nach § 30 weder die Dienstnummer noch den Anlass nennen. Den Zweck muss sie nach § 6 Abs 1 Z 2 RLV (`NOR12064331`) auch ohne Verlangen nennen, außer er ist offensichtlich oder das Nennen würde die Aufgabe gefährden.
* **Nach einer Stunde** (`spg_hinweis_vertrauensperson`): Gibt das Gesetz ein Recht auf eine Vertrauensperson, muss die Polizei bei Festnahme, Hausdurchsuchung und Durchsuchung nach § 40 Abs 4 SPG sofort darauf hinweisen. Sonst muss sie es, sobald die Amtshandlung voraussichtlich länger als eine Stunde dauert.

## Auslegung

* **Wer Betroffener ist:** § 30 schützt den, gegen den sich die Befugnis richtet. Ob ein Zuschauer dazugehört, sagt das Gesetz nicht; ist es unklar, antwortet das Modell `offen`.
* **Beschwerde:** Wird ein Recht nach § 30 verletzt, gibt es die Beschwerde nach § 88 Abs 2 SPG an das Landesverwaltungsgericht (`SPG.Beschwerde`), bei einer Richtlinie die Aufsichtsbeschwerde nach § 89. Dass danach ein Gericht entscheidet, sieht § 89 seit 1. September 2025 nicht mehr vor (`SPG.Richtlinienbeschwerde`).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert 10005792/p30/abs2/satz2: Rechte in einem Verwaltungsverfahren bleiben daneben bestehen.
* @nicht-modelliert 10005792/p31/abs1, 10005792/p31/abs2, 10005792/p31/abs3: Auftrag an das Innenministerium und Inhalt der Richtlinien-Verordnung.
* @nicht-modelliert 10005857/p4, 10005857/p9/abs1/satz3, 10005857/p9/abs3: Freiwillige Mitwirkung, Dienstnummer aus anderen Anlässen und Auskunft durch den Kommandanten.
* @nicht-modelliert 10005857/p6: Umgang mit Betroffenen. Rechte auf Verlangen mitteilen, Zweck nennen, Regeln für Befragung und Vernehmung.
* @nicht-modelliert 10005857/p8/abs2, 10005857/p8/abs3: Verständigung durch die Behörde und Beiziehung eines eigenen Arztes.
* Die übrigen Paragraphen der Richtlinien-Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31 SPG, §§ 8, 9 RLV, VwGH Ra 2024/01/0035, Ro 2021/01/0008, Ra 2022/01/0226 | `spg_rechte`, `spg_dienstnummer_verkehr`, `spg_dienstnummer_richtlinie_weiter`, `spg_dienstnummer_form`, `spg_hinweis_vertrauensperson`

namespace AustrianLawLean.SPG.RechteBetroffener

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Behoerden (Sachgebiet)

inductive Recht where
  /-- Anlass und Zweck des Einschreitens erfahren. -/
  | grundErfahren
  | dienstnummerErfahren
  | vertrauenspersonBeiziehen
  /-- Wichtige Tatsachen vorbringen und verlangen, dass sie festgestellt werden. -/
  | tatsachenVorbringen
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Z 1 und 2: Muss man das ausdrücklich verlangen? -/
def Recht.nurAufVerlangen : Recht → Bool
  | .grundErfahren | .dienstnummerErfahren => true
  | .vertrauenspersonBeiziehen | .tatsachenVorbringen => false

structure Amtshandlung where
  gebiet : Sachgebiet
  /-- Die Person ist von der Ausübung einer Befugnis betroffen. -/
  betroffen : Wertung
  /-- Sie verlangt es. -/
  verlangt : Bool
  /-- Der Einsatz wäre dadurch jetzt gefährdet. -/
  gefaehrdetEinsatz : Wertung
  deriving DecidableEq, Repr

/-- § 30: Muss die Polizei das Recht jetzt gewähren?
    * @key 10005792/p30/abs1/satz1
    * @key 10005792/p30/abs1/z1
    * @key 10005792/p30/abs1/z2
    * @key 10005792/p30/abs1/z3
    * @key 10005792/p30/abs1/z4
    * @key 10005792/p30/abs2/satz1 -/
def Amtshandlung.recht (a : Amtshandlung) (r : Recht) : Wertung :=
  und (ofBool (a.gebiet.sicherheitsverwaltung && (!r.nurAufVerlangen || a.verlangt))) (und a.betroffen (nicht a.gefaehrdetEinsatz))

/-- § 9 Abs 1 RLV: Muss der Polizist die Dienstnummer jetzt nennen? Das gilt in jedem Gebiet, auch bei der Verkehrskontrolle.
    * @key 10005857/p9/abs1/satz1
    * @key 10005857/p9/abs1/satz2 -/
def Amtshandlung.dienstnummerNachRichtlinie (a : Amtshandlung) : Wertung := und (ofBool a.verlangt) (und a.betroffen (nicht a.gefaehrdetEinsatz))

/-- Wie der Polizist seine Dienstnummer bekannt gibt. -/
inductive Form where
  /-- Karte mit Dienstnummer, Dienststelle und deren Telefonnummer. -/
  | karte
  /-- Anders, etwa mündlich. `angemessen`: nach Art und Zweck der Amtshandlung. `verstaendlich`: Der Betroffene kann die Nummer sofort ausreichend zur Kenntnis nehmen. -/
  | anders (angemessen verstaendlich : Wertung)
  /-- Nur der Name, ohne Dienstnummer. -/
  | nurName
  deriving DecidableEq, Repr

/-- § 9 Abs 2 RLV, VwGH Ra 2024/01/0035: Genügt diese Form? Den Namen kann der Polizist freiwillig dazusagen; er ersetzt die Nummer nicht.
    * @key 10005857/p9/abs2 -/
def Form.genuegt : Form → Wertung
  | .karte => ja
  | .anders angemessen verstaendlich => und angemessen verstaendlich
  | .nurName => nein

/-- Anlass, bei dem die Polizei auf das Recht hinweisen muss, eine Vertrauensperson oder einen Rechtsbeistand zu verständigen oder beizuziehen. -/
inductive Anlass where
  | festnahme
  | hausdurchsuchung
  /-- Durchsuchung eines Menschen nach § 40 Abs 4 SPG. -/
  | koerperdurchsuchung
  /-- Eine andere Amtshandlung. `erwarteteMinuten`: wie lange sie voraussichtlich dauert. -/
  | andere (erwarteteMinuten : Nat)
  deriving DecidableEq, Repr

/-- § 8 Abs 1 RLV: Muss die Polizei auf dieses Recht hinweisen? `rechtBesteht`: Ein Gesetz gibt es dem Betroffenen.
    * @key 10005857/p8/abs1 -/
def mussHinweisen (rechtBesteht : Wertung) (a : Anlass) : Wertung := und rechtBesteht (match a with
  | .festnahme | .hausdurchsuchung | .koerperdurchsuchung => ja
  | .andere minuten => ofBool (decide (60 < minuten)))

/-- Befund: Dienstnummer und Grund gibt es auf Verlangen, Vertrauensperson und Vorbringen auch ohne. Während der Gefährdung nicht, danach schon. -/
theorem spg_rechte :
    let a : Amtshandlung := ⟨.sicherheitspolizei, ja, true, nein⟩
    a.recht .dienstnummerErfahren = ja ∧ a.recht .grundErfahren = ja ∧ { a with verlangt := false }.recht .dienstnummerErfahren = nein ∧
    { a with verlangt := false }.recht .grundErfahren = nein ∧ { a with verlangt := false }.recht .vertrauenspersonBeiziehen = ja ∧
    { a with verlangt := false }.recht .tatsachenVorbringen = ja ∧ { a with gefaehrdetEinsatz := ja }.recht .dienstnummerErfahren = nein ∧
    { a with gefaehrdetEinsatz := offen }.recht .vertrauenspersonBeiziehen = offen ∧ { a with betroffen := nein }.recht .grundErfahren = nein ∧
    { a with betroffen := offen }.recht .grundErfahren = offen := by
  decide

/-- Befund: Bei der Verkehrskontrolle gilt § 30 nicht, die Dienstnummer gibt es trotzdem auf Verlangen. -/
theorem spg_dienstnummer_verkehr :
    let a : Amtshandlung := ⟨.strassenpolizei, ja, true, nein⟩
    a.recht .dienstnummerErfahren = nein ∧ a.dienstnummerNachRichtlinie = ja ∧ { a with verlangt := false }.dienstnummerNachRichtlinie = nein ∧
    { a with gefaehrdetEinsatz := ja }.dienstnummerNachRichtlinie = nein ∧ { a with betroffen := nein }.dienstnummerNachRichtlinie = nein := by
  decide

/-- Wo § 30 die Dienstnummer verlangt, verlangt sie auch die Richtlinien-Verordnung. -/
theorem spg_dienstnummer_richtlinie_weiter (a : Amtshandlung) (h : a.recht .dienstnummerErfahren = ja) : a.dienstnummerNachRichtlinie = ja := by
  obtain ⟨g, b, v, e⟩ := a
  cases g <;> cases b <;> cases v <;> cases e <;> first | rfl | (revert h; decide)

/-- Die Karte genügt immer, mündlich nur, wenn es angemessen und verständlich ist, der Name allein nie. -/
theorem spg_dienstnummer_form :
    Form.karte.genuegt = ja ∧ (Form.anders ja ja).genuegt = ja ∧ (Form.anders nein ja).genuegt = nein ∧ (Form.anders ja nein).genuegt = nein ∧ Form.nurName.genuegt = nein := by
  decide

/-- Befund: Hinweis sofort bei Festnahme, Hausdurchsuchung und Durchsuchung nach § 40 Abs 4, sonst erst, wenn mehr als eine Stunde zu erwarten ist. -/
theorem spg_hinweis_vertrauensperson :
    mussHinweisen ja .festnahme = ja ∧ mussHinweisen ja .hausdurchsuchung = ja ∧ mussHinweisen ja .koerperdurchsuchung = ja ∧ mussHinweisen ja (.andere 60) = nein ∧
    mussHinweisen ja (.andere 61) = ja ∧ mussHinweisen nein .festnahme = nein := by
  decide

end AustrianLawLean.SPG.RechteBetroffener

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Ehrenzeichengesetz: Widerruf und Aberkennung (§§ 4a, 4b, 4d)

Keine Rechtsauskunft. Siehe README.

Fassung: § 4a (`LST40032458`), § 4b (`LST40032461`), § 4d (`LST40032463`), Gesetzesnummer `20000223` (Landesrecht Steiermark).
Wortlaut aus dem RIS, Stand 2026-12-30. §§ 4a bis 4d gelten in dieser Fassung seit 29. März 2024 (LGBl. Nr. 37/2024, § 6 Abs 4);
§ 4a ist seit 1. Juni 2008 in Kraft (§ 6 Abs 1, LGBl. Nr. 47/2008). Die früheren Fassungen sind nicht geprüft: Für Urteile, deren
Rechtskraft vor dem 29. März 2024 liegt, geben die Funktionen `offen`, und die Geldstrafe vor diesem Tag `none`.

Modelliert: der Widerruf von Gesetzes wegen nach § 4a Abs 1 (vier Ausloeser, Rechtskraft durch ein inländisches Gericht),
die Aberkennung nach § 4b Abs 1 Z 1 (ausländisches Urteil, Wertung der Grundsätze der EMRK), die Aberkennung nach § 4b Abs 1
Z 2 (Rolle und Beteiligung als Wertungen) und die Geldstrafe nach § 4d (bis 220 Euro).

Nicht modelliert: § 4a Abs 2 und § 4b Abs 3 (schriftliche Aufforderung zur Rückstellung, ein Verwaltungsakt ohne Rechenregel),
§ 4b Abs 2 (Anhörung und Sachverständigengutachten), § 4b Abs 4 (Feststellung und Veröffentlichung nach dem Tod),
§ 4c (Datenverarbeitung und Löschung der Strafregisterauskünfte), § 4 (Besitz und Rückgabe), § 1 bis § 3 (Verleihung
und Stufen; die Verleihung liegt bei der Landesregierung, Wertungen wie „besondere Leistungen“ sind nicht gerechnet),
§ 2a bis § 2b (Ehrenzeichen für Wissenschaft, Forschung und Kunst) und Anlage 1 (Beschreibung und Tragen der Dekorationen: Katalog).

## Lesarten (nicht im Wortlaut entschieden)

* **Ein Ausloeser reicht, der Schlussteil gilt für alle vier.** Der Gesetzestext nennt die Punkte 1 bis 4 mit „oder“ und setzt
  einen gemeinsamen Schlussteil dahinter: die Verurteilung und ihre Rechtsfolge gelten für jeden Punkt. Die Funktion `ausloeser`
  verlangt also einen Punkt, nicht alle.
* **Freiheitsstrafe: „nicht bedingt nachgesehen“ gilt nur für die sechs Monate.** Die Ein-Jahres-Grenze nennt keine Bedingung.
  Die Funktion `z1Erfuellt` nimmt deshalb eine über ein Jahr hinausgehende Strafe auch dann, wenn sie bedingt nachgesehen wurde.
  Teilbedingte Strafen (unbedingter Teil nicht eingegeben) zwischen sechs und zwölf Monaten geben `offen`.
* **Dauer in Monaten und Tagen.** Über sechs Monate heißt: mehr als sechs volle Monate, oder genau sechs Monate und ein Tag
  oder mehr (Lesart: Kalendermonate, angefangene Tage zählen). `laengerAls` ist die einzige Stelle, die das entscheidet.
* **Mehrere Delikte.** Das Gesetz sagt „wegen einer oder mehrerer … Handlungen“. Für Punkt 1 genügt ein Delikt, das mit Vorsatz
  begangen wurde und von Amts wegen zu verfolgen ist. Sind nur einige der Delikte so, ist die Antwort `offen`, weil nicht feststeht,
  ob die Strafe auf sie zurückgeht.
* **§ 4b Abs 1 Z 1 übernimmt den Maßstab des § 4a.** „Im Sinne des § 4a Abs 1“ liest die Funktion als dieselben Ausloeser für ein
  ausländisches Urteil. Dass die Tat in Österreich strafbar wäre, ist eine eigene Wertung (`inOesterreichStrafbar`), die mit der
  EMRK-Wertung verknüpft wird.
* **Gericht und Rechtskraft.** „Durch ein inländisches Gericht“ ist eine Eingabe; eine ausländische Verurteilung kommt nur über § 4b.

## Annahmen

* Alle Angaben zur Verurteilung (inländisch, rechtskräftig, Delikte, Strafe) sind Pflichtfelder. Eine Vorgabe gibt es nicht.
* Die Strafdauer kommt aus dem Urteil, nicht aus einer späteren Herabsetzung oder Tilgung.
* Die verurteilte Person ist nach diesem Landesgesetz ausgezeichnet, und die Verurteilung liegt nach der Verleihung.
* Nicht gerechnet: die Tatbestände des § 4d (Tragen, Nichtzurückstellen, Herstellen) und seine Subsidiarität.

## Geltungsbeginn

Fassung ab 29. März 2024 (LGBl. Nr. 37/2024). Vor diesem Tag geben `widerruf`, `aberkennungAuslaendisch` und
`geldstrafeZulaessigAm` `offen` bzw. `none`.

## Rechtsprechung

Keine Entscheidung im RIS gefunden: Die Suche nach dem Titel „Ehrenzeichen des Landes Steiermark“ ergab keinen Rechtssatz
(Vwgh, Lvwg, Vfgh; Abruf 2026-12-30). Die Lesarten oben sind daher nicht gerichtlich bestätigt.

## Befunde

* Der Widerruf nach § 4a Abs 1 ist eine Rechtsfolge kraft Gesetzes: Ein inländisches Urteil mit einem Ausloeser macht das Ehrenzeichen
  unwirksam, ohne dass die Landesregierung entscheidet (`stmkEhrenzG_einzelner_ausloeser_reicht`).
* Der Höchstbetrag der Geldstrafe nach § 4d ist 220 Euro (22 000 Cent). Die Subsidiaritätsklausel und der Verfall werden nicht
  gerechnet.

## Stand der Suche

Für diese Vorschriften ist keine Materialie gelesen worden. Ob ein früherer Wortlaut des § 4a andere Ausloeser nannte, ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4a, 4b Abs 1, 4d Ehrenzeichengesetz Stmk | `stmkEhrenzG_einzelner_ausloeser_reicht`, `stmkEhrenzG_grenze_sechs_monate`

namespace AustrianLawLean.StmkEhrenzG.Ehrenzeichen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung der §§ 4a bis 4d (LGBl. Nr. 37/2024, Kundmachung 29. März 2024, § 6 Abs 4). -/
def fassungBeginn : Datum := ⟨2024, 3, 29⟩

/-- Gilt die Fassung von 2024 am Tag `stichtag`?

Nicht gerechnet:
@nicht-modelliert p4a/abs2: Aufforderung zur Rückstellung, Verwaltungshandeln ohne Rechenregel.
@nicht-modelliert p4b/abs2: Anhörung und Gutachten, Verfahren.
@nicht-modelliert p4b/abs3: Aufforderung nach Aberkennung, Verwaltungshandeln.
@nicht-modelliert p4b/abs4: Feststellung und Veröffentlichung nach dem Tod, Verfahren.
@nicht-modelliert p4d/t1/satz2: Verfall, eine Rechtsfolge ohne Zahl. -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Der Vollzug einer Freiheitsstrafe: ganz unbedingt, ganz bedingt nachgesehen oder teils bedingt (der unbedingte Teil ist nicht
    eingegeben). -/
inductive Vollzug where
  | unbedingt
  | bedingt
  | teilbedingt
  deriving DecidableEq, Repr

/-- Eine verhängte Freiheitsstrafe (§ 4a Abs 1 Z 1). `monate` und `tage` sind die volle Dauer. -/
structure Freiheitsstrafe where
  /-- Volle Monate. -/
  monate : Nat
  /-- Zusätzliche Tage. -/
  tage : Nat
  /-- Vollzug: unbedingt, bedingt oder teilbedingt. -/
  vollzug : Vollzug
  deriving Repr

/-- Ist die Dauer länger als `n` Monate? Lesart: mehr als `n` volle Monate, oder genau `n` Monate und mindestens ein Tag.
    @key p4a/abs1 -/
def laengerAls (monate tage n : Nat) : Bool :=
  decide (n < monate) || (monate == n && decide (0 < tage))

/-- Die Gruppen der strafbaren Handlungen, die § 4a Abs 1 nennt. -/
inductive Deliktsgruppe where
  /-- §§ 75 bis 95 StGB (Leib und Leben), Punkt 2. -/
  | leibUndLeben
  /-- §§ 99 bis 110 StGB (Freiheit), Punkt 2. -/
  | freiheit
  /-- §§ 201 bis 220b StGB (sexuelle Integrität und Selbstbestimmung), Punkt 2. -/
  | sexualitaet
  /-- §§ 242 bis 258 StGB (Republik und ihre Organe), Punkt 3. -/
  | republik
  /-- Verbotsgesetz 1947, Punkt 4. -/
  | verbotsgesetz
  /-- Andere strafbare Handlungen (nur für Punkt 1 mit Vorsatz und von Amts wegen). -/
  | andere
  deriving DecidableEq, Repr

/-- Eine strafbare Handlung, wegen der verurteilt wurde. -/
structure Delikt where
  /-- Gruppe der Handlung. -/
  gruppe : Deliktsgruppe
  /-- Mit Vorsatz begangen. -/
  vorsatz : Bool
  /-- Von Amts wegen zu verfolgen. -/
  vonAmtsWegen : Bool
  deriving Repr

/-- Eine rechtskräftige Verurteilung, wie sie § 4a Abs 1 und § 4b Abs 1 als Ausloeser anspricht. -/
structure Verurteilung where
  /-- Durch ein inländisches Gericht (§ 4a Abs 1). -/
  inlaendisch : Bool
  /-- Rechtskräftig. -/
  rechtskraeftig : Bool
  /-- Tag der Rechtskraft; maßgeblich für die Fassung. -/
  rechtskraftAm : Datum
  /-- Die verhängte Freiheitsstrafe, falls eine verhängt wurde. -/
  freiheitsstrafe : Option Freiheitsstrafe
  /-- Die strafbaren Handlungen, derentwegen verurteilt wurde. -/
  delikte : List Delikt
  deriving Repr

/-- § 4a Abs 1 Z 1: Freiheitsstrafe, die über sechs Monate unbedingt oder über ein Jahr (bedingt oder unbedingt) dauert,
    wegen mindestens eines Delikts mit Vorsatz und von Amts wegen. Lesart: siehe Kopf. @key p4a/abs1 -/
def z1Erfuellt (v : Verurteilung) : Bool :=
  match v.freiheitsstrafe with
  | none => false
  | some f =>
    v.delikte.any (fun d => d.vorsatz && d.vonAmtsWegen) &&
      ((f.vollzug == .unbedingt && laengerAls f.monate f.tage 6) || laengerAls f.monate f.tage 12)

/-- Die Freiheitsstrafe nach § 4a Abs 1 Z 1 allein, mit den Grenzen der Lesarten: Liegt eine Delikt-Mischung vor (nur ein Teil
    der Delikte ist mit Vorsatz und von Amts wegen zu verfolgen), oder ist die Strafe teilbedingt und liegt zwischen sechs und
    zwölf Monaten, ist die Antwort `offen`, weil der Text nicht entscheidet. `@key p4a/abs1 -/
def widerrufAusFreiheit (v : Verurteilung) : Wertung :=
  match v.freiheitsstrafe with
  | none => .nein
  | some f =>
    let qualifiziert := fun (d : Delikt) => d.vorsatz && d.vonAmtsWegen
    if !((f.vollzug != .bedingt && laengerAls f.monate f.tage 6) || laengerAls f.monate f.tage 12) then .nein
    else if v.delikte.any qualifiziert && !v.delikte.all qualifiziert then .offen
    else if f.vollzug == .teilbedingt && laengerAls f.monate f.tage 6 && !laengerAls f.monate f.tage 12 then .offen
    else if z1Erfuellt v then .ja else .nein

/-- § 4a Abs 1 Z 2 bis 4: ein Delikt gegen Leib und Leben, Freiheit oder sexuelle Integrität (mit Vorsatz), gegen die Republik
    (mit Vorsatz) oder ein Delikt nach dem Verbotsgesetz 1947. @key p4a/abs1 -/
def z234Erfuellt (v : Verurteilung) : Bool :=
  v.delikte.any (fun d =>
    (d.vorsatz && (d.gruppe == .leibUndLeben || d.gruppe == .freiheit
      || d.gruppe == .sexualitaet || d.gruppe == .republik))
    || d.gruppe == .verbotsgesetz)

/-- Die Ausloeser des § 4a Abs 1 (Z 1 bis 4), ohne Gericht und Rechtskraft (ob Z 1 bei gemischten Delikten greift, siehe
    `widerrufAusFreiheit`). -/
def ausloeser (v : Verurteilung) : Bool :=
  z1Erfuellt v || z234Erfuellt v

/-- § 4a Abs 1: Widerruf von Gesetzes wegen, wenn ein inländisches Gericht rechtskräftig verurteilt. Ohne Inland oder ohne
    Rechtskraft ist die Antwort `nein` (dieser Weg ist nicht gegeben); vor der Fassung von 2024 ist sie `offen`.
    @key p4a/abs1 -/
def widerruf (v : Verurteilung) : Wertung :=
  if !inFassung v.rechtskraftAm then .offen
  else if !v.inlaendisch || !v.rechtskraeftig then .nein
  else if z234Erfuellt v then .ja
  else widerrufAusFreiheit v

/-- § 4b Abs 1 Z 1: Aberkennung nach einem ausländischen oder internationalen Urteil, das „die Grundsätze der Europäischen
    Menschenrechtskonvention oder vergleichbare Grundsätze beachtet“ (Wertung `emrkGericht`), wegen Handlungen, die „auch in
    Österreich gerichtlich strafbar wären“ (Wertung `inOesterreichStrafbar`) und im Sinne des § 4a Abs 1 sind. Die Verknüpfung ist
    „und“. Ohne ausländisches Urteil oder ohne Ausloeser `nein`;
    wo Z 1 offen ist, bleibt es offen. Vor der Fassung von 2024 `offen`. @key p4b/abs1 -/
def aberkennungAuslaendisch (v : Verurteilung) (emrkGericht inOesterreichStrafbar : Wertung) : Wertung :=
  if !inFassung v.rechtskraftAm then .offen
  else if v.inlaendisch || !v.rechtskraeftig then .nein
  else Wertung.und (if z234Erfuellt v then .ja else widerrufAusFreiheit v) (Wertung.und emrkGericht inOesterreichStrafbar)

/-- § 4b Abs 1 Z 2: führende Rolle in der NSDAP oder einer anderen Organisation und aktive Beteiligung an nationalsozialistischen
    Verbrechen gegen die Menschlichkeit. Beide Merkmale müssen zutreffen: die Verknüpfung ist „und“. @key p4b/abs1 -/
def aberkennungNs (fuehrendeRolle aktiveBeteiligung : Wertung) : Wertung :=
  Wertung.und fuehrendeRolle aktiveBeteiligung

/-- § 4d: Die Geldstrafe für das unbefugte Tragen, das Nichtzurückstellen oder das unbefugte Herstellen beträgt höchstens
    220 Euro, in Cent: 22 000. Nur diese Obergrenze wird gerechnet. Die Klausel „sofern die Tat nicht nach anderen Bestimmungen
    mit strengerer Strafe bedroht ist“ ist nicht geprüft; ob sie greift, ist offen. Die Funktion gibt `none` vor der Fassung von
    2024 (dort sind Betrag und Datum nicht geprüft). @key p4d/t1/satz1 -/
def geldstrafeZulaessigAm (stichtag : Datum) (betragCent : Nat) : Option Bool :=
  if inFassung stichtag then some (decide (betragCent ≤ 22000)) else none

/-! ## Beispiele und Sätze -/

/-- Muster: ein inländisches Urteil über sieben Monate, unbedingt, wegen eines vorsätzlichen Offizialdelikts. -/
def beispielSiebenMonate : Verurteilung :=
  { inlaendisch := true, rechtskraeftig := true, rechtskraftAm := ⟨2025, 1, 10⟩,
    freiheitsstrafe := some { monate := 7, tage := 0, vollzug := .unbedingt },
    delikte := [{ gruppe := .andere, vorsatz := true, vonAmtsWegen := true }] }

/-- Derselbe Fall, aber sieben Monate bedingt nachgesehen: Die Sechs-Monats-Grenze gilt nur für die unbedingte Strafe. -/
def beispielSiebenMonateBedingt : Verurteilung :=
  { beispielSiebenMonate with
    freiheitsstrafe := some { monate := 7, tage := 0, vollzug := .bedingt } }

/-- Dasselbe mit 13 Monaten bedingt: über ein Jahr (Lesart, siehe Kopf). -/
def beispielDreizehnBedingt : Verurteilung :=
  { beispielSiebenMonate with
    freiheitsstrafe := some { monate := 13, tage := 0, vollzug := .bedingt } }

example : widerruf beispielSiebenMonate = .ja ∧ widerruf beispielSiebenMonateBedingt = .nein
    ∧ widerruf beispielDreizehnBedingt = .ja := ⟨rfl, rfl, rfl⟩

/-- Teilbedingt, zwölf Monate: die unbedingte Strafe ist nicht eingegeben, also `offen`. -/
example : widerruf { beispielSiebenMonate with freiheitsstrafe := some { monate := 12, tage := 0, vollzug := .teilbedingt } }
    = .offen := rfl

/-- Gemischte Delikte: nur ein Teil ist mit Vorsatz und von Amts wegen zu verfolgen, also `offen`. -/
example : widerruf { beispielSiebenMonate with delikte := [{ gruppe := .andere, vorsatz := true, vonAmtsWegen := true },
    { gruppe := .andere, vorsatz := false, vonAmtsWegen := false }] } = .offen := rfl

/-- Genau sechs Monate unbedingt reichen nicht; sechs Monate und ein Tag schon. -/
example : laengerAls 6 0 6 = false ∧ laengerAls 6 1 6 = true := by decide

/-- Der Schlussteil: ein einzelner Ausloeser reicht. Ein Delikt gegen Leib und Leben mit Vorsatz löst den Widerruf aus, auch ohne
    Freiheitsstrafe. -/
def beispielNurLeibUndLeben : Verurteilung :=
  { inlaendisch := true, rechtskraeftig := true, rechtskraftAm := ⟨2025, 1, 10⟩, freiheitsstrafe := none, delikte := [{ gruppe := Deliktsgruppe.leibUndLeben, vorsatz := true, vonAmtsWegen := false }] }

example : widerruf beispielNurLeibUndLeben = .ja := rfl

/-- Satz: Ein einzelner Ausloeser nach Z 2 bis 4 reicht. Ist ein inländisches, rechtskräftiges Urteil in der Fassung von 2024
    mit einem solchen Delikt gegeben, ist der Widerruf `ja`; eine Freiheitsstrafe ist dafür nicht nötig. -/
theorem stmkEhrenzG_einzelner_ausloeser_reicht (v : Verurteilung) (hf : inFassung v.rechtskraftAm = true)
    (hi : v.inlaendisch = true) (hr : v.rechtskraeftig = true) (hz : z234Erfuellt v = true) :
    widerruf v = .ja := by
  simp [widerruf, hf, hi, hr, hz]

/-- Satz: Sechs Monate sind die Grenze für die unbedingte Strafe; die Grenze ist nicht erreicht, wenn die Strafe genau sechs
    Monate dauert. -/
theorem stmkEhrenzG_grenze_sechs_monate :
    laengerAls 6 0 6 = false ∧ laengerAls 6 1 6 = true := by
  decide

/-- Ein Urteil vor der Fassung von 2024 wird nicht mit dieser Fassung beurteilt: `offen`. -/
example : widerruf { beispielSiebenMonate with rechtskraftAm := ⟨2024, 3, 28⟩ } = .offen := rfl

/-- Ein ausländisches Urteil (nicht inländisch) geht über § 4b; für den Widerruf nach § 4a ist es `nein`. -/
example : widerruf { beispielSiebenMonate with inlaendisch := false } = .nein := rfl

/-- Aberkennung nach ausländischem Urteil: Die EMRK-Wertung entscheidet. -/
example : aberkennungAuslaendisch { beispielSiebenMonate with inlaendisch := false } .ja .ja = .ja ∧
    aberkennungAuslaendisch { beispielSiebenMonate with inlaendisch := false } .ja .offen = .offen := ⟨rfl, rfl⟩

/-- Die NS-Aberkennung braucht beide Merkmale. -/
example : aberkennungNs .ja .offen = .offen ∧ aberkennungNs .nein .ja = .nein := ⟨rfl, rfl⟩

/-- Geldstrafe bis 220 Euro: 22 000 Cent sind noch zulässig, 22 001 nicht; vor dem 29. März 2024 gibt es keine Antwort. -/
example : geldstrafeZulaessigAm ⟨2025, 1, 1⟩ 22000 = some true ∧
    geldstrafeZulaessigAm ⟨2025, 1, 1⟩ 22001 = some false ∧
    geldstrafeZulaessigAm ⟨2024, 3, 28⟩ 22000 = none := by decide +kernel

end AustrianLawLean.StmkEhrenzG.Ehrenzeichen

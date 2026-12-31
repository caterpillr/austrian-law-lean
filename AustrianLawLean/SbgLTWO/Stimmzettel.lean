import AustrianLawLean.SbgLTWO.Wahlvorschlag

/-!
# Salzburger Landtagswahlordnung 1998: Stimmzettel, Vorzugsstimmen und was nach der Wahl kommt (§§ 71 bis 100)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht am 31. Dezember 2026 (Gesetzesnummer `10001107`), CC BY 4.0, und die ab 1. Jänner 2027 geltende
Fassung nach LGBl. Nr. 142/2026. Dokumentnummern: § 58 `LSB40026622`, § 71 `LSB40026633`, § 72 `LSB40026634`, § 73
`LSB40026636`, § 74 `LSB40026637`, § 95 `LSB40026658`, § 96 `LSB40026659`, § 98 `LSB40026660`, § 100 `LSB40026661`.

Zitate (wörtlich, Fassung bis 2026):
* **§ 71 Satz 1:** „Der amtliche Stimmzettel ist gültig ausgefüllt, wenn aus ihm eindeutig zu erkennen ist, welche Partei der Wähler wählen wollte.“
* **§ 72 Abs 5:** „Die Bezeichnung eines Bewerbers durch den Wähler gilt als nicht beigesetzt, wenn mehrere Bewerber einer Landes- oder Bezirksparteiliste bezeichnet wurden oder wenn der bezeichnete Bewerber der Parteiliste einer anderen als der vom Wähler gewählten Partei angehört.“
* **§ 74 Abs 2 Satz 1:** „Leere Wahlkuverts zählen als ungültige Stimmzettel.“
* **§ 88 Abs 3 Satz 1:** „Die zu vergebenden Mandate werden zunächst der Reihe nach jenen Bewerbern zugewiesen, die mindestens so viele Vorzugsstimmen erzielt haben, wie die Wahlzahl im betreffenden Wahlbezirk beträgt.“
* **§ 100 Abs 2:** „Der Verlust des Mandates tritt ein, sobald der Verfassungsgerichtshof einen dieser Fälle feststellt und die Ungültigkeit der Wahl oder den Mandatsverlust ausgesprochen hat (Art. 141 B-VG).“

## Befunde

* **Beschriftetes Wahlkuvert** (`kuvert`): Bei der Briefwahl ist die Stimmabgabe schon bis 2026 nichtig (§ 54a Abs 4). Im
  Wahllokal ordnet § 74 Abs 2 bis 2026 nur für leere Kuverts die Ungültigkeit an; erst ab 2027 zählt auch ein abgesehen vom
  Aufdruck beschriftetes Kuvert als ungültiger Stimmzettel (`beschriftet_ab_2027`).

## Geltungsbeginn

Dokumentnummern dazu: § 88 `LSB40026652`, § 113 `LSB40027532`.

Modelliert ist die ab 1. Dezember 2022 geltende Fassung (LGBl. Nr. 98/2022, § 113 Abs 5: „treten mit dem auf die Kundmachung
dieses Gesetzes folgenden Monatsersten in Kraft“) und die ab 1. Jänner 2027 geltende (§ 113 Abs 7, LGBl. Nr. 142/2026, ohne
Übergangsbestimmung). Die Bewertung von Stimmzettel, Kuvert und Einspruch liefert für frühere Tage keine Antwort (`abGeltungsbeginn`); die Regeln ohne Datum (Vorzugsstimmen, Zuweisung, Doppelwahl, Mandatsverlust) gelten nur für diesen Zeitraum. Fristen aus dem Frühjahr 2020 liegen vor diesem Zeitraum.

## Annahmen (Lesarten)

(1) § 71: Ein Zeichen, das weder Kreuz noch Anstreichen ist, wird an der Wertung `zeichenEindeutig` gemessen. (2) Feststehende
Ungültigkeitsgründe des § 74 Abs 1 Z 1 bis 7 gehen der offenen Wertung vor. (3) § 73 Abs 3: Verschieden sind nur zwei
verschiedene bezeichnete Personen; ein Zettel ohne Eintragung widerspricht nicht. (4) § 74 Abs 2 in der Fassung 2027:
„beschriftete Wahlkuverts“ zählen ungültig, auch wenn ein gültiger Stimmzettel darin liegt. (5) Ein Aufdruck nach § 58 Abs 1
(Fassung 2027) ist keine Beschriftung.

## Mutmaßlicher Verweisfehler ab 2027

§ 98 Abs 2 verweist für die Reihenfolge der Ersatzgewählten auf „§ 88 Abs. 5“. LGBl. Nr. 142/2026 ändert in § 98 Abs 2
nur Bezeichnungen; § 88 hat ab 2027 keine Absätze mehr, die Reihung steht in § 91b Abs 4. Das Modell (`ersatz`) nimmt für
beide Fassungen die Reihenfolge der Liste.

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes (VwGH, Landesverwaltungsgerichte, VfGH; 31. 12. 2026) fand keinen Rechtssatz zu
diesen Bestimmungen.

## Nicht modelliert

Äußere Gestaltung des Stimmzettels (§ 68), Strafen nach § 70, Ermittlung der Stimmen durch die Wahlbehörden (§§ 76 bis 84),
das zweite Ermittlungsverfahren (§ 93), Ergänzung erschöpfter Vorschläge im Einzelnen (§ 99), mehrere auf einem Zettel
ohne Parteizeichen bezeichnete Personen (`Bewerberzeichen` kennt nur eine), das Beschriftungsverbot für das Kuvert (§ 58 Abs 2)
als eigene Pflicht.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert p58/abs1: Beschaffenheit der Wahlkuverts (ab 2027 mit Aufdruck auf der Lasche)
@nicht-modelliert p72/abs2/satz1: Ort der Eintragung auf der Landesliste
@nicht-modelliert p72/abs2/satz2-3: Eindeutigkeit der Eintragung; die bezeichnete Person ist Eingabe
@nicht-modelliert p72/abs3-4: Weg und Form der Bezeichnung einer Bezirksperson; die Person ist Eingabe
@nicht-modelliert p74/abs3: Worte, Bemerkungen und Beilagen schaden nicht; `bewertung` hat dafür keine Eingabe
@nicht-modelliert p88/abs1-2: Zuweisung auf Grund der Summen; die Summen der Vorzugsstimmen sind Eingabe
@nicht-modelliert p98/abs1/satz1-2: wer Ersatzgewählter ist und vorübergehend Ausscheiden
@nicht-modelliert p98/abs1/satz4-6: Wirkung der Rückkehr auf die Ersatzperson
@nicht-modelliert p98/abs2/satz1: Zuständigkeit der Landeswahlbehörde
@nicht-modelliert p98/abs2/satz4: Verbleiben auf dem bisherigen Mandat ohne Erklärung
@nicht-modelliert p98/abs2/satz6-7: Verbleiben auf dem Mandat und Verlautbarung
@nicht-modelliert p98/abs3-4: Ablehnung und Streichung von Ersatzgewählten
-/

-- Modultabelle: §§ 71 bis 74, 88, 95, 96, 100 Salzburger Landtagswahlordnung 1998 (gültige Stimme, Vorzugsstimmen, Einspruch, Mandatsverlust) | `beschriftet_ab_2027`, `ohne_vorzugsstimmen_listenreihenfolge`

namespace AustrianLawLean.SbgLTWO.Stimmzettel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgLTWO.Verzeichnis

/-! ## Der einzelne Stimmzettel -/

/-- Was am Stimmzettel an Bewerberbezeichnungen steht, soweit keine Partei angezeichnet ist. -/
inductive Bewerberzeichen where
  | keines
  /-- Eine Person der Partei dieser Spalte bzw. auf der veröffentlichten Landesparteiliste. -/
  | passend (partei : Nat)
  /-- § 74 Abs 1 Z 6: nur eine Person, die nicht zur Partei der Spalte gehört. -/
  | fremdeSpalte
  /-- § 74 Abs 1 Z 7: nur ein Eintrag im Landeslistenfeld, der dort nicht veröffentlicht ist. -/
  | nichtVeroeffentlicht
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einem Stimmzettel. -/
structure Zettel where
  amtlich : Bool
  /-- § 74 Abs 1 Z 2: abgerissen, sodass die gewollte Parteiliste nicht mehr eindeutig hervorgeht. -/
  abgerissenUnklar : Bool
  /-- Angezeichnete Parteien (Listennummern). -/
  parteien : List Nat
  bewerber : Bewerberzeichen
  /-- § 74 Abs 1 Z 5: angezeichnet ist eine Liste mit Nummer, aber ohne Parteibezeichnung. -/
  listeOhneBezeichnung : Bool
  /-- §§ 71 und 74 Abs 1 Z 8: Geht aus dem Zeichen eindeutig hervor, welche Partei gewählt werden sollte? -/
  zeichenEindeutig : Wertung

/-- Die acht Gründe des § 74 Abs 1. -/
inductive Grund where
  | nichtAmtlich
  | abgerissen
  | nichtsBezeichnet
  | mehrereParteien
  | nurListennummer
  | fremderBewerber
  | nichtVeroeffentlicht
  | nichtEindeutig
  deriving DecidableEq, Repr

inductive Ergebnis where
  | gueltig (partei : Nat)
  | ungueltig (gruende : List Grund)
  | offen
  deriving DecidableEq, Repr

/-- Die gewollte Partei: die angezeichnete, sonst die der bezeichneten Person (§ 71 letzter Satz). -/
def gemeint (z : Zettel) : Option Nat :=
  match z.parteien with
  | p :: _ => some p
  | [] => match z.bewerber with
    | .passend p => some p
    | _ => none

/-- § 74 Abs 1 Z 1 bis 7: die Gründe, die allein aus den Tatsachen folgen. -/
def feststehendeGruende (z : Zettel) : List Grund :=
  (if z.amtlich then [] else [.nichtAmtlich]) ++
  (if z.abgerissenUnklar then [.abgerissen] else []) ++
  (if z.parteien.isEmpty && z.bewerber == .keines then [.nichtsBezeichnet] else []) ++
  (if z.parteien.any (fun p => z.parteien.head? != some p) then [.mehrereParteien] else []) ++
  (if z.listeOhneBezeichnung then [.nurListennummer] else []) ++
  (if z.parteien.isEmpty && z.bewerber == .fremdeSpalte then [.fremderBewerber] else []) ++
  (if z.parteien.isEmpty && z.bewerber == .nichtVeroeffentlicht then [.nichtVeroeffentlicht] else [])

/-- §§ 71 und 74 Abs 1: gültig, ungültig oder (bei unklarem Zeichen) offen.

@key p71/t1, p74/abs1 -/
def bewertung (wahltag : Datum) (z : Zettel) : Ergebnis :=
  if !abGeltungsbeginn wahltag then .offen else
  match feststehendeGruende z, gemeint z with
  | [], some p =>
    match z.zeichenEindeutig with
    | .ja => .gueltig p
    | .nein => .ungueltig [.nichtEindeutig]
    | .offen => .offen
  | [], none => .ungueltig [.nichtsBezeichnet]
  | g, _ => .ungueltig g

/-- Ein nicht amtlicher Stimmzettel ist nie gültig. -/
theorem nicht_amtlich_nie_gueltig (z : Zettel) (h : z.amtlich = false) (wahltag : Datum) (p : Nat) : bewertung wahltag z ≠ .gueltig p := by
  have : ∃ g gs, feststehendeGruende z = g :: gs := by
    simp [feststehendeGruende, h]
  obtain ⟨g, gs, hg⟩ := this
  unfold bewertung
  split <;> simp [hg]

/-- Muster: ein Kreuz bei Partei 2. -/
def musterZettel : Zettel :=
  { amtlich := true, abgerissenUnklar := false, parteien := [2], bewerber := .keines, listeOhneBezeichnung := false,
    zeichenEindeutig := .ja }

example : bewertung ⟨2027, 4, 11⟩ musterZettel = .gueltig 2 := by decide +kernel
example : bewertung ⟨2022, 11, 30⟩ musterZettel = .offen := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [2, 2] } = .gueltig 2 := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [2, 3] } = .ungueltig [.mehrereParteien] := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [] } = .ungueltig [.nichtsBezeichnet] := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [], bewerber := .passend 4 } = .gueltig 4 := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [], bewerber := .fremdeSpalte } =
    .ungueltig [.fremderBewerber] := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [], bewerber := .nichtVeroeffentlicht } =
    .ungueltig [.nichtVeroeffentlicht] := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with zeichenEindeutig := .offen } = .offen := by decide +kernel
example : bewertung ⟨2027, 4, 11⟩ { musterZettel with zeichenEindeutig := .nein } = .ungueltig [.nichtEindeutig] := by decide +kernel
/-- Zerrissen und nur eine Listennummer, das Zeichen unklar. -/
def musterZerrissen : Zettel :=
  { musterZettel with abgerissenUnklar := true, listeOhneBezeichnung := true, zeichenEindeutig := .offen }

example : bewertung ⟨2027, 4, 11⟩ musterZerrissen = .ungueltig [.abgerissen, .nurListennummer] := by decide +kernel

/-! ## Vorzugsstimmen -/

/-- Eine bezeichnete Person: Kennung und Partei. -/
structure Bezeichnung where
  person : Nat
  partei : Nat
  deriving DecidableEq, Repr

/-- § 72 Abs 5: Welche Vorzugsstimme zählt je Liste (Landes- oder Bezirksparteiliste)? Bezeichnungen aus Listen anderer
Parteien gelten als nicht beigesetzt; von den übrigen zählt nur, wenn genau eine Person bezeichnet ist. Angewandt auf die
Eintragungen aller Stimmzettel eines Kuverts zugleich, ist das auch § 73 Abs 3 (verschiedene Eintragungen gelten als nicht
beigesetzt).

@key p72/abs1, p72/abs5, p73/abs3 -/
def vorzug (gewaehlt : Nat) (l : List Bezeichnung) : Option Nat :=
  match l.filter (fun c => c.partei == gewaehlt) with
  | [] => none
  | b :: rest => if rest.all (fun c => c.person == b.person) then some b.person else none

/-- Eine Vorzugsstimme zählt nie für eine Person einer anderen Partei als der gewählten. -/
theorem vorzug_nie_fremd (gewaehlt : Nat) (l : List Bezeichnung) (h : ∀ b ∈ l, b.partei ≠ gewaehlt) :
    vorzug gewaehlt l = none := by
  have hf : l.filter (fun c => c.partei == gewaehlt) = [] := by
    rw [List.filter_eq_nil_iff]
    intro b hb
    simpa using h b hb
  simp [vorzug, hf]

example : vorzug 2 [⟨7, 2⟩] = some 7 ∧ vorzug 2 [⟨7, 2⟩, ⟨7, 2⟩] = some 7 ∧ vorzug 2 [⟨7, 2⟩, ⟨8, 2⟩] = none ∧
    vorzug 2 [⟨7, 3⟩] = none ∧ vorzug 2 [] = none := by decide +kernel
/-- Die fremde Bezeichnung entfällt, die eigene bleibt. -/
example : vorzug 2 [⟨8, 3⟩, ⟨7, 2⟩] = some 7 := by decide +kernel
/-- § 73 Abs 3: zwei Stimmzettel mit verschiedenen Personen derselben Liste. -/
example : vorzug 2 ([⟨7, 2⟩] ++ [⟨8, 2⟩]) = none ∧ vorzug 2 ([⟨7, 2⟩] ++ []) = some 7 := by decide +kernel

/-! ## Mehrere Stimmzettel und das Kuvert -/

/-- Die Parteien der gültigen Zettel. -/
def gueltigeParteien (l : List Ergebnis) : List Nat :=
  l.filterMap fun
    | .gueltig p => some p
    | _ => none

/-- § 73 Abs 1 und § 74 Abs 2 Satz 2: Was zählt ein Kuvert mit mehreren amtlichen Stimmzetteln? Lautet kein Paar gültiger
Zettel auf verschiedene Parteien und ist kein Zettel offen, zählt die eine Partei; zwei Parteien ergeben eine ungültige
Stimme.

@key p73/abs1, p73/abs2, p74/abs2/satz2 -/
def mehrere (l : List Ergebnis) : Ergebnis :=
  match gueltigeParteien l with
  | p :: ps =>
    if ps.any (fun q => q != p) then .ungueltig [.mehrereParteien]
    else if l.contains .offen then .offen
    else .gueltig p
  | [] => if l.contains .offen then .offen else .ungueltig []

example : mehrere [.gueltig 2, .gueltig 2] = .gueltig 2 ∧ mehrere [.gueltig 2, .ungueltig [.nichtsBezeichnet]] = .gueltig 2 ∧
    mehrere [.gueltig 2, .gueltig 3] = .ungueltig [.mehrereParteien] ∧
    mehrere [.gueltig 2, .ungueltig [.mehrereParteien]] = .gueltig 2 ∧
    mehrere [.gueltig 2, .offen] = .offen ∧ mehrere [.gueltig 2, .gueltig 3, .offen] = .ungueltig [.mehrereParteien] ∧
    mehrere [.ungueltig [.nichtsBezeichnet]] = .ungueltig [] := by decide +kernel

/-- Zählung eines Wahlkuverts. -/
inductive Kuvertfolge where
  | ungueltigeStimme
  /-- Nach den Stimmzetteln darin (§§ 73 und 74). -/
  | nachStimmzetteln
  /-- § 54a Abs 4: Die Briefwahlstimme ist nichtig und wird nicht einbezogen. -/
  | briefwahlNichtig
  /-- Vor der modellierten Fassung. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Wie ein Wahlkuvert zählt. Bei der Briefwahl (`briefwahl`) macht die Beschriftung die Stimmabgabe in beiden Fassungen
nichtig (§ 54a Abs 4). Sonst gilt § 74 Abs 2 Satz 1: leer (bis 2026), leer oder beschriftet (ab 2027). `beschriftet` meint
abgesehen vom Aufdruck nach § 58 Abs 1.

@key p74/abs2/satz1 -/
def kuvert (tag : Datum) (briefwahl leer beschriftet : Bool) : Kuvertfolge :=
  if !abGeltungsbeginn tag then .nichtErfasst
  else if briefwahl && beschriftet then .briefwahlNichtig
  else if leer || (neu tag && beschriftet) then .ungueltigeStimme else .nachStimmzetteln

/-- Im Wahllokal zählt ein beschriftetes, nicht leeres Kuvert ab 2027 als ungültig, davor nennt § 74 Abs 2 es nicht. -/
theorem beschriftet_ab_2027 :
    kuvert ⟨2027, 3, 1⟩ false false true = .ungueltigeStimme ∧
    kuvert ⟨2026, 12, 31⟩ false false true = .nachStimmzetteln := by
  decide +kernel

/-- Bei der Briefwahl ist das beschriftete Kuvert auch vor 2027 nichtig. -/
example : kuvert ⟨2026, 3, 1⟩ true false true = .briefwahlNichtig ∧
    kuvert ⟨2027, 3, 1⟩ true false true = .briefwahlNichtig := by decide +kernel

example : kuvert ⟨2026, 1, 1⟩ false true false = .ungueltigeStimme ∧
    kuvert ⟨2027, 1, 1⟩ false false false = .nachStimmzetteln := by
  decide +kernel

/-! ## Zuweisung der Mandate nach Vorzugsstimmen (§ 88, ab 2027 § 91b) -/

/-- Eine Person der Parteiliste mit ihrer Zahl an Vorzugsstimmen. -/
structure Kandidatur where
  person : Nat
  stimmen : Nat
  deriving DecidableEq, Repr

/-- Einfügen absteigend nach Stimmen; bei Gleichstand bleibt die Listenreihenfolge (§ 88 Abs 3 letzter Satz). -/
def einfuegen (k : Kandidatur) : List Kandidatur → List Kandidatur
  | [] => [k]
  | x :: xs => if x.stimmen ≤ k.stimmen then k :: x :: xs else x :: einfuegen k xs

def nachStimmen : List Kandidatur → List Kandidatur
  | [] => []
  | k :: rest => einfuegen k (nachStimmen rest)

/-- Die nach Abs 3 unmittelbar Gewählten: mindestens Wahlzahl viele Vorzugsstimmen. -/
def direkt (mandate wahlzahl : Nat) (liste : List Kandidatur) : List Kandidatur :=
  (nachStimmen (liste.filter fun k => decide (wahlzahl ≤ k.stimmen))).take mandate

/-- § 88 Abs 3 und 4: zuerst nach Vorzugsstimmen, der Rest in Listenreihenfolge. Vorausgesetzt ist, dass jede Person nur einmal in der Liste steht.

@key p88/abs3, p88/abs4 -/
def zuweisung (mandate wahlzahl : Nat) (liste : List Kandidatur) : List Kandidatur :=
  let d := direkt mandate wahlzahl liste
  d ++ (liste.filter fun k => !d.contains k).take (mandate - d.length)

/-- § 88 Abs 5: die übrigen sind Ersatzgewählte in der Reihenfolge der Liste.

@key p88/abs5, p98/abs2/satz2 -/
def ersatz (mandate wahlzahl : Nat) (liste : List Kandidatur) : List Kandidatur :=
  liste.filter fun k => !(zuweisung mandate wahlzahl liste).contains k

/-- Erreicht niemand die Wahlzahl, werden die Mandate in der Reihenfolge der Liste vergeben. -/
theorem ohne_vorzugsstimmen_listenreihenfolge (mandate wahlzahl : Nat) (liste : List Kandidatur)
    (h : ∀ k ∈ liste, k.stimmen < wahlzahl) : zuweisung mandate wahlzahl liste = liste.take mandate := by
  have hf : (liste.filter fun k => decide (wahlzahl ≤ k.stimmen)) = [] := by
    rw [List.filter_eq_nil_iff]
    intro k hk
    have := h k hk
    simp
    omega
  have hd : direkt mandate wahlzahl liste = [] := by simp [direkt, hf, nachStimmen]
  have ha : (liste.filter fun k => !([] : List Kandidatur).contains k) = liste :=
    List.filter_eq_self.mpr (by simp)
  simp only [zuweisung, hd, ha, List.nil_append, List.length_nil, Nat.sub_zero]

/-- Muster: vier Personen, die zweite und die vierte über der Wahlzahl 100. -/
def musterListe : List Kandidatur := [⟨1, 10⟩, ⟨2, 120⟩, ⟨3, 0⟩, ⟨4, 150⟩]

example : (zuweisung 3 100 musterListe).map (·.person) = [4, 2, 1] ∧ (ersatz 3 100 musterListe).map (·.person) = [3] ∧
    (zuweisung 1 100 musterListe).map (·.person) = [4] ∧
    (zuweisung 2 100 [⟨1, 100⟩, ⟨2, 100⟩]).map (·.person) = [1, 2] ∧
    (zuweisung 1 100 [⟨1, 99⟩, ⟨2, 100⟩]).map (·.person) = [2] ∧
    (zuweisung 9 100 musterListe).length = 4 := by decide +kernel

/-! ## Doppelt gewählt, Einspruch, Mandatsverlust -/

/-- § 95: Welches Mandat erhält eine mehrfach gewählte Person? -/
inductive Doppelwahl where
  | nachErklaerung
  | bezirksmandat
  /-- Zustellungsbevollmächtigter Vertreter erklärt binnen drei Tagen. -/
  | parteiErklaert
  deriving DecidableEq, Repr

def doppelwahl (erklaertBinnenEinerWoche : Bool) (mehrereBezirksvorschlaege : Bool) : Doppelwahl :=
  if erklaertBinnenEinerWoche then .nachErklaerung
  else if mehrereBezirksvorschlaege then .parteiErklaert
  else .bezirksmandat

example : doppelwahl true true = .nachErklaerung ∧ doppelwahl false false = .bezirksmandat ∧
    doppelwahl false true = .parteiErklaert := by decide +kernel

/-- § 95 Satz 1 und 2: letzter Tag, an dem sich eine mehrfach gewählte Person entscheidet, eine Woche nach der letzten Verlautbarung.

@key p95/t1/satz1-2 -/
def doppelwahlErklaerungBis (verlautbarung : Datum) : Datum := tageNach verlautbarung 7

/-- § 95 Satz 3: letzter Tag für die Erklärung der Partei, drei Tage nach Ablauf der Woche (Lesart des Fristbeginns).

@key p95/t1/satz3 -/
def doppelwahlParteiBis (verlautbarung : Datum) : Datum := tageNach (doppelwahlErklaerungBis verlautbarung) 3

/-- § 98 Abs 2 Satz 3 und 5: letzter Tag, an dem sich eine schon gewählte Ersatzperson nach der Aufforderung erklärt.

@key p98/abs2/satz3, p98/abs2/satz5 -/
def ersatzErklaerungBis (aufforderung : Datum) : Datum := tageNach aufforderung 8

/-- § 96 Abs 1: letzter Tag für den Einspruch, eine Woche nach der Verlautbarung. -/
def einspruchBis (verlautbarung : Datum) : Datum := tageNach verlautbarung 7

structure Einspruch where
  vomVertreter : Bool
  schriftlich : Bool
  verlautbart : Datum
  eingelangt : Datum
  begruendet : Wertung
  /-- Aus den Schriftstücken ergibt sich die Unrichtigkeit der Ermittlung. -/
  unrichtig : Wertung

inductive Einspruchsfolge where
  | unzulaessig
  /-- § 96 Abs 2 Satz 2: ohne Begründung kann ohne Prüfung abgewiesen werden. -/
  | darfOhnePruefungAbgewiesenWerden
  | richtigstellen
  | abweisen
  | offen
  deriving DecidableEq, Repr

/-- § 96 Abs 1 bis 4. Ein Einlangen vor der Verlautbarung ist unmöglich: `offen`.

@key p96/abs1-4 -/
def einspruch (e : Einspruch) : Einspruchsfolge :=
  if !abGeltungsbeginn e.verlautbart || Datum.lt e.eingelangt e.verlautbart then .offen
  else if !(e.vomVertreter && e.schriftlich && Datum.le e.eingelangt (einspruchBis e.verlautbart)) then .unzulaessig
  else match e.begruendet with
    | .nein => .darfOhnePruefungAbgewiesenWerden
    | .offen => .offen
    | .ja => match e.unrichtig with
      | .ja => .richtigstellen
      | .nein => .abweisen
      | .offen => .offen

/-- Ein verspäteter Einspruch führt nie zur Richtigstellung. -/
theorem verspaetet_nie_richtigstellen (e : Einspruch) (h : Datum.le e.eingelangt (einspruchBis e.verlautbart) = false)
    (he : abGeltungsbeginn e.verlautbart = true) (hv : Datum.lt e.eingelangt e.verlautbart = false) : einspruch e = .unzulaessig := by
  simp [einspruch, h, he, hv]

/-- Muster: Verlautbarung am 12. April 2027, Einspruch am 19. April. -/
def musterEinspruch : Einspruch :=
  { vomVertreter := true, schriftlich := true, verlautbart := ⟨2027, 4, 12⟩, eingelangt := ⟨2027, 4, 19⟩,
    begruendet := .ja, unrichtig := .ja }

example : einspruch musterEinspruch = .richtigstellen := by decide +kernel
example : einspruch { musterEinspruch with eingelangt := ⟨2027, 4, 11⟩ } = .offen ∧
    einspruch { musterEinspruch with eingelangt := ⟨2027, 4, 12⟩ } = .richtigstellen := by decide +kernel
example : doppelwahlErklaerungBis ⟨2027, 4, 12⟩ = ⟨2027, 4, 19⟩ ∧ doppelwahlParteiBis ⟨2027, 4, 12⟩ = ⟨2027, 4, 22⟩ ∧
    ersatzErklaerungBis ⟨2027, 5, 3⟩ = ⟨2027, 5, 11⟩ := by decide +kernel
example : einspruch { musterEinspruch with eingelangt := ⟨2027, 4, 20⟩ } = .unzulaessig := by decide +kernel
example : einspruch { musterEinspruch with begruendet := .nein } = .darfOhnePruefungAbgewiesenWerden := by
  decide +kernel
example : einspruch { musterEinspruch with unrichtig := .nein } = .abweisen ∧
    einspruch { musterEinspruch with unrichtig := .offen } = .offen := by decide +kernel

/-- § 100 Abs 1 lit a bis d. -/
inductive Verlustgrund where
  | wahlUngueltig
  | waehlbarkeitVerloren
  | angelobungVerweigert
  /-- Ununterbrochen drei Monate ungerechtfertigt ferngeblieben. -/
  | ferngeblieben
  deriving DecidableEq, Repr

/-- § 100 Abs 1 lit d: Ist das ununterbrochene, ungerechtfertigte Fernbleiben vom `seit` an am Tag `bis` drei Monate lang? Lesart: Erreicht sind die drei
Monate ab dem Tag `seit` plus drei Monate, davor nicht. `none`, wenn `bis` vor `seit` liegt.

@key p100/abs1 -/
def ferngebliebenDreiMonate (seit bis' : Datum) : Option Bool :=
  if Datum.lt bis' seit then none else some (Datum.le (seit.plusMonate 3) bis')

example : ferngebliebenDreiMonate ⟨2027, 1, 15⟩ ⟨2027, 4, 14⟩ = some false ∧ ferngebliebenDreiMonate ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some true ∧
    ferngebliebenDreiMonate ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = none := by decide +kernel

/-- § 58 Abs 2 Satz 2: Höchststrafe in Cent für das Beschriften eines Wahlkuverts und Höchstmaß der Ersatzfreiheitsstrafe in Tagen.

@key p58/abs2 -/
def kuvertStrafeMaxCent : Nat := 50000

def kuvertErsatzMaxTage : Nat := 7

/-- § 100 Abs 2: Das Mandat geht erst mit dem Ausspruch des Verfassungsgerichtshofs verloren.

@key p100/abs2 -/
def mandatVerloren (grund : Option Verlustgrund) (vfghAusgesprochen : Bool) : Bool :=
  grund.isSome && vfghAusgesprochen

/-- Ohne Ausspruch des Verfassungsgerichtshofs verliert niemand das Mandat, was auch immer vorliegt. -/
theorem ohne_vfgh_kein_verlust (grund : Option Verlustgrund) : mandatVerloren grund false = false := by
  simp [mandatVerloren]

example : mandatVerloren (some .ferngeblieben) true = true ∧ mandatVerloren none true = false := by decide +kernel

/-- § 98 Abs 1: Wer das Mandat wegen der Wahl in die Landesregierung zurückgelegt hat, erhält es nach dem Ausscheiden wieder,
wenn nicht binnen acht Tagen verzichtet wird.

@key p98/abs1/satz3 -/
def mandatKehrtZurueck (ausLandesregierungAusgeschieden verzichtetBinnenAchtTagen : Bool) : Bool :=
  ausLandesregierungAusgeschieden && !verzichtetBinnenAchtTagen

example : mandatKehrtZurueck true false = true ∧ mandatKehrtZurueck true true = false ∧
    mandatKehrtZurueck false false = false := by decide +kernel

example : ferngebliebenDreiMonate ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = some false ∧ kuvertStrafeMaxCent = 50000 ∧ kuvertErsatzMaxTage = 7 := by
  decide +kernel

end AustrianLawLean.SbgLTWO.Stimmzettel

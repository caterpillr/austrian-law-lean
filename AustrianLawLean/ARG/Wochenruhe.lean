/-!
# Wochenendruhe, Wochenruhe und Ersatzruhe (§§ 3, 4, 6 ARG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Arbeitsruhegesetz (ARG) § 3 (`NOR40090346`), § 4
(`NOR12099991`), § 6 (`NOR12099993`), CC BY 4.0.

Zitate:
* **§ 3 Abs 1 ARG:** „Der Arbeitnehmer hat in jeder Kalenderwoche Anspruch auf eine ununterbrochene
  Ruhezeit von 36 Stunden, in die der Sonntag zu fallen hat (Wochenendruhe). Während dieser Zeit darf der
  Arbeitnehmer nur beschäftigt werden, wenn dies auf Grund der §§ 2 Abs. 2, 10 bis 18 zulässig ist.“
* **§ 3 Abs 2 ARG:** „Die Wochenendruhe hat für alle Arbeitnehmer spätestens Samstag um 13 Uhr, für
  Arbeitnehmer, die mit unbedingt notwendigen Abschluß-, Reinigungs-, Instandhaltungs- oder
  Instandsetzungsarbeiten beschäftigt sind, spätestens Samstag um 15 Uhr zu beginnen.“
* **§ 3 Abs 2a ARG:** „Bei nicht durchlaufender mehrschichtiger Arbeitsweise hat die Wochenendruhe
  spätestens Samstag um 24 Uhr zu beginnen.“
* **§ 3 Abs 4 ARG:** „Wird in Verbindung mit Feiertagen eingearbeitet und die ausfallende Arbeitszeit auf
  die Werktage der die Ausfallstage einschließenden Wochen verteilt (§ 4 Abs. 2 und 3 des
  Arbeitszeitgesetzes, BGBl. Nr. 461/1969), so kann der Beginn der Wochenendruhe im Einarbeitungszeitraum
  bis spätestens Samstag 18 Uhr aufgeschoben werden.“
* **§ 4 ARG:** „Der Arbeitnehmer, der nach der für ihn geltenden Arbeitszeiteinteilung während der Zeit der
  Wochenendruhe beschäftigt wird, hat in jeder Kalenderwoche an Stelle der Wochenendruhe Anspruch auf eine
  ununterbrochene Ruhezeit von 36 Stunden (Wochenruhe). Die Wochenruhe hat einen ganzen Wochentag
  einzuschließen.“
* **§ 6 Abs 1 ARG:** „Der Arbeitnehmer, der während seiner wöchentlichen Ruhezeit (§ 2 Abs. 1 Z 3)
  beschäftigt wird, hat in der folgenden Arbeitswoche Anspruch auf Ersatzruhe, die auf seine
  Wochenarbeitszeit anzurechnen ist. Die Ersatzruhe ist im Ausmaß der während der wöchentlichen Ruhezeit
  geleisteten Arbeit zu gewähren, die innerhalb von 36 Stunden vor dem Arbeitsbeginn in der nächsten
  Arbeitswoche erbracht wurde.“
* **§ 6 Abs 3 ARG:** „Wird ein Arbeitnehmer während der Ersatzruhe gemäß Abs. 1 beschäftigt, so ist diese
  Ersatzruhe im entsprechenden Ausmaß zu einer anderen, einvernehmlich festgesetzten Zeit nachzuholen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 3 ARG (5 Treffer am 4. 12. 2026).
* **OGH RS0052343** (`ECLI:AT:OGH0002:1991:RS0052343`, 9ObA164/91): »Die Wochenendruhe hat mindestens
  sechsunddreißig Stunden zu dauern und den ganzen Sonntag zu umfassen. Wenn die Wochenendruhe (gemäß § 3
  Abs 2 ARG) mit dem gesetzlich spätesten Zeitpunkt am Samstag um dreizehn Uhr beginnt, wäre ein
  Arbeitsbeginn in der folgenden Arbeitswoche bereits am Montag um ein Uhr nachts zulässig. […] Die
  gesetzliche Dauer der Wochenendruhe ist jedoch als Mindestausmaß anzusehen, das nicht unterschritten, aber
  selbstverständlich überschritten werden darf. Die Wochenendruhe endet mit der Arbeitsaufnahme in der
  folgenden Arbeitswoche.« Das Modell folgt dem: ganzer Sonntag, 36 Stunden als Mindestmaß.
* **OGH RS0117622** (`ECLI:AT:OGH0002:2003:RS0117622`, 8ObA15/03v): Wöchentliche Ruhezeiten können nur für
  die Mindestruhezeit einer Kalenderwoche angerechnet werden, auch wenn sie in andere Kalenderwochen
  hineinragen (nicht modelliert: Das Modell zählt die Ruhezeit ab dem Beginn am Samstag).

## Befunde

* **Das Fenster für den Beginn (`beginn_fenster_allgemein`):** Mit genau 36 Stunden Ruhe muss die
  Wochenendruhe bei Betrieben ohne Sonderregel zwischen Samstag 12 und 13 Uhr beginnen: nicht später als
  13 Uhr (§ 3 Abs 2), nicht früher als 12 Uhr, weil sie sonst den ganzen Sonntag nicht erfasst und die 36
  Stunden bis Montag 0 Uhr reichen müssen. Jede in Ordnung befindliche Wochenendruhe reicht mindestens bis Montag 0
  Uhr (`wochenendruhe_reicht_bis_montag`).
* **Spätester Beginn je Betriebsart (`spaetester_beginn_reihenfolge`):** Samstag 13 Uhr (allgemein), 15 Uhr
  (Abschluss-, Reinigungs-, Instandhaltungsarbeiten), 18 Uhr (Einarbeitung), 24 Uhr (nicht durchlaufend
  mehrschichtig).
* **Wochenruhe statt Wochenendruhe (`ruheart_wochenruhe`):** Wer nach der Arbeitszeiteinteilung in der
  Wochenendruhe arbeitet, hat statt dieser 36 Stunden Wochenruhe mit einem ganzen Wochentag; 36 Stunden
  ohne ganzen Wochentag genügen nicht.
* **Ersatzruhe (`ersatzruhe_hoechstens_arbeit`, `ersatzruhe_nur_im_fenster`):** Die Ersatzruhe ist nie
  länger als die in der wöchentlichen Ruhezeit geleistete Arbeit; Arbeit, die mehr als 36 Stunden vor dem
  nächsten Arbeitsbeginn lag, zählt nicht.

**Annahmen:** Zeiten in Minuten ab Samstag 0 Uhr (Sonntag 0 Uhr ist Minute 1 440, Montag 0 Uhr Minute 2 880).
Arbeit in der Ruhezeit ist als Liste von Zeitabschnitten (Beginn, Ende) gegeben; der nächste Arbeitsbeginn
ebenfalls in Minuten. Das Modell geht von einer Standardwoche mit Sonntag als Ruhetag aus; „ganzer Sonntag“
nach RS0052343.

## Nicht modelliert

* Die durchlaufende mehrschichtige Arbeitsweise (§ 3 Abs 3), die Arbeit während der Ersatzruhe (§ 6 Abs 2 und 4)
  und die Lage der Ersatzruhe (§ 6 Abs 5) rechnet `ARG.SchichtUndErsatzruhe5`, die Ausnahmen (§§ 2 Abs 2, 10 bis 18
  ARG) `ARG.SonntagsarbeitGruende10`. Hier fehlt außerdem die Wochenruhe im Einzelnen (Lage des ganzen
  Wochentags).
* Das Zusammenspiel mit der täglichen Ruhezeit nach § 12 AZG (`AZG.Ruhezeiten`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6 ARG, OGH RS0052343 | `beginn_fenster_allgemein`, `wochenendruhe_reicht_bis_montag`, `ersatzruhe_hoechstens_arbeit`

namespace AustrianLawLean.ARG.Wochenruhe

/-- Betriebsart für den spätesten Beginn der Wochenendruhe (§ 3 ARG). -/
inductive Betrieb where
  /-- Alle Arbeitnehmer: Samstag 13 Uhr (Abs 2 Satz 1 Halbsatz 1). -/
  | allgemein
  /-- Unbedingt notwendige Abschluss-, Reinigungs-, Instandhaltungs- oder Instandsetzungsarbeiten:
      Samstag 15 Uhr (Abs 2). -/
  | abschlussReinigung
  /-- Nicht durchlaufende mehrschichtige Arbeitsweise: Samstag 24 Uhr (Abs 2a). -/
  | nichtDurchlaufendMehrschichtig
  /-- Einarbeitung in Verbindung mit Feiertagen: Samstag 18 Uhr (Abs 4). -/
  | einarbeitung
  deriving DecidableEq, Repr

/-- Spätester Beginn der Wochenendruhe in Minuten ab Samstag 0 Uhr (§ 3 Abs 2, 2a, 4 ARG).
    @key 10008541/p3/abs2
    @key 10008541/p3/abs2a
    @key 10008541/p3/abs4 -/
def spaetesterBeginn : Betrieb → Nat
  | .allgemein => 13 * 60
  | .abschlussReinigung => 15 * 60
  | .nichtDurchlaufendMehrschichtig => 24 * 60
  | .einarbeitung => 18 * 60

/-- Beginn des Sonntags und Ende des Sonntags (Montag 0 Uhr) in Minuten ab Samstag 0 Uhr. -/
def sonntagEnde : Nat := 48 * 60

/-- § 3 Abs 1 und 2 mit OGH RS0052343: Eine Wochenendruhe, die in Minute `beginn` (ab Samstag 0 Uhr) anfängt
    und `dauer` Minuten währt, ist in Ordnung, wenn sie rechtzeitig beginnt, mindestens 36 Stunden dauert und
    den ganzen Sonntag erfasst (bis mindestens Montag 0 Uhr reicht).
    @key 10008541/p3/abs1/satz1 -/
def wochenendruheOk (b : Betrieb) (beginn dauer : Nat) : Bool :=
  decide (beginn ≤ spaetesterBeginn b) && decide (36 * 60 ≤ dauer) && decide (sonntagEnde ≤ beginn + dauer)

/-- Welche Ruhe dem Arbeitnehmer zusteht (§§ 3, 4 ARG). -/
inductive Ruheart where
  /-- § 3: Wochenendruhe von 36 Stunden mit dem Sonntag. -/
  | wochenendruhe
  /-- § 4: Wochenruhe von 36 Stunden mit einem ganzen Wochentag. -/
  | wochenruhe
  deriving DecidableEq, Repr

/-- § 4 Satz 1: Wer nach der Arbeitszeiteinteilung während der Wochenendruhe beschäftigt wird, hat statt
    der Wochenendruhe die Wochenruhe.
    @key 10008541/p4/t1/satz1 -/
def ruheart (beschaeftigtInWochenendruhe : Bool) : Ruheart :=
  if beschaeftigtInWochenendruhe then .wochenruhe else .wochenendruhe

/-- § 4 Satz 1 und 2: Eine Wochenruhe ist in Ordnung, wenn sie mindestens 36 Stunden dauert und einen ganzen
    Wochentag einschließt.
    @key 10008541/p4/t1/satz2 -/
def wochenruheOk (dauer : Nat) (ganzerWochentag : Bool) : Bool :=
  decide (36 * 60 ≤ dauer) && ganzerWochentag

/-- Ein Arbeitsabschnitt in der wöchentlichen Ruhezeit: (Beginn, Ende) in Minuten. -/
abbrev Abschnitt := Nat × Nat

/-- § 6 Abs 1 Satz 2: Der Teil eines Arbeitsabschnitts, der innerhalb von 36 Stunden vor dem Arbeitsbeginn
    `naechsterBeginn` in der nächsten Arbeitswoche liegt (Minuten). -/
def imFenster (naechsterBeginn : Nat) (a : Abschnitt) : Nat :=
  min a.2 naechsterBeginn - max a.1 (naechsterBeginn - 36 * 60)

/-- Summe einer Liste natürlicher Zahlen. -/
def summe : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe xs

/-- § 6 Abs 1: Ausmaß der Ersatzruhe in Minuten: die in der wöchentlichen Ruhezeit geleistete Arbeit, die
    innerhalb von 36 Stunden vor dem nächsten Arbeitsbeginn erbracht wurde.
    @key 10008541/p6/abs1/satz1
    @key 10008541/p6/abs1/satz2 -/
def ersatzruheMinuten (naechsterBeginn : Nat) (arbeit : List Abschnitt) : Nat :=
  summe (arbeit.map (imFenster naechsterBeginn))

/-- § 6 Abs 1 Satz 1: Die Ersatzruhe ist auf die Wochenarbeitszeit anzurechnen: Von der Wochenarbeitszeit der folgenden Arbeitswoche bleibt nur
    der Rest zu leisten (Minuten).
    @key 10008541/p6/abs1/satz1 -/
def restArbeitszeit (wochenarbeitszeit ersatzruhe : Nat) : Nat := wochenarbeitszeit - ersatzruhe

/-- Gesamte Arbeit in der wöchentlichen Ruhezeit in Minuten. -/
def arbeitInRuhe (arbeit : List Abschnitt) : Nat := summe (arbeit.map (fun a => a.2 - a.1))

/-- § 6 Abs 3: Wird der Arbeitnehmer während der Ersatzruhe beschäftigt (`arbeitInErsatzruhe` Minuten), ist
    die Ersatzruhe im entsprechenden Ausmaß nachzuholen, höchstens im Ausmaß der Ersatzruhe.
    @key 10008541/p6/abs3 -/
def nachzuholen (ersatzruhe arbeitInErsatzruhe : Nat) : Nat := min ersatzruhe arbeitInErsatzruhe

/-! ### Beispiele -/

/-- Beispiele zu § 3 Abs 1 und 2: Beginn Samstag 13 Uhr (Minute 780) mit 36 Stunden ist in Ordnung (endet
    Montag 1 Uhr, RS0052343); Samstag 14 Uhr zu spät; Samstag 11 Uhr mit 36 Stunden erfasst den Sonntag nicht
    (endet Sonntag 23 Uhr); Samstag 14 Uhr gilt für Abschlussarbeiten (15 Uhr); Samstag 12 Uhr mit 35 Stunden
    zu kurz. -/
example :
    wochenendruheOk .allgemein 780 2160 = true ∧
    wochenendruheOk .allgemein 840 2160 = false ∧
    wochenendruheOk .allgemein 660 2160 = false ∧
    wochenendruheOk .abschlussReinigung 840 2160 = true ∧
    wochenendruheOk .allgemein 720 2100 = false ∧
    wochenendruheOk .nichtDurchlaufendMehrschichtig 1440 1440 = false ∧
    wochenendruheOk .nichtDurchlaufendMehrschichtig 1440 2160 = true := by
  decide

/-- Beispiele zu § 4: statt der Wochenendruhe die Wochenruhe; 36 Stunden mit ganzem Wochentag genügen, ohne
    ganzen Wochentag nicht, 35 Stunden nicht. -/
example :
    ruheart true = .wochenruhe ∧ ruheart false = .wochenendruhe ∧
    wochenruheOk 2160 true = true ∧ wochenruheOk 2160 false = false ∧ wochenruheOk 2100 true = false := by
  decide

/-- Beispiel zu § 6: Sonntag von 8 bis 12 Uhr gearbeitet (Minuten 1 920 bis 2 160) und Samstag von 14 bis 16
    Uhr (840 bis 960); der nächste Arbeitsbeginn ist Montag 6 Uhr (Minute 2 880 + 360 = 3 240). Das Fenster der
    36 Stunden davor beginnt bei Minute 1 080 (Samstag 18 Uhr): vom Samstag zählt nichts, vom Sonntag
    240 Minuten (4 Stunden). Wäre Beginn Montag 0 Uhr (Minute 2 880), begänne das Fenster bei 720 und beide
    Abschnitte zählten ganz. -/
example :
    ersatzruheMinuten 3240 [(1920, 2160), (840, 960)] = 240 ∧
    ersatzruheMinuten 2880 [(1920, 2160), (840, 960)] = 240 + 120 ∧
    arbeitInRuhe [(1920, 2160), (840, 960)] = 360 := by
  decide

/-! ### Sätze -/

/-- Befund (§ 3 Abs 1 und 2, RS0052343): Mit genau 36 Stunden Ruhe (2 160 Minuten) muss die Wochenendruhe bei
    Betrieben ohne Sonderregel zwischen Samstag 12 und 13 Uhr beginnen. -/
theorem beginn_fenster_allgemein (beginn : Nat) :
    wochenendruheOk .allgemein beginn 2160 = true ↔ 720 ≤ beginn ∧ beginn ≤ 780 := by
  have e : spaetesterBeginn .allgemein = 780 := rfl
  unfold wochenendruheOk sonntagEnde
  rw [e, Bool.and_eq_true, Bool.and_eq_true, decide_eq_true_iff, decide_eq_true_iff, decide_eq_true_iff]
  omega

/-- Befund (§ 3 Abs 1): Eine in Ordnung befindliche Wochenendruhe reicht immer mindestens bis Montag 0 Uhr
    und dauert mindestens 36 Stunden. -/
theorem wochenendruhe_reicht_bis_montag (b : Betrieb) (beginn dauer : Nat)
    (h : wochenendruheOk b beginn dauer = true) :
    2880 ≤ beginn + dauer ∧ 2160 ≤ dauer := by
  unfold wochenendruheOk sonntagEnde at h
  rw [Bool.and_eq_true, Bool.and_eq_true, decide_eq_true_iff, decide_eq_true_iff, decide_eq_true_iff] at h
  omega

/-- Befund (§ 3 Abs 2, 2a, 4): Der späteste Beginn wird mit jeder Betriebsart großzügiger: allgemein vor
    Abschlussarbeiten vor Einarbeitung vor nicht durchlaufender Mehrschichtarbeit. -/
theorem spaetester_beginn_reihenfolge :
    spaetesterBeginn .allgemein < spaetesterBeginn .abschlussReinigung ∧
    spaetesterBeginn .abschlussReinigung < spaetesterBeginn .einarbeitung ∧
    spaetesterBeginn .einarbeitung < spaetesterBeginn .nichtDurchlaufendMehrschichtig := by
  decide

/-- Befund (§ 4): Wer in der Wochenendruhe arbeitet, bekommt Wochenruhe; wer nicht, die Wochenendruhe. Die
    Wochenruhe braucht zusätzlich einen ganzen Wochentag. -/
theorem ruheart_wochenruhe (b : Bool) : ruheart b = .wochenruhe ↔ b = true := by
  cases b <;> simp [ruheart]

/-- Hilfssatz: Der Teil eines Abschnitts im Fenster ist höchstens so lang wie der Abschnitt. -/
theorem imFenster_le (n : Nat) (a : Abschnitt) : imFenster n a ≤ a.2 - a.1 := by
  unfold imFenster
  omega

/-- Befund (§ 6 Abs 1): Die Ersatzruhe ist nie länger als die gesamte in der wöchentlichen Ruhezeit
    geleistete Arbeit. -/
theorem ersatzruhe_hoechstens_arbeit (n : Nat) (arbeit : List Abschnitt) :
    ersatzruheMinuten n arbeit ≤ arbeitInRuhe arbeit := by
  induction arbeit with
  | nil => simp [ersatzruheMinuten, arbeitInRuhe, summe]
  | cons a t ih =>
    have h := imFenster_le n a
    simp only [ersatzruheMinuten, arbeitInRuhe, List.map_cons, summe] at ih ⊢
    omega

/-- Befund (§ 6 Abs 1): Arbeit, die vor Beginn des 36-Stunden-Fensters endete, gibt keinen Anspruch auf
    Ersatzruhe. -/
theorem ersatzruhe_nur_im_fenster (n : Nat) (a : Abschnitt) (h : a.2 ≤ n - 36 * 60) :
    imFenster n a = 0 := by
  unfold imFenster
  omega

/-- Befund (§ 6 Abs 1 Satz 1): Bei 38 Stunden Wochenarbeitszeit (2 280 Minuten) und 6 Stunden Ersatzruhe bleiben 32 Stunden zu leisten. -/
theorem ersatzruhe_angerechnet :
    restArbeitszeit 2280 360 = 1920 ∧ restArbeitszeit 2280 0 = 2280 ∧ restArbeitszeit 100 200 = 0 := by
  decide

/-- Befund (§ 6 Abs 3): Nachzuholen ist nie mehr als die Ersatzruhe und nie mehr als die gearbeitete Zeit. -/
theorem nachzuholen_begrenzt (e a : Nat) : nachzuholen e a ≤ e ∧ nachzuholen e a ≤ a := by
  unfold nachzuholen
  omega

end AustrianLawLean.ARG.Wochenruhe

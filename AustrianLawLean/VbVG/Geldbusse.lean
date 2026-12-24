import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.VbVG.Verantwortlichkeit

/-!
# Verbandsgeldbuße: Tagessätze, Bemessung, bedingte Nachsicht (§§ 4 bis 7 VbVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Verbandsverantwortlichkeitsgesetz
(Gesetzesnummer 20004425): § 4 (`NOR40254276`), § 5 (`NOR40071336`), § 6 (`NOR40071337`),
§ 7 (`NOR40071338`).

Gerechnet ist nur die heutige Rechtslage ohne Datum; § 4 Abs 4 (Tagessatzgrenzen) gilt in dieser Fassung seit 1. September 2023,
die übrigen hier gerechneten Bestimmungen seit 1. Jänner 2006.

Zitate:
* **§ 4 Abs 1 und 2 VbVG:** „Ist ein Verband für eine Straftat verantwortlich, so ist über ihn eine
  Verbandsgeldbuße zu verhängen. […] Die Verbandsgeldbuße ist in Tagessätzen zu bemessen. Sie beträgt
  mindestens einen Tagessatz.“
* **§ 4 Abs 3 VbVG:** „Die Anzahl der Tagessätze beträgt bis zu 180, – wenn die Tat mit lebenslanger
  oder Freiheitsstrafe bis zu zwanzig Jahren bedroht ist, 155, – wenn die Tat mit Freiheitsstrafe bis
  zu fünfzehn Jahren bedroht ist, 130, – wenn die Tat mit Freiheitsstrafe bis zu zehn Jahren bedroht
  ist, 100, – wenn die Tat mit Freiheitsstrafe bis zu fünf Jahren bedroht ist, 85, – wenn die Tat mit
  Freiheitsstrafe bis zu drei Jahren bedroht ist, 70, – wenn die Tat mit Freiheitsstrafe bis zu zwei
  Jahren bedroht ist, 55, – wenn die Tat mit Freiheitsstrafe bis zu einem Jahr bedroht ist, 40 – in
  allen übrigen Fällen.“ (Die Zahl steht jeweils vor der Bedingung, die sie betrifft: 180 bei
  lebenslang oder bis zu 20 Jahren, 40 in allen übrigen Fällen. Das passt zur Reihe der Höchstzahlen
  und zu § 6 Abs 1, der bei bis zu 70 Tagessätzen die bedingte Nachsicht vorsieht.)
* **§ 4 Abs 4 VbVG:** „Der Tagessatz ist nach der Ertragslage des Verbandes unter Berücksichtigung
  von dessen sonstiger wirtschaftlicher Leistungsfähigkeit zu bemessen. Er ist mit einem Betrag
  festzusetzen, der dem 360. Teil des Jahresertrages entspricht oder diesen um höchstens ein Drittel
  über- oder unterschreitet, mindestens jedoch mit 50 und höchstens mit 30 000 Euro. Dient der Verband
  gemeinnützigen, humanitären oder kirchlichen Zwecken (§§ 34 bis 47 der Bundesabgabenordnung, BGBl.
  Nr. 194/1961) oder ist er sonst nicht auf Gewinn gerichtet, so ist der Tagessatz mit mindestens 2
  und höchstens 1 500 Euro festzusetzen.“
* **§ 5 Abs 1 VbVG:** „Bei der Bemessung der Anzahl der Tagessätze hat das Gericht Erschwerungs- und
  Milderungsgründe, soweit sie nicht schon die Höhe der angedrohten Geldbuße bestimmen, gegeneinander
  abzuwägen.“
* **§ 5 Abs 2 VbVG:** „Die Anzahl ist insbesondere umso höher zu bemessen, 1. je größer die
  Schädigung oder Gefährdung ist, für die der Verband verantwortlich ist; 2. je höher der aus der
  Straftat vom Verband erlangte Vorteil ist; 3. je mehr gesetzwidriges Verhalten von Mitarbeitern
  geduldet oder begünstigt wurde.“
* **§ 5 Abs 3 VbVG:** „Die Anzahl ist insbesondere geringer zu bemessen, wenn 1. der Verband schon vor
  der Tat Vorkehrungen zur Verhinderung solcher Taten getroffen oder Mitarbeiter zu rechtstreuem
  Verhalten angehalten hat; 2. der Verband lediglich für Straftaten von Mitarbeitern verantwortlich
  ist (§ 3 Abs. 3); 3. er nach der Tat erheblich zur Wahrheitsfindung beigetragen hat; 4. er die
  Folgen der Tat gutgemacht hat; 5. er wesentliche Schritte zur zukünftigen Verhinderung ähnlicher
  Taten unternommen hat; 6. die Tat bereits gewichtige rechtliche Nachteile für den Verband oder seine
  Eigentümer nach sich gezogen hat.“
* **§ 6 Abs 1 Satz 1 VbVG:** „Wird ein Verband zu einer Verbandsgeldbuße von nicht mehr als 70
  Tagessätzen verurteilt, so ist die Buße unter Bestimmung einer Probezeit von mindestens einem und
  höchstens drei Jahren, gegebenenfalls unter Erteilung von Weisungen (§ 8), bedingt nachzusehen, wenn
  anzunehmen ist, dass dies genügen werde, um von der Begehung weiterer Taten, für die der Verband
  verantwortlich ist (§ 3), abzuhalten, und es nicht der Vollstreckung der Geldbuße bedarf, um der
  Begehung von Taten im Rahmen der Tätigkeit anderer Verbände entgegenzuwirken.“
* **§ 7 VbVG:** „Wird ein Verband zu einer Verbandsgeldbuße verurteilt und treffen die Voraussetzungen
  des § 6 auf einen Teil der Buße zu, so ist dieser Teil, mindestens aber ein Drittel und höchstens
  fünf Sechstel, unter Bestimmung einer Probezeit von mindestens einem und höchstens drei Jahren,
  gegebenenfalls unter Erteilung von Weisungen (§ 8), bedingt nachzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VbVG §4"` und `"VbVG §6"` (Justiz, 4. Dezember 2026).
* **OGH RS0129907** (`ECLI:AT:OGH0002:2014:RS0129907`): »In Verbandsverantwortlichkeitssachen, denen
  gerichtlich strafbare Finanzvergehen zu Grunde liegen, ist eine gänzlich bedingte Nachsicht der
  Geldbuße nicht möglich, weil § 6 VbVG eine solche nur für nach Tagessätzen bemessene Geldbußen
  vorsieht. Die Grenzen der Zulässigkeit teilweiser bedingter Nachsicht sind nach § 7 VbVG zu
  beurteilen.« (Finanzvergehen sind hier nicht modelliert; `Verantwortlichkeit.Ergebnis.finanzvergehenNachFinStrG`.)
* **OGH RS0130896** (`13Os10/16v`, `ECLI:AT:OGH0002:2016:RS0130896`): »Gemäß § 28a Abs 1 FinStrG ist
  die Verbandsgeldbuße in Finanzstrafsachen […] nach der für das Finanzvergehen, für das der Verband
  verantwortlich ist, angedrohten Geldstrafe zu bemessen. Damit wird ausgedrückt, dass die Buße nicht
  – wie in § 4 VbVG vorgesehen – nach dem Tagessatzsystem […] zu bestimmen ist.« Ebenfalls nicht
  modelliert; das Modul gilt nur für Straftaten außerhalb des FinStrG.

## Befunde

* **Höchstens 5,4 Millionen Euro (`hoechstbusse_nie_ueber_5_4_mio`):** Mehr als 180 Tagessätze zu
  höchstens 30 000 Euro, also 5 400 000 Euro, kann eine Verbandsgeldbuße nach § 4 nie betragen.
  Gemeinnützige Verbände zahlen höchstens 180 Tagessätze zu 1 500 Euro, also 270 000 Euro
  (`hoechstbusse_gemeinnuetzig_nie_ueber_270000`).
* **Höhere Strafdrohung, nie niedrigere Höchstzahl (`hoechstzahl_monoton`):** Die Höchstzahl der Tagessätze
  geht mit dem Höchstmaß der Freiheitsstrafe nie zurück.
* **Gemeinnützige zahlen nie mehr (`gemeinnuetzig_nie_teurer`):** Bei gleichem Jahresertrag ist die
  obere Grenze des Tagessatzes für einen gemeinnützigen Verband nie höher als für einen anderen.
* **Eine Mitarbeitertat mindert die Anzahl (`mitarbeitertat_nie_hoeher_ohne_erschwerung`):** Der
  Milderungsgrund des § 5 Abs 3 Z 2 liegt genau dann vor, wenn der Verband nur für Mitarbeitertaten
  verantwortlich ist.
* **Teilnachsicht lässt nie alles nach (`teilnachsicht_nie_ganz`):** Nach § 7 bleiben immer mindestens
  ein Sechstel der Buße zu zahlen und mindestens ein Drittel wird nachgesehen.
* **Ab 71 Tagessätzen nur Teilnachsicht (`ueber_70_nie_ganz_nachgesehen`):** Eine gänzlich bedingte
  Nachsicht gibt es nur bis 70 Tagessätze (§ 6 Abs 1). Mehr als 70 Tagessätze sind nach § 4 Abs 3 erst
  bei einer Strafdrohung von mehr als zwei Jahren Höchstmaß zulässig (`hoechstzahl_bis_zwei_jahre`);
  bei geringerer Drohung ist eine gänzliche Nachsicht also immer möglich, auch bei voller Ausschöpfung.

**Annahmen:** (1) Beträge in Cent, Brüche ganzzahlig: Die Spanne des Tagessatzes ist
`2 * Jahresertrag / 1080` bis `4 * Jahresertrag / 1080` (ein Drittel unter und über `Jahresertrag / 360`),
abgerundet auf ganze Cent; das ist höchstens einen Cent großzügiger als der Gesetzestext. (2) Für
gemeinnützige Verbände wird die Spanne um den Ertragsanteil beibehalten und nur die absolute Grenze
auf 2 bis 1 500 Euro geändert; der Wortlaut sagt dazu nichts anderes. (3) Die Höchstzahl hängt vom
Höchstmaß der Strafdrohung ab; Mindeststrafen bleiben unberücksichtigt.

## Nicht modelliert

* Wie der „Jahresertrag“ zu ermitteln ist (Parameter in Cent) und die sonstige wirtschaftliche
  Leistungsfähigkeit des Verbandes; ob ein Verband gemeinnützig oder „nicht auf Gewinn gerichtet“ ist (Parameter).
* Die Abwägung nach § 5 (Ermessen): das Modell bestimmt nur die Richtung, wenn nur eine Seite Gründe
  hat; § 5 Abs 2 und 3 sind Beispiele („insbesondere“), nicht erschöpfend.
* Die Wertung der Prognose nach § 6 Abs 1 (Parameter), Weisungen (§ 8), Widerruf der Nachsicht
  (§ 9), Zahlungserleichterungen und Uneinbringlichkeit, Geldbußen bei Finanzvergehen (FinStrG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7 VbVG, OGH RS0129907, RS0130896 | `hoechstbusse_nie_ueber_5_4_mio`, `hoechstzahl_monoton`, `ueber_70_nie_ganz_nachgesehen`, `teilnachsicht_nie_ganz`

namespace AustrianLawLean.VbVG.Geldbusse

open StGB.AllgemeinerTeil
open Verantwortlichkeit

/-! ## § 4: Anzahl der Tagessätze -/

/-- § 4 Abs 3 VbVG: Höchstzahl der Tagessätze nach dem Höchstmaß der Freiheitsstrafe (Monate). -/
def hoechstzahlNachMonaten (maxMonate : Nat) : Nat :=
  if maxMonate ≤ 12 then 55
  else if maxMonate ≤ 24 then 70
  else if maxMonate ≤ 36 then 85
  else if maxMonate ≤ 60 then 100
  else if maxMonate ≤ 120 then 130
  else if maxMonate ≤ 180 then 155
  else 180

/-- § 4 Abs 3 VbVG: Höchstzahl der Tagessätze nach der Strafdrohung. `none`: Es gibt keine
    Strafdrohung, also keine Straftat, für die ein Verband verantwortlich sein könnte. -/
def hoechstzahl : Strafdrohung → Option Nat
  | .straflos => none
  | .nurGeldstrafe => some 40
  | .freiheitsstrafeMonate _ mx => some (hoechstzahlNachMonaten mx)
  | .lebenslang => some 180

/-- § 4 Abs 2 und 3: Zulässig sind mindestens 1 und höchstens die Höchstzahl Tagessätze. -/
def anzahlZulaessig (n : Nat) (d : Strafdrohung) : Bool :=
  match hoechstzahl d with
  | none => false
  | some h => decide (1 ≤ n) && decide (n ≤ h)

/-- Befund (§ 4 Abs 3): Mit dem Höchstmaß wächst die Höchstzahl der Tagessätze nie ab. -/
theorem hoechstzahl_monoton (a b : Nat) (h : a ≤ b) :
    hoechstzahlNachMonaten a ≤ hoechstzahlNachMonaten b := by
  unfold hoechstzahlNachMonaten
  repeat' split
  all_goals omega

/-- Befund (§ 4 Abs 3): Bis zu zwei Jahren Höchstmaß sind höchstens 70 Tagessätze zulässig, bei mehr
    als zwei Jahren mehr als 70. -/
theorem hoechstzahl_bis_zwei_jahre (m : Nat) :
    hoechstzahlNachMonaten m ≤ 70 ↔ m ≤ 24 := by
  unfold hoechstzahlNachMonaten
  repeat' split
  all_goals omega

/-- Befund (§ 4 Abs 3): Nie mehr als 180 Tagessätze. -/
theorem hoechstzahl_hoechstens_180 (d : Strafdrohung) (z : Nat) (h : hoechstzahl d = some z) :
    z ≤ 180 := by
  cases d <;> simp [hoechstzahl] at h
  · omega
  · unfold hoechstzahlNachMonaten at h
    repeat' split at h
    all_goals omega
  · omega

/-! ## § 4 Abs 4: Höhe des Tagessatzes -/

/-- § 4 Abs 4 Satz 2 und 3: untere Grenze des Tagessatzes in Cent (2 oder 50 Euro). -/
def tagessatzMin (gemeinnuetzig : Bool) : Nat := if gemeinnuetzig then 200 else 5000

/-- § 4 Abs 4 Satz 2 und 3: obere Grenze des Tagessatzes in Cent (1 500 oder 30 000 Euro). -/
def tagessatzMax (gemeinnuetzig : Bool) : Nat := if gemeinnuetzig then 150000 else 3000000

/-- Hilfsfunktion: Wert in die Grenzen des Tagessatzes einpassen. -/
def einpassen (g : Bool) (x : Nat) : Nat := min (max x (tagessatzMin g)) (tagessatzMax g)

/-- § 4 Abs 4 Satz 2: Die Spanne des Tagessatzes in Cent (untere, obere Grenze): ein Drittel unter
    und über dem 360. Teil des Jahresertrags (`Jahresertrag * 2 / 1080` bis `* 4 / 1080`), eingepasst in
    die absoluten Grenzen. -/
def tagessatzSpanne (jahresertragCent : Nat) (gemeinnuetzig : Bool) : Nat × Nat :=
  (einpassen gemeinnuetzig (2 * jahresertragCent / 1080),
   einpassen gemeinnuetzig (4 * jahresertragCent / 1080))

/-- § 4 Abs 4: Ist der Tagessatz (Cent) zulässig? -/
def tagessatzZulaessig (satzCent jahresertragCent : Nat) (gemeinnuetzig : Bool) : Bool :=
  let s := tagessatzSpanne jahresertragCent gemeinnuetzig
  decide (s.1 ≤ satzCent) && decide (satzCent ≤ s.2)

/-- § 4: Die Verbandsgeldbuße in Cent: Anzahl mal Tagessatz. -/
def busse (anzahl satzCent : Nat) : Nat := anzahl * satzCent

/-- Höchste mögliche Buße in Cent bei gegebener Strafdrohung und Ertragslage; `none` ohne Strafdrohung. -/
def hoechstbusse (d : Strafdrohung) (jahresertragCent : Nat) (gemeinnuetzig : Bool) : Option Nat :=
  (hoechstzahl d).map fun h => busse h (tagessatzSpanne jahresertragCent gemeinnuetzig).2

/-- Die Spanne liegt immer in den absoluten Grenzen und ist nie leer. -/
theorem spanne_in_grenzen (j : Nat) (g : Bool) :
    tagessatzMin g ≤ (tagessatzSpanne j g).1 ∧ (tagessatzSpanne j g).1 ≤ (tagessatzSpanne j g).2 ∧
    (tagessatzSpanne j g).2 ≤ tagessatzMax g := by
  unfold tagessatzSpanne einpassen tagessatzMin tagessatzMax
  cases g <;> simp <;> omega

/-- Befund (§ 4 Abs 3 und 4): Eine Verbandsgeldbuße beträgt nie mehr als 5 400 000 Euro. -/
theorem hoechstbusse_nie_ueber_5_4_mio (d : Strafdrohung) (j : Nat) (g : Bool) (b : Nat)
    (h : hoechstbusse d j g = some b) : b ≤ 540000000 := by
  unfold hoechstbusse at h
  cases hh : hoechstzahl d with
  | none => simp [hh] at h
  | some z =>
    simp [hh] at h
    have h1 := hoechstzahl_hoechstens_180 d z hh
    have h2 := (spanne_in_grenzen j g).2.2
    have h3 : tagessatzMax g ≤ 3000000 := by cases g <;> simp [tagessatzMax]
    subst h
    unfold busse
    calc z * (tagessatzSpanne j g).2 ≤ 180 * 3000000 :=
          Nat.mul_le_mul h1 (Nat.le_trans h2 h3)
      _ = 540000000 := by decide

/-- Befund (§ 4 Abs 4 Satz 3): Bei einem gemeinnützigen Verband nie mehr als 270 000 Euro. -/
theorem hoechstbusse_gemeinnuetzig_nie_ueber_270000 (d : Strafdrohung) (j : Nat) (b : Nat)
    (h : hoechstbusse d j true = some b) : b ≤ 27000000 := by
  unfold hoechstbusse at h
  cases hh : hoechstzahl d with
  | none => simp [hh] at h
  | some z =>
    simp [hh] at h
    have h1 := hoechstzahl_hoechstens_180 d z hh
    have h2 := (spanne_in_grenzen j true).2.2
    simp only [tagessatzMax, ite_true] at h2
    subst h
    unfold busse
    calc z * (tagessatzSpanne j true).2 ≤ 180 * 150000 := Nat.mul_le_mul h1 h2
      _ = 27000000 := by decide

/-- Befund (§ 4 Abs 4 Satz 3): Bei gleichem Jahresertrag ist die obere Grenze des Tagessatzes für
    einen gemeinnützigen Verband nie höher, die untere nie höher als für einen anderen. -/
theorem gemeinnuetzig_nie_teurer (j : Nat) :
    (tagessatzSpanne j true).2 ≤ (tagessatzSpanne j false).2 ∧
    (tagessatzSpanne j true).1 ≤ (tagessatzSpanne j false).1 := by
  unfold tagessatzSpanne einpassen tagessatzMin tagessatzMax
  simp
  omega

/-! ## § 5: Bemessung der Anzahl -/

/-- Die Gründe des § 5 Abs 2 und 3, soweit sie vorliegen (Wertungen, Parameter). -/
structure Bemessung where
  /-- § 5 Abs 2 Z 1: große Schädigung oder Gefährdung. -/
  grosseSchaedigung : Bool := false
  /-- § 5 Abs 2 Z 2: hoher vom Verband erlangter Vorteil. -/
  hoherVorteil : Bool := false
  /-- § 5 Abs 2 Z 3: gesetzwidriges Verhalten von Mitarbeitern geduldet oder begünstigt. -/
  verhaltenGeduldet : Bool := false
  /-- § 5 Abs 3 Z 1: Vorkehrungen vor der Tat. -/
  vorkehrungenVorTat : Bool := false
  /-- § 5 Abs 3 Z 3: erheblicher Beitrag zur Wahrheitsfindung. -/
  beitragWahrheitsfindung : Bool := false
  /-- § 5 Abs 3 Z 4: Folgen der Tat gutgemacht. -/
  folgenGutgemacht : Bool := false
  /-- § 5 Abs 3 Z 5: wesentliche Schritte zur künftigen Verhinderung. -/
  schritteVerhinderung : Bool := false
  /-- § 5 Abs 3 Z 6: gewichtige rechtliche Nachteile für Verband oder Eigentümer. -/
  nachteileFuerVerband : Bool := false
  deriving DecidableEq, Repr

/-- § 5 Abs 3 Z 2: Der Verband ist nur für Mitarbeitertaten verantwortlich. Das folgt aus dem
    Ergebnis der Prüfung nach § 3. -/
def nurMitarbeitertat (e : Ergebnis) : Bool := e == .verantwortlichDurchMitarbeiter

/-- Zahl der erschwerenden Gründe (§ 5 Abs 2). -/
def anzahlErschwerend (b : Bemessung) : Nat :=
  b.grosseSchaedigung.toNat + b.hoherVorteil.toNat + b.verhaltenGeduldet.toNat

/-- Zahl der mildernden Gründe (§ 5 Abs 3 Z 1 bis 6, mit Z 2 aus dem Ergebnis nach § 3). -/
def anzahlMildernd (e : Ergebnis) (b : Bemessung) : Nat :=
  b.vorkehrungenVorTat.toNat + (nurMitarbeitertat e).toNat + b.beitragWahrheitsfindung.toNat +
  b.folgenGutgemacht.toNat + b.schritteVerhinderung.toNat + b.nachteileFuerVerband.toNat

/-- Richtung der Bemessung innerhalb des Rahmens. -/
inductive Tendenz where
  /-- Kein Grund aus § 5 Abs 2 oder 3 genannt: das Modell sagt nichts. -/
  | keineGruende
  /-- Nur Erschwerungsgründe: Anzahl höher. -/
  | hoeher
  /-- Nur Milderungsgründe: Anzahl geringer. -/
  | geringer
  /-- Beide: Das Gericht wägt ab (§ 5 Abs 1); das Ergebnis ist Ermessen. -/
  | abzuwaegen
  deriving DecidableEq, Repr

/-- § 5 Abs 1 bis 3: Richtung der Bemessung. -/
def tendenz (e : Ergebnis) (b : Bemessung) : Tendenz :=
  if 0 < anzahlErschwerend b then
    (if 0 < anzahlMildernd e b then .abzuwaegen else .hoeher)
  else if 0 < anzahlMildernd e b then .geringer
  else .keineGruende

/-- Befund (§ 5 Abs 3 Z 2): Ist der Verband nur für die Tat von Mitarbeitern verantwortlich und
    liegt kein Erschwerungsgrund vor, ist die Anzahl geringer zu bemessen. -/
theorem mitarbeitertat_nie_hoeher_ohne_erschwerung (b : Bemessung)
    (h : anzahlErschwerend b = 0) :
    tendenz .verantwortlichDurchMitarbeiter b = .geringer := by
  simp [tendenz, h, anzahlMildernd, nurMitarbeitertat]

/-- Befund (§ 5 Abs 3 Z 2): Bei der Tat eines Entscheidungsträgers gibt es den Milderungsgrund Z 2 nicht. -/
theorem entscheidungstraeger_kein_milderungsgrund_z2 (b : Bemessung) :
    anzahlMildernd .verantwortlichDurchEntscheidungstraeger b =
      b.vorkehrungenVorTat.toNat + b.beitragWahrheitsfindung.toNat + b.folgenGutgemacht.toNat +
      b.schritteVerhinderung.toNat + b.nachteileFuerVerband.toNat := by
  simp [anzahlMildernd, nurMitarbeitertat]

/-! ## §§ 6, 7: bedingte Nachsicht -/

/-- § 6 Abs 1: Probezeit von mindestens einem und höchstens drei Jahren (in Monaten). -/
def probezeitZulaessig (monate : Nat) : Bool := decide (12 ≤ monate) && decide (monate ≤ 36)

/-- Wertungen des § 6 Abs 1 (Parameter). -/
structure Prognose where
  /-- Anzunehmen, dass die Nachsicht genügt, um den Verband von weiteren Taten abzuhalten. -/
  abhaltenGenuegt : Bool
  /-- Es bedarf nicht der Vollstreckung, um Taten im Rahmen der Tätigkeit anderer Verbände entgegenzuwirken. -/
  keineVollstreckungNoetig : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Beide Teile der Prognose. -/
def Prognose.positiv (p : Prognose) : Bool := p.abhaltenGenuegt && p.keineVollstreckungNoetig

/-- Ausgang der Prüfung nach §§ 6 und 7. -/
inductive Nachsicht where
  /-- § 6 Abs 1: Die gesamte Buße ist bedingt nachzusehen. -/
  | ganz
  /-- § 7: Ein Teil ist bedingt nachzusehen (mindestens ein Drittel, höchstens fünf Sechstel). -/
  | teilweise
  /-- Keine Nachsicht, die Buße ist zu vollstrecken. -/
  | keine
  deriving DecidableEq, Repr

/-- §§ 6 und 7: bis 70 Tagessätze und positive Prognose: ganz (§ 6); sonst, wenn die Voraussetzungen
    des § 6 auf einen Teil zutreffen (Wertung, Parameter): teilweise (§ 7); sonst keine. -/
def nachsicht (tagessaetze : Nat) (p : Prognose) (teilTrifftZu : Bool) : Nachsicht :=
  if tagessaetze ≤ 70 && p.positiv then .ganz
  else if teilTrifftZu then .teilweise
  else .keine

/-- Befund (§ 6 Abs 1): Über 70 Tagessätzen gibt es nie gänzlich bedingte Nachsicht. -/
theorem ueber_70_nie_ganz_nachgesehen (n : Nat) (h : 70 < n) (p : Prognose) (t : Bool) :
    nachsicht n p t ≠ .ganz := by
  unfold nachsicht
  have : (decide (n ≤ 70)) = false := by simp; omega
  simp [this]
  split <;> simp

/-- § 7: Zulässiger Teil (Tagessätze oder Cent): mindestens ein Drittel, höchstens fünf Sechstel. -/
def teilZulaessig (teil gesamt : Nat) : Bool :=
  decide (gesamt ≤ 3 * teil) && decide (6 * teil ≤ 5 * gesamt)

/-- Befund (§ 7): Ein nach § 7 nachgesehener Teil ist nie die ganze Buße; mindestens ein Sechstel
    ist zu zahlen, und mindestens ein Drittel wird nachgesehen. -/
theorem teilnachsicht_nie_ganz (teil gesamt : Nat) (hg : 0 < gesamt)
    (h : teilZulaessig teil gesamt = true) :
    teil < gesamt ∧ gesamt ≤ 6 * (gesamt - teil) ∧ gesamt ≤ 3 * teil := by
  simp [teilZulaessig] at h
  omega

/-! ## Nicht-Leerheit -/

/-- § 4 Abs 3: Beispiele aller Stufen. -/
theorem beispiele_hoechstzahl :
    hoechstzahl .straflos = none ∧ hoechstzahl .nurGeldstrafe = some 40 ∧
    hoechstzahl (.freiheitsstrafeMonate 0 6) = some 55 ∧ hoechstzahl (.freiheitsstrafeMonate 0 12) = some 55 ∧
    hoechstzahl (.freiheitsstrafeMonate 0 24) = some 70 ∧ hoechstzahl (.freiheitsstrafeMonate 0 36) = some 85 ∧
    hoechstzahl (.freiheitsstrafeMonate 6 60) = some 100 ∧ hoechstzahl (.freiheitsstrafeMonate 12 120) = some 130 ∧
    hoechstzahl (.freiheitsstrafeMonate 0 180) = some 155 ∧ hoechstzahl (.freiheitsstrafeMonate 10 240) = some 180 ∧
    hoechstzahl .lebenslang = some 180 ∧
    anzahlZulaessig 70 (.freiheitsstrafeMonate 0 24) = true ∧
    anzahlZulaessig 71 (.freiheitsstrafeMonate 0 24) = false ∧
    anzahlZulaessig 0 (.freiheitsstrafeMonate 0 24) = false ∧
    anzahlZulaessig 1 .straflos = false := by
  decide

/-- § 4 Abs 4: Beispiele. Jahresertrag 3 600 000 Euro: 360. Teil ist 10 000 Euro, Spanne rund
    6 666 bis 13 333 Euro. Jahresertrag 36 000 Euro: 100 Euro, aber mindestens 50 Euro. Gemeinnützig
    mit Jahresertrag 36 000 Euro: Spanne 66 bis 133 Euro; mit 100 Euro Jahresertrag: 2 Euro. Riesiger Ertrag: höchstens 30 000 Euro. -/
theorem beispiele_tagessatz :
    tagessatzSpanne 360000000 false = (666666, 1333333) ∧
    tagessatzZulaessig 1000000 360000000 false = true ∧
    tagessatzZulaessig 1400000 360000000 false = false ∧
    tagessatzZulaessig 600000 360000000 false = false ∧
    tagessatzSpanne 3600000 false = (6666, 13333) ∧
    tagessatzSpanne 100000 false = (5000, 5000) ∧
    tagessatzSpanne 3600000 true = (6666, 13333) ∧
    tagessatzSpanne 10000 true = (200, 200) ∧
    tagessatzSpanne 100000000000 false = (3000000, 3000000) ∧
    tagessatzSpanne 100000000000 true = (150000, 150000) ∧
    hoechstbusse (.freiheitsstrafeMonate 0 24) 360000000 false = some (70 * 1333333) ∧
    hoechstbusse .straflos 360000000 false = none := by
  decide

/-- § 5: Alle vier Tendenzen kommen vor. -/
theorem beispiele_tendenz :
    tendenz .verantwortlichDurchEntscheidungstraeger {} = .keineGruende ∧
    tendenz .verantwortlichDurchEntscheidungstraeger { hoherVorteil := true } = .hoeher ∧
    tendenz .verantwortlichDurchEntscheidungstraeger { folgenGutgemacht := true } = .geringer ∧
    tendenz .verantwortlichDurchEntscheidungstraeger { hoherVorteil := true, folgenGutgemacht := true }
      = .abzuwaegen ∧
    tendenz .verantwortlichDurchMitarbeiter {} = .geringer ∧
    tendenz .verantwortlichDurchMitarbeiter { grosseSchaedigung := true } = .abzuwaegen := by
  decide

/-- §§ 6 und 7: Alle drei Ausgänge kommen vor; Probezeit; Teilgrenzen. -/
theorem beispiele_nachsicht :
    nachsicht 70 ⟨true, true⟩ false = .ganz ∧ nachsicht 40 ⟨true, true⟩ false = .ganz ∧
    nachsicht 71 ⟨true, true⟩ true = .teilweise ∧ nachsicht 40 ⟨true, false⟩ true = .teilweise ∧
    nachsicht 71 ⟨true, true⟩ false = .keine ∧ nachsicht 40 ⟨false, true⟩ false = .keine ∧
    probezeitZulaessig 12 = true ∧ probezeitZulaessig 36 = true ∧ probezeitZulaessig 11 = false ∧
    probezeitZulaessig 37 = false ∧
    teilZulaessig 40 120 = true ∧ teilZulaessig 100 120 = true ∧ teilZulaessig 39 120 = false ∧
    teilZulaessig 101 120 = false ∧ teilZulaessig 120 120 = false := by
  decide

end AustrianLawLean.VbVG.Geldbusse

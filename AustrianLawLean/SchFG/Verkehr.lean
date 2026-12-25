import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Eignung, Alkohol und Besatzung an Bord (Schifffahrtsgesetz 1997, §§ 5, 6 und 125 Abs 2 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 25. Dezember 2026. § 5 (`NOR40240172`)
und § 6 (`NOR40240173`) (beide gültig ab 17. Jänner 2022), § 125 (`NOR40240203`) (gültig ab 17. Jänner 2022). CC BY 4.0, Quelle:
Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 6 Abs 1:** „Bei einem Alkoholgehalt des Blutes von 0,5 g/l (0,5 Promille) oder darüber oder bei einem Alkoholgehalt der
  Atemluft von 0,25 mg/l oder darüber gilt der Zustand einer Person jedenfalls als von Alkohol beeinträchtigt; abweichend davon
  gilt der Zustand des Führers eines Fahrzeuges, Schwimmkörpers oder Verbandes der gewerbsmäßigen Schifffahrt bei einem
  Alkoholgehalt des Blutes von 0,1 g/l (0,1 Promille) oder darüber oder bei einem Alkoholgehalt der Atemluft von 0,05 mg/l oder
  darüber als von Alkohol beeinträchtigt.“
* **§ 5 Abs 2b:** „über eine Ausbildung für die Leistung Erster Hilfe verfügen und 2. mindestens zwei Jahre Inhaberin bzw.
  Inhaber eines dem Fahrzeug oder Schwimmkörper entsprechenden Befähigungsausweises sein.“
* **§ 5 Abs 2d:** „so ist es auf anderen Gewässern als Wasserstraßen zulässig, dass höchstens die Hälfte der Anzahl der
  Lehrpersonen das 16. Lebensjahr vollendet hat, die restlichen Lehrenden müssen das 18. Lebensjahr vollendet haben.“
* **§ 5 Abs 8:** „Die Auskunft ist unverzüglich, im Fall einer schriftlichen Aufforderung binnen zwei Wochen nach deren
  Zustellung zu erteilen.“
* **§ 125 Abs 2 Z 1 und 2:** „ein Fahrzeug, einen Schwimmkörper oder einen Verband der gewerbsmäßigen Schifffahrt in einem durch
  Alkohol beeinträchtigten Zustand mit einem Alkoholgehalt des Blutes von 0,5 g/l (0,5 Promille) oder darüber oder einem
  Alkoholgehalt der Atemluft von 0,25 mg/l oder darüber geführt“; für die nicht gewerbsmäßige Schifffahrt 0,8 g/l oder 0,4 mg/l.

## Geltungsbeginn

Die §§ 5, 6 und 125 in der Fassung ab 17. Jänner 2022 (BGBl. I Nr. 230/2021, § 158 Abs 16; § 6 auch BGBl. I Nr. 82/2018). Für frühere Zeiten sagt das Modell nichts.
**Örtlich:** vorausgesetzt ist ein Gewässer, auf dem der 2. Teil gilt (§§ 1, 3). Auf Bodensee und den Rheinstrecken des § 1 Abs 4 gelten § 6
Abs 1 und § 5 Abs 2b und 2d nicht (§ 5 Abs 8 und § 125 schon); auf sonstigen Privatgewässern können die Verfügungsberechtigten anderes
bestimmen (§ 3 Abs 2). Ausgenommen sind Angehörige des Bundesheeres nach § 13 Abs 6 und Aufsichtsorgane bei Gefahr im Verzug (§ 13 Abs 5).

## Rechtsprechung

Zu den §§ 5 und 6 ist kein Rechtssatz gefunden. Abgefragt am 25. Dezember 2026 (RIS, Rechtssätze zur Norm ‚SchFG‘): Justiz zu den §§ 6, 42, 76, 79, 85, 101, 106, 155 und 156 keine Treffer, zu § 117 ein Rechtssatz zu einer früheren Gliederung (RS0053060, § 117 Z 7, Frachtrecht); VwGH alle 16 Treffer angesehen. Entscheidungstexte und LVwG nicht abgefragt.

## Befunde

* **Die Grenze des § 6 Abs 1 und die Grenzen der Anlässe nach § 125 Abs 2 Z 1 und 2 fallen auseinander
  (`beeintraechtigt_ohne_aussetzungsanlass`):** Wer gewerbsmäßig fährt, gilt schon ab 0,1 g/l als beeinträchtigt, ein Anlass nach
  § 125 Abs 2 Z 1 ist es erst ab 0,5 g/l; nicht gewerbsmäßig ab 0,5 g/l, Anlass nach Z 2 erst ab 0,8 g/l. Umgekehrt setzt jeder
  solche Anlass die Beeinträchtigung voraus (`anlass_nur_bei_beeintraechtigung`). Das heißt nicht, dass darunter nicht ausgesetzt
  wird: Nach § 125 Abs 1 ist auch bei einer offenbaren Beeinträchtigung durch Alkohol auszusetzen (hier nicht modelliert).
* **Die strenge Grenze von 0,1 g/l trifft nur den Führer der gewerbsmäßigen Schifffahrt:**
  Für die übrige diensthabende Besatzung bleibt es auch auf gewerbsmäßigen Fahrzeugen bei 0,5 g/l.
* **Unterschreiten der Grenze heißt nicht geeignet:** Der Wert nennt nur, wann der Zustand ‚jedenfalls‘ beeinträchtigt ist;
  darunter ist das Ergebnis offen, nie nein.

**Annahmen und Lesarten:** (1) Ein gemessener Wert ist in Milligramm je Liter Blut beziehungsweise Mikrogramm je Liter
Atemluft anzugeben (0,5 g/l = 500, 0,25 mg/l = 250). (2) ‚Mindestens zwei Jahre Inhaber‘ ist am zweiten Jahrestag der
Ausstellung erfüllt (Lesart, § 902 Abs 2 ABGB). (3) Das Lebensalter ist mit dem Anfang des Geburtstags vollendet
(`Grundlagen.Lebensalter.vollendetAmAnfang`, § 903 ABGB). (4) Die Zweiwochenfrist der Auskunft wird ohne Verschiebung als
14 Tage nach der Zustellung gerechnet; ob sie sich auf den nächsten Werktag verschiebt, hängt von der Regel ab und ist
Parameter `regel` (Lesart: es ist keine Frist eines anhängigen Verfahrens). (5) Vor dem 17. Jänner 2022 sagt das Modell nichts.

## Nicht modelliert

* Die übrigen Beeinträchtigungen (Suchtmittel, Erregung, Ermüdung) und die Verfahren der Untersuchung (§ 6 Abs 2 bis 6, 8), die
  Kenntnisse nach § 5 Abs 2a und 2d Z 1, 3 bis 5 (als Wertung des Aufrufers), die Pflichten des Schiffsführers und der
  Besatzung (§ 5 Abs 1, 3 bis 7, 9 bis 11).
* Die Anlässe des § 125 Abs 2 Z 3 (Verwaltungsübertretung nach § 42 Abs 2 Z 2a oder Z 3), die Dauer der Aussetzung
  (`SchFG/Befaehigung.lean`) und die Aussetzung nach § 125 Abs 1 und 3.
* Übergang: Anlässe und Taten vor dem 17. Jänner 2022.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 2b, 2d, 8, 6 Abs 1, 7, 125 Abs 2 Z 1, 2 SchFG | `beeintraechtigt_ohne_aussetzungsanlass`, `anlass_nur_bei_beeintraechtigung`

namespace AustrianLawLean.SchFG.Verkehr

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel Ende Fristkalender)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)

/-- Ab hier gilt die zitierte Fassung der §§ 5, 6 und 125. -/
def gueltigAb : Datum := ⟨2022, 1, 17⟩

/-- Die Stellung an Bord, soweit § 6 Abs 1 sie unterscheidet. -/
inductive Rolle where
  /-- Führer eines Fahrzeuges, Schwimmkörpers oder Verbandes der gewerbsmäßigen Schifffahrt. -/
  | fuehrerGewerblich
  /-- Jede andere Person, die der erste Satz erfasst: diensthabende Besatzung, vorübergehend an der Führung Beteiligte und
  der Führer der nicht gewerbsmäßigen Schifffahrt. -/
  | sonstigeBeteiligte
  deriving DecidableEq, Repr

/-- Gemessene Alkoholwerte; `none` heißt nicht gemessen. -/
structure Messung where
  /-- Milligramm je Liter Blut. -/
  blut : Option Nat
  /-- Mikrogramm je Liter Atemluft. -/
  atem : Option Nat
  deriving DecidableEq, Repr

/-- Erreicht ein gemessener Wert die Grenze? Ein nicht gemessener Wert erreicht keine. -/
def erreicht (w : Option Nat) (grenze : Nat) : Bool := w.any (grenze ≤ ·)

/-- Erreicht Blut- oder Atemwert die Grenze der Rolle? -/
def ueberGrenze (r : Rolle) (m : Messung) : Bool :=
  match r with
  | .fuehrerGewerblich => erreicht m.blut 100 || erreicht m.atem 50
  | .sonstigeBeteiligte => erreicht m.blut 500 || erreicht m.atem 250

/-- § 6 Abs 1 SchFG: Gilt der Zustand als von Alkohol beeinträchtigt? Ab der Grenze ja; darunter offen, weil der Text nur sagt,
wann es jedenfalls so ist; vor dem 17. Jänner 2022 offen.
@key 10012703/p6/abs1 -/
def alkoholBeeintraechtigt (stichtag : Datum) (r : Rolle) (m : Messung) : Wertung :=
  if Datum.lt stichtag gueltigAb then .offen
  else if ueberGrenze r m then .ja else .offen

/-- Ausgewiesen: Unter der Grenze ist das Ergebnis offen, nie nein. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem unter_der_grenze_offen (s : Datum) (r : Rolle) (m : Messung) (h : ueberGrenze r m = false) :
    alkoholBeeintraechtigt s r m = .offen := by
  unfold alkoholBeeintraechtigt
  split <;> simp [h]

/-- Beispiele zu beiden Seiten der Grenzen (gewerbsmäßige Führung 0,1 g/l, sonst 0,5 g/l; Atemluft 0,05 und 0,25 mg/l). -/
theorem grenzen_alkohol :
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨some 100, none⟩ = .ja ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨some 99, none⟩ = .offen ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨none, some 50⟩ = .ja ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨none, some 49⟩ = .offen ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨some 500, none⟩ = .ja ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨some 499, none⟩ = .offen ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨none, some 250⟩ = .ja ∧
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨none, some 249⟩ = .offen ∧
    alkoholBeeintraechtigt ⟨2022, 1, 17⟩ .sonstigeBeteiligte ⟨some 500, none⟩ = .ja ∧
    alkoholBeeintraechtigt ⟨2022, 1, 16⟩ .sonstigeBeteiligte ⟨some 500, none⟩ = .offen := by decide

/-- § 6 Abs 1: Die strenge Grenze von 0,1 g/l gilt nur für die Führung in der gewerbsmäßigen Schifffahrt; für jeden Wert
zwischen den Grenzen ist dort das Ergebnis ja, bei allen anderen offen. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem strenge_grenze_nur_gewerbliche_fuehrung (s : Datum) (n : Nat) (hs : Datum.lt s gueltigAb = false)
    (h1 : 100 ≤ n) (h2 : n < 500) :
    alkoholBeeintraechtigt s .fuehrerGewerblich ⟨some n, none⟩ = .ja ∧
    alkoholBeeintraechtigt s .sonstigeBeteiligte ⟨some n, none⟩ = .offen := by
  have a : ¬ 500 ≤ n := by omega
  simp [alkoholBeeintraechtigt, ueberGrenze, erreicht, hs, h1, a]

/-- Beispiel zum Satz. -/
example := strenge_grenze_nur_gewerbliche_fuehrung ⟨2026, 7, 1⟩ 300 (by decide) (by decide) (by decide)

/-- § 125 Abs 2 Z 1 und 2 SchFG: Ist das Führen mit diesen Werten ein Anlass nach § 125 Abs 2 Z 1 oder 2? (Die
Aussetzung nach Abs 1 bei offenbarer Beeinträchtigung ist davon unabhängig.) Gewerbsmäßig
ab 0,5 g/l oder 0,25 mg/l, sonst ab 0,8 g/l oder 0,4 mg/l. Vor dem 17. Jänner 2022 und ohne jeden Messwert `none`. Vorausgesetzt ist, dass die Person
über ein Befähigungszeugnis für Schiffsführer verfügt und das Fahrzeug geführt hat.
@key 10012703/p125/abs2/satz1
@key 10012703/p125/abs2/z1
@key 10012703/p125/abs2/z2 -/
def alkoholAnlass (stichtag : Datum) (gewerbsmaessig : Bool) (m : Messung) : Option Bool :=
  if Datum.lt stichtag gueltigAb || (m.blut.isNone && m.atem.isNone) then none
  else some (if gewerbsmaessig then erreicht m.blut 500 || erreicht m.atem 250
             else erreicht m.blut 800 || erreicht m.atem 400)

/-- Beispiele zu beiden Seiten der Grenzen. -/
theorem grenzen_anlass :
    alkoholAnlass ⟨2026, 7, 1⟩ true ⟨some 500, none⟩ = some true ∧
    alkoholAnlass ⟨2026, 7, 1⟩ true ⟨some 499, some 249⟩ = some false ∧
    alkoholAnlass ⟨2026, 7, 1⟩ false ⟨some 800, none⟩ = some true ∧
    alkoholAnlass ⟨2026, 7, 1⟩ false ⟨some 799, some 399⟩ = some false ∧
    alkoholAnlass ⟨2026, 7, 1⟩ false ⟨none, some 400⟩ = some true ∧
    alkoholAnlass ⟨2022, 1, 16⟩ false ⟨some 2000, none⟩ = none ∧
    alkoholAnlass ⟨2026, 7, 1⟩ false ⟨none, none⟩ = none := by decide

private theorem erreicht_mono {w : Option Nat} {a b : Nat} (h : a ≤ b) (hw : erreicht w b = true) : erreicht w a = true := by
  cases w with
  | none => simp [erreicht] at hw
  | some x => simp [erreicht] at hw ⊢; omega

/-- Jeder Alkoholanlass nach § 125 Abs 2 Z 1 oder 2 setzt die Beeinträchtigung nach § 6 Abs 1 voraus, für die jeweils
entsprechende Rolle. -/
theorem anlass_nur_bei_beeintraechtigung (s : Datum) (g : Bool) (m : Messung) (h : alkoholAnlass s g m = some true) :
    alkoholBeeintraechtigt s (if g then .fuehrerGewerblich else .sonstigeBeteiligte) m = .ja := by
  unfold alkoholAnlass at h
  split at h
  · simp at h
  · rename_i hs
    have h' := Option.some.inj h
    have hs' : ¬ Datum.lt s gueltigAb = true := by
      intro x
      exact hs (by simp [x])
    unfold alkoholBeeintraechtigt
    rw [ite_eq_right hs']
    have : ueberGrenze (if g then .fuehrerGewerblich else .sonstigeBeteiligte) m = true := by
      cases g
      · simp only [Bool.false_eq_true, ite_false, ueberGrenze, Bool.or_eq_true] at h' ⊢
        rcases h' with a | a
        · exact Or.inl (erreicht_mono (by omega) a)
        · exact Or.inr (erreicht_mono (by omega) a)
      · simp only [ite_true, ueberGrenze, Bool.or_eq_true] at h' ⊢
        rcases h' with a | a
        · exact Or.inl (erreicht_mono (by omega) a)
        · exact Or.inr (erreicht_mono (by omega) a)
    simp [this]

/-- Beispiel zum Satz. -/
example := anlass_nur_bei_beeintraechtigung ⟨2026, 7, 1⟩ true ⟨some 600, none⟩ (by decide)

/-- Die Gegenrichtung gilt nicht: Es gibt Werte, bei denen der Zustand beeinträchtigt ist, aber kein Anlass nach § 125
Abs 2 Z 1 oder 2 vorliegt, gewerbsmäßig wie nicht gewerbsmäßig. -/
theorem beeintraechtigt_ohne_aussetzungsanlass :
    (alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨some 300, none⟩ = .ja ∧
      alkoholAnlass ⟨2026, 7, 1⟩ true ⟨some 300, none⟩ = some false) ∧
    (alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨some 600, none⟩ = .ja ∧
      alkoholAnlass ⟨2026, 7, 1⟩ false ⟨some 600, none⟩ = some false) := by decide

/-- § 5 Abs 2b SchFG: die zusätzlichen Anforderungen für die gewerbsmäßige Schulung von Schiffsführern (Erste-Hilfe-Ausbildung
und mindestens zwei Jahre Befähigungsausweis am Tag `tag`). Die Anforderungen der Abs 2 und 2a sind nicht geprüft. Vor dem
17. Jänner 2022 `none`.
@key 10012703/p5/abs2b -/
def schulungZusatzErfuellt (tag : Datum) (ersteHilfe : Bool) (ausweisSeit : Datum) : Option Bool :=
  if Datum.lt tag gueltigAb then none
  else some (ersteHilfe && Datum.le (ausweisSeit.plusJahre 2) tag)

/-- Beispiele: der Tag vor und der zweite Jahrestag; ohne Erste Hilfe nie. -/
theorem schulung_grenzen :
    schulungZusatzErfuellt ⟨2026, 5, 31⟩ true ⟨2024, 6, 1⟩ = some false ∧
    schulungZusatzErfuellt ⟨2026, 6, 1⟩ true ⟨2024, 6, 1⟩ = some true ∧
    schulungZusatzErfuellt ⟨2030, 6, 1⟩ false ⟨2024, 6, 1⟩ = some false ∧
    schulungZusatzErfuellt ⟨2026, 2, 28⟩ true ⟨2024, 2, 29⟩ = some true ∧
    schulungZusatzErfuellt ⟨2022, 1, 16⟩ true ⟨2000, 1, 1⟩ = none := by decide

/-- § 5 Abs 2d SchFG, Altersgrenzen der Lehrpersonen bei der gewerbsmäßigen Schulung ohne Befähigungsausweis-Pflicht: Wird eine
Gruppe von mehreren Lehrpersonen auf anderen Gewässern als Wasserstraßen betreut, darf höchstens die Hälfte nur das 16.
Lebensjahr vollendet haben, die übrigen müssen 18 sein. Sonst müssen alle 18 sein. `geburt` sind die Geburtsdaten der
Lehrpersonen am Tag `tag`. Vor dem 17. Jänner 2022 `none`.
@key 10012703/p5/abs2d -/
def lehrteamAlterZulaessig (tag : Datum) (wasserstrasse : Bool) (geburt : List Datum) : Option Bool :=
  if Datum.lt tag gueltigAb then none
  else
    let n := geburt.length
    let jung := (geburt.filter fun g => !vollendetAmAnfang g tag 18).length
    some (!geburt.isEmpty && geburt.all (fun g => vollendetAmAnfang g tag 16) &&
      (decide (jung = 0) || (!wasserstrasse && decide (2 ≤ n) && decide (2 * jung ≤ n))))

/-- Beispiele: Am 16. und am 18. Geburtstag, Hälfte-Grenze bei zwei und drei Lehrpersonen, Wasserstraße, einzelne Lehrperson,
ein Fünfzehnjähriger. Stichtag 1. 7. 2026; `alt` ist 40, `sech` wird an diesem Tag 16, `siebz` ist 17. -/
theorem lehrteam_grenzen :
    let alt : Datum := ⟨1986, 1, 1⟩
    let sech : Datum := ⟨2010, 7, 1⟩
    let zuJung : Datum := ⟨2010, 7, 2⟩
    let neu : Datum := ⟨2008, 7, 1⟩
    let fast : Datum := ⟨2008, 7, 2⟩
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [alt, sech] = some true ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [alt, zuJung] = some false ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [alt, sech, sech] = some false ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [alt, alt, sech] = some true ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [fast] = some false ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [neu] = some true ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ true [alt, sech] = some false ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ true [alt, neu] = some true ∧
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [] = some false ∧
    lehrteamAlterZulaessig ⟨2022, 1, 16⟩ false [alt] = none := by decide

/-- § 5 Abs 8 Satz 3 SchFG: letzter Tag für die Auskunft, wer Schiffsführer war, nach schriftlicher Aufforderung: zwei Wochen
ab der Zustellung. Die Verschiebung des Endes auf einen Werktag ist die Regel `regel` des Aufrufers (`.keine` rechnet ohne).
`none` vor dem 17. Jänner 2022.
@key 10012703/p5/abs8 -/
def auskunftBis (zustellung : Datum) (regel : Regel) (kalender : Fristkalender) : Option Ende :=
  if Datum.lt zustellung gueltigAb then none
  else some (regel.ende kalender (Datum.plusTage zustellung 14).toTag)

/-- Beispiele: ohne Verschiebung der vierzehnte Tag; endet die Frist an einem Samstag (Zustellung Samstag, 4. 7. 2026), so
verschiebt Art 5 EuFrÜb auf Montag, den 20. Juli. -/
theorem auskunft_ende :
    auskunftBis ⟨2026, 7, 4⟩ .keine {} = some (.am (Datum.toTag ⟨2026, 7, 18⟩)) ∧
    auskunftBis ⟨2026, 7, 4⟩ .art5 {} = some (.am (Datum.toTag ⟨2026, 7, 20⟩)) ∧
    auskunftBis ⟨2022, 1, 16⟩ .keine {} = none := by decide

/-! ### Bewusst offen gelassene Stellen

* @nicht-modelliert p5/abs1: Offene Lücke: ausreichende Besatzung nach Zahl und Befähigung, eine Wertung
* @nicht-modelliert p5/abs2: Offene Lücke: Eignung und Befähigung des Schiffsführers
* @nicht-modelliert p5/abs2a: Offene Lücke: nautische Kenntnisse und Streckenkenntnis
* @nicht-modelliert p5/abs2c: Offene Lücke: Erstreckung der Abs 2 und 2a auf Fahrzeuge ohne vorgeschriebenen Befähigungsausweis
* @nicht-modelliert p5/abs3: Offene Lücke: Pflichten des Schiffsführers an Bord und Sicherheitsrolle
* @nicht-modelliert p5/abs4: Offene Lücke: Befolgungspflicht und Stellvertreter
* @nicht-modelliert p5/abs5: Offene Lücke: Gehorsamspflicht der Besatzung
* @nicht-modelliert p5/abs6: Offene Lücke: Gehorsamspflicht der Fahrgäste
* @nicht-modelliert p5/abs7: Offene Lücke: Hilfspersonen unter Aufsicht
* @nicht-modelliert p5/abs9: Verfassungsbestimmung zum Auskunftsverweigerungsrecht, ohne eigene Rechnung
* @nicht-modelliert p5/abs10: Verordnungsermächtigung; die Verordnungen sind nicht modelliert
* @nicht-modelliert p6/abs2: Offene Lücke: Alkohol-Vortest
* @nicht-modelliert p6/abs3: Offene Lücke: Atemluftuntersuchung und ärztliche Vorführung mit ihren Voraussetzungen
* @nicht-modelliert p6/abs4: Offene Lücke: Messgerät
* @nicht-modelliert p6/abs5: Offene Lücke: Duldungspflicht
* @nicht-modelliert p6/abs6: Offene Lücke: Hinderung an der Führung
* @nicht-modelliert p6/abs7: Offene Lücke: ärztliche Untersuchung, Blutabnahme und Kosten
* @nicht-modelliert p6/abs8: Verordnungsermächtigung
* @nicht-modelliert p125/abs1: Offene Lücke: Aussetzung aus Gründen der Sicherheit oder öffentlichen Ordnung, auch unter den Werten des Abs 2
* @nicht-modelliert p125/abs2/z3: Verwaltungsübertretung nach § 42 Abs 2 Z 2a oder Z 3 als Anlass; nicht gerechnet.
* @nicht-modelliert p125/abs2/s1: Dauer der Aussetzung; siehe `SchFG/Befaehigung.lean` (`aussetzungDauer`).
* @nicht-modelliert p125/abs3: Offene Lücke: Aussetzung für die Dauer einer Entziehung nach Eisenbahn-, Luftfahrt- oder Kraftfahrrecht
* @nicht-modelliert p125/abs4: Offene Lücke: Sicherstellung durch Organe
* @nicht-modelliert p125/abs5: Übermittlung an die Behörde, Verfahren
* @nicht-modelliert p125/abs6: Übermittlung an die Behörde, Verfahren
* @nicht-modelliert p125/abs7: Offene Lücke: Entscheidung nach der Sicherstellung und ihre Wirkung
* @nicht-modelliert p125/abs8: Vermerk im Register
* @nicht-modelliert p125/abs9: Offene Lücke: Wiederausfolgung bei Erregung oder Ermüdung, Frist von zwei Tagen
* @nicht-modelliert p125/abs10: Offene Lücke: Fahrverbot bis zur Wiederausfolgung
-/

end AustrianLawLean.SchFG.Verkehr

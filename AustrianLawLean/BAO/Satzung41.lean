import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Satzung einer begünstigten Körperschaft (§ 41 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 41 (`NOR40258385`).
Fassung bis 2023 (Abs 1 bis 3): `NOR12055710` (historisch).

Zitate:
* **§ 41 Abs 1 BAO:** „Die Satzung der Körperschaft muß eine ausschließliche und unmittelbare Betätigung für einen
  gemeinnützigen, mildtätigen oder kirchlichen Zweck ausdrücklich vorsehen und diese Betätigung genau umschreiben; als
  Satzung im Sinn der §§ 34 bis 47 gilt auch jede andere sonst in Betracht kommende Rechtsgrundlage einer Körperschaft.“
* **§ 41 Abs 2 BAO:** „Eine ausreichende Bindung der Vermögensverwendung im Sinn des § 39 Abs. 1 Z 5 liegt vor, wenn der
  Zweck, für den das Vermögen bei Auflösung der Körperschaft oder bei Wegfall ihres bisherigen Zweckes zu verwenden ist,
  in der Satzung (Abs. 1) so genau bestimmt wird, daß auf Grund der Satzung geprüft werden kann, ob der Verwendungszweck
  als gemeinnützig, mildtätig oder kirchlich anzuerkennen ist.“
* **§ 41 Abs 3 BAO:** „Wird eine Satzungsbestimmung, die eine Voraussetzung der Abgabenbegünstigung betrifft,
  nachträglich geändert, ergänzt, eingefügt oder aufgehoben, so hat dies die Körperschaft binnen einem Monat jenem
  Finanzamt bekanntzugeben, das für die Festsetzung der Umsatzsteuer der Körperschaft zuständig ist oder es im Falle der
  Umsatzsteuerpflicht der Körperschaft wäre.“
* **§ 41 Abs 4 BAO:** „Erfüllt die Satzung einer bisher als gemeinnützig, mildtätig oder kirchlich behandelten
  Körperschaft die Voraussetzungen des Abs. 1 und 2 nicht, hat die Abgabenbehörde diese Körperschaft aufzufordern, ihre
  Satzung innerhalb von sechs Monaten den Vorgaben dieses Bundesgesetzes anzupassen.“ „Diese Frist kann auf Antrag
  einmalig um maximal sechs Monate verlängert werden.“
* **§ 41 Abs 5 BAO:** „Eine Satzungsänderung gilt rückwirkend auch für Zeiträume davor, wenn“ „aus der Satzung vor deren
  Änderung ein ausschließlich und unmittelbar verfolgter gemeinnütziger, mildtätiger oder kirchlicher Zweck sowie der
  Ausschluss des Gewinnstrebens ersichtlich waren und“ „die tatsächliche Geschäftsführung bereits vor der Änderung der
  nunmehr den Abs. 1 und 2 entsprechenden Satzung entsprochen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Abs 1, 2, 4 und 5 in der heutigen Fassung gelten seit 1. Jänner 2024 (§ 323 Abs 80 BAO, BGBl. I Nr. 188/2023); die
Abs 4 und 5 sind neu. Die Anzeige bei Landes- und Gemeindeabgaben regelt § 41a (`BAO.Gemeinnuetzigkeit34`).

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §41" --gericht Vwgh` (58 Treffer, die ersten zehn als Liste gesichtet).
* **VwGH 2010/15/0082** (ECLI:AT:VWGH:2013:2010150082.X06): »Satzungsänderungen kommt keine Rückwirkung zu«
  (Rechtslage vor 2024; `bao_rueckwirkung41`).

## Befunde

* **Eine geänderte Satzungsbestimmung ist binnen eines Monats zu melden (`bao_anzeige41_beispiele`).**
* **Seit 2024 gibt es sechs Monate zur Anpassung, auf Antrag einmal um höchstens sechs Monate verlängerbar, und eine
  Änderung kann zurückwirken; davor nicht (`bao_anpassung41_beispiele`, `bao_rueckwirkung41_beispiele`).**

**Annahmen:** Zeiten sind Tage. Die Monatsfrist des Abs 3 läuft ab dem Tag der Änderung; die Sechs-Monats-Frist des
Abs 4 ab dem Zugang der Aufforderung (§ 108 BAO samt Verschiebung). Die Verlängerung wird in ganzen Monaten gezählt, und
die ganze Frist läuft ab dem Zugang der Aufforderung (Lesart; zählte die Verlängerung erst ab dem verschobenen ersten
Ende, läge das Ende später). Abs 5 gilt für Änderungen ab 2024 (Lesart: § 323 Abs 80 nennt nur das Inkrafttreten).

## Nicht modelliert

* Ob die Satzung eine Betätigung ‚ausdrücklich‘ vorsieht und ‚genau‘ umschreibt, ist eine Wertung.
* Wann eine Änderung der Satzung vorliegt und ob der Antrag auf Verlängerung rechtzeitig war; dazu sagt der Text nichts.
* Die Folgen für die Vergabe von Stipendien nach § 323 Abs 60 stehen in `BAO.Gemeinnuetzigkeit34`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 BAO (Satzung: Zweck, Vermögensbindung, Anzeige, Anpassungsfrist, Rückwirkung) | `bao_anzeige41_beispiele`, `bao_anpassung41_beispiele`, `bao_rueckwirkung41_beispiele`

namespace AustrianLawLean.BAO.Satzung41

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Fristen (fristEnde)
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag die Fassung des BGBl. I Nr. 188/2023 (§ 323 Abs 80). -/
def bao_satzungReform : Tag := tagNr 2024 1 1

/-! ## Inhalt der Satzung (Abs 1 und 2) -/

/-- § 41 Abs 1 und 2: Entspricht die Satzung? Die Betätigung ist ausdrücklich vorgesehen und genau umschrieben, und der
    Verwendungszweck des Vermögens bei Auflösung oder Zweckwegfall ist prüfbar bestimmt.
    @key p41/abs1
    @key p41/abs2 -/
def bao_satzungEntspricht (ausdruecklichVorgesehen genauUmschrieben vermoegenszweckPruefbar : Wertung) : Wertung :=
  Wertung.und ausdruecklichVorgesehen (Wertung.und genauUmschrieben vermoegenszweckPruefbar)

/-- Jedes der drei Merkmale ist nötig; eine offene Wertung bleibt offen. -/
theorem bao_satzung41_beispiele :
    bao_satzungEntspricht .ja .ja .ja = .ja ∧ bao_satzungEntspricht .nein .ja .ja = .nein ∧
    bao_satzungEntspricht .ja .nein .ja = .nein ∧ bao_satzungEntspricht .ja .ja .nein = .nein ∧
    bao_satzungEntspricht .ja .offen .ja = .offen := by decide

/-! ## Anzeige einer Änderung (Abs 3) -/

/-- § 41 Abs 3: letzter Tag der Bekanntgabe, ein Monat ab der Änderung, nach § 108 BAO mit Verschiebung. -/
def bao_anzeigefrist41 (k : Kalender) (aenderung : Datum) : Tag := fristEnde k (.monate 1) aenderung

/-- Ergebnis der Anzeigeprüfung. -/
inductive Anzeige41 where
  /-- Die geänderte Bestimmung betrifft keine Voraussetzung der Begünstigung. -/
  | nichtErfasst
  /-- Rechtzeitig bekanntgegeben. -/
  | rechtzeitig
  /-- Die Frist läuft noch. -/
  | fristLaeuft
  /-- Nicht binnen eines Monats bekanntgegeben. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- § 41 Abs 3: Wurde eine Änderung, die eine Voraussetzung der Begünstigung betrifft, rechtzeitig bekanntgegeben?
    `stichtag` ist der Tag der Beurteilung.
    @key p41/abs3 -/
def bao_anzeige41 (k : Kalender) (betrifftVoraussetzung : Bool) (aenderung : Datum) (bekannt : Option Tag)
    (stichtag : Tag) : Anzeige41 :=
  if !betrifftVoraussetzung then .nichtErfasst
  else match bekannt with
    | some t => if t ≤ bao_anzeigefrist41 k aenderung then .rechtzeitig else .versaeumt
    | none => if stichtag ≤ bao_anzeigefrist41 k aenderung then .fristLaeuft else .versaeumt

/-- Änderung am 3. November 2026: Ende Donnerstag, 3. Dezember. Änderung am 5. November: der 5. Dezember ist ein Samstag,
    Ende Montag, 7. Dezember. -/
theorem bao_anzeige41_beispiele :
    bao_anzeigefrist41 kalender2026 ⟨2026, 11, 3⟩ = tagNr 2026 12 3 ∧
    bao_anzeigefrist41 kalender2026 ⟨2026, 11, 5⟩ = tagNr 2026 12 7 ∧
    bao_anzeige41 kalender2026 true ⟨2026, 11, 5⟩ (some (tagNr 2026 12 7)) (tagNr 2026 12 26) = .rechtzeitig ∧
    bao_anzeige41 kalender2026 true ⟨2026, 11, 5⟩ (some (tagNr 2026 12 8)) (tagNr 2026 12 26) = .versaeumt ∧
    bao_anzeige41 kalender2026 true ⟨2026, 11, 5⟩ none (tagNr 2026 12 7) = .fristLaeuft ∧
    bao_anzeige41 kalender2026 true ⟨2026, 11, 5⟩ none (tagNr 2026 12 8) = .versaeumt ∧
    bao_anzeige41 kalender2026 false ⟨2026, 11, 5⟩ none (tagNr 2026 12 26) = .nichtErfasst := by decide

/-! ## Anpassungsfrist (Abs 4) -/

/-- § 41 Abs 4: letzter Tag der Anpassung. `none`: vor 2024, oder die Körperschaft wurde bisher nicht als begünstigt
    behandelt, oder die Satzung entspricht schon (dann gibt es keine Aufforderung), oder die bewilligte Verlängerung
    ist länger als sechs Monate.
    @key p41/abs4/satz1
    @key p41/abs4/satz2 -/
def bao_anpassungsfrist41 (k : Kalender) (aufforderung : Datum) (bisherBeguenstigt : Bool) (satzungEntsprach : Wertung)
    (verlaengerungMonate : Nat) : Option Tag :=
  if aufforderung.toTag < bao_satzungReform || !bisherBeguenstigt || satzungEntsprach != .nein ||
      6 < verlaengerungMonate then none
  else some (fristEnde k (.monate (6 + verlaengerungMonate)) aufforderung)

/-- Aufforderung am 3. März 2026: Ende Donnerstag, 3. September; mit sechs Monaten Verlängerung Mittwoch, 3. März 2027.
    Vor 2024, ohne frühere Behandlung, bei entsprechender Satzung oder mehr als sechs Monaten Verlängerung: keine Frist. -/
theorem bao_anpassung41_beispiele :
    bao_anpassungsfrist41 kalender2026 ⟨2026, 3, 3⟩ true .nein 0 = some (tagNr 2026 9 3) ∧
    bao_anpassungsfrist41 kalender2026 ⟨2026, 3, 3⟩ true .nein 6 = some (tagNr 2027 3 3) ∧
    bao_anpassungsfrist41 kalender2026 ⟨2026, 3, 3⟩ true .nein 7 = none ∧
    bao_anpassungsfrist41 kalender2026 ⟨2023, 12, 31⟩ true .nein 0 = none ∧
    (bao_anpassungsfrist41 kalender2026 ⟨2024, 1, 1⟩ true .nein 0).isSome = true ∧
    bao_anpassungsfrist41 kalender2026 ⟨2026, 3, 3⟩ false .nein 0 = none ∧
    bao_anpassungsfrist41 kalender2026 ⟨2026, 3, 3⟩ true .ja 0 = none ∧
    bao_anpassungsfrist41 kalender2026 ⟨2026, 3, 3⟩ true .offen 0 = none := by decide

/-! ## Rückwirkung (Abs 5) -/

/-- Ob eine Satzungsänderung für die Zeit davor gilt. -/
inductive Rueckwirkung where
  /-- Sie gilt auch für die Zeit davor. -/
  | rueckwirkend
  /-- Nach Abs 5 nicht. -/
  | nichtNachDieserBestimmung
  /-- Änderung vor 2024: nach der Rechtsprechung keine Rückwirkung. -/
  | keineNachFruehererRechtslage
  /-- Offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 41 Abs 5: Rückwirkung, wenn Zweck und Gewinnausschluss schon vorher aus der Satzung ersichtlich waren, die
    Geschäftsführung schon vorher der neuen Satzung entsprach und die neue Satzung den Abs 1 und 2 entspricht.
    @key p41/abs5/satz1
    @key p41/abs5/z1
    @key p41/abs5/z2 -/
def bao_rueckwirkung41 (aenderung : Tag) (zweckUndGewinnausschlussErsichtlich geschaeftsfuehrungEntsprach
    neueSatzungEntspricht : Wertung) : Rueckwirkung :=
  if aenderung < bao_satzungReform then .keineNachFruehererRechtslage
  else match Wertung.und zweckUndGewinnausschlussErsichtlich
      (Wertung.und geschaeftsfuehrungEntsprach neueSatzungEntspricht) with
    | .ja => .rueckwirkend
    | .nein => .nichtNachDieserBestimmung
    | .offen => .offen

/-- Alle drei Voraussetzungen und der Stichtag. -/
theorem bao_rueckwirkung41_beispiele :
    bao_rueckwirkung41 (tagNr 2024 1 1) .ja .ja .ja = .rueckwirkend ∧
    bao_rueckwirkung41 (tagNr 2023 12 31) .ja .ja .ja = .keineNachFruehererRechtslage ∧
    bao_rueckwirkung41 (tagNr 2026 1 1) .nein .ja .ja = .nichtNachDieserBestimmung ∧
    bao_rueckwirkung41 (tagNr 2026 1 1) .ja .nein .ja = .nichtNachDieserBestimmung ∧
    bao_rueckwirkung41 (tagNr 2026 1 1) .ja .ja .nein = .nichtNachDieserBestimmung ∧
    bao_rueckwirkung41 (tagNr 2026 1 1) .ja .offen .ja = .offen := by decide

end AustrianLawLean.BAO.Satzung41

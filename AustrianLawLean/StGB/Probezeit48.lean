import AustrianLawLean.BewHG.Anordnung
import AustrianLawLean.StGB.BedingteNachsicht

/-!
# Strafgesetzbuch — Probezeit bei bedingter Entlassung und endgültige Erklärung (§ 48)

Wer vorzeitig aus der Haft oder aus einer Maßnahme entlassen wird, muss sich eine Zeit lang bewähren. § 48 bestimmt, wie lange, und
sagt, was geschieht, wenn die Entlassung nicht widerrufen wird.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 48
(`NOR40250134`) (in Kraft seit 1. März 2023). Ältere Fassung: `NOR40110118` (ab 1. September 2009, Abs 1 gleichlautend).
Die Funktionen antworten ab dem 1. September 2009; Abs 2 wurde 2023 nur begrifflich
angepasst (‚forensisch-therapeutisches Zentrum‘).

Zitate:
* **§ 48 Abs 1 Satz 1 StGB:** „Die Probezeit bei der bedingten Entlassung aus einer Freiheitsstrafe ist mit mindestens einem Jahr und höchstens drei Jahren zu bemessen.“
* **§ 48 Abs 2 Satz 1 StGB:** „Die Probezeit bei der Entlassung aus einem forensisch-therapeutischen Zentrum und aus einer Anstalt für gefährliche Rückfallstäter beträgt zehn Jahre, ist die der Unterbringung zugrunde liegende strafbare Handlung aber mit keiner strengeren Strafe als einer Freiheitsstrafe von zehn Jahren bedroht, nur fünf Jahre.“
* **§ 48 Abs 2 Satz 2 StGB:** „Bei der Entlassung aus einer Anstalt für entwöhnungsbedürftige Rechtsbrecher ist die Probezeit mindestens mit einem und höchstens mit fünf Jahren zu bestimmen.“
* **§ 48 Abs 3 Satz 1 StGB:** „Wird die bedingte Nachsicht des Strafrestes oder die bedingte Entlassung aus einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme nicht widerrufen, so ist sie für endgültig zu erklären.“
* **§ 48 Abs 3 Satz 2 StGB:** „Fristen, deren Lauf beginnt, sobald die Strafe vollstreckt oder die vorbeugende Maßnahme vollzogen ist, sind in einem solchen Fall ab der bedingten Entlassung aus der Strafe oder aus der vorbeugenden Maßnahme zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 25. Dezember 2026: ‚StGB § 48‘ 15 Treffer (die ersten zehn gelesen). Nicht abgefragt: VwGH, VfGH.

* **OGH RS0131913** (`ECLI:AT:OGH0002:2018:RS0131913`): »kommt es für die Frage, ob nach § 48 Abs 1 dritter Satz zweiter Fall StGB zwingend eine Probezeit von fünf Jahren anzuordnen ist, darauf an, ob die zur aktuellen Strafe führenden Schuldsprüche auch einen solchen wegen einer im zehnten Abschnitt des Strafgesetzbuches enthaltenen strafbaren Handlung enthalten« (Sinn der Eingabe ‚Sexualdelikt‘ bei Konkurrenz)
* **OGH RS0131740** (`ECLI:AT:OGH0002:2017:RS0131740`): »Es genügt, wenn die Summe von bedingtem und unbedingtem Strafteil jenseits dieser Grenze liegt« (die Grenze von einem Jahr misst an der ganzen verhängten Strafe)
* **OGH RS0091977** (`ECLI:AT:OGH0002:1989:RS0091977`): die verkürzte Probezeit von fünf Jahren »gilt ungeachtet dessen, daß darin auf "strafbare Handlungen" als Anlaßtaten abgestellt wird, auch für die bedingte Entlassung aus dem Vollzug von nach § 21 Abs 1 StGB angeordneten Anstaltseinweisungen.«

## Spannungen

**Wortlautfragen:**

* **Kurzer Strafrest.** OGH RS0091885 (1986) sagt, bei einem Strafrest unter einem Jahr dürfe die Probezeit nicht höher als ein Jahr
  bemessen werden; der Wortlaut nennt ein bis drei Jahre. Der Rechtssatz ist älter als die hier gelesenen Fassungen und wird nicht
  gerechnet.

## Befunde

* **Die lange Probezeit hängt an der Anlasstat, nicht am Entlassungszeitpunkt (`massnahme_beispiele`).** Aus dem
  forensisch-therapeutischen Zentrum fünf statt zehn Jahre, wenn die Anlasstat höchstens mit zehn Jahren bedroht ist.
* **Endgültig erklärt wird nur, was nicht widerrufen ist (`fristbeginn_beispiele`).** Ist widerrufen, sagt Abs 3 über den Fristbeginn
  nichts.

## Annahmen

* Ob eine strafbare Handlung eine gegen die sexuelle Integrität und Selbstbestimmung ist und ob die Behandlung notwendig ist, ist Eingabe.
* Die Strafdrohung der Anlasstat ist als Höchstmaß in Monaten angegeben; lebenslang ist strenger als zehn Jahre.

## Nicht modelliert

* Der Widerruf selbst (§ 53) und die Verlängerung der Probezeit.
* Die Bemessung innerhalb des Rahmens von ein bis drei oder ein bis fünf Jahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 StGB, OGH RS0131913, RS0131740, RS0091977 | `massnahme_beispiele`, `freiheitsstrafe_stimmt_mit_bewhg`, `fristbeginn_beispiele`

namespace AustrianLawLean.StGB.Probezeit48

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)
open AustrianLawLean.BewHG.Anordnung (Strafe ProbezeitRegel probezeit)

/-- Aus welchem Vollzug bedingt entlassen wird. -/
inductive Entlassung where
  /-- Freiheitsstrafe: verhängte Strafe, bedingt erlassener Rest, Sexualdelikt, notwendige Behandlung. -/
  | freiheitsstrafe (strafe : Strafe) (strafrest : Strafzeit) (sexualdelikt behandlung : Bool)
  /-- Forensisch-therapeutisches Zentrum oder Anstalt für gefährliche Rückfallstäter: Höchststrafe der Anlasstat in Monaten,
      `none` bei lebenslang. -/
  | zentrumOderRueckfall (anlasstatHoechstMonate : Option Nat)
  /-- Anstalt für entwöhnungsbedürftige Rechtsbrecher. -/
  | entwoehnung

/-- Erster Tag, ab dem die Funktionen dieses Moduls antworten. -/
def ab : Datum := ⟨2009, 9, 1⟩

/-- § 48 Abs 1 und 2: die Probezeit nach Art der Entlassung; `none` vor dem 1. September 2009 (Grenzen dieses Moduls).
    Für Freiheitsstrafen ist es die Regel aus dem Modul zur Bewährungshilfe.
    @key p48/abs1/satz1, p48/abs1/satz2, p48/abs1/satz3, p48/abs1/satz4, p48/abs2/satz1, p48/abs2/satz2 -/
def probezeit48 (entlassungsTag : Datum) (e : Entlassung) : Option ProbezeitRegel :=
  if entlassungsTag.toTag < ab.toTag then none
  else match e with
    | .freiheitsstrafe strafe rest sexualdelikt behandlung => some (probezeit strafe rest sexualdelikt behandlung)
    | .zentrumOderRueckfall (some m) => some (.fest (if m ≤ 120 then 5 else 10))
    | .zentrumOderRueckfall none => some (.fest 10)
    | .entwoehnung => some (.rahmen 1 5)

/-- § 48 Abs 3: Wird die Entlassung nicht widerrufen, ist sie für endgültig zu erklären; dann beginnen die Fristen, die mit
    Vollstreckung oder Vollzug beginnen, mit der Entlassung. `none`, wenn nicht endgültig zu erklären (dann regelt Abs 3 das nicht).
    @key p48/abs3/satz1, p48/abs3/satz2 -/
def fristbeginn48 (widerrufen : Wertung) (entlassung : Datum) : Option Datum :=
  match AustrianLawLean.StGB.BedingteNachsicht.endgueltig widerrufen with
  | .ja => some entlassung
  | _ => none

/-- **Befund (Freiheitsstrafe):** Für Freiheitsstrafen stimmt das Ergebnis mit § 48 Abs 1 im Modul zur Bewährungshilfe überein. -/
theorem freiheitsstrafe_stimmt_mit_bewhg (s : Strafe) (rest : Strafzeit) (sex beh : Bool) :
    probezeit48 ⟨2026, 12, 25⟩ (.freiheitsstrafe s rest sex beh) = some (probezeit s rest sex beh) := by
  have h : ¬ (Datum.toTag ⟨2026, 12, 25⟩ < ab.toTag) := by decide
  simp only [probezeit48, h, ite_false]

/-- **Befund (Maßnahmen):** Fünf Jahre bis zehn Jahre Höchststrafe, darüber und bei lebenslang zehn; Entwöhnung ein bis fünf. -/
theorem massnahme_beispiele :
    probezeit48 ⟨2026, 12, 25⟩ (.zentrumOderRueckfall (some 120)) = some (.fest 5) ∧
    probezeit48 ⟨2026, 12, 25⟩ (.zentrumOderRueckfall (some 121)) = some (.fest 10) ∧
    probezeit48 ⟨2026, 12, 25⟩ (.zentrumOderRueckfall none) = some (.fest 10) ∧
    probezeit48 ⟨2026, 12, 25⟩ .entwoehnung = some (.rahmen 1 5) := by
  decide

/-- **Befund (Stichtag):** Am 31. August 2009 keine Antwort, am 1. September 2009 schon. -/
theorem stichtag_beispiele :
    probezeit48 ⟨2009, 8, 31⟩ .entwoehnung = none ∧ probezeit48 ⟨2009, 9, 1⟩ .entwoehnung = some (.rahmen 1 5) ∧
    probezeit48 ⟨2026, 12, 25⟩ (.freiheitsstrafe .lebenslang ⟨0, 0⟩ false false) = some (.fest 10) := by
  decide

/-- **Befund (Fristbeginn):** Ohne Widerruf laufen die Fristen ab der Entlassung; sonst sagt Abs 3 nichts. -/
theorem fristbeginn_beispiele :
    fristbeginn48 .nein ⟨2026, 3, 1⟩ = some ⟨2026, 3, 1⟩ ∧ fristbeginn48 .ja ⟨2026, 3, 1⟩ = none ∧
    fristbeginn48 .offen ⟨2026, 3, 1⟩ = none := by
  decide

end AustrianLawLean.StGB.Probezeit48

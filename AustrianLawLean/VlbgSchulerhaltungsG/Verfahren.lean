import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VlbgSchulerhaltungsG.Beitraege

/-!
# Vorarlberger Schulerhaltungsgesetz: Beitragsverfahren (§ 22 Abs 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: § 22 (`LVB40036090`, seit 1. Jänner 2019, LGBl. Nr. 44/2013 und 45/2018). Gesetz: RIS, Landesrecht Vorarlberg,
Schulerhaltungsgesetz, Gesetzesnummer `20000206`. Die Beiträge selbst: `VlbgSchulerhaltungsG/Beitraege.lean`. § 22 regelt das
Verfahren nur, wenn keine rechtsgültige Vereinbarung besteht (§ 20 Abs 7); `anspruchVerfallen` und `faellig` nehmen die
Vereinbarung als Eingabe, die Funktionen zu den einzelnen Fristen setzen voraus, dass keine besteht.

## Geltungsbeginn

* Abs 1 und 2 (Bekanntgabe und Verfall) lauten seit 1. Jänner 2014 gleich (`LVB40002973`, dann `LVB40036090`); gerechnet wird
  ab dem Kalenderjahr 2013, für frühere Jahre `offen`.
* Abs 3 und 4 haben sich mit 1. Jänner 2019 geändert (bis dahin entschied der Schulerhalter mit Bescheid); gerechnet wird für
  Zustellungen ab 1. Jänner 2019, für frühere `offen`.
* Frühjahr 2020: Die Einwendungen sind beim Schulerhalter zu erheben. Ob die COVID-19-Gesetze diese Frist verlängert haben,
  ist nicht geprüft; eine verspätete Einwendung, deren Frist die Zeit vom 22. März bis 30. April 2020
  berührt, ist `offen`. Die Wartezeit bis zur Fälligkeit (Abs 4) ist keine Verfahrensfrist. Die Bekanntgabefrist für 2019
  endete vor dem 22. März 2020.

## Lesarten

* **Zwei Monate (Lesart):** Die Frist nach Abs 1 endet am letzten Tag des Februars.
* **Freier Tag am Fristende (offene Lesart):** Das Gesetz regelt nicht, ob ein Ende auf einem Samstag, Sonntag oder Feiertag
  verschoben wird (Bekanntgabe, Einwendungen, Antrag). Beide Enden werden gerechnet (rechnerisch und nach Art 5 EuFrÜb);
  dazwischen ist das Ergebnis `offen`.
* **AVG (offen):** § 33 nimmt die Aufgaben des Schulerhalters nach § 22 vom eigenen Wirkungsbereich der Gemeinde aus; ob für
  die Fristen das AVG gilt (Verschiebung, Postlauf), ist nicht geklärt. Jeder `tag` ist der Tag des Zugangs.
* **Ein Monat (Lesart):** Die Einwendungsfrist endet am gleich bezeichneten Tag des Folgemonats (§ 902 Abs 2 ABGB).
* **Monat für die Einigung (Lesart):** Er beginnt mit den Einwendungen.
* **Sechs Wochen:** 42 Tage ab dem maßgebenden Tag; fällig ab dem Tag danach. Endet die Zeit auf einem freien Tag, ist offen,
  ob sich auch die Fälligkeit verschiebt.
* **Zahlungsaufforderung:** Nicht schriftlich ist keine Bekanntgabe nach Abs 1. Fehlt ein Pflichtinhalt, ordnet das Gesetz keine
  Rechtsfolge an: `offen`.

## Rechtsprechung

Suche im RIS nach der Norm bei OGH, VwGH und VfGH: 0 Rechtssätze (1. Jänner 2027). Die Entscheidung LVwG-339-1/2020-R9
betrifft § 20 Abs 5 (siehe `Beitraege`); zu den Fristen des § 22 sagt sie nichts.

## Befunde

* Eine Zahlungsaufforderung für 2026, die am Montag, dem 1. März 2027, zugeht, ist weder sicher rechtzeitig noch sicher
  verspätet: Die Frist endet rechnerisch am Sonntag (`bekanntgabe_am_ersten_maerz_offen`).
* Rechtzeitige Einwendungen schieben die Fälligkeit hinaus, verspätete nicht (`verspaetete_einwendungen_schieben_nicht`).

## Nicht modelliert

@nicht-modelliert 20000206/p22/t1: Überschrift des § 22, kein Normsatz.
@nicht-modelliert 20000206/p22/abs5: Eintreibung im Verwaltungsweg (Zahlungsaufforderung oder schriftliche Vereinbarung gilt als Rückstandsausweis); keine Frist und keine Rechenregel.

* Abs 3: Die Entscheidung der Bildungsdirektion in der Sache; modelliert sind nur die Fristen.
-/

-- Modultabelle: Vorarlberger Schulerhaltungsgesetz: Bekanntgabe binnen zwei Monaten und Verfall, Einwendungen binnen einem Monat, Antrag an die Bildungsdirektion, Fälligkeit nach sechs Wochen | `bekanntgabeRechtzeitig`, `einwendungenRechtzeitig`, `faellig`

namespace AustrianLawLean.VlbgSchulerhaltungsG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.VlbgSchulerhaltungsG.Beitraege (Vereinbarung nachGesetz)

/-- Das Ende einer Frist, deren Verschiebung das Gesetz nicht regelt: zwischen dem rechnerischen Tag und dem nach Art 5 EuFrÜb
    verschobenen (Karfreitag offen). -/
def endeOffen (rechnerisch : Datum) : Ende :=
  Ende.aus (Datum.toTag rechnerisch) (Regel.zivilrecht.ende argKalender (Datum.toTag rechnerisch)).spaet

/-- Die Zahlungsaufforderung. -/
structure Aufforderung where
  /-- Tag der Zustellung. -/
  zustellung : Datum
  /-- Schriftlich (Abs 1 Satz 1). -/
  schriftlich : Bool
  /-- Höhe, Aufteilungsschlüssel, Hinweis auf die Fälligkeit und Belehrung über die Einwendungen sind enthalten (Abs 1 Satz 2). -/
  inhalt : Wertung
  deriving DecidableEq, Repr

/-- @key p22/abs1 — Vorausgesetzt: keine maßgebende Vereinbarung. Ist die Bekanntgabe durch diese Aufforderung für das Kalenderjahr `jahr` rechtzeitig erfolgt? „Binnen zwei
    Monaten nach Ablauf jeden Kalenderjahres“, „mittels schriftlicher Zahlungsaufforderung“. Vor Ablauf des Jahres sagt der Text
    nichts (`offen`); ein fehlender Pflichtinhalt ist `offen`. -/
def bekanntgabeRechtzeitig (jahr : Nat) (a : Aufforderung) : Wertung :=
  if jahr < 2013 || Datum.le a.zustellung ⟨jahr, 12, 31⟩ then .offen
  else Wertung.und
    (Wertung.und ((endeOffen ⟨jahr + 1, 2, Datum.tageImMonat (jahr + 1) 2⟩).rechtzeitig (Datum.toTag a.zustellung))
      (Wertung.ofBool a.schriftlich))
    (match a.inhalt with | .ja => .ja | _ => .offen)

/-- @key p22/abs2 — `ja`: Der Anspruch ist verfallen. Ist eine Vereinbarung maßgebend (oder das offen), sagt § 22 dazu nichts
    (`offen`). Beurteilt wird die eine übergebene Aufforderung; eine andere rechtzeitige gibt es nicht (Annahme). -/
def anspruchVerfallen (v : Vereinbarung) (jahr : Nat) (a : Aufforderung) : Wertung :=
  match nachGesetz v with
  | .ja => Wertung.nicht (bekanntgabeRechtzeitig jahr a)
  | _ => .offen

/-- @key p22/abs3 — Sind Einwendungen am Tag `tag` rechtzeitig? „binnen einem Monat nach Zustellung“. Vorausgesetzt sind eine
    schriftliche Zahlungsaufforderung und keine maßgebende Vereinbarung. -/
def einwendungenRechtzeitig (zustellung tag : Datum) : Wertung :=
  if zustellung.jahr < 2019 || Datum.lt tag zustellung then .offen
  else match (endeOffen (Datum.plusMonate zustellung 1)).rechtzeitig (Datum.toTag tag) with
    | .nein =>
      if Datum.le ⟨2020, 2, 21⟩ zustellung && Datum.le zustellung ⟨2020, 4, 30⟩ then .offen else .nein
    | w => w

/-- @key p22/abs3 — Kann am Tag `tag` der Antrag auf Entscheidung der Bildungsdirektion gestellt werden, wenn es bis dahin keine
    schriftliche Einigung gibt? Vorausgesetzt sind rechtzeitige Einwendungen zur Zustellung am `zustellung` (Lesart). „Können sich die Gemeinde und der gesetzliche Schulerhalter innerhalb eines Monats nicht
    schriftlich einigen“: erst nach Ablauf des Monats ab den Einwendungen am `einwendung`. -/
def antragMoeglich (zustellung einwendung tag : Datum) : Wertung :=
  Wertung.und (einwendungenRechtzeitig zustellung einwendung)
    (Wertung.nicht ((endeOffen (Datum.plusMonate einwendung 1)).rechtzeitig (Datum.toTag tag)))

/-- Wie das Verfahren über Einwendungen steht. -/
inductive Ausgang where
  /-- Weder Einigung noch rechtskräftige Entscheidung. -/
  | anhaengig
  /-- Schriftliche Einigung am `tag`. -/
  | einigung (tag : Datum)
  /-- Entscheidung der Bildungsdirektion, rechtskräftig am `tag`. -/
  | entscheidung (tag : Datum)
  deriving DecidableEq, Repr

/-- Die Einwendungen der Gemeinde. -/
inductive Einwendungen where
  | keine
  | erhoben (tag : Datum) (ausgang : Ausgang)
  deriving DecidableEq, Repr

/-- Sind am Tag `tag` sechs Wochen (42 Tage) seit `ab` abgelaufen? -/
def sechsWochenUm (ab tag : Datum) : Wertung :=
  Wertung.nicht ((endeOffen (Datum.plusTage ab 42)).rechtzeitig (Datum.toTag tag))

/-- Die Fälligkeit, wenn rechtzeitig Einwendungen am `am` erhoben wurden (Abs 4 Satz 2). Eine Einigung oder Entscheidung vor den
    Einwendungen ist unmöglich (`offen`). -/
def faelligNachEinwendungen (am : Datum) (ausgang : Ausgang) (tag : Datum) : Wertung :=
  match ausgang with
  | .anhaengig => .nein
  | .einigung d => if Datum.lt d am then .offen else sechsWochenUm d tag
  | .entscheidung d => if Datum.lt d am then .offen else sechsWochenUm d tag

/-- @key p22/abs4 — Ist der Beitrag am Tag `tag` fällig? Satz 1: sechs Wochen nach der Zustellung; Satz 2: bei rechtzeitigen
    Einwendungen sechs Wochen ab schriftlicher Einigung oder Rechtskraft. Ist offen, ob die Einwendungen rechtzeitig waren, zählt
    nur, was beide Fälle gleich ergeben. Vorausgesetzt ist, dass eine Einigung oder Entscheidung einen Beitrag offen lässt. Ohne rechtzeitige Bekanntgabe wird nichts fällig. Ist eine Vereinbarung maßgebend (oder
    das offen), sagt § 22 zur Fälligkeit nichts (`offen`). -/
def faellig (v : Vereinbarung) (jahr : Nat) (a : Aufforderung) (e : Einwendungen) (tag : Datum) : Wertung :=
  if a.zustellung.jahr < 2019 then .offen
  else if nachGesetz v != .ja then .offen
  else Wertung.und (bekanntgabeRechtzeitig jahr a)
    (match e with
     | .keine => sechsWochenUm a.zustellung tag
     | .erhoben am ausgang =>
       match einwendungenRechtzeitig a.zustellung am with
       | .ja => faelligNachEinwendungen am ausgang tag
       | .nein => sechsWochenUm a.zustellung tag
       | .offen =>
         if sechsWochenUm a.zustellung tag = faelligNachEinwendungen am ausgang tag then sechsWochenUm a.zustellung tag
         else .offen)

/-! ## Sätze -/

/-- Muster: schriftliche, vollständige Aufforderung, zugestellt am 15. Februar 2027. -/
def musterAufforderung : Aufforderung := ⟨⟨2027, 2, 15⟩, true, .ja⟩

/-- Am Montag nach dem Sonntag, an dem die zwei Monate rechnerisch enden, ist die Rechtzeitigkeit offen. -/
theorem bekanntgabe_am_ersten_maerz_offen :
    bekanntgabeRechtzeitig 2026 { musterAufforderung with zustellung := ⟨2027, 3, 1⟩ } = .offen := by decide +kernel

/-- Verspätete Einwendungen ändern die Fälligkeit nicht, wie immer das Verfahren darüber ausgeht. -/
theorem verspaetete_einwendungen_schieben_nicht (v : Vereinbarung) (jahr : Nat) (a : Aufforderung) (am tag : Datum)
    (o : Ausgang) (h : einwendungenRechtzeitig a.zustellung am = .nein) :
    faellig v jahr a (.erhoben am o) tag = faellig v jahr a .keine tag := by
  simp [faellig, h]

example : faellig .keine 2026 musterAufforderung (.erhoben ⟨2027, 3, 16⟩ .anhaengig) ⟨2027, 3, 30⟩
    = faellig .keine 2026 musterAufforderung .keine ⟨2027, 3, 30⟩ :=
  verspaetete_einwendungen_schieben_nicht .keine 2026 musterAufforderung ⟨2027, 3, 16⟩ ⟨2027, 3, 30⟩ .anhaengig (by decide +kernel)

/-! ## Beispiele -/

example : bekanntgabeRechtzeitig 2026 musterAufforderung = .ja := by decide +kernel
example : bekanntgabeRechtzeitig 2026 { musterAufforderung with zustellung := ⟨2027, 2, 28⟩ } = .ja := by decide +kernel
example : bekanntgabeRechtzeitig 2026 { musterAufforderung with zustellung := ⟨2027, 3, 2⟩ } = .nein := by decide +kernel
example : bekanntgabeRechtzeitig 2026 { musterAufforderung with zustellung := ⟨2027, 1, 1⟩ } = .ja := by decide +kernel
example : bekanntgabeRechtzeitig 2026 { musterAufforderung with zustellung := ⟨2026, 12, 31⟩ } = .offen := by decide +kernel
/-- Schaltjahr: Für 2027 endet die Frist am 29. Februar 2028, einem Dienstag. -/
example : bekanntgabeRechtzeitig 2027 { musterAufforderung with zustellung := ⟨2028, 2, 29⟩ } = .ja := by decide +kernel
example : bekanntgabeRechtzeitig 2027 { musterAufforderung with zustellung := ⟨2028, 3, 1⟩ } = .nein := by decide +kernel
example : bekanntgabeRechtzeitig 2026 { musterAufforderung with schriftlich := false } = .nein := by decide +kernel
example : bekanntgabeRechtzeitig 2026 { musterAufforderung with inhalt := .nein } = .offen := by decide +kernel
/-- Feststehend schlägt offen: verspätet bleibt verspätet, auch bei unvollständigem Inhalt. -/
example : bekanntgabeRechtzeitig 2026 ⟨⟨2027, 3, 2⟩, true, .nein⟩ = .nein := by decide +kernel
example : bekanntgabeRechtzeitig 2012 ⟨⟨2013, 1, 15⟩, true, .ja⟩ = .offen := by decide +kernel
example : bekanntgabeRechtzeitig 2013 ⟨⟨2014, 1, 15⟩, true, .ja⟩ = .ja := by decide +kernel

example : anspruchVerfallen .keine 2026 { musterAufforderung with zustellung := ⟨2027, 3, 2⟩ } = .ja := by decide +kernel
example : anspruchVerfallen .keine 2026 musterAufforderung = .nein := by decide +kernel
example : anspruchVerfallen (.schriftlich .ja) 2026 { musterAufforderung with zustellung := ⟨2027, 3, 2⟩ } = .offen := by decide +kernel

/-- Zustellung 15. Februar 2027: Der Monat endet am Montag, 15. März. -/
example : einwendungenRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 3, 15⟩ = .ja := by decide +kernel
example : einwendungenRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel
/-- Ende am Sonntag, 7. März 2027: Der Montag ist offen, der Dienstag verspätet. -/
example : einwendungenRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 3, 8⟩ = .offen := by decide +kernel
example : einwendungenRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel
/-- Ein Monat ab dem 31. Jänner 2027 endet am Sonntag, 28. Februar. -/
example : einwendungenRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = .ja := by decide +kernel
example : einwendungenRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 5⟩ = .offen := by decide +kernel
/-- Vor der Zustellung gibt es nichts, wogegen Einwendungen erhoben werden. -/
example : einwendungenRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 2, 14⟩ = .offen := by decide +kernel
example : einwendungenRechtzeitig ⟨2018, 12, 10⟩ ⟨2018, 12, 11⟩ = .offen := by decide +kernel

example : antragMoeglich ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel
example : antragMoeglich ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .ja := by decide +kernel
example : antragMoeglich ⟨2027, 2, 15⟩ ⟨2027, 3, 16⟩ ⟨2027, 5, 1⟩ = .nein := by decide +kernel
example : antragMoeglich ⟨2018, 2, 1⟩ ⟨2018, 3, 1⟩ ⟨2018, 5, 1⟩ = .offen := by decide +kernel

/-- Sechs Wochen ab 15. Februar 2027 enden am 29. März (Ostermontag); am 30. März offen, ab 31. März fällig. -/
example : faellig .keine 2026 musterAufforderung .keine ⟨2027, 3, 29⟩ = .nein := by decide +kernel
example : faellig .keine 2026 musterAufforderung .keine ⟨2027, 3, 30⟩ = .offen := by decide +kernel
example : faellig .keine 2026 musterAufforderung .keine ⟨2027, 3, 31⟩ = .ja := by decide +kernel
example : faellig .keine 2026 musterAufforderung (.erhoben ⟨2027, 3, 1⟩ .anhaengig) ⟨2027, 6, 1⟩ = .nein := by decide +kernel
/-- Einigung am 1. April 2027: fällig sechs Wochen später, ab 14. Mai. -/
example : faellig .keine 2026 musterAufforderung (.erhoben ⟨2027, 3, 1⟩ (.einigung ⟨2027, 4, 1⟩)) ⟨2027, 5, 13⟩ = .nein := by decide +kernel
example : faellig .keine 2026 musterAufforderung (.erhoben ⟨2027, 3, 1⟩ (.einigung ⟨2027, 4, 1⟩)) ⟨2027, 5, 14⟩ = .ja := by decide +kernel
example : faellig .keine 2026 musterAufforderung (.erhoben ⟨2027, 3, 1⟩ (.entscheidung ⟨2027, 7, 1⟩)) ⟨2027, 8, 13⟩ = .ja := by
  decide +kernel
/-- Offene Rechtzeitigkeit der Einwendungen (Montag nach Sonntag): offen, wo die beiden Fälle verschieden ausgehen. -/
example : faellig .keine 2026 { musterAufforderung with zustellung := ⟨2027, 2, 7⟩ } (.erhoben ⟨2027, 3, 8⟩ .anhaengig) ⟨2027, 4, 1⟩
    = .offen := by decide +kernel
example : faellig .keine 2026 { musterAufforderung with zustellung := ⟨2027, 2, 7⟩ } (.erhoben ⟨2027, 3, 8⟩ .anhaengig) ⟨2027, 3, 1⟩
    = .nein := by decide +kernel
example : faellig .keine 2026 musterAufforderung (.erhoben ⟨2027, 3, 1⟩ (.einigung ⟨2027, 2, 1⟩)) ⟨2027, 5, 14⟩ = .offen := by
  decide +kernel
/-- Verspätet bekannt gegeben: nichts wird fällig. -/
example : faellig .keine 2026 { musterAufforderung with zustellung := ⟨2027, 3, 2⟩ } .keine ⟨2027, 5, 1⟩ = .nein := by decide +kernel
example : faellig (.schriftlich .ja) 2026 musterAufforderung .keine ⟨2027, 3, 30⟩ = .offen := by decide +kernel
example : faellig .keine 2017 ⟨⟨2018, 1, 15⟩, true, .ja⟩ .keine ⟨2018, 6, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.VlbgSchulerhaltungsG.Verfahren

import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Digitale Plattformen-Meldepflichtgesetz: Fristen (DPMG §§ 7, 8, 10, 14, 16, 20, 22)

Gesetz: Digitale Plattformen-Meldepflichtgesetz – DPMG, Gesetzesnummer 20011970 (RIS), in Kraft seit 1. 1. 2023 (§ 35 Abs 1).
Fassung: RIS, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `20011970`. Die hier gerechneten Paragraphen: § 7
(`NOR40246126`), § 8 (`NOR40246127`), § 10 (`NOR40246129`), § 14 (`NOR40246133`), § 16 (`NOR40246135`), § 20 (`NOR40246139`), § 22
(`NOR40246141`). Sie stehen seit 1. 1. 2023 unverändert. Das Gesetz ist die Umsetzung der
Richtlinie (EU) 2021/514 (§ 1 Abs 1).

Das Modul rechnet **bis wann** ein Plattformbetreiber sich registrieren muss (§ 7 Abs 1; nur Betreiber nach § 4 Abs 4 Z 2, die sich im Inland registrieren), bis wann eine Änderung zu melden ist
(§ 8 Abs 2), was nach Mahnungen an Anbieter und Betreiber folgt (§ 10 Abs 2, § 20), bis wann die Meldung eines Meldezeitraums beim Finanzamt eingehen muss (§ 14 Abs 3), bis wann der Nachweis einer
Befreiung kommt (§ 16 Abs 1) und bis wann die Sorgfaltspflichten abgeschlossen sind (§ 22).

**Zählweise:** Ein Meldezeitraum ist das Kalenderjahr (§ 6 Z 6, Fassung in Kraft). „Innerhalb eines Monats“ (§ 7 Abs 1, § 8 Abs 2)
endet am gleichen Tag des Folgemonats; fehlt dieser Tag, am letzten Tag dieses Monats (§ 108 Abs 2 BAO, Wortlaut in Kraft am 30. 12. 2026).

**Verschiebung:** DPMG § 2 Abs 2 wendet die BAO sinngemäß an, soweit das Gesetz nichts anderes bestimmt. Fällt das rechnerische Ende auf
einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, endet die Frist am nächsten Tag, der keiner dieser Tage ist
(§ 108 Abs 3 BAO). Das Modul rechnet das so. Ob die Verschiebung für jede Pflicht des DPMG gilt, ist eine Auslegung aus § 2 Abs 2 und
nicht ausdrücklich im Gesetz; sie ist im Kopf benannt, damit man sie prüfen kann.

Das Modul rechnet keine Fristen von Hand; die Verschiebung kommt aus `Grundlagen.Fristende`.

Die COVID-19-Hemmung 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) betrifft nur Fristen, die 2020 liefen. Alle hier gerechneten Fristen beginnen
nicht vor 2023 (§ 35 Abs 1); die Hemmung greift hier nicht.

## Geltungsbeginn

Die Funktionen gelten für Meldezeiträume und Tage ab 1. 1. 2023 (§ 35 Abs 1). Für frühere Jahre und Tage geben sie `none` aus
(`geltungsbeginn`, `endeBao108`, `meldefristEnde`, `nachweisEnde`, `sorgfaltEnde`, `meldungRechtzeitig`). Die Übergangsbestimmungen
(§ 35 Abs 2: §§ 6, 11, 13 in der Fassung BGBl. I Nr. 96/2025 ab 1. 1. 2026) betreffen keine der hier gerechneten Stellen.

## Nicht modelliert

* § 7 Abs 2 (Registrierung nach Wegfall der Freistellung, Monat ab Wegfall): gleiche Monatsregel wie Abs 1, nicht gesondert gerechnet.
* § 10 Abs 1 und § 20: ob eine Mahnung schriftlich und richtig zugegangen ist. Die Funktionen setzen ordnungsgemäße Mahnungen voraus.
* § 22 Abs 2 erfasst nur die Verfahren nach §§ 17, 18 Abs 2 und 3, 19 bis 21. Die Erhebung nach § 18 Abs 1 bleibt beim 31. 12. des
  ersten Meldezeitraums: dafür `bestand := false` eingeben.
* § 15 Abs 3 (Löschung zehn Jahre nach dem Meldezeitraum), § 23 (36 Monate), § 27 (Informationsaustausch binnen zwei Monaten).

@nicht-modelliert 20011970/p7/abs1/satz1: Wahl des Mitgliedstaats der Registrierung; Annahme Registrierung im Inland.
@nicht-modelliert 20011970/p7/abs2: Registrierung nach Wegfall einer Freistellung nach § 4 Abs 3; nicht gerechnet.
@nicht-modelliert 20011970/p7/abs3: Folgen der unterlassenen Registrierung; nicht gerechnet.
@nicht-modelliert 20011970/p7/abs4: Vorgehen des Finanzamts.
@nicht-modelliert 20011970/p7/abs5: Verordnungsermächtigung.
@nicht-modelliert 20011970/p8/abs1: Inhalt der Registrierung (Angabenliste).
@nicht-modelliert 20011970/p10/abs1: Zwei Mahnungen durch das Finanzamt und deren Versand per E-Mail.
@nicht-modelliert 20011970/p10/abs2/satz2: Form des Widerrufs.
@nicht-modelliert 20011970/p14/abs2: Sonderregel für Betreiber nach § 4 Abs 4 Z 2; nicht gerechnet.
@nicht-modelliert 20011970/p14/abs3/satz2: Form der Übermittlung.
@nicht-modelliert 20011970/p14/abs3/satz3: Verordnungsermächtigung.
@nicht-modelliert 20011970/p16/abs1/satz1: Voraussetzungen des Nachweises; nur die Frist ist gerechnet.
@nicht-modelliert 20011970/p16/abs2: Wahl des Mitgliedstaats; nicht gerechnet.
@nicht-modelliert 20011970/p16/abs3: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

set_option maxRecDepth 8000

namespace AustrianLawLean.DPMG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Ende fristendeBao108)

/-- Ein Kalenderdatum (Jahr, Monat, Tag). -/
def dat (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

/-- Der erste Tag, an dem das Gesetz gilt (§ 35 Abs 1). Vor ihm gibt es keine Frist nach diesem Gesetz: alle Funktionen geben dann `none` aus. -/
def geltungsbeginn : Datum := dat 2023 1 1

/-- Das Ende einer Frist mit dem rechnerischen letzten Tag `rechnerisch` nach § 108 Abs 3 BAO (sinngemäß, § 2 Abs 2): fällt er auf einen
    freien Tag, endet die Frist am nächsten Werktag. `none` vor dem Geltungsbeginn. -/
def endeBao108 (rechnerisch : Datum) : Option Ende :=
  if Datum.le geltungsbeginn rechnerisch then some (Ende.am (fristendeBao108 rechnerisch).toTag) else none

/-- Eine Monatsfrist ab dem Tag `ab`: am gleichen Tag des Folgemonats, fehlt er, am letzten Tag dieses Monats (§ 108 Abs 2 BAO). -/
def monatsfrist (ab : Datum) : Datum := Datum.plusMonate ab 1

/-! ## § 7 Abs 1 und § 8 Abs 2: Registrierung und Änderung -/

/-- § 7 Abs 1 Satz 2: rechnerischer letzter Tag der Registrierung für einen Plattformbetreiber nach § 4 Abs 4 Z 2, der sich im Inland
    registriert (beides vorausgesetzt) und dessen Tätigkeit am `aufnahme` begann.
    Bis einschließlich 31. 12. 2022 gilt der 31. 1. 2023; bei einer Aufnahme nach dem 31. 12. 2022 ein Monat ab der Aufnahme.
    @key 20011970/p7/abs1/satz2 -/
def registrierungRechnerisch (aufnahme : Datum) : Datum :=
  if Datum.le aufnahme (dat 2022 12 31) then dat 2023 1 31 else monatsfrist aufnahme

/-- Das Ende der Registrierungsfrist nach § 7 Abs 1 (Verschiebung nach § 108 Abs 3 BAO). -/
def registrierungEnde (aufnahme : Datum) : Option Ende :=
  endeBao108 (registrierungRechnerisch aufnahme)

/-- § 8 Abs 2: Jede Änderung einer Registrierungsangabe ist innerhalb eines Monats mitzuteilen. Rechnerischer letzter Tag.
    @key 20011970/p8/abs2 -/
def aenderungRechnerisch (aenderung : Datum) : Datum :=
  monatsfrist aenderung

/-- Das Ende der Änderungsmeldung nach § 8 Abs 2. -/
def aenderungEnde (aenderung : Datum) : Option Ende :=
  endeBao108 (aenderungRechnerisch aenderung)

/-! ## § 14 Abs 3: Meldung beim Finanzamt -/

/-- § 14 Abs 3: Die Meldung für den Meldezeitraum `jahr` (Kalenderjahr) ist bis spätestens 31. Jänner des folgenden Kalenderjahres zu übermitteln.
    @key 20011970/p14/abs3/satz1 -/
def meldefristRechnerisch (jahr : Nat) : Datum := Datum.plusJahre (dat jahr 1 31) 1

/-- Das Ende der Meldefrist nach § 14 Abs 3 für den Meldezeitraum `jahr`. `none` für Meldezeiträume vor 2023. -/
def meldefristEnde (jahr : Nat) : Option Ende :=
  if decide (2023 ≤ jahr) then endeBao108 (meldefristRechnerisch jahr) else none

/-- Ist eine Meldung für den Meldezeitraum `jahr`, die am Tag `eingang` beim Finanzamt eingeht, rechtzeitig? `ja` bis zum Ende, `nein` nach
    dem Ende; `none`, wenn für diesen Meldezeitraum oder Tag keine Frist nach diesem Gesetz gilt. -/
def meldungRechtzeitig (jahr : Nat) (eingang : Datum) : Option Wertung.Wertung :=
  if Datum.le geltungsbeginn eingang then (meldefristEnde jahr).map (fun e => e.rechtzeitig eingang.toTag) else none

/-! ## § 16 Abs 1: Nachweis der Befreiung -/

/-- § 16 Abs 1: Der Nachweis, dass eine Meldung schon in einem anderen Staat erfolgt ist, ist bis 15. Februar des folgenden Meldezeitraums
    zu erbringen. Rechnerischer letzter Tag.
    @key 20011970/p16/abs1/satz2 -/
def nachweisRechnerisch (jahr : Nat) : Datum := Datum.plusJahre (dat jahr 2 15) 1

/-- Das Ende der Nachweisfrist nach § 16 Abs 1. `none` für Meldezeiträume vor 2023. -/
def nachweisEnde (jahr : Nat) : Option Ende :=
  if decide (2023 ≤ jahr) then endeBao108 (nachweisRechnerisch jahr) else none

/-! ## § 22: Abschluss der Sorgfaltspflichten -/

/-- § 22 Abs 2 Satz 1: Für Anbieter, die am 1. 1. 2023 (oder bei Beginn der Betreiberpflicht) bereits auf der Plattform registriert waren,
    endet die Frist für die Verfahren nach §§ 17, 18 Abs 2 und 3, 19, 20, 21 erst am 31. 12. des **zweiten** Meldezeitraums. Das
    Modul gibt das Jahr des Fristendes aus: `beginnJahr` ist das erste Meldezeitraum-Jahr des Betreibers, `bestand` die Registrierung
    am Stichtag. Nur der erste Meldezeitraum eines Bestandsanbieters verschiebt sich; ab dem dritten gilt § 22 Abs 1 (Satz 2).
    @key 20011970/p22/abs2/satz1 -/
def sorgfaltJahr (beginnJahr zeitraum : Nat) (bestand : Bool) : Nat :=
  if bestand && decide (zeitraum = beginnJahr) then zeitraum + 1 else zeitraum

/-- § 22 Abs 1 (und Abs 2 für den Bestand): der rechnerische letzte Tag, der 31. 12. des maßgeblichen Jahres.
    @key 20011970/p22/abs1
    @key 20011970/p22/abs2/satz2 -/
def sorgfaltRechnerisch (beginnJahr zeitraum : Nat) (bestand : Bool) : Datum :=
  dat (sorgfaltJahr beginnJahr zeitraum bestand) 12 31

/-- Das Ende der Frist für die Verfahren nach §§ 17, 18 Abs 2 und 3, 19 bis 21 (§ 22). Für die Erhebung nach § 18 Abs 1 `bestand := false`
    eingeben: sie bleibt beim 31. 12. des ersten Meldezeitraums. `none` für Meldezeiträume vor 2023 und vor dem Beginn. -/
def sorgfaltEnde (beginnJahr zeitraum : Nat) (bestand : Bool) : Option Ende :=
  if decide (2023 ≤ beginnJahr && 2023 ≤ zeitraum && beginnJahr ≤ zeitraum) then endeBao108 (sorgfaltRechnerisch beginnJahr zeitraum bestand) else none

/-! ## § 20: Was nach fehlenden Angaben des Anbieters folgt -/

/-- § 20 Abs 1: Der Anbieter hat die fehlenden Angaben spätestens drei Tage nach Ablauf des Meldezeitraums `jahr` vorzulegen, rechnerisch
    am 3. Jänner des Folgejahrs. Ob die Frist an einem freien Tag rückt, ist offen (bis zum 3. 1. `ja`, nach dem verschobenen Tag `nein`).
    `none` für Meldezeiträume vor 2023.
    @key 20011970/p20/abs1 -/
def angabenRechtzeitig (jahr : Nat) (vorgelegt : Datum) : Option Wertung.Wertung :=
  if decide (2023 ≤ jahr) then
    some (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (dat (jahr + 1) 1 3) vorgelegt)
  else none

/-- § 20 Abs 2: Zwei Mahnungen bis 31. Jänner des folgenden Meldezeitraums, mit mindestens sieben Tagen dazwischen. Mahnen darf der
    Betreiber erst, wenn die Frist des Abs 1 abgelaufen ist. Sieben Tage Abstand (Differenz der Daten) sind `offen`: ob ‚dazwischen‘ sieben
    ganze Tage verlangt, sagt der Text nicht. `none` für Meldezeiträume vor 2023.
    @key 20011970/p20/abs2 -/
def mahnungenOrdnungsgemaess (jahr : Nat) (erste zweite : Datum) : Option Wertung.Wertung :=
  if decide (2023 ≤ jahr) then
    (endeBao108 (dat (jahr + 1) 1 31)).map fun e =>
      let nachFrist : Wertung.Wertung :=
        Wertung.Wertung.nicht (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (dat (jahr + 1) 1 3) erste)
      let abstand : Wertung.Wertung :=
        if erste.toTag + 8 ≤ zweite.toTag then .ja else if erste.toTag + 7 = zweite.toTag then .offen else .nein
      Wertung.Wertung.und nachFrist (Wertung.Wertung.und abstand (e.rechtzeitig zweite.toTag))
  else none

/-- Folge des § 20 Abs 3 für den Anbieter. -/
inductive Sperre where
  /-- Die Angaben kamen innerhalb von sieben Tagen: keine Folge. -/
  | keine
  /-- Die 60 Tage laufen noch. -/
  | nochNicht
  /-- Konto schließen und neue Registrierung verhindern, oder die Vergütung einbehalten, solange die Angaben fehlen. -/
  | kontoOderEinbehalt
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 3: `zweite` ist der Tag der zweiten Mahnung, `vorgelegt` der Tag, an dem die Angaben kamen (`none`: gar nicht), `heute` der
    Tag der Beurteilung. Sieben Tage zum Nachreichen, danach 60 Tage ab der zweiten Mahnung bis zur Folge. Ob ein Ende an einem freien Tag
    rückt, ist offen. Kamen die Angaben nach den sieben Tagen, ist `offen`: Nur für den Einbehalt sagt der Text, dass er mit den Angaben
    endet. `none` vor dem Geltungsbeginn.
    @key 20011970/p20/abs3 -/
def folgeNachZweiterMahnung (zweite : Datum) (vorgelegt : Option Datum) (heute : Datum) : Option Sperre :=
  if Datum.le geltungsbeginn zweite then
    some (
      let sieben := zweite.plusTage 7
      let sechzig := zweite.plusTage 60
      match vorgelegt with
      | some v =>
        match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung sieben v with
        | .ja => .keine
        | _ => .offen
      | none =>
        match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung sechzig heute with
        | .ja => .nochNicht
        | .nein => .kontoOderEinbehalt
        | .offen => .offen)
  else none

/-! ## § 10 Abs 2: Widerruf der Registrierung -/

/-- § 10 Abs 2: Hat der Betreiber (§ 4 Abs 4 Z 2) 30 Tage nach der zweiten Mahnung des Finanzamts die Meldung nicht erstattet, ist die
    Registrierung bis spätestens 90 Tage nach der zweiten Mahnung zu widerrufen. `ja`: Widerruf ist geschuldet. `nein`: erfüllt oder die
    30 Tage laufen noch. Ob das Ende an einem freien Tag rückt, ist offen. `none` vor dem Geltungsbeginn.
    @key 20011970/p10/abs2/satz1 -/
def widerrufGeschuldet (zweite : Datum) (erfuelltAm : Option Datum) (heute : Datum) : Option Wertung.Wertung :=
  if Datum.le geltungsbeginn zweite then
    some (Wertung.Wertung.nicht
      (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (zweite.plusTage 30) (erfuelltAm.getD heute)))
  else none

/-- § 10 Abs 2: der rechnerisch letzte Tag, bis zu dem der Widerruf zu erfolgen hat. -/
def widerrufSpaetestens (zweite : Datum) : Datum := zweite.plusTage 90

/-! ## Sätze und Beispiele -/

/-- Zweite Mahnung am Montag, 11. 1. 2027: Nachreichen bis 18. 1. ohne Folge; ohne Angaben läuft die Wartezeit bis 12. 3. (Freitag), ab
    13. 3. muss der Betreiber das Konto schließen oder das Geld einbehalten. -/
theorem sperre_grenzen :
    folgeNachZweiterMahnung (dat 2027 1 11) (some (dat 2027 1 18)) (dat 2027 3 13) = some .keine ∧
    folgeNachZweiterMahnung (dat 2027 1 11) (some (dat 2027 1 19)) (dat 2027 3 13) = some .offen ∧
    folgeNachZweiterMahnung (dat 2027 1 11) none (dat 2027 3 12) = some .nochNicht ∧
    folgeNachZweiterMahnung (dat 2027 1 11) none (dat 2027 3 13) = some .kontoOderEinbehalt ∧
    folgeNachZweiterMahnung (dat 2022 12 31) none (dat 2027 3 13) = none := by decide +kernel

/-- Angaben für 2026: bis Sonntag, 3. 1. 2027 rechtzeitig; am Montag, 4. 1., offen; ab 5. 1. zu spät. -/
theorem angaben_grenzen :
    angabenRechtzeitig 2026 (dat 2027 1 3) = some .ja ∧ angabenRechtzeitig 2026 (dat 2027 1 4) = some .offen ∧
    angabenRechtzeitig 2026 (dat 2027 1 5) = some .nein ∧ angabenRechtzeitig 2022 (dat 2023 1 1) = none := by decide +kernel

/-- Mahnungen für 2026: die erste nach Ablauf der drei Tage, mit mehr als sieben Tagen Abstand, die zweite bis 1. 2. 2027 (31. 1. ist
    Sonntag). -/
theorem mahnungen_grenzen :
    mahnungenOrdnungsgemaess 2026 (dat 2027 1 11) (dat 2027 1 19) = some .ja ∧
    mahnungenOrdnungsgemaess 2026 (dat 2027 1 11) (dat 2027 1 18) = some .offen ∧
    mahnungenOrdnungsgemaess 2026 (dat 2027 1 11) (dat 2027 1 17) = some .nein ∧
    mahnungenOrdnungsgemaess 2026 (dat 2027 1 3) (dat 2027 1 19) = some .nein ∧
    mahnungenOrdnungsgemaess 2026 (dat 2027 1 11) (dat 2027 2 1) = some .ja ∧
    mahnungenOrdnungsgemaess 2026 (dat 2027 1 11) (dat 2027 2 2) = some .nein ∧
    mahnungenOrdnungsgemaess 2022 (dat 2023 1 11) (dat 2023 1 19) = none := by decide +kernel

/-- § 10 Abs 2: zweite Mahnung am 1. 3. 2027; 30 Tage sind der 31. 3. (Mittwoch), 90 Tage der 30. 5. -/
theorem widerruf_grenzen :
    widerrufGeschuldet (dat 2027 3 1) (some (dat 2027 3 31)) (dat 2027 6 1) = some .nein ∧
    widerrufGeschuldet (dat 2027 3 1) (some (dat 2027 4 1)) (dat 2027 6 1) = some .ja ∧
    widerrufGeschuldet (dat 2027 3 1) none (dat 2027 3 31) = some .nein ∧
    widerrufGeschuldet (dat 2027 3 1) none (dat 2027 4 1) = some .ja ∧
    widerrufSpaetestens (dat 2027 3 1) = dat 2027 5 30 ∧
    widerrufGeschuldet (dat 2022 12 31) none (dat 2027 4 1) = none := by decide +kernel

/-- Die Ränder des Geltungsbeginns und das Jahr 2024 (31. 1. 2025 ist ein Freitag). -/
example : angabenRechtzeitig 2023 (dat 2024 1 3) = some .ja ∧
    mahnungenOrdnungsgemaess 2023 (dat 2024 1 11) (dat 2024 1 19) = some .ja ∧
    mahnungenOrdnungsgemaess 2024 (dat 2025 1 3) (dat 2025 1 20) = some .nein ∧
    mahnungenOrdnungsgemaess 2024 (dat 2025 1 4) (dat 2025 1 20) = some .ja ∧
    mahnungenOrdnungsgemaess 2024 (dat 2025 1 11) (dat 2025 1 31) = some .ja ∧
    mahnungenOrdnungsgemaess 2024 (dat 2025 1 11) (dat 2025 2 1) = some .nein ∧
    (folgeNachZweiterMahnung (dat 2023 1 1) none (dat 2023 1 2)).isSome ∧
    (widerrufGeschuldet (dat 2023 1 1) none (dat 2023 1 2)).isSome := by decide +kernel


/-- **Satz:** Eine Meldung, die am Montag, 1. 2. 2027 eingeht, ist für die Meldung 2026 rechtzeitig, weil der 31. 1. 2027 ein Sonntag ist
    und die Frist nach § 108 Abs 3 BAO auf den nächsten Werktag endet. Am 2. 2. 2027 ist sie verspätet. -/
theorem meldung_montag_rechtzeitig :
    meldungRechtzeitig 2026 (dat 2027 2 1) = some Wertung.Wertung.ja ∧
    meldungRechtzeitig 2026 (dat 2027 2 2) = some Wertung.Wertung.nein := by decide

/-- **Beispiel:** Meldezeitraum 2026: die Frist ist der Sonntag, 31. 1. 2027. -/
example : meldefristRechnerisch 2026 = dat 2027 1 31 := by decide
example : meldungRechtzeitig 2026 (dat 2027 1 31) = some Wertung.Wertung.ja := by decide

/-- **Beispiel:** Meldezeitraum 2025: der 31. 1. 2026 ist ein Samstag, die Frist endet am Montag, 2. 2. 2026. -/
example : meldefristEnde 2025 = some (Ende.am (dat 2026 2 2).toTag) := by decide

/-- **Beispiel:** Meldezeitraum 2022 gab es nach diesem Gesetz nicht: `none`. -/
example : meldefristEnde 2022 = none := by decide

/-- **Beispiel:** Nachweis für 2026 bis 15. 2. 2027 (Montag, kein Verschieben). -/
example : nachweisEnde 2026 = some (Ende.am (dat 2027 2 15).toTag) := by decide

/-- **Beispiel:** Aufnahme am 15. 3. 2023: die Monatsfrist endet am 15. 4. 2023 (Samstag), also am Montag, 17. 4. 2023. -/
example : registrierungEnde (dat 2023 3 15) = some (Ende.am (dat 2023 4 17).toTag) := by decide

/-- **Beispiel:** Aufnahme am 31. 1. 2027: die Monatsfrist endet am letzten Tag des Februars (§ 108 Abs 2 BAO), am 28. 2. 2027 (Sonntag),
    also am Montag, 1. 3. 2027. -/
example : monatsfrist (dat 2027 1 31) = dat 2027 2 28 := by decide
example : registrierungEnde (dat 2027 1 31) = some (Ende.am (dat 2027 3 1).toTag) := by decide

/-- **Beispiel:** Änderung am 31. 3. 2027: die Monatsfrist endet am 30. 4. 2027 (Freitag). -/
example : aenderungEnde (dat 2027 3 31) = some (Ende.am (dat 2027 4 30).toTag) := by decide

/-- **Beispiel:** Aufnahme bis 31. 12. 2022: die Frist ist der 31. 1. 2023 (Dienstag, kein Verschieben). -/
example : registrierungRechnerisch (dat 2022 12 31) = dat 2023 1 31 := by decide

/-- **Beispiel:** Bestandsanbieter, Beginn 2023: die Verfahren für den ersten Meldezeitraum enden am 31. 12. 2024 (Abs 2), für den zweiten
    am 31. 12. 2024 (Abs 1), für den dritten am 31. 12. 2025 (Abs 1). Ohne Bestand gilt der 31. 12. 2023. -/
example : sorgfaltJahr 2023 2023 true = 2024 := rfl
example : sorgfaltJahr 2023 2023 false = 2023 := rfl
example : sorgfaltJahr 2023 2024 true = 2024 := rfl
example : sorgfaltJahr 2023 2025 true = 2025 := rfl

/-- **Beispiel:** Der 31. 12. 2028 ist ein Sonntag; die Frist endet am Dienstag, 2. 1. 2029 (1. 1. ist Feiertag). -/
example : sorgfaltEnde 2023 2028 false = some (Ende.am (dat 2029 1 2).toTag) := by decide

/-- **Beispiel:** Ein Beginn vor 2023 ist unmöglich: `none`. -/
example : sorgfaltEnde 2020 2023 true = none := by decide

/-- **Satz:** Für Meldezeiträume ab dem dritten eines Bestandsanbieters ist die Frist der 31. 12. des Meldezeitraums (Abs 1), ganz gleich,
    ob der Anbieter am Stichtag bereits registriert war. -/
theorem sorgfalt_ab_drittem_zeitraum (beginnJahr zeitraum : Nat) (bestand : Bool) (h : beginnJahr + 1 < zeitraum) :
    sorgfaltJahr beginnJahr zeitraum bestand = zeitraum := by
  unfold sorgfaltJahr
  have : zeitraum ≠ beginnJahr := by omega
  simp [this]

end AustrianLawLean.DPMG

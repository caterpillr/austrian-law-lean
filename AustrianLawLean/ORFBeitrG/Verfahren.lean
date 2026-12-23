import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# ORF-Beitrag: Meldung, Zahlung, Säumnis, Strafe (§§ 9, 10, 12, 17, 18 ORF-Beitrags-Gesetz 2024)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. ORFBeitrG § 9 (`NOR40271878`), § 10 (`NOR40271881`),
§ 12 (`NOR40271882`), § 17 (`NOR40271884`), § 18 (`NOR40255586`).

Zitate:
* **§ 9 Abs 5 ORFBeitrG:** „Die An- und Abmeldung nach Abs. 1 […] hat im privaten Bereich unverzüglich zu
  erfolgen. Im betrieblichen Bereich hat die An- und Abmeldung bzw. eine Änderung der Daten bis spätestens
  15. April des jeweils darauffolgenden Kalenderjahres, in dem erstmals Kommunalsteuer zu entrichten war
  bzw. in dem die letzte Betriebsstätte aufgegeben wurde, zu erfolgen.“ (Auszug, gekürzt)
* **§ 9 Abs 5 ORFBeitrG, Fassung ab 1. Jänner 2028** (`NOR40271880`, Abfrage mit `--datum 2028-01-01`): Satz 2
  lautet im Schluss „in dem die letzte Betriebsstätte in einer Gemeinde aufgegeben wurde“ (statt „die letzte
  Betriebsstätte aufgegeben wurde“), eine Folge des Beitrags je Gemeinde (§ 4 ab 2028). Der Stichtag
  15. April ist unverändert; das Modell (`betrieblicheMeldungRechtzeitig`) bleibt gleich.
* **§ 10 Abs 7 Satz 1 ORFBeitrG:** „Die Gesellschaft kann für die Einbringung der Beiträge und sonstiger
  damit verbundener Abgaben maximal 2,2% der eingehobenen Beträge als Vergütung für die Einbringung und zur
  Deckung der damit verbundenen Aufwendungen einbehalten […]“
* **§ 12 Abs 2 Satz 1 und 3 ORFBeitrG:** „Die Festsetzung des ORF-Beitrags kann mittels Zahlungsaufforderung
  erfolgen.“ „Die mit Zahlungsaufforderung festgesetzten Beiträge sind binnen 14 Tagen ab Zustellung der
  Zahlungsaufforderung fällig.“
* **§ 17 Abs 1 Satz 2 ORFBeitrG:** „Zur Deckung des dadurch entstehenden Aufwandes kann die Gesellschaft
  einen Säumniszuschlag von 10% des rückständigen Betrages sowie allfällige tatsächlich entstandene Kosten
  der Betreibung vorschreiben.“
* **§ 17 Abs 4 ORFBeitrG:** „Die Beiträge sind innerhalb von 14 Tagen ab Zustellung der Zahlungsaufforderung
  durch die Gesellschaft für das laufende Kalenderjahr einmal jährlich zu entrichten.“
* **§ 17 Abs 5 ORFBeitrG:** „Die Entrichtung der Beiträge mittels SEPA-Lastschriftmandat ist zulässig.
  Erfolgt die Entrichtung der Beiträge mittels SEPA-Lastschriftmandat hat die Gesellschaft im privaten
  Bereich auf Antrag die Entrichtung der Beiträge abweichend von Abs. 4 alle zwei oder sechs Monate zu
  gewähren.“
* **§ 17 Abs 6 ORFBeitrG:** „Forderungen und Verbindlichkeiten für den ORF-Beitrag sowie sonstiger damit
  verbundener Abgaben verjähren gegenüber den Beitragsschuldnern nach drei Jahren.“
* **§ 18 Abs 1 und 2 ORFBeitrG:** „(1) Wer 1. die Meldung gemäß § 9 Abs. 1 bis 4 nicht oder unrichtig
  vornimmt oder 2. eine Mitteilung gemäß § 14 Abs. 1 bis 3 trotz Mahnung verweigert oder unrichtig abgibt,
  begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 2 180 Euro zu bestrafen. (2) Nicht zu
  bestrafen ist, wer die Meldung nach § 9 Abs. 1 bis 4 zwar unterlassen hat, die entsprechenden Angaben
  nach § 14 Abs. 1 bis 3 auf Verlangen der Gesellschaft jedoch innerhalb der von dieser gesetzten Frist
  wahrheitsgemäß macht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "ORF-Beitrags-Gesetz 2024 §17" --gericht Vwgh`. Der Rechtssatz des VwGH
(7. 10. 2025, Ra 2025/15/0014, RS 2, ECLI:AT:VWGH:2025:RA2025150014.L02) sagt: Der ORF-Beitrag »ist ein
monatlich bemessener Beitrag […], der jedoch grundsätzlich jährlich zu entrichten ist (§ 17 Abs. 4
ORF-Beitrags-Gesetz 2024)«. Das Modell zählt daher den Beitrag je Monat und die Zahlung je Zahlungsperiode.

Zur Verjährung (§ 17 Abs 6), Abfrage am 23. 12. 2026 in den Entscheidungstexten von VwGH und BVwG: ‚ORF-Beitrags-Gesetz‘ mit
‚Verjährung‘ beim VwGH kein Treffer, mit ‚verjähren‘ beim BVwG einer (nur Wiedergabe des Gesetzes). Zu den früheren Rundfunkgebühren:
* **VwGH 27. 2. 2013, 2010/17/0022** (`JWT_2010170022_20130227X00`): Das AVG kenne »anders als insbesondere die Bundesabgabenordnung«
  keine Verjährungsregeln; die Verjährung bestehe im öffentlichen Recht nur dort, »wo das Gesetz dies ausdrücklich vorsieht«. Die Regeln des
  ABGB gelten danach nicht ohne Weiteres.
* **VwGH 7. 12. 2020, Ra 2018/15/0122** (`JWT_2018150122_20201207L00`): Daraufhin habe der Gesetzgeber mit BGBl. I Nr. 70/2016 eine Verjährung
  nach drei Jahren in das Rundfunkgebührengesetz eingefügt. § 17 Abs 6 ORFBeitrG entspricht ihr in der Sache.
* **VwGH 14. 12. 1995, 95/18/0786** (siehe `Grundlagen.Fristende`): Auf eine materiellrechtliche Frist des Verwaltungsrechts ist Art 5 EuFrÜb
  (`NOR12010626`) anzuwenden, nicht § 33 Abs 2 AVG.

## Befunde

* **Zahlungsweisen ergeben das Jahr (`zahlweisen_ergeben_jahr`):** Jährlich, alle sechs oder alle zwei Monate
  zu zahlen führt zum selben Jahresbetrag (zwölf Monatsbeiträge); die Teilzahlung ändert nur die Aufteilung.
* **Nur privat zahlt man in Teilen (`betrieblich_nur_jaehrlich`):** Das Recht auf Zahlung alle zwei oder
  sechs Monate gilt nach § 17 Abs 5 im privaten Bereich.
* **Säumniszuschlag höchstens ein Zehntel (`saeumniszuschlag_hoechstens_zehntel`):** Zehn Prozent des
  Rückstands sind die Obergrenze; „kann“ heißt, die Gesellschaft muss nicht.
* **Nachholen schützt vor Strafe (`nachholen_schuetzt`):** Wer die Meldung unterlassen hat (nicht gemeldet), aber
  die Angaben auf Verlangen fristgerecht wahrheitsgemäß macht, ist nicht zu bestrafen (§ 18 Abs 2). Wer
  unrichtig gemeldet hat, wird durch Nachholen nicht straffrei (`unrichtige_meldung_bleibt_strafbar`).
* **Verjährung (`orf_bis_zum_letzten_tag`, `orf_verjaehrung_beispiele`):** Am letzten Tag der drei Jahre ist die Forderung nicht verjährt, am Tag
  danach schon. Ein freier letzter Tag rückt auf den nächsten Werktag. Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem
  Ende `offen` (`orf_mit_hemmung_nie_verjaehrt`).
* **Frist (`frist_14_tage`):** Der Beitrag ist am vierzehnten Tag nach der Zustellung der
  Zahlungsaufforderung noch rechtzeitig, am fünfzehnten nicht.

**Annahmen:** Tage zählen fortlaufend (Zustelltag als Tag 0, ohne Fristenhemmung nach § 33 AVG); der
Säumniszuschlag wird als Obergrenze von 10 % abgerundet in Cent gerechnet (das Gesetz sagt nichts zur
Rundung). Zur Verjährung: Den Beginn und die Handlung, die sie wahrt, nennt § 17 Abs 6 nicht; beide Tage sind Eingaben. Dass ein letzter Tag an
einem Samstag, Sonntag oder Feiertag rückt, ist eine Folgerung aus Art 5 EuFrÜb und VwGH 95/18/0786; am Karfreitag ist es `offen`. Liegt der Beginn
vor dem 1. Jänner 2024 (vor dem ORF-Beitrag galt das Rundfunkgebührengesetz) oder die Geltendmachung vor dem Beginn, ist das Ergebnis `offen`.

## Nicht modelliert

* Beginn der Verjährungsfrist (§ 17 Abs 6 sagt dazu nichts; nach § 12 Abs 1 gilt das AVG, das keine Regeln zur Verjährung hat), Hemmung und
  Unterbrechung (nur als Behauptung).
* Ratenzahlung und Stundung aus Billigkeit (§ 17 Abs 2), Rückstandsausweis und Exekution (Abs 3), Inkasso
  (Abs 7), automatisierte Bescheide (§ 12 Abs 4 bis 8), Beschwerde an das Bundesverwaltungsgericht (§ 12 Abs 3).
* Die Strafe im Einzelfall (nur der Höchstrahmen), Mitteilungen nach § 14 (nur als Schalter), Ermittlung
  der Beitragsschuldner, Übergangsregeln für Rundfunkteilnehmer (§ 21).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 12, 17, 18 ORFBeitrG | `zahlweisen_ergeben_jahr`, `nachholen_schuetzt`, `saeumniszuschlag_hoechstens_zehntel`, `orf_verjaehrung_beispiele`

namespace AustrianLawLean.ORFBeitrG.Verfahren

open Beitragspflicht
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-! ## Zahlung (§ 12 Abs 2, § 17 Abs 4 und 5) -/

/-- Zeit in Tagen ab Zustellung der Zahlungsaufforderung (Zustelltag = 0), die für die Zahlung bleibt:
    § 12 Abs 2 Satz 3 und § 17 Abs 4. -/
def zahlungsfristTage : Nat := 14

/-- Zahlung am Tag `t` nach der Zustellung ist rechtzeitig. -/
def zahlungRechtzeitig (t : Nat) : Bool := decide (t ≤ zahlungsfristTage)

/-- Zahlungsweise: einmal jährlich (§ 17 Abs 4) oder, mit SEPA-Lastschriftmandat und auf Antrag im privaten
    Bereich, alle sechs oder alle zwei Monate (§ 17 Abs 5). -/
inductive Zahlweise where
  | jaehrlich
  | allesechsMonate
  | allezweiMonate
  deriving DecidableEq, Repr

/-- Monate je Zahlungsperiode. -/
def Zahlweise.monate : Zahlweise → Nat
  | .jaehrlich => 12
  | .allesechsMonate => 6
  | .allezweiMonate => 2

/-- Zahlungen je Jahr. -/
def Zahlweise.proJahr : Zahlweise → Nat
  | .jaehrlich => 1
  | .allesechsMonate => 2
  | .allezweiMonate => 6

/-- § 17 Abs 5: Ist die Zahlweise im privaten (`privat = true`) bzw. betrieblichen Bereich zulässig, mit
    oder ohne SEPA-Lastschriftmandat (`sepa`)? Die Teilzahlung nur im privaten Bereich, auf Antrag, mit
    Mandat. -/
def zahlweiseZulaessig (privat sepa : Bool) : Zahlweise → Bool
  | .jaehrlich => true
  | _ => privat && sepa

/-- Betrag je Zahlung in Cent bei `monatsbeitrag` Cent je Monat. -/
def betragJeZahlung (z : Zahlweise) (monatsbeitrag : Nat) : Nat := z.monate * monatsbeitrag

/-- Befund: Jede Zahlweise führt zum selben Jahresbetrag, zwölf Monatsbeiträgen. -/
theorem zahlweisen_ergeben_jahr (z : Zahlweise) (b : Nat) :
    z.proJahr * betragJeZahlung z b = 12 * b := by
  cases z <;> simp [Zahlweise.proJahr, betragJeZahlung, Zahlweise.monate] <;> omega

/-- Befund: Im betrieblichen Bereich ist nur die jährliche Zahlung vorgesehen. -/
theorem betrieblich_nur_jaehrlich (sepa : Bool) (z : Zahlweise) :
    zahlweiseZulaessig false sepa z = true → z = .jaehrlich := by
  cases z <;> simp [zahlweiseZulaessig]

/-- Befund: Die Frist ist am 14. Tag nach der Zustellung noch gewahrt, am 15. nicht. -/
theorem frist_14_tage : zahlungRechtzeitig 14 = true ∧ zahlungRechtzeitig 15 = false := by
  decide

/-! ## Säumnis, Verjährung, Vergütung (§ 10 Abs 7, § 17 Abs 1 und 6) -/

/-- § 17 Abs 1 Satz 2: Der höchstmögliche Säumniszuschlag in Cent: 10 % des rückständigen Betrags (auf
    Cent abgerundet). Die Vorschreibung selbst steht im Ermessen der Gesellschaft („kann“). -/
def hoechstSaeumniszuschlag (rueckstand : Nat) : Nat := rueckstand * 10 / 100

/-- § 10 Abs 7 Satz 1: Höchstens 2,2 % der eingehobenen Beträge darf die Gesellschaft als Vergütung
    einbehalten (auf Cent abgerundet). -/
def hoechstVerguetung (eingehoben : Nat) : Nat := eingehoben * 22 / 1000

/-- § 17 Abs 6: Ist die Forderung oder Verbindlichkeit verjährt, wenn sie am Tag `geltendmachung` geltend gemacht wird? Drei Jahre ab dem
    (hier vorgegebenen) `beginn`; am letzten Tag `nein`. Passen die Tage nicht zusammen oder liegt der Beginn vor dem 1. 1. 2024, `offen`. -/
def verjaehrt (k : Fristkalender) (beginn geltendmachung : Grundlagen.Datum) (hemmungBehauptet : Bool) : Wertung :=
  if Grundlagen.Datum.lt beginn ⟨2024, 1, 1⟩ || Grundlagen.Datum.lt geltendmachung beginn then .offen
  else (inFristMitHemmung k (beginn.plusJahre 3) geltendmachung hemmungBehauptet).nicht

/-- Befund: Der Säumniszuschlag ist höchstens ein Zehntel des Rückstands. -/
theorem saeumniszuschlag_hoechstens_zehntel (r : Nat) : hoechstSaeumniszuschlag r * 10 ≤ r := by
  unfold hoechstSaeumniszuschlag
  omega

/-- Befund: Die Vergütung ist bei den 15,30 Euro eines Monats höchstens 33 Cent (2,2 % von 1 530 Cent sind
    33,66 Cent). -/
theorem verguetung_monat : hoechstVerguetung beitragMonat = 33 := by decide

/-- **Befund (§ 17 Abs 6):** Bis zum letzten Tag der drei Jahre ist die Forderung nicht verjährt, für jeden Kalender. -/
theorem orf_bis_zum_letzten_tag (k : Fristkalender) (beginn t : Grundlagen.Datum) (h : Bool)
    (hb : Grundlagen.Datum.lt beginn ⟨2024, 1, 1⟩ = false) (hn : Grundlagen.Datum.lt t beginn = false)
    (hz : Grundlagen.Datum.le t (beginn.plusJahre 3) = true) : verjaehrt k beginn t h = .nein := by
  simp [verjaehrt, hb, hn, bis_zum_ende_mit_hemmung k _ t h hz, Wertung.nicht]

/-- Ist eine Hemmung oder Unterbrechung behauptet, ist die Forderung im Modell nie sicher verjährt. -/
theorem orf_mit_hemmung_nie_verjaehrt (k : Fristkalender) (beginn t : Grundlagen.Datum) : verjaehrt k beginn t true ≠ .ja := by
  have h := mit_hemmung_nie_abgelaufen k (beginn.plusJahre 3) t
  unfold verjaehrt
  split
  · simp
  · revert h
    cases inFristMitHemmung k (beginn.plusJahre 3) t true <;> simp [Wertung.nicht]

/-- Beispiele. Beginn 10. 6. 2024: am Donnerstag, 10. 6. 2027, nicht verjährt, am 11. 6. verjährt, bei behaupteter Hemmung `offen`. Beginn
    10. 7. 2024, Ende am Samstag, 10. 7. 2027: am Montag, 12. 7., nicht verjährt, am 13. 7. verjährt. Beginn 26. 3. 2024, Ende am Karfreitag,
    26. 3. 2027: am Dienstag nach Ostern `offen`. Beginn 29. 2. 2024, Ende am Sonntag, 28. 2. 2027: am Montag, 1. 3., nicht verjährt, am 2. 3.
    verjährt. Geltendmachung vor dem Beginn und Beginn vor 2024: `offen`. -/
theorem orf_verjaehrung_beispiele :
    verjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    verjaehrt (argKalender .offen) ⟨2024, 7, 10⟩ ⟨2027, 7, 12⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 7, 10⟩ ⟨2027, 7, 13⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 2⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2024, 6, 9⟩ false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2024, 6, 10⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 1, 1⟩ ⟨2027, 1, 5⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2023, 12, 31⟩ ⟨2027, 6, 11⟩ false = .offen := by
  decide +kernel

/-! ## Meldung und Strafe (§ 9 Abs 5, § 18) -/

/-- § 9 Abs 5 Satz 2: Im betrieblichen Bereich ist die Meldung bis 15. April des Folgejahres zu erstatten:
    Monat `m` (1 bis 12) und Tag `t` des Folgejahres. -/
def betrieblicheMeldungRechtzeitig (m t : Nat) : Bool := decide (m < 4 ∨ (m = 4 ∧ t ≤ 15))

/-- § 18 Abs 1 Z 1 und Abs 2: Die Meldung wurde erstattet (`gemeldet`) und war richtig (`richtig`), oder
    sie wurde unterlassen, aber die Angaben nach § 14 auf Verlangen der Gesellschaft fristgerecht und
    wahrheitsgemäß gemacht (`nachgeholt`). § 18 Abs 2 nimmt nur den aus, der die Meldung „unterlassen“
    hat: Wer unrichtig gemeldet hat (`gemeldet` und nicht `richtig`), bleibt auch bei Nachholen strafbar. -/
def strafbarMeldung (gemeldet richtig nachgeholt : Bool) : Bool :=
  (gemeldet && !richtig) || (!gemeldet && !nachgeholt)

/-- § 18 Abs 1: Höchststrafe in Cent (2 180 Euro). -/
def hoechststrafe : Nat := 218000

/-- Befund: Wer die Meldung unterlassen hat und die Angaben auf Verlangen fristgerecht nachholt, ist nicht zu
    bestrafen (§ 18 Abs 2). -/
theorem nachholen_schuetzt (richtig : Bool) : strafbarMeldung false richtig true = false := by
  simp [strafbarMeldung]

/-- Gegenstück: Wer unrichtig gemeldet hat, bleibt auch bei Nachholen strafbar (§ 18 Abs 2 gilt nur für die
    unterlassene Meldung; Wortlaut, keine Rechtsprechung gefunden). -/
theorem unrichtige_meldung_bleibt_strafbar (nachgeholt : Bool) :
    strafbarMeldung true false nachgeholt = true := by
  simp [strafbarMeldung]

/-- Befund: Eine rechtzeitige, richtige Meldung ist nie strafbar. -/
theorem richtige_meldung_straflos (nachgeholt : Bool) : strafbarMeldung true true nachgeholt = false := by
  simp [strafbarMeldung]

/-! ## Beispiele für die Nicht-Leerheit -/

/-- Zahlweisen: Der Jahresbetrag der privaten Familie bleibt 183,60 Euro, auch bei Zahlung alle zwei Monate
    (30,60 Euro je Zahlung); Teilzahlung nur mit SEPA-Mandat im privaten Bereich. -/
theorem beispiel_zahlweisen :
    betragJeZahlung .jaehrlich beitragMonat = 18360 ∧
    betragJeZahlung .allesechsMonate beitragMonat = 9180 ∧
    betragJeZahlung .allezweiMonate beitragMonat = 3060 ∧
    zahlweiseZulaessig true true .allezweiMonate = true ∧
    zahlweiseZulaessig true false .allezweiMonate = false ∧
    zahlweiseZulaessig false true .allezweiMonate = false := by
  decide

/-- Meldefrist und Strafe: 15. April ist noch rechtzeitig, 16. April nicht; strafbar ist die unterlassene,
    nicht nachgeholte Meldung und die unrichtige Meldung. -/
theorem beispiel_meldung :
    betrieblicheMeldungRechtzeitig 4 15 = true ∧ betrieblicheMeldungRechtzeitig 4 16 = false ∧
    strafbarMeldung false true false = true ∧ strafbarMeldung true false true = true ∧
    strafbarMeldung false true true = false := by
  decide

/-- Beispiel Säumniszuschlag: Auf einen Rückstand von 183,60 Euro höchstens 18,36 Euro. -/
theorem beispiel_saeumnis : hoechstSaeumniszuschlag 18360 = 1836 := by decide

end AustrianLawLean.ORFBeitrG.Verfahren

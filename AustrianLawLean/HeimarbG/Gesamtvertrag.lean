import AustrianLawLean.HeimarbG.Nachweise
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heimarbeitsgesetz 1960: Heimarbeitsgesamtvertrag (§§ 43 bis 50 HeimarbG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961, Gesetzesnummer `10008186`), CC BY 4.0:
§ 43 (`NOR40108546`), § 44 (`NOR40108547`), § 45 (`NOR40108548`), § 46 (`NOR40108549`), alle seit 1. 8. 2009; § 47 (`NOR40181306`) und
§ 49 (`NOR40181307`), seit 1. 1. 2017; § 48 (`NOR12094789`) und § 50 (`NOR12094791`), seit 27. 4. 1961. WZEVI-Gesetz (BGBl. I Nr. 46/2023) § 12 Abs 2
(`NOR40269681`).

Zitate:
* **§ 43 Abs 1 Satz 2 HeimarbG:** „Die Heimarbeitsgesamtverträge bedürfen der Schriftform.“
* **§ 43 Abs 3 HeimarbG:** „so verliert die in Betracht kommende gesetzliche Interessenvertretung hinsichtlich der Mitglieder der Berufsvereinigung die Fähigkeit zum Abschluß von
  Heimarbeitsgesamtverträgen für die Dauer der Geltung des von der Berufsvereinigung abgeschlossenen Heimarbeitsgesamtvertrages.“
* **§ 43 Abs 4 Satz 2 HeimarbG:** „Sondervereinbarungen sind, sofern sie der Heimarbeitsgesamtvertrag nicht ausschließt, nur gültig, soweit sie für den Heimarbeiter günstiger sind oder
  Angelegenheiten betreffen, die im Heimarbeitsgesamtvertrag nicht geregelt sind.“
* **§ 45 Abs 2 HeimarbG:** „Enthält der Heimarbeitsgesamtvertrag keine Vorschriften über seinen Wirksamkeitsbeginn, so beginnen seine Rechtswirkungen mit dem auf die Kundmachung im
  „Amtsblatt zur Wiener Zeitung“ folgenden Tage.“
* **§ 45 Abs 3 Satz 2 HeimarbG:** „Dies gilt jedoch nur so lange, als für diese Heimarbeiter nicht ein anderer Heimarbeitsgesamtvertrag abgeschlossen wird.“
* **§ 46 Abs 1 HeimarbG:** „Jeder Heimarbeitsgesamtvertrag ist innerhalb von 14 Tagen nach seinem Abschluss von der daran beteiligten Interessenvertretung der Heimarbeiter in zwei
  gleichlautenden Ausfertigungen“
* **§ 46 Abs 3 HeimarbG:** „Die Kundmachung ist binnen einer Woche nach Vorlage des Heimarbeitsgesamtvertrages zu veranlassen. Die Kosten der Kundmachung sind von den vertragschließenden
  Parteien zu gleichen Teilen zu tragen.“
* **§ 49 Abs 1 HeimarbG:** „Enthält der Heimarbeitsgesamtvertrag keine Vorschriften über seine Geltungsdauer, so kann er nach Ablauf eines Jahres jederzeit mit einer Frist von drei Monaten zum
  Letzten eines Kalendermonates gekündigt werden; die Kündigung muß zu ihrer Rechtswirksamkeit gegenüber der anderen vertragschließenden Partei mittels eingeschriebenen Briefes ausgesprochen
  werden.“
* **§ 50 HeimarbG:** „Die Rechtswirkungen des Heimarbeitsgesamtvertrages bleiben nach seinem Erlöschen für Vertragsverhältnisse, die unmittelbar vor seinem Erlöschen durch ihn erfaßt waren, so
  lange aufrecht, als für diese Vertragsverhältnisse nicht ein neuer Heimarbeitsgesamtvertrag oder ein Heimarbeitstarif wirksam oder nicht ein neuer Einzelvertrag abgeschlossen wird.“
* **§ 12 Abs 2 WZEVI-Gesetz:** „Bisher in Bundesgesetzen angeordnete Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben ab Inkrafttreten dieses Bundesgesetzes,
  die sonstigen Verlautbarungen spätestens ab 1. Jänner 2025, auf EVI zu erfolgen.“

## Geltungsbeginn

§ 74 Abs 5 (Fassung BGBl. I Nr. 74/2009) lässt §§ 43 Abs 1, 2 und 4, 44 Abs 1 und 2, 45, 46 und 47 am 1. August 2009 in Kraft treten; §§ 47
und 49 in der geltenden Fassung gelten seit 1. 1. 2017 (§ 74 Abs 7). § 74 Abs 6: am 31. 7. 2009 anhängige Hinterlegungsverfahren führt der
Bundesminister fort. Die Funktionen mit Stichtag geben vor dem Beginn `none` (§ 49 Abs 1 bis 5 ab 1. 8. 2009; 2017 änderte sich nur Abs 6). Die Kundmachung „im Amtsblatt zur Wiener Zeitung“ (§§ 45, 46, 49) erfolgt seit 1. 7. 2023
auf EVI (§ 12 Abs 2 WZEVI-Gesetz); für das Modell zählt nur der Tag der Kundmachung.

## Annahmen und Lesarten

1. **„Nach Ablauf eines Jahres“ (§ 49 Abs 1):** Der Text sagt nicht, ab wann. Gerechnet wird ab Abschluss und ab Wirksamkeitsbeginn; gehen beide
   gleich aus, steht das Ergebnis fest, sonst `offen`. Am Jahrestag selbst ist es offen (ob das Jahr mit dessen Beginn oder Ende abläuft),
   danach abgelaufen, davor nicht.
2. **„Frist von drei Monaten zum Letzten“:** Der Vertrag erlischt am ersten Monatsletzten, der nicht vor dem Tag drei Monate nach dem Zugang der
   Kündigung liegt. Ein Ende an einem Samstag oder Sonntag wird nicht verschoben (Lesart: Zeitablauf).
3. **§ 44 Abs 1:** Wer beim Abschluss Mitglied war, bleibt Vertragsangehöriger, auch nach dem Austritt („waren“; Lesart).
4. **§ 46 Abs 3:** Geteilt wird die Summe in Cent durch die Zahl der Parteien; geht das nicht auf, ist die Verteilung des Restes nicht geregelt
   (`none`).

5. **Anwendungsbereich (§ 1):** vorausgesetzt wird Heimarbeit außerhalb der land- und forstwirtschaftlichen Produktion.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "HeimarbG" --gericht Justiz` (23 Rechtssätze) und `--gericht Vwgh` (0). Keine Entscheidung zu den
§§ 43 bis 50; RS0062867 (`ECLI:AT:OGH0002:1954:RS0062867`, zum Gesetz 1954) sagt nur, dass Kollektivverträge im Zweifel die
Rechtsverhältnisse der Heimarbeiter nicht regeln.

VfGH (`ris.py judikatur "Heimarbeitsgesetz" --gericht Vfgh`, 25. 12. 2026): fünf Rechtssätze (B77/58, G46/58, B67/64, B309/66, V2/74), alle zu den früheren
Heimarbeitskommissionen oder Gleichstellungen. V 2/74 (Verfallsklausel im Tarif) betrifft den zulässigen Inhalt eines
Tarifs, siehe `HeimarbG.Tarif`; die hier gerechneten Regeln berührt keiner.

## Befunde

* **Ein Gesamtvertrag kann auch günstigere Abreden ausschließen (`ausschluss_sperrt_guenstigeres`):** Beim Tarif geht das nicht
  (`HeimarbG.Tarif.sondervereinbarung_geregelt`).
* **Ein ungeschriebener Vertrag wirkt nicht (`gesamtvertrag_ohne_schriftform`).**
* **Außenseiter sind mitgebunden (`aussenseiter_gebunden`):** Ein Heimarbeiter ohne Mitgliedschaft, der für einen vertragsangehörigen
  Auftraggeber arbeitet, fällt darunter.
* **§ 50 Nachwirkung: nur für Verhältnisse, die unmittelbar vorher erfasst waren (`nachwirkung_nur_fuer_erfasste`).**

## Nicht modelliert

* § 43 Abs 1 (die Regelungsgegenstände), § 44 Abs 2 (bei Betriebsübergang gilt der Vertrag auch für den Dritten), § 46 Abs 2 (Rückstellung der Ausfertigung, Kataster), § 49 Abs 6 (Vormerkung und Verständigung),
  § 48 (die §§ 45 bis 47 gelten sinngemäß für Änderungen und Verlängerungen: dieselben Funktionen), der Inhalt eines Gesamtvertrags.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 50 HeimarbG | `gesamtvertrag_ohne_schriftform`, `ausschluss_sperrt_guenstigeres`, `aussenseiter_gebunden`, `kuendigung_drei_monate`, `nachwirkung_nur_fuer_erfasste`

namespace AustrianLawLean.HeimarbG.Gesamtvertrag

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.HeimarbG.Nachweise (gilt seit2009 seit2017 zaehlbar)

/-! ## Abschluss (§ 43) -/

/-- § 43 Abs 1 und 2: Ein Gesamtvertrag braucht Schriftform und auf beiden Seiten eine kollektivvertragsfähige Körperschaft. `true` heißt nur, dass diese
    Voraussetzungen erfüllt sind; die Sperre nach § 43 Abs 3 prüft `kammerNichtGesperrt`. `none` vor dem
    1. 8. 2009. -/
def abschlussFormUndParteien (stichtag : Datum) (schriftlich arbeitgeberKvf arbeitnehmerKvf : Bool) : Option Bool :=
  if !gilt seit2009 stichtag then none else some (schriftlich && arbeitgeberKvf && arbeitnehmerKvf)

/-- § 43 Abs 1 Satz 2: ohne Schriftform nie wirksam. -/
theorem gesamtvertrag_ohne_schriftform (s : Datum) (h : gilt seit2009 s = true) (a b : Bool) : abschlussFormUndParteien s false a b = some false := by
  simp [abschlussFormUndParteien, h]

/-- § 43 am Beispiel. -/
theorem abschluss_schriftform_und_parteien :
    abschlussFormUndParteien ⟨2027, 1, 1⟩ true true true = some true ∧ abschlussFormUndParteien ⟨2027, 1, 1⟩ true true false = some false ∧
    abschlussFormUndParteien ⟨2009, 7, 31⟩ true true true = none := by decide

/-- § 43 Abs 3: Steht die Sperre der gesetzlichen Interessenvertretung entgegen? Gesperrt ist sie hinsichtlich der Mitglieder einer freiwilligen Berufsvereinigung,
    solange deren Gesamtvertrag gilt. -/
def kammerNichtGesperrt (fuerMitgliederDerVereinigung vereinigungsvertragGilt : Bool) : Bool :=
  !(fuerMitgliederDerVereinigung && vereinigungsvertragGilt)

/-- § 43 Abs 3: beides ist nötig, damit die Kammer die Fähigkeit verliert. -/
theorem kammer_verliert_nur_bei_beidem :
    kammerNichtGesperrt true true = false ∧ kammerNichtGesperrt true false = true ∧
    kammerNichtGesperrt false true = true := by decide

/-- § 43 Abs 4: Gilt eine Sondervereinbarung neben dem Gesamtvertrag? `schliesstAbredeAus`: der Vertrag schließt gerade diese
    Abrede aus; wie weit sein Ausschluss reicht, ist seine Auslegung und hier Eingabe. Ist der Anspruch nicht
    geregelt, ist die Voraussetzung („nur gültig, soweit“) nur nicht verletzt: `offen` (§ 58 und andere Vorschriften bleiben). -/
def sondervereinbarungGilt (schliesstAbredeAus geregelt : Bool) (guenstiger : Wertung) : Wertung :=
  if schliesstAbredeAus then .nein else if geregelt then guenstiger else .offen

/-- § 43 Abs 4: Bei Ausschluss gilt auch eine günstigere Abrede nicht. -/
theorem ausschluss_sperrt_guenstigeres (g : Bool) (w : Wertung) : sondervereinbarungGilt true g w = .nein := by
  cases g <;> rfl

/-- § 43 Abs 4 ohne Ausschluss: wie beim Tarif. -/
theorem sondervereinbarung_ohne_ausschluss :
    sondervereinbarungGilt false true .ja = .ja ∧ sondervereinbarungGilt false true .nein = .nein ∧
    sondervereinbarungGilt false false .nein = .offen := by decide

/-! ## Geltungsbereich (§ 44 und § 45) -/

/-- § 44 Abs 1: Vertragsangehörig ist, wer bei Abschluss Mitglied einer beteiligten Körperschaft war oder es später wird, sofern der Vertrag
    nichts anderes bestimmt (`abweichend`: die Antwort des Vertrags). -/
def vertragsangehoerig (beiAbschluss spaeter : Bool) (abweichend : Option Bool) : Bool :=
  abweichend.getD (beiAbschluss || spaeter)

/-- § 44 Abs 1: späterer Beitritt genügt; der Vertrag kann anderes bestimmen. -/
theorem angehoerige_beitritt :
    vertragsangehoerig false true none = true ∧ vertragsangehoerig true false none = true ∧
    vertragsangehoerig false false none = false ∧ vertragsangehoerig true false (some false) = false := by decide

/-- § 45 Abs 1 und 3: Wirken die Bestimmungen als Teil des Heimarbeitsvertrags? Der schuldrechtliche Teil (zwischen den Vertragsparteien) nie;
    zwischen Vertragsangehörigen ja; für Heimarbeiter ohne Mitgliedschaft bei einem vertragsangehörigen Auftraggeber ja, solange für sie kein
    anderer Gesamtvertrag abgeschlossen ist. `none` vor dem 1. 8. 2009. -/
def inhaltsWirkung (stichtag : Datum) (schuldrechtlicherTeil imGeltungsbereich auftraggeberGebunden heimarbeiterGebunden
    andererVertragFuerHeimarbeiter : Bool) : Option Bool :=
  if !gilt seit2009 stichtag then none
  else some (!schuldrechtlicherTeil && imGeltungsbereich && auftraggeberGebunden &&
    (heimarbeiterGebunden || !andererVertragFuerHeimarbeiter))

/-- § 45 Abs 3: der Außenseiter bei gebundenem Auftraggeber fällt darunter, mit anderem Vertrag nicht; ein nicht gebundener Auftraggeber
    bindet niemanden. -/
theorem aussenseiter_gebunden :
    inhaltsWirkung ⟨2027, 1, 1⟩ false true true false false = some true ∧
    inhaltsWirkung ⟨2027, 1, 1⟩ false true true false true = some false ∧
    inhaltsWirkung ⟨2027, 1, 1⟩ false true true true true = some true ∧
    inhaltsWirkung ⟨2027, 1, 1⟩ false true false true false = some false ∧
    inhaltsWirkung ⟨2027, 1, 1⟩ true true true true false = some false := by decide

/-- § 45 Abs 2: Beginn der Rechtswirkungen: nach dem Vertrag, sonst der Tag nach der Kundmachung. -/
def wirkungsbeginn (kundmachung : Datum) (vertraglich : Option Datum) : Option Datum :=
  if !gilt seit2009 kundmachung then none else some (vertraglich.getD (Datum.folgetag kundmachung))

/-- § 45 Abs 2 am Beispiel. -/
theorem wirkungsbeginn_folgetag :
    wirkungsbeginn ⟨2027, 2, 28⟩ none = some ⟨2027, 3, 1⟩ ∧ wirkungsbeginn ⟨2028, 2, 28⟩ none = some ⟨2028, 2, 29⟩ ∧
    wirkungsbeginn ⟨2027, 2, 28⟩ (some ⟨2027, 1, 1⟩) = some ⟨2027, 1, 1⟩ := by decide +kernel

/-- § 45 Abs 4: Setzt der Gesamtvertrag eine Bestimmung eines bestehenden Tarifs außer Kraft? Ja, wenn er ihren Gegenstand regelt oder sie
    ausdrücklich aufhebt. -/
def tarifbestimmungWeg (regeltGegenstand ausdruecklichAufgehoben : Bool) : Bool := regeltGegenstand || ausdruecklichAufgehoben

/-- § 45 Abs 4 lit a und b: auch eine nicht geregelte Bestimmung kann ausdrücklich aufgehoben werden. -/
theorem tarifbestimmung_faellt_weg :
    tarifbestimmungWeg true false = true ∧ tarifbestimmungWeg false true = true ∧ tarifbestimmungWeg false false = false := by decide

/-! ## Hinterlegung und Kundmachung (§§ 46 und 47) -/

/-- § 46 Abs 1: Ist die Hinterlegung am Tag `tag` binnen 14 Tagen nach dem Abschluss rechtzeitig (Ende nach der Regel `r`, Lesart)? `none` vor
    dem 1. 8. 2009. -/
def hinterlegungRechtzeitig (r : Regel) (k : Fristkalender) (abschluss tag : Datum) : Option Wertung :=
  if !gilt seit2009 abschluss || !zaehlbar tag then none
  else some ((r.ende k (Datum.toTag (Datum.plusTage abschluss 14))).rechtzeitig (Datum.toTag tag))

/-- § 46 Abs 1: Wer hinterlegen muss oder darf. -/
inductive Hinterleger where
  | interessenvertretungHeimarbeiter | interessenvertretungAuftraggeber
  deriving DecidableEq, Repr

/-- Pflicht oder Recht. -/
inductive Hinterlegung where
  | pflicht | berechtigt
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 1 und 2. -/
def hinterlegung : Hinterleger → Hinterlegung
  | .interessenvertretungHeimarbeiter => .pflicht
  | .interessenvertretungAuftraggeber => .berechtigt

/-- § 46: nur die Heimarbeiterseite muss. -/
theorem hinterlegung_pflicht_nur_heimarbeiter :
    hinterlegung .interessenvertretungHeimarbeiter = .pflicht ∧ hinterlegung .interessenvertretungAuftraggeber = .berechtigt := by decide

/-- 14 Tage ab dem 18. Dezember 2026 enden am 1. Jänner 2027 (Freitag, Feiertag): mit Art 5 EuFrÜb genügt der 4. Jänner. -/
theorem hinterlegung_frist_grenze :
    hinterlegungRechtzeitig .keine (argKalender .offen) ⟨2026, 12, 18⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    hinterlegungRechtzeitig .keine (argKalender .offen) ⟨2026, 12, 18⟩ ⟨2027, 1, 2⟩ = some .nein ∧
    hinterlegungRechtzeitig Regel.zivilrecht (argKalender .offen) ⟨2026, 12, 18⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    hinterlegungRechtzeitig .keine (argKalender .offen) ⟨2009, 7, 31⟩ ⟨2009, 8, 1⟩ = none := by decide +kernel

/-- § 46 Abs 3 Satz 2: Ist die Kundmachung binnen einer Woche nach Vorlage veranlasst? Auch für § 49 Abs 5 (nach Einlangen der Anzeige oder
    dem Tag der Abs 3 und 4; § 46 Abs 3 gilt sinngemäß). `none` vor dem 1. 8. 2009. -/
def kundmachungRechtzeitig (r : Regel) (k : Fristkalender) (ab veranlasst : Datum) : Option Wertung :=
  if !gilt seit2009 ab || !zaehlbar veranlasst then none
  else some ((r.ende k (Datum.toTag (Datum.plusTage ab 7))).rechtzeitig (Datum.toTag veranlasst))

/-- § 46 Abs 3 Satz 3: Anteil jeder Partei an den Kosten in Cent (Lesart 4). -/
def kostenAnteilCent (gesamt parteien : Nat) : Option Nat :=
  if parteien = 0 ∨ gesamt % parteien ≠ 0 then none else some (gesamt / parteien)

/-- Zwei Parteien teilen 300 € je zur Hälfte; ein ungerader Rest ist nicht geregelt. -/
theorem kosten_haelften :
    kostenAnteilCent 30000 2 = some 15000 ∧ kostenAnteilCent 30001 2 = none ∧ kostenAnteilCent 100 0 = none := by decide

/-- § 46 Abs 3: Wo gleich geteilt wird, geht nichts verloren. -/
theorem kundmachungskosten_gehen_auf (g p a : Nat) (h : kostenAnteilCent g p = some a) : a * p = g := by
  unfold kostenAnteilCent at h
  split at h
  · simp at h
  · rename_i hp
    simp only [not_or, Decidable.not_not] at hp
    simp only [Option.some.injEq] at h
    subst h
    exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hp.2)

/-- § 47: die Empfänger je einer Ausfertigung. Die Interessenvertretungen der Auftraggeber und der Heimarbeiter nur, soweit sie nicht selbst
    Vertragsparteien sind. -/
inductive Empfaenger where
  | statistikAustria | krankenversicherungstraeger | vertretungAuftraggeber | vertretungHeimarbeiter
  deriving DecidableEq, Repr

/-- § 47 Z 1 bis 3; je Seite gesondert, ob die Interessenvertretung selbst Partei ist. `none` vor dem 1. 1. 2017. -/
def empfaenger (stichtag : Datum) (auftraggeberVertretungPartei heimarbeiterVertretungPartei : Bool) : Option (List Empfaenger) :=
  if !gilt seit2017 stichtag then none
  else some ([.statistikAustria, .krankenversicherungstraeger] ++
    (if auftraggeberVertretungPartei then [] else [.vertretungAuftraggeber]) ++
    (if heimarbeiterVertretungPartei then [] else [.vertretungHeimarbeiter]))

/-- § 47 Z 3: Nur die Vertretung, die selbst Partei ist, fällt weg; die der anderen Seite bekommt ihre Ausfertigung. -/
theorem empfaenger_nur_nichtparteien :
    empfaenger ⟨2027, 1, 1⟩ false true = some [.statistikAustria, .krankenversicherungstraeger, .vertretungAuftraggeber] ∧
    empfaenger ⟨2027, 1, 1⟩ true false = some [.statistikAustria, .krankenversicherungstraeger, .vertretungHeimarbeiter] ∧
    empfaenger ⟨2027, 1, 1⟩ true true = some [.statistikAustria, .krankenversicherungstraeger] := by decide

/-! ## Geltungsdauer (§ 49) -/

/-- § 49 Abs 1, ein Beginn: Ist am Tag `zugang` das Jahr seit `ab` abgelaufen? Am Jahrestag `offen` (Lesart 1). -/
def jahrSeit (ab zugang : Datum) : Wertung :=
  if Datum.lt (Datum.plusJahre ab 1) zugang then .ja else if zugang == Datum.plusJahre ab 1 then .offen else .nein

/-- § 49 Abs 1: Ist die Kündigung am Tag `zugang` schon möglich (Lesart 1)? `ja` bzw. `nein`, wenn Abschluss und Wirksamkeitsbeginn gleich
    ausgehen, sonst `offen`. -/
def jahrAbgelaufen (abschluss wirksam zugang : Datum) : Wertung :=
  if jahrSeit abschluss zugang = jahrSeit wirksam zugang then jahrSeit abschluss zugang else .offen

/-- § 49 Abs 1: der erste Monatsletzte, der nicht vor dem Tag drei Monate nach dem Zugang liegt (Lesart 2). -/
def ende (zugang : Datum) : Datum :=
  let d := Datum.plusMonate zugang 3
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 49 Abs 1: Wirkt die Kündigung? `dauerGeregelt`: der Vertrag enthält Vorschriften über seine Geltungsdauer (dann gilt Abs 1 nicht, `none`);
    ohne eingeschriebenen Brief unwirksam. `none` auch vor dem 1. 8. 2009. Das Datum ist das Ende, das eine wirksame Kündigung hätte; bei `nein` gilt es nicht. -/
def kuendigung (dauerGeregelt eingeschrieben : Bool) (abschluss wirksam zugang : Datum) : Option (Wertung × Datum) :=
  if !gilt seit2009 zugang || dauerGeregelt then none
  else some (if eingeschrieben then jahrAbgelaufen abschluss wirksam zugang else .nein, ende zugang)

/-- Vertrag von 1. 1. 2027: am 31. 12. 2027 noch zu früh, am Jahrestag offen, am 2. 1. 2028 möglich, Ende am 30. 4. 2028. Ohne Einschreiben unwirksam. Bei späterem
    Wirksamkeitsbeginn ist es zwischendurch offen. Zugang am 31. 3. 2028: Ende am 30. 6.; am 1. 4.: Ende am 31. 7. -/
theorem kuendigung_drei_monate :
    jahrAbgelaufen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = .nein ∧
    jahrAbgelaufen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = .offen ∧
    jahrAbgelaufen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = .ja ∧
    jahrAbgelaufen ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ = .offen ∧
    ende ⟨2028, 1, 2⟩ = ⟨2028, 4, 30⟩ ∧ ende ⟨2028, 3, 31⟩ = ⟨2028, 6, 30⟩ ∧ ende ⟨2028, 4, 1⟩ = ⟨2028, 7, 31⟩ ∧
    kuendigung false false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = some (.nein, ⟨2028, 4, 30⟩) ∧
    kuendigung true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = none := by decide +kernel

/-- § 49 Abs 2: Ist die Anzeige des Erlöschens binnen drei Tagen nach Ablauf der Kündigungsfrist erstattet? `none` vor dem 1. 8. 2009. -/
def anzeigeRechtzeitig (r : Regel) (k : Fristkalender) (erloschen anzeige : Datum) : Option Wertung :=
  if !gilt seit2009 erloschen || !zaehlbar anzeige then none
  else some ((r.ende k (Datum.toTag (Datum.plusTage erloschen 3))).rechtzeitig (Datum.toTag anzeige))

/-- § 49 Abs 2 und 5 am Beispiel: Ende am 31. 12. 2027: Anzeige bis 3. 1. 2028; Kundmachung bei Einlangen an diesem Tag bis 10. 1. -/
theorem erloeschen_fristen :
    anzeigeRechtzeitig .keine (argKalender .offen) ⟨2027, 12, 31⟩ ⟨2028, 1, 3⟩ = some .ja ∧
    anzeigeRechtzeitig .keine (argKalender .offen) ⟨2027, 12, 31⟩ ⟨2028, 1, 4⟩ = some .nein ∧
    kundmachungRechtzeitig .keine (argKalender .offen) ⟨2028, 1, 3⟩ ⟨2028, 1, 10⟩ = some .ja ∧
    kundmachungRechtzeitig .keine (argKalender .offen) ⟨2028, 1, 3⟩ ⟨2028, 1, 11⟩ = some .nein := by decide +kernel

/-- § 49 Abs 3 und 4: Erlöschen wegen Verlusts der Kollektivvertragsfähigkeit (Tag der Kundmachung der Entscheidung) bzw. für Mitglieder einer
    Berufsvereinigung (Tag, an dem deren Vertrag wirksam wird). -/
inductive Erloeschensgrund where
  | verlustKvFaehigkeit (kundmachung : Datum)
  | vertragDerVereinigung (wirksam : Datum) (mitgliedDerVereinigung : Bool)

/-- Ab wann der (von der Berufsvereinigung bzw. von der gesetzlichen Interessenvertretung abgeschlossene) Vertrag für die Person erloschen
    ist; `none`, wenn dieser Grund für sie nicht wirkt. -/
def erloschenAm : Erloeschensgrund → Option Datum
  | .verlustKvFaehigkeit k => some k
  | .vertragDerVereinigung w m => if m then some w else none

/-- § 49 Abs 3 und 4 am Beispiel. -/
theorem erloeschensgrund_tag :
    erloschenAm (.verlustKvFaehigkeit ⟨2027, 5, 3⟩) = some ⟨2027, 5, 3⟩ ∧
    erloschenAm (.vertragDerVereinigung ⟨2027, 6, 1⟩ true) = some ⟨2027, 6, 1⟩ ∧
    erloschenAm (.vertragDerVereinigung ⟨2027, 6, 1⟩ false) = none := by decide

/-! ## Nachwirkung (§ 50) -/

/-- Ist der Tag `t` vor dem Tag, ab dem die neue Regel gilt (oder gibt es keine)? -/
def vorNeu (t : Datum) : Option Datum → Bool
  | none => true
  | some n => Datum.lt t n

/-- § 50: Wirken die Bestimmungen am Tag `tag` nach dem Erlöschen (`erloschen`) weiter? Nur für unmittelbar vorher erfasste Verhältnisse und bis
    ein neuer Gesamtvertrag oder Tarif wirksam oder ein neuer Einzelvertrag (nicht ein vor dem Erlöschen geschlossener) abgeschlossen ist. Vor dem Erlöschen ist es die unmittelbare
    Wirkung, die Funktion sagt dann `none`. -/
def nachwirkung (erfasstVorher : Bool) (erloschen tag : Datum) (neuerGesamtvertrag neuerTarif neuerEinzelvertrag : Option Datum) :
    Option Bool :=
  if Datum.lt tag erloschen then none
  else some (erfasstVorher && vorNeu tag neuerGesamtvertrag && vorNeu tag neuerTarif &&
    vorNeu tag (neuerEinzelvertrag.filter fun n => Datum.le erloschen n))

/-- § 50: Wer nicht erfasst war (etwa ein später aufgenommenes Verhältnis), bekommt nichts. -/
theorem nachwirkung_nur_fuer_erfasste (e t : Datum) (a b c : Option Datum) (h : Datum.lt t e = false) :
    nachwirkung false e t a b c = some false := by
  simp [nachwirkung, h]

/-- § 50 am Beispiel: nach dem Erlöschen weiter, bis zum Tag vor dem neuen Tarif; vom Tag seiner Wirksamkeit an nicht mehr. -/
theorem nachwirkung_bis_neuregelung :
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2029, 1, 1⟩ none none none = some true ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 5, 31⟩ none (some ⟨2028, 6, 1⟩) none = some true ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 6, 1⟩ none (some ⟨2028, 6, 1⟩) none = some false ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 6, 1⟩) none none = some false ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 6, 1⟩ none none (some ⟨2028, 3, 1⟩) = some false ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2027, 12, 31⟩ none none none = none ∧
    nachwirkung true ⟨2028, 1, 1⟩ ⟨2028, 6, 1⟩ none none (some ⟨2027, 3, 1⟩) = some true := by decide

end AustrianLawLean.HeimarbG.Gesamtvertrag

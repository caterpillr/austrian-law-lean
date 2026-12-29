import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorübergehende Dienstleistung und Lehrende aus dem EWR (§§ 34, 36 PThG 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 34 `NOR40261805`, § 36 `NOR40261807`, § 67 `NOR40271125`.

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 34 Abs 1 PThG 2024:** „dürfen von ihrem ausländischen Arbeitsort aus im Rahmen des Dienstleistungsverkehrs die
  Psychotherapie berufsmäßig vorübergehend in Österreich ohne Eintragung in die Berufsliste (Psychotherapie) ausüben.“
* **§ 34 Abs 2 PThG 2024:** „die bei Vorlage nicht älter als zwölf Monate sein darf“; „Sofern eine vorherige Anzeige aus Gründen
  der Dringlichkeit, insbesondere im Fall der drohenden Lebensgefahr oder schweren Gesundheitsschädigung für die Patientin bzw.
  den Patienten oder Dritte nicht möglich ist, hat die Verständigung unverzüglich nach Erbringung der Dienstleistung zu erfolgen.“
* **§ 34 Abs 4 PThG 2024:** „innerhalb eines Monats nach vollständiger Meldung gemäß Abs. 2 zu unterrichten“; „Die Entscheidung
  betreffend die Nachprüfung hat spätestens innerhalb von zwei Monaten nach Vorlage der vollständigen Unterlagen zu erfolgen.“
* **§ 34 Abs 7 PThG 2024:** „Die Erbringung der vorübergehenden Dienstleistung darf 1. in Fällen des Abs. 4 nach positiver
  Entscheidung der für das Gesundheitswesen zuständige Bundesministerin bzw. des für das Gesundheitswesen zuständige
  Bundesministers oder nach Ablauf der in Abs. 5 angeführten Fristen, 2. ansonsten nach vollständiger Meldung gemäß Abs. 2
  aufgenommen werden.“
* **§ 36 Abs 2 PThG 2024:** „bis längstens eine Woche vor Aufnahme ihrer Tätigkeit schriftlich“; „Die Verständigung hat zumindest
  Zeitpunkt, Dauer, Ort und Inhalt der Tätigkeit zu beinhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

Seit 1. Jänner 2025 (§ 67 Abs 1), Stammfassung. Die Funktionen rechnen das geltende Recht; für frühere Sachverhalte gilt das
Psychotherapiegesetz BGBl. Nr. 361/1990 (nicht modelliert). `bescheinigungFrisch`, `meldungDeckt`, `bekanntgabeGenuegt` und
`beginnZulaessigAm` geben für Tage vor 2025 `none`; die Fristen der Behörde rechnen das geltende Recht ohne diese Prüfung.

## Lesarten

* **„einmal jährlich zu erneuern“ (§ 34 Abs 3 Z 1):** Kalenderjahr oder zwölf Monate. Sind beide Lesarten einig, steht die
  Antwort fest, sonst `offen`.
* **Online ohne Aufenthalt:** Die Meldung nach Abs 2 verlangt der Text vor Tätigkeiten, „die einen vorübergehenden Aufenthalt im
  Bundesgebiet“ erfordern; Abs 7 Z 2 lässt den Beginn „nach vollständiger Meldung“ zu. Ohne Aufenthalt und ohne Meldung ist der
  Beginn `offen`.
* **Ohne eingeleitete Nachprüfung:** Abs 7 Z 2 („ansonsten“) lässt nach der vollständigen Meldung beginnen. Gegenlesart: erst
  abwarten, ob die Behörde binnen der Monatsfrist des Abs 4 unterrichtet. Das Modell folgt dem Wortlaut der Z 2
  (`schweigen_offen`: ohne Nachprüfung `ja`, bei laufender `nein`).
* **Jahrestag (§ 34 Abs 3):** Am Jahrestag der Meldung gilt das Zwölfmonatsjahr noch als nicht abgelaufen.
* **Schweigen der Behörde (Abs 7 Z 1):** Der Text verweist auf die „in Abs. 5 angeführten Fristen“; Abs 5 nennt nur die
  Monatsfrist für die Eignungsprüfung, die Fristen für die Entscheidung stehen in Abs 4 (Seite „Fehler“). Nach Ablauf der
  Fristen des Abs 4 ohne Entscheidung ist der Beginn `offen`, ebenso wenn die Eignungsprüfung nicht fristgerecht ermöglicht wird.
* **Fristen:** Die Monats- und Zweimonatsfrist der Behörde und die Vorlagefrist des § 36 können an einem freien Tag enden; ob sie
  sich verschieben (vorwärts) oder vorverlegen (rückwärts), ist `offen`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 beim OGH und beim VwGH mit ‚PThG 2024 §34‘: keine Treffer.

## Befunde

* **Ohne Meldung kein Beginn, außer im Notfall (`ohne_meldung_kein_beginn`):** Vor einer Tätigkeit mit Aufenthalt in Österreich
  braucht es die vollständige Meldung; bei Dringlichkeit genügt die unverzügliche Verständigung danach.
* **Verweis in Abs 7 Z 1:** Ob die Dienstleistung beginnen darf, wenn die Behörde schweigt, ist nach dem Wortlaut nicht sicher
  (`schweigen_offen`).

## Nicht modelliert

* Die Nachweise des Abs 2 Z 2 im Einzelnen (Qualifikation, Staatsangehörigkeit, Versicherung nach § 50, keine Untersagung und
  keine Vorstrafen, Spracherklärung): Sie gehen als `meldungVollstaendig` ein.
* @nicht-modelliert 20012578/p34/abs6: Informationen der Behörde beim Niederlassungsstaat.
* @nicht-modelliert 20012578/p34/abs8: Berufspflichten und Berufsbezeichnung bei der Erbringung.
* @nicht-modelliert 20012578/p34/abs9: Bescheinigung für Berufsangehörige, die im Ausland tätig sein wollen.
* @nicht-modelliert 20012578/p34/abs10: Übermittlung an andere Staaten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 36 PThG 2024 | `ohne_meldung_kein_beginn`, `schweigen_offen`, `bescheinigung_zwoelf_monate_psychth`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

namespace AustrianLawLean.PsychThG.Dienstleistung

/-- Inkrafttreten (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Die Person, die Dienste erbringen will. -/
structure Erbringer where
  /-- Staatsangehörigkeit EU, EWR oder Schweiz. -/
  staatsangehoerigEwr : Bool
  /-- übt die Psychotherapie berufsmäßig in einem anderen dieser Staaten rechtmäßig aus. -/
  rechtmaessigDort : Wertung := .offen
  /-- Die Tätigkeit in Österreich ist vorübergehend. -/
  voruebergehend : Wertung := .offen
  /-- vom ausländischen Arbeitsort aus. -/
  vomAuslandAus : Bool

/-- § 34 Abs 1: Ausübung ohne Eintragung im Rahmen des Dienstleistungsverkehrs (vorbehaltlich des Beginns nach Abs 7).
    @key 20012578/p34/abs1 -/
def ohneEintragungMoeglich (e : Erbringer) : Wertung :=
  Wertung.und (Wertung.ofBool (e.staatsangehoerigEwr && e.vomAuslandAus)) (Wertung.und e.rechtmaessigDort e.voruebergehend)

/-- Ergebnis der Nachprüfung nach Abs 4, 5. -/
inductive Nachpruefung where
  /-- Die Behörde hat keine Nachprüfung eingeleitet. -/
  | keine
  /-- eingeleitet, noch keine Entscheidung, Fristen des Abs 4 laufen. -/
  | laeuft
  /-- eingeleitet, keine Entscheidung, Fristen des Abs 4 abgelaufen. -/
  | fristAbgelaufen
  /-- positive Entscheidung (auch nach bestandener Eignungsprüfung). -/
  | positiv
  /-- wesentlicher Unterschied, Eignungsprüfung fristgerecht angeboten (nicht bestanden oder noch offen) oder die Monatsfrist
  des Abs 5 läuft noch. -/
  | wesentlicherUnterschied
  /-- wesentlicher Unterschied, die Behörde hat die Eignungsprüfung nicht binnen eines Monats ermöglicht. -/
  | pruefungNichtAngeboten
  deriving DecidableEq

/-- Die Lage beim Beginn. -/
structure Beginn where
  /-- Die Tätigkeit erfordert einen vorübergehenden Aufenthalt in Österreich. -/
  aufenthalt : Bool
  /-- Die Meldung nach Abs 2 ist vollständig erstattet. -/
  meldungVollstaendig : Bool
  /-- vorherige Anzeige aus Dringlichkeit nicht möglich. -/
  dringend : Wertung := .offen
  nachpruefung : Nachpruefung

/-- § 34 Abs 2 letzter Satz und Abs 7: Darf die Dienstleistung aufgenommen werden? (Die Voraussetzungen des Abs 1 sind
    gesondert zu prüfen.)
    @key 20012578/p34/abs2
    @key 20012578/p34/abs4
    @key 20012578/p34/abs7 -/
def beginnZulaessig (b : Beginn) : Wertung :=
  let regel : Wertung :=
    if !b.meldungVollstaendig then (if b.aufenthalt then .nein else .offen)
    else match b.nachpruefung with
      | .keine | .positiv => .ja
      | .fristAbgelaufen | .pruefungNichtAngeboten => .offen
      | .laeuft | .wesentlicherUnterschied => .nein
  Wertung.oder (if b.nachpruefung = .keine then b.dringend else .nein) regel

/-- § 34 Abs 2 Z 1: Die Bescheinigung ist bei Vorlage nicht älter als zwölf Monate. `none` vor 2025.
    @key 20012578/p34/abs2/z1 -/
def bescheinigungFrisch (ausgestellt vorlage : Datum) : Option Wertung :=
  if Datum.lt vorlage inkraft then none
  else if Datum.lt vorlage ausgestellt then some .offen
  else some (rechtzeitigMitOderOhneVerschiebung (ausgestellt.plusMonate 12) vorlage)

/-- § 34 Abs 3: Deckt die letzte Meldung eine Tätigkeit am Tag `tag`? Eine wesentliche Änderung verlangt „unverzüglich“
    eine neue Meldung; ob die Tätigkeit bis dahin noch gedeckt ist, sagt der Text nicht (`offen`).
    @key 20012578/p34/abs3 -/
def meldungDeckt (letzte tag : Datum) (wesentlicheAenderung : Bool) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else if Datum.lt tag letzte then some .nein
  else if wesentlicheAenderung then some .offen
  else
    let kalenderjahr : Bool := tag.jahr == letzte.jahr
    let zwoelfMonate : Bool := Datum.le tag (letzte.plusMonate 12)
    some (if kalenderjahr && zwoelfMonate then .ja else if !kalenderjahr && !zwoelfMonate then .nein else .offen)

/-- § 34 Abs 4: Unterrichtung über die Nachprüfung (oder die Verzögerungsgründe) binnen eines Monats nach vollständiger Meldung.
    @key 20012578/p34/abs4/satz2
    @key 20012578/p34/abs4/satz3 -/
def unterrichtungRechtzeitig (meldungVollstaendig unterrichtet : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (meldungVollstaendig.plusMonate 1) unterrichtet

/-- § 34 Abs 4 letzter Satz: Entscheidung binnen zwei Monaten nach Vorlage der vollständigen Unterlagen.
    @key 20012578/p34/abs4/satz4 -/
def entscheidungRechtzeitig (unterlagenVollstaendig entschieden : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (unterlagenVollstaendig.plusMonate 2) entschieden

/-- § 34 Abs 5: Muss die Behörde die Möglichkeit einer Eignungsprüfung geben? Wesentlicher Unterschied, der die Gesundheit
    gefährden könnte und nicht durch Erfahrung oder anerkanntes Lernen ausgeglichen werden kann.
    @key 20012578/p34/abs5/satz1 -/
def eignungspruefungAnzubieten (unterschiedGefaehrdet nichtAusgleichbar : Wertung) : Wertung :=
  Wertung.und unterschiedGefaehrdet nichtAusgleichbar

/-- § 34 Abs 5 Satz 1: Die Möglichkeit ist binnen eines Monats ab Zustellung der Entscheidung zu geben.
    @key 20012578/p34/abs5/satz1 -/
def eignungspruefungRechtzeitig (zustellung angeboten : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (zustellung.plusMonate 1) angeboten

/-- § 34 Abs 5 Satz 2: Ist die Ausübung bescheidmäßig zu untersagen? Nur wenn eine Eignungsprüfung nach Satz 1 anzubieten war
    und die Person die fehlenden Kenntnisse darin nicht nachweisen kann. Solange das nicht feststeht, `offen`.
    @key 20012578/p34/abs5/satz2 -/
def untersagungGeboten (unterschiedGefaehrdet nichtAusgleichbar kenntnisseNachgewiesen : Wertung) : Wertung :=
  Wertung.und (eignungspruefungAnzubieten unterschiedGefaehrdet nichtAusgleichbar) (Wertung.nicht kenntnisseNachgewiesen)

/-- Nicht nachgewiesen: untersagen; nachgewiesen oder keine Prüfung anzubieten: nicht; noch offen: offen. -/
example : untersagungGeboten .ja .ja .nein = .ja ∧ untersagungGeboten .ja .ja .ja = .nein ∧
    untersagungGeboten .ja .nein .nein = .nein ∧ untersagungGeboten .ja .ja .offen = .offen := by decide

/-- `beginnZulaessig` für einen Beginn am Tag `stichtag`; `none` vor dem Inkrafttreten. -/
def beginnZulaessigAm (stichtag : Datum) (b : Beginn) : Option Wertung :=
  if Datum.lt stichtag inkraft then none else some (beginnZulaessig b)

example : beginnZulaessigAm ⟨2024, 12, 31⟩ ⟨true, true, .nein, .keine⟩ = none ∧
    beginnZulaessigAm ⟨2025, 1, 1⟩ ⟨true, true, .nein, .keine⟩ = some .ja := by decide

/-! ## Lehrende (§ 36) -/

/-- § 36 Abs 1: vorübergehend zu Lehre, Forschung oder Aus-, Fort- und Weiterbildung im Rahmen von Ausbildungseinrichtungen,
    Berufssitz oder Arbeitsort in einem anderen EU-, EWR-Staat oder der Schweiz. Ungeachtet der §§ 27, 28, 34.
    @key 20012578/p36/abs1 -/
def lehrendeBerechtigt (qualifikationEwr sitzImEwrAusland imRahmenAusbildungseinrichtung : Bool)
    (zweckLehre voruebergehend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (qualifikationEwr && sitzImEwrAusland && imRahmenAusbildungseinrichtung))
    (Wertung.und zweckLehre voruebergehend)

/-- § 36 Abs 2: Die Bekanntgabe durch die zur Vertretung der Ausbildungseinrichtung Berufenen (`durchEinrichtung`) geschah bis längstens eine Woche vor Aufnahme, schriftlich und
    mit Zeitpunkt, Dauer, Ort und Inhalt. `none` vor 2025.
    @key 20012578/p36/abs2 -/
def bekanntgabeGenuegt (aufnahme bekanntgabe : Datum) (durchEinrichtung schriftlich zeitpunkt dauer ort inhalt : Bool) : Option Wertung :=
  if Datum.lt aufnahme inkraft || aufnahme.jahr ≤ 2000 then none
  else
    let spaetester := aufnahme.toTag - 7
    let frist : Wertung :=
      if Datum.lt (Datum.ofTag spaetester) bekanntgabe then .nein
      else if Datum.le bekanntgabe (Datum.ofTag (vorangehenderTagAvg (argKalender .offen) spaetester)) then .ja
      else .offen
    some (Wertung.und (Wertung.ofBool (durchEinrichtung && schriftlich && zeitpunkt && dauer && ort && inhalt)) frist)

/-! ## Sätze -/

/-- Mit Aufenthalt, ohne Meldung und ohne Dringlichkeit: nein. Dringlich: ja. -/
theorem ohne_meldung_kein_beginn :
    beginnZulaessig ⟨true, false, .nein, .keine⟩ = .nein ∧
    beginnZulaessig ⟨true, false, .ja, .keine⟩ = .ja ∧
    beginnZulaessig ⟨true, true, .nein, .keine⟩ = .ja ∧
    beginnZulaessig ⟨false, false, .nein, .keine⟩ = .offen := by decide

/-- Bei Nachprüfung: positiv ja, laufend nein, Unterschied nein, Schweigen nach Fristablauf und nicht angebotene Prüfung offen.
    Ohne eingeleitete Nachprüfung genügt nach der Lesart im Kopf die vollständige Meldung. -/
theorem schweigen_offen :
    beginnZulaessig ⟨true, true, .nein, .positiv⟩ = .ja ∧
    beginnZulaessig ⟨true, true, .nein, .laeuft⟩ = .nein ∧
    beginnZulaessig ⟨true, true, .nein, .wesentlicherUnterschied⟩ = .nein ∧
    beginnZulaessig ⟨true, true, .nein, .fristAbgelaufen⟩ = .offen ∧
    beginnZulaessig ⟨true, true, .nein, .pruefungNichtAngeboten⟩ = .offen := by decide

/-- Ohne Aufenthalt, ohne Meldung, ohne Dringlichkeit: nie sicher ja. -/
theorem ohne_aufenthalt_nie_sicher (n : Nachpruefung) : beginnZulaessig ⟨false, false, .nein, n⟩ = .offen := by
  cases n <;> rfl

/-- Zwölf Monate: am Jahrestag noch, am Tag darauf nicht mehr. -/
theorem bescheinigung_zwoelf_monate_psychth :
    bescheinigungFrisch ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    bescheinigungFrisch ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein ∧
    bescheinigungFrisch ⟨2023, 3, 2⟩ ⟨2024, 3, 2⟩ = none := by decide +kernel

example : meldungDeckt ⟨2027, 2, 1⟩ ⟨2027, 12, 31⟩ false = some .ja ∧
    meldungDeckt ⟨2027, 2, 1⟩ ⟨2028, 1, 15⟩ false = some .offen ∧
    meldungDeckt ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ false = some .offen ∧
    meldungDeckt ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ false = some .nein ∧
    meldungDeckt ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ true = some .offen := by decide +kernel

example : unterrichtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    unterrichtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = .offen ∧
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = .nein ∧
    eignungspruefungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = .ja := by decide +kernel

example : eignungspruefungAnzubieten .ja .ja = .ja ∧ eignungspruefungAnzubieten .ja .nein = .nein := by decide

example : bekanntgabeGenuegt ⟨2027, 3, 15⟩ ⟨2027, 3, 8⟩ false true true true true true = some .nein := by decide +kernel

/-- § 36 Abs 2: Tätigkeit am Montag, 15. März 2027: bis Montag, 8. März, ja; am 9. März nein. -/
theorem bekanntgabe_woche :
    bekanntgabeGenuegt ⟨2027, 3, 15⟩ ⟨2027, 3, 8⟩ true true true true true true = some .ja ∧
    bekanntgabeGenuegt ⟨2027, 3, 15⟩ ⟨2027, 3, 9⟩ true true true true true true = some .nein ∧
    bekanntgabeGenuegt ⟨2027, 3, 15⟩ ⟨2027, 3, 8⟩ true true true true true false = some .nein := by decide +kernel

/-- Fällt der siebte Tag davor auf einen Sonntag (7. März 2027), ist dieser Tag offen und Freitag, 5. März, sicher. -/
theorem bekanntgabe_sonntag :
    bekanntgabeGenuegt ⟨2027, 3, 14⟩ ⟨2027, 3, 7⟩ true true true true true true = some .offen ∧
    bekanntgabeGenuegt ⟨2027, 3, 14⟩ ⟨2027, 3, 5⟩ true true true true true true = some .ja := by decide +kernel

example : ohneEintragungMoeglich ⟨true, .ja, .ja, true⟩ = .ja ∧ ohneEintragungMoeglich ⟨false, .ja, .ja, true⟩ = .nein ∧
    ohneEintragungMoeglich ⟨true, .ja, .offen, true⟩ = .offen := by decide
example : lehrendeBerechtigt true true true .ja .ja = .ja ∧ lehrendeBerechtigt true false true .ja .ja = .nein := by decide

end AustrianLawLean.PsychThG.Dienstleistung

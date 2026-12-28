import AustrianLawLean.PsychG.Anerkennung

/-!
# Vorübergehende Dienstleistungen, Lehre auf Zeit und Bescheinigungen (§§ 12a Abs 8, 12h, 12j PlG 2013)

Fassung: RIS, geltende Fassung am 27. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer `20008552`.
Dokumentnummern: § 12a (`NOR40261883`), § 12h (`NOR40261890`), § 12j (`NOR40261892`).

## Geltungsbeginn

Die §§ 12a bis 12j traten in der Fassung BGBl. I Nr. 49/2024 mit 1. Jänner 2025 in Kraft (§ 50 Abs 9). Die Funktionen
mit einem Tag geben für frühere Tage `none`; das Recht davor ist nicht gelesen.

## Wortlaut (Auszug)

* **§ 12h Abs 2 Satz 2:** „Sofern eine vorherige Anzeige aus Gründen der Dringlichkeit, insbesondere im Fall der
  drohenden Lebensgefahr oder schweren Gesundheitsschädigung für den Patienten (die Patientin) oder Dritte nicht möglich
  ist, hat die Verständigung unverzüglich nach Erbringung der Dienstleistung zu erfolgen.“
* **§ 12h Abs 5 Satz 3:** „Die Entscheidung betreffend die Nachprüfung hat spätestens innerhalb von zwei Monaten nach
  Vorlage der vollständigen Unterlagen zu erfolgen.“
* **§ 12j Abs 2 (Auszug):** „bis längstens eine Woche vor Aufnahme ihrer Tätigkeit schriftlich dem für das
  Gesundheitswesen zuständigen Bundesminister (der für das Gesundheitswesen zuständigen Bundesministerin)
  bekanntzugeben“

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "PlG 2013 §12a"` und `"Psychologengesetz 2013"`: je 0 Treffer
(siehe `PsychG.Anerkennung`).

## Befunde

* **Die Meldung muss vorher kommen, außer bei Dringlichkeit (ausgewiesen):** Ist eine vorherige Anzeige wegen
  Dringlichkeit nicht möglich, ist sie unverzüglich danach zu erstatten.
* **Untersagt wird nur bei gefährlichem Unterschied (`nur_bei_gefahr`):** Ein wesentlicher Unterschied, der die
  Gesundheit nicht gefährden kann, führt nicht zur Untersagung.
* **Die Ankündigung der Lehre läuft rückwärts (`ankuendigung_grenzen`):** Beginnt die Tätigkeit so, dass der Tag eine
  Woche davor auf ein Wochenende fällt, ist offen, ob dieser Tag noch genügt oder der Werktag davor.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 12h sagt nicht, ob mit einer vorübergehenden Dienstleistung vor der Entscheidung über eine Nachprüfung begonnen
  werden darf (anders § 50 Abs 7 MTD-Gesetz 2024, `MTDG.Dienstleistung`). Das Modell gibt darauf keine Antwort.
* § 12a Abs 8 (Bescheinigung für Staatsangehörige, die den Beruf hier ausüben) und § 12h Abs 9 (Bescheinigung für in
  der Berufsliste Eingetragene) stehen nebeneinander; nur Abs 9 nennt die Entziehung. `bescheinigung12a` prüft sie nicht.
* § 12a Abs 6 stellt alle Personen den EU-Staatsangehörigen ‚in Bezug auf die Anwendung der Richtlinie 2005/36/EG‘
  gleich. Ob das auch für die Bescheinigung nach § 12a Abs 8 und die Dienstleistung nach § 12h Abs 1 gilt, die die
  Staatsangehörigkeit nennen, führt das Modell als `offen`.

## Annahmen

Bei Höchstfristen der Behörde ist offen, ob ein Ende an einem freien Tag nach § 33 Abs 2 AVG rückt (*Lesart* und
Gegenlesart). Die zwölf Monate der Bescheinigung nach § 12h Abs 2 Z 1
sind wie die Nachweise in § 12f behandelt (*Lesart* und Gegenlesart zur Verschiebung). Die Wochenfrist des § 12j Abs 2
ist zurückgerechnet: rechnerischer Tag oder der vorangehende Werktag (*Lesart* und Gegenlesart).

## Nicht modelliert

* @nicht-modelliert 20008552/p12h/abs4: Befugnis zur Nachprüfung vor der Aufnahme („kann“), ohne weitere Voraussetzung
  außer der Wertung, dass eine schwerwiegende Beeinträchtigung zu verhindern ist.
* @nicht-modelliert 20008552/p12h/abs7: Berufspflichten gelten; Verstöße sind der Herkunftsbehörde anzuzeigen.
* @nicht-modelliert 20008552/p12h/abs8: Auskünfte über das IMI.
* @nicht-modelliert 20008552/p12h/abs10: Übermittlung von Informationen über das IMI.
* Die Entziehung der Bescheinigung nach § 12a Abs 8 Satz 2 im Verfahren des VVG und die Vorschrift über die Haftpflicht
  (§ 39, `PsychG.Berufspflichten`): Die Versicherung geht hier als Tatsache ein.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12a Abs 8, 12h, 12j Psychologengesetz 2013 (Dienstleistung, Lehre auf Zeit) | `nur_bei_gefahr`, `nachpruefung_fristen`, `ankuendigung_grenzen`

namespace AustrianLawLean.PsychG.Dienstleistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)
open AustrianLawLean.PsychG.Anerkennung (inkraft hoechstfrist nichtAelterAls)

/-- § 12h Abs 1 und § 12a Abs 6: rechtmäßige berufsmäßige Ausübung in einem anderen Staat der EU, des EWR oder der
Schweiz, vorübergehend und vom ausländischen Arbeitsort aus. Für Personen ohne EU-, EWR- oder Schweizer
Staatsangehörigkeit ist offen, ob die Gleichstellung des § 12a Abs 6 hier gilt. `untersagt`: Die Behörde hat die
Dienstleistung nach § 12h Abs 6 untersagt. `meldung`: ob die Meldepflicht nach § 12h Abs 2 erfüllt ist (`ja` auch, wenn
keine Meldung nötig ist, etwa ohne vorübergehenden Aufenthalt im Bundesgebiet; siehe `meldungZeitgerecht` und
`meldungVollstaendig`). Eine Nachprüfung nach § 12h Abs 4 und 5 ist nicht geprüft. `nein` heißt nur, dass § 12h sie
nicht trägt.
@key 20008552/p12h/abs1 -/
def dienstleistungZulaessig (staatsangehoerigEwrCh rechtmaessigDort voruebergehend vomAuslaendischenArbeitsort : Bool)
    (meldung : Wertung) (untersagt : Bool) : Wertung :=
  if untersagt || !(rechtmaessigDort && voruebergehend && vomAuslaendischenArbeitsort) || meldung == .nein then .nein
  else if staatsangehoerigEwrCh then meldung else .offen

/-- Ohne Meldung `nein`, bei unbekanntem Stand der Meldung `offen`. -/
theorem beispiel_dienstleistung :
    dienstleistungZulaessig true true true true .ja false = .ja ∧
    dienstleistungZulaessig true true true true .nein false = .nein ∧
    dienstleistungZulaessig true true true true .offen false = .offen ∧
    dienstleistungZulaessig false true true true .ja false = .offen ∧
    dienstleistungZulaessig false true true true .nein false = .nein ∧
    dienstleistungZulaessig true false true true .ja false = .nein ∧
    dienstleistungZulaessig true true false true .ja false = .nein ∧
    dienstleistungZulaessig true true true false .ja false = .nein ∧
    dienstleistungZulaessig true true true true .ja true = .nein := by decide

/-- § 12h Abs 2 Z 2: die Unterlagen neben der Bescheinigung. -/
structure Meldung where
  qualifikationsnachweis : Bool
  staatsangehoerigkeit : Bool
  haftpflichtversicherung : Bool
  keineUntersagungUndVorstrafen : Bool
  deutschErklaerung : Bool

/-- § 12h Abs 2 Z 2: Sind die Unterlagen vollständig? Annahme: Die Bescheinigung nach Z 1 hat den verlangten Inhalt
(rechtmäßige Ausübung im Herkunftsstaat); geprüft wird hier nur ihr Alter (`bescheinigungAktuell`).
@key 20008552/p12h/abs2 -/
def meldungVollstaendig (bescheinigungAktuell : Wertung) (m : Meldung) : Wertung :=
  Wertung.und bescheinigungAktuell
    (Wertung.ofBool (m.qualifikationsnachweis && m.staatsangehoerigkeit && m.haftpflichtversicherung &&
      m.keineUntersagungUndVorstrafen && m.deutschErklaerung))

/-- § 12h Abs 2 Z 1: Die Bescheinigung der Herkunftsbehörde darf bei Vorlage nicht älter als zwölf Monate sein.
@key 20008552/p12h/abs2 -/
def bescheinigungAktuell (ausgestellt vorlage : Datum) : Option Wertung := nichtAelterAls 12 ausgestellt vorlage

/-- Eine vollständige Meldung. -/
def musterMeldung : Meldung := ⟨true, true, true, true, true⟩

/-- Zwölf Monate: Ausgestellt am 2. März 2026, Vorlage am 2. März 2027 noch aktuell, am 3. nicht mehr. -/
theorem bescheinigung_zwoelf_monate :
    bescheinigungAktuell ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    bescheinigungAktuell ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel

example : meldungVollstaendig .ja musterMeldung = .ja ∧
    meldungVollstaendig .ja { musterMeldung with haftpflichtversicherung := false } = .nein ∧
    meldungVollstaendig .ja { musterMeldung with qualifikationsnachweis := false } = .nein ∧
    meldungVollstaendig .ja { musterMeldung with staatsangehoerigkeit := false } = .nein ∧
    meldungVollstaendig .ja { musterMeldung with keineUntersagungUndVorstrafen := false } = .nein ∧
    meldungVollstaendig .ja { musterMeldung with deutschErklaerung := false } = .nein ∧
    meldungVollstaendig .offen musterMeldung = .offen := by
  decide

/-- § 12h Abs 2 Satz 1 und 2: Ist der Zeitpunkt der Meldung in Ordnung? Die Vorlage vorab verlangt das Gesetz vor einer
Tätigkeit, die einen vorübergehenden Aufenthalt im Bundesgebiet erfordert; sonst `none`. Danach genügt sie nur, wenn
eine vorherige Anzeige wegen Dringlichkeit nicht möglich war und die Verständigung unverzüglich (Wertung) folgt.
@key 20008552/p12h/abs2 -/
def meldungZeitgerecht (erfordertAufenthalt vorDerTaetigkeit dringlichUnmoeglich : Bool) (unverzueglich : Wertung) :
    Option Wertung :=
  if !erfordertAufenthalt then none
  else if vorDerTaetigkeit then some .ja
  else if dringlichUnmoeglich then some unverzueglich else some .nein

/-- Ohne Dringlichkeit genügt die nachträgliche Meldung nie (ausgewiesen). -/
theorem dringlich_nachher (u : Wertung) :
    meldungZeitgerecht true false false u = some .nein ∧ meldungZeitgerecht true false true u = some u := ⟨rfl, rfl⟩

example : meldungZeitgerecht true true false .nein = some .ja ∧ meldungZeitgerecht true false false .ja = some .nein ∧
    meldungZeitgerecht true false true .ja = some .ja ∧ meldungZeitgerecht false false false .ja = none := by decide

/-- § 12h Abs 3: Zu erneuern ist einmal jährlich, wenn in dem Jahr Tätigkeiten beabsichtigt sind, und bei wesentlicher
Änderung unverzüglich.
@key 20008552/p12h/abs3 -/
def neueMeldungNoetig (taetigkeitImJahrBeabsichtigt meldungFuerDasJahr wesentlicheAenderung : Bool) : Bool :=
  (taetigkeitImJahrBeabsichtigt && !meldungFuerDasJahr) || wesentlicheAenderung

example : neueMeldungNoetig true false false = true ∧ neueMeldungNoetig true true false = false ∧
    neueMeldungNoetig false false false = false ∧ neueMeldungNoetig false true true = true := by decide

/-- § 12h Abs 5 Satz 1 und 2: Binnen eines Monats nach vollständiger Meldung ist über die Entscheidung (oder über die
Verzögerungsgründe und den Zeitplan) zu unterrichten.
@key 20008552/p12h/abs5 -/
def unterrichtungRechtzeitig (vollstaendig tag : Datum) : Option Wertung :=
  if Datum.lt tag vollstaendig then none else
  abStichtag inkraft vollstaendig (hoechstfrist vollstaendig 1 tag)

/-- § 12h Abs 5 Satz 3: Entscheidung spätestens zwei Monate nach Vorlage der vollständigen Unterlagen.
@key 20008552/p12h/abs5 -/
def nachpruefungRechtzeitig (vollstaendig tag : Datum) : Option Wertung :=
  if Datum.lt tag vollstaendig then none else
  abStichtag inkraft vollstaendig (hoechstfrist vollstaendig 2 tag)

/-- Vollständig am 2. März 2026: die Unterrichtung bis 2. April, der 2. Mai für die Entscheidung ist ein Samstag, am
Montag, 4. Mai, ist offen, ob die Frist gewahrt ist. -/
theorem nachpruefung_fristen :
    unterrichtungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    unterrichtungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    nachpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧
    nachpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    nachpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    nachpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    unterrichtungRechtzeitig ⟨2024, 12, 2⟩ ⟨2025, 1, 2⟩ = none := by decide +kernel

/-- § 12h Abs 6 Satz 1: Eine Eignungsprüfung ist anzubieten, wenn die Nachprüfung einen wesentlichen Unterschied
ergibt, der die Gesundheit gefährden könnte und nicht durch Berufserfahrung oder formell anerkanntes lebenslanges
Lernen ausgeglichen werden kann.
@key 20008552/p12h/abs6 -/
def pruefungAnzubieten (wesentlich gesundheitsgefaehrdend ausgleichbar : Wertung) : Wertung :=
  Wertung.und wesentlich (Wertung.und gesundheitsgefaehrdend (Wertung.nicht ausgleichbar))

/-- § 12h Abs 6 Satz 2: Untersagt wird, wenn die Prüfung anzubieten war und die fehlenden Kenntnisse in ihr nicht
nachgewiesen werden. `nachweisErbracht = .offen`: die Prüfung steht noch aus.
@key 20008552/p12h/abs6 -/
def zuUntersagen (wesentlich gesundheitsgefaehrdend ausgleichbar nachweisErbracht : Wertung) : Wertung :=
  Wertung.und (pruefungAnzubieten wesentlich gesundheitsgefaehrdend ausgleichbar) (Wertung.nicht nachweisErbracht)

/-- Ein Unterschied, der die Gesundheit nicht gefährden kann, führt nie zur Untersagung. -/
theorem nur_bei_gefahr (w a n : Wertung) : zuUntersagen w .nein a n = .nein := by
  cases w <;> cases a <;> cases n <;> rfl

example : zuUntersagen .ja .ja .nein .nein = .ja ∧ zuUntersagen .ja .ja .nein .ja = .nein ∧
    zuUntersagen .ja .ja .ja .nein = .nein ∧ zuUntersagen .nein .ja .nein .nein = .nein ∧
    zuUntersagen .ja .ja .nein .offen = .offen ∧ pruefungAnzubieten .ja .offen .nein = .offen := by decide

/-- § 12h Abs 6 Satz 1: Die Gelegenheit zur Eignungsprüfung ist innerhalb eines Monats ab Zustellung der Entscheidung
zu geben. `none` vor der Zustellung.
@key 20008552/p12h/abs6 -/
def gelegenheitRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  if Datum.lt tag zustellung then none else
  abStichtag inkraft zustellung (hoechstfrist zustellung 1 tag)

example : gelegenheitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    gelegenheitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    gelegenheitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

/-! ## Bescheinigungen (§ 12a Abs 8, § 12h Abs 9) -/

/-- § 12h Abs 9: Bescheinigung zum Zweck der vorübergehenden Dienstleistung in einem anderen Staat, auf Antrag, für
Eingetragene, die hier rechtmäßig ausüben und denen die Berechtigung nicht, auch nicht vorübergehend, entzogen ist.
@key 20008552/p12h/abs9 -/
def bescheinigung12h (antrag zumZweckDerDienstleistung eingetragen uebtRechtmaessigAus entzogen : Bool) : Bool :=
  antrag && zumZweckDerDienstleistung && eingetragen && uebtRechtmaessigAus && !entzogen

/-- § 12a Abs 8 Satz 1: Bescheinigung zum Zweck der Dienstleistung in einem anderen Staat, auf Antrag, für
Staatsangehörige, die den Beruf in Österreich berufsmäßig rechtmäßig ausüben und den Qualifikationsnachweis besitzen.
Für andere Personen ist offen, ob § 12a Abs 6 hier gilt.
@key 20008552/p12a/abs8 -/
def bescheinigung12a (antrag zumZweckDerDienstleistung staatsangehoerigEwrCh uebtRechtmaessigAus
    qualifikationsnachweis : Bool) : Wertung :=
  if !(antrag && zumZweckDerDienstleistung && uebtRechtmaessigAus && qualifikationsnachweis) then .nein
  else if staatsangehoerigEwrCh then .ja else .offen

/-- § 12a Abs 8 Satz 2: Erlischt die Berufsberechtigung, wird die Bescheinigung erforderlichenfalls eingezogen.
@key 20008552/p12a/abs8 -/
def einzuziehen (berechtigungErloschen erforderlich : Bool) : Bool := berechtigungErloschen && erforderlich

example : bescheinigung12h true true true true false = true ∧ bescheinigung12h true true true true true = false ∧
    bescheinigung12h false true true true false = false ∧ bescheinigung12h true false true true false = false ∧
    bescheinigung12h true true false true false = false ∧ bescheinigung12h true true true false false = false ∧
    bescheinigung12a true true true true true = .ja ∧ bescheinigung12a true true false true true = .offen ∧
    bescheinigung12a false true true true true = .nein ∧ bescheinigung12a true false true true true = .nein ∧
    bescheinigung12a true true true false true = .nein ∧ bescheinigung12a true true true true false = .nein ∧
    einzuziehen true true = true ∧ einzuziehen true false = false ∧ einzuziehen false true = false := by decide

/-! ## Lehre, Forschung und Fortbildung auf Zeit (§ 12j) -/

/-- § 12j Abs 1: die Voraussetzungen. Die Felder `berufssitzInOesterreich` und `berufssitzInEwrCh` meinen jeweils
„Berufssitz oder Dienstort“. -/
structure Gastlehre where
  qualifikationAusEwrCh : Bool
  berufssitzInOesterreich : Bool
  berufssitzInEwrCh : Bool
  voruebergehend : Bool
  /-- Zweck: Lehre, Forschung oder fachliche Aus- und Fortbildung. -/
  lehreForschungFortbildung : Bool
  imRahmenAnerkannterAusbildungseinrichtung : Bool

/-- § 12j Abs 1 Satz 1: Erlaubt § 12j die Ausübung ohne Anerkennung und ohne Meldung nach § 12h? `false` heißt nur,
dass § 12j sie nicht trägt; andere Wege bleiben.
@key 20008552/p12j/abs1 -/
def gastlehreZulaessig (g : Gastlehre) : Bool :=
  g.qualifikationAusEwrCh && !g.berufssitzInOesterreich && g.berufssitzInEwrCh && g.voruebergehend &&
    g.lehreForschungFortbildung && g.imRahmenAnerkannterAusbildungseinrichtung

/-- Ein Gastvortrag an einer anerkannten Ausbildungseinrichtung. -/
def musterGastlehre : Gastlehre := ⟨true, false, true, true, true, true⟩

example : gastlehreZulaessig musterGastlehre = true ∧
    gastlehreZulaessig { musterGastlehre with qualifikationAusEwrCh := false } = false ∧
    gastlehreZulaessig { musterGastlehre with berufssitzInOesterreich := true } = false ∧
    gastlehreZulaessig { musterGastlehre with berufssitzInEwrCh := false } = false ∧
    gastlehreZulaessig { musterGastlehre with voruebergehend := false } = false ∧
    gastlehreZulaessig { musterGastlehre with lehreForschungFortbildung := false } = false ∧
    gastlehreZulaessig { musterGastlehre with imRahmenAnerkannterAusbildungseinrichtung := false } = false := by decide

/-- § 12j Abs 2 Satz 1: Die Bekanntgabe hat bis längstens eine Woche vor Aufnahme der Tätigkeit zu erfolgen. Zurückgerechnet:
bis zum vorangehenden Werktag sicher, nach dem rechnerischen Tag zu spät, dazwischen offen. `none` vor dem
1. Jänner 2025 und bei einer Bekanntgabe vor 2000 (dort rechnet der Kalender nicht).
@key 20008552/p12j/abs2 -/
def ankuendigungRechtzeitig (bekanntgabe aufnahme : Datum) : Option Wertung :=
  if bekanntgabe.jahr < 2000 then none else
  abStichtag inkraft aufnahme
    ((Fristende.Fristfunktion.rueckwaertsBehoerde.ende Fristende.argKalender (aufnahme.toTag - 7)).rechtzeitig
      bekanntgabe.toTag)

/-- § 12j Abs 2 Satz 2: Die Verständigung nennt mindestens Zeitpunkt, Dauer, Ort und Inhalt; sie ist schriftlich und
kommt von den zur Vertretung nach außen Berufenen der Einrichtung.
@key 20008552/p12j/abs2 -/
def verstaendigungOrdentlich (zeitpunkt dauer ort inhalt schriftlich vonVertretung : Bool) : Bool :=
  zeitpunkt && dauer && ort && inhalt && schriftlich && vonVertretung

/-- Aufnahme am Montag, 16. März 2026: Eine Woche davor ist Montag, 9. März. Aufnahme am Sonntag, 15. März: der Tag
eine Woche davor ist Sonntag, 8. März; bis Freitag, 6. März, sicher rechtzeitig, am 7. und 8. März offen. -/
theorem ankuendigung_grenzen :
    ankuendigungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    ankuendigungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 3, 16⟩ = some .nein ∧
    ankuendigungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 3, 15⟩ = some .ja ∧
    ankuendigungRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 15⟩ = some .offen ∧
    ankuendigungRechtzeitig ⟨2026, 3, 8⟩ ⟨2026, 3, 15⟩ = some .offen ∧
    ankuendigungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 15⟩ = some .nein ∧
    ankuendigungRechtzeitig ⟨2024, 12, 1⟩ ⟨2024, 12, 16⟩ = none ∧
    ankuendigungRechtzeitig ⟨1999, 3, 1⟩ ⟨2026, 3, 16⟩ = none := by decide +kernel

example : verstaendigungOrdentlich true true true true true true = true ∧
    verstaendigungOrdentlich false true true true true true = false ∧
    verstaendigungOrdentlich true false true true true true = false ∧
    verstaendigungOrdentlich true true false true true true = false ∧
    verstaendigungOrdentlich true true true false true true = false ∧
    verstaendigungOrdentlich true true true true false true = false ∧
    verstaendigungOrdentlich true true true true true false = false := by decide

end AustrianLawLean.PsychG.Dienstleistung

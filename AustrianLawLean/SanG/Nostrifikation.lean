import AustrianLawLean.GesundheitsAnerkennung.Gemeinsam

/-!
# Nostrifikation einer ausländischen Ausbildung als Sanitäterin oder Sanitäter (§§ 19, 20, 21 SanG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Sanitätergesetz (SanG), Gesetzesnummer `20001744`.
Dokumentnummern: § 19 (`NOR40097369`) (seit 20. 10. 2007), § 20 (`NOR40161802`) (seit 25. 4. 2014), § 21 (`NOR40027462`) (seit
1. 7. 2002).

Zitate (am 31. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 20 Abs 1:** „sind berechtigt, die Anerkennung ihrer außerhalb Österreichs erworbenen Urkunden über eine mit Erfolg
  abgeschlossene Ausbildung als Sanitäter beim Landeshauptmann zu beantragen.“
* **§ 20 Abs 6:** „Im Rahmen der Nostrifikation ist eine einschlägige Berufserfahrung zu berücksichtigen, sofern diese
  fehlende Inhalte abdeckt.“
* **§ 21 Abs 3:** „Die Berechtigung zur Ausübung des Berufs bzw. der Tätigkeiten des Sanitäters entsteht erst mit Eintragung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen nehmen den Tag des Antrags (`antrag`) und antworten `none` vor dem Beginn der modellierten Fassung:
§ 19 ab 20. 10. 2007, § 20 ab 25. 4. 2014, § 21 ab 1. 7. 2002. Frühere Fassungen sind nicht modelliert. Eine Übergangsregel
für am jeweiligen Beginn anhängige Verfahren wurde nicht gefunden.

## Lesarten

* **Flucht.** Für Asylberechtigte, subsidiär Schutzberechtigte und Vertriebene gilt neben diesem Gesetz § 8 AuBG
  (`GesundheitsAnerkennung.mitAubg`): Können sie Unterlagen wegen der Flucht nicht vorlegen, ist die Unvollständigkeit nur `offen`.
* **Asyl.** Der Text nennt Asyl nach dem Asylgesetz 1997. `asylGewaehrt` ist eine Wertung; ob Asyl nach einem späteren
  Asylgesetz genügt, lässt das Modell offen.
* **Berufserfahrung.** „sofern diese fehlende Inhalte abdeckt“ kann sich auf einzelne Inhalte beziehen; `erfahrungDecktAlles`
  meint, dass alle fehlenden Inhalte gedeckt sind. Deckt die Erfahrung nur einen Teil, bleibt die Bedingung für den Rest:
  `mitBedingungen`.

## Rechtsprechung

Eine RIS-Abfrage nach dem Gesetzestitel ‚Sanitätergesetz‘ (VwGH, Verwaltungsgerichte, VfGH; 30. Dezember 2026) ergab keinen Rechtssatz zu diesem
Gesetz; die ordentlichen Gerichte wurden nicht abgefragt. Ein Rechtsprechungssatz fehlt daher.

## Nicht modelliert

* Ob die ausländische Ausbildung gleichwertig ist (Wertung, Eingabe); welcher Landeshauptmann zuständig ist (der Text
  sagt es nicht).
* @nicht-modelliert 20001744/p20/abs3: Form der Unterlagen (Original oder beglaubigte Abschrift mit Übersetzung).
* @nicht-modelliert 20001744/p21/abs1: wer über die Zulassung zur Ergänzung entscheidet.
* @nicht-modelliert 20001744/p21/abs2: Verweis auf die Ausbildungsregeln (Ausschluss, Prüfungen, Wiederholungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 bis 21 SanG | `ohne_wohnsitz_und_bewerbung_nicht`, `reisepass_ohne_asyl`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.SanG.Nostrifikation

open AustrianLawLean.GesundheitsAnerkennung

/-- Beginn der Fassung des § 19. -/
def geltungsbeginn19 : Datum := ⟨2007, 10, 20⟩
/-- Beginn der Fassung des § 20. -/
def geltungsbeginn20 : Datum := ⟨2014, 4, 25⟩
/-- Beginn der Fassung des § 21. -/
def geltungsbeginn21 : Datum := ⟨2002, 7, 1⟩

/-- § 20 Abs 1: Antragsberechtigt ist, wer einen Hauptwohnsitz in Österreich hat oder sich um eine Anstellung in Österreich
    bewirbt, für die die Nostrifikation Voraussetzung ist, **und** eine im Ausland staatlich anerkannte Ausbildung als
    Sanitäter absolviert hat.
    @key 20001744/p20/abs1 -/
def antragsberechtigt (antrag : Datum) (hauptwohnsitz bewerbungMitNostrifikationAlsVoraussetzung
    staatlichAnerkannteAuslandsausbildung : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn20 antrag
    ((hauptwohnsitz || bewerbungMitNostrifikationAlsVoraussetzung) && staatlichAnerkannteAuslandsausbildung)

/-- Die Nachweise des § 20 Abs 2. -/
structure Unterlagen where
  reisepass : Bool
  wohnsitzOderBewerbung : Bool
  vergleichbarkeit : Bool
  lehrveranstaltungen : Bool
  abschlussurkunde : Bool

/-- § 20 Abs 2 und 4: Sind die Nachweise vollständig? Der Reisepass entfällt bei gewährtem Asyl. Fehlt Z 3 oder 4, ist die
    Verzichtsentscheidung (`verzicht`, § 20 Abs 5) maßgeblich. Daneben gilt für Flüchtlinge § 8 AuBG
    (`GesundheitsAnerkennung.mitAubg`).
    @key 20001744/p20/abs2
    @key 20001744/p20/abs4 -/
def unterlagenVollstaendig (antrag : Datum) (schutz : Schutz) (nichtBeibringbar asylGewaehrt : Wertung) (u : Unterlagen)
    (verzicht : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn20 antrag
    (mitAubg antrag schutz nichtBeibringbar
      (Wertung.und (Wertung.und (Wertung.oder (Wertung.ofBool u.reisepass) (reisepassNoetig asylGewaehrt).nicht)
          (Wertung.ofBool (u.wohnsitzOderBewerbung && u.abschlussurkunde)))
        (if u.vergleichbarkeit && u.lehrveranstaltungen then .ja else verzicht)))

/-- § 20 Abs 5: Kann von den Nachweisen nach Abs 2 Z 3 und 4 abgesehen werden? Beide Voraussetzungen sind nötig; die
    Entscheidung selbst ist Ermessen.
    @key 20001744/p20/abs5 -/
def unterlagenVerzichtbar (antrag : Datum) (nichtBeibringbarGlaubhaft restReicht : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn20 antrag (unterlagenVerzicht nichtBeibringbarGlaubhaft restReicht)

/-- § 20 Abs 6 bis 8: Ergebnis der Prüfung der Gleichwertigkeit.
    @key 20001744/p20/abs6
    @key 20001744/p20/abs7
    @key 20001744/p20/abs8 -/
def ergebnis (antrag : Datum) (nachAusbildung erfahrungDecktAlles : Wertung) : Option Gleichwertigkeit :=
  Berufsanerkennung.abFassung geltungsbeginn20 antrag (gleichwertigkeit nachAusbildung erfahrungDecktAlles)

/-- § 20 Abs 8: Die Nostrifikation ist an eine oder beide Bedingungen zu knüpfen (Ergänzungsprüfung, Praktikum); eine
    Entscheidung ohne eine der beiden ist keine Bedingung.
    @key 20001744/p20/abs8/satz1 -/
def bedingungZulaessig (antrag : Datum) (g : Gleichwertigkeit) (ergaenzungspruefung praktikum : Bool) : Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn20 antrag
    (if g = .mitBedingungen then some (ergaenzungspruefung || praktikum) else none)).join

/-- § 19: Gilt die ausländische Urkunde als Qualifikationsnachweis? Für Urkunden, die unter die
    EWR-Regel fallen, sagt die Bestimmung nichts (`none`).
    @key 20001744/p19 -/
def urkundeGilt (antrag : Datum) (faelltUnterEwrRegel festgestellt bedingungenVorgeschrieben bedingungenErfuellt : Bool) :
    Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn19 antrag
    (if faelltUnterEwrRegel then none
     else some (drittlandUrkundeGilt festgestellt bedingungenVorgeschrieben bedingungenErfuellt))).join

/-- § 21 Abs 3: Die Berechtigung entsteht erst mit der Eintragung (vorausgesetzt ist, dass eine Maßnahme oder Bedingung vorgeschrieben wurde).
    @key 20001744/p21/abs3 -/
def berechtigtNachBedingungen (antrag : Datum) (eingetragen : Bool) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn21 antrag (berechtigtNachAuflage eingetragen)

/-! ## Sätze -/

/-- Ohne Hauptwohnsitz und ohne Bewerbung in Österreich gibt es keine Antragsberechtigung. -/
theorem ohne_wohnsitz_und_bewerbung_nicht (antrag : Datum) (h : Datum.le geltungsbeginn20 antrag = true) (a : Bool) :
    antragsberechtigt antrag false false a = some false := by
  simp [antragsberechtigt, Berufsanerkennung.abFassung, h]

/-- Ohne Asyl und außerhalb des Personenkreises des § 8 AuBG kommt ohne Reisepass keine vollständige Unterlage zustande. -/
theorem reisepass_ohne_asyl (antrag : Datum) (h : Datum.le geltungsbeginn20 antrag = true) (u : Unterlagen) (w f : Wertung)
    (hr : u.reisepass = false) : unterlagenVollstaendig antrag .keiner f .nein u w = some .nein := by
  cases w <;> simp [unterlagenVollstaendig, mitAubg, aubgPersonenkreis, Berufsanerkennung.abFassung, h, reisepassNoetig, hr,
    Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

example : antragsberechtigt ⟨2027, 1, 4⟩ true false true = some true ∧
    antragsberechtigt ⟨2027, 1, 4⟩ false true true = some true ∧
    antragsberechtigt ⟨2027, 1, 4⟩ true true false = some false ∧
    antragsberechtigt ⟨2014, 4, 24⟩ true true true = none := by decide
example : antragsberechtigt ⟨2027, 1, 4⟩ false false true = some false :=
  ohne_wohnsitz_und_bewerbung_nicht ⟨2027, 1, 4⟩ (by decide) true
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨false, true, true, true, true⟩ .nein = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .nein ⟨true, true, false, true, true⟩ .offen = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .nein ⟨true, true, false, true, true⟩ .nein = some .nein := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .ja .nein ⟨false, true, true, true, true⟩ .ja = some .nein :=
  reisepass_ohne_asyl ⟨2027, 1, 4⟩ (by decide) _ .ja .ja rfl
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .subsidiaer .ja .nein ⟨true, true, true, true, false⟩ .nein = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .subsidiaer .nein .nein ⟨true, true, true, true, false⟩ .nein = some .nein := by decide
example : unterlagenVerzichtbar ⟨2027, 1, 4⟩ .ja .ja = some .offen ∧
    unterlagenVerzichtbar ⟨2027, 1, 4⟩ .nein .ja = some .nein := by decide
example : ergebnis ⟨2027, 1, 4⟩ .ja .nein = some .gegeben ∧ ergebnis ⟨2027, 1, 4⟩ .nein .ja = some .gegeben ∧
    ergebnis ⟨2027, 1, 4⟩ .nein .nein = some .mitBedingungen ∧ ergebnis ⟨2027, 1, 4⟩ .nein .offen = some .offen := by decide
example : bedingungZulaessig ⟨2027, 1, 4⟩ .mitBedingungen false true = some true ∧
    bedingungZulaessig ⟨2027, 1, 4⟩ .mitBedingungen false false = some false ∧
    bedingungZulaessig ⟨2027, 1, 4⟩ .gegeben true true = none := by decide
example : urkundeGilt ⟨2027, 1, 4⟩ false true true false = some false ∧
    urkundeGilt ⟨2027, 1, 4⟩ false true false false = some true ∧ urkundeGilt ⟨2027, 1, 4⟩ true true false false = none ∧
    urkundeGilt ⟨2007, 10, 19⟩ false true false false = none := by decide
example : berechtigtNachBedingungen ⟨2027, 1, 4⟩ false = some .nein ∧
    berechtigtNachBedingungen ⟨2027, 1, 4⟩ true = some .offen := by decide

end AustrianLawLean.SanG.Nostrifikation

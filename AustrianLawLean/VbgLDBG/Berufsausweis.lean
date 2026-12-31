import AustrianLawLean.Berufsanerkennung.Voraussetzungen

/-!
# Vorarlberg: partieller Berufszugang, Europäischer Berufsausweis und Vorwarnung

Landesrecht Vorarlberg, Gesetzesnummer 20000091 (Landes-Dienstleistungs- und Berufsrechtsgesetz). Modelliert sind
§ 20 Abs 1 und 3, § 21 Abs 2, § 22 Abs 2 bis 4, § 24 Abs 2 und 3, § 25 Abs 4 und 5 und § 29 Abs 1, 2, 4 und 6. Fassung:
§ 20 (`LVB40011738`), § 21 (`LVB40011739`), § 22 (`LVB40011740`), § 24 (`LVB40011742`), § 25 (`LVB40011743`), § 29
(`LVB40011747`), abgerufen am 29. Dezember 2026. Die Ausstellungsfristen des § 22 Abs 5 und 6 und die drei Wochen nach
einer Mängelfrist (§ 25 Abs 6) stehen in `VbgLDBG.Fristen`.

## Geltungsbeginn

Die Fassungen gelten seit 13. Mai 2016 (LGBl. Nr. 58/2016). Anträge, Entscheidungen und Ereignisse vor diesem Tag: `none`.

## Lesarten

* **Bestätigung in einer Woche, Prüfung in einem Monat** sind Fristen der Behörde im Verfahren (`verfahrensfrist`; § 33
  Abs 2 AVG). Die Warnung und die Löschung binnen drei Tagen sind es nicht; dort bleibt der freie Tag `offen`
  (`dreiTage`).
* **Beginn der Monatsfrist (§ 24 Abs 3).** Der Text nennt nur „binnen eines Monats“; das Modell zählt ab dem Einlangen.
* **Weder gemeinsamer Rahmen noch Voraussetzungen erfüllt (§ 22 Abs 3 lit a).** Das Modell führt das als Anerkennung unter
  Auflage; dass die dort „genannten Vorschriften“ die Anerkennung auch ganz versagen können, ist nicht abgebildet.
* **Partieller Zugang (§ 20).** Die Anerkennung ist mit Bescheid vorzunehmen, wenn lit a bis c erfüllt sind und kein
  zwingender Grund nach Abs 3 entgegensteht.

* **Frühjahr 2020.** Die Fristen der Behörde rechnen die Verlängerung nach dem COVID-19-Verwaltungsrechtlichen
  Begleitgesetz mit (`verfahrensfrist` und `dreiTage`): Wo eine Frist die Zeit vom 22. März bis 30. April 2020 berührt, ist
  bis zum spätesten verlängerten Ende `offen`.

## Rechtsprechung

Gesucht am 30. Dezember 2026 (RIS, Landesverwaltungsgericht Vorarlberg, Wortsuche „Berufsqualifikationen“ und
„Dienstleistungs“): kein Rechtssatz zu diesem Gesetz gefunden. Nach der Norm, beim VwGH und beim VfGH wurde nicht gesucht.

## Nicht modelliert

* § 19 (Anerkennung nach den landesrechtlichen Vorschriften), § 20 Abs 2, 4 und 5: Verfahren und Berufsbezeichnung, § 21
  Abs 1 und 3, § 22 Abs 1, 7 bis 9, § 23, § 25 Abs 1 bis 3 und 7 bis 9: Begriffe, Zuständigkeit, Einbringung, Inhalt,
  Mitteilungen und Drittstaaten.
* § 24 Abs 1, 4 und 5; § 26 (IMI-Datei, Erinnerung alle zwei Jahre); § 27 (Verordnung); § 28 und § 30 (Zusammenarbeit).
* § 29 Abs 3 (Ablaufdatum) und Abs 5 (Überprüfung der Warnung).
* §§ 31 bis 34: Verhältnismäßigkeitsprüfung von Berufsreglementierungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20 bis 22, 24, 25, 29 VbgLDBG | `ausweis_ja_bei_rahmen`

namespace AustrianLawLean.VbgLDBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Der Tag, ab dem die Fassung der §§ 20 bis 29 gilt (LGBl. Nr. 58/2016). -/
def inkraftAusweisVbg : Datum := ⟨2016, 5, 13⟩

/-- § 20 Abs 1, 3 und 5: Anerkennung für den partiellen Berufszugang. `nachweisVonMitgliedstaat`: Ausbildungsnachweise,
    die Angehörigen der Mitgliedstaaten von einer zuständigen Stelle eines Mitgliedstaates ausgestellt wurden, oder nach
    Abs 5 gleichzustellende.
    @key 20000091/p20/abs1/satz1 @key 20000091/p20/abs1/lita @key 20000091/p20/abs1/litb @key 20000091/p20/abs1/litc @key 20000091/p20/abs3 @key 20000091/p20/abs5/satz1 -/
def partiellerZugangVbg (antrag : Datum) (nachweisVonMitgliedstaat qualifiziert vollerAusgleichNoetig trennbar
    zwingenderGrund : Wertung) : Option Wertung :=
  abFassung inkraftAusweisVbg antrag (Wertung.und nachweisVonMitgliedstaat
    (partiellerZugang qualifiziert vollerAusgleichNoetig trennbar zwingenderGrund))

/-- § 21 Abs 2: Ein Europäischer Berufsausweis darf nur Unionsbürgern und Gleichgestellten und nur für Berufe mit
    Durchführungsrechtsakt der Kommission ausgestellt werden (notwendige Voraussetzungen; `false` schließt ihn aus).
    @key 20000091/p21/abs2 -/
def ausweisNichtAusgeschlossenVbg (unionsbuergerOderGleichgestellt berufMitDurchfuehrungsrechtsakt : Bool) : Bool :=
  unionsbuergerOderGleichgestellt && berufMitDurchfuehrungsrechtsakt

/-- § 22 Abs 2, 3 lit a und 4: Ausweis zum Nachweis der Qualifikation in Vorarlberg. `erfuellt`: die Voraussetzungen nach
    den Vorschriften über den Beruf.
    @key 20000091/p22/abs2/satz1 @key 20000091/p22/abs2/satz2 @key 20000091/p22/abs3/satz1 @key 20000091/p22/abs3/lita @key 20000091/p22/abs4/satz1 @key 20000091/p22/abs4/satz2 -/
def ausweisQualifikationVbg (antrag : Datum) (rahmen erfuellt : Wertung) (ersuchenUnerfuellt : Bool)
    (feststellbar : Wertung) : Option Ausweisfolge :=
  abFassung inkraftAusweisVbg antrag (nachErsuchen ersuchenUnerfuellt feststellbar (ausweisNiederlassung rahmen erfuellt))

/-- § 22 Abs 2, 3 lit b und 4: Ausweis für vorübergehende Dienstleistungen in Berufen der öffentlichen Gesundheit oder
    Sicherheit. `ohneAusgleich`: ohne weitere Ausgleichsmaßnahme berechtigt. Sonst ist mit Bescheid der wesentliche
    Unterschied festzustellen und eine Eignungsprüfung zu ermöglichen (`unterschiedFeststellen`).
    @key 20000091/p22/abs3/litb -/
def ausweisDienstleistungVbg (antrag : Datum) (rahmen ohneAusgleich : Wertung) (ersuchenUnerfuellt : Bool)
    (feststellbar : Wertung) : Option Ausweisfolge :=
  abFassung inkraftAusweisVbg antrag (nachErsuchen ersuchenUnerfuellt feststellbar
    (match ausweisDienstleistung rahmen ohneAusgleich with
     | .nachBerufsvorschriften => .unterschiedFeststellen
     | folge => folge))

/-- § 24 Abs 2 und § 25 Abs 4: Bestätigung des Einlangens „binnen einer Woche“.
    @key 20000091/p24/abs2 @key 20000091/p25/abs4 -/
def bestaetigungBinnenWoche (einlangen tag : Datum) : Option Wertung :=
  abFassung inkraftAusweisVbg einlangen (verfahrensfrist einlangen (einlangen.plusTage 7) tag)

/-- § 24 Abs 3: Prüfung der Dokumente auf Echtheit und Gültigkeit „binnen eines Monats“.
    @key 20000091/p24/abs3/satz1 -/
def dokumentenpruefungRechtzeitig (einlangen tag : Datum) : Option Wertung :=
  abFassung inkraftAusweisVbg einlangen (verfahrensfrist einlangen (einlangen.plusMonate 1) tag)

/-- § 25 Abs 5: Ausweis für sonstige Dienstleistungen nur für Personen, die zur Ausübung des Berufes in Vorarlberg
    berechtigt sind (notwendige Voraussetzung).
    @key 20000091/p25/abs5 -/
def sonstigeNichtAusgeschlossen (berechtigtInVorarlberg : Bool) : Bool := berechtigtInVorarlberg

/-- § 29 Abs 1 und 2: Die Warnung ist spätestens drei Tage nach der Entscheidung zu übermitteln, wenn die Untersagung oder
    Beschränkung einen landesrechtlich geregelten Sozialbetreuungsberuf oder einen Beruf der Pflege und Erziehung
    Minderjähriger betrifft. Für andere Berufe besteht diese Pflicht nach § 29 nicht (`none`).
    @key 20000091/p29/abs1 @key 20000091/p29/abs2/satz1 -/
def warnungRechtzeitigVbg (sozialbetreuungOderPflegeMinderjaehriger : Bool) (entscheidung tag : Datum) : Option Wertung :=
  if sozialbetreuungOderPflegeMinderjaehriger then abFassung inkraftAusweisVbg entscheidung (dreiTage entscheidung tag)
  else none

/-- § 29 Abs 4: Meldung über gefälschte Nachweise binnen drei Tagen nach der gerichtlichen Entscheidung (jeder
    landesrechtlich geregelte Beruf).
    @key 20000091/p29/abs4 -/
def faelschungsmeldungRechtzeitig (entscheidung tag : Datum) : Option Wertung :=
  abFassung inkraftAusweisVbg entscheidung (dreiTage entscheidung tag)

/-- § 29 Abs 6: Die Daten der Warnung sind innerhalb von drei Tagen nach Aufhebung der Warnung oder nach dem Ablauf der
    Geltungsdauer zu löschen.
    @key 20000091/p29/abs6/satz1 -/
def loeschungRechtzeitig (aufhebungOderAblauf tag : Datum) : Option Wertung :=
  abFassung inkraftAusweisVbg aufhebungOderAblauf (dreiTage aufhebungOderAblauf tag)

/-! ## Sätze -/

/-- § 22 Abs 2: Bei gemeinsamem Ausbildungsrahmen wird ausgestellt, auch wenn die Voraussetzungen nach den
    Berufsvorschriften nicht feststehen. -/
theorem ausweis_ja_bei_rahmen (t : Datum) (e : Wertung) (h : Datum.le inkraftAusweisVbg t = true) :
    ausweisQualifikationVbg t .ja e false .ja = some .ausstellen := by
  cases e <;> simp [ausweisQualifikationVbg, abFassung, nachErsuchen, ausweisNiederlassung, Wertung.oder, h]

example : ausweisQualifikationVbg ⟨2026, 3, 1⟩ .ja .nein false .ja = some .ausstellen :=
  ausweis_ja_bei_rahmen ⟨2026, 3, 1⟩ .nein (by decide)

/-- § 22 Abs 3 und 4: Ohne Rahmen entscheiden die Voraussetzungen; ein unerfülltes Ersuchen ohne andere Feststellbarkeit
    führt zur Abweisung. -/
example : ausweisQualifikationVbg ⟨2026, 3, 1⟩ .nein .nein false .ja = some .anerkennenMitAuflage ∧
    ausweisQualifikationVbg ⟨2026, 3, 1⟩ .nein .ja false .ja = some .ausstellen ∧
    ausweisQualifikationVbg ⟨2026, 3, 1⟩ .nein .offen false .ja = some .offen ∧
    ausweisQualifikationVbg ⟨2026, 3, 1⟩ .ja .ja true .nein = some .abweisen ∧
    ausweisQualifikationVbg ⟨2016, 5, 12⟩ .ja .ja false .ja = none ∧
    ausweisQualifikationVbg ⟨2016, 5, 13⟩ .ja .ja false .ja = some .ausstellen ∧
    ausweisDienstleistungVbg ⟨2026, 3, 1⟩ .nein .nein false .ja = some .unterschiedFeststellen ∧
    partiellerZugangVbg ⟨2026, 3, 1⟩ .ja .ja .ja .ja .nein = some .ja ∧
    partiellerZugangVbg ⟨2026, 3, 1⟩ .ja .ja .ja .ja .ja = some .nein ∧
    partiellerZugangVbg ⟨2026, 3, 1⟩ .nein .ja .ja .ja .nein = some .nein ∧
    ausweisNichtAusgeschlossenVbg true true = true ∧ ausweisNichtAusgeschlossenVbg false true = false ∧
    ausweisNichtAusgeschlossenVbg true false = false ∧
    sonstigeNichtAusgeschlossen true = true ∧ sonstigeNichtAusgeschlossen false = false := by
  decide

/-- § 24 Abs 2 und 3 und § 25 Abs 4: eine Woche und ein Monat ab dem 9. März 2026. -/
example : bestaetigungBinnenWoche ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    bestaetigungBinnenWoche ⟨2026, 3, 9⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    dokumentenpruefungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 4, 9⟩ = some .ja ∧
    dokumentenpruefungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 4, 10⟩ = some .nein ∧
    bestaetigungBinnenWoche ⟨2016, 5, 12⟩ ⟨2016, 5, 19⟩ = none ∧
    dokumentenpruefungRechtzeitig ⟨2016, 5, 12⟩ ⟨2016, 5, 19⟩ = none := by
  decide +kernel

/-- Frühjahr 2020: Eine Woche ab dem 18. März 2020 ist am 26. März noch nicht sicher abgelaufen. -/
example : bestaetigungBinnenWoche ⟨2020, 3, 18⟩ ⟨2020, 3, 26⟩ = some .offen := by decide +kernel

/-- § 29: drei Tage nach Montag, dem 9. März 2026, sind Donnerstag, der 12. März. Für andere Berufe als die genannten
    ist die Warnung nach Abs 1 nicht vorgeschrieben. -/
example : warnungRechtzeitigVbg true ⟨2026, 3, 9⟩ ⟨2026, 3, 12⟩ = some .ja ∧
    warnungRechtzeitigVbg true ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some .nein ∧
    warnungRechtzeitigVbg false ⟨2026, 3, 9⟩ ⟨2026, 3, 12⟩ = none ∧
    faelschungsmeldungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some .nein ∧
    loeschungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 12⟩ = some .ja ∧
    loeschungRechtzeitig ⟨2016, 5, 12⟩ ⟨2016, 5, 13⟩ = none ∧
    faelschungsmeldungRechtzeitig ⟨2016, 5, 12⟩ ⟨2016, 5, 13⟩ = none := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000091/p10/abs2/satz3: Form, Begründung, Bestätigung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p10/abs3/satz1: Form, Begründung, Bestätigung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p10/abs4/satz1: Form, Begründung, Bestätigung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p10/abs4/satz2: Form, Begründung, Bestätigung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p10/abs5: Form, Begründung, Bestätigung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p20/t1/satz1: Überschrift im Zwischenspeicher, keine Bestimmung.
@nicht-modelliert 20000091/p20/abs2: Verfahren, Berufsbezeichnung und Novellenvermerk; ohne eigene Rechnung.
@nicht-modelliert 20000091/p20/abs4/satz1: Verfahren, Berufsbezeichnung und Novellenvermerk; ohne eigene Rechnung.
@nicht-modelliert 20000091/p20/abs4/satz2: Verfahren, Berufsbezeichnung und Novellenvermerk; ohne eigene Rechnung.
@nicht-modelliert 20000091/p20/abs4/satz3: Verfahren, Berufsbezeichnung und Novellenvermerk; ohne eigene Rechnung.
@nicht-modelliert 20000091/p20/abs5/satz2: Verfahren, Berufsbezeichnung und Novellenvermerk; ohne eigene Rechnung.
@nicht-modelliert 20000091/p21/abs1/satz1: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs1/lita: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs1/litb: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/satz1: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/satz2: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/lita: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/litb: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/litc: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/litd: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/lite: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/satz1: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p21/abs3/satz2: Begriffsbestimmung und Inhalt des Ausweises.
@nicht-modelliert 20000091/p22/abs1/satz1: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs1/lita: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs1/litb: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs1/satz1: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs1/satz2: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs5/satz5: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs6/satz2: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs7: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs8: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs9/satz1: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p22/abs9/satz2: Zuständigkeit, Mitteilung, Wirkung und sinngemäße Geltung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/satz1: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/lita: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/litb: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/satz1: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/satz2: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/satz3: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs1/satz4: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs3/satz2: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs4: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs5/satz1: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p24/abs5/satz2: Zuständigkeit, Verfahren und Mitteilungen ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs1: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs2/satz1: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs2/satz2: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs2/satz3: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs3/satz1: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs3/satz2: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs3/satz3: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs7: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs8: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs9/satz1: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p25/abs9/satz2: Antrag, Verfahren, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000091/p29/abs2/lita: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs2/litb: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs2/litc: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs2/litd: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs2/lite: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs3: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs5/satz1: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs5/satz2: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs5/satz3: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
@nicht-modelliert 20000091/p29/abs6/satz2: Inhalt, Aktualisierung und Überprüfung der Warnung sowie Novellenvermerk.
-/

end AustrianLawLean.VbgLDBG

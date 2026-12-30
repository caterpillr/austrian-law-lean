import AustrianLawLean.TirEUBAG.Anerkennung

/-!
# Tirol: Europäischer Berufsausweis, Prüfung für andere Staaten und Vorwarnung

Landesrecht Tirol, Gesetzesnummer 20000613. Modelliert sind § 13 Abs 2, § 16 Abs 1, 2 und 4 bis 6, § 17 Abs 1, 3 und 4, § 15 Abs 2,
§ 19 Abs 1 und § 22 Abs 2 und 4 des EU-Berufsangelegenheiten-Gesetzes. Fassung: § 13 (`LTI40037776`), § 15
(`LTI40037778`), § 16 (`LTI40037779`), § 17 (`LTI40037780`), § 19 (`LTI40037782`), § 22 (`LTI40037785`), abgerufen am
29. Dezember 2026. Die Ausstellungsfristen und die Fiktion des § 16 Abs 7 und 8 stehen in `TirEUBAG.Fristen`.

## Geltungsbeginn

Seit 1. Jänner 2016 (§ 35 Abs 1). Anträge, Entscheidungen und Ereignisse vor diesem Tag: `none`.

## Lesarten

* **Voraussetzungen erfüllt, Maßnahme nötig (§ 16 Abs 5 lit a).** Die Behörde hat den Ausweis auszustellen, wenn die
  Antragstellerin „die Anerkennungsvoraussetzungen nach § 7 erfüllt; anderenfalls“ ist unter Bedingung anzuerkennen. Sind
  die Voraussetzungen des § 7 erfüllt, verlangt § 8 Abs 2 bis 4 aber eine Ausgleichsmaßnahme, so passt das eine zum
  Wortlaut (ausstellen), das andere zu § 8 (nur unter Bedingung): `offen`.
* **Niveaupaar des § 8 Abs 5.** § 16 Abs 5 lit a nennt nur § 7 und § 8 Abs 2 bis 4; § 8 Abs 5 verlangt für das Paar
  Befähigungsnachweis (lit a) und höchstes Niveau (lit e) die Abweisung des Anerkennungsantrags. Ob das auch den
  Ausweisantrag trifft, ist nicht ausgesprochen: `offen`, auch bei gemeinsamem Rahmen.
* **Beginn der Monatsfrist (§ 19 Abs 1).** Der Text nennt nur „binnen eines Monats“; das Modell zählt ab dem Einlangen.
* **§ 7 nicht erfüllt.** Abs 6 dritter Satz weist ab, wenn die Voraussetzungen nach Abs 1 nicht vorliegen; der zweite
  Halbsatz von Abs 5 lit a kann sich deshalb nur auf Ausgleichsmaßnahmen beziehen. Das Modell weist ab.
* **Bestätigung in einer Woche und Prüfung in einem Monat** sind Fristen der Behörde im Verfahren (`verfahrensfrist`,
  Samstag, Sonntag und Feiertag rücken; § 33 Abs 2 AVG). Die Warnung binnen drei Tagen ist es nicht; dort bleibt der freie
  Tag `offen` (`dreiTage`).
* **Drei Wochen (§ 17 Abs 3).** Die Vorfrist ist „der im § 15 Abs. 2 oder in einem Mängelbehebungsauftrag nach § 15 Abs. 2
  gesetzten Frist“: die Woche des § 15 Abs 2 oder die im Auftrag gesetzte Frist. Ihr rechnerisches Ende ist eine Eingabe; war diese Vorfrist
  selbst im Frühjahr 2020 verlängert, ist das verlängerte Ende einzugeben.

* **Frühjahr 2020.** Die Fristen der Behörde rechnen die Verlängerung nach dem COVID-19-Verwaltungsrechtlichen
  Begleitgesetz mit (`verfahrensfrist` und `dreiTage`): Wo eine Frist die Zeit vom 22. März bis 30. April 2020 berührt, ist
  bis zum spätesten verlängerten Ende `offen`.

## Rechtsprechung

Gesucht am 30. Dezember 2026 (RIS, Landesverwaltungsgericht Tirol: Norm-Suche zu §§ 7 und 8, Wortsuche
„Berufsangelegenheiten“ und „Berufsanerkennung“; VwGH „Berufsausweis“, VfGH „Berufsanerkennung“): kein Rechtssatz zu diesem
Gesetz gefunden; die meisten Treffer wurden nur nach dem Titel beurteilt. Die Abkürzung der Norm im RIS ist nicht bekannt, die Suche ist deshalb nicht vollständig.

## Nicht modelliert

* § 13 Abs 1 und 3, § 14 Abs 1 und 3, § 16 Abs 9, § 17 Abs 2, 7 und 8, § 18 (Verordnung): Begriff, Einbringung,
  Inhalt und Mitteilungen.
* § 14 Abs 2: Der Ausweis nach § 14 Abs 1 lit a berechtigt nur dann ohne weiteres, wenn die Berufsvorschriften nichts Weiteres
  verlangen.
* § 17 Abs 5 und 6: die sechs Wochen des Landesverwaltungsgerichts (der Beginn ist im Text nicht genannt).
* § 22 Abs 1, 3 und 5: Inhalt der Warnungen, Ablaufdatum, Überprüfung. § 19 Abs 2: Auskünfte auf Ersuchen.
* § 16 Abs 6 erster Satz: das Ersuchen selbst; nur die Folge eines unerfüllten Ersuchens ist gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 15 bis 17, 19, 22 TirEUBAG | `ausweis_ohne_voraussetzungen`

namespace AustrianLawLean.TirEUBAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Der Tag, ab dem die Fassung gilt (§ 35 Abs 1). -/
def inkraftAusweis : Datum := ⟨2016, 1, 1⟩

/-- § 13 Abs 2: Ein Europäischer Berufsausweis darf nur Unionsbürgern und Gleichgestellten und nur für Berufe mit
    Durchführungsrechtsakt der Kommission ausgestellt werden. Notwendige Voraussetzungen; `false` schließt ihn aus.
    @key 20000613/p13/abs2 -/
def ausweisNichtAusgeschlossen (unionsbuergerOderGleichgestellt berufMitDurchfuehrungsrechtsakt : Bool) : Bool :=
  unionsbuergerOderGleichgestellt && berufMitDurchfuehrungsrechtsakt

/-- § 16 Abs 4, 5 lit a und 6: Ausweis zum Nachweis der Qualifikation in Tirol. `rahmen`: die Ausbildung entspricht einem
    gemeinsamen Ausbildungsrahmen oder einer gemeinsamen Ausbildungsprüfung; `paragraf7`: die Anerkennungsvoraussetzungen
    des § 7; `massnahme`: ob eine Ausgleichsmaßnahme nach § 8 Abs 2 bis 4 nötig ist; `niveauSperre`: Ausbildung auf dem Niveau
    des Art 11 lit a, Beruf auf dem der lit e (§ 8 Abs 5). Liegt sie vor, ist die Antwort, wenn § 7 nicht fehlt, `offen`
    (Lesart, siehe Kopf).
    @key 20000613/p16/abs4/satz1 @key 20000613/p16/abs4/satz2 @key 20000613/p16/abs5/satz1 @key 20000613/p16/abs5/lita @key 20000613/p16/abs6/satz1 @key 20000613/p16/abs6/satz2 @key 20000613/p16/abs6/satz3 -/
def ausweisQualifikation (antrag : Datum) (rahmen paragraf7 massnahme : Wertung) (niveauSperre ersuchenUnerfuellt : Bool)
    (feststellbar : Wertung) : Option Ausweisfolge :=
  abFassung inkraftAusweis antrag
    (nachErsuchen ersuchenUnerfuellt feststellbar
      (match paragraf7, niveauSperre, Wertung.oder rahmen massnahme.nicht with
       | .nein, _, _ => .abweisen
       | _, true, _ => .offen
       | .ja, _, .ja => .ausstellen
       | _, _, _ => .offen))

/-- § 16 Abs 2, 4, 5 lit b und 6: Ausweis für vorübergehende Dienstleistungen in Berufen der öffentlichen Gesundheit oder
    Sicherheit (§ 14 Abs 1 lit b). `berechtigtImStaat`: in einem anderen Mitgliedstaat zur Ausübung berechtigt (Abs 2);
    `ohneAusgleich`: nach den Berufsvorschriften ohne Ausgleichsmaßnahme zur gelegentlichen Ausübung berechtigt.
    @key 20000613/p16/abs2 @key 20000613/p16/abs5/litb -/
def ausweisDienstleistungTir (antrag : Datum) (berechtigtImStaat : Bool) (rahmen ohneAusgleich : Wertung)
    (ersuchenUnerfuellt : Bool) (feststellbar : Wertung) : Option Ausweisfolge :=
  abFassung inkraftAusweis antrag
    (if berechtigtImStaat then
       nachErsuchen ersuchenUnerfuellt feststellbar (ausweisDienstleistung rahmen ohneAusgleich)
     else .abweisen)

/-- § 15 Abs 2: Die Behörde bestätigt das Einlangen des Antrags nach § 17 Abs 2 oder § 19 Abs 1 „binnen einer Woche“.
    @key 20000613/p15/abs2 -/
def einlangenBinnenWoche (einlangen tag : Datum) : Option Wertung :=
  abFassung inkraftAusweis einlangen (verfahrensfrist einlangen (einlangen.plusTage 7) tag)

/-- § 17 Abs 3: Ausweis für sonstige Dienstleistungen ausstellen oder abweisen innerhalb von drei Wochen nach Ablauf der
    Vorfrist (`vorfristEnde`: Ende der Woche des § 15 Abs 2 oder der im Mängelbehebungsauftrag gesetzten Frist).
    @key 20000613/p17/abs3 -/
def sonstigeDienstleistungRechtzeitig (antrag vorfristEnde tag : Datum) : Option Wertung :=
  abFassung inkraftAusweis antrag (dreiWochenNach vorfristEnde tag)

/-- § 17 Abs 1: Ausweis für sonstige Dienstleistungen nur, wenn die Person zur Ausübung des Berufes in Tirol berechtigt ist
    (notwendige Voraussetzung).
    @key 20000613/p17/abs1 -/
def sonstigeDienstleistungNichtAusgeschlossen (berechtigtInTirol : Bool) : Bool := berechtigtInTirol

/-- § 17 Abs 4: Darf am Tag `tag` Beschwerde an das Landesverwaltungsgericht wegen Nichtausstellung erhoben werden? Die
    Voraussetzung ist, dass bis zum Ende der Frist weder ausgestellt noch bescheidmäßig abgewiesen wurde (`erledigt`:
    innerhalb der Frist). `ja` erst, wenn die Frist abgelaufen ist. Ist der Ausweis erst danach ausgestellt oder der Antrag
    erst danach abgewiesen worden (`spaeterErledigt`), sagt § 17 Abs 4 nichts Ausdrückliches: `offen`. Gilt nur für den
    Ausweis nach § 14 Abs 1 lit c (§ 17 Abs 1).
    @key 20000613/p17/abs4 -/
def beschwerdeBerechtigt (antrag vorfristEnde tag : Datum) (erledigt spaeterErledigt : Bool) : Option Wertung :=
  (sonstigeDienstleistungRechtzeitig antrag vorfristEnde tag).map fun w =>
    if erledigt then .nein else if spaeterErledigt then Wertung.und w.nicht .offen else w.nicht

/-- § 19 Abs 1: Die Behörde prüft die Dokumente binnen eines Monats auf Echtheit und Gültigkeit.
    @key 20000613/p19/abs1/satz1 -/
def pruefungRechtzeitig (einlangen tag : Datum) : Option Wertung :=
  abFassung inkraftAusweis einlangen (verfahrensfrist einlangen (einlangen.plusMonate 1) tag)

/-- § 22 Abs 2 mit Abs 1: Meldung an die Behörden der anderen Staaten spätestens drei Tage nach der Entscheidung. Die Pflicht
    erfasst nur Untersagungen gegen Berufsangehörige im Sinn des Art 56a der Richtlinie 2005/36/EG (`art56aBeruf`); sonst
    ordnet der Absatz keine Meldung an: `none`.
    @key 20000613/p22/abs2/satz1 -/
def warnungRechtzeitig (art56aBeruf : Bool) (entscheidung tag : Datum) : Option Wertung :=
  if art56aBeruf then abFassung inkraftAusweis entscheidung (dreiTage entscheidung tag) else none

/-- § 22 Abs 4: Meldung über gefälschte Nachweise binnen drei Tagen nach der gerichtlichen Entscheidung.
    @key 20000613/p22/abs4 -/
def faelschungsmeldungRechtzeitig (entscheidung tag : Datum) : Option Wertung :=
  abFassung inkraftAusweis entscheidung (dreiTage entscheidung tag)

/-! ## Sätze -/

/-- § 16 Abs 6 dritter Satz: Fehlen die Voraussetzungen des § 7, ist abzuweisen, auch bei gemeinsamem Ausbildungsrahmen. -/
theorem ausweis_ohne_voraussetzungen (t : Datum) (r m f : Wertung) (n e : Bool) (h : Datum.le inkraftAusweis t = true) :
    ausweisQualifikation t r .nein m n e f = some .abweisen := by
  cases f <;> cases e <;> simp [ausweisQualifikation, abFassung, nachErsuchen, h]

example : ausweisQualifikation ⟨2026, 3, 1⟩ .ja .nein .nein false false .ja = some .abweisen :=
  ausweis_ohne_voraussetzungen ⟨2026, 3, 1⟩ .ja .nein .ja false false (by decide)

/-- § 16 Abs 4 und 5: Mit erfüllten Voraussetzungen und ohne nötige Maßnahme oder mit gemeinsamem Rahmen wird ausgestellt;
    braucht es eine Maßnahme ohne Rahmen, oder liegt das Niveaupaar des § 8 Abs 5 vor, ist die Antwort `offen`. -/
example : ausweisQualifikation ⟨2026, 3, 1⟩ .nein .ja .nein false false .ja = some .ausstellen ∧
    ausweisQualifikation ⟨2026, 3, 1⟩ .ja .ja .ja false false .ja = some .ausstellen ∧
    ausweisQualifikation ⟨2026, 3, 1⟩ .nein .ja .ja false false .ja = some .offen ∧
    ausweisQualifikation ⟨2026, 3, 1⟩ .nein .ja .nein true false .ja = some .offen ∧
    ausweisQualifikation ⟨2026, 3, 1⟩ .nein .offen .nein false false .ja = some .offen ∧
    ausweisQualifikation ⟨2026, 3, 1⟩ .ja .ja .nein false true .nein = some .abweisen ∧
    ausweisQualifikation ⟨2015, 12, 31⟩ .ja .ja .nein false false .ja = none ∧
    ausweisQualifikation ⟨2016, 1, 1⟩ .ja .ja .nein false false .ja = some .ausstellen := by
  decide

/-- § 16 Abs 2 und 5 lit b: Ohne Berechtigung in einem anderen Mitgliedstaat wird abgewiesen; sonst ausgestellt oder nach
    den Berufsvorschriften vorgegangen. -/
example : ausweisDienstleistungTir ⟨2026, 3, 1⟩ false .ja .ja false .ja = some .abweisen ∧
    ausweisDienstleistungTir ⟨2026, 3, 1⟩ true .nein .ja false .ja = some .ausstellen ∧
    ausweisDienstleistungTir ⟨2026, 3, 1⟩ true .nein .nein false .ja = some .nachBerufsvorschriften ∧
    ausweisNichtAusgeschlossen true true = true ∧ ausweisNichtAusgeschlossen true false = false ∧
    ausweisNichtAusgeschlossen false true = false ∧
    sonstigeDienstleistungNichtAusgeschlossen true = true ∧ sonstigeDienstleistungNichtAusgeschlossen false = false := by
  decide

/-- § 15 Abs 2: Einlangen am Montag, dem 9. März 2026: bis 16. März. § 19 Abs 1: bis 9. April. -/
example : einlangenBinnenWoche ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    einlangenBinnenWoche ⟨2026, 3, 9⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    pruefungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 4, 9⟩ = some .ja ∧
    pruefungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 4, 10⟩ = some .nein ∧
    einlangenBinnenWoche ⟨2015, 12, 31⟩ ⟨2016, 1, 7⟩ = none ∧ pruefungRechtzeitig ⟨2015, 12, 31⟩ ⟨2016, 1, 7⟩ = none := by
  decide +kernel

/-- § 17 Abs 3 und 4: Endet die Woche am 16. März 2026, ist bis 7. April (Dienstag nach Ostern, der 6. April ist
    Ostermontag) zu entscheiden; ab 8. April ist Beschwerde möglich, solange nichts erledigt ist. -/
example : sonstigeDienstleistungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    beschwerdeBerechtigt ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 7⟩ false false = some .nein ∧
    beschwerdeBerechtigt ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 8⟩ false false = some .ja ∧
    beschwerdeBerechtigt ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 8⟩ true false = some .nein ∧
    beschwerdeBerechtigt ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 8⟩ false true = some .offen := by
  decide +kernel

/-- Frühjahr 2020: Eine Woche ab dem 18. März 2020 ist am 26. März noch nicht sicher abgelaufen. -/
example : einlangenBinnenWoche ⟨2020, 3, 18⟩ ⟨2020, 3, 26⟩ = some .offen := by decide +kernel

/-- § 22 Abs 2: Entscheidung am Montag, dem 9. März 2026: Meldung bis Donnerstag, den 12. März. -/
example : warnungRechtzeitig true ⟨2026, 3, 9⟩ ⟨2026, 3, 12⟩ = some .ja ∧
    warnungRechtzeitig true ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some .nein ∧
    warnungRechtzeitig false ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = none ∧
    faelschungsmeldungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some .nein ∧
    warnungRechtzeitig true ⟨2015, 12, 31⟩ ⟨2016, 1, 2⟩ = none := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000613/p13/abs1/satz1: Begriffsbestimmung und Wirkungsweise des Ausweises.
@nicht-modelliert 20000613/p13/abs1/lita: Begriffsbestimmung und Wirkungsweise des Ausweises.
@nicht-modelliert 20000613/p13/abs1/litb: Begriffsbestimmung und Wirkungsweise des Ausweises.
@nicht-modelliert 20000613/p13/abs3/satz1: Begriffsbestimmung und Wirkungsweise des Ausweises.
@nicht-modelliert 20000613/p13/abs3/satz2: Begriffsbestimmung und Wirkungsweise des Ausweises.
@nicht-modelliert 20000613/p15/abs1/satz1: Form des Antrags.
@nicht-modelliert 20000613/p15/abs1/satz2: Form des Antrags.
@nicht-modelliert 20000613/p16/abs1: Berechtigung zum Berufsausweis nach lit a bzw. Antragsbeilagen; nicht gerechnet.
@nicht-modelliert 20000613/p16/abs3: Berechtigung zum Berufsausweis nach lit a bzw. Antragsbeilagen; nicht gerechnet.
@nicht-modelliert 20000613/p16/abs7/satz5: Mitteilung der Fristverlängerung.
@nicht-modelliert 20000613/p16/abs8/satz2: Übermittlung des fingierten Ausweises.
@nicht-modelliert 20000613/p16/abs9: Wirkung des Antrags gegenüber anderen Anträgen.
@nicht-modelliert 20000613/p17/abs2/satz1: Form und Inhalt des Antrags.
@nicht-modelliert 20000613/p17/abs2/satz2: Form und Inhalt des Antrags.
@nicht-modelliert 20000613/p17/abs2/satz3: Form und Inhalt des Antrags.
@nicht-modelliert 20000613/p17/abs5/satz1: Verfahren des Landesverwaltungsgerichts, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p17/abs5/satz2: Verfahren des Landesverwaltungsgerichts, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p17/abs6: Verfahren des Landesverwaltungsgerichts, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p17/abs7: Verfahren des Landesverwaltungsgerichts, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p17/abs8: Verfahren des Landesverwaltungsgerichts, Mitteilung und Erweiterung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p19/abs1/satz2: Verständigung und Auskunftspflicht ohne Frist.
@nicht-modelliert 20000613/p19/abs2: Verständigung und Auskunftspflicht ohne Frist.
@nicht-modelliert 20000613/p22/abs1: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs2/lita: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs2/litb: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs2/litc: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs2/litd: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs3: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs5/satz1: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs5/satz2: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs5/satz3: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
@nicht-modelliert 20000613/p22/abs5/satz4: Inhalt, Aktualisierung und Überprüfung der Meldung; ohne eigene Rechnung.
-/

end AustrianLawLean.TirEUBAG

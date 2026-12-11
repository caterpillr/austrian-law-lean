import AustrianLawLean.StGG.Eigentum
import AustrianLawLean.StGG.Erwerbsfreiheit
import AustrianLawLean.StGG.Freizuegigkeit

/-!
# Fragen: Eigentum, Erwerbs- und Berufsfreiheit, Freizügigkeit (Art 4 bis 7 und 18 StGG, 1. ZP Art 1, 4. ZP Art 2 und 3)

Beispielfragen an die Module von AP 197: `StGG/Eigentum.lean`, `StGG/Erwerbsfreiheit.lean` und `StGG/Freizuegigkeit.lean`.
Die Antworten gelten im Modell (siehe Dateikopf der Module); sie beginnen mit Ja, Nein oder Offen. **Das Modell sagt nie, dass eine Maßnahme
„zulässig“ ist, wenn eine Wertung offen ist**: Es rechnet, was Wortlaut und gelesene Rechtssätze an Voraussetzungen nennen. Landesrecht
(Raumordnung, Grundverkehr), Unionsrecht und die Rechtsprechung des EGMR sind nicht modelliert. Die Wertungen in den Beispielen sind Annahmen der Frage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EigentumErwerbFreizuegigkeit

/-! ## Darf die Gemeinde mein Bauland in Grünland umwidmen? -/

/-- **Frage:** Darf die Gemeinde mein Bauland in Grünland umwidmen, ohne mich zu entschädigen?
    **Antwort:** Offen. Eine Rückwidmung ist nach dem Modell eine **Eigentumsbeschränkung**, wenn das Eigentumsrecht unangetastet bleibt, kein
    Vermögen verschoben wird und die Maßnahme nicht in ihren Wirkungen einer Enteignung gleichkommt (Einordnung nach VfGH G202/2020; ob das bei
    einer Widmung zutrifft, ist eine Wertung, im Beispiel angenommen; bei Voreinstellung bleibt die Einordnung `offen`). Dann prüft das Modell Gesetz, öffentliches
    Interesse und Verhältnismäßigkeit (VfGH G86/2026, Rn 24); das öffentliche Interesse folgt nicht aus Art 5 StGG, sondern aus der Rechtsprechung, und ist hier nicht
    entschieden: Ergebnis `offen`. Der VfGH verlangt bei einer Rückwidmung eine Interessenabwägung „auf Grund des Art5 StGG und des Art1 1. ZPEMRK“
    (VfGH V41/2013, Oö Raumordnungsgesetz; Landesrecht, nicht modelliert). Eine **Entschädigung** ist nach G202/2020 nicht allgemein geboten: Sie „kann“ geboten sein bei einem
    sachlich nicht gerechtfertigten Sonderopfer; im Beispiel `offen` (nicht „keine“). G86/2026 betrifft nicht die Widmung, sondern die Abbruchfreigabe (Praxisfall 30).
    Grenzen: ohne Grundlage verletzt; mit Grundlage, Interesse und Verhältnismäßigkeit gerechtfertigt. -/
theorem frage_gruenland :
    ({} : StGG.Eigentum.Massnahme).einordnung = .offen ∧
    StGG.Eigentum.pruefeEigentum
      { massnahme := { eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .nein },
        eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .ja } =
      { einordnung := .eigentumsbeschraenkung, ergebnis := .offen .ziel, entschaedigung := .offen } ∧
    (StGG.Eigentum.pruefeEigentum
      { massnahme := { eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .nein },
        eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .nein }).ergebnis = .verletzt .keineGesetzlicheGrundlage ∧
    (StGG.Eigentum.pruefeEigentum StGG.Eigentum.beispielBeschraenkung).ergebnis = .gerechtfertigt := by
  decide

/-! ## Straße und Entschädigung -/

/-- **Frage:** Muss ich entschädigt werden, wenn die Gemeinde für eine Straße Grund von mir bekommt?
    **Antwort:** Offen. Die Abtretung von Grundflächen zu Verkehrsflächen anlässlich einer Abteilungsbewilligung ist eine **Enteignung** (VfGH B1653/99, Wiener Bauordnung;
    im Modell: Eigentumsrecht entzogen und Vermögensverschiebung). Eine Enteignung braucht nach Art 5 StGG ein Gesetz und nach Art 1 des 1. ZP ein öffentliches Interesse. **Ob und in welcher Höhe** zu
    entschädigen ist, sagt das Modell nicht: Der Rechtssatz G202/2020 zur Entschädigung betrifft Eigentumsbeschränkungen, für Enteignungen hat das Modell keinen Rechtssatz
    gelesen (Ausgang `nichtModelliert`, nicht „keine Entschädigung“); die Entschädigung regelt das Landes- oder Bundesrecht (in B1653/99 die Wiener Bauordnung).
    Grenzen: Ohne Eigentumsentzug und Vermögensverschiebung wäre es eine Beschränkung. -/
theorem frage_strasse :
    (StGG.Eigentum.pruefeEigentum
      { StGG.Eigentum.beispielBeschraenkung with massnahme := StGG.Eigentum.abtretungVerkehrsflaeche }).einordnung = .formelleEnteignung ∧
    (StGG.Eigentum.pruefeEigentum
      { StGG.Eigentum.beispielBeschraenkung with massnahme := StGG.Eigentum.abtretungVerkehrsflaeche }).entschaedigung = .nichtModelliert ∧
    (StGG.Eigentum.pruefeEigentum
      { StGG.Eigentum.beispielBeschraenkung with massnahme := StGG.Eigentum.abtretungVerkehrsflaeche, gesetzlicheGrundlage := .nein }).ergebnis
      = .verletzt .keineGesetzlicheGrundlage ∧
    StGG.Eigentum.covidBetretungsverbot.einordnung = .eigentumsbeschraenkung := by
  decide

/-! ## Darf mir der Staat einen Beruf verbieten? -/

/-- **Frage:** Darf mir der Staat verbieten, einen Beruf auszuüben?
    **Antwort:** Offen. Art 6 Abs 1 StGG (nur Staatsbürger) und Art 18 StGG (jedermann) verlangen ein **Gesetz** („unter den gesetzlichen Bedingungen“); ohne Gesetz ist das Verbot
    verletzt. Mit Gesetz kommt es auf das **Ziel** und die **Verhältnismäßigkeit** an: Gesundheit, Sicherheit und Konsumentenschutz liegen im öffentlichen Interesse, ein **bloßer
    Konkurrenzschutz** nicht (VfGH G49/2013); wer schon bei einem legitimen Ziel offen lässt, ob die Maßnahme verhältnismäßig ist, bekommt `offen`. Beim **Erwerbsantritt** ist der Spielraum
    des Gesetzgebers enger als bei der Ausübung (G79/87, G49/2013). Ein Ausschluss weiterer Bewerber aus Gründen, die nicht in deren Person liegen, ist vom Gesetzesvorbehalt nur gedeckt, wenn öffentliche
    Interessen ihn „gebieten“ (G79/87). Ein Nicht-Staatsbürger ist bei Art 6 nicht betroffen (das heißt nicht: das Verbot ist zulässig), bei Art 18 schon.
    Grenzen: ohne Gesetz verletzt; Gesundheit mit allem `ja` gerechtfertigt; bloßer Konkurrenzschutz verletzt. -/
theorem frage_beruf_verbieten :
    (StGG.Erwerbsfreiheit.pruefe StGG.Erwerbsfreiheit.beispiel).art6 = .gerechtfertigt ∧
    StGG.Erwerbsfreiheit.pruefeArt6 { StGG.Erwerbsfreiheit.beispiel with grundlage := .nein } = .verletzt .keineGesetzlicheGrundlage ∧
    StGG.Erwerbsfreiheit.pruefeArt6 { StGG.Erwerbsfreiheit.beispiel with zweck := .blosserKonkurrenzschutz } = .verletzt .keinLegitimesZiel ∧
    StGG.Erwerbsfreiheit.pruefeArt6 { StGG.Erwerbsfreiheit.beispiel with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    (StGG.Erwerbsfreiheit.pruefe { StGG.Erwerbsfreiheit.beispiel with staatsbuerger := false }).art6 = .nichtBetroffen ∧
    (StGG.Erwerbsfreiheit.pruefe { StGG.Erwerbsfreiheit.beispiel with staatsbuerger := false }).art18 = .gerechtfertigt ∧
    (StGG.Erwerbsfreiheit.pruefe StGG.Erwerbsfreiheit.beispiel).spielraum = .enger ∧
    (StGG.Erwerbsfreiheit.pruefe { StGG.Erwerbsfreiheit.beispiel with art := .erwerbsausuebung }).spielraum = .weiter := by
  decide

/-! ## Pensionssicherungsbeitrag im Wohlfahrtsfonds der Ärztekammer -/

/-- **Frage:** Verstößt der Pensionssicherungsbeitrag im Wohlfahrtsfonds der Ärztekammer gegen das Eigentumsrecht?
    **Antwort:** Offen. Der VfGH hat in E3591/2025 (29. 9. 2026) die Behandlung der Beschwerde **abgelehnt**: Das ist keine Sachentscheidung. In der Begründung sieht er die Pensionssicherungsbeiträge nach § 109 Abs 8 ÄrzteG 1998 und
    der Satzung der Ärztekammer für Tirol (auf höchstens 20 % der Versorgungsleistung gedeckelt) als Eingriff, der „keine hohe Intensität“ habe und „gerechtfertigt und verhältnismäßig ausgestaltet“ sei (mit Verweis
    auf VfSlg 19.722/2012, 18.806/2009, 20.088/2016). Das Modell rechnet: Mit diesen **Wertungen des VfGH** (öffentliches Interesse `ja`, Grundlage § 109 Abs 8 `ja`; die drei Teile der Verhältnismäßigkeit sind im Beispiel alle als `ja` angenommen, E3591/2025 sagt es nur im Ganzen) ist die Beschränkung gerechtfertigt; bei Voreinstellung
    bleibt sie `offen`. Die Beitragspflicht nach § 109 Abs 1 ÄrzteG als solche ist in E3591/2025 nicht Gegenstand. Die Satzung eines anderen Landes oder spätere Änderungen sind nicht erfasst.
    Grenzen: ohne Grundlage verletzt; ohne öffentliches Interesse verletzt. -/
theorem frage_wohlfahrtsfonds :
    (StGG.Eigentum.pruefeEigentum StGG.Eigentum.beispielBeschraenkung).ergebnis = .gerechtfertigt ∧
    (StGG.Eigentum.pruefeEigentum
      { massnahme := StGG.Eigentum.covidBetretungsverbot, eingriff := true, eigentumGeschuetzt := .ja }).ergebnis = .offen .gesetzlicheGrundlage ∧
    (StGG.Eigentum.pruefeEigentum { StGG.Eigentum.beispielBeschraenkung with gesetzlicheGrundlage := .nein }).ergebnis
      = .verletzt .keineGesetzlicheGrundlage ∧
    (StGG.Eigentum.pruefeEigentum { StGG.Eigentum.beispielBeschraenkung with oeffentlichesInteresse := .nein }).ergebnis
      = .verletzt .keinLegitimesZiel := by
  decide

/-! ## Überall in Österreich wohnen -/

/-- **Frage:** Darf ich überall in Österreich wohnen?
    **Antwort:** Ja, im Grundsatz, aber nicht schrankenlos. Art 4 StGG („keiner Beschränkung“), Art 6 Abs 1 StGG („Jeder Staatsbürger kann an jedem Orte des Staatsgebietes seinen Aufenthalt und Wohnsitz nehmen“) und Art 2 Abs 1 des 4. ZP
    („Jedermann, der sich rechtmäßig im Hoheitsgebiet […] aufhält“) gewährleisten die freie Wahl des Wohnsitzes. Einschränkungen verlangen nach der Rechtsprechung Gesetz, legitimes öffentliches Interesse und
    Verhältnismäßigkeit (VfGH V90/2021); ob eine **bestimmte** Einschränkung zulässig ist, ist `offen`, wenn Ziel oder Verhältnismäßigkeit nicht entschieden sind. Ein **Fremder** mit rechtmäßigem Aufenthalt ist bei Art 6 StGG nicht betroffen
    („Jeder Staatsbürger“), wohl aber bei Art 2 Abs 1 des 4. ZP; ohne rechtmäßigen Aufenthalt ist er auch dort nicht betroffen (B76/77: „wohl jedermann, der sich rechtmäßig auf österreichischem Staatsgebiet aufhält“).
    Grenzen: ohne Gesetz in allen drei Prüfungen verletzt; ohne Ziel (4. ZP) verletzt.
    Der Wortlaut „keiner Beschränkung“ in Art 4 steht in Spannung zur Rechtsprechung (siehe Dateikopf `StGG/Freizuegigkeit.lean`). -/
theorem frage_wohnsitz :
    StGG.Freizuegigkeit.pruefe StGG.Freizuegigkeit.beispiel =
      { art4 := .gerechtfertigt, art6 := .gerechtfertigt, zp4 := .gerechtfertigt } ∧
    StGG.Freizuegigkeit.pruefe { StGG.Freizuegigkeit.beispiel with verhaeltnismaessig := .offen } =
      { art4 := .offen .verhaeltnismaessigkeit, art6 := .offen .verhaeltnismaessigkeit, zp4 := .offen .verhaeltnismaessigkeit } ∧
    StGG.Freizuegigkeit.pruefe { StGG.Freizuegigkeit.beispiel with staatsbuerger := false } =
      { art4 := .gerechtfertigt, art6 := .nichtBetroffen, zp4 := .gerechtfertigt } ∧
    StGG.Freizuegigkeit.pruefe { StGG.Freizuegigkeit.beispiel with staatsbuerger := false, rechtmaessigerAufenthalt := .nein } =
      { art4 := .gerechtfertigt, art6 := .nichtBetroffen, zp4 := .nichtBetroffen } ∧
    StGG.Freizuegigkeit.pruefe { StGG.Freizuegigkeit.beispiel with grundlage := .nein } =
      { art4 := .verletzt .keineGesetzlicheGrundlage, art6 := .verletzt .keineGesetzlicheGrundlage,
        zp4 := .verletzt .keineGesetzlicheGrundlage } ∧
    StGG.Freizuegigkeit.pruefeZP { StGG.Freizuegigkeit.beispiel with ziel := none } = .verletzt .keinLegitimesZiel := by
  decide

/-! ## Grundstück kaufen als Ausländer -/

/-- **Frage:** Darf ein Ausländer in Österreich ein Grundstück kaufen?
    **Antwort:** Offen. Nach Art 6 Abs 1 StGG kann „Jeder Staatsbürger“ „Liegenschaften jeder Art erwerben“; für einen Ausländer ist Art 6 daher `nichtBetroffen`, das heißt **nicht**, dass der Erwerb verboten ist:
    Ob er zulässig ist, regeln die **Grundverkehrsgesetze der Länder** und das Unionsrecht; beides ist nicht modelliert. Der VfGH sah in B1293/93 (Tiroler Grundverkehrsgesetz 1983, Rechtssatz in der Kurzfassung gelesen) keine
    Verletzung des Rechts auf Freizügigkeit des Vermögens „mangels Geltung dieses Rechts für Liegenschaftsbewegungen“; ebenso B870/90 und B237/10:
    Art 4 StGG betrifft nur die örtliche Bewegung, „die bei Liegenschaften nicht in Betracht kommt“ (nur die Rechtssätze gelesen). Der Beweis nutzt `Freizuegigkeit.pruefeArt6`
    (Aufenthalt und Wohnsitz) nur für den **Personenkreis** („Staatsbürger“); den Liegenschaftserwerb und das Grundverkehrsrecht rechnet er nicht. Welche Beschränkungen heute gelten (Landesrecht, Staatsverträge, Unionsrecht), sagt das Modell nicht.
    Grenzen: Der Staatsbürger ist bei Art 6 geschützt (Ergebnis nach den übrigen Wertungen). -/
theorem frage_auslaender_grundstueck :
    StGG.Freizuegigkeit.pruefeArt6 { StGG.Freizuegigkeit.beispiel with staatsbuerger := false } = .nichtBetroffen ∧
    StGG.Freizuegigkeit.pruefeArt6 StGG.Freizuegigkeit.beispiel = .gerechtfertigt ∧
    StGG.Freizuegigkeit.pruefeArt6 { StGG.Freizuegigkeit.beispiel with staatsbuerger := false } ≠ .gerechtfertigt := by
  decide

end AustrianLawLean.Fragen.EigentumErwerbFreizuegigkeit

import AustrianLawLean.WrBaumSchG.Schutz
import AustrianLawLean.WrBaumSchG.Bewilligung
import AustrianLawLean.WrBaumSchG.Strafen
import AustrianLawLean.WrBaumSchG.Ersatz
import AustrianLawLean.WrBaumSchG.Abgabe
import AustrianLawLean.WrBaumSchG.Verfahren

/-!
# Fragen: Baumschutz in Wien

Beispielfragen an die Module `WrBaumSchG.Schutz`, `.Bewilligung`, `.Strafen`, `.Ersatz`, `.Abgabe` und `.Verfahren`. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Baumschutz

/-! ## Welche Bäume sind geschützt? -/

open WrBaumSchG.Schutz in
/-- **Frage:** In meinem Wiener Hausgarten steht eine Birke mit 38 cm Stammumfang, gemessen in 1 m Höhe. Fällt sie unter das
    Wiener Baumschutzgesetz?
    **Antwort:** Nein, geschützt sind nur Bäume mit mindestens 40 cm Stammumfang (§ 1 Abs 1); bei 40 cm wäre sie geschützt
    (kein Obstbaum, kein Ausnahmegrund vorausgesetzt). Ob andere Vorschriften (Naturschutz, Nachbarrecht) gelten, sagt das
    Modell nicht. -/
theorem frage_birke_38 :
    geschuetzt 38 .andere Ausnahmen.keine = .nein ∧ geschuetzt 40 .andere Ausnahmen.keine = .ja := by
  decide

open WrBaumSchG.Schutz in
/-- **Frage:** Mein Walnussbaum hat 120 cm Stammumfang. Brauche ich für das Fällen in Wien eine Bewilligung?
    **Antwort:** Nein, die Walnuss steht in der Obstbaumliste des § 1 Abs 2 Z 3; Obstbäume sind vom Gesetz ausgenommen,
    gleich wie dick sie sind. Eine Vogelkirsche mit 45 cm wäre dagegen geschützt, denn die Liste nimmt sie ausdrücklich aus. -/
theorem frage_walnuss :
    geschuetzt 120 .walnuss Ausnahmen.keine = .nein ∧ geschuetzt 45 .vogelkirsche Ausnahmen.keine = .ja := by
  decide

/-! ## Ersatzpflanzung und Ausgleichsabgabe -/

open WrBaumSchG.Bewilligung in
/-- **Frage:** Meine Linde mit 100 cm Stammumfang muss einem Neubau weichen (§ 4 Abs 1 Z 4). Muss ich in jedem Fall sieben Bäume
    pflanzen, und wie viele wären es, wenn sie stattdessen wegen Gefahr für das Haus weg muss (Z 3)?
    **Antwort:** Nein. Je angefangene 15 cm sind es sieben Ersatzbäume (§ 6 Abs 2 Satz 1), der Magistrat kann aber statt je zweier
    einen größeren vorschreiben (Abs 2a), dann vier. Bei Gefahr (Z 3) ist es einer (Satz 2). -/
theorem frage_linde_ersatz :
    ersatz .z4 100 = .genau 7 ∧ nachAbs2a 7 = 4 ∧ ersatz .z3 100 = .genau 1 := by
  decide

open WrBaumSchG.Bewilligung in
/-- **Frage:** Für einen bewilligten Baum wären sechs Ersatzbäume nötig, ich kann nur vier pflanzen. Kostet mich das nach der
    Fassung ab 1. 1. 2027 mehr als nach der heutigen?
    **Antwort:** Ja, wenn die Fassung ab 1. 1. 2027 anzuwenden ist (welcher Stichtag zählt, sagt das Modell nicht; ein Bescheid
    nach § 6 Abs 5 ist vorausgesetzt): Die Ausgleichsabgabe ist der Einheitssatz mal die fehlenden Bäume: zwei mal 5.000 Euro nach der
    Fassung bis 31. 12. 2026, zwei mal 5.230 Euro nach der Fassung ab 1. 1. 2027 (§ 9 Abs 3). -/
theorem frage_ausgleichsabgabe :
    (einheitssatz ⟨2026, 11, 1⟩).map (abgabe · 6 4) = some 1000000 ∧
    (einheitssatz ⟨2027, 2, 1⟩).map (abgabe · 6 4) = some 1046000 := by
  decide

/-! ## Strafen -/

open WrBaumSchG.Strafen in
/-- **Frage:** Ein Bauträger lässt ohne Bewilligung 25 geschützte Bäume entfernen. Ist dafür der Magistrat zuständig?
    **Antwort:** Nein, wer mehr als 20 Bäume ohne Bewilligung entfernt, ist vom ordentlichen Gericht zu bestrafen (§ 13 Abs 1);
    bei genau 20 Bäumen wäre es eine Verwaltungsübertretung vor dem Magistrat (Abs 2 Z 3, 1.000 bis 70.000 Euro). -/
theorem frage_25_baeume :
    zustaendigBeiEntfernung 25 = .gericht ∧ zustaendigBeiEntfernung 20 = .magistrat := by
  decide

/-! ## Ersatzpflanzung, Abgabe und Verfahren -/

open WrBaumSchG.Ersatz in
/-- **Frage:** Ich habe im April 2020 einen vorgeschriebenen Ersatzbaum gepflanzt, der bis April 2025 gesund war. Ist meine
    Pflicht damit sicher erfüllt?
    **Antwort:** Offen. Damals verlangte § 7 Abs 3 fünf Jahre ohne Anzeichen von Schädigungen, heute zehn; eine Übergangsregel
    fehlt. Erst nach April 2030 ergeben beide Zahlen dasselbe (ohne Schäden). -/
theorem frage_alte_pflanzung :
    standAm ⟨2020, 4, 1⟩ ⟨2025, 6, 1⟩ none = some .offen ∧ standAm ⟨2020, 4, 1⟩ ⟨2030, 6, 1⟩ none = some .erfuellt := by
  decide

open WrBaumSchG.Ersatz in
/-- **Frage:** Ich kann weder auf meinem Grund noch im Umkreis von 300 m nachpflanzen, wohl aber anderswo im Bezirk. Kann ich
    mich heute mit der Ausgleichsabgabe freikaufen?
    **Antwort:** Nein, seit 15. 1. 2024 ist zuerst im selben Bezirk zu pflanzen (§ 6 Abs 3); davor endete die Pflicht des Trägers
    nach den 300 m. -/
theorem frage_bezirk :
    vorrang ⟨2026, 6, 1⟩ .nein .nein .ja = .bezirk ∧ vorrang ⟨2023, 6, 1⟩ .nein .nein .ja = .keiner := by
  decide

open WrBaumSchG.Ersatz in
/-- **Frage:** Ein Dritter hat auf meinem Grund ohne Bewilligung einen Baum gefällt, und ob ich davon wusste, ist ungeklärt. Muss
    ich sicher nachpflanzen oder zahlen?
    **Antwort:** Offen. § 14 Abs 1 trifft den Eigentümer nur bei eigenem Handeln oder mit seinem Wissen und Willen; eine Vermutung
    zu seinen Lasten gibt es nicht (VwGH 86/10/0195). -/
theorem frage_dritter : vorzuschreiben true false (.dritter .offen) = .offen := by decide

open WrBaumSchG.Abgabe in
/-- **Frage:** Zwei Ersatzbäume fehlen, der Magistrat hat das aber nie mit Bescheid festgestellt. Muss ich im Bewilligungsfall
    trotzdem die Ausgleichsabgabe zahlen?
    **Antwort:** Nein, ohne Feststellung nach § 6 Abs 5 gibt § 9 Abs 1 keine Grundlage (VwGH 2005/10/0059). Wurde ohne Bewilligung
    gefällt, beurteilt die Behörde die Zahl selbst (§ 14). -/
theorem frage_ohne_feststellung :
    festsetzung (.bewilligung none) ⟨2026, 6, 1⟩ = none ∧ festsetzung (.paragraph14 2) ⟨2026, 6, 1⟩ = some 1000000 := by
  decide

open WrBaumSchG.Abgabe in
/-- **Frage:** Meine Bewilligung ist nach zwei Jahren ohne Fällung erloschen. Bekomme ich die bezahlte Abgabe nach § 9 Abs 5
    sicher zurück?
    **Antwort:** Offen. Abs 5 nennt nur das Erlöschen durch ausdrücklichen Verzicht; für den Zeitablauf sagt er nichts. -/
theorem frage_zeitablauf :
    erstattung .zeitablauf .zahler ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .nichtGeregelt := by decide

open WrBaumSchG.Verfahren in
/-- **Frage:** Sie haben 2023 ohne Bewilligung einen Baum gefällt. Gilt für Sie der heutige Höchstbetrag von 70.000 Euro?
    **Antwort:** Nein, für Taten vor dem 16. 4. 2024 gilt der alte Rahmen bis 42.000 Euro (Lesart nach § 1 Abs 2 VStG). Ob Sie
    noch bestraft werden dürfen, ist eine andere Frage: Die Fristen liefen ab der Tat. Ohne Verfolgungsschritt innerhalb eines
    Jahres ist die Tat verjährt (§ 31 VStG). -/
theorem frage_alte_tat :
    rahmenAm ⟨2023, 6, 1⟩ .entfernungOhneBewilligung = some ⟨70000, 4200000, 6⟩ ∧
    verjaehrungsTat .entfernungOhneBewilligung ⟨2023, 6, 1⟩ none true = .ab ⟨⟨2023, 6, 1⟩, none⟩ ∧
    VStG.Verjaehrung.verfolgungsfristEnde none ⟨⟨2023, 6, 1⟩, none⟩ = Grundlagen.Datum.toTag ⟨2024, 6, 1⟩ := by decide +kernel

open WrBaumSchG.Verfahren in
/-- **Frage:** Mein Nachbar will einen Baum fällen, und auf meinem Grund soll nichts nachgepflanzt werden. Habe ich Parteistellung?
    **Antwort:** Nein, das Gesetz gibt Nachbarn kein Recht auf den Baumbestand und auf Teilnahme (VwGH 97/10/0209). -/
theorem frage_nachbar : partei ⟨2026, 6, 1⟩ .nachbar false = false := by decide

end AustrianLawLean.Fragen.Baumschutz

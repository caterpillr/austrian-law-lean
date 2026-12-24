import AustrianLawLean.BPraesWG.Ergebnis
import AustrianLawLean.BPraesWG.Briefwahl

/-!
# Fragen: Bundespräsidentenwahl

Beispielfragen an die Module zum Bundespräsidentenwahlgesetz 1971 (`BPraesWG/Wahlvorschlag.lean`,
`BPraesWG/Ergebnis.lean`,
`BPraesWG/Briefwahl.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Bundespraesidentenwahl

/-! ## Kandidieren -/

open BPraesWG.Wahlvorschlag in
/-- **Frage:** Ich bin Österreicherin, am 15. Mai 1993 geboren und nicht vorbestraft. Kann ich bei einer
    Bundespräsidentenwahl am 14. Mai 2028 gewählt werden?
    **Antwort:** Nein, gewählt werden kann nur, wer am Tag der Wahl das 35. Lebensjahr vollendet hat (§ 6
    Abs 1 BPräsWG, Art 60 Abs 3 B-VG); das ist bei Ihnen erst am 15. Mai 2028 der Fall. Wer am 14. Mai 1993
    geboren ist, kann gewählt werden (Lesart des Modells: das Lebensjahr ist mit dem Beginn des Geburtstags
    vollendet). Angenommen: österreichische Staatsbürgerschaft am Stichtag, kein Ausschluss nach § 41 NRWO. -/
theorem frage_35_jahre :
    waehlbar (beispielWahlwerber ⟨1993, 5, 15⟩ 0) ⟨2028, 5, 14⟩ = false ∧
    waehlbar (beispielWahlwerber ⟨1993, 5, 14⟩ 0) ⟨2028, 5, 14⟩ = true := by
  decide

open BPraesWG.Wahlvorschlag in
/-- **Frage:** Unser Wahlvorschlag hat 5 999 gültige Unterstützungserklärungen statt 6 000, sonst ist alles in
    Ordnung. Ist er damit gescheitert?
    **Antwort:** Nein, nicht sofort: Die Bundeswahlbehörde muss uns auffordern, den Mangel binnen drei Tagen zu
    beheben; erst wenn das fruchtlos bleibt, gilt der Vorschlag als nicht eingebracht (§ 8 Abs 3 BPräsWG). -/
theorem frage_5999_unterschriften :
    pruefen { musterVorschlag with unterstuetzungen := 5999 } =
      .verbesserungsauftrag .zuWenigUnterstuetzungen ∧
    entsprichtNachPruefung { musterVorschlag with unterstuetzungen := 5999 } true = true ∧
    entsprichtNachPruefung { musterVorschlag with unterstuetzungen := 5999 } false = false := by
  decide

open BPraesWG.Wahlvorschlag in
/-- **Frage:** Wir haben unseren Wahlvorschlag mit allen 6 000 Unterschriften vorgelegt, aber den
    Kostenbeitrag von 3 600 Euro nicht erlegt; die Vorlagefrist (37. Tag vor dem Wahltag, 17 Uhr) ist
    inzwischen abgelaufen. Muss uns die Bundeswahlbehörde eine Frist zum Nachzahlen geben?
    **Antwort:** Nein, ohne Kostenbeitrag gilt der Wahlvorschlag als nicht eingebracht (§ 7 Abs 9 BPräsWG),
    und nach dem VfGH ist dieser Mangel nicht verbesserungsfähig (WI5/2016); anders als bei fehlenden
    Unterschriften gibt es keinen Auftrag, ihn binnen drei Tagen zu beheben. -/
theorem frage_kostenbeitrag_nachzahlen :
    pruefen { musterVorschlag with kostenbeitragErlegt := false } = .nichtEingebracht .keinKostenbeitrag ∧
    entsprichtNachPruefung { musterVorschlag with kostenbeitragErlegt := false } true = false := by
  decide

/-! ## Wahlgänge -/

open BPraesWG.Ergebnis in
/-- **Frage:** Bei drei Wahlwerbern bekommt die Erste genau die Hälfte der gültigen Stimmen (50 von 100,
    die anderen 30 und 20). Ist sie gewählt?
    **Antwort:** Nein, gewählt ist nur, wer mehr als die Hälfte aller gültigen Stimmen hat (§ 17 BPräsWG,
    Art 60 Abs 2 B-VG); mit 50 von 100 gibt es einen zweiten Wahlgang, mit 51 von 100 wäre sie gewählt. -/
theorem frage_genau_die_haelfte :
    gewaehlt [50, 30, 20] = none ∧ gewaehlt [51, 30, 19] = some 0 := by
  decide

open BPraesWG.Ergebnis in
/-- **Frage:** Der erste Wahlgang war am Sonntag, 25. April 2027. Kann ich für den zweiten Wahlgang schon am
    3. Mai 2027 per Brief wählen?
    **Antwort:** Nein, die Briefwahl für den zweiten Wahlgang ist frühestens am neunten Tag nach dem ersten
    Wahltag möglich (§ 10 Abs 4 BPräsWG), hier ab dem 4. Mai 2027; der zweite Wahlgang ist am vierten Sonntag
    danach (§ 18), am 23. Mai 2027. -/
theorem frage_termin_zweiter_wahlgang :
    briefwahlZweiterWahlgangMoeglich (AVG.Fristen.tagNr 2027 4 25) (AVG.Fristen.tagNr 2027 5 3) = false ∧
    briefwahlZweiterWahlgangMoeglich (AVG.Fristen.tagNr 2027 4 25) (AVG.Fristen.tagNr 2027 5 4) = true ∧
    zweiterWahlgang (AVG.Fristen.tagNr 2027 4 25) = AVG.Fristen.tagNr 2027 5 23 := by
  decide

open BPraesWG.Ergebnis in
/-- **Frage:** Im zweiten Wahlgang haben beide Wahlwerber genau gleich viele Stimmen. Entscheidet dann das Los?
    **Antwort:** Nein, das Los entscheidet nur, wer nach dem ersten Wahlgang in die engere Wahl kommt (§ 18);
    bei Gleichstand in der engeren Wahl wird sie wiederholt, bis einer mehr als die Hälfte hat (§ 20 Abs 3
    BPräsWG). -/
theorem frage_gleichstand_stichwahl :
    engereWahl 2000000 2000000 = .wiederholen ∧ engereWahl 2000001 2000000 = .ersterGewaehlt := by
  decide

/-! ## Briefwahl

Die Antworten dieses Abschnitts gelten für Wahltage ab dem 1. Jänner 2024 (§ 28 Abs 16 BPräsWG). -/

open BPraesWG.Briefwahl in
/-- **Frage:** Die Wahl ist am Sonntag, 23. April 2028. Zählt meine Wahlkarte, wenn sie am Montag danach mit der
    Post bei der Bezirkswahlbehörde ankommt?
    **Antwort:** Nein. Per Brief geschickt muss sie spätestens am Wahltag um 17.00 Uhr bei der
    Bezirkswahlbehörde sein, sonst ist die Stimme nichtig (§ 10 Abs 5 Z 5 BPräsWG). Stattdessen können Sie sie am
    Wahltag in einem Wahllokal abgeben, solange es offen ist, oder bis 17.00 Uhr bei einer Bezirkswahlbehörde
    (§ 10 Abs 3). Das gilt nicht für Karten, die bis zum zweiten Tag vor der Wahl um 17.00 Uhr bei der Gemeinde
    hinterlegt wurden (§ 5a Abs 17). Für Wahltage ab 2024. -/
theorem frage_wahlkarte_nach_wahltag :
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.bezirk (AVG.Fristen.tagNr 2028 4 24) 480) .nein
      = some .ja := by
  decide

open BPraesWG.Briefwahl in
/-- **Frage:** Die Wahlkarte liegt am Wahltag noch zu Hause. Ist es zu spät?
    **Antwort:** Nein, wenn Sie noch rechtzeitig sind: Geben Sie die ausgefüllte, unterschriebene und zugeklebte
    Wahlkarte in einem Wahllokal ab, solange es offen ist, oder bis 17.00 Uhr bei einer Bezirkswahlbehörde. Die
    Wahllokale können schon vor 17.00 Uhr schließen. Das darf auch jemand anderer für Sie tun (§ 10 Abs 3
    BPräsWG). Verlassen Sie sich nicht mehr auf die Post. Für Wahltage ab 2024. -/
theorem frage_wahlkarte_zu_hause :
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.wahllokal 600 .ja) .nein = some .nein ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.bezirk (AVG.Fristen.tagNr 2028 4 23) 1020) .nein
      = some .nein ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster (.wahllokal 990 .nein) .nein = some .offen ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 4 23) .erster .nie .nein = some .ja := by
  decide

open BPraesWG.Briefwahl in
/-- **Frage:** Ich habe meine Wahlkarte für den zweiten Wahlgang gleich bei der Gemeinde ausgefüllt und
    hinterlegt, schon am fünften Tag nach dem ersten Wahlgang. Ist die Stimme nichtig?
    **Antwort:** Ja, angenommen, die frühe Verwendung ist offenkundig, weil die Gemeinde die Karte bei der
    Übernahme erfasst (§ 5a Abs 16; diese Wertung ist eine Lesart): § 10 Abs 5 Z 6 BPräsWG macht Wahlkarten
    nichtig, die offenkundig vor dem neunten Tag zur Stimmabgabe verwendet worden sind. Ohne diese Wertung bliebe
    es offen, weil der Text nicht sagt, ob die Hinterlegung ein Einlangen ist. Wahltag 23. April 2028, zweiter
    Wahlgang 21. Mai 2028. Für Wahltage ab 2024. -/
theorem frage_frueh_hinterlegt :
    zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
      (.gemeinde (AVG.Fristen.tagNr 2028 4 28) 600) .ja = some .ja ∧
    zeitlichNichtig (AVG.Fristen.tagNr 2028 5 21) (.zweiter (AVG.Fristen.tagNr 2028 4 23))
      (.gemeinde (AVG.Fristen.tagNr 2028 4 28) 600) .offen = some .offen := by
  decide

open BPraesWG.Briefwahl in
/-- **Frage:** Ich wähle in den USA und gebe meine Wahlkarte fünf Tage vor der Wahl bei der österreichischen
    Vertretung ab. Muss die Vertretung sie weiterschicken?
    **Antwort:** Nein, außerhalb von EWR und Schweiz besteht die Pflicht nur bis zum neunten Tag vor dem Wahltag
    (§ 10 Abs 3 Satz 6 BPräsWG, Lesart ‚außerhalb beider‘). Sie darf sie aber weiterleiten, wenn das rechtzeitige
    Einlangen gewährleistet erscheint oder Sie auf die Gefahr hingewiesen werden (Satz 7). Für Wahltage ab
    2024. -/
theorem frage_weiterleitung_usa :
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 18) (.vertretung .sonst) .nein false
      = some .ohneGrundlage ∧
    weiterleitung (AVG.Fristen.tagNr 2028 4 23) (AVG.Fristen.tagNr 2028 4 18) (.vertretung .sonst) .nein true
      = some .zulaessig := by
  decide

end AustrianLawLean.Fragen.Bundespraesidentenwahl

import AustrianLawLean.Hundehaltung
import AustrianLawLean.TSchG.Tierquaelerei
import AustrianLawLean.WrTHG.Pflichthunde
import AustrianLawLean.WrTHG.Pruefung
import AustrianLawLean.WrTHG.HundefuehrscheinFristen

/-!
# Fragen: Hunde und Tierhaltung

Beispielfragen an die Module von AP 38. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hunde

/-! ## Leine und Maulkorb in Wien -/

open WrTHG.Leinenpflicht in
/-- **Frage:** Ich gehe in Wien mit meinem gut erzogenen Mops in einer öffentlich zugänglichen Parkanlage
    spazieren, ohne Leine und ohne Maulkorb, es ist keine Hundezone. Er hört aufs Wort. Ist das erlaubt?
    **Antwort:** Nein, in öffentlich zugänglichen Parkanlagen müssen Hunde an der Leine geführt werden
    (§ 5 Abs 2 Wiener Tierhaltegesetz); dass der Hund gehorcht, ändert daran nichts. An der Leine wäre es in
    Ordnung, ebenso in einer Hundezone (nach Verordnung des Magistrats, § 6 Abs 1). -/
theorem frage_wien_park_ohne_leine :
    verletzt {} { oeffentlicherOrt := true, parkOderLagerwiese := true } ⟨false, false⟩ = [1, 2] ∧
    verletzt {} { oeffentlicherOrt := true, parkOderLagerwiese := true } ⟨false, true⟩ = [] ∧
    verletzt {} { oeffentlicherOrt := true, parkOderLagerwiese := true, hundezone := true }
      ⟨false, false⟩ = [] := by
  decide

/-! ## Hundeführschein in Wien -/

open WrTHG.Pflichthunde in
/-- **Frage:** Mein Hund in Wien ist ein Mischling aus einer Labrador-Mutter und einem reinrassigen Rottweiler-Vater. Er ist ein Jahr
    alt. Ist er hundeführscheinpflichtig?
    **Antwort:** Ja. Die Verordnung der Wiener Landesregierung (LGBl. Nr. 33/2010) nennt den Rottweiler und erfasst „Kreuzungen dieser
    Hunde untereinander bzw. mit anderen Hunden“; das Verwaltungsgericht Wien wendet das auf Kreuzungen an (VGW-001/016/11933/2021). Ist
    der Rottweiler erst bei den Großeltern, sagt der Wortlaut es nicht sicher: Das Modell antwortet dann „offen“. -/
theorem frage_wien_rottweiler_mischling :
    nachVerordnung (.kreuzung (.rein .rottweiler) (.rein .sonstige)) = .ja ∧
    WrTHG.Hundefuehrschein.pflichtig
      (nachAbs2Festgestellt (nachVerordnung (.kreuzung (.rein .rottweiler) (.rein .sonstige)))) 12 false = true ∧
    nachVerordnung (.kreuzung (.kreuzung (.rein .rottweiler) (.rein .sonstige)) (.rein .sonstige)) = .offen := by
  decide

open WrTHG.Pflichthunde in
/-- **Frage:** Mein Hund ist ein Miniature Bullterrier. Die Behörde meint, er sehe aus wie ein Bullterrier, und ich habe kein
    fachtierärztliches Gutachten. Gilt er als hundeführscheinpflichtig?
    **Antwort:** Ja, solange kein Gutachten vorliegt, wenn die Behörde Anhaltspunkte bejaht (Annahme). Der Miniature Bullterrier selbst
    steht nicht in der Verordnung (so das Verwaltungsgericht Wien, VGW-001/042/1418/2021; dort stellte das Gericht die Rasse nach Urkunden
    und der Anmeldung zur Hundesteuer fest, ohne Gutachten und ohne Abs 10, und der Hund war nicht hundeführscheinpflichtig). Ergibt aber
    das äußere Erscheinungsbild Anhaltspunkte für einen gelisteten Hund, gilt er als hundeführscheinpflichtig, „sofern nicht“ der Halter
    durch eine fachtierärztliche Begutachtung das Gegenteil nachweist (§ 5a Abs 10 Wiener Tierhaltegesetz, VGW-001/004/4420/2018). -/
theorem frage_wien_miniatur_bullterrier :
    nachVerordnung (.rein .miniaturBullterrier) = .nein ∧
    einstufung (nachVerordnung (.rein .miniaturBullterrier)) .ja false = .ja ∧
    einstufung (nachVerordnung (.rein .miniaturBullterrier)) .ja true = .nein := by
  decide

open WrTHG.HundefuehrscheinFristen in
/-- **Frage:** Ich habe am 15. Mai 2026 in Wien einen Staffordshire-Bullterrier-Welpen aufgenommen, geboren am 1. März 2026. Muss ich die
    Hundeführscheinprüfung bis 15. August 2026 bestanden haben?
    **Antwort:** Nein. Die Pflicht trifft nur einen „mindestens 6 Monate alten Hund“ (§ 5a Abs 1); am 15. August 2026 ist der Welpe das
    noch nicht. Wann die Frist von drei Monaten endet, sagt das Gesetz nicht eindeutig. Sicher rechtzeitig ist eine Prüfung bis
    1. September 2026, dem Tag, an dem der Hund sechs Monate alt ist. Das Verwaltungsgericht Wien lässt die Frist in einer Nebenbemerkung
    zu einem erwachsenen Hund erst ab diesem Alter laufen (VGW-001/042/9497/2025); danach wäre noch der 1. Dezember 2026 rechtzeitig.
    Zwischen diesen Tagen antwortet das Modell ‚offen‘, ab dem 2. Dezember 2026 ist die Prüfung verspätet. -/
theorem frage_wien_welpe_frist :
    halterFristEnde ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ = ⟨2026, 12, 1⟩ ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 8, 16⟩ = some .ja ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 9, 1⟩ = some .ja ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 12, 1⟩ = some .offen ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 12, 2⟩ = some .nein := by
  decide +kernel

open WrTHG.HundefuehrscheinFristen in
/-- **Frage:** Ich habe die Hundeführscheinprüfung mit meinem Rottweiler am 31. Mai 2026 zum ersten Mal bestanden. Zählt eine
    Wiederholung am 28. Februar 2028 schon als die vorgeschriebene Wiederholung?
    **Antwort:** Nein, die vorgeschriebene Wiederholung liegt im Zeitraum von 21 bis 24 Monaten nach der ersten Prüfung (§ 5a Abs 8 Wiener
    Tierhaltegesetz). Nach der Monatsrechnung des Modells (Tag gleicher Benennung, beide Enden eingeschlossen, Lesart) ist das vom
    29. Februar 2028 bis 31. Mai 2028.
    Das gilt ohne Auflage der Prüferin, die die 21 Monate verkürzen oder verlängern kann. -/
theorem frage_wien_wiederholung_fenster :
    imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 2, 28⟩ = some .nein ∧ imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 2, 29⟩ = some .ja ∧
    imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 5, 31⟩ = some .ja ∧ imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 6, 1⟩ = some .nein := by
  decide +kernel

open WrTHG.Pruefung in
/-- **Frage:** Bei der Theorieprüfung für den Wiener Hundeführschein bekomme ich 30 Fragen und beantworte 7 falsch. Habe ich bestanden?
    **Antwort:** Nein. Bestanden ist, wer „mindestens 80% der gestellten Fragen richtig“ beantwortet (§ 2 Abs 3 Wiener
    Hundeführscheinverordnung): Bei 30 Fragen sind das 24 richtige, also höchstens 6 Fehler. Mit 6 Fehlern wäre die Prüfung bestanden. -/
theorem frage_wien_theorie_fehler :
    theorieBestanden 30 23 = some false ∧ theorieBestanden 30 24 = some true := by
  decide

/-! ## Rottweiler in Niederösterreich -/

open NOeHHG.Fuehren in
/-- **Frage:** Ich wohne in Niederösterreich und gehe mit meinem Rottweiler im Ortsbereich nur an der
    Leine spazieren, ohne Maulkorb. Reicht das?
    **Antwort:** Nein, ein Rottweiler steht in der Rassenliste des § 2 Abs 2 NÖ Hundehaltegesetz und muss
    im Ortsbereich an öffentlichen Orten immer mit Maulkorb und an der Leine geführt werden (§ 8 Abs 4);
    das ist eine Verwaltungsübertretung (bis 10 000 Euro, § 10 Abs 1 Z 15 mit Abs 2). Ein gewöhnlicher Hund
    braucht nur Maulkorb oder Leine (Abs 3). -/
theorem frage_noe_rottweiler_nur_leine :
    NOeHHG.Gefaehrlichkeit.einstufen [.rottweiler] false false false = .vermutet ∧
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [4] ∧
    verletzt { listenhund := false } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] ∧
    hoechst .fuehrenAbs4Oder5 = 1000000 := by
  decide

/-! ## Wie viele Hunde sind erlaubt? -/

open NOeHHG.Gefaehrlichkeit in
/-- **Frage:** Wir sind eine Familie in Niederösterreich und haben sieben erwachsene Hunde in einem Haushalt,
    keine Listenhunde. Ist das erlaubt?
    **Antwort:** Nein, mehr als fünf Hunde in einem Haushalt sind verboten (§ 5 Abs 1 NÖ Hundehaltegesetz),
    es sei denn, Sie weisen auf einer ausreichend großen Liegenschaft einen besonderen Bedarf nach (etwa für
    Wachhunde oder Schlittenhunde) und niemand wird gefährdet oder unzumutbar belästigt (Abs 3 Z 1). Mit
    fünf Hunden wären Sie im Rahmen. -/
theorem frage_noe_sieben_hunde :
    verstossAbs1 (haushalt 7 0) false = true ∧ verstossAbs1 (haushalt 7 0) true = false ∧
    verstossAbs1 (haushalt 5 0) false = false := by
  decide

/-! ## Kurs für Hundehalter nach dem Tierschutzgesetz -/

open TSchG.Hundehaltung in
/-- **Frage:** Ich hole mir am 1. September 2026 meinen ersten Hund, einen Welpen von vier Monaten, und
    habe noch keinen Kurs gemacht. Geht das so?
    **Antwort:** Nein, wer die Haltung eines Hundes ab dem 1. Juli 2026 anstrebt, braucht vor der Aufnahme
    der Haltung einen Kurs im Ausmaß von mindestens vier Unterrichtseinheiten zu je 60 Minuten
    (§ 13 Abs 4 TSchG), außer eine Ausnahme nach § 2a Abs 5 der 2. Tierhaltungsverordnung trifft zu (etwa für
    Tierärztinnen). Die zweistündige Praxiseinheit mit dem Hund entfällt bei einem Welpen unter sechs
    Monaten, wäre er sechs Monate alt, wäre sie innerhalb eines Jahres nachzuweisen. -/
theorem frage_erster_hund_ohne_kurs :
    kursBefreit ⟨2026, 9, 1⟩ false none .nein false = .nein ∧
    sachkunde ⟨2026, 9, 1⟩ 0 = .nichtErfuellt ∧ sachkunde ⟨2026, 9, 1⟩ 4 = .erfuellt ∧
    praxiseinheit ⟨2026, 9, 1⟩ 4 ⟨2026, 9, 1⟩ none 0 = .nichtErforderlich ∧
    praxiseinheit ⟨2026, 9, 1⟩ 6 ⟨2026, 9, 1⟩ none 0 = .erfuellt := by
  decide

/-! ## Hundeabgabe in Wien -/

open HAG.Hundeabgabe in
/-- **Frage:** Ich halte in Wien einen hundeführscheinpflichtigen Hund und zahle 2026 die Hundeabgabe. Darf
    die Abgabe 2027 höher sein?
    **Antwort:** Ja, die gesetzliche Obergrenze für die Hundeabgabe steigt von 72,67 Euro (bis
    31. Dezember 2026) auf das Doppelte von 120 Euro, also 240 Euro, ab 1. Jänner 2027, weil der Hund
    hundeführscheinpflichtig ist (§ 3 Abs 1 Hundeabgabegesetz). Was die Gemeinde tatsächlich festsetzt,
    steht in ihrer Verordnung und ist hier nicht modelliert. -/
theorem frage_hundeabgabe_wien_2027 :
    hoechstbetrag .bis2026 1 true = 7267 ∧ hoechstbetrag .ab2027 1 true = 24000 ∧
    hoechstbetrag .bis2026 1 true < hoechstbetrag .ab2027 1 true := by
  decide

/-! ## Tierquälerei -/

open TSchG.Tierquaelerei in
/-- **Frage:** Darf ich meinem Hund zum Training ein Stachelhalsband anlegen, auch wenn ihm dabei nichts
    passiert?
    **Antwort:** Nein, die Verwendung von Stachelhalsbändern verstößt gegen § 5 Abs 2 Z 3 lit a TSchG
    („insbesondere“ gegen das Verbot der Tierquälerei). Ohne Verletzung droht eine Geldstrafe bis zu
    3 750 Euro (§ 38 Abs 3 TSchG), bei Verletzung des Tieres bis zu 7 500 Euro (Abs 1), bei einem
    schweren Fall mindestens 2 000 Euro (Abs 2). -/
theorem frage_stachelhalsband :
    pruefen { verhalten := .stachelhalsband } = .verstoss ∧
    sanktion { verhalten := .stachelhalsband } false false false
      = .geldstrafe { mindest := 0, hoechst := 375000 } ∧
    sanktion { verhalten := .stachelhalsband, erfolg := true } false false false
      = .geldstrafe { mindest := 0, hoechst := 750000 } ∧
    (rahmen true false true).mindest = 200000 := by
  decide

end AustrianLawLean.Fragen.Hunde

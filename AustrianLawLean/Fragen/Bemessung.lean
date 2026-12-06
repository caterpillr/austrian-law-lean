import AustrianLawLean.ASVG.BemessungKrankengeld
import AustrianLawLean.ASVG.BemessungUnfall

/-!
# Fragen: Bemessung von Krankengeld und Versehrtenrente

Beispielfragen an die Module von AP 91. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bemessung

/-! ## Krankengeld: Höhe -/

open ASVG.BemessungKrankengeld ASVG.Beitragsgrundlage in
/-- **Frage:** Ich verdiene 9 000 Euro brutto im Monat und bin seit zwei Monaten im Krankenstand.
    Bekomme ich ab dem 43. Tag 60 Prozent meines Verdienstes, also 5 400 Euro im Monat (180 Euro je
    Kalendertag) als Krankengeld?
    **Antwort:** Nein, im Modell zählt nur der Verdienst bis zur Höchstbeitragsgrundlage (2026: 231 Euro
    je Tag); das Krankengeld beträgt dann höchstens 138,60 Euro je Kalendertag (§ 125 Abs 1, § 45
    Abs 1 ASVG; die Materialien sprechen von der „Begrenzung mit der Höchstbeitragsgrundlage“, ErläutRV 1183
    BlgNR 21. GP, zitiert in OGH 10ObS25/24k). -/
theorem frage_krankengeld_hoechstgrenze :
    tagessatzAusVerdienst hbgTag2026 900000 43 = 13860 ∧ 900000 / 30 * 60 / 100 = 18000 := by
  decide

open ASVG.BemessungKrankengeld in
/-- **Frage:** Ich bin freier Dienstnehmer und habe in den letzten drei Monaten 2 100, 2 400 und 2 700
    Euro verdient. Gilt für das Krankengeld nur der letzte Monat (2 100 oder 2 700 Euro)?
    **Antwort:** Nein, bei freien Dienstnehmern ist die Bemessungsgrundlage aus dem Durchschnitt der drei
    letzten Beitragszeiträume zu bilden, hier 2 400 Euro (§ 125 Abs 1 ASVG). -/
theorem frage_freier_dienstnehmer :
    basisMonat 23100 .freierDienstnehmer [270000, 240000, 210000] 0 = 240000 := by
  decide

/-! ## Versehrtenrente: Bemessungsgrundlage -/

open ASVG.BemessungUnfall in
/-- **Frage:** Ich habe 2025 sehr gut verdient (100 000 Euro laufend, dazu 20 000 Euro
    Sonderzahlungen) und habe 2026 einen Arbeitsunfall. Ist meine Bemessungsgrundlage für die
    Versehrtenrente mindestens 120 000 Euro?
    **Antwort:** Nein, die Bemessungsgrundlage ist höchstens das 360fache der Höchstbeitragsgrundlage
    des letzten Kalenderjahres (2025: 215 Euro, also 77 400 Euro) plus Sonderzahlungen bis zum 60fachen
    (12 900 Euro), zusammen 90 300 Euro (§ 178 Abs 2 ASVG). -/
theorem frage_hoechstbemessung :
    unselbstaendig hbgTag2025 anpassungsfaktor2026
      { laufend := 10000000, sonder := 2000000, tage := 360 } { laufend := 0, tage := 0 } 360
      = .betrag 9030000 := by
  decide

open ASVG.BemessungUnfall in
/-- **Frage:** Ich bin erst seit 1. November 2025 angestellt (60 Tage Versicherung im Jahr 2025, 10 000
    Euro Beitragsgrundlagen) und habe 2026 einen Arbeitsunfall. Wird meine Rente aus diesen 10 000 Euro
    berechnet?
    **Antwort:** Nein, hat die Versicherung im letzten Kalenderjahr mindestens sechs Wochen gedauert, wird
    auf das ganze Jahr hochgerechnet, hier auf 60 000 Euro (§ 179 Abs 2 ASVG), und dann mit dem
    Anpassungsfaktor 2026 (1,027) vervielfacht, das sind 61 620 Euro. -/
theorem frage_kurze_versicherung :
    hochrechnen { laufend := 1000000, tage := 60 } = (6000000, 0) ∧
    unselbstaendig hbgTag2025 anpassungsfaktor2026
      { laufend := 1000000, tage := 60 } { laufend := 0, tage := 0 } 60 = .betrag 6162000 := by
  decide

open ASVG in
/-- **Frage:** Eine 16jährige Schülerin erleidet 2026 einen Schulunfall und bleibt dauernd zu 40 v. H.
    erwerbsgemindert. Bekommt sie eine Versehrtenrente?
    **Antwort:** Nein, für Schüler und Studierende (§ 8 Abs 1 Z 3 lit h und i ASVG) besteht der Anspruch
    erst ab 50 v. H. Minderung der Erwerbsfähigkeit (§ 203 Abs 2 ASVG); bei 50 v. H. wären es 2026 mit der
    festen Bemessungsgrundlage von 13 424,03 Euro 4 474,67 Euro im Jahr. -/
theorem frage_schuelerin :
    Versehrtenrente.anspruch true 40 12 = false ∧ Versehrtenrente.anspruch true 50 12 = true ∧
    BemessungUnfall.rente (BemessungUnfall.schueler2026 16) 50 = some 447467 := by
  decide

end AustrianLawLean.Fragen.Bemessung

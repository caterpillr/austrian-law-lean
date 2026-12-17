import AustrianLawLean.AuslBG.PunkteAllaussagen

/-!
# Fragen: Punkte für die Rot-Weiß-Rot – Karte (Anlagen A bis C AuslBG)

Beispielfragen zu `AuslBG.PunkteAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AuslBGPunkte

open AuslBG.Punkte AuslBG.PunkteAllaussagen

/-- Forscherin, 52 Jahre, mit PhD, Forschungstätigkeit, Deutsch A2 und zwei Halbjahren Berufserfahrung in
    Österreich: Profil für die Rechnung der Frage. -/
def forscherin52 : ProfilA :=
  { abschluss := .habilitationOderPhd, forschung := true, erfahrung := { oesterreich := 2 },
    sprachen := { deutsch := .a2 }, alter := 52 }

/-- **Frage:** Ich bin 52, habe einen PhD, forsche, spreche Deutsch auf A2 und arbeite seit einem Jahr in
    Österreich. Für das Alter bekomme ich keine Punkte. Kann ich als besonders Hochqualifizierte trotzdem die
    70 Punkte der Anlage A erreichen?
    **Antwort:** Ja, im Modell genau 70: Qualifikation 40 (PhD 40, Forschung 20, gedeckelt auf 40), Erfahrung
    20 (zwei Halbjahre in Österreich zu je 10), Sprache 10, Alter 0 (ab 46 Jahren). Schon mit einem MINT-Abschluss statt PhD und ohne
    Forschung wären es nur 60. Die zehn Punkte je Halbjahr in Österreich folgen dem Tabellenwortlaut (Annahme 4
    in `AuslBG.Punkte`). Das Alter allein schließt die Mindestpunkte in keiner Anlage aus (`alter_sperrt_nicht`); ob die
    Beschäftigung Ihrer Qualifikation entspricht und § 4 Abs 1 AuslBG (ohne Z 1) erfüllt ist, prüft das
    Modell nicht aus den Punkten. -/
theorem frage_phd_ueber_45 :
    punkteA forscherin52 = 70 ∧ mindestpunkteA ≤ punkteA forscherin52 ∧
    punkteA { forscherin52 with forschung := false, abschluss := .vierJahreMint } < mindestpunkteA := by
  decide

/-- Profil der zweiten Frage: 25 Jahre Erfahrung in Österreich, Deutsch B1, 30 Jahre, ganzes Studium in
    Österreich, aber ohne Qualifikationspunkte. -/
def erfahrenOhneQualifikation : ProfilA :=
  { abschluss := .keiner, erfahrung := { oesterreich := 50 }, sprachen := { deutsch := .b1 },
    alter := 30, studiumAT := .gesamt }

/-- **Frage:** Ich habe keinen Studienabschluss der Anlage A, kein Führungsgehalt, keine Forschung und keine Auszeichnung, dafür
    sehr viel Berufserfahrung in Österreich, gutes Deutsch, bin 30 und habe in Österreich ein ganzes Studium
    absolviert (aber ohne Abschluss). Reichen die Punkte der Anlage A irgendwann?
    **Antwort:** Nein. Ohne Qualifikationspunkte sind in Anlage A höchstens 60 Punkte möglich (Erfahrung 20,
    Sprache 10, Alter 20, Studium in Österreich 10), gefordert sind 70. Das gilt für jede Eingabe
    (`anlageA_ohne_qualifikation_nie_70`), nicht nur für dieses Profil. -/
theorem frage_ohne_qualifikation_anlage_a :
    (∀ p : ProfilA, qualifikationA p = 0 → punkteA p < mindestpunkteA) ∧
    punkteA erfahrenOhneQualifikation = 60 := by
  refine ⟨anlageA_ohne_qualifikation_nie_70, ?_⟩
  decide

/-- **Frage:** Ich will mich als sonstige Schlüsselkraft bewerben (Anlage C) und spreche Deutsch B1,
    Englisch B1, Französisch B1 und Spanisch B1. Bekomme ich dafür 15 plus 10 plus 5 plus 5, also 35 Punkte für
    die Sprachen?
    **Antwort:** Nein, für die Sprachen zählen in den Anlagen B und C höchstens 25 Punkte; schon Deutsch B1
    und Englisch B1 füllen sie, weitere Sprachen ändern nichts (`spracheBC_gedeckelt`, dort für jede Eingabe; die Zahlen hier sind Beispiele). In Anlage A genügt
    Deutsch A2 für die dort geltenden 10 Punkte. -/
theorem frage_sprachen_deckel :
    spracheBC { deutsch := .b1, englisch := .b1, franzoesischB1 := true, spanischB1 := true } = 25 ∧
    spracheBC { deutsch := .b1, englisch := .b1 } = 25 ∧
    spracheA { deutsch := .a2 } = 10 := by
  decide

end AustrianLawLean.Fragen.AuslBGPunkte

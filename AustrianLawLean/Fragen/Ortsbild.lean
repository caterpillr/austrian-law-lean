import AustrianLawLean.Ortsbild.Vergleich

/-!
# Fragen: Ortsbild in Tirol, Salzburg, Steiermark und Kärnten (Strafdrohungen)

Beispielfragen zu den Modulen `TirOBG.Strafen`, `SbgOBG.Strafen`, `StmkOBG.Strafen`, `KtnOBG.Strafen` und
`Ortsbild.Vergleich`. Die Antworten gelten im Modell: Sie nennen den Höchstbetrag aus dem Landesgesetz, nicht die
Strafe im Einzelfall (Bemessung nach der Schwere, VStG nicht modelliert).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ortsbild

/-- **Frage:** Ich habe in Tirol ein charakteristisches Gebäude entgegen § 4 Abs 1 abgebrochen. Kann mir dafür eine
    Geldstrafe von 40 000 Euro drohen?
    **Antwort:** Ja. § 43 SOG 2021 erlaubt eine Geldstrafe bis zu 40 000 Euro für den Abbruch nach lit. a; das ist
    die Obergrenze, die Behörde bemisst die Strafe. -/
theorem frage_tirol_abbruch_40000 :
    40000 ≤ TirOBG.Strafen.geldstrafeBis .abbruch := by
  decide

/-- **Frage:** Nennt das Tiroler Stadt- und Ortsbildschutzgesetz für einen Verstoß eine Ersatzfreiheitsstrafe?
    **Antwort:** Nein. Die Vorschrift § 43 nennt nur die Geldstrafe; eine Ersatzfreiheitsstrafe nennt es nicht (das
    VStG ist nicht gelesen und im Modell nicht enthalten). -/
theorem frage_tirol_ersatz (v : TirOBG.Strafen.Verstoss) :
    TirOBG.Strafen.ersatzfreiheitsstrafe v = none :=
  TirOBG.Strafen.tirolErsatz_nicht_geregelt v

/-- **Frage:** In Salzburg habe ich eine Ankündigung ohne Berechtigung angebracht (§ 37 Abs 1 Z 1), ohne gegen einen
    Bescheid zu verstoßen. Kann die Ersatzfreiheitsstrafe mehr als eine Woche betragen?
    **Antwort:** Nein. Nach § 37 Abs 2 Z 1 beträgt sie bis zu einer Woche, die Geldstrafe bis zu 5 000 Euro. Trifft
    der Verstoß mit einem Bescheidverstoß nach Z 7 zusammen, ist die Konkurrenz nicht modelliert. -/
theorem frage_salzburg_ankuendigung_ersatz :
    SbgOBG.Strafen.ersatzWochen .ankuendigung ≤ 1 := by
  decide

/-- **Frage:** In Salzburg habe ich eine Umgestaltung entgegen § 15 Abs 1 vorgenommen. Kann eine Geldstrafe von
    mehr als 10 000 Euro verhängt werden?
    **Antwort:** Ja. Für die Fälle des Abs 1 Z 5 beträgt die Obergrenze 25 000 Euro (Abs 2 Z 3), die
    Ersatzfreiheitsstrafe bis zu fünf Wochen. -/
theorem frage_salzburg_umgestaltung_25000 :
    10000 < SbgOBG.Strafen.geldstrafeBis .umgestaltung := by
  decide

/-- **Frage:** In der Steiermark habe ich ein Gebot des § 4 Abs 2 ohne Bescheid nicht befolgt. Kann mir eine Geldstrafe
    von mehr als 727 Euro drohen?
    **Antwort:** Nein. Nach § 18 Abs 2 sind es bis zu 727 Euro. Ist das Gebot in einem Bescheid angeordnet, kann
    § 18 Abs 1 (bis 7 267 Euro) in Betracht kommen; die Konkurrenz ist nicht modelliert. -/
theorem frage_steiermark_gebot_727 :
    ¬ (727 < StmkOBG.Strafen.geldstrafeBis .gebot) := by
  decide

/-- **Frage:** In der Steiermark habe ich einem Bescheid nach dem Ortsbildgesetz zuwidergehandelt. Kann eine Geldstrafe
    von 7 000 Euro verhängt werden?
    **Antwort:** Ja. § 18 Abs 1 erlaubt bis zu 7 267 Euro. -/
theorem frage_steiermark_bescheid_7000 :
    7000 ≤ StmkOBG.Strafen.geldstrafeBis .zuwiderhandlung := by
  decide

/-- **Frage:** In Kärnten habe ich eine Anlage ohne Bewilligung errichtet (§ 15 Abs 1 lit. b). Kann eine Geldstrafe
    von 5 000 Euro verhängt werden?
    **Antwort:** Ja. Die Obergrenze für jeden der neun Verstöße ist 5 500 Euro (§ 15 Abs 2). -/
theorem frage_kaernten_anlage_5000 :
    5000 ≤ KtnOBG.Strafen.geldstrafeBis .b := by
  decide

/-- **Frage:** In Kärnten habe ich einen nicht ortsfesten Plakatständer ohne Anzeige aufgestellt (lit. i). Gilt für
    diesen Verstoß eine niedrigere Obergrenze als für eine unbewilligte Anlage?
    **Antwort:** Nein. Beide Verstöße haben dieselbe Obergrenze von 5 500 Euro. Für Plakatständer, die vor dem
    Inkrafttreten der Novelle LGBl. Nr. 11/2014 verwirklicht wurden, gilt die Übergangsbestimmung (nicht modelliert). -/
theorem frage_kaernten_plakatstaender_gleich :
    KtnOBG.Strafen.geldstrafeBis .i = KtnOBG.Strafen.geldstrafeBis .b :=
  (KtnOBG.Strafen.kaerntenHoechststrafe_einheitlich .i).trans
    (KtnOBG.Strafen.kaerntenHoechststrafe_einheitlich .b).symm

end AustrianLawLean.Fragen.Ortsbild

import AustrianLawLean.StmkSG.Pflichten
import AustrianLawLean.SbgSG.Pflichten
import AustrianLawLean.TirSG.Pflichten
import AustrianLawLean.VbgSG.Pflichten
import AustrianLawLean.KtnSG.Pflichten
import AustrianLawLean.WrSG.Pflichten

/-!
# Fragen: Ausnahmen, Pflichten und Strafen bei Sammlungen (Steiermark, Salzburg, Tirol, Vorarlberg, Kärnten, Wien)

Beispielfragen an die Module `Pflichten` der sechs Sammlungsgesetze. Die Antworten gelten im Modell (siehe Dateiköpfe) für
Sachverhalte ab dem Geltungsbeginn der verwendeten Fassungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SammlungenPflichten

/-! ## Steiermark -/

/-- **Frage:** In unserem Sportverein in Graz sammeln wir im Mai 2027 nur unter uns Mitgliedern für ein neues Vereinsgerät. Brauchen
    wir eine Bewilligung?
    **Antwort:** Nein, die unter sich durchgeführte Sammlung von Personen, die sich vereinsmäßig zusammengefunden haben, fällt nicht
    unter das Gesetz (§ 3 Z 6). -/
theorem frage_stmk_verein_unter_sich : AustrianLawLean.StmkSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.gemeinschaft false true true)
    = some .ja := by decide

/-- **Frage:** Wir haben bei unserer bewilligten Sammlung in der Steiermark im Mai 2027 eine Auflage des Bescheids nicht
    eingehalten. Werden wir dafür nach § 10 bestraft?
    **Antwort:** Offen. § 10 Abs 1 nennt § 5 Abs 3 bis 5, nicht den Abs 2 über Auflagen; ob die Sammlung damit ohne Bewilligung
    durchgeführt wurde (§ 1), ist damit nicht geklärt. Widerrufen werden muss die Bewilligung aber bei Verstoß gegen
    behördliche Anordnungen während der Durchführung (§ 8 Abs 3). -/
theorem frage_stmk_auflage :
    AustrianLawLean.StmkSG.Pflichten.strafe ⟨2027, 5, 3⟩ .auflage false false = some .nichtAngefuehrt ∧
    AustrianLawLean.StmkSG.Pflichten.widerruf ⟨2027, 5, 3⟩ true .nein = some .zuWiderrufen := by decide

/-! ## Salzburg -/

/-- **Frage:** Die Freiwillige Feuerwehr in Salzburg sammelt im Mai 2027. Muss sie der Behörde auf Verlangen eine Abrechnung
    vorlegen?
    **Antwort:** Nein, für Sammlungen der Feuerwehren findet das Gesetz keine Anwendung (§ 3 Abs 1 Z 5), auch die Abrechnung nach § 9
    nicht. Die Anzeige nach § 3 Abs 2 bleibt davon unberührt. -/
theorem frage_sbg_feuerwehr_abrechnung :
    AustrianLawLean.SbgSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.rettung true) = some true ∧
    AustrianLawLean.SbgSG.Pflichten.abrechnung ⟨2027, 5, 3⟩ false false true = some false := by decide

/-- **Frage:** Ich habe im Mai 2027 ohne Bewilligung in Salzburg gesammelt, und die Tat ist weder gerichtlich noch nach § 3b des
    Landes-Polizeistrafgesetzes strafbar. Kann ich dafür eingesperrt werden?
    **Antwort:** Ja, statt einer Geldstrafe bis 220 Euro kommt eine Arreststrafe bis zu vier Wochen in Betracht (§ 10 Abs 1). Ob
    im Einzelfall Arrest verhängt wird, richtet sich nach dem Verwaltungsstrafgesetz (§§ 11 und 12 VStG: über zwei Wochen nur bei
    besonderen Erschwerungsgründen) und ist nicht geprüft. -/
theorem frage_sbg_arrest :
    AustrianLawLean.SbgSG.Pflichten.strafe ⟨2027, 5, 3⟩ false false true = some (.strafbar ⟨22000, 28, false, true⟩) := by
  decide

/-! ## Tirol -/

/-- **Frage:** Schülerinnen und Schüler einer Tiroler Schule wollen im Mai 2027 auf dem Gehsteig vor der Schule ohne Bewilligung
    sammeln. Fällt das unter die Ausnahme für Schulen?
    **Antwort:** Nein, die Ausnahme gilt nur für Sammlungen innerhalb des Schulgebäudes (§ 3 lit b). -/
theorem frage_tir_schule_vor_dem_haus :
    AustrianLawLean.TirSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.schule true false) = some false := by decide

/-- **Frage:** Eine bewilligte Sammlung in Tirol läuft im Mai 2027 ohne erschwerende Umstände, aber gegen eine Auflage. Kann der
    Erlös für verfallen erklärt werden? (Angenommen: Es ist bekannt, wer dafür verantwortlich ist.)
    **Antwort:** Nein, ohne erschwerende Umstände ist der Verfall nur bei der Sammlung ohne Bewilligung möglich (§ 10 Abs 4). -/
theorem frage_tir_verfall_auflage :
    AustrianLawLean.TirSG.Pflichten.strafe ⟨2027, 5, 3⟩ .auflagen false false = some ⟨73000, false⟩ := by decide

/-! ## Vorarlberg -/

/-- **Frage:** Bei unserem öffentlichen Konzert in Vorarlberg im Mai 2027 gibt es keinen Eintritt, aber nach der Verkehrsauffassung ersetzt die
    Spende den Eintritt; wir sprechen die Gäste einzeln an. Brauchen wir eine Sammlungsbewilligung?
    **Antwort:** Nein, die Aufforderung fällt nach § 3 Abs 1 lit h nicht unter das Gesetz, wenn die Spende an die Stelle des
    Eintrittsgeldes tritt. -/
theorem frage_vbg_eintritt :
    AustrianLawLean.VbgSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.veranstaltung true .ja false true) = some .ja := by decide

/-- **Frage:** Wir haben in Vorarlberg ohne die nötige Bewilligung 5.000 Euro gesammelt und das Geld im Mai 2027 bereits ausgegeben. Bleibt es bei der
    Strafe bis 700 Euro?
    **Antwort:** Nein, der Ertrag ist für verfallen zu erklären; ist er nicht mehr fassbar, tritt eine Geldstrafe in gleicher Höhe
    hinzu (§ 9 Abs 4). -/
theorem frage_vbg_ersatzstrafe :
    AustrianLawLean.VbgSG.Pflichten.verfall ⟨2027, 5, 3⟩ true false 500000 false = some ⟨0, 500000⟩ := by decide

/-! ## Kärnten -/

/-- **Frage:** Eine Partei sammelt in Kärnten im Mai 2027 für ihre Zwecke, ohne dass ihr Name erkennbar ist. Greift die Ausnahme für Parteien?
    **Antwort:** Nein, sie setzt voraus, dass die Parteibezeichnung eindeutig erkennbar ist (§ 2 lit j). Ob eine andere Ausnahme greift
    (etwa Versand oder Sammlung unter Mitgliedern), ist damit nicht gesagt. -/
theorem frage_ktn_partei :
    AustrianLawLean.KtnSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.partei true true false) = some .nein := by decide

/-- **Frage:** Kann die Behörde in Kärnten meine Sammlungsbewilligung im Mai 2027 aberkennen, wenn ich bei der Sammlung gegen die
    Bewilligung verstoßen habe?
    **Antwort:** Ja, sie kann es mit Bescheid; sie muss es nicht (§ 6 Abs 3). -/
theorem frage_ktn_aberkennung :
    AustrianLawLean.KtnSG.Pflichten.aberkennung ⟨2027, 5, 3⟩ true = some .ermessen := by decide

/-! ## Wien -/

/-- **Frage:** Ich helfe im Mai 2027 in Wien nur beim Sammeln mit, die Veranstalterin hat keine Bewilligung. Kann auch ich bestraft
    werden?
    **Antwort:** Ja, wenn die Sammlung eine Bewilligung braucht: Teilnahme und Mitwirkung an
    einer nicht bewilligten Sammlung sind strafbar, mit bis zu 2 100 Euro (§ 8 Abs 1
    Z 2), sofern keine gerichtlich strafbare Handlung vorliegt. Ob Sie vorsätzlich oder fahrlässig handeln, ist nicht geprüft. -/
theorem frage_wr_mitwirken :
    AustrianLawLean.WrSG.Pflichten.strafe ⟨2027, 5, 3⟩ .teilnehmenOderMitwirken false false true
      = some (.strafbar ⟨210000, true⟩) := by decide

/-- **Frage:** Wir sammeln im Mai 2027 in unserem Wiener Wohnhaus unter den Parteien für die Hausreinigung. Brauchen wir eine
    Bewilligung?
    **Antwort:** Offen. Ausgenommen sind nur herkömmliche Sammlungen dieser Art (§ 7 Z 5); ob Ihre Sammlung herkömmlich ist, hängt davon ab, was in
    diesem Haus üblich ist. -/
theorem frage_wr_wohnhaus :
    AustrianLawLean.WrSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.wohnhaus true true .offen) = some .offen := by decide

end AustrianLawLean.Fragen.SammlungenPflichten

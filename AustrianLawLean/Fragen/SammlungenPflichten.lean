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

/-- **Frage:** Ihr Sportverein in der Steiermark sammelt im Mai 2027 nur unter den eigenen Mitgliedern für ein neues
    Gerät. Brauchen Sie dafür eine Bewilligung?
    **Antwort:** Nein, in der Steiermark gilt das Sammlungsgesetz nicht, wenn Vereinsmitglieder nur untereinander
    sammeln. -/
theorem frage_stmk_verein_unter_sich : AustrianLawLean.StmkSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.gemeinschaft false true true)
    = some .ja := by decide

/-- **Frage:** Sie haben bei Ihrer bewilligten Sammlung in der Steiermark im Mai 2027 eine Auflage nicht
    eingehalten. Werden Sie dafür bestraft?
    **Antwort:** Offen, das steirische Gesetz nennt für Verstöße gegen Auflagen keine Strafe. Ob Ihre Sammlung
    deshalb als nicht bewilligt gilt, ist nicht geklärt. Die Behörde muss die Bewilligung aber widerrufen, wenn
    während der Sammlung gegen ihre Anordnungen verstoßen wird. -/
theorem frage_stmk_auflage :
    AustrianLawLean.StmkSG.Pflichten.strafe ⟨2027, 5, 3⟩ .auflage false false = some .nichtAngefuehrt ∧
    AustrianLawLean.StmkSG.Pflichten.widerruf ⟨2027, 5, 3⟩ true .nein = some .zuWiderrufen := by decide

/-! ## Salzburg -/

/-- **Frage:** Sie sammeln im Mai 2027 für Ihre Freiwillige Feuerwehr in Salzburg. Müssen Sie der Behörde auf
    Verlangen eine Abrechnung vorlegen?
    **Antwort:** Nein, in Salzburg gilt das Sammlungsgesetz für Feuerwehren nicht. Sie müssen die Sammlung aber zwei
    Wochen vorher anzeigen, wenn sie nicht auf bestimmte Personen beschränkt ist. -/
theorem frage_sbg_feuerwehr_abrechnung :
    AustrianLawLean.SbgSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.rettung true) = some true ∧
    AustrianLawLean.SbgSG.Pflichten.abrechnung ⟨2027, 5, 3⟩
      (!AustrianLawLean.SbgSG.Pflichten.ausnahmeRegel (.rettung true)) false true = some false ∧
    AustrianLawLean.SbgSG.Sammlung.anzeigeRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 5, 31⟩ = some .ja ∧
    AustrianLawLean.SbgSG.Sammlung.anzeigeRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 6, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie haben im Mai 2027 in Salzburg ohne die nötige Bewilligung gesammelt. Die Tat ist weder vor
    Gericht noch nach dem Salzburger Landes-Polizeistrafgesetz strafbar. Kann man Sie dafür einsperren?
    **Antwort:** Ja, in Salzburg ist statt der Geldstrafe bis 220 Euro Arrest bis zu vier Wochen möglich. -/
theorem frage_sbg_arrest :
    AustrianLawLean.SbgSG.Pflichten.strafe ⟨2027, 5, 3⟩ false false true = some (.strafbar ⟨22000, 28, false, true⟩) := by
  decide

/-! ## Tirol -/

/-- **Frage:** Sie gehen in Tirol zur Schule und wollen im Mai 2027 auf dem Gehsteig davor ohne Bewilligung sammeln.
    Fällt das unter die Ausnahme für Schulen?
    **Antwort:** Nein, in Tirol gilt sie nur für Sammlungen innerhalb des Schulgebäudes. -/
theorem frage_tir_schule_vor_dem_haus :
    AustrianLawLean.TirSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.schule true false) = some false := by decide

/-- **Frage:** Ihre bewilligte Sammlung in Tirol hält im Mai 2027 eine Auflage nicht ein, ohne erschwerende
    Umstände. Wer verantwortlich ist, ist bekannt. Kann der Erlös eingezogen werden?
    **Antwort:** Nein, in Tirol geht das ohne erschwerende Umstände nur bei einer Sammlung ohne Bewilligung. -/
theorem frage_tir_verfall_auflage :
    AustrianLawLean.TirSG.Pflichten.strafe ⟨2027, 5, 3⟩ .auflagen false false = some ⟨73000, false⟩ ∧
    AustrianLawLean.TirSG.Pflichten.strafe ⟨2027, 5, 3⟩ .ohneBewilligung false false = some ⟨73000, true⟩ := by decide

/-! ## Vorarlberg -/

/-- **Frage:** Sie geben im Mai 2027 in Vorarlberg ein öffentliches Konzert ohne Eintritt und sprechen die Gäste
    einzeln an. Nach allgemeiner Auffassung ersetzt die Spende den Eintritt. Brauchen Sie eine Sammlungsbewilligung?
    **Antwort:** Nein, in Vorarlberg gilt das Gesetz nicht, wenn die Spende an die Stelle des Eintrittsgeldes tritt. -/
theorem frage_vbg_eintritt :
    AustrianLawLean.VbgSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.veranstaltung true .ja false true) = some .ja := by decide

/-- **Frage:** Sie haben in Vorarlberg ohne die nötige Bewilligung 5 000 Euro gesammelt und das Geld im Mai 2027
    schon ausgegeben. Bleibt es bei der Geldstrafe bis 700 Euro?
    **Antwort:** Nein, in Vorarlberg wird der Ertrag eingezogen. Weil er nicht mehr da ist, kommt eine weitere
    Geldstrafe in gleicher Höhe dazu. -/
theorem frage_vbg_ersatzstrafe :
    AustrianLawLean.VbgSG.Pflichten.verfall ⟨2027, 5, 3⟩ true false 500000 false = some ⟨0, 500000⟩ := by decide

/-! ## Kärnten -/

/-- **Frage:** Eine Partei bittet Sie im Mai 2027 in Kärnten um eine Spende, ohne dass ihr Name erkennbar ist. Gilt
    für diese Sammlung die Ausnahme für Parteien?
    **Antwort:** Nein, in Kärnten muss der Name der Partei eindeutig erkennbar sein. Ob eine andere Ausnahme greift,
    ist damit nicht gesagt. -/
theorem frage_ktn_partei :
    AustrianLawLean.KtnSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.partei true true false) = some .nein := by decide

/-- **Frage:** Sie haben in Kärnten im Mai 2027 bei Ihrer Sammlung gegen die Bewilligung verstoßen. Kann die Behörde
    Ihnen die Bewilligung entziehen?
    **Antwort:** Ja, in Kärnten kann sie das, sie muss es aber nicht. -/
theorem frage_ktn_aberkennung :
    AustrianLawLean.KtnSG.Pflichten.aberkennung ⟨2027, 5, 3⟩ true = some .ermessen := by decide

/-! ## Wien -/

/-- **Frage:** Sie helfen im Mai 2027 in Wien nur beim Sammeln mit, und die Veranstalterin hat keine Bewilligung.
    Können auch Sie bestraft werden?
    **Antwort:** Ja, wenn die Sammlung eine Bewilligung braucht: In Wien ist auch das Mitmachen strafbar, mit bis zu
    2 100 Euro. Das gilt nicht, wenn eine Tat vorliegt, die vor ein Gericht gehört. -/
theorem frage_wr_mitwirken :
    AustrianLawLean.WrSG.Pflichten.strafe ⟨2027, 5, 3⟩ .teilnehmenOderMitwirken false false true
      = some (.strafbar ⟨210000, true⟩) := by decide

/-- **Frage:** Sie sammeln im Mai 2027 in Ihrem Wiener Wohnhaus bei den Nachbarn für die Hausreinigung. Brauchen Sie
    eine Bewilligung?
    **Antwort:** Offen, in Wien sind nur herkömmliche Sammlungen dieser Art ausgenommen. Ob Ihre Sammlung
    herkömmlich ist, hängt davon ab, was in diesem Haus üblich ist. -/
theorem frage_wr_wohnhaus :
    AustrianLawLean.WrSG.Pflichten.ausnahme ⟨2027, 5, 3⟩ (.wohnhaus true true .offen) = some .offen := by decide

end AustrianLawLean.Fragen.SammlungenPflichten

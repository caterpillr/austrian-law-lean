import AustrianLawLean.Bauordnung.EinfriedungPhotovoltaikMonoton

/-!
# Fragen: Einfriedung und Photovoltaik im Ländervergleich

Beispielfragen zu `Bauordnung.EinfriedungPhotovoltaikMonoton`. Die Antworten gelten im Modell (siehe Dateikopf des
Moduls und der Querschnitte der Länder). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BauenZaunPv

open Grundlagen Grundlagen.Bauen Bauordnung

/-- **Frage:** Ich plane in Oberösterreich eine gemauerte Einfriedung gegen den Nachbarn (Bauland, Abstandsflächen
    eingehalten). Darf ich sie ohne Anzeige mit 1,51 m statt mit 1,50 m bauen?
    **Antwort:** Nein, im Modell ist die Mauer bis 1,50 m frei und über 1,50 m anzeigepflichtig; die niedrigere ist
    nie strenger behandelt als die höhere (`EinfriedungPhotovoltaikMonoton.einfriedung_niedriger_nie_strenger`). -/
theorem zaun_ooe_mauer :
    OoeBauO.verfahren (.einfriedung 150 30 true) Lage.hausgarten = some .frei ∧
    OoeBauO.verfahren (.einfriedung 151 30 true) Lage.hausgarten = some .anzeige := by
  decide

/-- **Frage:** Eine Photovoltaikanlage mit 16 kW auf dem Dach in Wien (keine Schutzzone, keine elektrizitätsrechtliche
    Pflicht): Brauche ich eine Baubewilligung, wenn 15 kW noch frei wären?
    **Antwort:** Ja, im Modell sind bis 15 kW baurechtlich frei, darüber ist die Anlage baubewilligungspflichtig
    (§ 60 Abs 1 lit j BO für Wien nach dem Querschnitt `WrBO`). -/
theorem pv_wien_16kw :
    WrBO.verfahren (.photovoltaik ⟨kilowatt 15, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    WrBO.verfahren (.photovoltaik ⟨kilowatt 15 + 1, true, 100, true⟩) Lage.hausgarten = some .bewilligung := by
  decide

/-- **Frage:** In der Steiermark sind meine Abstandsflächen nicht eingehalten. Sagt das Modell, dass mein 1,50 m hoher
    Zaun dann milder behandelt wird als ein 1,51 m hoher?
    **Antwort:** Offen im Modell: Für 1,51 m kennt es das vereinfachte Verfahren, für 1,50 m ohne eingehaltene
    Abstandsflächen keine Antwort (`none`). Das ist eine Lücke des Modells, kein Satz des Gesetzes
    (`EinfriedungPhotovoltaikMonoton.abstandsflaechen_voraussetzung_zaun_pv`). -/
theorem zaun_stmk_abstandsflaechen_offen :
    StmkBauG.verfahren (.einfriedung 150 30 false)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
  decide

end AustrianLawLean.Fragen.BauenZaunPv

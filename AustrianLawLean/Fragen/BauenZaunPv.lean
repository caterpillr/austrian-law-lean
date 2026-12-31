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
    **Antwort:** Nein, im Modell (Sockel 30 cm, gewöhnlicher Hausgarten) ist die 1,50 m hohe Mauer frei und die 1,51 m
    hohe anzeigepflichtig; allgemein ist die niedrigere nie strenger behandelt als die höhere
    (`EinfriedungPhotovoltaikMonoton.einfriedung_niedriger_nie_strenger`). -/
theorem zaun_ooe_mauer :
    OoeBauO.verfahren (.einfriedung 150 30 true) Lage.hausgarten = some .frei ∧
    OoeBauO.verfahren (.einfriedung 151 30 true) Lage.hausgarten = some .anzeige := by
  decide

/-- **Frage:** Eine dachparallele Photovoltaikanlage mit 16 kW (Höhe 1 m) in Wien (gewöhnlicher Hausgarten: keine
    Schutzzone, keine elektrizitätsrechtliche Pflicht und keine Pflicht nach den übrigen Fachrechten des § 60 Abs 1
    lit j Z 3 sublit bb BO für Wien): Brauche ich eine Baubewilligung, wenn 15 kW noch frei wären?
    **Antwort:** Bis 31. Dezember 2026 ja: 15 kW sind baurechtlich frei, 16 kW brauchen eine Baubewilligung (§ 60 Abs 1 lit j
    BO für Wien). Ab 1. Jänner 2027 in der Regel nein: Anlagen auf Gebäuden sind dann nach Bundesrecht ohne Genehmigung und
    Anzeige frei, auch wenn das Landesrecht eine verlangt (§ 13 Abs 4 und Anhang 1 Z 7 lit c EABG), außer bei Denkmalschutz,
    mehr als 100 m² in einer Flugplatz-Sicherheitszone, einem Gebäude vor allem zur Stromerzeugung, erheblichen Folgen für
    Mensch und Umwelt oder einem vor 2027 eingeleiteten Genehmigungsverfahren. Die Anlage muss sicher sein, dem Stand der
    Technik entsprechen und, wo nötig, vom Fachbetrieb kommen, sonst ist sie anzuzeigen. -/
theorem pv_wien_16kw :
    WrBO.verfahren (.photovoltaik ⟨kilowatt 15, true, 100, true⟩) Lage.hausgarten = some .frei ∧
    WrBO.verfahren (.photovoltaik ⟨kilowatt 16, true, 100, true⟩) Lage.hausgarten = some .bewilligung ∧
    Bauordnung.verfahrenAm ⟨2027, 1, 1⟩ .wien (.photovoltaik ⟨kilowatt 16, true, 100, true⟩) Lage.hausgarten = none ∧
    EABG.Verfahren.verfahren EABG.Verfahren.hausdach = .frei := by
  decide +kernel

/-- **Frage:** In der Steiermark sind meine Abstandsflächen nicht eingehalten. Sagt das Modell, dass mein 1,50 m hoher
    Zaun (Sockel 30 cm, Leichtbauweise) dann milder behandelt wird als ein 1,51 m hoher?
    **Antwort:** Offen im Modell: Für 1,51 m kennt es das vereinfachte Verfahren, für 1,50 m ohne eingehaltene
    Abstandsflächen keine Antwort (`none`). Das ist eine Lücke des Modells, kein Satz des Gesetzes
    (`EinfriedungPhotovoltaikMonoton.abstandsflaechen_voraussetzung_zaun_pv`). -/
theorem zaun_stmk_abstandsflaechen_offen :
    StmkBauG.verfahren (.einfriedung 151 30 false)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = some .bewilligungVereinfacht ∧
    StmkBauG.verfahren (.einfriedung 150 30 false)
        { Lage.hausgarten with abstandsflaechenEingehalten := false } = none := by
  decide

end AustrianLawLean.Fragen.BauenZaunPv

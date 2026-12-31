import AustrianLawLean.SbgLTWO.Stimmzettel

/-!
# Fragen: Ablauf der Salzburger Landtagswahl

Beispielfragen an die Module von `SbgLTWO` zum Wählerverzeichnis, zur Wahlkarte, zu den Wahlvorschlägen und zum Stimmzettel.
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagswahlSalzburg

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgLTWO.Verzeichnis
open AustrianLawLean.SbgLTWO.Wahlkarte
open AustrianLawLean.SbgLTWO.Vorschlag
open AustrianLawLean.SbgLTWO.Stimmzettel

/-! ## Wählerverzeichnis -/

/-- **Frage:** Für eine Salzburger Landtagswahl ist der 1. März 2027 Stichtag. Kann jemand, der im Land Salzburg wohnt, am 7. April 2027 noch mit einem
Berichtigungsantrag verlangen, ins Wählerverzeichnis aufgenommen zu werden?
    **Antwort:** Nein. Die Einsicht endet am 36. Tag nach dem Stichtag, hier am 6. April; danach ist der Antrag unzulässig
(§§ 25 und 28 LTWO 1998). Für Wahlberechtigte im Ausland gelten eigene Regeln (§§ 22a Abs 6 und 30 Abs 4). -/
theorem frage_sbg_verzeichnis_nach_einsicht :
    antragsfolge ⟨2027, 3, 1⟩ { musterBerichtigung with eingelangt := ⟨2027, 4, 7⟩ } = .unzulaessig := by
  decide +kernel

/-- **Frage:** Eine Salzburgerin ist am 1. März 2017 ins Ausland gezogen. Kann sie am 2. März 2027 noch in die
Wählerevidenz für Auslandssalzburger eingetragen werden?
    **Antwort:** Nein, die zehn Jahre sind vorbei (§ 22a Abs 3 LTWO 1998). Am 1. März 2027 ging es noch, wenn die übrigen
Voraussetzungen vorlagen, auch ein schriftlicher Antrag. -/
theorem frage_sbg_ausland_zehn_jahre :
    einzutragen { musterAntrag with antrag := ⟨2027, 3, 2⟩ } = some false ∧ einzutragen musterAntrag = some true := by
  decide +kernel

/-- **Frage:** Ihnen wurde die Entscheidung über Ihren Berichtigungsantrag zum Salzburger Wählerverzeichnis am Freitag,
9. April 2027, zugestellt. Ist die Beschwerde am Montag, 12. April, noch rechtzeitig?
    **Antwort:** Nein. Sie haben nur zwei Tage ab Zustellung, der letzte Tag ist hier Sonntag, 11. April; Sonn- und Feiertage
verlängern die Frist nicht (§§ 31 Abs 1 und 110 Abs 1 LTWO 1998). Die Beschwerde ist schriftlich bei der Gemeinde
einzubringen. -/
theorem frage_sbg_beschwerde_zwei_tage :
    beschwerdeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 4, 12⟩ = some false ∧
    beschwerdeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 4, 11⟩ = some true := by decide +kernel

/-! ## Wahlkarte und Briefwahl -/

/-- **Frage:** Kann man die Wahlkarte für die Salzburger Landtagswahl per Telefon bestellen?
    **Antwort:** Nein. Der Antrag ist schriftlich oder mündlich zu stellen, telefonisch geht es nicht (§ 35 Abs 1 LTWO 1998). -/
theorem frage_sbg_wahlkarte_telefon :
    antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with form := .telefonisch } = .nein := by decide +kernel

/-- **Frage:** Die Wahlkarte für die Salzburger Landtagswahl ist verloren gegangen. Bekommt man eine zweite?
    **Antwort:** Nein. Für abhanden gekommene Wahlkarten werden keine Ersatzkarten ausgestellt (§ 35 LTWO 1998). -/
theorem frage_sbg_wahlkarte_verloren :
    duplikatMoeglich ⟨2027, 4, 11⟩ { musterKarte with abhanden := true } = some false := by decide +kernel

/-- **Frage:** Bei der Briefwahl in Salzburg im April 2027 liegt der Stimmzettel lose in der Wahlkarte, und das Wahlkuvert
darin ist leer. Zählt die Stimme?
    **Antwort:** Nein, in der Regel nicht: Ein leeres Wahlkuvert ist eine ungültige Stimme, und in die Urne kommen nur die
Wahlkuverts (§§ 74 Abs 2 und 77 Abs 6 LTWO 1998). Die Wahlkarte ist seit 1. Jänner 2027 deswegen nicht mehr nichtig
(§ 54a Abs 4). Legen Sie den Stimmzettel also in das Kuvert. -/
theorem frage_sbg_briefwahl_loser_stimmzettel :
    briefwahl ⟨2027, 4, 11⟩ { musterSendung with loserStimmzettel := true } = some false ∧
    briefwahl ⟨2026, 4, 12⟩ { musterSendung with loserStimmzettel := true } = some true ∧
    kuvert ⟨2027, 4, 11⟩ true true false = .ungueltigeStimme := by decide +kernel

/-- **Frage:** Müssen Sie bei der Salzburger Briefwahl 2027 das Wahlkuvert zukleben?
    **Antwort:** Nein, kleben Sie es nicht zu: Auf der Lasche steht „Bitte dieses Kuvert nicht zukleben!“ (§ 58 Abs 1 LTWO
1998). Verschließen sollen Sie es trotzdem, also ohne Klebstoff, etwa mit eingesteckter Lasche (§ 54a Abs 2). Die Wahlkarte
dagegen müssen Sie zukleben, sonst ist Ihre Stimme nichtig (§ 54a Abs 4 Z 2). -/
theorem frage_sbg_kuvert_offen_wahlkarte_zu :
    briefwahl ⟨2027, 4, 11⟩ musterSendung = some false ∧
    briefwahl ⟨2027, 4, 11⟩ { musterSendung with zugeklebt := false } = some true := by decide +kernel

/-- **Frage:** Eine Wählerin in Salzburg vergisst bei der Briefwahl 2027 die eidesstattliche Erklärung zu unterschreiben.
Zählt ihre Stimme?
    **Antwort:** Nein, die Stimmabgabe ist nichtig (§ 54a Abs 4 LTWO 1998). -/
theorem frage_sbg_briefwahl_ohne_erklaerung :
    briefwahl ⟨2027, 4, 11⟩ { musterSendung with erklaerung := false } = true := by decide +kernel

/-! ## Wahlvorschläge -/

/-- **Frage:** Eine neue Partei hat insgesamt 100 Unterstützer im Pongau. Reicht das in Salzburg 2027 für einen Wahlvorschlag im Wahlkreis
Lungau/Pongau?
    **Antwort:** Nein. Ab 2027 braucht es dort 120 Unterstützer oder die Unterschrift von drei Mitgliedern des Landtages
(§ 38 Abs 2 LTWO 1998). Die 120 gelten für Pongau und Lungau zusammen; 2026 reichten im Pongau insgesamt 100. -/
theorem frage_sbg_unterstuetzer_pongau :
    genuegendUnterschriften ⟨2027, 2, 1⟩ .stJohann 0 100 = some false ∧
    genuegendUnterschriften ⟨2026, 2, 1⟩ .stJohann 0 100 = some true := by decide +kernel

/-- **Frage:** Eine Partei bringt ihren Salzburger Wahlvorschlag rechtzeitig mit genug Unterschriften ein, zahlt aber den
Beitrag von 100 Euro nicht. Gilt er als eingebracht?
    **Antwort:** Nein, wenn das vor der Veröffentlichung der Wahlvorschläge auffällt (§§ 38 Abs 7 und 44 Abs 1 LTWO 1998). -/
theorem frage_sbg_ohne_beitrag :
    eingebracht ⟨2027, 4, 11⟩ { musterVorschlag with beitragErlegt := false } = some false := by decide +kernel

/-! ## Stimmzettel -/

/-- **Frage:** Auf dem Salzburger Stimmzettel sind zwei Parteien angekreuzt. Zählt die Stimme?
    **Antwort:** Nein, der Stimmzettel ist ungültig (§ 74 Abs 1 Z 4 LTWO 1998). -/
theorem frage_sbg_zwei_parteien :
    bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [2, 3] } = .ungueltig [.mehrereParteien] := by decide +kernel

/-- **Frage:** Jemand in Salzburg kreuzt keine Partei an, sondern nur eine Person auf deren Parteiliste. Zählt die Stimme?
    **Antwort:** Ja, sie zählt für die Partei dieser Person (§§ 71 und 74 Abs 1 LTWO 1998). -/
theorem frage_sbg_nur_bewerber :
    bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [], bewerber := .passend 4 } = .gueltig 4 := by decide +kernel

/-- **Frage:** Auf dem Salzburger Stimmzettel ist Partei 2 angekreuzt und eine Vorzugsstimme für jemanden von Partei 3
vergeben. Zählt die Vorzugsstimme?
    **Antwort:** Nein; sie gilt als nicht beigesetzt, die Stimme für Partei 2 bleibt (§ 72 Abs 5 LTWO 1998). -/
theorem frage_sbg_vorzug_fremde_partei : vorzug 2 [⟨7, 3⟩] = none ∧
    bewertung ⟨2027, 4, 11⟩ { musterZettel with parteien := [2], bewerber := .keines } = .gueltig 2 := by decide +kernel

/-- **Frage:** Jemand wählt 2027 in Salzburg im Wahllokal und schreibt etwas auf das Wahlkuvert. Zählt die Stimme darin noch?
    **Antwort:** Nein, ein beschriftetes Kuvert zählt als ungültiger Stimmzettel (§ 74 Abs 2 LTWO 1998 in der ab 2027
geltenden Fassung; der vorgedruckte Aufdruck zählt nicht). Bis 2026 nannte diese Bestimmung nur das leere Kuvert; bei der
Briefwahl war das beschriftete Kuvert auch damals schon nichtig (§ 54a Abs 4). -/
theorem frage_sbg_kuvert_beschriftet :
    kuvert ⟨2027, 3, 1⟩ false false true = .ungueltigeStimme ∧ kuvert ⟨2026, 3, 1⟩ false false true = .nachStimmzetteln ∧
    kuvert ⟨2026, 3, 1⟩ true false true = .briefwahlNichtig := by
  decide +kernel

/-! ## Nach der Wahl -/

/-- **Frage:** Die Landeswahlbehörde verlautbart das Ergebnis der Salzburger Landtagswahl am 12. April 2027. Kann die Partei
am 20. April noch Einspruch gegen die Zahlen erheben?
    **Antwort:** Nein, die Frist ist eine Woche (§ 96 Abs 1 LTWO 1998). -/
theorem frage_sbg_einspruch_verspaetet :
    einspruch { musterEinspruch with eingelangt := ⟨2027, 4, 20⟩ } = .unzulaessig := by decide +kernel

end AustrianLawLean.Fragen.LandtagswahlSalzburg

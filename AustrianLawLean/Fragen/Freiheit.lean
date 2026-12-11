import AustrianLawLean.PersFrBVG.Katalog
import AustrianLawLean.PersFrBVG.Festnahme
import AustrianLawLean.PersFrBVG.Genugtuung
import AustrianLawLean.GRBG.Beschwerde
import AustrianLawLean.AHG.Haftung

/-!
# Fragen: Freiheit der Person (Festnahme, Haft, Genugtuung, Grundrechtsbeschwerde)

Beispielfragen an die Module von AP 193 (Lauf A): `PersFrBVG/Katalog.lean`, `PersFrBVG/Festnahme.lean`, `PersFrBVG/Genugtuung.lean`, `GRBG/Beschwerde.lean`, `EMRK/Freiheit.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Freiheit

/-! ## Polizeikontrolle, Festhalten und Vorführung -/

/-- **Frage:** Die Polizei hält mich bei einer Kontrolle fest und nimmt mich mit auf die Wache. Ist das zulässig? Brauchen die Beamten einen Befehl eines Richters?
    **Antwort:** Offen, es hängt an einem Grund aus dem geschlossenen Katalog des Art 2 Abs 1 PersFrBVG und an seinen Voraussetzungen: Fällt der Entzug unter keinen Grund, ist er nie zulässig (Art 1 Abs 2). Wird er nur einem Grund zugeordnet (etwa der Beendigung eines Angriffs, Z 2 lit a), ist das Ergebnis `offen`, bis auch Voraussetzungen, gesetzliche Weise und
    Verhältnismäßigkeit geklärt sind. Einen richterlichen Befehl braucht die Festnahme nach Art 4 Abs 1 und 2 nur bei Z 2 lit b und c (Entziehen, Tatverhinderung), und auch dort nicht bei Gefahr im Verzug; bei Z 2 lit a nie. Fehlt der Befehl bei lit b feststehend und liegt Gefahr im Verzug feststehend nicht vor, ist die Festnahme unzulässig; ist
    Gefahr im Verzug offen, bleibt es offen. -/
theorem frage_polizei_festhalten :
    PersFrBVG.Katalog.pruefeEntzug { zuordnung := .keinGrund } = .unzulaessig .grund ∧
    PersFrBVG.Katalog.pruefeEntzug { zuordnung := .grund .beendigungDesAngriffs } = .offen .vertragsschuld ∧
    PersFrBVG.Festnahme.pruefeBefehl { grund := .beendigungDesAngriffs } = .ohneBefehlZulaessig ∧
    PersFrBVG.Festnahme.pruefeBefehl { grund := .verfahrensentziehung } = .offen ∧
    PersFrBVG.Festnahme.pruefeBefehl { grund := .verfahrensentziehung, gefahrImVerzug := .nein } = .fehlt := by
  decide

/-! ## Festnahme auf frischer Tat bei einer Verwaltungsübertretung -/

/-- **Frage:** Ich wurde bei einer Verwaltungsübertretung auf frischer Tat betreten und festgenommen, damit ich der Behörde vorgeführt werde. Darf ich dafür 30 Stunden angehalten werden?
    **Antwort:** Nein: Wer aus dem Grund des Art 2 Abs 1 Z 3 PersFrBVG festgenommen ist, „darf keinesfalls länger als 24 Stunden angehalten werden“ (Art 4 Abs 5); genau 24 Stunden sind noch zulässig, 24 Stunden und eine Minute nicht (VfGH B260/96: „maximale Anhaltedauer von 24 Stunden“). Die 48 Stunden des Art 4 Abs 2 (Übergabe an das Gericht) betreffen
    die Gründe der Z 2 und gelten hier nicht. Ob die Festnahme überhaupt zulässig war (Z 3: nur, wenn sie zur Sicherung der Strafverfolgung oder zur Verhinderung weiteren gleichartigen Handelns erforderlich ist), ist eine eigene Wertung (`PersFrBVG.Katalog`). -/
theorem frage_verwaltungsuebertretung_24_stunden :
    let b := PersFrBVG.Festnahme.Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0
    PersFrBVG.Festnahme.anhaltungVerwaltungsuebertretung.haelt b (.um ⟨2026, 12, 12⟩ 10 0) = true ∧
    PersFrBVG.Festnahme.anhaltungVerwaltungsuebertretung.haelt b (.um ⟨2026, 12, 12⟩ 10 1) = false ∧
    PersFrBVG.Festnahme.anhaltungVerwaltungsuebertretung.haelt b (.um ⟨2026, 12, 12⟩ 16 0) = false ∧
    PersFrBVG.Festnahme.uebergabeGericht.haelt b (.um ⟨2026, 12, 12⟩ 16 0) = true := by
  decide

/-! ## Rechtswidrige Festnahme und Genugtuung -/

/-- **Frage:** Ich wurde rechtswidrig festgenommen. Bekomme ich Schadenersatz, auch wenn die Beamtin nicht schuldhaft gehandelt hat? Auch für den Ärger, nicht nur für Geldschäden?
    **Antwort:** Ja, wenn die Rechtswidrigkeit feststeht: Art 7 PersFrBVG gibt „Anspruch auf volle Genugtuung einschließlich des Ersatzes nicht vermögensrechtlichen Schadens“. Der Anspruch hängt nicht vom Verschulden ab, anders als § 1 Abs 1 AHG (OGH RS0037896 und RS0050017 sagen das zu Art 5 Abs 5 EMRK, im Amtshaftungsverfahren geltend zu machen; das Modell
    überträgt es auf Art 7, siehe die Spannung in `PersFrBVG.Genugtuung`). Ist die Rechtswidrigkeit noch offen, ist auch der Anspruch offen. Die Höhe rechnet das Modell nicht (Dauer und Intensität, RS0022442). -/
theorem frage_rechtswidrige_festnahme :
    PersFrBVG.Genugtuung.pruefe { rechtswidrig := .ja } = .anspruch PersFrBVG.Genugtuung.vollerUmfang ∧
    PersFrBVG.Genugtuung.vollerUmfang.nichtVermoegen = true ∧
    PersFrBVG.Genugtuung.pruefe { } = .offen ∧
    AHG.Haftung.pruefe { vollziehung := true, rechtswidrig := true, verschulden := .keines, schadenCent := 100000, abwendbarCent := 0,
                         rechtsmittelErgriffen := true } = .keinVerschulden := by
  decide

/-- **Frage:** Ich war in Untersuchungshaft und wurde freigesprochen. Bekomme ich dafür Genugtuung nach Art 7 PersFrBVG?
    **Antwort:** Nein, wenn die Haft zunächst gesetzmäßig war und sich nur nachträglich als ungerechtfertigt herausstellt: Nach dem VfGH (G235/2015) ergibt sich weder aus Art 5 Abs 5 EMRK noch aus Art 7 PersFrBVG ein Anspruch auf Entschädigung nach einem Freispruch für eine zunächst gesetzmäßige Untersuchungshaft. Ein Anspruch nach dem Strafrechtlichen
    Entschädigungsgesetz ist davon getrennt und hier nicht modelliert. War die Haft schon rechtswidrig (etwa ohne Haftgrund), bleibt der Anspruch aus Art 7 (vorige Frage). -/
theorem frage_freispruch_nach_uhaft :
    PersFrBVG.Genugtuung.pruefe { rechtswidrig := .nein, nurNachtraeglichUngerechtfertigt := true } = .keinAnspruch .nurNachtraeglichUngerechtfertigt ∧
    PersFrBVG.Genugtuung.pruefe { rechtswidrig := .ja } = .anspruch PersFrBVG.Genugtuung.vollerUmfang := by
  decide

/-! ## Schulden und Haft -/

/-- **Frage:** Darf man mich einsperren, weil ich meine Schulden nicht bezahlen kann?
    **Antwort:** Nein, nicht allein deshalb: Art 2 Abs 2 PersFrBVG und Art 1 des 4. Zusatzprotokolls zur EMRK verbieten die Freiheitsentziehung „allein deshalb“, weil jemand eine vertragliche Verpflichtung nicht erfüllen kann; das gilt auch, wenn der Aufrufer die Maßnahme auf Z 4 (Erzwingung einer gesetzlichen Verpflichtung) stützen will. Eine Beugehaft zur
    Erzwingung einer gesetzlichen Verpflichtung nach Z 4 bleibt ein möglicher Grund, wenn alle Stufen erfüllt sind. -/
theorem frage_schuldhaft :
    PersFrBVG.Katalog.pruefeEntzug { zuordnung := .grund .erzwingung, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                                     alleinWegenVertragsschuld := .ja } = .unzulaessig .vertragsschuld ∧
    PersFrBVG.Katalog.pruefeEntzug { zuordnung := .grund .erzwingung, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
                                     alleinWegenVertragsschuld := .nein } = .zulaessig := by
  decide

/-! ## Grundrechtsbeschwerde -/

/-- **Frage:** Das Gericht hat meine Haft verlängert, ich habe es am 10. Dezember 2026 erfahren. Bis wann kann ich eine Grundrechtsbeschwerde an den OGH erheben, und was passiert, wenn mein Verteidiger sie nicht unterschreibt?
    **Antwort:** Offen, ob die Beschwerde begründet ist (das hängt an der Verletzung nach § 2 GRBG); formell: Die Frist des § 4 Abs 1 GRBG beträgt 14 Tage ab der Kenntnis, endet also am 24. Dezember 2026. Nach der StPO (§ 84 Abs 1 Z 5, nach § 10 GRBG sinngemäß) ist der 24. Dezember kein freier Tag (anders als nach § 33 Abs 2 AVG): Das Modell lässt die Frist
    am 24. Dezember enden, nicht am 28. Dezember; wer nach dem AVG-Kalender rechnet, versäumt sie. Angenommen, die Entscheidung ist genau bezeichnet und der Tag angeführt (§ 3 Abs 1): Fehlt nur die Unterschrift eines Verteidigers, wird die Beschwerde nicht zurückgewiesen, sondern zur Behebung binnen einer Woche zurückgestellt (§ 3 Abs 2). -/
theorem frage_grundrechtsbeschwerde_frist :
    GRBG.Beschwerde.fristEnde (AVG.Fristen.tagNr 2026 12 10) none = AVG.Fristen.tagNr 2026 12 24 ∧
    GRBG.Beschwerde.fristGewahrt (AVG.Fristen.tagNr 2026 12 10) none (AVG.Fristen.tagNr 2026 12 24) = true ∧
    GRBG.Beschwerde.fristGewahrt (AVG.Fristen.tagNr 2026 12 10) none (AVG.Fristen.tagNr 2026 12 25) = false ∧
    GRBG.Beschwerde.pruefeZulaessigkeit { strafgerichtlich := true, freiheitsentziehung := .ja, instanzenzugErschoepft := true,
                                          kenntnis := AVG.Fristen.tagNr 2026 12 10, einbringung := AVG.Fristen.tagNr 2026 12 24,
                                          verteidigerUnterschrift := false, entscheidungBezeichnet := true, tagAngefuehrt := true } = .verbesserungsauftrag := by
  decide

end AustrianLawLean.Fragen.Freiheit

import AustrianLawLean.StGG.Hausrecht
import AustrianLawLean.StGG.Geheimnis
import AustrianLawLean.StPO.Durchsuchung
import AustrianLawLean.StPO.Sicherstellung
import AustrianLawLean.StPO.Ueberwachung
import AustrianLawLean.DSG.Beschraenkung

/-!
# Fragen: Wohnung, Handy und Geheimnis (Hausrecht, Brief- und Fernmeldegeheimnis, Datenschutzgrundrecht)

Beispielfragen an die Module von AP 195 (Lauf A): `StGG/Hausrecht.lean`, `StGG/Geheimnis.lean`, `StPO/Durchsuchung.lean`, `StPO/Sicherstellung.lean`, `StPO/Ueberwachung.lean`, `DSG/Beschraenkung.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); sie beginnen mit Ja, Nein oder Offen und sind Lean-Sätze, die bei jedem Bau geprüft werden. Siehe auch Fall 7.17 (`Faelle/HausdurchsuchungMitHandy.lean`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnungUndGeheimnis

/-! ## Polizei vor der Wohnungstür -/

/-- **Frage:** Die Polizei steht vor meiner Wohnungstür und will hinein, um nach Beweisen zu suchen. Sie zeigt keinen Befehl und keine Anordnung. Darf sie die Wohnung trotzdem durchsuchen?
    **Antwort:** Nein, nicht ohne Weiteres: Nach § 1 HausrechtsG darf eine Hausdurchsuchung „in der Regel nur kraft eines mit Gründen versehenen richterlichen Befehles“ unternommen werden, nach § 120 Abs 1 StPO ist sie von der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen. Ohne Anordnung und ohne Gefahr im Verzug ist die Durchsuchung unzulässig, auch wenn die bestimmten Tatsachen offen sind. Besteht Gefahr im Verzug (`ja`), darf die Kriminalpolizei „vorläufig ohne Anordnung und Bewilligung“ durchsuchen; das Hausrechtsgesetz verlangt dann eine schriftliche Ermächtigung (§ 2 Satz 2, nach der Lesart des Modells eine Voraussetzung): ohne sie ist die Durchsuchung nach dem Hausrechtsgesetz unzulässig. Ob Gefahr im Verzug besteht, ist eine Wertung; ist sie offen, ist das Ergebnis offen, nie „zulässig“. Das bloße Betreten der Wohnung ohne Durchsuchung ist keine Hausdurchsuchung (VfGH G72/2019), unterliegt aber Art 8 EMRK. -/
theorem frage_polizei_wohnungstuer :
    StPO.Durchsuchung.pruefe { ort := .hausrechtGeschuetzt, tatsachen := .offen, gefahrImVerzug := .nein } = .unzulaessig .keineAnordnungKeineGefahr ∧
    StPO.Durchsuchung.pruefe { ort := .hausrechtGeschuetzt, tatsachen := .ja, gefahrImVerzug := .ja } = .zulaessig .gefahrImVerzug ∧
    StPO.Durchsuchung.pruefe { ort := .hausrechtGeschuetzt, tatsachen := .ja, gefahrImVerzug := .offen } = .offen ∧
    StGG.Hausrecht.pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsbehoerde,
                            gefahrAmVerzug := .ja, ermaechtigt := .ja } = .ohneBefehlZulaessig .gefahrAmVerzug ∧
    StGG.Hausrecht.pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .sicherheitsbehoerde,
                            gefahrAmVerzug := .ja, ermaechtigt := .nein } = .fehlt ∧
    StGG.Hausrecht.pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .nein } = .nichtGeregelt := by
  decide

/-! ## Das Hausrecht im Geschäftslokal -/

/-- **Frage:** Gilt das Hausrecht des Art 9 StGG, also der Schutz vor Durchsuchung ohne richterlichen Befehl, auch für mein Geschäftslokal?
    **Antwort:** Offen. Der Wortlaut des § 1 HausrechtsG nennt „der Wohnung oder sonstiger zum Hauswesen gehörigen Räumlichkeiten“, von Geschäftsräumen steht dort nichts. Der VfGH hat zu § 12 WettbG (B619/12 ua) ausgesprochen, dass diese Bestimmung verfassungskonform eine Hausdurchsuchung nur auf Grund eines richterlichen Befehls zulässt, und von „strengen Anforderungen“ an Eingriffe in das verfassungsgesetzlich geschützte Hausrecht gesprochen; ausdrücklich ausgesprochen, dass Art 9 StGG Geschäftsräume schützt, hat er dort nicht. Das Modell entscheidet es deshalb nicht: Bei einem Geschäftsraum bleibt das Ergebnis offen, auch mit begründetem Befehl; bei der Wohnung genügt ein begründeter Befehl. -/
theorem frage_geschaeftslokal :
    StGG.Hausrecht.pruefe { raum := .geschaeftsraum, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .richter, begruendet := .ja } = .offen ∧
    StGG.Hausrecht.pruefe { raum := .wohnung, zweck := .strafgerichtspflege, durchsuchung := .ja, anordnung := .richter, begruendet := .ja } = .mitBefehl := by
  decide

/-! ## Mein Chef und meine E-Mails -/

/-- **Frage:** Darf mein Chef meine E-Mails lesen, die ich über den Firmenaccount schreibe?
    **Antwort:** Offen. Art 10a StGG schützt das Fernmeldegeheimnis, doch er sagt nicht, wer eingreift. Nach der Rechtsprechung (OGH RS0116695) ist die Kontrolle durch den Arbeitgeber ein Konflikt von Grundrechten mit Drittwirkung, der eine umfassende Interessenabwägung verlangt: Kontrolle „an sich“ verletze kein Persönlichkeitsgut, aber der Dienstgeber müsse Eingriffe „auf die schonendste noch zielführende Art“ vornehmen. Das Modell entscheidet diese Abwägung nicht (Akteur Privater: Ergebnis `offen`); bei einem Staatsorgan ohne richterlichen Befehl wäre dagegen das Fernmeldegeheimnis verletzt. Was Datenschutzgrundverordnung, Betriebsvereinbarung und Zustimmung des Betriebsrats (§ 96 ArbVG) dazu sagen, ist hier nicht entschieden. -/
theorem frage_chef_emails :
    StGG.Geheimnis.pruefe { akteur := .privater, daten := .nachrichtInhalt } = .offen ∧
    StGG.Geheimnis.pruefe { akteur := .staat, daten := .nachrichtInhalt } = .verletzt := by
  decide

/-! ## Das Handy bei der Polizei -/

/-- **Frage:** Darf die Polizei mein Handy beschlagnahmen, ohne dass ein Gericht zugestimmt hat?
    **Antwort:** Nein, grundsätzlich nicht: Die Beschlagnahme von Datenträgern und Daten ist nach § 115f Abs 2 StPO „durch die Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen“; das gilt für Strafverfahren, die ab dem 1. Jänner 2025 beginnen, und für ab diesem Tag angeordnete Beschlagnahmen (§ 516 Abs 13 StPO). Ohne Bewilligung darf die Kriminalpolizei das Handy nur bei Gefahr im Verzug in einem der drei Fälle des § 115f Abs 4 von sich aus sichern (etwa weil sonst der Verlust der Daten zu befürchten wäre); dann darf sie vorläufig auch in die Daten schauen und muss das protokollieren. So verstehen es die Gesetzesmaterialien; der Satz „In diesem Fall“ ließe sich auch enger lesen. Für davor angeordnete Sicherstellungen galt die alte Fassung (Anordnung der Staatsanwaltschaft genügte); der VfGH hat sie wegen der fehlenden richterlichen Kontrolle aufgehoben (G352/2021, Aufhebung mit Ablauf des 31. Dezember 2024). Ob Art 10a StGG auch auf dem Handy gespeicherte Nachrichten schützt, ist offen (Modell: `offen`, auch mit Befehl); Art 8 EMRK und § 1 Abs 2 DSG gelten jedenfalls. -/
theorem frage_handy_beschlagnahme :
    StPO.Sicherstellung.pruefeDaten { angeordnet := true, erforderlich := .ja, tatsachen := .ja } = .unzulaessig .keineBewilligungKeineGefahr ∧
    StPO.Sicherstellung.pruefeDaten { angeordnet := true, bewilligt := true, erforderlich := .ja, tatsachen := .ja } = .zulaessig .angeordnet ∧
    StPO.Sicherstellung.pruefeDaten { erforderlich := .ja, tatsachen := .ja, gefahrFall := some .verlustZuBefuerchten,
                                      gefahrImVerzug := .ja, fallGegeben := .ja } = .zulaessig .vonSichAus ∧
    StPO.Sicherstellung.einsichtVorlaeufig { erforderlich := .ja, tatsachen := .ja, gefahrFall := some .verlustZuBefuerchten,
                                              gefahrImVerzug := .ja, fallGegeben := .ja } = .ja ∧
    StPO.Sicherstellung.rechtslage ⟨2024, 12, 15⟩ ⟨2024, 12, 31⟩ = .alt ∧
    StPO.Sicherstellung.rechtslage ⟨2024, 12, 15⟩ ⟨2025, 1, 1⟩ = .neu ∧
    StPO.Sicherstellung.kontrolle .alt .datentraeger = .nurStaatsanwaltschaft ∧
    StGG.Geheimnis.pruefe { akteur := .staat, daten := .gespeicherteNachricht, richterlicherBefehl := true, gesetzlicheGrundlage := .ja } = .offen := by
  decide

/-! ## Verkehrsdaten beim Anbieter -/

/-- **Frage:** Darf die Polizei von meinem Telefonanbieter ohne Richter erfahren, wer wann mit wem telefoniert hat (Verkehrsdaten)?
    **Antwort:** Nein: Zwar schützt Art 10a StGG nach der Rechtsprechung nur den Inhalt der Nachrichten und nicht die Verkehrsdaten (VfGH B1031/11, G223/2016; das Modell sagt hier „nicht betroffen“, nicht „erlaubt“), doch verlangt die StPO für die Auskunft über Daten einer Nachrichtenübermittlung eine Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung (§ 135 Abs 2, § 137 Abs 1 StPO); ohne Bewilligung ist sie unzulässig. Die Voraussetzungen des § 135 Abs 2 im Einzelnen (etwa Zustimmung des Inhabers oder Strafdrohung) sind nicht modelliert. Die Ermittlung greift außerdem in das Datenschutzgrundrecht ein (§ 1 Abs 1 DSG iVm Art 8 EMRK). Bloße Stammdaten (Name, Anschrift) darf dagegen schon die Kriminalpolizei auf Ersuchen abfragen (§ 135 Abs 1a erster Fall, § 137 Abs 1 StPO). -/
theorem frage_verkehrsdaten :
    StGG.Geheimnis.pruefe { akteur := .staat, daten := .verkehrsdaten } = .nichtBetroffen ∧
    StPO.Ueberwachung.pruefe { massnahme := .verkehrsdatenAuskunft, angeordnet := true, erforderlich := .ja } = .unzulaessig .formFehlt ∧
    StPO.Ueberwachung.pruefe { massnahme := .verkehrsdatenAuskunft, angeordnet := true, bewilligt := true, erforderlich := .ja } = .zulaessig ∧
    StPO.Ueberwachung.pruefe { massnahme := .stammdatenAuskunft, ersuchen := true, erforderlich := .ja } = .zulaessig := by
  decide

end AustrianLawLean.Fragen.WohnungUndGeheimnis

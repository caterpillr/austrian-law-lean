import AustrianLawLean.StPO.Sicherstellung
import AustrianLawLean.DSG.Beschraenkung
import AustrianLawLean.EMRK.Eingriff

/-!
# Praxisfall 24: Sicherstellung eines Mobiltelefons im Ermittlungsverfahren (§ 110 Abs 1 Z 1 StPO, § 1 Abs 2 DSG, Art 8 EMRK)

Der VfGH hebt auf Antrag eines Beschuldigten (Parteiantrag aus Anlass einer Beschwerde gegen einen Beschluss über einen Einspruch wegen Rechtsverletzung) die Bestimmungen der StPO über die Sicherstellung
von Gegenständen und Datenträgern (§ 110 Abs 1 Z 1 und Abs 4, § 111 Abs 2 StPO idF BGBl. I Nr. 19/2004) als verfassungswidrig auf, weil die Sicherstellung und Auswertung eines Mobiltelefons bei einem bloßen
Anfangsverdacht, ohne vorhergehende gerichtliche Bewilligung und ohne wirksamen Rechtsschutz, gegen § 1 Abs 2 DSG iVm Art 8 Abs 2 EMRK verstößt. Die Aufhebung tritt erst mit Ablauf des 31. Dezember 2024 in Kraft.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH G352/2021 (G352/2021-46), 14. 12. 2023 (VfSlg 20659)
* **ECLI:** ECLI:AT:VFGH:2023:G352.2021
* **RIS-Dokumentnummer:** JFT_20231214_21G00352_00 (Rechtssatz: JFR_20231214_21G00352_01)
* **Angewandter Rechtssatz (Spruch, RIS-Volltext):** „I. §110 Abs1 Z1 und Abs4 sowie §111 Abs2 der Strafprozeßordnung 1975 (StPO), BGBl Nr 631/1975, idF BGBl I Nr 19/2004 werden als verfassungswidrig aufgehoben. II. Die Aufhebung tritt mit Ablauf des 31. Dezember 2024 in Kraft. III. Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft.“
* **Tragende Stelle (RIS-Volltext, Begründung 2.2.9.2):** „Die durch §110 Abs1 Z1 und §111 Abs2 StPO eingeräumte Ermittlungsbefugnis der Staatsanwaltschaft (und der Kriminalpolizei), ohne dass diese einer vorhergehenden Bewilligung durch das Gericht bedarf, verstößt daher gegen §1 Abs2 DSG iVm Art8 Abs2 EMRK“. Davor (2.2.9): „[…] setzt ein wirksamer Rechtsschutz eine richterliche Kontrolle voraus, weil im Hinblick auf die hier zu beurteilenden weitreichenden und eingriffsintensiven Befugnisse der Strafverfolgungsorgane und die damit erforderliche Missbrauchsprävention nur durch die Kontrolle eines Gerichtes effektiver Grundrechtsschutz gewährleistet wird.“ Das Gericht habe festzulegen, „welche Datenkategorien, Dateninhalte, in Bezug auf welchen Zeitraum zu welchen (Ermittlungs-)Zwecken ausgewertet werden dürfen“.

## Sachverhalt

Nach den Feststellungen im Beschluss (Begründung III): Gegen den Antragsteller wurde ein Ermittlungsverfahren wegen des Verdachts der Untreue (§ 153 Abs 1 und 3 erster Fall StGB) geführt. Am 21. Juli 2021 ordnete die Staatsanwaltschaft Klagenfurt die Sicherstellung seines Mobiltelefons und seines
Outlook-Kalenders an. Der Antragsteller erhob Einspruch wegen Rechtsverletzung (§ 106 StPO): Die Maßnahme sei unverhältnismäßig, weil das Mobiltelefon einen uferlosen Zugriff auf die Lebensumstände ermögliche. Mit Beschluss vom 4. November 2021 wies das Landesgericht Klagenfurt den Einspruch ab: Die Sicherstellung sei aus Beweisgründen
erforderlich und das gelindeste Mittel. Dagegen erhob der Antragsteller Beschwerde an das Oberlandesgericht Graz und stellte aus Anlass dieses Rechtsmittels den Antrag nach Art 140 Abs 1 Z 1 lit d B-VG.

## Wertungen des Gerichts

* **Verstoß gegen das Datenschutzgrundrecht (Wertung des VfGH):** Die Befugnis ohne vorhergehende gerichtliche Bewilligung verstößt gegen § 1 Abs 2 DSG iVm Art 8 Abs 2 EMRK; der VfGH begründet es mit dem umfassenden, besonders eingriffsintensiven Einblick in wesentliche Lebensbereiche (Leitsatz: bloßer Anfangsverdacht statt dringenden Verdachts, kein wirksamer Rechtsschutz). Das Modell übersetzt das in die Eingriffsschablone als `verhaeltnismaessig := nein` (**Übersetzung** des Modells: Der VfGH prüft das Gesetz, nicht die einzelne Anordnung; die Schablone prüft die Anordnung auf dem Boden der damaligen Fassung).
* **Gesetzliche Grundlage:** Nach dem Wortlaut der angefochtenen Fassung war die Sicherstellung aus Beweisgründen zulässig (§ 110 Abs 1 Z 1, Abs 2: Anordnung der Staatsanwaltschaft, Durchführung durch die Kriminalpolizei). Das Modell setzt die gesetzliche Grundlage daher aus `StPO.Sicherstellung.pruefeSache` (`zulaessig`).
* **Schutzbereich, Ziel:** **Annahmen des Modells:** Das Mobiltelefon fällt in den Schutz des Art 8 EMRK (Privatleben, Korrespondenz) und § 1 Abs 1 DSG; Ziel ist die Verhinderung von strafbaren Handlungen (die Aufklärung der Untreue); die Zielverfolgung nimmt das Modell als erfüllt an.
* **Wirkung der Aufhebung (Spruch II):** Die Aufhebung tritt mit Ablauf des 31. Dezember 2024 in Kraft, also gilt die Fassung bis einschließlich 31. Dezember 2024; ab 1. Jänner 2025 gelten die §§ 115f ff StPO (§ 516 Abs 13 StPO). Das Modell rechnet die Grenze auf den Tag (beidseitig). **Grenze der Rechenregel:** Nach Art 140 Abs 7 Satz 3 B-VG bleibt die aufgehobene Bestimmung für die bis zum Ablauf der Frist verwirklichten Tatbestände anzuwenden, „mit Ausnahme des Anlassfalles“; für diesen gilt Art 140 Abs 8 B-VG (neuerliche Entscheidung). Die Anordnung vom 21. Juli 2021 ist der Anlassfall selbst. `aufhebungInKraft anordnung = false` sagt daher nur, dass die Aufhebung zu diesem Tag zeitlich noch nicht eingetreten war, nicht, dass auf den Anlassfall die aufgehobene Fassung unverändert anzuwenden wäre (nicht modelliert).

## Ergebnis

Spruch: Aufhebung der genannten Bestimmungen mit Wirkung ab 1. Jänner 2025 (Ablauf des 31. Dezember 2024); frühere Bestimmungen treten nicht wieder in Kraft.
Modell: Die Sicherstellung nach der alten Rechtslage ist nach der StPO zulässig (nur Anordnung der Staatsanwaltschaft), die Eingriffsprüfung nach Art 8 EMRK ergibt mit der Wertung des VfGH `verletzt .unverhaeltnismaessig`; nach der neuen Rechtslage braucht dieselbe Maßnahme eine gerichtliche Bewilligung (ohne sie `unzulaessig`).

## Verwendete Module

* `AustrianLawLean.StPO.Sicherstellung`: `rechtslage`, `kontrolle`, `pruefeSache`, `pruefeDaten`, `art8Sachverhalt`, `Ergebnis`
* `AustrianLawLean.EMRK.Eingriff`: `Sachverhalt`, `pruefe`, `art8`, `Ergebnis`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `lt`

## Nicht nachgerechnet

* Die Begründung des VfGH im Einzelnen (Anfangsverdacht, Rechtsschutz, Datenschutz Dritter, Auswertung und Speicherung), die Eventualanträge, die Zulässigkeit des Parteiantrags, die Rechtslage nach den späteren Änderungen (BGBl. I Nr. 157/2024: §§ 115f bis 115l StPO; VfGH G167/2026, 7. 10. 2026, lehnte einen Antrag zu § 516 Abs 13 StPO ab und hielt die Differenzierung zwischen ab 1. 1. 2025 angeordneten Beschlagnahmen und davor angeordneten Sicherstellungen für sachlich gerechtfertigt: nur der Rechtssatz gelesen).
* Das weitere Schicksal des Anlassverfahrens (Beschwerde beim Oberlandesgericht), die Unionsrechtslage (Datenschutzrichtlinie für Polizei und Justiz) und die Rechtsprechung des EGMR.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.Handysicherstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StPO.Sicherstellung
open AustrianLawLean.EMRK.Eingriff (Sachverhalt Ziel art8)

/-- Tag der Anordnung durch die Staatsanwaltschaft Klagenfurt. -/
def anordnung : Datum := ⟨2021, 7, 21⟩

/-- Tag des Beschlusses des Landesgerichts Klagenfurt (Einspruch abgewiesen). -/
def beschlussLG : Datum := ⟨2021, 11, 4⟩

/-- Tag der Entscheidung des VfGH. -/
def entscheidungVfGH : Datum := ⟨2023, 12, 14⟩

/-- Die Aufhebung ist in Kraft, wenn der Tag nach dem 31. Dezember 2024 liegt (Spruch II: „mit Ablauf des 31. Dezember 2024“). -/
def aufhebungInKraft (tag : Datum) : Bool := Datum.lt ⟨2024, 12, 31⟩ tag

/-- Zahlen der Entscheidung: 106 Tage von der Anordnung bis zum Beschluss des Landesgerichts, 383 Tage von der Entscheidung des VfGH bis zum Ablauf des 31. Dezember 2024. -/
theorem zahlen_der_entscheidung :
    beschlussLG.toTag - anordnung.toTag = 106 ∧ (⟨2024, 12, 31⟩ : Datum).toTag - entscheidungVfGH.toTag = 383 := by
  decide

/-- **Frage:** Galt am 31. Dezember 2024 die aufgehobene Fassung noch, und ab wann gilt die Aufhebung? **Antwort:** Ja, am 31. Dezember 2024 galt sie noch; ab 1. Jänner 2025 ist sie aufgehoben (Spruch II). Die Regel gilt nicht für den Anlassfall selbst (Art 140 Abs 7 Satz 3 B-VG, siehe Kopf). -/
theorem aufhebung_grenze_beidseitig :
    aufhebungInKraft ⟨2024, 12, 31⟩ = false ∧ aufhebungInKraft ⟨2025, 1, 1⟩ = true ∧ aufhebungInKraft anordnung = false := by
  decide

/-- **Frage:** Welche Fassung galt für die Anordnung vom 21. Juli 2021? **Antwort:** Die alte (nur Anordnung der Staatsanwaltschaft, keine gerichtliche Bewilligung). Für ab dem 1. Jänner 2025 angeordnete Beschlagnahmen von Datenträgern gilt die neue. -/
theorem rechtslage_der_anordnung :
    rechtslage ⟨2021, 7, 1⟩ anordnung = .alt ∧ kontrolle .alt .datentraeger = .nurStaatsanwaltschaft ∧
    rechtslage ⟨2021, 7, 1⟩ ⟨2025, 1, 1⟩ = .neu ∧ kontrolle .neu .datentraeger = .gerichtlicheBewilligung := by
  decide

/-- Die Sicherstellung nach der damaligen Fassung: Anordnung der Staatsanwaltschaft, aus Beweisgründen erforderlich (Annahme: so das Landesgericht). -/
def damalsSicherstellung : SacheLage := { angeordnet := true, erforderlich := .ja }

/-- Der Sachverhalt der Eingriffsprüfung nach Art 8 EMRK mit der Wertung des VfGH (Verhältnismäßigkeit `nein`, **Übersetzung**; Schutzbereich und Zielverfolgung **Annahmen**). -/
def fall : Sachverhalt Ziel :=
  art8Sachverhalt (pruefeSache damalsSicherstellung) .ja .ja .nein

/-- **Frage:** War die Sicherstellung nach dem damaligen Wortlaut der StPO zulässig und trotzdem nach Art 8 EMRK verletzend? **Antwort:** Ja, mit der Wertung des VfGH: Die gesetzliche Grundlage bestand (zulässig nach `pruefeSache`), die Eingriffsprüfung ergibt aber `verletzt .unverhaeltnismaessig`. Wäre die Verhältnismäßigkeit offen, wäre das Ergebnis `offen`; fehlte die Anordnung, wäre die Grundlage `nein`. -/
theorem sicherstellung_verletzt :
    pruefeSache damalsSicherstellung = .zulaessig .angeordnet ∧
    EMRK.Eingriff.pruefe art8 fall = .verletzt .unverhaeltnismaessig ∧
    EMRK.Eingriff.pruefe art8 { fall with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    EMRK.Eingriff.pruefe art8 (art8Sachverhalt (pruefeSache { damalsSicherstellung with angeordnet := false }) .ja .ja .offen) =
      .verletzt .keineGesetzlicheGrundlage := by
  decide

/-- **Frage:** Wäre dieselbe Sicherstellung nach 2025 ohne gerichtliche Bewilligung zulässig? **Antwort:** Nein: Für Datenträger verlangt § 115f Abs 2 StPO die Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung; die Anordnung allein genügt nicht (außer bei Gefahr im Verzug in den drei Fällen des Abs 4). -/
theorem heute_braucht_bewilligung :
    pruefeDaten { angeordnet := true, erforderlich := .ja, tatsachen := .ja } = .unzulaessig .keineBewilligungKeineGefahr ∧
    pruefeDaten { angeordnet := true, bewilligt := true, erforderlich := .ja, tatsachen := .ja } = .zulaessig .angeordnet := by
  decide

end AustrianLawLean.Praxisfaelle.Handysicherstellung

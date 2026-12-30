import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.SpaetestesEnde2020

/-!
# Kärntner Stiftungs- und Fondsgesetz (K-SFG): Fristen der Kuratoren, Organe und Kommissäre (§§ 6, 9, 10, 14, 15)

Das Modell rechnet die Fristen des Stiftungsverfahrens, die das Gesetz an ein Ereignis knüpft: die Bestellung eines Stiftungskurators (§ 6 Abs 4 lit b:
„binnen sechs Monaten ab seiner Bestellung“), die Bekanntgabe weiterer Bestellungen und Abberufungen (§ 10 Abs 4: „binnen zwei Wochen bekanntzugeben“),
den Vorschlag eines Stiftungskommissärs (§ 14 Abs 2: „binnen acht Wochen nach seiner Bestellung“), die Änderung der Satzung auf Auftrag der Behörde
(§ 15 Abs 6: „nicht binnen acht Wochen nach“), den neuen Vorschlag für Stiftungsorgane (§ 10 Abs 3: „binnen drei Monaten andere geeignete Personen
vorzuschlagen“) und die Satzung nach einer Versagung (§ 9 Abs 6: „binnen drei Monaten nach dem Eintritt der Rechtskraft des Versagungsbescheides“).

Fassung: RIS, Landesrecht Kärnten, K-SFG, Gesetzesnummer 10000097, Abruf vom 30. Dezember 2026. § 6 (`LKT40014798`), § 9 (`LKT12000913`), § 10
(`LKT40014799`), § 14 (`LKT12000918`), § 15 (`LKT12000919`).

## Geltungsbeginn

Die Fristen stehen in der Fassung seit 19. Mai 1984 (LGBl. Nr. 27/1984). Die Fassung vom 23. Juli 2020 (LGBl. Nr. 59/2020) hat die Fristen nicht geändert;
sie hat in § 6 Abs 3 das Wort „eigenberechtigt“ gestrichen und in § 10 Abs 2 lit a durch „(entfällt)“ ersetzt, so dass die Anforderung der
Eigenberechtigung für Stiftungsorgane nicht mehr im Gesetz steht. Der Stand ist der 30. Dezember 2026.

## Annahmen (Zählweise, Ereignis, Verschiebung)

* **Ereignistag:** Der Tag der Bestellung (bzw. der Abberufung, der Auftragszustellung, der Rechtskraft) ist ein Eingabewert. Das Gesetz sagt nicht
  ausdrücklich, ob der Bescheid mit Zustellung oder mit Erlassung wirkt; das Modell übernimmt den Tag, den der Aufrufer angibt.
* **Monate:** Ein Monat wird kalendermäßig gezählt (`Datum.plusMonate`): gleicher Tag im Zielmonat, ist er dort nicht vorhanden, der letzte Tag des
  Monats. Das Gesetz regelt die Zählweise nicht; diese Lesart steht hier als Annahme.
* **Wochen und Tage:** Eine Frist in Wochen zählt 7 Tage je Woche ab dem Folgetag des Ereignisses (`Datum.plusTage`), wie sie die Fristen in Tagen des
  Modells zählen. Auch das ist eine Lesart, die das Gesetz nicht nennt.
* **Verschiebung auf den nächsten Werktag:** Fällt das rechnerische Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, sagt das K-SFG nicht, ob das Ende verschoben wird; es verweist auf keine Verfahrensregel. Ob die Frist eine Verfahrensfrist (§ 33 Abs 2 AVG) oder eine materielle Frist ist, bleibt offen. Das Modell rechnet deshalb beide Enden (`rechtzeitigMitOderOhneVerschiebung`): bis zum rechnerischen
  Ende `ja`, nach dem verschobenen Ende `nein`, dazwischen `offen`.
* **Frühjahr 2020:** Reicht die Frist in die Zeit vom 22. März bis 30. April 2020, bleibt es bis zum rechnerischen Ende bei `ja`, danach
  `offen` bis zum spätestmöglichen Tag jeder Lesart (`Grundlagen.SpaetestesEnde2020`), dann `nein`. Die COVID-19-Gesetze hemmen
  Fristen vor Behörden und Gerichten; ob sie die Pflichten der Stiftungsorgane berühren, ist hier nicht geprüft.

## Befunde

* **Die Frist des Kurators läuft sechs Kalendermonate, nicht 182 Tage** (`kurator_sechs_monate_nicht_182_tage`): Bestellung am 15. März 2027 ergibt
  das rechnerische Ende am 15. September 2027 (Mittwoch); 182 Tage ergäben den 13. September 2027.
* **Die Verschiebung entscheidet über den Tag, nicht über die Frist** (`organBekanntgabe_sonntag`): Bekanntgabe nach einer weiteren Bestellung am
  Sonntag 29. August 2027 endet am Sonntag 12. September 2027; ob der Montag 13. September noch rechtzeitig ist, sagt das Gesetz nicht (`offen`).
* **Der Ereignistag zählt nicht mit** (Annahme, siehe oben): Die Frist ab Bestellung am 15. März 2027 endet am 15. September 2027, nicht am 14.

## Rechtsprechung

Titelsuche (30. 12. 2026): keine Entscheidung zu diesem Gesetz. Es ist kein Rechtssatz übernommen; die Antworten folgen dem Wortlaut.

## Nicht modelliert

* § 6 Abs 6 (Abberufung des Kurators, der „nicht fristgerecht“ handelt): Das Gesetz ordnet die Abberufung an; sie hat im Modell keine Frist.
* § 15 Abs 6 (Änderung der Satzung von Amts wegen nach acht Wochen): Die Behörde handelt nach Ablauf; eine Frist für die Behörde selbst ist nicht geregelt.
* § 15 Abs 6 mit dem Begriff „Auftrag“ (Abs 3): Der Zeitpunkt des Auftrags ist Eingabe; ob das Zustellung oder Erlassung ist, sagt das Gesetz nicht.
* § 25 Abs 5 (Fondssatzung nach Versagung, Fonds): Der Fonds steht im III. Abschnitt, hier nicht modelliert.
* § 17 (Umwandlung in einen Stiftungsfonds) und § 35a (wirtschaftliche Eigentümer, Meldung nach dem WiEReG): Die Voraussetzungen sind
  Prognosen beziehungsweise Verweisungen auf Bundesrecht; auch die Höchstdauer von zwei Monaten für Verordnungen nach § 35a Abs 3 ist nicht
  gerechnet.
* § 12 Abs 3 (`LKT12000916`, „bis zur Mitte eines jeden Jahres“): „Mitte“ ist kein Tag; das Gesetz nennt ihn nicht, daher kein Ende.
* § 13 Abs 1 (`LKT12000917`, „unter Setzung einer angemessenen Frist aufzutragen“): Die Frist ist nach dem Wortlaut angemessen, nicht festgelegt; sie wird von der
  Behörde gesetzt.
* § 24, § 26, § 31 und § 32 (Fonds): Sie verweisen sinngemäß auf § 6 und § 10 sowie auf §§ 15, 16, 18 und 19. Ob der Fondskurator dieselbe Frist von
  sechs Monaten hat (§ 24 mit § 6 Abs 4 lit b), ist eine Lesart: Das Modell rechnet sie nicht gesondert.
* § 30 (`LKT12000934`, Fondskommissär „mit denselben Befugnissen (§ 14 Abs. 2)“): Nach dem Verweis gilt die Frist von acht Wochen auch für den Fondskommissär;
  das Modell rechnet sie hier nicht gesondert (Lesart wie bei § 24).
* § 6 Abs 7 (der Stifter legt Satzung und Organvorschlag selbst vor: die Behörde „kann“ von einem Kurator absehen): Die Frist des Kurators entfällt, das Modell rechnet den Fall
  des Stifters nicht.
* Die Übergangsbestimmung des § 37: Die Frist des Abs 3 (sechs Monate nach dem Inkrafttreten von 1984) ist abgelaufen und hier nicht gerechnet.

@nicht-modelliert 10000097/p6@LKT40014798/abs1: Bestellung eines Kurators und Einverständnis der Personen; Verfahren ohne Frist.
@nicht-modelliert 10000097/p6@LKT40014798/abs2: Auswahl des Kurators nach dem Vorschlag der Stiftungserklärung; keine Frist.
@nicht-modelliert 10000097/p6@LKT40014798/abs3: Kurator ohne Vorschläge für die Organe; Auswahl.
@nicht-modelliert 10000097/p6@LKT40014798/abs4/satz1: Einleitung der Aufgaben des Kurators.
@nicht-modelliert 10000097/p6@LKT40014798/abs4/lita: Verwaltung und Vertretung der Stiftung; keine Frist.
@nicht-modelliert 10000097/p6@LKT40014798/abs4/litc: Vorschlag der erstmaligen Organe; ohne eigene Frist.
@nicht-modelliert 10000097/p6@LKT40014798/abs5: Vorlage des Vorschlags mit der Satzung und Bedachtnahme; keine eigene Frist.
@nicht-modelliert 10000097/p6@LKT40014798/abs6: Abberufung eines säumigen Kurators; die Folge hat keine Frist.
@nicht-modelliert 10000097/p6@LKT40014798/abs7: Absehen vom Kurator, wenn der Stifter selbst vorlegt; Ermessen.
@nicht-modelliert 10000097/p6@LKT40014798/abs8: Entschädigung des Kurators; keine Zahl.
@nicht-modelliert 10000097/p6@LKT40014798/abs9: Ende der Tätigkeit mit der Bestellung der Organe; Ereignis.
@nicht-modelliert 10000097/p9@LKT12000913/abs1: Inhalt der Stiftungssatzung; Formvorschrift.
@nicht-modelliert 10000097/p9@LKT12000913/abs2: Verwaltung durch Organe einer öffentlich-rechtlichen Körperschaft; Zulässigkeit ohne Frist.
@nicht-modelliert 10000097/p9@LKT12000913/abs3: Vorlage in vierfacher Ausfertigung; Form.
@nicht-modelliert 10000097/p9@LKT12000913/abs4: Genehmigung und Parteistellung; Verfahren.
@nicht-modelliert 10000097/p9@LKT12000913/abs5: Versagungsgründe der Genehmigung; Prüfung in der Sache.
@nicht-modelliert 10000097/p9@LKT12000913/abs7: Beginn der Tätigkeit mit Rechtskraft der Genehmigung; Ereignis.
@nicht-modelliert 10000097/p10@LKT40014799/abs1: Aufgaben und Pflichten der Organe; keine Frist.
@nicht-modelliert 10000097/p10@LKT40014799/abs2: Eignung und Einverständnis der Organe; Voraussetzung der Bestellung.
@nicht-modelliert 10000097/p10@LKT40014799/abs3/satz1: Erstmalige Bestellung durch die Behörde; keine Frist.
@nicht-modelliert 10000097/p10@LKT40014799/abs3/satz2: Bestellung der vorgeschlagenen Personen, wenn sie die Voraussetzungen erfüllen; keine Frist.
@nicht-modelliert 10000097/p10@LKT40014799/abs5: Barauslagen und Vergütung; keine Zahl.
@nicht-modelliert 10000097/p14@LKT12000918/abs1: Voraussetzungen für die Bestellung eines Kommissärs; keine Frist.
@nicht-modelliert 10000097/p14@LKT12000918/abs2/satz1: Übergang der Verwaltung auf den Kommissär; Rechtsfolge ohne Frist.
@nicht-modelliert 10000097/p14@LKT12000918/abs2/satz3: Sinngemäße Geltung von § 10 Abs 2 und 3; Verweis.
@nicht-modelliert 10000097/p14@LKT12000918/abs3: Abberufung des Kommissärs; Ereignis ohne Frist.
@nicht-modelliert 10000097/p15@LKT12000919/abs1: Änderung der Satzung durch Beschluss; Voraussetzungen in der Sache.
@nicht-modelliert 10000097/p15@LKT12000919/abs2: Pflicht zur Änderung; ohne eigene Frist.
@nicht-modelliert 10000097/p15@LKT12000919/abs3: Genehmigung der Änderung und Auftrag durch die Behörde; die Frist rechnet Absatz 6.
@nicht-modelliert 10000097/p15@LKT12000919/abs4: Parteistellung und sinngemäße Geltung von § 9 Abs 5.
@nicht-modelliert 10000097/p15@LKT12000919/abs5: Beurkundung der Genehmigung; Form.
@nicht-modelliert 10000097/p15@LKT12000919/abs6/satz2: Parteistellung im Verfahren der Änderung von Amts wegen.
@nicht-modelliert 10000097/p15@LKT12000919/abs7: Verlautbarung in der Kärntner Landeszeitung; Publizität.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kärntner Stiftungs- und Fondsgesetz: Fristen des Kurators (§ 6 Abs 4 lit b), der Organe (§ 10 Abs 3, 4), des Kommissärs (§ 14 Abs 2), Satzung nach Versagung (§ 9 Abs 6) und Änderung (§ 15 Abs 6) | `kurator_sechs_monate_nicht_182_tage`, `organBekanntgabe_sonntag`, `kaernten_fristen_beispiele`

namespace AustrianLawLean.KtnSFG.Fristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.SpaetestesEnde2020 (beruehrt spaetestens)

/-- Die Fristen dieses Moduls. Die Ziffer nennt die Vorschrift, die Dauer steht im Kommentar. -/
inductive Frist where
  /-- § 6 Abs 4 lit b: „die Vorlage der Stiftungssatzung (§ 9) binnen sechs Monaten ab seiner Bestellung“ (Kurator). -/
  | kuratorSatzung
  /-- § 10 Abs 4: „Jede weitere Bestellung oder die Abberufung von Stiftungsorganen ist der Behörde binnen zwei Wochen bekanntzugeben“. -/
  | organBekanntgabe
  /-- § 10 Abs 3, zweiter Satz (Vorschlag nach Auftrag): „binnen drei Monaten andere geeignete Personen vorzuschlagen“. -/
  | neuerVorschlag
  /-- § 14 Abs 2: „Der Stiftungskommissär hat binnen acht Wochen nach seiner Bestellung der Behörde einen Vorschlag … zu erstatten“. -/
  | kommissaerVorschlag
  /-- § 9 Abs 6: „binnen drei Monaten nach dem Eintritt der Rechtskraft des Versagungsbescheides“ (geänderte Satzung). -/
  | satzungNachVersagung
  /-- § 15 Abs 6: Kommen die Organe einem Auftrag nach § 15 Abs 3 „nicht binnen acht Wochen nach“, ändert die Behörde die Satzung selbst. Die Frist für die Organe ist acht Wochen nach dem Auftrag. -/
  | satzungAuftrag
  deriving DecidableEq, Repr

/-- § 6 Abs 4 lit b, § 9 Abs 6, § 10 Abs 3 und 4, § 14 Abs 2, § 15 Abs 6: die Dauern der Fristen.
    @key 10000097/p6@LKT40014798/abs4/litb
    @key 10000097/p9@LKT12000913/abs6
    @key 10000097/p10@LKT40014799/abs3/satz3
    @key 10000097/p10@LKT40014799/abs4
    @key 10000097/p14@LKT12000918/abs2/satz2
    @key 10000097/p15@LKT12000919/abs6/satz1
    Das rechnerische Ende einer Frist, die am Tag `ereignis` beginnt: Monate kalendermäßig (`Datum.plusMonate`), Wochen als Tage (`Datum.plusTage`). -/
def Frist.rechnerischesEnde : Frist → Datum → Datum
  | .kuratorSatzung, d => d.plusMonate 6
  | .organBekanntgabe, d => d.plusTage 14
  | .neuerVorschlag, d => d.plusMonate 3
  | .kommissaerVorschlag, d => d.plusTage 56
  | .satzungNachVersagung, d => d.plusMonate 3
  | .satzungAuftrag, d => d.plusTage 56

/-- Die Fassung, die das Modell kennt: seit 19. Mai 1984 (LGBl. Nr. 27/1984). Für ein Ereignis davor `offen`. -/
def fassungStichtag : Datum := ⟨1984, 5, 19⟩

/-- Ob eine Handlung am Tag `tag` rechtzeitig ist, wenn die Frist am Tag `ereignis` beginnt. Vor `fassungStichtag` `offen`; bei einer Frist, die in die Zeit vom
    22. März bis 30. April 2020 fällt, `offen` nach dem rechnerischen Ende bis zum spätestmöglichen Tag, danach `nein` (siehe Kopf). Sonst mit oder ohne Verschiebung des Endes auf einen Werktag (Lesart, siehe
    Kopf): `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`. -/
def rechtzeitig (f : Frist) (ereignis tag : Datum) : Wertung :=
  let ende := f.rechnerischesEnde ereignis
  if Datum.lt ereignis fassungStichtag then .offen
  else if beruehrt ereignis f.rechnerischesEnde then
    (if Datum.le tag ende then .ja
     else if Datum.le tag (spaetestens ereignis f.rechnerischesEnde) then .offen else .nein)
  else rechtzeitigMitOderOhneVerschiebung ende tag

/-- Die Frist des Kurators läuft sechs Kalendermonate: Bestellung am 15. März 2027 endet am 15. September 2027 (Mittwoch). Die Zählung nach Tagen
    (182 Tage) ergäbe den 13. September 2027; das Gesetz verlangt Monate. -/
theorem kurator_sechs_monate_nicht_182_tage :
    Frist.kuratorSatzung.rechnerischesEnde ⟨2027, 3, 15⟩ = ⟨2027, 9, 15⟩ ∧
    Frist.kuratorSatzung.rechnerischesEnde ⟨2027, 3, 15⟩ ≠ (⟨2027, 3, 15⟩ : Datum).plusTage 182 := by
  decide +kernel

/-- Die Bekanntgabe nach einer weiteren Bestellung am Sonntag 29. August 2027 endet am Sonntag 12. September 2027. Verschoben wird auf Montag 13. September:
    am Sonntag `ja`, am Montag `offen` (ob das Gesetz verschiebt, ist nicht gesagt), ab Dienstag `nein`. -/
theorem organBekanntgabe_sonntag :
    rechtzeitig .organBekanntgabe ⟨2027, 8, 29⟩ ⟨2027, 9, 12⟩ = .ja ∧
    rechtzeitig .organBekanntgabe ⟨2027, 8, 29⟩ ⟨2027, 9, 13⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2027, 8, 29⟩ ⟨2027, 9, 14⟩ = .nein := by
  decide +kernel

/-- Beispiele mit festem Ende ohne Verschiebung: Die Satzung des Kurators am Ende der Frist vom 15. März 2027 (15. September 2027) ist `ja`, einen Tag
    später `nein`. Die Frist des Kommissärs (acht Wochen ab 1. März 2027) endet am Montag 26. April 2027: `ja` an diesem Tag, `nein` am Dienstag. -/
theorem kaernten_fristen_beispiele :
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
    rechtzeitig .kommissaerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    rechtzeitig .kommissaerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- Beide Seiten der Grenze für die übrigen Fristen ab Montag, 1. März 2027: drei Monate enden am 1. Juni, acht Wochen am 26. April. -/
theorem ksfg_grenzen_uebrige :
    rechtzeitig .neuerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ rechtzeitig .neuerVorschlag ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    rechtzeitig .satzungNachVersagung ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ rechtzeitig .satzungNachVersagung ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    rechtzeitig .satzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ rechtzeitig .satzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- Vor der Fassung seit 19. Mai 1984 `offen`; im Frühjahr 2020 bis zum rechnerischen Ende `ja`, danach `offen`, nach dem
    spätestmöglichen Tag (15. Mai 2020) `nein`. -/
theorem ksfg_stichtag_und_fruehjahr_2020 :
    rechtzeitig .kuratorSatzung ⟨1984, 5, 18⟩ ⟨1984, 6, 19⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2020, 3, 20⟩ ⟨2020, 4, 3⟩ = .ja ∧
    rechtzeitig .organBekanntgabe ⟨2020, 3, 20⟩ ⟨2020, 4, 4⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2020, 3, 20⟩ ⟨2020, 5, 15⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2020, 3, 20⟩ ⟨2020, 5, 16⟩ = .nein := by
  decide +kernel

-- Ereignis am ersten Tag der Fassung wird gerechnet.
example : rechtzeitig .organBekanntgabe fassungStichtag fassungStichtag = .ja := by decide +kernel

end AustrianLawLean.KtnSFG.Fristen

import AustrianLawLean.IO.Insolvenzdatei
import AustrianLawLean.IO.InsolvenzRechtsstreit
import AustrianLawLean.IO.InsolvenzRekurs
import AustrianLawLean.IO.InsolvenzUebergang
import AustrianLawLean.IO.InsolvenzVerbaende
import AustrianLawLean.IO.InsolvenzVerfahrensregeln

/-!
# Fragen zum Insolvenzverfahren bei Gericht

§§ 252 bis 285 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzGericht

open _root_.AustrianLawLean.IO

/-- **Frage:** Ich bin Gläubiger in einem Konkurs und wohne weit weg. Kann ich verlangen, dass die Verhandlung per Video stattfindet?
    **Antwort:** Nein. Das Gericht kann eine Videoverhandlung ansetzen, muss es aber nicht (§ 254 Insolvenzordnung). Wird über einen Sanierungsplan abgestimmt, muss der Schuldner selbst kommen; ob Sie zugeschaltet werden dürfen, ist nicht geklärt. Sie können jemanden mit einer Vollmacht schicken, zum Beispiel einen Anwalt oder einen anerkannten Gläubigerschutzverband. -/
theorem frage_video_verlangen :
    let v := InsolvenzVerfahrensregeln.pruefungstagsatzung
    ({ v with tunlich := .nein }).moeglich .andere = some .ausgeschlossen ∧ v.moeglich .andere = some .besteht ∧ ({ v with abstimmung := true }).moeglich .andere = some .offen ∧ InsolvenzVerfahrensregeln.Vertreter.bevorrechteterVerband.darf = .besteht := by
  decide

/-- **Frage:** Steht mein Privatkonkurs für immer im Internet?
    **Antwort:** Nein. Nach einer Abschöpfung ist ein Jahr nach ihrem Ende Schluss, bei einem Zahlungsplan ein Jahr nach der letzten Frist für die Zahlungen (§ 256 Insolvenzordnung). Endet die Zahlungsfrist am 1. März 2027, ist der Eintrag ab 2. März 2028 nicht mehr zu sehen. Haben Sie den Zahlungsplan schon früher ganz erfüllt, können Sie die Löschung sofort beantragen. -/
theorem frage_privatkonkurs_internet :
    Insolvenzdatei.Anfang.zahlungsplanFrist.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧ Insolvenzdatei.Anfang.zahlungsplanFrist.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = false ∧ Insolvenzdatei.Anfang.abschoepfungBeendet.sichtbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = false ∧ Insolvenzdatei.Loesung.vorzeitig ⟨2026, 9, 1⟩ (.plan true .ja true) = some .besteht := by
  decide

/-- **Frage:** Ich habe meinen Zahlungsplan früher als geplant ganz abbezahlt. Komme ich früher aus der Insolvenzdatei?
    **Antwort:** Ja, aber nur auf Antrag beim Insolvenzgericht (§ 256 Insolvenzordnung). Legen Sie Unterlagen bei, die beweisen, dass alle Raten bezahlt sind, etwa Kontoauszüge und Bestätigungen der Gläubiger. Fehlen sie, lehnt das Gericht ab. -/
theorem frage_zahlungsplan_erfuellt_loeschen :
    let v := Insolvenzdatei.Loesung.vorzeitig ⟨2027, 3, 1⟩
    v (.plan true .ja true) = some .besteht ∧ v (.plan true .ja false) = some .ausgeschlossen ∧ v (.plan true .nein true) = some .ausgeschlossen := by
  decide

/-- **Frage:** Mein Privatkonkurs ist nicht mehr in der Insolvenzdatei zu sehen. Darf eine Auskunftei ihn trotzdem weiter speichern?
    **Antwort:** Nein, nicht die Daten aus der Insolvenzdatei. Sie darf sie nicht länger speichern, als sie dort zu sehen sind; das folgt aus einem Urteil des Europäischen Gerichtshofs. Verlangen Sie zuerst eine Auskunft und dann schriftlich die Löschung. Weigert sie sich, können Sie sich gratis bei der Datenschutzbehörde beschweren. Für Daten aus anderen Quellen, etwa von Ihrer Bank, gilt das nicht automatisch. -/
theorem frage_auskunftei_insolvenz :
    (Insolvenzdatei.Datenquelle.insolvenzdatei false).speichern = .ausgeschlossen ∧ Insolvenzdatei.Datenquelle.andere.speichern = .nichtGeregelt := by
  decide

/-- **Frage:** Ich war im Krankenhaus und habe die Frist für den Rekurs gegen die Konkurseröffnung versäumt. Kann ich das nachholen?
    **Antwort:** Nein. In Insolvenzverfahren gibt es keine Wiedereinsetzung, auch wenn Sie nichts dafür können, und die Frist wird nicht verlängert (§ 259 Insolvenzordnung). Sie dauert 14 Tage ab der Bekanntmachung in der Insolvenzdatei, nicht ab dem Brief. Konnten Sie die Insolvenzdatei wirklich nicht einsehen, kann die Frist erst später begonnen haben. Das ist nicht geklärt; gehen Sie sofort zu einer Anwältin, einem Anwalt oder zur Schuldenberatung. Der Konkurs kann auch später noch enden, wenn die Anmeldefrist vorbei ist und alle Gläubiger mit angemeldeten Forderungen und alle Massegläubiger zustimmen oder bezahlt sind (§ 123b). -/
theorem frage_rekursfrist_krankenhaus :
    InsolvenzRekurs.Rettung.wiedereinsetzung.moeglich = .ausgeschlossen ∧ (InsolvenzRekurs.Rettung.verlaengerung true).moeglich = .ausgeschlossen ∧ Bekanntmachung.rekursRechtzeitig true (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 3, 15⟩ = .ja ∧ Bekanntmachung.rekursRechtzeitig true (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-- **Frage:** Das Konkursgericht hat im Juli entschieden. Habe ich wegen der Gerichtsferien länger Zeit für den Rekurs?
    **Antwort:** Nein. Die Pause im Sommer gilt in Insolvenzverfahren nicht (§ 254 Insolvenzordnung). Steht der Beschluss am 8. Juli 2026 in der Insolvenzdatei, ist der 22. Juli der letzte Tag. Auch zu Weihnachten läuft die Frist weiter. -/
theorem frage_rekurs_sommer :
    InsolvenzVerfahrensregeln.Prozessregel.fristenhemmung.gilt = .ausgeschlossen ∧ Bekanntmachung.rekursRechtzeitig true (some ⟨2026, 7, 8⟩) none ⟨2026, 7, 22⟩ = .ja ∧ Bekanntmachung.rekursRechtzeitig true (some ⟨2026, 7, 8⟩) none ⟨2026, 7, 23⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Gesundheitskasse hat Konkurs gegen mich beantragt. Ich bin nicht zum Termin gegangen, jetzt ist er eröffnet. Kann ich im Rekurs noch zeigen, dass ich gar nicht pleite bin?
    **Antwort:** Nein, wenn Sie ordnungsgemäß geladen waren. Was bei dem Termin zu sagen war, können Sie später nicht mehr vorbringen (§ 259 Insolvenzordnung). Es hilft auch nicht, erst nach dem Beschluss zu zahlen. War die Ladung falsch zugestellt, sieht es anders aus. Lassen Sie sich sofort beraten, der Rekurs muss in 14 Tagen da sein. -/
theorem frage_termin_versaeumt_rekurs :
    let n := fun v e => InsolvenzRekurs.neuesImRekurs v e ⟨2027, 3, 10⟩
    n .tagsatzung ⟨2027, 3, 5⟩ = .ausgeschlossen ∧ n .nichts ⟨2027, 3, 5⟩ = .besteht ∧ n .nichts ⟨2027, 3, 11⟩ = .ausgeschlossen := by
  decide

/-- **Frage:** Ich habe meine Forderung im Konkurs meines Kunden mit einem Anwalt angemeldet. Muss mir jemand die Anwaltskosten ersetzen?
    **Antwort:** Nein, im Insolvenzverfahren zahlt jeder seine Kosten selbst (§ 254 Insolvenzordnung). Kosten aus der Zeit vor der Eröffnung können Sie mit anmelden. Müssen Sie wegen einer bestrittenen Forderung klagen, gilt das nicht: In diesem Prozess gibt es Kostenersatz. -/
theorem frage_anwaltskosten_anmeldung :
    InsolvenzVerfahrensregeln.Kostenweg.imVerfahren.moeglich = .ausgeschlossen ∧ InsolvenzRechtsstreit.Regel.insolvenzverfahren.gilt = .ausgeschlossen := by
  decide

/-- **Frage:** Unsere GmbH hat keinen Geschäftsführer mehr. Kann trotzdem jemand Konkurs gegen sie beantragen?
    **Antwort:** Ja. Hat die GmbH keinen Geschäftsführer, kann das Gericht den Antrag in der Ediktsdatei veröffentlichen, und vier Wochen später gilt er als zugestellt (§ 258a Insolvenzordnung). Steht er dort am 1. März 2027, ist das am 29. März. Das Gericht muss die Gesellschafter davon benachrichtigen. Bestellen Sie rasch einen neuen Geschäftsführer, sonst verteidigt niemand die Firma. -/
theorem frage_gmbh_ohne_geschaeftsfuehrer :
    Insolvenzdatei.Gesellschaft.gmbh.zustellungAm ⟨2027, 2, 15⟩ ⟨2027, 3, 1⟩ = some (some ⟨2027, 3, 29⟩) ∧ Insolvenzdatei.Gesellschaft.gmbh.benachrichtigen .gesellschafter = .besteht := by
  decide +kernel

/-- **Frage:** Der Insolvenzverwalter hat einen Fehler gemacht, der mich Geld gekostet hat. Das Verfahren ist längst vorbei. Kann ich ihn noch beim Insolvenzgericht klagen?
    **Antwort:** Ja, für solche Klagen bleibt das Insolvenzgericht auch nach dem Ende zuständig (§ 262 Insolvenzordnung). Sie können aber auch das Gericht nehmen, das sonst zuständig wäre. Es ist ein normaler Prozess: Wer verliert, zahlt die Kosten. Lassen Sie vorher anwaltlich prüfen, ob der Anspruch besteht und nicht verjährt ist. -/
theorem frage_verwalter_klagen_nach_ende :
    InsolvenzRechtsstreit.Anspruch.pflichtwidrigkeit.klagen true false = .besteht ∧ InsolvenzRechtsstreit.Regel.einzelrichter.gilt = .besteht ∧ InsolvenzRechtsstreit.Regel.insolvenzverfahren.gilt = .ausgeschlossen := by
  decide

/-- **Frage:** Eine Firma im Internet will 800 Euro für eine Schuldenberatung. Ist das eine staatlich anerkannte Schuldenberatung?
    **Antwort:** Nein. Staatlich anerkannte Stellen beraten gratis und dürfen keinen Gewinn machen (§ 267 Insolvenzordnung). Sie erkennen sie am Zeichen „Staatlich anerkannte Schuldenberatung“ mit dem Bundeswappen. Führt die Firma es trotzdem, droht ihr eine Strafe bis 3.000 Euro. Unterschreiben Sie nichts und gehen Sie zur anerkannten Schuldenberatung in Ihrem Bundesland. -/
theorem frage_schuldenberatung_kostet :
    (⟨true, false, .ja, 5, .ja, ⟨2015, 1, 1⟩, .ja⟩ : InsolvenzVerbaende.Beratungsstelle).anerkennen ⟨2027, 3, 1⟩ = .ausgeschlossen ∧ InsolvenzVerbaende.Fuehrender.andere.darfFuehren = .ausgeschlossen ∧ InsolvenzVerbaende.Fuehrender.andere.hoechststrafe false = .bis 3000 := by
  decide

/-- **Frage:** Ich bin im Konkurs und will das Vermögensverzeichnis nicht unterschreiben. Kann mir eine Strafanzeige drohen?
    **Antwort:** Ja. Das Insolvenzgericht muss die Staatsanwaltschaft verständigen, wenn Sie das Verzeichnis nicht vorlegen oder vor Gericht nicht unterschreiben (§ 261 Insolvenzordnung). Das gilt auch für den Geschäftsführer einer GmbH. Wissen Sie nicht, was hineingehört, fragen Sie den Verwalter oder die Schuldenberatung. Hat Ihre Weigerung einen Grund, holen Sie sich vorher einen Anwalt. -/
theorem frage_vermoegensverzeichnis_anzeige :
    (InsolvenzRekurs.Anlass.verzeichnisVerweigert .schuldner).anzeigen = .besteht ∧ (InsolvenzRekurs.Anlass.verzeichnisVerweigert .vertreter).anzeigen = .besteht := by
  decide

/-- **Frage:** Ich will als Privatperson jetzt noch in drei Jahren schuldenfrei werden. Geht das mit dem Tilgungsplan?
    **Antwort:** Nein, dafür ist es für Verbraucher zu spät. Der Antrag musste vor dem 17. Juli 2026 bei Gericht sein (§ 283 Insolvenzordnung). Seither dauert die Abschöpfung für Verbraucher fünf Jahre. Unternehmer können weiter drei Jahre beantragen. Mit einem Zahlungsplan, dem die Gläubiger zustimmen, können Sie eine andere Dauer vereinbaren; fragen Sie die Schuldenberatung. -/
theorem frage_drei_jahre_verbraucher :
    Abschoepfung.laufzeiten true ⟨2026, 12, 24⟩ = [5] ∧ Abschoepfung.laufzeiten true ⟨2026, 7, 16⟩ = [3, 5] ∧ Abschoepfung.laufzeiten false ⟨2026, 12, 24⟩ = [3, 5] := by
  decide

end AustrianLawLean.Fragen.InsolvenzGericht

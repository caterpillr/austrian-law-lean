import AustrianLawLean.IO.SanierungsplanAntrag
import AustrianLawLean.IO.SanierungsplanBestaetigung
import AustrianLawLean.IO.SanierungsplanInhalt
import AustrianLawLean.IO.SanierungsplanTagsatzung
import AustrianLawLean.IO.SanierungsplanUeberwachung
import AustrianLawLean.IO.SanierungsplanVerzug
import AustrianLawLean.IO.SanierungsplanWirkung

/-!
# Fragen zum Sanierungsplan

§§ 140 bis 157f IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzSanierungsplan

open _root_.AustrianLawLean.IO

/-- **Frage:** Meine Firma ist insolvent. Ich möchte den Gläubigern 20 Prozent anbieten, zahlbar in zwei Jahren. Geht das?
    **Antwort:** Ja, 20 Prozent in zwei Jahren sind das Mindeste, das Sie anbieten müssen (§ 141 Insolvenzordnung). Sagen Sie im Antrag auch, woher das Geld kommen soll; aussichtslose Pläne weist das Gericht zurück, unsichere nicht. Bei einer OG oder KG müssen alle zustimmen, die unbeschränkt mit ihrem Privatvermögen haften (§ 164). Die Mehrheit der anwesenden Gläubiger muss zustimmen, und ihnen muss mehr als die Hälfte der Forderungen gehören (§ 147). Die Kosten des Verfahrens und die laufenden Schulden seit der Eröffnung müssen Sie zusätzlich voll bezahlen. -/
theorem frage_zwanzig_prozent :
    Sanierung.angebotZulaessig ⟨200, 24, false⟩ = true ∧ Sanierung.angebotZulaessig ⟨199, 24, false⟩ = false ∧ SanierungsplanAntrag.angabenGenuegen true false false = .verbessern ∧ SanierungsplanAntrag.offensichtlichUnerfuellbar .aussichtslos = true ∧ SanierungsplanAntrag.offensichtlichUnerfuellbar .unsicher = false ∧
    Sanierung.abstimmung [⟨1000000, true, true, false⟩, ⟨900000, true, false, false⟩, ⟨100000, true, true, false⟩] = .angenommen ∧ SanierungsplanInhalt.masseVoll [(500000, 499999)] = false := by
  decide

/-- **Frage:** Ich bin in Konkurs und habe einen Sanierungsplan beantragt. Muss ich zur Tagsatzung selbst hingehen, oder reicht mein Anwalt?
    **Antwort:** Ja, Sie müssen selbst hingehen. Kommen Sie nicht, gilt Ihr Antrag als zurückgezogen (§ 145 Insolvenzordnung). Das gilt auch, wenn Sie keine eigene Ladung bekommen haben, der Termin aber rechtzeitig in der Insolvenzdatei stand. Können Sie aus einem wichtigen Grund nicht, etwa weil Sie im Spital sind, schreiben Sie sofort dem Gericht. Nur wenn es das für gerechtfertigt erklärt, darf Ihr Anwalt Sie vertreten. -/
theorem frage_selbst_hingehen :
    SanierungsplanTagsatzung.ausbleiben .vertreter true false = .zurueckgezogen ∧ SanierungsplanTagsatzung.ausbleiben .niemand true false = .zurueckgezogen ∧ SanierungsplanTagsatzung.ausbleiben .vertreter true true = .verhandeln ∧ SanierungsplanTagsatzung.ausbleiben .persoenlich true false = .verhandeln := by
  decide

/-- **Frage:** Ich habe gegen den Sanierungsplan meines Kunden gestimmt. Bekomme ich trotzdem nur 20 Prozent?
    **Antwort:** Ja, wenn die anderen den Plan angenommen haben und das Gericht ihn rechtskräftig bestätigt hat (§ 156 Insolvenzordnung). Wer dagegen gestimmt oder geschwiegen hat, kann die Bestätigung mit Rekurs bekämpfen, meist binnen 14 Tagen ab der Veröffentlichung in der Insolvenzdatei (§ 155). Dafür brauchen Sie einen Grund, etwa einen schweren Fehler im Verfahren oder heimliche Vorteile für einen anderen Gläubiger. Einen Bürgen können Sie weiter auf den ganzen Rest in Anspruch nehmen (§ 151). -/
theorem frage_dagegen_gestimmt :
    SanierungsplanWirkung.schuldetCent 1000000 200 .insolvenzforderung = 200000 ∧ SanierungsplanBestaetigung.rekursGegenBestaetigung (.insolvenzglaeubiger .widersprochen) = .besteht ∧ SanierungsplanBestaetigung.rekursGegenBestaetigung (.insolvenzglaeubiger .geschwiegen) = .besteht ∧ SanierungsplanBestaetigung.angreifbar ⟨2027, 6, 1⟩ (.rekurs ⟨2027, 6, 15⟩) = true ∧
    SanierungsplanBestaetigung.zuVersagen .nein [⟨.nein, .ja⟩] .nein = .ja ∧ SanierungsplanBestaetigung.zuVersagen .nein [] .ja = .ja ∧ SanierungsplanInhalt.vomMithaftendenCent 1000000 200 200000 (.buerge none) = 800000 := by
  decide +kernel

/-- **Frage:** Ich habe für den Firmenkredit meines Mannes gebürgt. Seine Firma hat jetzt einen Sanierungsplan mit 20 Prozent. Schulde ich der Bank auch nur 20 Prozent?
    **Antwort:** Nein. Der Plan hilft der Firma, nicht Ihnen: Die Bank kann von Ihnen verlangen, was nach der Quote offen bleibt (§ 151 Insolvenzordnung). Solange die Bank nicht ihr ganzes Geld hat, steht ihr auch die Quote der Firma zu; Sie selbst bekommen von der Firma nur, was davon übrig bleibt, und die Quote für Beträge, die Sie schon vor der Eröffnung gezahlt haben (§§ 17, 18, 156). Anders ist es nur, wenn die Bank ausdrücklich zugestimmt hat, dass auch Ihre Haftung sinkt. Lassen Sie die Bürgschaft prüfen, bevor Sie zahlen, etwa von der Schuldenberatung oder einem Anwalt; manche sind ungültig oder können gemäßigt werden. -/
theorem frage_buergschaft :
    SanierungsplanInhalt.vomMithaftendenCent 5000000 200 1000000 (.buerge none) = 4000000 ∧ SanierungsplanInhalt.vomMithaftendenCent 5000000 200 1000000 (.buerge (some 1500000)) = 1500000 ∧ SanierungsplanWirkung.rueckgriffCent 5000000 200 0 300000 = 0 ∧ SanierungsplanWirkung.rueckgriffCent 5000000 200 0 4000000 = 0 ∧ SanierungsplanWirkung.rueckgriffCent 5000000 200 0 4600000 = 600000 ∧ SanierungsplanWirkung.rueckgriffCent 5000000 200 2000000 0 = 400000 := by
  decide

/-- **Frage:** Eine Firma hat einen Sanierungsplan und zahlt mir die erste Rate nicht. Kann ich jetzt wieder alles verlangen?
    **Antwort:** Nein, noch nicht. Zuerst müssen Sie die Firma schriftlich mahnen, mit Unterschrift und mindestens 14 Tagen Nachfrist (§ 156a Insolvenzordnung); endet sie an einem Wochenende oder Feiertag, darf die Firma noch am nächsten Werktag zahlen. Nennen Sie den Sanierungsplan und den Betrag, und schreiben Sie, dass sonst die ganze Forderung wieder auflebt. Zahlt sie dann nicht, können Sie den ganzen noch offenen Betrag verlangen; hat sie schon die halbe Quote bezahlt, ist auch die halbe Schuld getilgt. Sehen Sie im Plan nach, ob er eine längere Nachfrist vorsieht, und schicken Sie den Brief eingeschrieben. -/
theorem frage_rate_nicht_bezahlt :
    let r : SanierungsplanVerzug.Rate := ⟨⟨2027, 7, 1⟩, ⟨2027, 6, 1⟩, none⟩
    let m := SanierungsplanVerzug.musterMahnung
    SanierungsplanVerzug.verzug r m 14 false ⟨2027, 9, 16⟩ = .ja ∧ SanierungsplanVerzug.verzug r { m with droht := false } 14 false ⟨2027, 9, 16⟩ = .nein ∧ SanierungsplanVerzug.verzug r { m with schriftlich := false } 14 false ⟨2027, 9, 16⟩ = .nein ∧ SanierungsplanVerzug.verzug r m 28 false ⟨2027, 9, 16⟩ = .nein ∧ SanierungsplanVerzug.restNachVerzugCent 1000000 200 100000 = 500000 := by
  decide +kernel

/-- **Frage:** Ich habe erst nach dem Sanierungsplan erfahren, dass mein Schuldner insolvent war. Kann ich noch den vollen Betrag verlangen?
    **Antwort:** Nein, meistens nur die Quote. Den vollen Betrag gibt es nur, wenn allein der Schuldner schuld daran ist, dass Ihre Forderung im Plan fehlt (§ 156 Insolvenzordnung). Das müssen Sie beweisen. Schon eine kleine eigene Nachlässigkeit schadet, etwa wenn Sie die öffentliche Insolvenzdatei nicht beachtet haben. Verlangen Sie die Quote schriftlich, und achten Sie auf die Verjährung. -/
theorem frage_nichts_gewusst :
    SanierungsplanWirkung.vollerBetrag .ja .ja true = .nichtGeregelt ∧ SanierungsplanWirkung.vollerBetrag .ja .nein true = .besteht ∧ SanierungsplanWirkung.vollerBetrag .nein .nein true = .nichtGeregelt ∧ SanierungsplanWirkung.schuldetCent 1000000 200 .insolvenzforderung = 200000 := by
  decide

/-- **Frage:** Der Schuldner bietet mir heimlich 10.000 Euro extra, wenn ich für seinen Sanierungsplan stimme. Darf ich das annehmen?
    **Antwort:** Nein. So eine Absprache ist ungültig, auch wenn das Geld von jemand anderem kommt (§ 150a Insolvenzordnung). Was Sie bekommen, kann drei Jahre lang zurückgefordert werden, und das Gericht muss die Bestätigung versagen, wenn der Plan so zustande kam (§ 153). Es kann auch strafbar sein, sich die Stimme abkaufen zu lassen. Erlaubt ist, die Forderung zu einem Preis zu verkaufen, der der Lage des Schuldners entspricht. -/
theorem frage_heimliches_angebot :
    let u := SanierungsplanInhalt.ungueltig ⟨2027, 5, 1⟩ none false
    u (.mehr .ja) = .ja ∧ u (.kaufpreis .nein .ja) = .nein ∧ SanierungsplanInhalt.zurueckfordern (u (.mehr .ja)) ⟨2027, 9, 15⟩ ⟨2030, 9, 16⟩ = .besteht ∧ SanierungsplanBestaetigung.zuVersagen .nein [] .ja = .ja := by
  decide +kernel

/-- **Frage:** Mein erster Sanierungsplan wurde abgelehnt. Kann ich einen neuen vorschlagen?
    **Antwort:** Ja, solange das Verfahren nicht aufgehoben ist (§ 140 Insolvenzordnung). Das Gericht darf den neuen Antrag aber zurückweisen, wenn er den Gläubigern insgesamt nichts bringt (§ 142). Bieten Sie deshalb mehr oder sicherere Zahlungen an, und sagen Sie, woher das Geld kommt. Hat in der Tagsatzung nur eine der beiden Mehrheiten gefehlt, können Sie noch vor ihrem Ende eine zweite Abstimmung verlangen (§ 147). -/
theorem frage_zweiter_versuch :
    SanierungsplanAntrag.beantragen none ⟨2027, 6, 1⟩ .schuldner = .besteht ∧ SanierungsplanAntrag.zurueckweisungsgrund ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 20⟩ [] [] .ja [.abgelehnt] = .ja ∧ SanierungsplanAntrag.zurueckweisen .ja .ja true none = .besteht ∧ SanierungsplanAntrag.zurueckweisen .ja .nein true none = .ausgeschlossen ∧ SanierungsplanTagsatzung.vertagen (.eineMehrheit true false) = .besteht := by
  decide

/-- **Frage:** Ein Gläubiger verlangt nach dem Sanierungsplan 50.000 Euro, ich schulde ihm höchstens 30.000. Muss ich die Quote von 50.000 zahlen, damit nichts passiert?
    **Antwort:** Nein. Beantragen Sie beim Insolvenzgericht, dass es die Höhe vorläufig feststellt (§ 156b Insolvenzordnung). Hinterlegen Sie die Quote dieses Betrags bei Gericht, sobald sie fällig ist; dann kann die alte Schuld nicht wieder aufleben. Stellt sich später heraus, dass Sie mehr schulden, müssen Sie den Rest nachzahlen. Zahlen Sie nicht einfach weniger ohne Entscheidung des Gerichts, das ist riskant. -/
theorem frage_hoehe_strittig :
    SanierungsplanVerzug.vorlaeufigFeststellen true false true = .besteht ∧ SanierungsplanVerzug.geschuetzt true (some 3000000) 200 (.erlag 600000) = .besteht ∧ SanierungsplanVerzug.geschuetzt true none 200 (.erlag 600000) = .nichtGeregelt ∧ SanierungsplanVerzug.nachKlaerung 5000000 200 200 600000 = (400000, 0) := by
  decide

/-- **Frage:** Ein Treuhänder überwacht meinen Sanierungsplan. Ich habe alles bezahlt. Endet die Überwachung von selbst?
    **Antwort:** Nein. Sie oder der Treuhänder müssen bei Gericht beantragen, dass sie für beendet erklärt wird, und glaubhaft machen, dass alles bezahlt ist (§ 157d Insolvenzordnung). Der Antrag muss spätestens 14 Tage nach dem letzten Zahlungstermin des Plans da sein, sonst wird die Überwachung eingestellt (§ 157e). Legen Sie die Zahlungsbelege bei. -/
theorem frage_ueberwachung_ende :
    SanierungsplanUeberwachung.beenden .schuldner .ja .nein = .besteht ∧ SanierungsplanUeberwachung.einstellen ⟨2027, 6, 16⟩ (.keinErfolgreicherAntrag ⟨2027, 6, 1⟩ none false) = .ja ∧ SanierungsplanUeberwachung.einstellen ⟨2027, 6, 16⟩ (.keinErfolgreicherAntrag ⟨2027, 6, 1⟩ (some ⟨2027, 6, 15⟩) false) = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.InsolvenzSanierungsplan

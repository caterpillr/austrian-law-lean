import AustrianLawLean.IO.Auslandsvermoegen
import AustrianLawLean.IO.InsolvenzBanken

/-!
# Fragen zur Insolvenz mit Bezug zu Staaten außerhalb der EU und zu Banken

§§ 221 bis 251 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Für Staaten der EU außer Dänemark gilt meist die EU-Insolvenzverordnung. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzAusland

open _root_.AustrianLawLean.IO

/-- **Frage:** Ich gehe in Österreich in Privatkonkurs und habe eine kleine Wohnung in Bosnien. Gehört die auch dazu?
    **Antwort:** Ja. Die österreichische Insolvenz erfasst auch Vermögen im Ausland (§ 237 Insolvenzordnung). Geben Sie die Wohnung an und helfen Sie dem Verwalter beim Verkauf, etwa mit einer Vollmacht. Wer sich beharrlich und ohne guten Grund weigert, riskiert Haft. Anders ist es nur, wenn Ihr Lebensmittelpunkt in Bosnien liegt und dort schon ein Insolvenzverfahren über die Wohnung läuft. -/
theorem frage_wohnung_bosnien :
    let a : Auslandsvermoegen.Ausland := ⟨.nein, .nein, .nein⟩
    a.erfasst = .ja ∧ a.haft .ja .ja .nein = .besteht ∧ a.haft .ja .ja .ja = .ausgeschlossen ∧ (⟨.ja, .ja, .ja⟩ : Auslandsvermoegen.Ausland).erfasst = .nein := by
  decide

/-- **Frage:** Mein Schuldner ist in Österreich insolvent. Ich habe danach sein Konto in der Schweiz pfänden lassen und 10.000 Euro bekommen. Darf ich das Geld behalten?
    **Antwort:** Nein. Sie müssen es an die Insolvenzmasse herausgeben und dürfen nur Ihre notwendigen Kosten abziehen, bei 1.500 Euro Kosten also 8.500 Euro (§ 237 Insolvenzordnung). Behalten dürfen Sie das Geld, wenn Sie es schon vor der Eröffnung bekommen haben oder ein Pfandrecht am Konto hatten; dann ist aber eine Anfechtung möglich. Melden Sie Ihre Forderung jedenfalls beim österreichischen Gericht an. -/
theorem frage_konto_schweiz_gepfaendet :
    let a : Auslandsvermoegen.Ausland := ⟨.nein, .nein, .nein⟩
    a.herausgeben .verwertung true 1000000 150000 = some 850000 ∧ a.herausgeben .verwertung false 1000000 150000 = some 0 ∧ a.herausgeben (.sicherheit .verwerten) true 1000000 150000 = some 0 ∧ InsolvenzAnwendbaresRecht.behaelt .besteht .ja = .ausgeschlossen := by
  decide

/-- **Frage:** Ich klage in Wien eine Schweizer Firma auf Zahlung. Jetzt ist sie in der Schweiz in Konkurs. Geht mein Prozess weiter?
    **Antwort:** Nein, er steht still. Der Schweizer Konkurs wird in Österreich anerkannt, wenn die Firma ihren Mittelpunkt dort hat, und für den Prozess gilt österreichisches Recht (§§ 7, 231, 240 Insolvenzordnung; so der Oberste Gerichtshof). Melden Sie Ihre Forderung in der Schweiz an und beachten Sie die Frist dort. Hat die Firma die Insolvenz erst beantragt, läuft der Prozess weiter. Endet der Konkurs, müssen Sie die Fortsetzung beantragen. -/
theorem frage_prozess_schweizer_konkurs :
    InsolvenzAnerkennung.schweiz.unterbricht .anmeldeforderung = .ja ∧ ({ InsolvenzAnerkennung.schweiz with mittelpunktDort := .nein }).unterbricht .anmeldeforderung = .nein ∧ ({ InsolvenzAnerkennung.schweiz with eroeffnet := false }).unterbricht .anmeldeforderung = .nein ∧ InsolvenzAnwendbaresRecht.massgebend "Schweiz" (.rechtsstreit "Österreich") = "Österreich" := by
  decide

/-- **Frage:** Die Schweizer Firma, die mir Geld schuldet, ist dort in Konkurs. Sie hat aber ein Grundstück in Bregenz. Kann es in Österreich ein eigenes Insolvenzverfahren geben?
    **Antwort:** Ja. Das Schweizer Verfahren hindert das nicht, und Vermögen in Österreich genügt für die Zuständigkeit (§§ 63, 240 Insolvenzordnung). Ist das österreichische Verfahren eröffnet, wirkt das Schweizer hier nicht mehr. Sie müssen als Gläubiger Ihre Forderung und die Zahlungsunfähigkeit glaubhaft machen, und das Vermögen muss die Kosten decken. Lassen Sie sich vorher anwaltlich beraten. -/
theorem frage_grundstueck_bregenz :
    Insolvenzgericht.zustaendig (⟨[], [], [], ["Bregenz"]⟩ : Insolvenzgericht.Orte String) = some (.vermoegen, ["Bregenz"]) ∧ InsolvenzAnerkennung.schweiz.anerkannt = .ja ∧ ({ InsolvenzAnerkennung.schweiz with verfahrenInOesterreich := true }).anerkannt = .nein := by
  decide

/-- **Frage:** Ich habe eine Rechnung an eine Schweizer Firma bezahlt und wusste nicht, dass sie schon in Konkurs war. Muss ich noch einmal zahlen?
    **Antwort:** Nein, wenn Sie davon wirklich nichts wussten (§ 235 Insolvenzordnung). War der Konkurs in Österreich noch nicht bekannt gemacht, muss man Ihnen das Wissen beweisen. Haben Sie nach der Bekanntmachung gezahlt, müssen Sie beweisen, dass Sie nichts wussten. Zahlen Sie ab jetzt nur noch an den Konkursverwalter. -/
theorem frage_rechnung_schweizer_firma :
    let b := some (⟨2027, 5, 10⟩ : Grundlagen.Datum)
    InsolvenzAnwendbaresRecht.befreit .wussteNicht b ⟨2027, 5, 20⟩ = .ja ∧ InsolvenzAnwendbaresRecht.befreit .unbewiesen none ⟨2027, 5, 20⟩ = .ja ∧ InsolvenzAnwendbaresRecht.befreit .unbewiesen b ⟨2027, 5, 9⟩ = .ja ∧ InsolvenzAnwendbaresRecht.befreit .unbewiesen b ⟨2027, 5, 20⟩ = .nein ∧ InsolvenzAnwendbaresRecht.befreit .wusste none ⟨2027, 5, 20⟩ = .nein := by
  decide

/-- **Frage:** Ich arbeite in Österreich für eine Schweizer Firma, die jetzt in Konkurs ist. Gilt für meinen Arbeitsvertrag jetzt Schweizer Recht?
    **Antwort:** Nein, wenn für Ihren Vertrag bisher österreichisches Recht galt; dann bleibt es dabei, auch bei der Frage, wie er enden kann (§ 227 Insolvenzordnung). Wie Ihre offenen Löhne angemeldet und verteilt werden, bestimmt aber Schweizer Recht. Gehen Sie sofort zur Arbeiterkammer: Vielleicht bekommen Sie Insolvenz-Entgelt, dafür gibt es eine Frist. -/
theorem frage_arbeit_schweizer_firma :
    let r := InsolvenzAnwendbaresRecht.massgebend "Schweiz"
    r (.arbeitsvertrag "Österreich") = "Österreich" ∧ r (.liste .anmeldung) = "Schweiz" ∧ r (.liste .verteilung) = "Schweiz" := by
  decide

/-- **Frage:** Der Eigentümer meiner Mietwohnung in Wien ist eine Firma aus Liechtenstein, die insolvent ist. Kann mir deshalb nach ausländischem Recht gekündigt werden?
    **Antwort:** Nein. Was die Insolvenz für Ihren Mietvertrag bedeutet, richtet sich allein nach österreichischem Recht, weil die Wohnung in Österreich liegt (§ 225 Insolvenzordnung). Fragen Sie nach, an wen Sie die Miete jetzt zahlen müssen, und lassen Sie sich die Bestellung des Verwalters zeigen. Er muss sie mit einer beglaubigten Urkunde nachweisen, auf Verlangen mit deutscher Übersetzung. Hilfe bekommen Sie bei einer Mietervereinigung. -/
theorem frage_miete_auslaendischer_eigentuemer :
    InsolvenzAnwendbaresRecht.massgebend "Liechtenstein" (.immobilienvertrag "Österreich") = "Österreich" ∧ InsolvenzAnerkennung.ausgewiesen .beglaubigteAbschrift true true = true ∧ InsolvenzAnerkennung.ausgewiesen .anderes false false = false ∧ InsolvenzAnerkennung.ausgewiesen .beglaubigteAbschrift true false = false := by
  decide

/-- **Frage:** Ich habe bei einem Schweizer Händler ein Auto auf Raten gekauft, es steht schon bei mir in Linz. Jetzt ist er in Konkurs. Verliere ich das Auto?
    **Antwort:** Nein. War es bei der Eröffnung schon geliefert und in Österreich, bleibt Ihr Vertrag aufrecht, und Sie können mit der letzten Rate Eigentümer werden (§ 224 Insolvenzordnung). Zahlen Sie die Raten pünktlich weiter, aber an den Verwalter. War das Auto noch nicht geliefert, gilt das nicht. -/
theorem frage_auto_schweizer_haendler :
    InsolvenzAnwendbaresRecht.kaufGeschuetzt (.verkaeufer true) "Schweiz" "Österreich" = .besteht ∧ InsolvenzAnwendbaresRecht.kaufGeschuetzt (.verkaeufer false) "Schweiz" "Österreich" = .nichtGeregelt := by
  decide

/-- **Frage:** Meine Bank kommt aus Deutschland und hat eine Filiale in Wien. Wo läuft das Verfahren, wenn sie pleitegeht?
    **Antwort:** In Deutschland, weil sie dort zugelassen ist; ein österreichisches Gericht darf es nicht eröffnen (§ 244 Insolvenzordnung). Die deutsche Entscheidung gilt in Österreich vom selben Tag an (§ 250). Melden Sie Ihre Forderung dort an, sobald Sie die Verständigung bekommen. Fragen Sie außerdem gleich bei der deutschen Einlagensicherung nach. -/
theorem frage_deutsche_bank_pleite :
    InsolvenzBanken.Herkunft.andererEwrStaat.gerichtInOesterreich = .ausgeschlossen ∧ InsolvenzBanken.Herkunft.oesterreich.gerichtInOesterreich = .besteht ∧ InsolvenzBanken.gilt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true := by
  decide

/-- **Frage:** Ich lebe in Italien und habe Geld bei einer österreichischen Bank, die insolvent ist. Muss ich meine Forderung auf Deutsch anmelden?
    **Antwort:** Nein, Sie dürfen auf Italienisch anmelden (§ 249 Insolvenzordnung). Darüber muss aber auf Deutsch stehen: „Anmeldung einer Forderung“. Bei einer Bank kann eine Übersetzung verlangt werden; dann schicken Sie sie nach. Kennt das Gericht Ihre Adresse, bekommen Sie das Edikt mit der Frist zugeschickt; warten Sie nicht darauf, sondern sehen Sie in der Insolvenzdatei nach. -/
theorem frage_anmeldung_italienisch :
    InsolvenzBanken.fremdspracheGenuegt .bank .andererEwrStaat true false = .besteht ∧ InsolvenzBanken.fremdspracheGenuegt .bank .andererEwrStaat false false = .offen ∧ InsolvenzBanken.fremdspracheGenuegt .bank .andererEwrStaat true true = .offen ∧ InsolvenzBanken.einzelnZustellen .andererEwrStaat true = .besteht := by
  decide

end AustrianLawLean.Fragen.InsolvenzAusland

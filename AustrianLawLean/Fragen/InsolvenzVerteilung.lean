import AustrianLawLean.IO.Entlohnungsverfahren
import AustrianLawLean.IO.Masseunzulaenglichkeit
import AustrianLawLean.IO.Pfandverwertung
import AustrianLawLean.IO.Schlussverteilung
import AustrianLawLean.IO.Unternehmensfortfuehrung
import AustrianLawLean.IO.Verfahrensaufhebung
import AustrianLawLean.IO.Verwertungsgeschaefte

/-!
# Fragen zu Verkauf, Verteilung und Ende des Insolvenzverfahrens

§§ 114 bis 139 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzVerteilung

open _root_.AustrianLawLean.IO

/-- **Frage:** Mein Kunde ist in Konkurs. Meine Forderung über 10.000 Euro ist anerkannt. Wann bekomme ich Geld, und kann ich nachprüfen, ob die Verteilung stimmt?
    **Antwort:** Geld gibt es erst nach der Tagsatzung, in der die Forderungen geprüft werden, und erst, wenn genug da ist (§ 128 Insolvenzordnung). Oft wird nur einmal am Ende verteilt. Sie bekommen dann einen Prozentsatz Ihrer Forderung, die Quote.
    Vor der letzten Verteilung legt der Verwalter dem Gericht einen Entwurf vor. Das Gericht verständigt Sie, und Sie haben 14 Tage Zeit, ihn einzusehen und schriftlich zu sagen, was falsch ist (§ 130). Nützen Sie diese Frist: Ist der Entwurf einmal rechtskräftig genehmigt, können Sie seine Fehler nicht mehr geltend machen. Die Genehmigung steht in der Insolvenzdatei; einzeln verständigt werden Sie nur, wenn jemand mit Einwänden Erfolg hatte oder Ihre eigenen verworfen wurden. -/
theorem frage_wann_quote :
    Verteilung.verteilen ⟨2027, 6, 10⟩ ⟨2027, 6, 9⟩ .ja = .ausgeschlossen ∧ Verteilung.verteilen ⟨2027, 6, 10⟩ ⟨2027, 9, 1⟩ .ja = .besteht ∧ Verteilung.weg .ja false false true = .entwurf ∧ Verteilung.erinnern .insolvenzglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 15⟩ = .besteht ∧ Verteilung.erinnern .insolvenzglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 16⟩ = .ausgeschlossen ∧
    Verfahrensaufhebung.rekurs (.glaeubiger true true) = .ausgeschlossen ∧ Verteilung.glaeubigerVerstaendigen false false = .ausgeschlossen ∧ Verteilung.glaeubigerVerstaendigen true false = .besteht := by
  decide +kernel

/-- **Frage:** Der Verwalter bestreitet meine Forderung, ich habe geklagt. Jetzt soll verteilt werden. Gehe ich leer aus?
    **Antwort:** Nein, wenn Ihre Klage spätestens an dem Tag bei Gericht war, an dem der Verwalter die Verteilung beantragt hat. Ihr Anteil wird dann bei Gericht hinterlegt, bis über die Klage entschieden ist (§§ 131, 133 Insolvenzordnung). Dasselbe gilt, solange Ihre Klagefrist noch läuft. Die letzte Verteilung muss warten, bis Ihr Prozess zu Ende ist (§ 136).
    Prüfen Sie, ob der hinterlegte Betrag im Verteilungsentwurf steht. Fehlt er, wenden Sie sich binnen 14 Tagen ab der Verständigung schriftlich an das Insolvenzgericht. Haben Sie zu spät geklagt, zählt Ihre Forderung bei dieser Verteilung nicht, und Sie bekommen das auch später nicht voraus ersetzt (§ 134 Abs 2). -/
theorem frage_klage_laeuft :
    let b : Verteilung.Bestritten := ⟨false, ⟨2027, 6, 10⟩, some ⟨2027, 6, 1⟩⟩
    Verteilung.anteilBestritten b ⟨2027, 9, 1⟩ 50000 = some (0, 50000) ∧ Verteilung.anteilBestritten { b with klage := none } ⟨2027, 6, 5⟩ 50000 = some (0, 50000) ∧ Verteilung.anteilBestritten { b with klage := some ⟨2027, 9, 2⟩ } ⟨2027, 9, 1⟩ 50000 = some (0, 0) ∧ Verteilung.erlegen .bestritten = true ∧
    Schlussverteilung.schlussverteilung ⟨true, true, true, true, [.klageAnhaengig]⟩ = .ausgeschlossen ∧ Verteilung.vorausCent 1000000 10000000 500000 true = 0 := by
  decide

/-- **Frage:** Ich habe meine Forderung erst angemeldet, als schon 5 Prozent an die anderen Gläubiger verteilt waren. Bekomme ich diese 5 Prozent noch?
    **Antwort:** Ja, wenn noch einmal verteilt wird und genug Geld da ist. Sie können verlangen, dass Sie dabei zuerst so viel bekommen wie die anderen schon haben (§ 134 Insolvenzordnung). Bei 10.000 Euro Forderung sind das 500 Euro. Erst dann wird der Rest gleichmäßig verteilt.
    Das geschieht nicht von selbst: Verlangen Sie es ausdrücklich beim Insolvenzverwalter. Gibt es keine weitere Verteilung, bekommen Sie in diesem Verfahren nichts. -/
theorem frage_verteilung_verpasst : Verteilung.vorausCent 1000000 10000000 500000 false = 50000 := by
  decide

/-- **Frage:** Mein Privatkonkurs ist seit zwei Jahren mit einem Zahlungsplan beendet. Jetzt erfahre ich von einer alten Lebensversicherung aus der Zeit davor. Darf ich das Geld behalten?
    **Antwort:** Meist nicht. Was Ihnen schon gehörte, bevor der Zahlungsplan angenommen wurde, war für die Gläubiger bestimmt. Das Gericht kann es noch Jahre später verteilen lassen, zusätzlich zu den Raten (§ 138 Insolvenzordnung). Dass die Versicherung erst jetzt ausgezahlt wird, ändert daran nichts. Was Sie danach selbst eingezahlt haben, zählt nicht dazu.
    Melden Sie die Versicherung dem Insolvenzgericht, und geben Sie das Geld nicht aus. Bei einem kleinen Betrag kann das Gericht ihn Ihnen lassen; weisen Sie darauf hin. Anders ist es nach einem Sanierungsplan, der nur eine Quote verspricht: Dort gibt es keine solche Verteilung. Hat jemand Vermögen verschwiegen, drohen aber andere Folgen. Lassen Sie sich von der staatlich anerkannten Schuldenberatung kostenlos beraten. -/
theorem frage_vergessene_versicherung :
    let n := fun d => Schlussverteilung.nachtragsverteilung .zahlungsplan (Schlussverteilung.nochMasse d ⟨2027, 3, 10⟩ false)
    n ⟨2015, 5, 1⟩ = .besteht ∧ n ⟨2027, 4, 1⟩ = .nichtGeregelt ∧ Schlussverteilung.nachtragsverteilung .sanierungsplan .ja = .ausgeschlossen ∧ Schlussverteilung.demSchuldnerLassen .ja = .besteht := by
  decide

/-- **Frage:** Ich beliefere eine insolvente Firma. In der Insolvenzdatei steht jetzt, dass das Geld nicht für alle Masseforderungen reicht. Werde ich noch bezahlt?
    **Antwort:** Das hängt davon ab, wann Sie geliefert haben. Für frühere Lieferungen darf der Verwalter vorerst nichts zahlen; Sie bekommen am Ende, was übrig bleibt (§ 124a Insolvenzordnung). Was er danach bestellt, weil er es für die Verwaltung oder den Verkauf braucht, muss er sofort bezahlen.
    Auch das ist nicht sicher: Reicht das Geld nicht einmal für die neuen Rechnungen, wird der Reihe nach bezahlt, wie sie fällig werden. Liefern Sie daher nur gegen Vorauszahlung oder gegen Zahlung bei Übergabe. Für alte Forderungen können Sie jetzt auch nicht pfänden. Zahlt der Verwalter eine neue nicht, können Sie das Gericht um Abhilfe bitten oder klagen (§ 124). -/
theorem frage_masse_reicht_nicht :
    Masseunzulaenglichkeit.sofortZahlen .davor = .ausgeschlossen ∧ Masseunzulaenglichkeit.sofortZahlen (.danach .ja) = .besteht ∧ Masseunzulaenglichkeit.neueBezahlen 1000000 [700000, 600000] = ([700000, 300000], 0) ∧ Masseunzulaenglichkeit.pfandrechtMoeglich (some ⟨2027, 6, 1⟩) none ⟨2027, 6, 10⟩ .nein = .ausgeschlossen ∧
    Masseunzulaenglichkeit.schritt true .abhilfe = .besteht ∧ Masseunzulaenglichkeit.schritt true .klage = .besteht := by
  decide

/-- **Frage:** Die Firma, in der ich arbeite, ist in Konkurs gegangen. Wird sie jetzt sofort zugesperrt?
    **Antwort:** Nicht automatisch. Der Verwalter muss den Betrieb grundsätzlich bis zur Berichtstagsatzung weiterführen, die spätestens 90 Tage nach der Eröffnung stattfindet. Das gilt nicht, wenn die Gläubiger dadurch offenkundig mehr verlieren (§ 114a Insolvenzordnung). Zusperren darf er nur, wenn das Gericht es bewilligt. Das Gericht bewilligt es, wenn der Verlust der Gläubiger sonst sehr wahrscheinlich steigt oder der Betrieb gar nicht weitergehen kann, etwa ohne Gewerbeberechtigung (§ 115).
    Haftet jemand schriftlich und in ausreichender Höhe für die Verluste, wird aus dem ersten Grund nicht geschlossen. Eine Schließung steht in der Insolvenzdatei. Ab dann laufen kurze Fristen für das Ende Ihres Arbeitsverhältnisses (§ 25). Lassen Sie sich sofort von Arbeiterkammer oder Gewerkschaft beraten, auch wegen des Insolvenz-Entgelts. Kündigen Sie nicht selbst, ohne vorher zu fragen. -/
theorem frage_wird_zugesperrt :
    Unternehmensfortfuehrung.fortzufuehren .nein = .besteht ∧ Unternehmensfortfuehrung.fortzufuehren .ja = .nichtGeregelt ∧ Unternehmensfortfuehrung.schliessenOderOeffnen false = .ausgeschlossen ∧ Unternehmensfortfuehrung.schliessungErlaubt .ja .nein .nein = .besteht ∧ Unternehmensfortfuehrung.schliessungErlaubt .ja .ja .nein = .ausgeschlossen ∧ Unternehmensfortfuehrung.schliessungErlaubt .nein .nein .ja = .besteht := by
  decide

/-- **Frage:** Ich bin in Konkurs. Der Verwalter will mein Haus an einen Bekannten verkaufen, ohne Versteigerung. Muss ich das hinnehmen?
    **Antwort:** Ein Verkauf ohne Versteigerung ist erlaubt, aber nicht über Nacht. Er muss vorher öffentlich bekannt gemacht werden, und das Gericht muss ihn genehmigen; gibt es einen Gläubigerausschuss, auch dieser (§ 117 Insolvenzordnung). Zwischen dem Beginn der Bekanntmachung und der Genehmigung müssen mindestens 14 Tage liegen, bei drohendem Wertverlust acht.
    Vorher muss der Verwalter Ihnen sagen, was er an wen zu welchem Preis verkaufen will, und Ihnen eine Frist für Ihre Meinung geben (§ 118). Nützen Sie sie: Liegt der Preis zu niedrig, nennen Sie Belege oder andere Interessenten, und schicken Sie das auch dem Gericht. Hat eine Bank ein Pfandrecht am Haus, muss sie verständigt werden und kann glaubhaft machen, dass eine Versteigerung mehr bringt (§ 120). Gegen die Genehmigung können Sie Rekurs erheben; die Frist ist kurz, holen Sie sofort Rat. -/
theorem frage_hausverkauf :
    let o := fun gericht g => Verwertungsgeschaefte.ordnungsgemaessGenehmigt .liegenschaft none gericht (some ⟨2027, 6, 1⟩) g .nein
    o true ⟨2027, 6, 14⟩ = .nein ∧ o true ⟨2027, 6, 16⟩ = .ja ∧ o false ⟨2027, 6, 16⟩ = .nein ∧ Verwertungsgeschaefte.ordnungsgemaessGenehmigt .liegenschaft none true none ⟨2027, 6, 16⟩ .nein = .nein ∧ Verwertungsgeschaefte.wartefristVorbei (some ⟨2027, 6, 1⟩) ⟨2027, 6, 10⟩ .ja = .ja ∧
    ({ wesentlichePunkte := .nein, aufgefordertMitFrist := true, hindernis := .nein, gemeldet := true } : Verwertungsgeschaefte.Anhoerung).richtig = .nein := by
  decide +kernel

/-- **Frage:** Der Konkurs einer Einzelunternehmerin, die mir 6.000 Euro schuldet, wurde „mangels Vermögens“ aufgehoben. Ist meine Forderung damit erledigt?
    **Antwort:** Nein. Das heißt nur, dass das Geld nicht einmal für die Kosten des Verfahrens gereicht hat (§ 123a Insolvenzordnung). Sie können wieder den ganzen Betrag verlangen und auch in Vermögen Exekution führen, das die Schuldnerin später erwirbt (§ 60). Dasselbe gilt für den Rest, wenn am Ende eines Konkurses nur eine Quote ausgezahlt wurde.
    Wurde Ihre Forderung im Verfahren festgestellt und von der Schuldnerin nicht ausdrücklich bestritten, wirkt die Eintragung wie ein Urteil (§ 61). Sonst brauchen Sie erst eines; achten Sie auf die Verjährung. Bei einer GmbH hilft das meist wenig, weil sie nach so einem Verfahren in der Regel aufgelöst und gelöscht wird. -/
theorem frage_mangels_vermoegens :
    Verfahrensaufhebung.mangelsVermoegens .nein .nein = .besteht ∧ Verfahrensaufhebung.mangelsVermoegens .nein .ja = .nichtGeregelt ∧ AufhebungWirkungen.zugriff .sonst (.insolvenz true) = .ganzerRest ∧ AufhebungWirkungen.zugriff .sonst (.insolvenz false) = .ganzerRest := by
  decide

/-- **Frage:** Ich bin in Konkurs, und meine Familie würde meine Schulden bezahlen. Kann das Verfahren vorzeitig enden, auch wenn ein Gläubiger dagegen ist?
    **Antwort:** Ja. Nach dem Ende der Anmeldefrist hebt das Gericht das Verfahren auf, wenn alle Gläubiger, die angemeldet haben, und alle Massegläubiger zustimmen (§ 123b Insolvenzordnung). Wer voll bezahlt ist, muss nicht mehr zustimmen. Es genügt also, diesen Gläubiger zu bezahlen. Zu den Massegläubigern gehören auch die Kosten des Verfahrens und des Verwalters.
    Das Geld nur beim Verwalter zu hinterlegen reicht nicht, wenn die Forderung unstrittig und fällig ist. Bei einer bestrittenen oder bedingten Forderung kann es genügen. Die Zinsen seit der Eröffnung hindern das Ende nicht, der Gläubiger kann sie aber danach noch von Ihnen verlangen. Klären Sie die genauen Beträge vorher mit dem Verwalter. -/
theorem frage_familie_zahlt :
    let ja : Verfahrensaufhebung.Glaeubiger := ⟨true, false, false, .klar⟩
    let nein : Verfahrensaufhebung.Glaeubiger := ⟨false, false, false, .klar⟩
    let m := Verfahrensaufhebung.mitEinverstaendnis ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩
    m [ja, nein] = .nichtGeregelt ∧ m [ja, { nein with bezahlt := true }] = .besteht ∧ m [ja, { nein with sichergestellt := true }] = .nichtGeregelt ∧ m [ja, { nein with sichergestellt := true, stand := .bedingt }] = .besteht ∧ Verfahrensaufhebung.bezahltUndOffen 1000000 40000 1000000 = (true, 40000) := by
  decide

end AustrianLawLean.Fragen.InsolvenzVerteilung

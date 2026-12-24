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
    **Antwort:** Offen ist der Zeitpunkt, aber nachprüfen können Sie die Verteilung. Geld gibt es erst nach der Tagsatzung, in der die Forderungen geprüft werden, und erst, wenn genug da ist (§ 128 Insolvenzordnung). Vor der letzten Verteilung legt der Verwalter einen Entwurf vor, und das Gericht verständigt Sie. Dann haben Sie 14 Tage Zeit, ihn einzusehen und schriftlich zu sagen, was falsch ist (§ 130). Nützen Sie diese Frist, denn nach der rechtskräftigen Genehmigung ist es zu spät. -/
theorem frage_wann_quote :
    Verteilung.verteilen ⟨2027, 6, 10⟩ ⟨2027, 6, 9⟩ .ja = .ausgeschlossen ∧ Verteilung.verteilen ⟨2027, 6, 10⟩ ⟨2027, 9, 1⟩ .ja = .besteht ∧ Verteilung.weg .ja false false true = .entwurf ∧ Verteilung.erinnern .insolvenzglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 15⟩ = .besteht ∧ Verteilung.erinnern .insolvenzglaeubiger (some ⟨2027, 6, 1⟩) ⟨2027, 6, 16⟩ = .ausgeschlossen ∧
    Verfahrensaufhebung.rekurs (.glaeubiger true true) = .ausgeschlossen ∧ Verteilung.glaeubigerVerstaendigen false false = .ausgeschlossen ∧ Verteilung.glaeubigerVerstaendigen true false = .besteht := by
  decide +kernel

/-- **Frage:** Der Verwalter bestreitet meine Forderung, ich habe geklagt. Jetzt soll verteilt werden. Gehe ich leer aus?
    **Antwort:** Nein, wenn Ihre Klage spätestens an dem Tag bei Gericht war, an dem der Verwalter die Verteilung beantragt hat. Ihr Anteil wird dann bei Gericht hinterlegt, bis entschieden ist (§§ 131, 133 Insolvenzordnung); dasselbe gilt, solange Ihre Klagefrist noch läuft. Ob auch die letzte Verteilung schon vor dem Ende Ihres Prozesses stattfinden darf, ist nicht ganz geklärt (§ 136). Prüfen Sie, ob der hinterlegte Betrag im Verteilungsentwurf steht. Fehlt er, schreiben Sie binnen 14 Tagen ab der Verständigung an das Insolvenzgericht. -/
theorem frage_klage_laeuft :
    let b : Verteilung.Bestritten := ⟨false, ⟨2027, 6, 10⟩, some ⟨2027, 6, 1⟩⟩
    Verteilung.anteilBestritten b ⟨2027, 9, 1⟩ 50000 = some (0, 50000) ∧ Verteilung.anteilBestritten { b with klage := none } ⟨2027, 6, 5⟩ 50000 = some (0, 50000) ∧ Verteilung.anteilBestritten { b with klage := some ⟨2027, 9, 2⟩ } ⟨2027, 9, 1⟩ 50000 = some (0, 0) ∧ Verteilung.erlegen .bestritten = true ∧
    Schlussverteilung.schlussverteilung ⟨true, true, true, true, [.klageAnhaengig false]⟩ = .offen ∧ Verteilung.vorausCent 1000000 10000000 500000 true = 0 := by
  decide

/-- **Frage:** Ich habe meine Forderung erst angemeldet, als schon 5 Prozent an die anderen Gläubiger verteilt waren. Bekomme ich diese 5 Prozent noch?
    **Antwort:** Ja, wenn noch einmal verteilt wird und genug Geld da ist. Sie bekommen dann zuerst so viel, wie die anderen schon haben (§ 134 Insolvenzordnung). Bei 10.000 Euro Forderung sind das 500 Euro. Verlangen Sie es ausdrücklich beim Insolvenzverwalter. Gibt es keine weitere Verteilung, bekommen Sie in diesem Verfahren nichts. -/
theorem frage_verteilung_verpasst : Verteilung.vorausCent 1000000 10000000 500000 false = 50000 := by
  decide

/-- **Frage:** Mein Privatkonkurs ist seit zwei Jahren mit einem Zahlungsplan beendet. Jetzt erfahre ich von einer alten Lebensversicherung aus der Zeit davor. Darf ich das Geld behalten?
    **Antwort:** Nein, in der Regel nicht. Was Ihnen schon gehörte, bevor der Zahlungsplan angenommen wurde, kann das Gericht noch Jahre später an die Gläubiger verteilen lassen (§ 138 Insolvenzordnung). Was Sie danach selbst eingezahlt haben, zählt nicht dazu, und einen kleinen Betrag kann Ihnen das Gericht lassen. Melden Sie die Versicherung dem Insolvenzgericht, und geben Sie das Geld nicht aus. Die staatlich anerkannte Schuldenberatung hilft Ihnen kostenlos. -/
theorem frage_vergessene_versicherung :
    let n := fun d => Schlussverteilung.nachtragsverteilung .zahlungsplan (Schlussverteilung.nochMasse d ⟨2027, 3, 10⟩ false)
    n ⟨2015, 5, 1⟩ = .besteht ∧ n ⟨2027, 4, 1⟩ = .nichtGeregelt ∧ Schlussverteilung.nachtragsverteilung .sanierungsplan .ja = .ausgeschlossen ∧ Schlussverteilung.demSchuldnerLassen .ja = .besteht := by
  decide

/-- **Frage:** Ich beliefere eine insolvente Firma. In der Insolvenzdatei steht jetzt, dass das Geld nicht für alle Masseforderungen reicht. Werde ich noch bezahlt?
    **Antwort:** Offen, denn es kommt darauf an, wann Sie geliefert haben. Für frühere Lieferungen darf der Verwalter vorerst nichts zahlen; Sie bekommen am Ende, was übrig bleibt (§ 124a Insolvenzordnung). Was er danach bestellt, weil er es für die Verwaltung oder den Verkauf braucht, muss er sofort bezahlen, aber auch dafür kann das Geld zu wenig sein. Liefern Sie daher nur gegen Vorauszahlung oder Zahlung bei Übergabe. Zahlt er eine neue Rechnung nicht, können Sie das Gericht um Abhilfe bitten oder klagen (§ 124). -/
theorem frage_masse_reicht_nicht :
    Masseunzulaenglichkeit.sofortZahlen .davor = .ausgeschlossen ∧ Masseunzulaenglichkeit.sofortZahlen (.danach .ja) = .besteht ∧ Masseunzulaenglichkeit.neueBezahlen 1000000 [700000, 600000] = ([700000, 300000], 0) ∧ Masseunzulaenglichkeit.pfandrechtMoeglich (some ⟨2027, 6, 1⟩) none ⟨2027, 6, 10⟩ .nein = .ausgeschlossen ∧
    Masseunzulaenglichkeit.schritt true .abhilfe = .besteht ∧ Masseunzulaenglichkeit.schritt true .klage = .besteht := by
  decide

/-- **Frage:** Die Firma, in der ich arbeite, ist in Konkurs gegangen. Wird sie jetzt sofort zugesperrt?
    **Antwort:** Nein, nicht automatisch. Der Verwalter muss den Betrieb meist bis zur Berichtstagsatzung weiterführen, spätestens 90 Tage nach der Eröffnung, und zusperren darf er nur mit Bewilligung des Gerichts (§ 114a Insolvenzordnung). Das Gericht bewilligt es, wenn die Gläubiger sonst sehr wahrscheinlich mehr verlieren oder neue Rechnungen und Löhne voraussichtlich nicht bezahlt werden können (§ 115). Nach einer Schließung laufen kurze Fristen für Ihr Arbeitsverhältnis (§ 25). Kündigen Sie nicht selbst, und fragen Sie sofort Arbeiterkammer oder Gewerkschaft, auch wegen des Insolvenz-Entgelts. -/
theorem frage_wird_zugesperrt :
    Unternehmensfortfuehrung.fortzufuehren .nein = .besteht ∧ Unternehmensfortfuehrung.fortzufuehren .ja = .nichtGeregelt ∧ Unternehmensfortfuehrung.schliessenOderOeffnen false = .ausgeschlossen ∧ Unternehmensfortfuehrung.schliessungErlaubt .ja .nein .nein .nein = .besteht ∧ Unternehmensfortfuehrung.schliessungErlaubt .nein .ja .nein .nein = .besteht ∧ Unternehmensfortfuehrung.schliessungErlaubt .nein .nein .nein .nein = .ausgeschlossen := by
  decide

/-- **Frage:** Ich bin in Konkurs. Der Verwalter will mein Haus an einen Bekannten verkaufen, ohne Versteigerung. Muss ich das hinnehmen?
    **Antwort:** Ja, wenn alle Schritte eingehalten sind. Der Verkauf muss öffentlich bekannt gemacht werden, meist mindestens 14 Tage vor der Genehmigung, und das Gericht muss ihn genehmigen, ebenso der Gläubigerausschuss, wenn es einen gibt (§ 117 Insolvenzordnung). Vorher muss der Verwalter Ihnen sagen, was er an wen zu welchem Preis verkaufen will, und Sie dazu anhören (§ 118). Ist der Preis zu niedrig, schicken Sie Belege oder andere Interessenten auch dem Gericht. Gegen die Genehmigung können Sie Rekurs erheben; die Frist ist kurz, holen Sie sofort Rat. -/
theorem frage_hausverkauf :
    let o := fun gericht g => Verwertungsgeschaefte.ordnungsgemaessGenehmigt .liegenschaft none gericht (some ⟨2027, 6, 1⟩) g .nein
    o true ⟨2027, 6, 14⟩ = .nein ∧ o true ⟨2027, 6, 16⟩ = .ja ∧ o false ⟨2027, 6, 16⟩ = .nein ∧ Verwertungsgeschaefte.ordnungsgemaessGenehmigt .liegenschaft none true none ⟨2027, 6, 16⟩ .nein = .nein ∧ Verwertungsgeschaefte.wartefristVorbei (some ⟨2027, 6, 1⟩) ⟨2027, 6, 10⟩ .ja = .ja ∧
    ({ wesentlichePunkte := .nein, aufgefordertMitFrist := true, zurSitzung := none, hindernis := .nein, gemeldet := true } : Verwertungsgeschaefte.Anhoerung).richtig = .nein := by
  decide +kernel

/-- **Frage:** Der Konkurs einer Einzelunternehmerin, die mir 6.000 Euro schuldet, wurde „mangels Vermögens“ aufgehoben. Ist meine Forderung damit erledigt?
    **Antwort:** Nein. Das heißt nur, dass das Geld nicht einmal für die Kosten des Verfahrens gereicht hat (§ 123a Insolvenzordnung). Sie können wieder den ganzen Betrag verlangen, auch aus Vermögen, das die Schuldnerin später erwirbt (§ 60). Wurde Ihre Forderung im Verfahren festgestellt und von ihr nicht ausdrücklich bestritten, wirkt die Eintragung wie ein Urteil (§ 61). Sonst brauchen Sie erst eines; achten Sie auf die Verjährung. -/
theorem frage_mangels_vermoegens :
    Verfahrensaufhebung.mangelsVermoegens .nein .nein = .besteht ∧ Verfahrensaufhebung.mangelsVermoegens .nein .ja = .nichtGeregelt ∧ AufhebungWirkungen.zugriff .sonst (.insolvenz true) = .ganzerRest ∧ AufhebungWirkungen.zugriff .sonst (.insolvenz false) = .ganzerRest := by
  decide

/-- **Frage:** Ich bin in Konkurs, und meine Familie würde meine Schulden bezahlen. Kann das Verfahren vorzeitig enden, auch wenn ein Gläubiger dagegen ist?
    **Antwort:** Ja, wenn dieser Gläubiger voll bezahlt wird. Nach dem Ende der Anmeldefrist müssen sonst alle Gläubiger zustimmen, die angemeldet haben, und alle Massegläubiger (§ 123b Insolvenzordnung). Zu diesen gehören auch die Kosten des Verfahrens und des Verwalters. Das Geld nur beim Verwalter zu hinterlegen reicht bei einer unstrittigen, fälligen Forderung nach Ansicht des Obersten Gerichtshofs nicht. Zinsen seit der Eröffnung kann der Gläubiger danach noch von Ihnen verlangen. -/
theorem frage_familie_zahlt :
    let ja : Verfahrensaufhebung.Glaeubiger := ⟨true, false, false, .klar⟩
    let nein : Verfahrensaufhebung.Glaeubiger := ⟨false, false, false, .klar⟩
    let m := Verfahrensaufhebung.mitEinverstaendnis ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩
    m [ja, nein] = .nichtGeregelt ∧ m [ja, { nein with bezahlt := true }] = .besteht ∧ m [ja, { nein with sichergestellt := true }] = .nichtGeregelt ∧ m [ja, { nein with sichergestellt := true, stand := .bedingt }] = .besteht ∧ Verfahrensaufhebung.bezahltUndOffen 1000000 40000 1000000 = (true, 40000) := by
  decide

end AustrianLawLean.Fragen.InsolvenzVerteilung

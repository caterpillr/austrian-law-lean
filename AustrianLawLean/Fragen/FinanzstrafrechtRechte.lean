import AustrianLawLean.FinStrG.Beteiligte
import AustrianLawLean.FinStrG.Einleitung
import AustrianLawLean.FinStrG.Untersuchungshaft
import AustrianLawLean.FinStrG.Verteidigung

/-!
# Fragen: Finanzstrafrecht, Rechte von Beschuldigten

Beispielfragen zu §§ 75 bis 88 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtRechte

open FinStrG

/-- **Frage:** Das Amt für Betrugsbekämpfung hat meine Wohnung durchsucht, aber mir nie mitgeteilt, dass ein Finanzstrafverfahren läuft. Darf ich trotzdem schon einen Verteidiger nehmen und die Akten sehen?
    **Antwort:** Ja. Hat die Behörde wegen des Verdachts schon einen Schritt gegen Sie gesetzt, etwa eine Hausdurchsuchung, haben Sie dieselben Rechte wie ein Beschuldigter (§ 75 Finanzstrafgesetz). Einzelne Aktenstücke darf sie bis zum Ende der Ermittlungen
    zurückhalten, wenn die Einsicht die Untersuchung erschweren könnte (§ 79 Abs 3). Interne Entwürfe und Schriftstücke, die berechtigte Interessen anderer verletzen würden, muss sie Ihnen gar nicht zeigen (§ 79 Abs 2). -/
theorem frage_hausdurchsuchung_rechte :
    Beteiligte.hatBeschuldigtenrechte ⟨false, false, true, false⟩ = true ∧ Verteidigung.verteidigerInVerhandlung ⟨2026, 12, 23⟩ ⟨.verteidigerNachStPO, false, false⟩ = .ja ∧
    Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .nein (.sonstiges .nein) true .nein = .ja ∧ Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .nein (.sonstiges .nein) true .ja = .nein := by
  decide +kernel

/-- **Frage:** Gegen mich läuft ein Finanzstrafverfahren. Muss ich begründen, warum ich meinen Akt sehen will?
    **Antwort:** Nein, seit 1. Jänner 2026 nicht mehr (§ 79 Finanzstrafgesetz). Das gilt auch nach dem Ende des Verfahrens. Nicht zeigen muss Ihnen die Behörde ihre internen Entwürfe und Beratungsprotokolle und Schriftstücke, die berechtigte Interessen anderer verletzen würden.
    Solange sie noch ermittelt, darf sie einzelne Stücke vorläufig zurückhalten, wenn die Einsicht die Untersuchung erschweren könnte. Verweigert sie die Einsicht während des Verfahrens, können Sie das erst mit dem Rechtsmittel gegen die Entscheidung bekämpfen. -/
theorem frage_akteneinsicht_begruenden :
    Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .nein (.sonstiges .nein) false .nein = .ja ∧ Beteiligte.akteneinsicht ⟨2025, 12, 31⟩ .beschuldigter true .nein (.sonstiges .nein) false .nein = .nein ∧
    Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .ja .behoerdenintern false .nein = .nein ∧ Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .ja (.sonstiges .ja) false .nein = .nein ∧ Beteiligte.verweigerungGesondertAnfechtbar .laufend = false := by
  decide +kernel

/-- **Frage:** Ich bin als Beschuldigter zur Finanzstrafbehörde geladen und will erst mit meiner Anwältin reden. Darf die Behörde mich trotzdem gleich vernehmen?
    **Antwort:** In der Regel nicht. Seit 1. Jänner 2026 muss sie mit der Vernehmung warten, bis Ihre Verteidigerin da ist (§ 84 Abs 2 Finanzstrafgesetz). Eine Ausnahme gibt es nur, wenn sonst die Ermittlungen erheblich gefährdet oder Beweismittel beeinträchtigt würden.
    Dann muss sie das binnen 24 Stunden begründen, und Sie können Beschwerde an das Bundesfinanzgericht erheben. Sie dürfen in jedem Fall schweigen. -/
theorem frage_auf_verteidigerin_warten :
    Einleitung.aufVerteidigerWarten ⟨2026, 12, 23⟩ Einleitung.musterVernehmung = some .ja ∧ Einleitung.aufVerteidigerWarten ⟨2026, 12, 23⟩ { Einleitung.musterVernehmung with unbedingtErforderlich := .ja } = some .nein ∧ Einleitung.mittelZulaessig .zwangOderTaeuschung = false := by
  decide +kernel

/-- **Frage:** Ich kann mir im Finanzstrafverfahren keinen Anwalt leisten. Bekomme ich einen, den ich nicht zahlen muss?
    **Antwort:** Nur auf Antrag und nur, wenn ein Spruchsenat entscheidet und ein Verteidiger nötig ist, etwa weil der Fall schwierig ist (§ 77 Abs 3 Finanzstrafgesetz). Bei kleineren Beträgen entscheidet ein Senat nur, wenn Sie ihn rechtzeitig verlangen, nach einer
    Strafverfügung schon im Einspruch. Sind Sie besonders schutzbedürftig, etwa weil Sie sich wegen einer psychischen Krankheit nicht selbst verteidigen können, gilt der Verteidiger seit 2026 jedenfalls als nötig. Stellen Sie den Antrag, solange eine Frist läuft, beginnt sie neu, sobald der Verteidiger bestellt oder der Antrag
    abgewiesen ist. Geht es um Festnahme oder Untersuchungshaft, genügt es, dass Sie sich keinen Anwalt leisten können und den Antrag stellen. Für Jugendliche gelten eigene Regeln (§ 180). -/
theorem frage_kein_geld_fuer_anwalt :
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ Verteidigung.musterHilfe = some .ja ∧ Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with organ := .finanzstrafbehoerde } = some .nein ∧
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with organ := .spruchsenatAufAntrag } = some .ja ∧ Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with antrag := false } = some .nein ∧
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with organ := .finanzstrafbehoerde, haftentscheidung := true, interesseRechtspflege := .nein } = some .ja ∧
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with interesseRechtspflege := .nein, schutzbeduerftig := .ja } = some .ja ∧ Verteidigung.fristEndeMitAntrag AVG.Fristen.kalender2026 (.monate 1) ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (some ⟨2026, 4, 20⟩) = some ⟨2026, 5, 20⟩ := by
  decide +kernel

/-- **Frage:** Ich habe Selbstanzeige erstattet, aber die Steuer noch nicht nachgezahlt. Darf die Behörde trotzdem ein Finanzstrafverfahren einleiten?
    **Antwort:** Ja. Nur eine Selbstanzeige, die sicher straffrei macht, verhindert das Verfahren (§ 82 Abs 3 Finanzstrafgesetz, Verwaltungsgerichtshof 2010/16/0073). Straffrei können Sie aber noch werden, solange die Zahlungsfrist läuft: Sie beträgt einen Monat. Bei Abgaben, die
    Sie selbst berechnen (etwa Umsatzsteuer), beginnt sie mit der Selbstanzeige, sonst mit dem Bescheid über die Abgabe. Mit einer Zahlungserleichterung kann sie bis zu zwei Jahre dauern (§ 29 Abs 2). Zahlen Sie nicht rechtzeitig, macht die Selbstanzeige nicht straffrei. Gegen die Mitteilung,
    dass ein Verfahren eingeleitet ist, gibt es seit 2016 kein eigenes Rechtsmittel. Dass Sie straffrei sind, können Sie im Verfahren selbst vorbringen. -/
theorem frage_selbstanzeige_und_verfahren :
    Einleitung.folge { Einleitung.musterPruefung with selbstanzeige := Einleitung.ausSelbstanzeige (.nichtStraffrei .zahlungFehlt) } = .einleiten ∧ Einleitung.folge { Einleitung.musterPruefung with selbstanzeige := .offen } = .einleiten ∧
    Einleitung.folge { Einleitung.musterPruefung with selbstanzeige := Einleitung.ausSelbstanzeige .straffrei } = .absehen ∧ Einleitung.verstaendigungsform ⟨2026, 12, 23⟩ true false = some .mitteilung ∧
    Selbstanzeige.fristBeginn true ⟨2026, 12, 4⟩ none = some ⟨2026, 12, 4⟩ ∧ Selbstanzeige.fristBeginn false ⟨2026, 12, 4⟩ none = none ∧ Selbstanzeige.fristMonate none = 1 ∧ Selbstanzeige.fristMonate (some 36) = 24 := by
  decide +kernel

/-- **Frage:** Die Finanzstrafbehörde droht mir eine Zwangsstrafe an, wenn ich ihr meine Buchhaltung nicht gebe. Ich bin Beschuldigter. Darf sie das?
    **Antwort:** Nein. Wer beschuldigt ist, darf nicht durch eine Zwangsstrafe dazu gebracht werden, Beweismittel gegen sich herauszugeben (§ 84 Abs 4 Finanzstrafgesetz). Die Behörde kann die Unterlagen aber unter eigenen Voraussetzungen beschlagnahmen oder danach suchen lassen.
    Pflichten in Ihrem Steuerverfahren sind hier nicht geprüft. -/
theorem frage_unterlagen_herausgeben :
    Einleitung.mittelZulaessig .zwangsstrafeFuerHerausgabe = false := by
  decide

/-- **Frage:** Mein Mann sitzt wegen Schmuggels auf Anordnung der Finanzstrafbehörde in Untersuchungshaft. Wie lange höchstens?
    **Antwort:** Einen Monat, bei Fluchtgefahr zwei Monate (§ 87 Abs 4 Finanzstrafgesetz). Früher endet sie, wenn der Haftgrund wegfällt, ein gelinderes Mittel genügt oder die Haft im Vergleich zur erwarteten Strafe zu lang wird. Wer hier wohnt und in geordneten Verhältnissen
    lebt, darf nicht wegen Fluchtgefahr in dieser Haft bleiben, solange er keine Flucht vorbereitet hat. Ihr Mann kann jederzeit die Freilassung beantragen (§ 87 Abs 5). Kann er sich keinen Anwalt leisten, bekommt er für die Entscheidung über die Verhängung der Haft auf Antrag einen, den er nicht zahlen muss (§ 77 Abs 3a). Ob die Zeit von der Festnahme bis zur
    Untersuchungshaft zur Höchstdauer zählt, ist nicht entschieden. Führt das Strafgericht das Verfahren, gelten andere und längere Fristen. -/
theorem frage_wie_lange_untersuchungshaft :
    Untersuchungshaft.hoechstdauerMonate (Untersuchungshaft.musterHaftAus { Untersuchungshaft.ohneGrund with verdunkelung := .ja }) = some 1 ∧ Untersuchungshaft.hoechstdauerMonate Untersuchungshaft.musterHaft = some 2 ∧
    Untersuchungshaft.haftgrund { Untersuchungshaft.ohneGrund with flucht := .ja, geordnetMitWohnsitz := true } = .nein ∧ Untersuchungshaft.untersuchungshaft ⟨2026, 12, 23⟩ { Untersuchungshaft.musterHaft with gelindereMittelReichen := .ja } = .nein ∧
    Untersuchungshaft.darfUeberEnthaftung .finanzstrafbehoerde true = true := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtRechte

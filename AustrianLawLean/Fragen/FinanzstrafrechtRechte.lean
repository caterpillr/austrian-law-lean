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
    zurückhalten, wenn die Einsicht die Untersuchung erschweren könnte (§ 79 Abs 3). -/
theorem frage_hausdurchsuchung_rechte :
    Beteiligte.hatBeschuldigtenrechte ⟨false, false, true, false⟩ = true ∧ Verteidigung.verteidigerInVerhandlung ⟨2026, 12, 23⟩ ⟨.verteidigerNachStPO, false, false⟩ = .ja ∧
    Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .nein (.sonstiges .nein) true .nein = .ja ∧ Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .nein (.sonstiges .nein) true .ja = .nein := by
  decide +kernel

/-- **Frage:** Gegen mich läuft ein Finanzstrafverfahren. Muss ich begründen, warum ich meinen Akt sehen will?
    **Antwort:** Nein, seit 1. Jänner 2026 nicht mehr (§ 79 Finanzstrafgesetz). Das gilt auch nach dem Ende des Verfahrens. Nicht zeigen muss Ihnen die Behörde ihre internen Entwürfe und Beratungsprotokolle und Schriftstücke, die berechtigte Interessen anderer verletzen würden.
    Verweigert sie die Einsicht während des Verfahrens, können Sie das erst mit dem Rechtsmittel gegen die Entscheidung bekämpfen. -/
theorem frage_akteneinsicht_begruenden :
    Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .nein (.sonstiges .nein) false .nein = .ja ∧ Beteiligte.akteneinsicht ⟨2025, 12, 31⟩ .beschuldigter true .nein (.sonstiges .nein) false .nein = .nein ∧
    Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .ja .behoerdenintern false .nein = .nein ∧ Beteiligte.akteneinsicht ⟨2026, 12, 23⟩ .beschuldigter true .ja (.sonstiges .ja) false .nein = .nein ∧ Beteiligte.verweigerungGesondertAnfechtbar .laufend = false := by
  decide +kernel

/-- **Frage:** Ich bin als Beschuldigter zur Finanzstrafbehörde geladen und will erst mit meiner Anwältin reden. Darf die Behörde mich trotzdem gleich vernehmen?
    **Antwort:** In der Regel nicht. Seit 1. Jänner 2026 muss sie mit der Vernehmung warten, bis Ihre Verteidigerin da ist (§ 84 Abs 2 Finanzstrafgesetz). Eine Ausnahme gibt es nur, wenn sonst die Ermittlungen erheblich gefährdet oder Beweismittel beeinträchtigt würden.
    Sie dürfen in jedem Fall schweigen. -/
theorem frage_auf_verteidigerin_warten :
    Einleitung.aufVerteidigerWarten ⟨2026, 12, 23⟩ Einleitung.musterVernehmung = some .ja ∧ Einleitung.aufVerteidigerWarten ⟨2026, 12, 23⟩ { Einleitung.musterVernehmung with unbedingtErforderlich := .ja } = some .nein ∧ Einleitung.mittelZulaessig .zwangOderTaeuschung = false := by
  decide +kernel

/-- **Frage:** Ich kann mir im Finanzstrafverfahren keinen Anwalt leisten. Bekomme ich einen, den ich nicht zahlen muss?
    **Antwort:** Nur auf Antrag und nur, wenn ein Spruchsenat entscheidet und ein Verteidiger nötig ist, etwa weil der Fall schwierig ist (§ 77 Abs 3 Finanzstrafgesetz). Bei kleineren Beträgen entscheidet ein Senat nur, wenn Sie ihn rechtzeitig verlangen, nach einer
    Strafverfügung schon im Einspruch. Geht es um Festnahme oder Untersuchungshaft, genügt es, dass Sie sich keinen Anwalt leisten können und den Antrag stellen. Für Jugendliche gelten eigene Regeln (§ 180). -/
theorem frage_kein_geld_fuer_anwalt :
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ Verteidigung.musterHilfe = some .ja ∧ Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with organ := .finanzstrafbehoerde } = some .nein ∧
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with organ := .spruchsenatAufAntrag } = some .ja ∧ Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with antrag := false } = some .nein ∧
    Verteidigung.verteidigerBeizugeben ⟨2026, 12, 23⟩ { Verteidigung.musterHilfe with organ := .finanzstrafbehoerde, haftentscheidung := true, interesseRechtspflege := .nein } = some .ja := by
  decide +kernel

/-- **Frage:** Ich habe Selbstanzeige erstattet, aber die Steuer noch nicht nachgezahlt. Darf die Behörde trotzdem ein Finanzstrafverfahren einleiten?
    **Antwort:** Ja. Nur eine Selbstanzeige, die sicher straffrei macht, verhindert das Verfahren (§ 82 Abs 3 Finanzstrafgesetz, Verwaltungsgerichtshof 2010/16/0073). Dazu gehört die rechtzeitige Zahlung. Gegen die Mitteilung, dass ein Verfahren eingeleitet ist, gibt es seit
    2016 kein eigenes Rechtsmittel. Dass Sie straffrei sind, können Sie im Verfahren selbst vorbringen. -/
theorem frage_selbstanzeige_und_verfahren :
    Einleitung.folge { Einleitung.musterPruefung with nichtStrafbar := Einleitung.ausSelbstanzeige (.nichtStraffrei .zahlungFehlt) } = .einleiten ∧ Einleitung.folge { Einleitung.musterPruefung with nichtStrafbar := .offen } = .einleiten ∧
    Einleitung.folge { Einleitung.musterPruefung with nichtStrafbar := Einleitung.ausSelbstanzeige .straffrei } = .absehen ∧ Einleitung.verstaendigungsform ⟨2026, 12, 23⟩ true false = some .mitteilung := by
  decide +kernel

/-- **Frage:** Die Finanzstrafbehörde droht mir eine Zwangsstrafe an, wenn ich ihr meine Buchhaltung nicht gebe. Ich bin Beschuldigter. Darf sie das?
    **Antwort:** Nein. Wer beschuldigt ist, darf nicht durch eine Zwangsstrafe dazu gebracht werden, Beweismittel gegen sich herauszugeben (§ 84 Abs 4 Finanzstrafgesetz). Die Behörde kann die Unterlagen aber unter eigenen Voraussetzungen beschlagnahmen oder danach suchen lassen.
    Pflichten in Ihrem Steuerverfahren sind hier nicht geprüft. -/
theorem frage_unterlagen_herausgeben :
    Einleitung.mittelZulaessig .zwangsstrafeFuerHerausgabe = false := by
  decide

/-- **Frage:** Mein Mann sitzt wegen Schmuggels auf Anordnung der Finanzstrafbehörde in Untersuchungshaft. Wie lange höchstens?
    **Antwort:** Einen Monat, bei Fluchtgefahr zwei Monate (§ 87 Abs 4 Finanzstrafgesetz). Früher endet sie, wenn der Haftgrund wegfällt, ein gelinderes Mittel genügt oder die Haft im Vergleich zur erwarteten Strafe zu lang wird. Wer hier wohnt und in geordneten Verhältnissen
    lebt, darf nicht wegen Fluchtgefahr in dieser Haft bleiben, solange er keine Flucht vorbereitet hat. Führt das Strafgericht das Verfahren, gelten andere und längere Fristen. -/
theorem frage_wie_lange_untersuchungshaft :
    Untersuchungshaft.hoechstdauerMonate { Untersuchungshaft.ohneGrund with verdunkelung := .ja } = some 1 ∧ Untersuchungshaft.hoechstdauerMonate { Untersuchungshaft.ohneGrund with flucht := .ja } = some 2 ∧
    Untersuchungshaft.haftgrund { Untersuchungshaft.ohneGrund with flucht := .ja, geordnetMitWohnsitz := true } = .nein ∧ Untersuchungshaft.untersuchungshaft ⟨2026, 12, 23⟩ { Untersuchungshaft.musterHaft with gelindereMittelReichen := .ja } = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtRechte

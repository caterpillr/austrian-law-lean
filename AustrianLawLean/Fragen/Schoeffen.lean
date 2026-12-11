import AustrianLawLean.GSchG.Berufung
import AustrianLawLean.GSchG.Listen

/-!
# Fragen: Geschworene und Schöffen

Beispielfragen an die Module zum Geschworenen- und Schöffengesetz 1990 (`GSchG/Berufung.lean`, `GSchG/Listen.lean`). Die
Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schoeffen

/-! ## Geschworene und Schöffen -/

open GSchG.Berufung in
/-- **Frage:** Ich bin am 1. Jänner 2002 geboren und wurde 2026 für die Jahreslisten 2027 und 2028 ausgelost. Bin ich nicht zu jung? Mein Bruder ist am 2. Jänner 2002 geboren.
    **Antwort:** Nein, nicht zu jung: Maßgeblich ist, ob das 25. Lebensjahr „zu Beginn des ersten Jahres“ vollendet ist (§ 1 Abs 2 GSchG), und das ist es am 1. Jänner 2027 nach § 903 Satz 1 ABGB mit dem Anfang des Geburtstags (Lesart des Moduls; rechnet man erst mit dem Ablauf des Geburtstags, wäre es anders, und nur Neujahrskinder trifft das, `lesart_nur_fuer_neujahr`). Der Bruder ist für 2027 zu jung. -/
theorem frage_neujahrskind :
    mindestalterErreicht ⟨2002, 1, 1⟩ 2027 = true ∧ mindestalterErreicht ⟨2002, 1, 2⟩ 2027 = false := by
  decide

open GSchG.Berufung in
/-- **Frage:** Ich werde im März 2027 65 Jahre alt und wurde für 2027 und 2028 ausgelost. Bin ich wegen meines Alters ausgeschlossen?
    **Antwort:** Nein. Die Grenze von 65 Jahren gilt nur „zu Beginn des ersten Jahres“ (§ 1 Abs 2 GSchG); am 1. Jänner 2027 ist die Person noch 64, Ende 2028 ist sie 66 (`alter_waehrend_der_dienstzeit`: während der zwei Jahre höchstens 66). Ob ein Befreiungsgrund nach § 4 vorliegt, ist eine eigene Frage. Annahme: geboren am 10. März 1962. -/
theorem frage_vierundsechzig :
    alterPasst ⟨1962, 3, 10⟩ 2027 = true ∧ Grundlagen.Datum.lebensalter ⟨1962, 3, 10⟩ ⟨2027, 1, 1⟩ = 64 ∧
    Grundlagen.Datum.lebensalter ⟨1962, 3, 10⟩ ⟨2028, 12, 31⟩ = 66 := by
  decide

open GSchG.Berufung in
/-- **Frage:** Ich ziehe meine neunjährige Tochter allein groß und habe niemanden, der sie an Verhandlungstagen betreuen kann. Werde ich befreit?
    **Antwort:** Ja, im Modell auf Antrag (§ 4 Z 2 GSchG): Allein erziehende Elternteile, die unmündige Kinder ohne ausreichende Unterstützung von dritter Seite zu betreuen haben, können sich nach den Materialien, die VwGH 99/10/0048 wiedergibt, auf die unverhältnismäßige Belastung berufen; das Modell liest das als Befreiungsgrund (Anwendung), ob die Unterstützung ausreicht, ist im Einzelfall zu werten. Bloße Kosten einer Kinderbetreuung reichen dagegen nach VwGH 2000/19/0154 nicht. Annahmen: Tochter geboren am 1. Juni 2017, also bis zum Ende der zwei Jahre (31. Dezember 2028) unmündig, keine ausreichende Unterstützung (Wertung `nein`); für den Vergleichsfall mit den Betreuungskosten: in den vorangegangenen Jahreslisten nicht gedient und keine Gefährdung öffentlicher Interessen (`beispielLage`). -/
theorem frage_alleinerziehend :
    befreiung (beispielLage [.alleinerziehend ⟨2017, 6, 1⟩ .nein]) = .befreit ∧
    befreiung (beispielLage [.betreuungskosten]) = .nichtBefreit := by
  decide

open GSchG.Berufung in
/-- **Frage:** Ich bin Ärztin mit eigener Ordination. Werde ich deshalb befreit?
    **Antwort:** Nein, nicht schon wegen des Berufs: Das GSchG hat die früheren Ausnahmen für Ärzte nicht übernommen, und auch einem Arzt ist das Amt grundsätzlich zuzumuten (VwGH 2000/19/0154). Befreit wird auf Antrag, wer in den vorangegangenen Jahreslisten gedient hat (§ 4 Z 1), oder bei einer unverhältnismäßigen Belastung im Einzelfall oder einer schwerwiegenden, nicht anders abwendbaren Gefährdung öffentlicher Interessen (§ 4 Z 2); das sind Wertungen. Annahmen für das „Nein“: nicht gedient, keine Gefährdung öffentlicher Interessen (`beispielLage`). Ist offen, ob auf die Mitarbeit aus besonders gelagerten Umständen nicht verzichtet werden kann, bleibt auch die Befreiung offen; ebenso, wenn die Gefährdung öffentlicher Interessen offen ist. -/
theorem frage_aerztin :
    befreiung (beispielLage [.beruf]) = .nichtBefreit ∧ befreiung (beispielLage [.beruf, .unverzichtbar .offen]) = .offen ∧
    befreiung { beispielLage [.beruf] with gefaehrdung := .offen } = .offen := by
  decide

open GSchG.Berufung in
/-- **Frage:** Ich wurde vor einem Jahr zu einer Geldstrafe von 100 Tagessätzen verurteilt (Ersatzfreiheitsstrafe 50 Tage). Bin ich deshalb vom Amt ausgeschlossen?
    **Antwort:** Nein. Ausgeschlossen sind nach § 2 Z 3 GSchG nur Personen mit Verurteilungen, die nicht der beschränkten Auskunft aus dem Strafregister unterliegen; bis zu drei Monaten Freiheits- und Ersatzfreiheitsstrafe ist die Auskunft nach § 6 Abs 2 Z 1 TilgG ab der Rechtskraft beschränkt (`kurze_strafe_schliesst_nicht_aus`). Annahme: keine weitere Verurteilung; Zeit in Monaten wie im Modul `TilgG.Auskunft`. -/
theorem frage_geldstrafe :
    verurteilungSchliesstAus 12 [{ rechtskraft := 0, tagessaetze := 100, ersatzTage := 50 }] = false := by
  decide

open GSchG.Listen in
/-- **Frage:** Im Gesetz steht, dass Schöffen höchstens an fünf Verhandlungstagen im Jahr herangezogen werden. Meine Verhandlung war auf zwei Tage angesetzt und dauert jetzt schon neun. Muss ich weiter hingehen?
    **Antwort:** Ja. Nach Beginn einer Verhandlung sind Geschworene und Schöffen verpflichtet, ihre Tätigkeit „ungeachtet der Geltungsdauer der Dienstliste bis zur Urteilsfällung fortzusetzen“ (§ 14 Abs 3 Satz 2 GSchG); die fünf Tage begrenzen die Heranziehung, nicht die Dauer einer begonnenen Verhandlung (Lesart des Moduls). Der Lean-Satz ist ausgewiesen: Er rechnet die Definitionen `mussFortsetzen` und `heranziehungZulaessig` aus. -/
theorem frage_neun_tage :
    heranziehungZulaessig false [⟨2, 9⟩] = true ∧ diensttage [⟨2, 9⟩] = 9 ∧ mussFortsetzen true false false 9 = true := by
  decide

open GSchG.Listen in
/-- **Frage:** Ich habe eine Verhandlung versäumt und bekam am Donnerstag, 10. Dezember 2026 eine Ordnungsstrafe von 1 000 Euro zugestellt. Droht mir Haft, wenn ich nicht zahlen kann, und bis wann kann ich Einspruch erheben?
    **Antwort:** Nein, nicht als Ersatz für die Geldstrafe: „Eine Umwandlung der Geldstrafe in eine Ersatzfreiheitsstrafe im Falle der Uneinbringlichkeit findet nicht statt“ (§ 16 Abs 1 Satz 3 GSchG; im Modell die Konstante `GSchG.Listen.beiUneinbringlichkeit`); welche anderen Folgen eine nicht bezahlte Ordnungsstrafe hat, ist nicht modelliert. 1 000 Euro sind der Höchstbetrag. Der Einspruch ist „binnen vierzehn Tagen“ zu erheben (§ 16 Abs 2), hier bis Donnerstag, 24. Dezember 2026 (Lesart: Frist ab Zustellung, Berechnung nach § 19 GSchG mit § 84 StPO; der 24. Dezember ist dort kein freier Tag). Ob das Fernbleiben durch ein unabwendbares Hindernis entschuldigt war, entscheidet der Vorsitzende; das Modell wertet es nicht. -/
theorem frage_ordnungsstrafe :
    einspruchsfristEnde (AVG.Fristen.tagNr 2026 12 10) = AVG.Fristen.tagNr 2026 12 24 ∧
    beiUneinbringlichkeit = .keineUmwandlung ∧ ordnungsstrafeZulaessig 100000 = true := by
  decide

end AustrianLawLean.Fragen.Schoeffen

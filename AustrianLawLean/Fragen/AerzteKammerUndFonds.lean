import AustrianLawLean.AerzteG.Kammerzugehoerigkeit
import AustrianLawLean.AerzteG.Kammerumlage
import AustrianLawLean.AerzteG.WohlfahrtsfondsLeistungen
import AustrianLawLean.AerzteG.WohlfahrtsfondsBeitraege

/-!
# Fragen: Ärztekammer und Wohlfahrtsfonds

Fragen an die Module zu §§ 66 bis 116a Ärztegesetz 1998. Die Antworten gelten für die Fassungen, die am 1. Jänner 2027 in Kraft sind.
Viele Einzelheiten regeln die Satzung und die Ordnungen der jeweiligen Ärztekammer.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 9 Fragen zu Mitgliedschaft, Meldung, Fondsbeiträgen, Überweisung, Rückersatz, Witwen und Waisen, Pension, Nachlass, Schlichtung | `frage_aerzteg_kammermitglied`, `frage_aerzteg_kammer_melden`, `frage_aerzteg_fonds_angestellt`, `frage_aerzteg_wechsel_bundesland`, `frage_aerzteg_beitraege_zurueck`, `frage_aerzteg_witwe_und_kinder`, `frage_aerzteg_fonds_pension`, `frage_aerzteg_beitrag_nachlass`, `frage_aerzteg_schlichtung_vor_klage`

set_option autoImplicit false

namespace AustrianLawLean.Fragen.AerzteKammerUndFonds

open AustrianLawLean.AerzteG

/-! ## Mitgliedschaft und Beiträge -/

/-- **Frage:** In Österreich: Sie sind in die Ärzteliste eingetragen und arbeiten als Ärztin angestellt in einem Spital. Sind Sie Mitglied der Ärztekammer dieses Bundeslandes?
    **Antwort:** Ja. Ordentliches Mitglied ist, wer eingetragen ist und den Beruf im Bereich der Kammer ausübt, bei Angestellten zählt der Dienstort (§ 68 Abs 1).
    Wer ausschließlich als Amtsärztin arbeitet, ist nicht ordentliches Mitglied, kann sich aber bei der Kammer des Hauptwohnsitzes freiwillig als außerordentliches eintragen lassen (§ 68 Abs 5).
    Als Mitglied zahlen Sie Kammerumlage und Fondsbeiträge; melden Sie sich bei der Ärztekammer des Dienstorts und fragen Sie nach Umlagen- und Beitragsordnung. -/
theorem frage_aerzteg_kammermitglied :
    Kammerzugehoerigkeit.ordentlich Kammerzugehoerigkeit.muster = true ∧
    Kammerzugehoerigkeit.ordentlich { Kammerzugehoerigkeit.muster with amtsarzt := true, nurAmtsaerztlich := true } = false := by
  decide

/-- **Frage:** In Österreich: Sie haben die Bestätigung über Ihre Eintragung in die Ärzteliste am 1. März 2027 erhalten. Reicht es, sich erst am 15. April bei der Ärztekammer zu melden?
    **Antwort:** Nein. Sie müssen sich binnen vier Wochen nach Erhalt der Bestätigung bei der Ärztekammer melden (§ 68 Abs 3), hier bis Ende März.
    Auch wenn das Ende am Ostermontag auf den nächsten Werktag rückt, ist der 15. April zu spät.
    Melden Sie sich sofort bei der Kammer und fragen Sie, welche Unterlagen und Daten sie für die Beitragsordnung verlangt (§ 96a). -/
theorem frage_aerzteg_kammer_melden :
    Kammerzugehoerigkeit.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Österreich: Sie sind angestellte Ärztin ohne unkündbares Dienstverhältnis. Können Sie sich wegen Ihrer Pensionsversicherung vom Wohlfahrtsfonds befreien lassen?
    **Antwort:** Nein. § 112 Abs 1 verlangt einen gleichwertigen Anspruch aus einem rechtlich unkündbaren öffentlichen Dienstverhältnis; bloß schwer kündbar genügt nicht.
    Daneben gibt es eine Befreiung für gleichwertige Ansprüche aus dem Fonds einer anderen Ärztekammer oder einem Versorgungswerk im Europäischen Wirtschaftsraum (§ 112 Abs 2).
    Auch wenn Sie pragmatisiert sind, bleibt bei freiberuflicher Tätigkeit daneben der Beitrag zur Grundleistung.
    Sonst bleibt ein Antrag auf Ermäßigung, wenn die Satzung sie vorsieht (§ 111); beide Anträge stellen Sie beim Wohlfahrtsfonds Ihrer Kammer. -/
theorem frage_aerzteg_fonds_angestellt :
    WohlfahrtsfondsBeitraege.befreiungAbs1 true true false true false (some false) = none ∧
    (WohlfahrtsfondsBeitraege.befreiungAbs1 true true true true true (some false)).map (·.grundleistung) = some .ja := by
  decide

/-- **Frage:** In Österreich: Sie verlegen Ihren Berufssitz dauernd in ein anderes Bundesland. Geht Ihr bisher in den Wohlfahrtsfonds eingezahltes Geld mit?
    **Antwort:** Ja. Mindestens 70 vH Ihrer Beiträge sind an die neue Kammer zu überweisen, ohne die Teile für Bestattungsbeihilfe, Hinterbliebenen- und Krankenunterstützung (§ 115 Abs 1).
    Während der Ausbildung wird nichts überwiesen, erst nach der Eintragung als Allgemeinmedizinerin oder Fachärztin, dann mindestens 90 vH (§ 115 Abs 2).
    Behalten Sie daneben die Tätigkeit im ersten Bundesland, bleibt dessen Fonds zuständig (§ 109 Abs 1).
    Melden Sie die Verlegung binnen einer Woche schriftlich der Österreichischen Ärztekammer (§ 29 Abs 1) und fragen Sie beide Fonds nach der Überweisung. -/
theorem frage_aerzteg_wechsel_bundesland :
    WohlfahrtsfondsBeitraege.ueberweisungMindestens true false false 100000 0 = 70000 ∧
    WohlfahrtsfondsBeitraege.ueberweisungMindestens true true false 100000 0 = 0 := by
  decide

/-- **Frage:** In Österreich: Sie haben auf die Berufsberechtigung verzichtet und sind aus der Ärzteliste gestrichen. Bekommen Sie Ihre Fondsbeiträge sofort zurück?
    **Antwort:** Nein. Bei Verzicht oder Einstellung gibt es den Rückersatz von mindestens 50 vH erst nach drei Jahren, wenn Sie nicht wieder eingetragen sind und keine Fondsleistung beanspruchen können (§ 115 Abs 1).
    Außerdem müssen Sie schriftlich bestätigen, dass Sie in keinem anderen Staat des Europäischen Wirtschaftsraums und nicht in der Schweiz sozialversichert sind (§ 115 Abs 3).
    Notieren Sie den Dreijahrestermin und stellen Sie dann den Antrag bei der Ärztekammer. -/
theorem frage_aerzteg_beitraege_zurueck :
    WohlfahrtsfondsBeitraege.rueckersatzFaellig .verzicht ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ false false = false ∧
    WohlfahrtsfondsBeitraege.rueckersatzMindestens true true 100000 0 = 50000 := by
  decide +kernel

/-! ## Leistungen -/

/-- **Frage:** In Österreich: Ein Mitglied des Wohlfahrtsfonds stirbt; seine Ehefrau war bis zum Tod mit ihm verheiratet, geheiratet wurde vor seinem 65. Geburtstag. Bekommt sie eine Witwenversorgung?
    **Antwort:** Ja. Sie beträgt 60 vH seiner Alters- oder Invaliditätsversorgung, die Satzung kann bis 75 vH erhöhen (§ 102 Abs 1 und 7).
    Waisen bekommen mindestens 10 vH, Vollwaisen 20 vH, bis zur Volljährigkeit und in Ausbildung bis 27 (§§ 101, 103).
    Bei neuer Ehe oder Partnerschaft erlischt die Witwenversorgung (§ 102 Abs 6), eine Lebensgemeinschaft ohne Ehe begründet keine.
    Beantragen Sie die Leistungen beim Wohlfahrtsfonds und fragen Sie nach Bestattungsbeihilfe, die nur die Satzung gewährt (§ 104). -/
theorem frage_aerzteg_witwe_und_kinder :
    WohlfahrtsfondsLeistungen.witwenversorgungAnspruch true false
      { WohlfahrtsfondsLeistungen.eheNach65 with schliessung := ⟨1990, 1, 1⟩ } = .ja ∧
    WohlfahrtsfondsLeistungen.waisenMindestbetrag false 100000 = 10000 := by
  decide +kernel

/-- **Frage:** In Österreich: Sie werden 65. Bekommen Sie die Alterspension aus dem Wohlfahrtsfonds, obwohl Sie weiter als Kassenärztin arbeiten?
    **Antwort:** Offen. Grundsätzlich beginnt die Altersversorgung mit 65, doch die Satzung kann die Einstellung der Kassen- oder Dienstverträge verlangen oder ein anderes Anfallsalter vorsehen (§ 99 Abs 1).
    Nachzulesen ist das in der Satzung des Wohlfahrtsfonds Ihrer Kammer.
    Stellen Sie den Antrag dort rechtzeitig vor dem 65. Geburtstag und klären Sie, ob Sie die Verträge beenden müssen. -/
theorem frage_aerzteg_fonds_pension :
    WohlfahrtsfondsLeistungen.altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ (some 65) none false = .offen ∧
    WohlfahrtsfondsLeistungen.altersversorgung ⟨1962, 5, 20⟩ ⟨2027, 5, 20⟩ (some 65) (some true) false = .nein := by
  decide +kernel

/-- **Frage:** In Österreich: Wegen einer längeren Krankheit ist Ihr Einkommen eingebrochen. Muss die Kammer Ihre Fondsbeiträge ermäßigen?
    **Antwort:** Offen. Die Satzung kann auf Antrag eine Ermäßigung oder in Härtefällen den Nachlass vorsehen, und es kommt auf Ihre wirtschaftliche Lage an (§ 111).
    Vorhandene Ersparnisse oder anderes Einkommen können dagegen sprechen.
    Daneben gibt es Krankenunterstützung nach der Satzung, höchstens für 52 Wochen (§ 106); viele Satzungen setzen dafür eine Antragsfrist, nach der der Anspruch verfällt.
    Stellen Sie beide Anträge beim Wohlfahrtsfonds, den auf Ermäßigung auch schon vor der Festsetzung der Beiträge, und belegen Sie Einkommen und Ausgaben. -/
theorem frage_aerzteg_beitrag_nachlass :
    WohlfahrtsfondsBeitraege.ermaessigung (some true) true .ja = .offen := by
  decide

/-! ## Streit unter Kollegen -/

/-- **Frage:** In Österreich: Sie wollen einen Kollegen wegen eines Streits bei der Berufsausübung klagen. Müssen Sie sich zuerst an die Ärztekammer wenden?
    **Antwort:** Ja. Streitigkeiten zwischen Kammerangehörigen aus der Berufsausübung sind vor Klage oder Privatanklage dem Schlichtungsausschuss vorzulegen (§ 94 Abs 1).
    Klagen dürfen Sie erst, wenn das Verfahren beendet ist oder drei Monate verstrichen sind (§ 94 Abs 4); der Kauf einer Ordination fällt nach der Rechtsprechung nicht darunter.
    Sind Sie bei einer öffentlichen Körperschaft angestellt, gilt das nicht für Streit über Dienstverhältnis oder Dienststellung.
    Rufen Sie den Schlichtungsausschuss Ihrer Kammer vor Ablauf der Verjährung an: Die Zeit dort zählt bis zu drei Monate nicht mit (§ 94 Abs 3). -/
theorem frage_aerzteg_schlichtung_vor_klage :
    Kammerumlage.schlichtungPflicht ⟨true, .berufsausuebung, false, false, false⟩ = .ja ∧
    Kammerumlage.klageEinbringbar Kammerumlage.berufsstreit (some ⟨2027, 1, 11⟩) none ⟨2027, 2, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.AerzteKammerUndFonds

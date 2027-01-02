import AustrianLawLean.AerzteG.Disziplinarvergehen
import AustrianLawLean.AerzteG.Disziplinarstrafen
import AustrianLawLean.AerzteG.Disziplinarermittlung
import AustrianLawLean.AerzteG.Disziplinarverhandlung

/-!
# Fragen: Disziplinarverfahren gegen Ärztinnen und Ärzte

Fragen an die Module zu §§ 136 bis 194 Ärztegesetz 1998. Die Antworten gelten für die Fassung, die am 1. Jänner 2027 in Kraft
ist.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 8 Fragen zu Anzeige, Ausgang, Anfechtung, Schadenersatz, Streichung, Verjährung, Wiedereintragung, Beschwerdefrist | `frage_aerzteg_anzeige_kammer`, `frage_aerzteg_anzeiger_ausgang`, `frage_aerzteg_einstellung_anfechten`, `frage_aerzteg_disziplinar_schadenersatz`, `frage_aerzteg_streichung_moeglich`, `frage_aerzteg_sechs_jahre`, `frage_aerzteg_wieder_arbeiten`, `frage_aerzteg_beschwerde_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Fragen.AerzteDisziplinar

open AustrianLawLean.AerzteG
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)

/-! ## Für Patientinnen und Patienten -/

/-- **Frage:** In Österreich: Sie beschweren sich bei der Ärztekammer Ihres Bundeslandes über einen Arzt. Kommt Ihre Anzeige zum Disziplinaranwalt?
    **Antwort:** Ja. Anzeigen bei einer Ärztekammer oder beim Disziplinarrat sind zuerst dem Disziplinaranwalt zuzuleiten (§ 150 Abs 1).
    Er legt sie zurück oder beantragt Erhebungen oder die Einleitung eines Verfahrens (§ 150 Abs 2 und 3).
    Schreiben Sie auf, was wann geschehen ist, und schicken Sie die Anzeige bald, denn Disziplinarvergehen verjähren.
    Für Schadenersatz ist ein eigener Weg nötig. -/
theorem frage_aerzteg_anzeige_kammer :
    Disziplinarermittlung.zuleitungAnAnwalt .landeskammer = .ja ∧
    Disziplinarermittlung.schrittDesAnwalts .nein .nein false false = .zuruecklegen ∧
    Disziplinarermittlung.schrittDesAnwalts .ja .nein false true = .erhebungenBeantragen := by
  decide

/-- **Frage:** In Österreich: Sie haben eine Ärztin angezeigt. Bekommen Sie das Disziplinarerkenntnis zugeschickt?
    **Antwort:** Offen. Das Gesetz nennt als Empfänger die Ärztin, den Disziplinaranwalt und die Ärztekammern, Sie nennt es nicht (§ 162).
    Die Verhandlung ist nicht öffentlich (§ 158), veröffentlicht werden nur Rechtssätze und auf Anordnung das ganze Erkenntnis (§§ 139 Abs 10, 185).
    Mitteilungen an die Öffentlichkeit über das Verfahren sind untersagt (§ 194).
    Fragen Sie trotzdem bei der Ärztekammer nach dem Stand. Auch die Patientenanwaltschaft kann helfen. -/
theorem frage_aerzteg_anzeiger_ausgang :
    Disziplinarverhandlung.bekommtAusfertigung .anzeiger = .offen ∧
    Disziplinarverhandlung.bekommtAusfertigung .beschuldigter = .ja ∧
    Disziplinarverhandlung.darfAnwesendSein true .oeffentlichkeit = false := by
  decide

/-- **Frage:** In Österreich: Die Disziplinarkommission stellt das Verfahren ein, das Sie angestoßen haben. Können Sie dagegen Beschwerde erheben?
    **Antwort:** Nein. Beschwerde gegen Zurücklegung und Einstellung kann der Disziplinaranwalt erheben (§§ 151 Abs 3, 154 Abs 3).
    Der VfGH sah im Verfahren über eine Zurücklegung keine Parteistellung der Frau, die Beschwerde führte (E427/2016).
    Sie können ihm schreiben, warum er Beschwerde erheben soll; verlangen können Sie es nicht.
    Andere Wege bleiben davon unberührt, etwa eine Anzeige bei der Polizei bei Verdacht auf eine Straftat oder eine Klage auf Schadenersatz. -/
theorem frage_aerzteg_einstellung_anfechten :
    Disziplinarermittlung.beschwerdeGegenEinstellung .anzeiger = .nein ∧
    Disziplinarermittlung.beschwerdeGegenEinstellung .anwalt = .ja := by
  decide

/-- **Frage:** In Österreich: Nach einem Behandlungsfehler läuft ein Disziplinarverfahren. Bekommen Sie dort Schadenersatz zugesprochen?
    **Antwort:** Nein. Zivilrechtliche Ansprüche können im Disziplinarverfahren nicht geltend gemacht werden (§ 165).
    Dafür gibt es das Zivilgericht, und vorher die Patientenanwaltschaft oder eine Schlichtungsstelle.
    Deren schriftlich erbetene Vermittlung hemmt die Verjährung höchstens 18 Monate (§ 58a).
    Warten Sie nicht auf das Ende des Disziplinarverfahrens. -/
theorem frage_aerzteg_disziplinar_schadenersatz :
    Disziplinarverhandlung.imDisziplinarverfahrenGeltendZuMachen true = .nein :=
  Disziplinarverhandlung.aerzteg_keine_zivilansprueche

/-- **Frage:** In Österreich: Ein Arzt hat seine Berufspflichten schwer verletzt. Kann er dafür aus der Ärzteliste gestrichen werden?
    **Antwort:** Ja. Disziplinarstrafen sind Verweis, Geldstrafe bis 36 340 Euro, befristetes Berufsverbot und die Streichung (§ 139 Abs 1).
    Welche Strafe verhängt wird, richtet sich vor allem nach Verschulden und Nachteilen, besonders für Patienten (Abs 7).
    Bei geringer Schuld und keinen oder unbedeutenden Folgen wird nicht verfolgt (§ 136 Abs 8).
    Wenden Sie sich mit der Anzeige an die Ärztekammer Ihres Bundeslandes. -/
theorem frage_aerzteg_streichung_moeglich :
    Disziplinarstrafen.strafeZulaessig .streichung false .nein = .ja ∧
    Disziplinarstrafen.strafeZulaessig (.geldstrafe 3634000) false .nein = .ja ∧
    Disziplinarstrafen.strafeZulaessig (.geldstrafe 3634001) false .nein = .nein := by
  decide

/-- **Frage:** In Österreich: Der Vorfall, den Sie anzeigen wollen, ist sechs Jahre her. Kann der Arzt noch disziplinär verfolgt werden?
    **Antwort:** Offen. Ohne Einleitungsbeschluss binnen fünf Jahren ab Ende des Verhaltens ist die Verfolgung grundsätzlich verjährt (§ 137 Abs 1).
    Länger ist es möglich, wenn die Tat gerichtlich strafbar ist und dort eine längere Frist gilt (Abs 3), wenn die Frist gehemmt war, etwa durch ein Strafverfahren (Abs 2), oder bei neuen gleichartigen Vergehen (Abs 4).
    Fragen Sie bei der Ärztekammer oder der Patientenanwaltschaft nach.
    Schadenersatz verjährt nach eigenen Regeln. -/
theorem frage_aerzteg_sechs_jahre :
    Disziplinarvergehen.verjaehrt ⟨none, ⟨2021, 1, 4⟩, none, none, 0, 0, none, none, ⟨2027, 1, 4⟩⟩ = .ja ∧
    Disziplinarvergehen.verjaehrt ⟨none, ⟨2021, 1, 4⟩, none, none, 0, 0, some 10, none, ⟨2027, 1, 4⟩⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Österreich: Ein Arzt wurde aus der Ärzteliste gestrichen. Darf er nach drei Jahren wieder ordinieren?
    **Antwort:** Offen. Eine neue Eintragung ist erst möglich, wenn er den Beruf insgesamt drei Jahre nicht ausgeübt hat (§ 139 Abs 5).
    Auch danach kann die Österreichische Ärztekammer sie wegen mangelnder Vertrauenswürdigkeit verweigern.
    Ohne Eintragung darf er nicht ordinieren.
    Er muss sich bei der Österreichischen Ärztekammer neu anmelden und die Nachweise vorlegen (§ 27 Abs 2).
    Ob jemand eingetragen ist, zeigt die öffentliche Ärzteliste im Internet (§ 27 Abs 1). -/
theorem frage_aerzteg_wieder_arbeiten :
    Disziplinarstrafen.wiedereintragung 35 .ja = .nochNicht ∧
    Disziplinarstrafen.wiedereintragung 36 .offen = .moeglichAberVerweigerbar := by
  decide

/-! ## Für Ärztinnen und Ärzte -/

/-- **Frage:** In Österreich: Sie sind Ärztin oder Arzt, der Disziplinarrat hat Sie schuldig erkannt und Ihnen das Erkenntnis zugestellt. Haben Sie für die Beschwerde vier Wochen?
    **Antwort:** Ja. Die Beschwerde an das Verwaltungsgericht des Landes ist binnen vier Wochen ab Zustellung einzubringen (§ 7 Abs 4 VwGVG).
    Bringen Sie sie beim Disziplinarrat ein (§ 12 VwGVG).
    War die Verhandlung ohne Sie, gibt es daneben den Einspruch an die Disziplinarkommission bei einem unabweislichen Hindernis (§ 157).
    Holen Sie sich bald anwaltliche Hilfe. -/
theorem frage_aerzteg_beschwerde_vier_wochen :
    Disziplinarverhandlung.beschwerdefristErkenntnisEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    Disziplinarermittlung.einspruch true .ja .ja = .neueVerhandlung := by
  decide

end AustrianLawLean.Fragen.AerzteDisziplinar

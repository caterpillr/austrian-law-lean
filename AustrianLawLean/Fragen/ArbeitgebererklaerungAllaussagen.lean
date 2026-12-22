import AustrianLawLean.EStG.ArbeitgebererklaerungAllaussagen

/-!
# Fragen: Erklärung gegenüber dem Arbeitgeber (§ 129 EStG 1988)

Beispielfragen an `EStG.Arbeitgebererklaerung` und `EStG.ArbeitgebererklaerungAllaussagen`. Die Antworten gelten im Modell (Monatsfrist als ‚gleicher Tag des Folgemonats‘,
Vollendung des 18. Lebensjahres am Geburtstag; siehe die Dateiköpfe der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArbeitgebererklaerungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.Arbeitgebererklaerung

/-- **Frage:** Mein Verhältnis hat sich am 31. Jänner 2026 geändert. Ist meine Meldung am 28. Februar 2026 noch rechtzeitig, am 1. März nicht mehr? **Antwort:** Ja, im Modell ohne Fristverschiebung (der 28. 2. 2026 ist ein Samstag, der 1. 3. ein Sonntag; ob § 108 Abs 3 BAO oder § 903 ABGB für diese Meldung gilt, ist offen, und mit Verschiebung wäre auch der 2. 3. rechtzeitig; Lesart: gleicher Tag des Folgemonats, bei kürzerem Monat dessen letzter Tag): Im Folgemonat ist die Meldung genau dann rechtzeitig, wenn ihr Tag nicht nach dem Tag der Änderung liegt
    (`meldung_im_folgemonat_gdw`; der 28. Februar liegt vor dem 31.), und später als im Folgemonat nie (`meldung_spaeter_als_folgemonat`; der 1. März liegt im zweiten Folgemonat). -/
theorem frage_meldefrist_jaenner :
    meldungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = true ∧ meldungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = false := by decide +kernel

/-- **Frage:** Mein Kind ist am 1. Mai 2012 geboren (gültiges Geburtsdatum). Ist der Monat, bis zu dem der Arbeitgeber den Familienbonus Plus ohne neue Erklärung berücksichtigen darf, der Mai 2030 oder
    der April 2030? **Antwort:** Offen: Das Modell rechnet mit dem Mai 2030 (Vollendung am Geburtstag); ‚mit Ablauf des Vortags‘ ergäbe den April. Bei einem Kind, das nicht an einem
    Monatsersten geboren ist, fallen beide Lesarten zusammen (`lesarten_monat18_gdw`). -/
theorem frage_monat18_monatserster :
    monatDes18Geburtstags ⟨2012, 5, 1⟩ = (2030, 5) ∧ monatDes18GeburtstagsVortag ⟨2012, 5, 1⟩ = (2030, 4) ∧
    monatDes18Geburtstags ⟨2012, 5, 2⟩ = monatDes18GeburtstagsVortag ⟨2012, 5, 2⟩ := by decide +kernel

/-- **Frage:** Ich habe meine Erklärung für den Familienbonus Plus meinem Arbeitgeber A vorgelegt, mein Partner seine für dasselbe Kind seinem Arbeitgeber B. Verstößt das gegen Abs 6 Z 1?
    **Antwort:** Nein, im Modell (nur diese Regel geprüft, nicht die Zulässigkeit insgesamt): Die Regel „nur einem Arbeitgeber“ gilt je Paar aus Anspruchsberechtigtem und Kind; verschiedene Anspruchsberechtigte desselben Kindes stören einander
    nicht (allgemein `vorlagen_neues_paar`; hier an der Liste nachgerechnet). Legte ich meine Erklärung für dasselbe Kind gleichzeitig auch einem zweiten Arbeitgeber vor, wäre das unzulässig; für aufeinanderfolgende Arbeitgeber in derselben Liste ist das nur die Lesart des Modells (Abs 6 Z 1 sagt nichts von ‚gleichzeitig‘). -/
theorem frage_zwei_elternteile :
    familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨2, 1, 2⟩] = true ∧ familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨2, 1, 2⟩, ⟨1, 1, 3⟩] = false := by decide

/-- **Frage:** Haftet mein Arbeitgeber wegen unrichtiger Lohnsteuerberechnung für einen höheren Betrag, wenn er mehr einbehalten hat (Annahme: die Erklärung war nicht offensichtlich unrichtig)? **Antwort:** Nein, im Modell (nur ein Zahlenbeispiel dazu, die Allaussage steht in den Sätzen): Die Obergrenze seiner Haftung nach Abs 7 sinkt mit
    dem Einbehalt und ist null, sobald mindestens der nach den bekannten Verhältnissen richtige Betrag einbehalten wurde (`haftungsobergrenze_anti`, `haftungsobergrenze_null_gdw`). -/
theorem frage_haftung_einbehalt :
    haftungsobergrenzeCent 50000 42000 = 8000 ∧ haftungsobergrenzeCent 50000 50000 = 0 := by decide

end AustrianLawLean.Fragen.ArbeitgebererklaerungAllaussagen

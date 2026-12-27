import AustrianLawLean.VbgBestG.Anlagen
import AustrianLawLean.VbgBestG.Gebuehren
import AustrianLawLean.VbgBestG.Leiche

/-!
# Fragen: Bestattung, Friedhof und Grab in Vorarlberg

Beispielfragen zum Vorarlberger Bestattungsgesetz (Module `VbgBestG.Leiche`, `VbgBestG.Anlagen` und `VbgBestG.Gebuehren`).
Die Antworten gelten mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungVbgRest

open AustrianLawLean.VbgBestG

/-- **Frage:** Jemand ist zu Hause in Vorarlberg gestorben. Dürfen Sie ihn nach Rücksprache mit dem Bestatter noch am zweiten
Tag zu Hause aufbahren, um Abschied zu nehmen?
**Antwort:** Ja, wenn die Totenbeschau schon stattgefunden hat oder der Totenbeschauer zustimmt und der Bürgermeister die
Aufbahrung nicht untersagt hat, aber nur bis höchstens 48 Stunden nach dem Tod. Während der Bestattungsfeier gilt die
Stundengrenze nicht. Außerdem darf die Aufbahrung weder die Gesundheit gefährden noch die Pietät verletzen (§ 16
Abs 1; bei ansteckender Krankheit ordnet der Bürgermeister Maßnahmen an). -/
theorem frage_vbg_aufbahrung_zuhause :
    Leiche.aufbahrungAusserhalb ⟨2026, 12, 1⟩ false true true false (47 * 60) = some .nichtGehindert ∧
    Leiche.aufbahrungAusserhalb ⟨2026, 12, 1⟩ false true true false (49 * 60) = some .unzulaessig := by decide

/-- **Frage:** Der Vater ist in Bregenz gestorben und soll nach Wien überführt werden. Reicht die Zustimmung des
Bürgermeisters in Vorarlberg?
**Antwort:** Nein. Für die Überführung in ein anderes Bundesland braucht es in Vorarlberg die Genehmigung der
Bezirkshauptmannschaft, auch wenn der Totenbeschauer keine gesundheitlichen Bedenken vermerkt hat. Anderes gilt, wenn die
Leiche an eine Einrichtung für Forschung oder Lehre geht. -/
theorem frage_vbg_ueberfuehrung_wien :
    Leiche.ueberfuehrung ⟨2026, 12, 1⟩ .andersBundesland true false true false = some .bezirkshauptmannschaft ∧
    Leiche.ueberfuehrung ⟨2026, 12, 1⟩ .andersBundeslandEinrichtung true false false false = some .buergermeister := by decide

/-- **Frage:** Die Asche Ihrer Mutter wurde in Vorarlberg im Krematorium in eine Urne gefüllt. Darf die Verwaltung Ihnen die
Urne einfach mitgeben, damit Sie sie selbst zum Friedhof bringen?
**Antwort:** Nein. Sie darf die Urne nur ausfolgen, wenn die Verwaltung des Friedhofs die Beisetzung bestätigt oder eine
Genehmigung für die Urne außerhalb eines Friedhofs vorliegt. -/
theorem frage_vbg_urne_mitnehmen :
    Leiche.urneAusfolgbar ⟨2026, 12, 1⟩ false false = some .nein ∧
    Leiche.urneAusfolgbar ⟨2026, 12, 1⟩ true false = some .offen := by decide

/-- **Frage:** Sie wollen in Vorarlberg eine private Urnenstätte auf einem Grundstück betreiben, auf dem Sie ein im Grundbuch
eingetragenes Recht für 20 Jahre haben. Bekommen Sie die Genehmigung des Bürgermeisters?
**Antwort:** Nein. Sie müssen Eigentümer sein oder ein eingetragenes Recht für mindestens 30 Jahre haben. -/
theorem frage_vbg_urnenstaette_recht :
    Anlagen.urnenstaetteGenehmigung ⟨2026, 12, 1⟩ ⟨true, false, false, false, 20, true, true, .ja, true⟩ =
      some .keinAnspruch := Anlagen.urnenstaette_alle_noetig _ rfl _ (by decide)

/-- **Frage:** Ihr Grundstück wurde in Vorarlberg für einen Friedhof enteignet, der Antrag der Gemeinde hatte Erfolg, die
Entschädigung beträgt 100.000 Euro. Bekommen Sie 1.500 Euro für Ihren Anwalt und die Sachverständigen?
**Antwort:** Ja, als Pauschale von 1,5 Prozent, mindestens 500 und höchstens 7.500 Euro. Soweit der Antrag der Gemeinde
ab- oder zurückgewiesen oder in nicht nur geringfügigem Umfang zurückgezogen wird, gibt es stattdessen vollen Ersatz der
notwendigen Kosten. Für Verfahren, die schon Ende 2013 bei Gericht anhängig waren, gilt das alte Recht. -/
theorem frage_vbg_enteignung_kosten :
    Anlagen.kostenersatz ⟨2026, 12, 1⟩ false .erfolg (100000 * 100) = some (.pauschale 150000) ∧
    Anlagen.kostenersatz ⟨2026, 12, 1⟩ false .abgewiesen (100000 * 100) = some .voll := by decide +kernel

/-- **Frage:** Die Gemeinde in Vorarlberg schickt Ihnen für die Aufbahrungshalle eine gewöhnliche Rechnung statt eines
Bescheids. Darf sie das?
**Antwort:** Nein. Die Aufbahrungsgebühr ist mit Bescheid vorzuschreiben; ein privatrechtliches Entgelt anstelle der Gebühr
ist nicht erlaubt (§ 50 Abs 1 und § 42 Abs 3; ebenso der VwGH 2006/15/0220 in einer Entscheidung zur Umsatzsteuer). -/
theorem frage_vbg_rechnung_aufbahrung :
    Gebuehren.privatrechtlichesEntgeltZulaessig ⟨2026, 12, 1⟩ true = some .nein :=
  Gebuehren.privatEntgelt_nie _ (by decide)

/-- **Frage:** Der Bescheid über die Grabstättengebühr wurde Ihnen am 3. März 2026 in Vorarlberg zugestellt. Müssen Sie am
3. April 2026 zahlen?
**Antwort:** Nein, erst am 7. April 2026. Der 3. April ist Karfreitag, die Tage danach sind Wochenende und Ostermontag; die
Frist von einem Monat rückt dann auf den nächsten Werktag. -/
theorem frage_vbg_gebuehr_faellig :
    Gebuehren.faellig ⟨2026, 3, 3⟩ = some (.am (⟨2026, 4, 7⟩ : AustrianLawLean.Grundlagen.Datum).toTag) := by
  decide +kernel

/-- **Frage:** Sie und Ihre Schwester haben gemeinsam das Recht an einem Grab auf einem Gemeindefriedhof in Vorarlberg
geerbt. Kann das Recht auf Ihren alleinigen Antrag auf Sie übertragen werden?
**Antwort:** Nein. Alle Berechtigten müssen die Übertragung beantragen. -/
theorem frage_vbg_grab_allein :
    Gebuehren.uebertragung ⟨2026, 12, 1⟩ false true = some false := by decide

/-- **Frage:** Sie haben das Recht an einem Grab in Vorarlberg und wollen es aufgeben. Reicht es, der Gemeinde das am Telefon
zu sagen?
**Antwort:** Nein. Der Verzicht muss schriftlich sein. -/
theorem frage_vbg_grab_verzicht :
    Gebuehren.erlischt ⟨2026, 12, 1⟩ (.verzicht false) = some false := by decide

end AustrianLawLean.Fragen.BestattungVbgRest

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

/-- **Frage:** Jemand ist in Vorarlberg zu Hause gestorben. Dürfen Sie ihn am zweiten Tag noch zu Hause aufbahren?
**Antwort:** Ja, bis höchstens 48 Stunden nach dem Tod, wenn die Totenbeschau schon war oder der Totenbeschauer zustimmt und
der Bürgermeister es nicht untersagt hat. Während der Bestattungsfeier gilt diese Grenze nicht. Gesundheit und Pietät dürfen nicht
verletzt werden. -/
theorem frage_vbg_aufbahrung_zuhause :
    Leiche.aufbahrungAusserhalb ⟨2026, 12, 1⟩ false true true false (47 * 60) = some .nichtGehindert ∧
    Leiche.aufbahrungAusserhalb ⟨2026, 12, 1⟩ false true true false (49 * 60) = some .unzulaessig := by decide

/-- **Frage:** Ihr Vater ist in Bregenz gestorben und soll in Wien bestattet werden. Reicht die Zustimmung des
Bürgermeisters in Vorarlberg?
**Antwort:** Nein. Für die Überführung in ein anderes Bundesland braucht es die Genehmigung der Bezirkshauptmannschaft. Das gilt
auch ohne gesundheitliche Bedenken. -/
theorem frage_vbg_ueberfuehrung_wien :
    Leiche.ueberfuehrung ⟨2026, 12, 1⟩ .andersBundesland true false true false = some .bezirkshauptmannschaft ∧
    Leiche.ueberfuehrung ⟨2026, 12, 1⟩ .andersBundeslandEinrichtung true false false false = some .buergermeister := by decide

/-- **Frage:** Darf Ihnen das Krematorium in Vorarlberg die Urne Ihrer Mutter einfach mitgeben, damit Sie sie selbst zum
Friedhof bringen?
**Antwort:** Nein. Ausgefolgt wird die Urne nur, wenn der Friedhof die Beisetzung bestätigt oder eine Genehmigung für einen Ort
außerhalb eines Friedhofs vorliegt. -/
theorem frage_vbg_urne_mitnehmen :
    Leiche.urneAusfolgbar ⟨2026, 12, 1⟩ false false = some .nein ∧
    Leiche.urneAusfolgbar ⟨2026, 12, 1⟩ true false = some .offen := by decide

/-- **Frage:** Sie wollen in Vorarlberg eine private Urnenstätte auf einem Grundstück, an dem Sie nur ein für 20 Jahre
eingetragenes Recht haben. Muss der Bürgermeister sie genehmigen?
**Antwort:** Nein. Sie müssen Eigentümer sein oder ein eingetragenes Recht für mindestens 30 Jahre haben. -/
theorem frage_vbg_urnenstaette_recht :
    Anlagen.urnenstaetteGenehmigung ⟨2026, 12, 1⟩ ⟨true, false, false, false, 20, true, true, .ja, true⟩ =
      some .keinAnspruch := Anlagen.urnenstaette_alle_noetig _ rfl _ (by decide)

/-- **Frage:** Ihr Grundstück wird in Vorarlberg für einen Friedhof enteignet, der Antrag der Gemeinde hat Erfolg und die
Entschädigung beträgt 100.000 Euro. Bekommen Sie 1.500 Euro für Anwalt und Sachverständige?
**Antwort:** Ja, als Pauschale von 1,5 Prozent, mindestens 500 und höchstens 7.500 Euro. Scheitert der Antrag der Gemeinde oder
zieht sie ihn mehr als nur geringfügig zurück, bekommen Sie stattdessen die notwendigen Kosten ersetzt. -/
theorem frage_vbg_enteignung_kosten :
    Anlagen.kostenersatz ⟨2026, 12, 1⟩ false .erfolg (100000 * 100) = some (.pauschale 150000) ∧
    Anlagen.kostenersatz ⟨2026, 12, 1⟩ false .abgewiesen (100000 * 100) = some .voll := by decide +kernel

/-- **Frage:** Darf Ihnen die Gemeinde in Vorarlberg für die Aufbahrungshalle eine gewöhnliche Rechnung statt eines
Bescheids schicken?
**Antwort:** Nein. Die Gemeinde muss die Gebühr mit Bescheid vorschreiben. -/
theorem frage_vbg_rechnung_aufbahrung :
    Gebuehren.privatrechtlichesEntgeltZulaessig ⟨2026, 12, 1⟩ true = some .nein :=
  Gebuehren.privatEntgelt_nie _ (by decide)

/-- **Frage:** Der Bescheid über die Grabgebühr wurde Ihnen am 3. März 2026 in Vorarlberg zugestellt. Müssen Sie am 3. April
2026 zahlen?
**Antwort:** Nein, erst am 7. April 2026. Der 3. April ist Karfreitag, danach kommen Wochenende und Ostermontag. -/
theorem frage_vbg_gebuehr_faellig :
    Gebuehren.faellig ⟨2026, 3, 3⟩ = some (.am (⟨2026, 4, 7⟩ : AustrianLawLean.Grundlagen.Datum).toTag) := by
  decide +kernel

/-- **Frage:** Sie und Ihre Schwester haben in Vorarlberg gemeinsam das Recht an einem Grab auf einem Gemeindefriedhof
geerbt. Kann es auf Ihren alleinigen Antrag auf Sie übertragen werden?
**Antwort:** Nein. Alle Berechtigten müssen die Übertragung beantragen. -/
theorem frage_vbg_grab_allein :
    Gebuehren.uebertragung ⟨2026, 12, 1⟩ false true = some false := by decide

/-- **Frage:** Sie wollen in Vorarlberg Ihr Recht an einem Grab auf einem Gemeindefriedhof aufgeben. Reicht ein Anruf bei der
Gemeinde?
**Antwort:** Nein. Der Verzicht muss schriftlich sein. -/
theorem frage_vbg_grab_verzicht :
    Gebuehren.erlischt ⟨2026, 12, 1⟩ (.verzicht false) = some false := by decide

end AustrianLawLean.Fragen.BestattungVbgRest

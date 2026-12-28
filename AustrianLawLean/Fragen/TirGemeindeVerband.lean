import AustrianLawLean.TirGO.Mandat
import AustrianLawLean.TirGO.Verband
import AustrianLawLean.TirGO.Gemeindegut
import AustrianLawLean.TirGO.Ortspolizei

/-!
# Fragen: Gemeinderat, Gemeindeverbände, Gemeindegut und ortspolizeiliche Verordnungen in Tirol

Beispielfragen zu den Modulen der Tiroler Gemeindeordnung 2001. Die Antworten gelten im Modell, mit den dort genannten Lesarten und für die
genannten Tage. Die Antworten zu Verbänden gelten für vereinbarte Gemeindeverbände; für durch Landesgesetz gebildete geht dieses Gesetz
vor (§ 132 TGO). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirGemeindeVerband

open AustrianLawLean AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ihre Tiroler Gemeinde hat 90 Einwohner und wählt 2028 bei den allgemeinen Wahlen. Hat der neue Gemeinderat noch
neun Mitglieder?
**Antwort:** Nein. In Tirol sind es seit 14. November 2026 sieben (§ 22 Abs 1 lit a TGO). Bei einer vor diesem Tag ausgeschriebenen Wahl waren
es neun. -/
theorem frage_gemeinderat_klein :
    TirGO.Mandat.mitgliederZahl ⟨2028, 1, 10⟩ true 90 = some 7 ∧ TirGO.Mandat.mitgliederZahl ⟨2026, 1, 10⟩ true 90 = some 9 := by decide +kernel

/-- **Frage:** Sie sind in Tirol Ersatzmitglied des Gemeinderates. Können Sie in den Überprüfungsausschuss gewählt werden?
**Antwort:** Nein. In Tirol sitzen dort nur Mitglieder des Gemeinderates (§ 24 Abs 2 TGO). -/
theorem frage_ueberpruefungsausschuss : TirGO.Mandat.waehlbar .ueberpruefung false true = false := by decide

/-- **Frage:** Sie sind Bürgermeisterin in Tirol und erwarten Ihr Kind am 1. März 2027. Dürfen Sie schon ab 4. Jänner 2027 auf die
Ausübung des Amtes verzichten?
**Antwort:** Ja. In Tirol geht das frühestens acht Wochen vor der Geburt (§ 26 Abs 2 lit a TGO). Sie müssen die Erklärung spätestens
einen Monat vorher beim Gemeindeamt einbringen. -/
theorem frage_verzicht_geburt :
    TirGO.Mandat.verzichtZulaessig ⟨2027, 1, 4⟩ TirGO.Mandat.beispielMutter = some .ja := by decide +kernel

/-- **Frage:** Ihr Tiroler Gemeindeverband hat dreizehn Gemeinden. Kommt er ohne Verbandsausschuss aus?
**Antwort:** Nein. In Tirol ist ab mehr als zwölf Gemeinden einer zu bilden (§ 134 Abs 1 TGO). -/
theorem frage_verbandsausschuss : TirGO.Verband.ausschuss 13 .nein = .pflicht := by decide

/-- **Frage:** Ihre Tiroler Gemeinde trägt 35 % der Mittel eines Gemeindeverbandes, und die Satzung sagt nichts anderes. Entsendet sie
höchstens zwei weitere Vertreter?
**Antwort:** Ja. In Tirol gibt es je angefangene 10 Prozentpunkte über 20 % einen weiteren Vertreter (§ 135 Abs 1 TGO). -/
theorem frage_weitere_vertreter : TirGO.Verband.hoechstensWeitere ⟨2027, 1, 4⟩ false 3500 = some 2 := by decide +kernel

/-- **Frage:** Ihnen schuldet ein Tiroler Gemeindeverband Geld. Dürfen Sie die ganze offene Forderung von einer einzigen
Mitgliedsgemeinde verlangen?
**Antwort:** Ja. In Tirol haftet jede Gemeinde Dritten für die ganze Schuld (§ 141 Abs 2 TGO). -/
theorem frage_haftung_verband : TirGO.Verband.einforderbarCent ⟨2027, 1, 4⟩ 90000000 0 = some 90000000 := by decide +kernel

/-- **Frage:** Sie wollen mehr Vieh auf das Tiroler Gemeindegut treiben, als Sie mit eigenem Futter aus der Gemeinde überwintern
können. Dürfen Sie das?
**Antwort:** Nein. In Tirol besteht Weidebedarf nur für so viel Vieh, wie Sie so überwintern können (§ 70 Abs 2 TGO). Ist das
Gemeindegut eine Agrargemeinschaft, gelten deren Regeln, und die Antwort kann anders ausfallen. -/
theorem frage_weide : TirGO.Gemeindegut.weideBedarfGedeckt false 12 8 = .nein := by decide

/-- **Frage:** Sie führen einen Verein, und die Tiroler Gemeinde will aus wichtigem Grund unbefristet für ihn haften. Geht das im
Wirkungsbereich der Gemeinde?
**Antwort:** Nein. In Tirol sind solche Haftungen nur befristet und mit bestimmtem Höchstbetrag möglich (§ 86 Abs 2 TGO). -/
theorem frage_haftung_unbefristet : TirGO.Gemeindegut.haftungGedeckt ⟨2027, 1, 4⟩ .ja .ja .ja false true = some .nein := by decide +kernel

/-- **Frage:** Sie übertreten in Tirol eine gültige ortspolizeiliche Verordnung, die das zur Verwaltungsübertretung erklärt. Kostet die
Organstrafverfügung 40 Euro?
**Antwort:** Ja. In Tirol sind das mit Organstrafverfügung 40 Euro (§ 18 Abs 3 TGO). Sonst kann der Bürgermeister bis zu 2 000 Euro
verhängen (§ 18 Abs 2). -/
theorem frage_organstrafe :
    TirGO.Ortspolizei.organStrafeCent = 4000 ∧
      TirGO.Ortspolizei.geldstrafeImRahmen ⟨2027, 1, 4⟩ .ja true TirGO.Ortspolizei.organStrafeCent = some .ja := by decide +kernel

/-- **Frage:** Eine Verordnung Ihrer Tiroler Gemeinde wird am 4. Jänner 2027 im Verordnungsblatt kundgemacht und sagt nichts zum
Beginn. Gilt sie schon an diesem Tag?
**Antwort:** Nein. In Tirol wirkt sie erst mit Ablauf dieses Tages (§ 60 Abs 5 TGO). -/
theorem frage_kundmachung : TirGO.Ortspolizei.wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ none = some false := by decide +kernel

/-- **Frage:** Eine Mitteilung wurde in Ihrer Tiroler Gemeinde am 4. Jänner 2027 angeschlagen und hing zuletzt am 17. Jänner den
ganzen Tag. War das lang genug?
**Antwort:** Offen. In Tirol sind es zwei Wochen (§ 60 Abs 8 TGO). Sie sind erreicht, wenn der Anschlagtag mitzählt, sonst nicht. -/
theorem frage_amtstafel_tirol : TirGO.Ortspolizei.aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 17⟩ none = some .offen := by decide +kernel

end AustrianLawLean.Fragen.TirGemeindeVerband

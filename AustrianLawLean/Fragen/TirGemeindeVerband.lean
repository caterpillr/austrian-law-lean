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

/-- **Frage:** In einer Tiroler Gemeinde mit 90 Einwohnern wird 2028 bei den allgemeinen Wahlen gewählt. Hat der neue Gemeinderat noch neun Mitglieder?
**Antwort:** Nein, sieben (§ 22 Abs 1 lit a TGO, seit 14. November 2026); bei einer vor diesem Tag ausgeschriebenen Wahl waren es neun. -/
theorem frage_gemeinderat_klein :
    TirGO.Mandat.mitgliederZahl ⟨2028, 1, 10⟩ true 90 = some 7 ∧ TirGO.Mandat.mitgliederZahl ⟨2026, 1, 10⟩ true 90 = some 9 := by decide +kernel

/-- **Frage:** Darf ein Ersatzmitglied des Gemeinderates in Tirol in den Überprüfungsausschuss gewählt werden?
**Antwort:** Nein, dafür nur Mitglieder des Gemeinderates (§ 24 Abs 2 TGO). -/
theorem frage_ueberpruefungsausschuss : TirGO.Mandat.waehlbar .ueberpruefung false true = false := by decide

/-- **Frage:** Die Bürgermeisterin einer Tiroler Gemeinde erwartet ihr Kind am 1. März 2027. Darf sie schon ab 4. Jänner 2027 auf die Ausübung des Amtes verzichten?
**Antwort:** Ja, frühestens acht Wochen vor der Entbindung (§ 26 Abs 2 lit a TGO), wenn sie spätestens einen Monat vorher beim Gemeindeamt
einbringt. -/
theorem frage_verzicht_geburt :
    TirGO.Mandat.verzichtZulaessig ⟨2027, 1, 4⟩ TirGO.Mandat.beispielMutter = some .ja := by decide +kernel

/-- **Frage:** Ein Gemeindeverband in Tirol hat dreizehn Gemeinden. Kann er ohne Verbandsausschuss auskommen?
**Antwort:** Nein, ab mehr als zwölf Gemeinden ist einer zu bilden (§ 134 Abs 1 TGO). -/
theorem frage_verbandsausschuss : TirGO.Verband.ausschuss 13 .nein = .pflicht := by decide

/-- **Frage:** Eine Gemeinde trägt 35 % der Mittel eines Tiroler Gemeindeverbandes. Hat sie höchstens zwei weitere Vertreter zu entsenden
(die Satzung sagt nichts anderes)?
**Antwort:** Ja, je angefangene 10 Prozentpunkte über 20 % einen (§ 135 Abs 1 TGO). -/
theorem frage_weitere_vertreter : TirGO.Verband.hoechstensWeitere ⟨2027, 1, 4⟩ false 3500 = some 2 := by decide +kernel

/-- **Frage:** Darf ein Gläubiger eines Gemeindeverbandes die ganze offene Forderung von einer einzigen Mitgliedsgemeinde verlangen?
**Antwort:** Ja, die Gemeinden haften Dritten zur ungeteilten Hand (§ 141 Abs 2 TGO). -/
theorem frage_haftung_verband : TirGO.Verband.einforderbarCent ⟨2027, 1, 4⟩ 90000000 0 = some 90000000 := by decide +kernel

/-- **Frage:** Ein Tiroler Bauer will mehr Vieh auf das Gemeindegut treiben, als er mit eigenem Futter aus der Gemeinde überwintern kann.
Darf er das?
**Antwort:** Nein, Weidebedarf besteht nur für so viel Vieh, wie er so überwintern kann (§ 70 Abs 2 TGO). Ist das Gemeindegut als
Agrargemeinschaft reguliert, gelten zusätzlich deren Regeln. -/
theorem frage_weide : TirGO.Gemeindegut.weideBedarfGedeckt 12 8 = false := by decide

/-- **Frage:** Darf eine Tiroler Gemeinde in ihrem Verantwortungsbereich eine unbefristete Haftung für einen Verein übernehmen, wenn der Grund
wichtig ist?
**Antwort:** Nein, nur befristet und mit ziffernmäßig bestimmtem Betrag (§ 86 Abs 2 TGO). -/
theorem frage_haftung_unbefristet : TirGO.Gemeindegut.haftungGedeckt ⟨2027, 1, 4⟩ .ja .ja .ja false true = some .nein := by decide +kernel

/-- **Frage:** Jemand übertritt eine ortspolizeiliche Verordnung einer Tiroler Gemeinde. Kostet die Organstrafverfügung 40 Euro, und bleibt das
unter der Höchststrafe?
**Antwort:** Ja (wenn die Verordnung die Übertretung als Verwaltungsübertretung erklärt), 40 Euro sind es mit Organstrafverfügung (§ 18 Abs 3 TGO), verhängt werden dürfen höchstens 2 000 Euro (Abs 2). -/
theorem frage_organstrafe :
    TirGO.Ortspolizei.organStrafeCent = 4000 ∧
      TirGO.Ortspolizei.geldstrafeImRahmen ⟨2027, 1, 4⟩ true TirGO.Ortspolizei.organStrafeCent = some .ja := by decide +kernel

/-- **Frage:** Eine Verordnung einer Tiroler Gemeinde wird am 4. Jänner 2027 im Verordnungsblatt kundgemacht und sagt nichts zum Beginn. Gilt sie schon
an diesem Tag?
**Antwort:** Nein, sie wirkt erst mit Ablauf dieses Tages (§ 60 Abs 5 TGO). -/
theorem frage_kundmachung : TirGO.Ortspolizei.wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ none = some false := by decide +kernel

/-- **Frage:** Hängt eine Mitteilung einer Tiroler Gemeinde lang genug an der Amtstafel, wenn sie am 4. Jänner 2027 angeschlagen und zuletzt am
17. Jänner den ganzen Tag aushängt?
**Antwort:** Offen: Zählt der Anschlagtag mit, sind zwei Wochen erreicht, sonst nicht (§ 60 Abs 8 TGO). -/
theorem frage_amtstafel_tirol : TirGO.Ortspolizei.aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 17⟩ none = some .offen := by decide +kernel

end AustrianLawLean.Fragen.TirGemeindeVerband

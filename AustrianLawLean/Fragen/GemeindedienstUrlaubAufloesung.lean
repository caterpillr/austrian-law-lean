import AustrianLawLean.StmkGVBG.Verbrauch
import AustrianLawLean.StmkGVBG.Aufloesung
import AustrianLawLean.SbgGVBG.Verbrauch
import AustrianLawLean.SbgGVBG.Aufloesung

/-!
# Fragen: Urlaub, Krankheit und Ende des Dienstverhältnisses bei Gemeinden in der Steiermark und in Salzburg

Beispielfragen zu den Vertragsbedienstetengesetzen der steirischen und der Salzburger Gemeinden. Die Antworten gelten im
Modell (siehe die Dateiköpfe) und für die genannten Zeitpunkte. Die Städte mit eigenem Statut sind nicht erfasst. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindedienstUrlaubAufloesung

open AustrianLawLean

/-- **Frage:** Eine Vertragsbedienstete einer steirischen Gemeinde ist 2027 im Auslandsurlaub vier Tage krank, ohne in einer
Krankenanstalt behandelt worden zu sein. Bekommt sie die Urlaubsstunden zurück?
**Antwort:** Nein. Bei Erkrankung im Ausland zählt die Krankheit nur, wenn eine stationäre oder ambulante Behandlung in einer
Krankenanstalt stattfand (§ 26g Abs 2 GVBG). -/
theorem frage_stmk_ausland_krank :
    StmkGVBG.Verbrauch.freieStunden 2027
      { StmkGVBG.Verbrauch.beispielKrank with imAusland := true } = some 0 := by decide

/-- **Frage:** Eine Vertragsbedienstete einer steirischen Gemeinde beginnt am 1. März 2027 und hat 200 Stunden Jahresurlaub.
Darf sie bis Ende März 24 Stunden (drei Tage) verbrauchen?
**Antwort:** Nein. In den ersten sechs Monaten ist höchstens ein Zwölftel je begonnenem Monat zulässig, im ersten Monat also
rund 16,7 Stunden (§ 26e Abs 2 GVBG). -/
theorem frage_stmk_urlaub_erster_monat :
    StmkGVBG.Verbrauch.verbrauchAmAnfang ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 200 24 = some false := by decide +kernel

/-- **Frage:** Eine steirische Gemeinde entlässt einen Vertragsbediensteten, ohne dass ein Entlassungsgrund vorliegt, der
angeführte Grund würde aber eine Kündigung tragen. Ist die Erklärung damit wirkungslos?
**Antwort:** Nein. Sie gilt als Kündigung (§ 33 Abs 3 GVBG). -/
theorem frage_stmk_entlassung :
    StmkGVBG.Aufloesung.entlassungsFolge .nein .ja = .kuendigung := by decide

/-- **Frage:** Eine steirische Gemeinde ändert ihre Organisation und kündigt jemandem, der dort schon zehn Jahre ohne
Unterbrechung arbeitet. Darf sie das mit der Organisationsänderung begründen?
**Antwort:** Nein, dieser Grund (§ 35 Abs 2 lit f GVBG) greift nach zehn Jahren nicht mehr. Ob die Kündigung aus einem anderen
Grund zulässig ist, ist damit nicht gesagt. -/
theorem frage_stmk_zehn_jahre :
    StmkGVBG.Aufloesung.zifferTraegt ⟨2027, 1, 1⟩ .f
      { StmkGVBG.Aufloesung.beispielLage with ununterbrocheneMonate := 120 } = some .nein := by decide

/-- **Frage:** Eine Salzburger Gemeinde will einem Vollzeitbediensteten vorschreiben, drei Wochen (120 Stunden) alten Urlaub zu
verbrauchen, nachdem sie ihn schriftlich aufgefordert hat. Darf sie das?
**Antwort:** Nein. Angeordnet werden darf höchstens der Verbrauch von zwei Wochen oder 80 Stunden (§ 42 Abs 1 Gem-VBG). -/
theorem frage_sbg_anordnung :
    SbgGVBG.Verbrauch.anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 120 40 40 true 0 = some .nein := by decide

/-- **Frage:** Eine Salzburger Gemeinde bezahlte eine Ausbildung für 6 000 Euro (über der gesetzlichen Schwelle; vorher war der
volle Ersatz vereinbart). Die Bedienstete kündigt selbst, und das Dienstverhältnis endet am 1. Jänner 2027, genau 24 volle
Monate nach dem Ende der Ausbildung. Muss sie etwas ersetzen?
**Antwort:** Ja, die Hälfte, also 3 000 Euro (§ 114 Abs 5 Gem-VBG in der Fassung ab 16. Juli 2026: je vollendetem Monat ein
Achtundvierzigstel weniger). -/
theorem frage_sbg_ausbildungskosten :
    SbgGVBG.Aufloesung.ausbildungsErsatz ⟨2027, 1, 1⟩ 600000 600000 250000 24 .kuendigungBediensteter = some 300000 := by
  decide

/-- **Frage:** Muss eine Salzburger Gemeinde, die erst am 50. Tag nach Bekanntwerden der Gründe kündigt, als verspätet gelten?
**Antwort:** Offen. Binnen sechs Wochen ist die Kündigung jedenfalls rechtzeitig; dass eine spätere verspätet wäre, sagt § 116
Abs 6 Gem-VBG nicht. -/
theorem frage_sbg_spaete_kuendigung :
    SbgGVBG.Aufloesung.rechtzeitigGekuendigt ⟨2027, 2, 20⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 20⟩ true = some .offen := by decide +kernel

/-- **Frage:** Ein Salzburger Gemeindebediensteter, für den das Gemeinde-Personalvertretungsgesetz gilt, bekommt am 4. Jänner
2027 die Entlassung. Kann er sie am 12. April 2027 noch vor Gericht anfechten?
**Antwort:** Nein, die Frist beträgt drei Monate ab Zugang (§ 119 Abs 6 Gem-VBG). Weil der 4. April 2027 ein Sonntag ist, endet
sie am Montag, 5. April 2027. -/
theorem frage_sbg_anfechtung :
    SbgGVBG.Aufloesung.entlassungAnfechtbar (Grundlagen.Fristende.argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 4, 12⟩
      = some .nein := by decide +kernel

/-- **Frage:** Eine Salzburger Vertragsbedienstete kündigt selbst und will während der Kündigungsfrist Zeit für die Jobsuche. Ihre
Wochendienstzeit sind 40 Stunden. Stehen ihr mindestens vier Stunden je Woche zu?
**Antwort:** Ja, auf begründeten Antrag mindestens ein Zehntel der Wochendienstzeit, also vier Stunden, wenn sie keinen
Pensionsanspruch hat (§ 118 Gem-VBG). -/
theorem frage_sbg_jobsuche :
    SbgGVBG.Aufloesung.sonderurlaubZehntel ⟨2027, 1, 1⟩ true true false 40 = some 40 := by decide

end AustrianLawLean.Fragen.GemeindedienstUrlaubAufloesung

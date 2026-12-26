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

/-- **Frage:** Sie sind Vertragsbedienstete einer steirischen Gemeinde und 2027 im Auslandsurlaub vier Tage krank, ohne in einer
Krankenanstalt behandelt worden zu sein. Bekommen Sie die Urlaubsstunden zurück?
**Antwort:** Nein. In der Steiermark zählt eine Krankheit im Ausland nur, wenn Sie stationär oder ambulant in einer Krankenanstalt
behandelt wurden. -/
theorem frage_stmk_ausland_krank :
    StmkGVBG.Verbrauch.freieStunden 2027
      { StmkGVBG.Verbrauch.beispielKrank with imAusland := true } = some 0 := by decide

/-- **Frage:** Sie beginnen am 1. März 2027 bei einer steirischen Gemeinde und haben 200 Stunden Jahresurlaub. Dürfen Sie bis Ende
März 24 Stunden verbrauchen?
**Antwort:** Nein. In der Steiermark ist in den ersten sechs Monaten höchstens ein Zwölftel je begonnenem Monat erlaubt. Im ersten
Monat sind das rund 16,7 Stunden. -/
theorem frage_stmk_urlaub_erster_monat :
    StmkGVBG.Verbrauch.verbrauchAmAnfang ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 200 24 = some false := by decide +kernel

/-- **Frage:** Eine steirische Gemeinde entlässt Sie, ohne dass ein Entlassungsgrund vorliegt, der angeführte Grund würde aber eine
Kündigung tragen. Ist die Erklärung damit wirkungslos?
**Antwort:** Nein. In der Steiermark gilt sie dann als Kündigung. -/
theorem frage_stmk_entlassung :
    StmkGVBG.Aufloesung.entlassungsFolge .nein .ja = .kuendigung := by decide

/-- **Frage:** Sie arbeiten seit zehn Jahren ununterbrochen bei einer steirischen Gemeinde. Darf sie Ihre Kündigung damit begründen,
dass sich die Organisation ändert?
**Antwort:** Nein, in der Steiermark greift dieser Grund nach zehn Jahren nicht mehr. Ob die Kündigung aus einem anderen Grund
zulässig ist, ist damit nicht gesagt. -/
theorem frage_stmk_zehn_jahre :
    StmkGVBG.Aufloesung.zifferTraegt ⟨2027, 1, 1⟩ .f
      { StmkGVBG.Aufloesung.beispielLage with ununterbrocheneMonate := 120 } = some .nein := by decide

/-- **Frage:** Sie arbeiten Vollzeit bei einer Salzburger Gemeinde. Darf sie Ihnen nach schriftlicher Aufforderung den Verbrauch von
drei Wochen (120 Stunden) altem Urlaub vorschreiben?
**Antwort:** Nein. In Salzburg darf höchstens der Verbrauch von zwei Wochen oder 80 Stunden angeordnet werden. -/
theorem frage_sbg_anordnung :
    SbgGVBG.Verbrauch.anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 120 40 40 true 0 = some .nein := by decide

/-- **Frage:** Eine Salzburger Gemeinde hat Ihre Ausbildung um 6 000 Euro bezahlt, mehr als die gesetzliche Schwelle, und Sie haben
den vollen Ersatz vereinbart. Sie kündigen, und das Dienstverhältnis endet am 1. Jänner 2027, 24 volle Monate nach der Ausbildung.
Müssen Sie etwas ersetzen?
**Antwort:** Ja, in Salzburg die Hälfte, also 3 000 Euro. Für jeden vollen Monat nach der Ausbildung wird es um ein
Achtundvierzigstel weniger. -/
theorem frage_sbg_ausbildungskosten :
    SbgGVBG.Aufloesung.ausbildungsErsatz ⟨2027, 1, 1⟩ 600000 600000 250000 24 .kuendigungBediensteter = some 300000 := by
  decide

/-- **Frage:** Eine Salzburger Gemeinde kündigt Sie erst am 50. Tag, nachdem ihr die Gründe bekannt wurden. Ist die Kündigung damit
verspätet?
**Antwort:** Offen. In Salzburg ist sie innerhalb von sechs Wochen jedenfalls rechtzeitig. Dass eine spätere Kündigung verspätet
wäre, sagt das Gesetz nicht. -/
theorem frage_sbg_spaete_kuendigung :
    SbgGVBG.Aufloesung.rechtzeitigGekuendigt ⟨2027, 2, 20⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 20⟩ true = some .offen := by decide +kernel

/-- **Frage:** Sie sind Salzburger Gemeindebediensteter, für den das Personalvertretungsgesetz gilt, und bekommen am 4. Jänner 2027
die Entlassung. Können Sie sie am 12. April 2027 noch vor Gericht anfechten?
**Antwort:** Nein, in Salzburg haben Sie dafür drei Monate ab Zugang. Weil der 4. April 2027 ein Sonntag ist, endet die Frist am
Montag, 5. April 2027. -/
theorem frage_sbg_anfechtung :
    SbgGVBG.Aufloesung.entlassungAnfechtbar (Grundlagen.Fristende.argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 4, 12⟩
      = some .nein ∧
    SbgGVBG.Aufloesung.entlassungAnfechtbar (Grundlagen.Fristende.argKalender .nein) true ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩
      = some .ja := by decide +kernel

/-- **Frage:** Sie arbeiten 40 Stunden pro Woche bei einer Salzburger Gemeinde und kündigen selbst. Stehen Ihnen während der
Kündigungsfrist mindestens vier Stunden je Woche für die Jobsuche zu?
**Antwort:** Ja, in Salzburg auf begründeten Antrag mindestens ein Zehntel der Wochendienstzeit, also vier Stunden. Das gilt nicht,
wenn Sie schon einen Pensionsanspruch haben. -/
theorem frage_sbg_jobsuche :
    SbgGVBG.Aufloesung.sonderurlaubZehntel ⟨2027, 1, 1⟩ true true false 40 = some 40 ∧
    SbgGVBG.Aufloesung.sonderurlaubZehntel ⟨2027, 1, 1⟩ true true true 40 = some 0 := by decide

end AustrianLawLean.Fragen.GemeindedienstUrlaubAufloesung

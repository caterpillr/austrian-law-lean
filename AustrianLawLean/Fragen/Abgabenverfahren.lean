import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.BAO.Saeumnis
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.BAO.Wiederaufnahme

/-!
# Fragen: Abgabenverfahren

Beispielfragen an die Module von AP 55. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abgabenverfahren

/-! ## Abgabenverfahren: Beschwerde, Zahlung, Verjährung -/

open AVG.Fristen BAO.Beschwerde in
/-- **Frage:** Mein Einkommensteuerbescheid wurde mir am Donnerstag, 3. Dezember 2026, zugestellt. Kann ich
    noch am Montag, 4. Jänner 2027, eine Beschwerde zur Post geben und ist sie dann rechtzeitig?
    **Antwort:** Ja, die Beschwerdefrist beträgt einen Monat (§ 245 Abs 1 BAO), nicht vier Wochen wie nach
    dem VwGVG. Der 3. Jänner 2027 ist ein Sonntag, also endet die Frist am Montag, 4. Jänner 2027
    (§ 108 Abs 3 BAO). -/
theorem frage_beschwerdefrist :
    pruefe kalender2026 (some (tagNr 2026 12 3)) none
      { uebergabe := tagNr 2027 1 4, einlangen := some (tagNr 2027 1 6) } = .rechtzeitig := by
  decide

open AVG.Fristen BAO.Beschwerde in
/-- **Frage:** Ich gebe die Beschwerde gegen meinen Steuerbescheid (Zustellung am 3. Dezember 2026) erst am
    Dienstag, 5. Jänner 2027, zur Post. Ist sie noch rechtzeitig?
    **Antwort:** Nein, die Frist endete am Montag, 4. Jänner 2027. Die Tage des Postenlaufes werden zwar
    nicht eingerechnet (§ 108 Abs 4 BAO), aber nur, wenn die Übergabe an die Post noch innerhalb der Frist
    liegt. -/
theorem frage_zu_spaet_zur_post :
    pruefe kalender2026 (some (tagNr 2026 12 3)) none
      { uebergabe := tagNr 2027 1 5, einlangen := some (tagNr 2027 1 7) } = .verspaetet := by
  decide

open AVG.Fristen BAO.Saeumnis in
/-- **Frage:** Mein Bescheid war am Montag, 4. Jänner 2027, fällig. Ich zahle die 6 000 Euro erst am Freitag,
    8. Jänner, war aber die letzten sechs Monate immer pünktlich. Muss ich einen Säumniszuschlag zahlen?
    **Antwort:** Nein, die Säumnis beträgt nur drei Werktage (der 6. Jänner ist ein Feiertag) und damit
    nicht mehr als fünf Tage (§ 217 Abs 5 BAO). Ohne pünktliche Vorgeschichte wären es 2 % von 6 000 Euro,
    also 120 Euro. Angenommen: kein Antrag auf Herabsetzung (§ 217 Abs 7 BAO), sonst käme es auf das grobe Verschulden an. -/
theorem frage_saeumniszuschlag_fuenf_tage :
    erster kalender2026
      { betragCent := 600000, faellig := tagNr 2027 1 4, entrichtet := tagNr 2027 1 8,
        puenktlichSechsMonate := true } = .keinWegenFuenfTagen := by
  decide

open AVG.Fristen BAO.Saeumnis in
/-- **Frage:** Ich zahle eine Steuernachforderung von 1 000 Euro um drei Wochen zu spät und war schon
    öfter säumig. Wird ein Säumniszuschlag festgesetzt?
    **Antwort:** Nein, der Säumniszuschlag wäre 2 % von 1 000 Euro, also 20 Euro, und Säumniszuschläge unter
    50 Euro werden nicht festgesetzt (§ 217 Abs 10 BAO). Bei 6 000 Euro wären es 120 Euro. Angenommen: kein Antrag auf
    Herabsetzung (§ 217 Abs 7 BAO), sonst käme es auf das grobe Verschulden an. -/
theorem frage_saeumniszuschlag_bagatelle :
    erster kalender2026
      { betragCent := 100000, faellig := tagNr 2027 1 4, entrichtet := tagNr 2027 1 25 }
      = .keinWegenBagatelle := by
  decide

open AVG.Fristen BAO.Verjaehrung in
/-- **Frage:** Ich habe für 2020 nie eine Steuererklärung abgegeben, und das Finanzamt hat nie etwas
    unternommen. Kann es mir am 5. Dezember 2026 noch Einkommensteuer für 2020 vorschreiben?
    **Antwort:** Nein, die Verjährungsfrist von fünf Jahren begann mit Ablauf des Jahres 2020 und endete mit
    Ablauf des Jahres 2025 (§§ 207, 208 BAO). Hätte es 2023 eine nach außen erkennbare Amtshandlung
    gesetzt, wäre die Frist bis Ende 2026 verlängert worden (§ 209 Abs 1 BAO). -/
theorem frage_verjaehrung_2020 :
    festsetzungsrecht { entstehung := ⟨2020, 12, 31⟩ } (tagNr 2026 12 5) = .verjaehrtRelativ := by
  decide

open AVG.Fristen BAO.Wiederaufnahme BAO.Verjaehrung in
/-- **Frage:** Das Finanzamt entdeckt bei einer Prüfung im Jänner 2027 eine Rechnung, die den
    Einkommensteuerbescheid 2021 ändern würde (rechtskräftig seit 15. März 2022). Kann es das Verfahren
    noch wiederaufnehmen?
    **Antwort:** Nein, die Verjährung ist mit Ablauf des Jahres 2026 eingetreten, ein Antrag davor wurde
    nicht gestellt, und die drei Jahre ab Rechtskraft sind vorbei (§ 304 BAO). Im Dezember 2026 wäre es
    noch möglich gewesen (im Ermessen). -/
theorem frage_wiederaufnahme_nach_verjaehrung :
    pruefe kalender2026 { entstehung := ⟨2021, 12, 31⟩ } (some .neuHervorgekommen) true false
      ⟨2022, 3, 15⟩ (tagNr 2027 1 15) = .verjaehrtNichtMehrZulaessig := by
  decide

end AustrianLawLean.Fragen.Abgabenverfahren

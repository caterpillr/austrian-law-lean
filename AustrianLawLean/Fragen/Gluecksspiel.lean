import AustrianLawLean.GSpG.Begriffe
import AustrianLawLean.GSpG.Spielbank
import AustrianLawLean.GSpG.Strafen

/-!
# Fragen: Glücksspiel

Beispielfragen an die Module von AP 75. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gluecksspiel

/-! ## Spielen im Lokal und unter Freunden -/

open GSpG.Begriffe in
/-- **Frage:** Wir spielen in unserem Wohnzimmer jeden Freitag Poker, jeder zahlt 20 Euro ein, der
    Gewinner nimmt alles. Niemand von uns verdient daran. Ist das eine verbotene Ausspielung nach dem
    Glücksspielgesetz?
    **Antwort:** Nein, eine Ausspielung verlangt einen Unternehmer, der selbstständig nachhaltig Einnahmen
    aus dem Glücksspiel erzielen will (§ 2 Abs 1 und 2 GSpG); Poker bleibt ein Glücksspiel (§ 1 Abs 2),
    aber ohne Unternehmer gibt es keine verbotene Ausspielung. Ob das Strafgesetzbuch eingreift
    (§ 168), hängt von der Absicht ab, einem anderen einen Vermögensvorteil zuzuwenden. -/
theorem pokerrunde_unter_freunden :
    pokerrunde.einordnung ≠ .verboteneAusspielung := by
  decide

open GSpG.Begriffe in
/-- **Frage:** Ich betreibe ein Gasthaus und veranstalte bei mir ein Kartenturnier: 10 Euro Einsatz, 40
    Teilnehmer, wir schütten 400 Euro aus, einmal im Quartal, im Lokal. Ist das noch erlaubt?
    **Antwort:** Ja, nach § 4 Abs 6 GSpG fällt ein Kartenturnier zum bloßen Zeitvertreib aus dem
    Glücksspielmonopol, wenn der Einsatz höchstens 10 Euro beträgt, höchstens 100 Spieler teilnehmen, die
    Gewinne die Einsätze nicht übersteigen, es im Gastgewerbe höchstens einmal im Quartal stattfindet und
    am selben Ort höchstens eines im Monat. Die Anzeige bei der Glücksspielaufsichtsbehörde (Finanzamt
    Österreich) ist eine eigene Pflicht (nicht modelliert). -/
theorem kartenturnier_im_gasthaus :
    kartenturnier.einordnung = .vomMonopolAusgenommen .kartenturnier := by
  decide

open GSpG.Begriffe in
/-- **Frage:** Wir veranstalten ein Gasthausturnier mit 11 Euro Einsatz. Gilt die Ausnahme für
    Kartenturniere dann noch?
    **Antwort:** Nein, die Ausnahme in § 4 Abs 6 GSpG gilt nur bis 10 Euro Einsatz pro Teilnehmer; bei 11
    Euro ist es eine Ausspielung, und ohne Konzession ist sie verboten, sofern der Veranstalter Unternehmer
    ist. -/
theorem turnier_mit_11_euro :
    (turnierMit 1100 40 40000).einordnung = .verboteneAusspielung := by
  decide

/-! ## Strafen -/

open GSpG.Strafen in
/-- **Frage:** Ich habe in meinem Lokal ohne Bewilligung vier Spielautomaten aufgestellt und wurde schon
    einmal erwischt. Drohen mir jetzt je Gerät mindestens 6 000 Euro?
    **Antwort:** Ja, bei mehr als drei Geräten und Wiederholung beträgt die Geldstrafe nach § 52 Abs 2
    GSpG für jeden Glücksspielautomaten 6 000 bis 60 000 Euro; bei vier Geräten sind das im Modell in der
    Summe 24 000 bis 240 000 Euro. -/
theorem vier_automaten_wiederholung :
    rahmenProGeraet 4 true = (6000, 60000) ∧ rahmenGesamt 4 true = (24000, 240000) := by
  decide

open GSpG.Strafen in
/-- **Frage:** Ich habe zu Hause ein Spiel mit Gewinnabsicht veranstaltet, und es ist zugleich eine
    verbotene Ausspielung nach dem Glücksspielgesetz und ein Glücksspiel nach dem Strafgesetzbuch. Werde
    ich vom Gericht und von der Verwaltungsbehörde bestraft?
    **Antwort:** Nein, nicht von beiden: Ist durch eine Tat sowohl die Verwaltungsübertretung nach § 52
    GSpG als auch § 168 StGB verwirklicht, wird nur nach § 52 bestraft (Abs 3). -/
theorem nur_verwaltungsstrafe_nicht_beides :
    folge true true = .nurVerwaltungsstrafe := by
  decide

/-! ## Spielerschutz in der Spielbank -/

open GSpG.Spielbank in
/-- **Frage:** Ich bin 17 und möchte mit meinen Freunden, die schon 18 sind, in die Spielbank. Darf ich
    hinein?
    **Antwort:** Nein, der Besuch der Spielbank ist nach § 25 Abs 1 GSpG nur Personen gestattet, die das
    achtzehnte Lebensjahr vollendet haben. -/
theorem mit_17_in_die_spielbank :
    zutritt { alter := 17 } = .verwehrtMinderjaehrig := by
  decide

end AustrianLawLean.Fragen.Gluecksspiel

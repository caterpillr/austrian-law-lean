import AustrianLawLean.SbgBSFG.Umfang
import AustrianLawLean.SbgBSFG.Pflichten
import AustrianLawLean.SbgBSFG.Ausbildung
import AustrianLawLean.SbgBSFG.Verband

/-!
# Fragen: Salzburger Bergsportführergesetz (Umfang, Pflichten, Ausbildung, Verband)

Beispielfragen an die Module `SbgBSFG.Umfang`, `SbgBSFG.Pflichten`, `SbgBSFG.Ausbildung` und `SbgBSFG.Verband`. Die Antworten gelten im Modell
für Salzburg ab dem 1. April 2011, mit den Annahmen der Dateiköpfe. Fragen zur Erteilung, zum Erlöschen und zu den Strafen stehen in
`Fragen.Bergfuehrer`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BergsportSalzburg

open AustrianLawLean.SbgBSFG.Umfang in
/-- **Frage:** Eine Berg- und Schiführerin will gegen Entgelt eine Canyoningtour führen. Deckt das in Salzburg ihre Salzburger Bewilligung?
    **Antwort:** Nein: Für Canyoningführer verlangt § 3 Abs 1 Z 2 eine eigene Bewilligung (**Lesart**: Das „insbesondere“ in
    § 4 Abs 1 reicht nicht weiter als § 3). -/
theorem frage_canyoning_mit_bergfuehrerschein :
    bergfuehrerBefugnis ⟨2026, 7, 1⟩ .canyoning .fuehren .alpin false = some .nichtGedeckt := by decide

open AustrianLawLean.SbgBSFG.Umfang in
/-- **Frage:** Ein Schilehrer führt an einem Tag im Rahmen des Schischulbetriebs eine Schitour auf einer Abfahrt von der Bergstation
    neben der markierten Piste. Er hat nur den Lehrgang über alpine Gefahren mit Erfolg besucht. Darf er das in Salzburg ohne Bergführerbewilligung?
    **Antwort:** Ja: Für solche Abfahrten lässt § 3 Abs 2 den Lehrgang genügen. -/
theorem frage_schilehrer_bergstation : schilehrerAusnahme ⟨2026, 1, 15⟩ beispielSchilehrer = some true := by decide

open AustrianLawLean.SbgBSFG.Umfang in
/-- **Frage:** Ein alpiner Verein führt Mitglieder auf eine Bergtour; der Verein nimmt dafür einen Euro mehr ein, als sein Aufwand ist.
    Bleibt die Führung vom Salzburger Bergsportführergesetz ausgenommen?
    **Antwort:** Nein: § 1 Abs 2 Z 4 lit b verlangt, dass dem Verein kein den Aufwand übersteigendes Entgelt zukommt. -/
theorem frage_verein_ueberschuss :
    ausgenommen ⟨2026, 7, 1⟩ (.verein { beispielVerein with vereinEntgeltCent := 100100 }) = some .nein := by decide

open AustrianLawLean.SbgBSFG.Pflichten in
/-- **Frage:** Ein Gast liegt verletzt an einer Stelle, die der Führer nur unter der Gefahr einer schweren eigenen Verletzung erreichen kann.
    Muss der Führer in Salzburg trotzdem selbst helfen?
    **Antwort:** Nein: § 7 Abs 1 Z 2 nimmt diese Hilfeleistung aus. -/
theorem frage_hilfe_schwere_gefahr : hilfeGeschuldet ⟨2026, 7, 1⟩ .schwer = some false := by decide

open AustrianLawLean.SbgBSFG.Pflichten in
/-- **Frage:** Die Ausrüstung eines Gastes ist mangelhaft, er ist den Schwierigkeiten der Tour aber gewachsen. Muss der Führer in Salzburg die
    Führung ablehnen?
    **Antwort:** Ja: Nach § 7 Abs 2 genügt die mangelhafte Ausrüstung. -/
theorem frage_ausruestung_mangelhaft : ablehnenPflicht ⟨2026, 7, 1⟩ true false = some true := by decide

open AustrianLawLean.SbgBSFG.Pflichten in
/-- **Frage:** Eine Bergsportführerin ist wegen einer Erkrankung in Salzburg nicht zur Fortbildung gekommen. Ist ihre Pflicht damit versäumt?
    **Antwort:** Nein, wenn der Grund triftig ist: Dann hat sie an der nächsten Fortbildung teilzunehmen (§ 12 Abs 2). -/
theorem frage_fortbildung_krank :
    fortbildung ⟨2026, 7, 1⟩ { beispielIntervall with triftigerGrund := .ja } = some .naechsteTeilnehmen := by decide

open AustrianLawLean.SbgBSFG.Ausbildung in
/-- **Frage:** Eine Person wird am 15. Juni 2026 achtzehn und hat die Eignungsprüfung bestanden. Darf sie am 14. Juni 2026 zum
    Salzburger Ausbildungslehrgang zugelassen werden?
    **Antwort:** Nein: Das 18. Lebensjahr ist erst am Geburtstag vollendet (**Lesart** wie in § 903 Satz 1 ABGB). -/
theorem frage_lehrgang_vor_geburtstag : lehrgangZulassung ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true .ja = some .nein := by decide +kernel

open AustrianLawLean.SbgBSFG.Ausbildung in
/-- **Frage:** Ein Anwärter hat am Lehrgang teilgenommen, aber nur fünf Wochen als Berg- und Schiführeranwärter gearbeitet. Ist er in Salzburg
    zur Prüfung zuzulassen?
    **Antwort:** Offen (auch wenn die Richtlinien erfüllt sind): § 9 Abs 4 verlangt nur die Teilnahme am Lehrgang; die sechs Wochen nennt Abs 1 als Pflicht während der
    Ausbildung. -/
theorem frage_pruefung_fuenf_wochen : bergfuehrerPruefungZulassung ⟨2026, 7, 1⟩ true 35 .ja = some .offen := by decide

open AustrianLawLean.SbgBSFG.Verband in
/-- **Frage:** Ein Bergsportführer verliert die Befugnis, weil er nicht mehr verlässlich ist. Kann er freiwilliges Mitglied des
    Salzburger Verbands werden?
    **Antwort:** Nein: § 18 Abs 4 nennt nur den Verlust der Staatsangehörigkeit oder der gesundheitlichen Eignung und den Verzicht
    (**Lesart**: abschließend). -/
theorem frage_freiwillig_nach_unzuverlaessigkeit : freiwilligAufnehmbar ⟨2026, 7, 1⟩ true .unverlaesslich = some false := by decide

open AustrianLawLean.SbgBSFG.Verband in
/-- **Frage:** Bei der Vollversammlung des Salzburger Bergsportführerverbands sind nach einer halben Stunde von zehn Mitgliedern nur der Präsident und zwei weitere da. Ist sie
    beschlussfähig?
    **Antwort:** Ja, wenn alle ordnungsgemäß eingeladen wurden: Nach 30 Minuten zählt die Anzahl nicht mehr. -/
theorem frage_versammlung_nach_halber_stunde :
    vollversammlungBeschlussfaehig ⟨2026, 7, 1⟩ { beispielVersammlung with anwesend := 3, minutenNachBeginn := 30 } = some .ja := by
  decide

open AustrianLawLean.SbgBSFG.Verband in
/-- **Frage:** Der Disziplinarausschuss des Salzburger Verbands will gegen ein Mitglied eine Geldstrafe von 3 000 Euro verhängen. Darf er das?
    **Antwort:** Nein: § 27 Abs 3 erlaubt höchstens 2 500 Euro. -/
theorem frage_disziplinar_3000 : strafeZulaessig ⟨2026, 7, 1⟩ (.geld 300000) = some false := by decide

end AustrianLawLean.Fragen.BergsportSalzburg

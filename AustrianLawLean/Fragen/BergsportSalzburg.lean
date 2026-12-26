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
/-- **Frage:** Sie sind Berg- und Schiführerin in Salzburg und wollen gegen Entgelt eine Canyoningtour führen. Reicht dafür Ihre
    Bergführerbewilligung?
    **Antwort:** Nein. In Salzburg brauchen Sie dafür nach unserer Auslegung eine eigene Canyoningführerbewilligung. -/
theorem frage_canyoning_mit_bergfuehrerschein :
    bergfuehrerBefugnis ⟨2026, 7, 1⟩ .canyoning .fuehren .alpin false = some .nichtGedeckt ∧
    noetigeBewilligung .canyoning = .canyoningfuehrer := by decide

open AustrianLawLean.SbgBSFG.Umfang in
/-- **Frage:** Sie sind Schilehrer in Salzburg und führen für Ihre Schischule eine eintägige Schitour. Die Abfahrt beginnt an der
    Bergstation und liegt neben der markierten Piste, und Sie haben den Lehrgang über alpine Gefahren bestanden. Dürfen Sie das ohne
    Bergführerbewilligung?
    **Antwort:** Ja. Für solche Abfahrten genügt in Salzburg dieser Lehrgang. -/
theorem frage_schilehrer_bergstation : schilehrerAusnahme ⟨2026, 1, 15⟩ beispielSchilehrer = some true := by decide

open AustrianLawLean.SbgBSFG.Umfang in
/-- **Frage:** Sie führen für einen alpinen Verein in Salzburg Mitglieder auf eine Bergtour. Der Verein nimmt dafür einen Euro mehr
    ein, als er ausgibt. Bleibt Ihre Führung vom Bergsportführergesetz ausgenommen?
    **Antwort:** Nein. In Salzburg darf der Verein dafür nicht mehr bekommen, als sein Aufwand ist. -/
theorem frage_verein_ueberschuss :
    ausgenommen ⟨2026, 7, 1⟩ (.verein { beispielVerein with vereinEntgeltCent := 100100 }) = some .nein := by decide

open AustrianLawLean.SbgBSFG.Pflichten in
/-- **Frage:** Sie führen als Bergsportführer in Salzburg eine Gruppe. Einen verletzten Gast erreichen Sie nur, wenn Sie selbst eine
    schwere Verletzung riskieren. Müssen Sie trotzdem selbst helfen?
    **Antwort:** Nein. Eine solche Hilfe müssen Sie in Salzburg nicht leisten. -/
theorem frage_hilfe_schwere_gefahr : hilfeGeschuldet ⟨2026, 7, 1⟩ .schwer = some false := by decide

open AustrianLawLean.SbgBSFG.Pflichten in
/-- **Frage:** Sie sind Bergsportführerin in Salzburg. Ein Gast ist mangelhaft ausgerüstet, wäre der Tour aber gewachsen. Müssen Sie
    die Führung ablehnen?
    **Antwort:** Ja. In Salzburg genügt dafür die mangelhafte Ausrüstung. -/
theorem frage_ausruestung_mangelhaft : ablehnenPflicht ⟨2026, 7, 1⟩ true false = some true := by decide

open AustrianLawLean.SbgBSFG.Pflichten in
/-- **Frage:** Sie sind Bergsportführerin in Salzburg und waren wegen einer Krankheit nicht bei der Fortbildung. Haben Sie Ihre
    Pflicht versäumt?
    **Antwort:** Nein, wenn der Grund triftig ist. Dann müssen Sie in Salzburg an der nächsten Fortbildung teilnehmen. -/
theorem frage_fortbildung_krank :
    fortbildung ⟨2026, 7, 1⟩ { beispielIntervall with triftigerGrund := .ja } = some .naechsteTeilnehmen := by decide

open AustrianLawLean.SbgBSFG.Ausbildung in
/-- **Frage:** Sie werden am 15. Juni 2026 achtzehn und haben die Eignungsprüfung bestanden. Können Sie schon am 14. Juni in Salzburg
    zum Ausbildungslehrgang für Berg- und Schiführer zugelassen werden?
    **Antwort:** Nein. In Salzburg müssen Sie 18 sein, und das sind Sie erst an Ihrem Geburtstag. -/
theorem frage_lehrgang_vor_geburtstag :
    lehrgangZulassung ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true .ja = some .nein ∧
    lehrgangZulassung ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ true .ja = some .ja := by decide +kernel

open AustrianLawLean.SbgBSFG.Ausbildung in
/-- **Frage:** Sie haben in Salzburg am Lehrgang für Berg- und Schiführer teilgenommen, aber nur fünf statt sechs Wochen als Anwärter
    gearbeitet. Sonst erfüllen Sie alle Vorgaben. Sind Sie zur Prüfung zuzulassen?
    **Antwort:** Offen. Für die Prüfung verlangt das Salzburger Gesetz die Teilnahme am Lehrgang. Die sechs Wochen nennt es als
    Pflicht während der Ausbildung. -/
theorem frage_pruefung_fuenf_wochen : bergfuehrerPruefungZulassung ⟨2026, 7, 1⟩ true 35 .ja = some .offen := by decide

open AustrianLawLean.SbgBSFG.Verband in
/-- **Frage:** Sie haben in Salzburg Ihre Bergsportführerbewilligung verloren, weil Sie nicht mehr verlässlich sind. Können Sie
    freiwilliges Mitglied des Bergsportführerverbands werden?
    **Antwort:** Nein, nach unserer Auslegung. Das Salzburger Gesetz zählt die Gründe auf, die das erlauben. Fehlende Verlässlichkeit
    ist nicht darunter. -/
theorem frage_freiwillig_nach_unzuverlaessigkeit : freiwilligAufnehmbar ⟨2026, 7, 1⟩ true .unverlaesslich = some false := by decide

open AustrianLawLean.SbgBSFG.Verband in
/-- **Frage:** Sie sind bei der Vollversammlung des Salzburger Bergsportführerverbands. Eine halbe Stunde nach Beginn sind von zehn
    Mitgliedern nur drei da, darunter der Präsident. Ist die Versammlung beschlussfähig?
    **Antwort:** Ja, wenn alle ordnungsgemäß eingeladen wurden. Nach 30 Minuten zählt in Salzburg die Anzahl nicht mehr. -/
theorem frage_versammlung_nach_halber_stunde :
    vollversammlungBeschlussfaehig ⟨2026, 7, 1⟩ { beispielVersammlung with anwesend := 3, minutenNachBeginn := 30 } = some .ja := by
  decide

open AustrianLawLean.SbgBSFG.Verband in
/-- **Frage:** Sie sind Mitglied im Salzburger Bergsportführerverband. Darf der Disziplinarausschuss gegen Sie eine Geldstrafe von
    3.000 Euro verhängen?
    **Antwort:** Nein. In Salzburg sind höchstens 2.500 Euro erlaubt. -/
theorem frage_disziplinar_3000 :
    strafeZulaessig ⟨2026, 7, 1⟩ (.geld 300000) = some false ∧ strafeZulaessig ⟨2026, 7, 1⟩ (.geld 250000) = some true := by decide

end AustrianLawLean.Fragen.BergsportSalzburg

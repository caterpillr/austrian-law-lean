import AustrianLawLean.WRG.Gewaesseraufsicht130
import AustrianLawLean.WRG.Herstellung138
import AustrianLawLean.WRG.Strafen
import AustrianLawLean.WRG.Wasserbuch124

/-!
# Fragen: Bauen ohne Bewilligung am Wasser, Wasserbuch und Prüfpflichten

Beispielfragen an die Module zum Wasserrechtsgesetz 1959, §§ 124 bis 138. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.IllegalGebautWasserbuchUndStrafe

open AustrianLawLean.WRG.Herstellung138 in
/-- **Frage:** Sie haben einen Teich oder Steg ohne die nötige Bewilligung gebaut. Muss er weg? **Antwort:** Nein, nicht in jedem Fall. Verlangt das öffentliche Interesse die Beseitigung oder verlangt sie jemand mit einem bestehenden Recht, Fischerei- oder Einforstungsrecht, müssen Sie ihn entfernen. Sonst setzt die Behörde eine Frist, in der Sie um die Bewilligung ansuchen oder ihn beseitigen, außer eine Bewilligung scheidet von vornherein aus. Ein unzulässiger Antrag genügt dafür nicht, und wird Ihr Antrag abgewiesen, muss er doch weg. -/
theorem frage_teich_ohne_bewilligung :
    auftrag stand .ja .neuerung .nein .nein .nein .nein .nein = some .alternativ ∧ auftrag stand .ja .neuerung .ja .nein .nein .nein .nein = some .nachAbs1 ∧
    auftrag stand .ja .neuerung .nein .ja .ja .nein .nein = some .nachAbs1 ∧ auftrag stand .ja .neuerung .nein .nein .nein .nein .ja = some .keinAlternativauftrag ∧
    alternativauftragErfuellt stand .unzulaessigerAntrag .ja = some .nein := by decide

open AustrianLawLean.WRG.Herstellung138 in
/-- **Frage:** Wer früher Eigentümer war, hat auf dem Grundstück Schutt abgelagert. Haften Sie als heutiger Eigentümer? **Antwort:** Nicht unbedingt. Als Rechtsnachfolger trifft es Sie nur, wenn Sie davon wussten oder wissen mussten, der Verursacher nicht herangezogen werden kann und das öffentliche Interesse die Beseitigung verlangt. Ob auch die Vorgänger zugestimmt haben müssen, ist offen. Behalten und nutzen Sie dagegen eine ohne Bewilligung gebaute Anlage, sind Sie selbst verantwortlich. -/
theorem frage_vorbesitzer_hat_abgelagert :
    eigentuemerHaftung138 ⟨2026, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja (.rechtsnachfolger .nein .ja) (beispiel .nein .nein .nein .nein .nein .nein .nein) = some .nicht ∧
    eigentuemerHaftung138 ⟨2026, 1, 1⟩ (some ⟨2010, 1, 1⟩) .ablagerung .ja (.rechtsnachfolger .ja .nein) (beispiel .nein .nein .nein .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung138 ⟨2026, 1, 1⟩ (some ⟨2010, 1, 1⟩) .neuerung .ja (.rechtsnachfolger .ja .ja) (beispiel .nein .ja .nein .nein .nein .nein .nein) = some .nicht ∧
    auftrag stand (uebertreter .nein .ja) .neuerung .ja .nein .nein .nein .nein = some .nachAbs1 := by decide

open AustrianLawLean.WRG.Strafen in
/-- **Frage:** Verjährt ein Schwarzbau am Wasser? **Antwort:** Nein. Die Wasserrechtsbehörde kann auch nach vielen Jahren die Beseitigung verlangen, denn nach dem VwGH (99/07/0136) gibt es »eine "Verjährung" bezüglich konsensloser Zustände« nicht. Auch die Verfolgungsverjährung der Strafe beginnt bei einer Wasseranlage ohne Bewilligung erst nach der Beseitigung. -/
theorem frage_schwarzbau_verjaehrt (tatende : AustrianLawLean.AVG.Fristen.Datum) (handlungen : List AustrianLawLean.AVG.Fristen.Tag) (heute : AustrianLawLean.AVG.Fristen.Tag) :
    verfolgungsverjaehrt none tatende true none handlungen heute = false :=
  konsenslos_nie_verjaehrt_vor_beseitigung none tatende handlungen heute

open AustrianLawLean.WRG.Wasserbuch124 in
/-- **Frage:** Sehen Sie im Wasserbuch alle Wasserrechte, die an einem Grundstück hängen? **Antwort:** Nein, nicht alle. Fest drin stehen die Rechte zur Wasserbenutzung und Einleitung und die aus Deponiebewilligungen. Andere Rechte und bewilligungsfreie Nutzungen stehen nur darin, wenn der Landeshauptmann das angeordnet hat. Was dort steht, gilt bis zum Beweis des Gegenteils, wenn es dem Grundbuch nicht widerspricht. -/
theorem frage_wasserbuch_einsehen :
    inEvidenz stand .anderesVerliehenes .nein .ja = some .nein ∧ inEvidenz stand .bewilligungsfreiStaendig .nein .ja = some .nein ∧ inEvidenz stand .evidenzrecht .nein .nein = some .ja ∧
    giltAlsRichtig stand .ja .nein .nein = some .ja ∧ giltAlsRichtig stand .ja .ja .nein = some .nein ∧ giltAlsRichtig stand .ja .nein .ja = some .nein := by decide

open AustrianLawLean.WRG.Gewaesseraufsicht130 in
/-- **Frage:** Müssen Sie Ihre Wasseranlage regelmäßig prüfen lassen? **Antwort:** Nein, nicht jede. Die Pflicht trifft öffentliche Wasserversorger, wer nach § 32 einleiten darf und Betreiber von Lager- oder Leitungsanlagen nach § 31a. Dann ist spätestens alle fünf Jahre zu prüfen, außer die Behörde schreibt kürzere Abstände vor. -/
theorem frage_anlage_pruefen :
    pruefpflicht134 .nein .nein .nein = .nein ∧ pruefpflicht134 .nein .ja .nein = .ja ∧ naechsteBis ⟨2021, 3, 15⟩ none = some ⟨2026, 3, 15⟩ := by decide

end AustrianLawLean.Fragen.IllegalGebautWasserbuchUndStrafe

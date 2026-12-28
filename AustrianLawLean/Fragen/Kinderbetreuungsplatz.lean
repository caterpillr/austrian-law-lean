import AustrianLawLean.TKBG.Anmeldung
import AustrianLawLean.TKBG.Aufnahme
import AustrianLawLean.TKBG.Versorgung
import AustrianLawLean.TKBG.Besuch

/-!
# Fragen: der Kinderbetreuungsplatz in Tirol

Beispielfragen an die Module zum Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Anmeldung, Zuweisung, Verweigerung,
Reihung und Aufsicht. Die Antworten gelten im Modell und unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderbetreuungsplatz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.TKBG.Anmeldung in
/-- **Frage:** Können Sie in Tirol Ihr Kind noch im April 2027 für einen Hortplatz für 2027/28 anmelden und liegen damit
    in der Anmeldezeit?
    **Antwort:** Ja. Für Hortplätze läuft die Zeit seit der Novelle vom Dezember 2026 bis 30. April 2027. -/
theorem frage_hort :
    lage ⟨2027, ⟨2027, 4, 15⟩, true, .anmeldung, false⟩ = .imFenster := by
  decide +kernel

open AustrianLawLean.TKBG.Anmeldung in
/-- **Frage:** Sind Sie in Tirol mit einer Anmeldung für den Kindergarten 2027/28 am 15. März 2027 noch in der Anmeldezeit?
    **Antwort:** Nein. Sie endete Ende Jänner 2027 (spätestens am 1. Februar). Wie eine spätere Anmeldung vor dem September wirkt, sagt
    das Gesetz nicht. -/
theorem frage_kindergarten_maerz :
    lage ⟨2027, ⟨2027, 3, 15⟩, false, .anmeldung, false⟩ = .nachEnde := by
  decide +kernel

open AustrianLawLean.TKBG.Versorgung AustrianLawLean.TKBG.Anmeldung in
/-- **Frage:** Muss Ihre Tiroler Gemeinde Ihnen für 2027/28 einen Platz vermitteln, wenn Sie im Jänner 2027 anmelden, in
    der Gemeinde wohnen und Ihr Kind 2023 geboren ist?
    **Antwort:** Ja. Der Vermittlungsauftrag erfasst rechtzeitig angemeldete Kinder mit Hauptwohnsitz in der Gemeinde, die
    spätestens im kommenden Betreuungsjahr zwei werden. -/
theorem frage_vermittlung :
    vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2027, ⟨2027, 1, 15⟩, false, .anmeldung, false⟩ = some .besteht := by
  decide +kernel

open AustrianLawLean.TKBG.Versorgung AustrianLawLean.TKBG.Anmeldung AustrianLawLean.TKBG.Aufnahme in
/-- **Frage:** Sie ziehen im Oktober 2027 in eine Tiroler Gemeinde und melden Ihr Kind sofort an. Muss die Gemeinde Ihnen noch für das
    laufende Jahr einen Platz vermitteln?
    **Antwort:** Nicht unbedingt. Schon wegen Ihrer Anmeldung muss sie es nicht, denn dieser Auftrag gilt nur für Anmeldungen in der
    Anmeldezeit. Weist Sie aber ein privater Träger ab, muss Ihre Tiroler Gemeinde einen Platz vermitteln (§ 22e Abs 2). -/
theorem frage_umzug :
    vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2027, ⟨2027, 10, 1⟩, false, .anmeldung, false⟩ = some .nachAbs1Nicht ∧
      vermittlungNachVerweigerung true true true .ja = .ja := by
  decide +kernel

open AustrianLawLean.TKBG.Aufnahme in
/-- **Frage:** Darf ein Tiroler Kindergarten in Ihrer Wohngemeinde, der kein Betriebskindergarten ist, Ihr besuchspflichtiges Kind
    abweisen, weil er voll ist?
    **Antwort:** Nein. Bei besuchspflichtigen Kindern aus der Gemeinde darf er die Aufnahme nicht verweigern. -/
theorem frage_besuchspflichtig :
    abs6LaesstZu ⟨true, true, .ja, false, false⟩ = .nein := by
  decide

open AustrianLawLean.TKBG.Aufnahme in
/-- **Frage:** Darf ein Tiroler Kindergarten Ihr nicht besuchspflichtiges Kind wieder abmelden, wenn Sie trotz
    schriftlicher Mahnung eine Verpflichtung als Eltern nicht erfüllen?
    **Antwort:** Ja. Eine bloß mündliche Mahnung reicht aber nicht. -/
theorem frage_mahnung :
    abs6LaesstZu ⟨false, true, .nein, true, true⟩ = .ja ∧ abs6LaesstZu ⟨false, true, .nein, true, false⟩ = .nein := by
  decide

open AustrianLawLean.TKBG.Aufnahme in
/-- **Frage:** Gehen in Tirol Kinder, die den Kindergarten schon besuchen, neuen Kindern aus der Standortgemeinde vor?
    **Antwort:** Ja, wenn die neuen Kinder nicht besuchspflichtig sind und das schon betreute Kind nicht schulpflichtig
    ist: ‚bereits besuchen‘ steht vor dem Hauptwohnsitz in der Standortgemeinde. -/
theorem frage_reihung :
    vorrang true ⟨false, false, false, true, .beiDenEltern .keines .keines, ⟨2023, 1, 1⟩, false⟩
      ⟨false, false, true, false, .beiDenEltern .keines .keines, ⟨2023, 1, 1⟩, false⟩ = .vor := by
  decide

open AustrianLawLean.TKBG.Besuch in
/-- **Frage:** Endet in Tirol die Aufsichtspflicht des Kindergartens, sobald Ihr Kindergartenkind allein zur Tür hinausgeht?
    **Antwort:** Nein. Bei nicht schulpflichtigen Kindern endet sie erst mit der Übergabe an die Eltern oder Bevollmächtigte. -/
theorem frage_aufsicht_tkbg :
    aufsichtBeendet false true .keine = false ∧ aufsichtBeendet false false .anEltern = true := by
  decide

open AustrianLawLean.TKBG.Besuch in
/-- **Frage:** Reicht es in Tirol, wenn Ihr Kind im Betreuungsjahr fünf einzelne Wochen außerhalb des Kindergartens ist?
    **Antwort:** Nein. Zusammen mindestens fünf Wochen, davon mindestens zwei durchgehend. -/
theorem frage_wochen_tkbg :
    ausserhalbGenuegt [7, 7, 7, 7, 7] = false ∧ ausserhalbGenuegt [14, 7, 7, 7] = true := by
  decide

end AustrianLawLean.Fragen.Kinderbetreuungsplatz

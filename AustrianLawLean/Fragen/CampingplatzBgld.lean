import AustrianLawLean.BgldCampG.Verfahren
import AustrianLawLean.BgldCampG.Anzeige
import AustrianLawLean.BgldCampG.Betrieb
import AustrianLawLean.BgldCampG.Mobilheimplatz
import AustrianLawLean.BgldCampG.Strafen
import AustrianLawLean.BgldCampG.Begriff

/-!
# Fragen: Campingplätze, Wohnmobil- und Mikrocampingplätze und Mobilheimplätze im Burgenland

Beispielfragen an die Module `BgldCampG`. Die Antworten gelten zum Stand 26. Dezember 2026 (Annahmen in den Dateiköpfen der Module). Wo eine Antwort die ab 1. Jänner 2027 geltende Fassung betrifft, sagt die Frage das. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzBgld

open AustrianLawLean.BgldCampG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sind Sie als Eigentümer eines Grundstücks 50 m neben einem geplanten Campingplatz im Burgenland noch Nachbar, wenn die Behörde im März 2027 entscheidet?
    **Antwort:** Nein, im Burgenland zählen ab 2027 nur Grundstücke im Umkreis von 15 m. Im Jahr 2026 wären Sie noch Nachbar gewesen, weil damals 100 m galten. Ob ein laufendes Verfahren nach altem Recht weitergeht, sagt das Gesetz nicht. -/
theorem frage_bgld_nachbar :
    Verfahren.istNachbar ⟨2027, 3, 1⟩ 50 = some false ∧ Verfahren.istNachbar ⟨2026, 3, 1⟩ 50 = some true := by
  decide

/-- **Frage:** Muss die Behörde im Burgenland den Campingplatz sofort sperren, wenn Sie ihn betreiben und schon dreimal deshalb bestraft wurden?
    **Antwort:** Offen, im Burgenland hängt das von den Umständen ab. Die Behörde muss erst beurteilen, ob Sie sich künftig an das Gesetz halten werden. Genügt nach ihrer Einschätzung eine Drohung oder ein befristetes Verbot, darf sie im Burgenland nur so weit gehen. -/
theorem frage_bgld_dreimal_bestraft :
    Verfahren.massnahme Verfahren.beispielInhaber ⟨2026, 12, 23⟩ .offen = .offen ∧
      Verfahren.massnahme Verfahren.beispielInhaber ⟨2026, 12, 23⟩ .ja = .nurAndrohenOderBefristet := by
  decide

/-- **Frage:** Ist Ihr Heurigenstellplatz im Burgenland ab 2027 ein Mikrocampingplatz, wenn Sie sechs Stellplätze für höchstens zehn Gäste mit höchstens einer Woche Aufenthalt anbieten?
    **Antwort:** Offen, das Burgenland erlaubt für Mikrocampingplätze höchstens fünf Standplätze oder zehn Personen. Sie halten eine Grenze ein und überschreiten die andere. Es kann auch ein bewilligungspflichtiger Campingplatz sein, und was vorgeht, sagt das Gesetz nicht. -/
theorem frage_bgld_mikro_sechs :
    Anzeige.istMikrocampingplatz ⟨2027, 1, 1⟩ 6 10 30 7 true = .offen ∧
      Begriff.campingplatzAb2027 ⟨2027, 1, 1⟩ 10 6 30 false (some true) = .offen := by
  decide

/-- **Frage:** Dürfen Sie im Burgenland am 15. Februar 2027 Gäste aufnehmen, wenn Sie Ihren Wohnmobilstellplatz am 4. Jänner 2027 angezeigt und nichts gehört haben?
    **Antwort:** Nein, im Burgenland läuft die sechswöchige Wartefrist bis einschließlich 15. Februar. Ab dem 16. Februar steht die Wartefrist nicht mehr entgegen, wenn die Behörde den Betrieb bis dahin nicht untersagt hat. Die übrigen Anforderungen an den Platz gelten weiter. -/
theorem frage_bgld_wartefrist :
    Anzeige.wartefristErfuellt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ false false = .nein ∧
      Anzeige.wartefristErfuellt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ false false = .ja := by
  decide +kernel

/-- **Frage:** Muss Ihr Jugendverein im Burgenland ein dreitägiges Zeltlager mit zehn Kindern (das jüngste ist zehn) anmelden?
    **Antwort:** Offen, im Burgenland ist ab mehr als zehn Personen oder mehr als drei Tagen anzumelden. Zehn Kinder und drei Tage liegen genau an beiden Grenzen. Eine Begleitperson muss dabei sein, und ob sie mitzählt, sagt das Gesetz nicht. Zählt sie mit, melden Sie spätestens eine Woche vorher bei der Gemeinde an. -/
theorem frage_bgld_zeltlager :
    Betrieb.begleitpersonNoetig .jugendorganisation 10 = true ∧
      Betrieb.anmeldungNoetig ⟨2026, 12, 26⟩ 10 3 false = some false ∧
      Betrieb.anmeldungNoetig ⟨2026, 12, 26⟩ 11 3 false = some true ∧
      Betrieb.zustaendig .jugendorganisation = .gemeinde := by
  decide

/-- **Frage:** Darf Ihre Hecke auf einem Mobilheimplatz im Burgenland 1,80 m hoch sein?
    **Antwort:** Offen, im Burgenland sind Hecken bis zwei Meter erlaubt, aber nur, wenn sie das einheitliche Erscheinungsbild des Platzes nicht beeinträchtigen. Ein gewöhnlicher Zaun dürfte nur einen Meter hoch sein. Die Gestaltungsrichtlinien des Platzbetreibers können strenger sein. -/
theorem frage_bgld_hecke :
    Mobilheimplatz.einfriedungZulaessig ⟨2026, 12, 26⟩ .lebend 180 false = some true ∧
      Mobilheimplatz.einfriedungZulaessig ⟨2026, 12, 26⟩ .lebend 180 true = some false ∧
      Mobilheimplatz.einfriedungZulaessig ⟨2026, 12, 26⟩ .gewoehnlich 180 false = some false := by
  decide

/-- **Frage:** Dürfen Sie im Burgenland ab 2027 Ihren Wohnwagen wochenlang auf einem öffentlichen Parkplatz stehen lassen?
    **Antwort:** Nein, wenn das nicht mehr kurzzeitig ist, droht im Burgenland ab 2027 eine Strafe bis zu 730 Euro. Was noch kurzzeitig ist, sagt das Gesetz nicht. -/
theorem frage_bgld_parkplatz :
    Strafen.abstellenStrafbar ⟨2027, 2, 1⟩ true false = true ∧ Strafen.abstellenHoechststrafe ⟨2027, 2, 1⟩ true false = some 730 ∧
      Strafen.abstellenStrafbar ⟨2027, 2, 1⟩ true true = false ∧ Strafen.abstellenStrafbar ⟨2026, 2, 1⟩ true false = false := by
  decide

end AustrianLawLean.Fragen.CampingplatzBgld

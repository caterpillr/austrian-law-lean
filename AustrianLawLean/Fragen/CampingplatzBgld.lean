import AustrianLawLean.BgldCampG.Verfahren
import AustrianLawLean.BgldCampG.Anzeige
import AustrianLawLean.BgldCampG.Betrieb
import AustrianLawLean.BgldCampG.Mobilheimplatz
import AustrianLawLean.BgldCampG.Strafen

/-!
# Fragen: Campingplätze, Wohnmobil- und Mikrocampingplätze und Mobilheimplätze im Burgenland

Beispielfragen an die Module `BgldCampG`. Die Antworten gelten im Modell (siehe Dateikopf der Module) und zum Stand 26. Dezember 2026. Wo eine Antwort die ab 1. Jänner 2027 geltende Fassung betrifft, sagt die Frage das. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.CampingplatzBgld

open AustrianLawLean.BgldCampG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihnen gehört im Burgenland ein Grundstück 50 m neben der Fläche, auf der ein Campingplatz bewilligt werden soll, und die Behörde entscheidet im März 2027. Sind Sie im Verfahren noch Nachbar?
    **Antwort:** Nein. Ab 1. Jänner 2027 zählen nur Grundstücke im Umkreis von 15 m als Nachbargrundstücke. Bei einer Entscheidung im Jahr 2026 wären Sie Nachbar gewesen, weil damals 100 m galten. Das Modell stellt auf den Tag der Entscheidung ab; eine Übergangsregel für laufende Verfahren nennt das Gesetz nicht. -/
theorem frage_bgld_nachbar :
    Verfahren.istNachbar ⟨2027, 3, 1⟩ 50 = some false ∧ Verfahren.istNachbar ⟨2026, 3, 1⟩ 50 = some true := by
  decide

/-- **Frage:** Ein Campingplatzbetreiber im Burgenland ist schon dreimal wegen Verstößen gegen das Campingplatzgesetz bestraft worden. Muss die Behörde den Platz sofort sperren?
    **Antwort:** Offen. Das hängt von den Umständen ab: Ist zu befürchten, dass er sich wieder nicht an das Gesetz hält, fehlt ihm die Zuverlässigkeit. Darf man erwarten, dass eine Drohung oder ein befristetes Verbot reicht, darf die Behörde nur das tun. -/
theorem frage_bgld_dreimal_bestraft :
    Verfahren.massnahme Verfahren.beispielInhaber ⟨2026, 12, 23⟩ .offen = .offen ∧
      Verfahren.massnahme Verfahren.beispielInhaber ⟨2026, 12, 23⟩ .ja = .nurAndrohenOderBefristet := by
  decide

/-- **Frage:** Sie führen im Burgenland einen Heurigen und wollen ab 2027 daneben sechs Stellplätze für höchstens zehn wechselnde Gäste anbieten, die höchstens eine Woche bleiben. Ist das noch ein Mikrocampingplatz?
    **Antwort:** Offen. Das Gesetz erlaubt „höchstens fünf Standplätze oder zehn Personen“. Sie halten eine Grenze ein und überschreiten die andere; ob eine reicht, sagt der Text nicht. Außerdem passt auch die Beschreibung des bewilligungspflichtigen Campingplatzes; was vorgeht, regelt das Gesetz nicht. -/
theorem frage_bgld_mikro_sechs :
    Anzeige.istMikrocampingplatz ⟨2027, 1, 1⟩ 6 10 30 7 true = .offen := by
  decide

/-- **Frage:** Sie haben am 4. Jänner 2027 einen Wohnmobilstellplatz im Burgenland angezeigt und nichts gehört. Dürfen Sie am 15. Februar 2027 Gäste aufnehmen?
    **Antwort:** Nein. Die sechs Wochen laufen bis einschließlich 15. Februar. Ab dem 16. Februar dürfen Sie, wenn die Behörde den Betrieb bis dahin nicht untersagt hat. -/
theorem frage_bgld_wartefrist :
    Anzeige.betriebsaufnahmeErlaubt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ false false = .nein ∧
      Anzeige.betriebsaufnahmeErlaubt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ false false = .ja := by
  decide +kernel

/-- **Frage:** Ihr Jugendverein will im Burgenland mit zehn Kindern (das jüngste ist zehn Jahre alt) drei Tage zelten. Müssen Sie das Lager anmelden?
    **Antwort:** Offen. Anzumelden ist bei mehr als zehn Personen oder mehr als drei Tagen. Zehn Kinder und drei Tage liegen genau an beiden Grenzen. Eine Begleitperson muss dabei sein; zählt sie mit, sind es elf und Sie müssen spätestens eine Woche vorher bei der Gemeinde anmelden, sonst nicht. Ob sie mitzählt, sagt das Gesetz nicht. -/
theorem frage_bgld_zeltlager :
    Betrieb.begleitpersonNoetig .jugendorganisation 10 = true ∧
      Betrieb.anmeldungNoetig ⟨2026, 12, 26⟩ 10 3 false = some false ∧
      Betrieb.anmeldungNoetig ⟨2026, 12, 26⟩ 11 3 false = some true ∧
      Betrieb.zustaendig .jugendorganisation = .gemeinde := by
  decide

/-- **Frage:** Ihre Hecke auf einem Mobilheimplatz im Burgenland ist 1,80 m hoch. Ist das zulässig?
    **Antwort:** Offen. Lebende Zäune und Hecken dürfen bis zwei Meter hoch sein, aber nur, wenn sie das einheitliche Erscheinungsbild des Platzes nicht beeinträchtigen. Ein Holzzaun dürfte nur einen Meter hoch sein. Zusätzlich können die Gestaltungsrichtlinien des Platzbetreibers strenger sein. -/
theorem frage_bgld_hecke :
    Mobilheimplatz.einfriedungZulaessig ⟨2026, 12, 26⟩ .lebend 180 false = some true ∧
      Mobilheimplatz.einfriedungZulaessig ⟨2026, 12, 26⟩ .lebend 180 true = some false ∧
      Mobilheimplatz.einfriedungZulaessig ⟨2026, 12, 26⟩ .gewoehnlich 180 false = some false := by
  decide

/-- **Frage:** Dürfen Sie im Burgenland ab 2027 Ihren Wohnwagen wochenlang auf einem öffentlichen Parkplatz stehen lassen?
    **Antwort:** Nein. Wer Wohnwagen oder Wohnmobile nicht nur kurzzeitig auf Flächen für den ruhenden Verkehr abstellt, begeht ab 1. Jänner 2027 eine Verwaltungsübertretung (bis zu 730 Euro). Was „kurzzeitig“ ist, sagt das Gesetz nicht. -/
theorem frage_bgld_parkplatz :
    Strafen.abstellenStrafbar ⟨2027, 2, 1⟩ true false = true ∧ Bewilligung.strafeAbs2Benuetzer ⟨2027, 2, 1⟩ = some 730 ∧
      Strafen.abstellenStrafbar ⟨2026, 2, 1⟩ true false = false := by
  decide

end AustrianLawLean.Fragen.CampingplatzBgld

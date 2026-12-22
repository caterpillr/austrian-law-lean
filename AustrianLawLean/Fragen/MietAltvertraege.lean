import AustrianLawLean.MRG.BestimmungenBestehendeMietvertraegeAllaussagen

/-!
# Fragen: Mietzins bei Altverträgen (§§ 45, 46 und 46b MRG)

Beispielfragen an `MRG.BestimmungenBestehendeMietvertraege` und `MRG.BestimmungenBestehendeMietvertraegeAllaussagen`.
Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Beträge sind ein Parameter, weil sie nach § 16 Abs 6 MRG valorisiert werden. Wo die Antwort vom Betrag abhängt, nennt sie den heutigen Stand (`BestimmungenBestehendeMietvertraege.betraegeAb2026`, ab 1. April 2026).
Die übrigen Antworten hängen nicht vom Betrag ab; ihre Sätze rechnen mit den Zahlen des Gesetzestextes (`grundbetraege`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MietAltvertraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.MRG.BestimmungenBestehendeMietvertraege
open AustrianLawLean.MRG.BestimmungenBestehendeMietvertraegeAllaussagen

/-- **Frage:** Mein Hauptmietvertrag über eine Wohnung der Ausstattungskategorie B stammt vom 15. Februar 1994, ich zahle 1,20 Euro je Quadratmeter und Monat. Kann der Vermieter den Zins nach
    § 45 MRG anheben, und worauf?
    **Antwort:** Ja, auf den valorisierten Betrag der Kategorie B: seit 1. April 2026 (Stand 22. Dezember 2026) 2,25 Euro je Quadratmeter und Monat (`betraegeAb2026`, Verlautbarung der Statistik Austria), sofern er das Begehren
    spätestens einen Monat vor dem Zinstermin schriftlich bekannt gibt (§ 45 Abs 3 Satz 1 MRG). Die Beträge ändern sich nach § 16 Abs 6 MRG wieder am 1. April 2027 (höchstens um zwei Prozent). Die im Gesetzestext selbst stehende Zahl ist 1,32 Euro.
    **Angenommen:** Das Haus hat weder Abbruchbewilligung noch Abbruchauftrag (`abbruch := false`), die Wohnung gehört nicht zum Teilanwendungsbereich;
    die Wertungen des § 16 sind nicht berührt. -/
theorem altvertrag_kategorie_b_anhebung :
    anhebung45 betraegeAb2026 ⟨1994, 2, 15⟩ false .b true 120 false = .auf 225 := by
  decide

/-- **Frage:** Mein Hauptmietvertrag stammt vom 1. März 1994. Gilt für mich die Anhebung nach § 45 MRG?
    **Antwort:** Nein, § 45 Abs 1 verlangt einen vor dem 1. März 1994 geschlossenen Hauptmietvertrag; ein Vertrag vom 1. März 1994 ist nicht erfasst, und das gilt (im Modell) für jeden bisherigen Zins
    und jede Kategorie (`anhebung45_nicht_erfasst`). Was dann für den Mietzins gilt, beantwortet § 45 nicht.
    **Angenommen:** Der Abschlusstag ist der Tag des Vertragsschlusses; es geht um eine Wohnung (`geschaeftsraum := false`). -/
theorem vertrag_maerz_1994_nicht_erfasst (bisher : Nat) (abbruch : Bool) (k : AustrianLawLean.MRG.Mietzins.Kategorie) :
    anhebung45 grundbetraege ⟨1994, 3, 1⟩ false k true bisher abbruch = .nichtErfasst :=
  anhebung45_nicht_erfasst _ _ _ _ _ _ _ (by decide)

/-- **Frage:** Nach dem Tod meines Vaters, des Hauptmieters, bin ich als minderjähriges Kind gemeinsam mit meiner Tante in den Hauptmietvertrag (Wohnung, Vertrag aus der Zeit vor 1994, am 1. März 1994
    bestehend) eingetreten. Kann der Vermieter den Hauptmietzins nach § 46 Abs 2 MRG erhöhen, solange ich noch minderjährig bin und in der Wohnung lebe?
    **Antwort:** Nein, solange nicht alle in Abs 1 Genannten (hier: ich) die Wohnung auf Dauer verlassen haben oder volljährig geworden sind, gibt es keine Erhöhung nach Abs 2 wegen des Eintritts; auch dass meine
    Tante mit eintrat, ändert daran nichts (`zins46_abs1_schuetzt`). Abs 1 spricht vom Zins, den der Vermieter ‚ohne den Eintritt‘ begehren dürfte; eine Anhebung nach § 45 bleibt dadurch unberührt.
    **Angenommen:** Der Vertrag bestand am 1. März 1994; meine Tante und ich sind nach § 14 MRG eintrittsberechtigt angenommen (nicht geprüft; § 14 ist nicht Gegenstand des Moduls); ein offener Ersatzanspruch nach § 10 spielt keine Rolle. -/
theorem minderjaehriges_kind_schuetzt :
    zins46 grundbetraege true ⟨true, false, true⟩ false 400 100 true = .bisherigerZins ∧
    zins46 grundbetraege true ⟨true, false, true⟩ false 400 100 false = .bisherigerZins :=
  ⟨zins46_abs1_schuetzt _ _ _ _ _ (by decide), zins46_abs1_schuetzt _ _ _ _ _ (by decide)⟩

/-- **Frage:** Bei der Berechnung des angehobenen Mietzinses ergibt sich ein Betrag von genau 79,625 Euro im Monat (1,75 Euro je Quadratmeter bei 45,5 Quadratmetern). Rundet § 46b MRG auf
    79,63 Euro auf?
    **Antwort:** Nein, Beträge, die einen halben Cent nicht übersteigen, sind abzurunden; der Betrag ist daher 79,62 Euro, und schon ein Hundertstelcent mehr (79,6251 Euro im Modell) rundet auf 79,63 Euro
    auf (`runde_halber_cent`, `runde_ueber_halbem_cent`).
    **Angenommen (Lesart):** Gerundet wird der Monatsbetrag, nicht der Betrag je Quadratmeter (der Text von § 46b Satz 3 sagt es nicht ausdrücklich; wird nur je Quadratmeter gerundet, bleibt es bei 79,625 Euro). Es geht um die Rechnung nach §§ 46 und 46a (§ 46b Satz 3), nicht um § 16; die Nutzfläche ist in Hundertstel Quadratmetern gegeben. -/
theorem halber_cent_rundet_ab :
    angehobenerMonatszins 175 4550 = 7962 ∧ runde (100 * 7962 + 50) = 7962 ∧ runde (100 * 7962 + 51) = 7963 := by
  decide

end AustrianLawLean.Fragen.MietAltvertraege

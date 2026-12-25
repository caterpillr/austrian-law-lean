import AustrianLawLean.LandesAbg.KurabgabeBefreiung

/-!
# Fragen: steiermärkische Kurabgabe (§ 2 Kurabgabegesetz 1980)

**Keine Rechtsauskunft. Siehe README.**
-/

namespace AustrianLawLean.Fragen.Kurabgabe

open AustrianLawLean.LandesAbg.KurabgabeBefreiung

/-- **Frage:** Ich mache im Juli 2026 eine Kur in einem steirischen Kurort und nutze den Kurpark nicht, gehe aber ins Thermalbad der Gemeinde. Bin ich deshalb von der Kurabgabe befreit?
    **Antwort:** Nein: Nach § 2 Abs 2 lit c reicht es nicht, einzelne Einrichtungen nicht zu benützen; befreit ist nur, wer nachweist, dass er sie insgesamt nicht benützt (VwGH 2010/17/0196). Im Modell ist dann die volle Abgabe zu zahlen (hier 80 Cent je Nacht). -/
theorem frage_nur_kurpark :
    kurabgabeNacht { beispielGast with nachweisNichtbenuetzung := .nein } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 := by
  decide +kernel

/-- **Frage:** Die Pensionsversicherung zahlt meine Kur ganz, ich leiste nur die Zuzahlung nach dem ASVG und wohne im Kurheim in einem steirischen Kurort. Zahle ich weniger Kurabgabe?
    **Antwort:** Ja: 20 % weniger (§ 2 Abs 3); die Zuzahlung schadet nach VwGH 2010/17/0122 nicht. Bei 80 Cent Satz sind das 64 Cent je Nacht. Ein bloßer Zuschuss der Versicherung reicht dagegen nicht. -/
theorem frage_zuzahlung :
    kurabgabeNacht { beispielGast with kostentraeger := .gesamteKosten, imHeim := true } 80 ⟨2026, 7, 2⟩ = .abgabe 6400 ∧
    kurabgabeNacht { beispielGast with kostentraeger := .zuschuss, imHeim := true } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 := by
  decide +kernel

/-- **Frage:** Ich arbeite als Saisonkraft in einem Hotel eines steirischen Kurorts und gehe nach der Arbeit auch ins Kurbad. Muss ich Kurabgabe zahlen?
    **Antwort:** Offen: Beruflich im Kurort Beschäftigte sind ausgenommen (§ 2 Abs 2 lit e). Ob das auch gilt, wenn sie die Anlagen benützen, sagt der Satzbau nicht sicher; wenn ich sie nicht benütze, bin ich in jedem Fall ausgenommen. -/
theorem frage_saisonkraft :
    kurabgabeNacht { beispielGast with beruflichImKurort := true } 80 ⟨2026, 7, 2⟩ = .offen ∧
    kurabgabeNacht { beispielGast with beruflichImKurort := true, benuetztAnlagenNicht := .ja } 80 ⟨2026, 7, 2⟩ = .befreit := by
  decide +kernel

/-- **Frage:** Mein Vater hat mindestens 50 % Minderung der Erwerbsfähigkeit als Kriegsbeschädigter; muss er in einem steirischen Kurort Kurabgabe zahlen, wenn er auch den Nachweis der Nichtbenützung nicht führt?
    **Antwort:** Nein: § 2 Abs 2 lit g nimmt ihn aus, was immer sonst gilt. -/
theorem frage_kriegsbeschaedigt :
    kurabgabeNacht { beispielGast with kriegsbeschaedigungProzent := 50, nachweisNichtbenuetzung := .offen } 80 ⟨2026, 7, 2⟩ = .befreit := by
  decide +kernel

/-- **Frage:** Ich wohne seit dem 1. Juli 2026 in einer Pension in einem steirischen Kurort und bleibe mehr als ein Jahr. Zahle ich auch im zweiten Jahr Kurabgabe?
    **Antwort:** Nein, ab Beginn des zweiten Jahres nicht (§ 2 Abs 2 lit f); im Modell zählt der erste Jahrestag der Ankunft, die Nächte davor bleiben abgabepflichtig. -/
theorem frage_laenger_als_ein_jahr :
    kurabgabeNacht beispielGast 80 ⟨2027, 6, 30⟩ = .abgabe 8000 ∧ kurabgabeNacht beispielGast 80 ⟨2027, 7, 1⟩ = .befreit := by
  decide +kernel

end AustrianLawLean.Fragen.Kurabgabe

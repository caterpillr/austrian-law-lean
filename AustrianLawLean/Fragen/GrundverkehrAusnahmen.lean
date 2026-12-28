import AustrianLawLean.KGVG.Ausnahmen
import AustrianLawLean.OoeGVG.Ausnahmen
import AustrianLawLean.NoeGVG.Ausnahmen
import AustrianLawLean.BglGVG.Ausnahmen

/-!
# Fragen: Wann braucht ein Grundstücksgeschäft keine Genehmigung? (Kärnten, Oberösterreich, Niederösterreich, Burgenland)

Die Antworten gelten nur im Modell: Die Tatsachen sind Eingaben, die Wertungen sind ausdrücklich angegeben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrAusnahmen

open AustrianLawLean.Grundlagen.Wertung

section Kaernten

open AustrianLawLean.KGVG.Ausnahmen

/-- **Frage:** Braucht in Kärnten die Übergabe eines ganzen Bauernhofs an die Tochter eine Genehmigung der
    Grundverkehrskommission?
    **Antwort:** Nein (§ 8 Abs 2 lit f K-GVG 2002). Annahmen: Die Übertragung ist eine Übergabe, sie betrifft den Betrieb
    als Ganzes, und außer der Tochter erwirbt niemand (ihr Ehemann dürfte miterwerben). Für ausländische Personen gilt der 3. Abschnitt
    gesondert; die Tochter nimmt dort aber § 13 Abs 2 lit c aus (Verwandte in gerader Linie). Stand der Fassung seit dem
    12. Dezember 2020. -/
theorem frage_ktn_hofuebergabe (w : AustrianLawLean.KGVG.Genehmigung.Wertungen) :
    ergebnis ⟨2026, 1, 1⟩ musterAcker { musterZusatz with erwerberin := .geradeLinie, gegenstand := .betriebGanz } w
      = some .frei :=
  ausnahme_macht_frei_ktn _ _ _ _ (by decide)

/-- **Frage:** Ist in Kärnten die Schenkung eines ganzen einzelnen Ackers an die Ehefrau nach § 8 Abs 2 lit d befreit?
    **Antwort:** Nein: Befreit sind nur Gemeinschaft oder Miteigentum zwischen Ehegatten (auch die Schenkung eines halben
    Ackers, die Miteigentum begründet) und der Betrieb als Ganzes. Ob die Schenkung genehmigt wird, entscheidet § 10
    (Annahme: keine andere Ausnahme). Stand der Fassung seit dem 12. Dezember 2020. -/
theorem frage_ktn_feld_ehefrau :
    familienAusnahme .eigentum { musterZusatz with erwerberin := .ehegatte } = .nein :=
  feld_zwischen_ehegatten _ _ rfl (Or.inl rfl)

/-- **Frage:** Ist in Kärnten die Übergabe des ganzen Hofs an den Stiefsohn genehmigungsfrei?
    **Antwort:** Nein, jedenfalls nicht nach § 8 Abs 2 lit f: Stiefkinder nennt das Gesetz nicht, und das
    Landesverwaltungsgericht Kärnten hat eine Analogie abgelehnt (24. 2. 2025, KLVwG-S3-1707/8/2024). Fassung seit dem
    12. Dezember 2020. -/
theorem frage_ktn_stiefsohn :
    familienAusnahme .eigentum { musterZusatz with erwerberin := .sonstige, gegenstand := .betriebGanz } = .nein :=
  stiefsohn_nicht_frei _

/-- **Frage:** Ist in Kärnten die Übergabe des Hofs vom Neffen an den Onkel genehmigungsfrei?
    **Antwort:** Offen: § 8 Abs 2 lit f nennt Verträge „mit … Nichten und Neffen“; ob auch der umgekehrte Weg
    erfasst ist, sagt der Wortlaut nicht klar. Fassung seit dem 12. Dezember 2020 (davor waren Nichten und Neffen nicht
    genannt). Für ausländische Onkel, Tanten, Nichten und Neffen gilt zusätzlich der Ausländerabschnitt: Als Angehörige sind
    sie dort nicht befreit, weil § 13 Abs 2 lit c in der Seitenlinie nur bis zum zweiten Grad reicht. -/
theorem frage_ktn_an_onkel :
    familienAusnahme .eigentum { musterZusatz with erwerberin := .onkelOderTante, gegenstand := .betriebGanz } = .offen := by
  decide

end Kaernten

section Oberoesterreich

open AustrianLawLean.OoeGVG.Ausnahmen

/-- **Frage:** Ist in Oberösterreich ein Cousin ein ‚naher Angehöriger‘?
    **Antwort:** Nein: § 2 Abs 7 Z 2 reicht in der Seitenlinie nur bis zum dritten Grad, Cousins sind im vierten. -/
theorem frage_ooe_cousin : naheAngehoerig ⟨2026, 1, 1⟩ (.verwandtSeite 4) false = some .nein :=
  (cousin_nicht _ false (by decide)).1

/-- **Frage:** Gehört in Oberösterreich die Schwiegertochter zu den nahen Angehörigen?
    **Antwort:** Ja: Ehegatten der Verwandten in gerader Linie zählen (§ 2 Abs 7 Z 2). -/
theorem frage_ooe_schwiegertochter : naheAngehoerig ⟨2026, 1, 1⟩ .verwandtGerade true = some .ja :=
  (schwiegerkind_zaehlt _ (by decide)).1

/-- **Frage:** Gilt das Oö. Grundverkehrsgesetz für ein Grundstück, das im Eisenbahnbuch steht?
    **Antwort:** Nein (§ 1 Abs 3 Z 1). -/
theorem frage_ooe_eisenbahnbuch :
    nichtAusgenommen ⟨2026, 1, 1⟩ { musterGeltung with eisenbahnbuch := true } = some false := by decide

/-- **Frage:** Entsteht in Oberösterreich ein Freizeitwohnsitz, wenn jemand den ganzen Sommer in einem Wohnwagen auf
    einem bewilligten Campingplatz verbringt?
    **Antwort:** Nein: § 2 Abs 6 Z 4 schließt das aus, unabhängig von der Dauer. -/
theorem frage_ooe_camping : freizeitwohnsitz ⟨2026, 6, 1⟩ .campingBewilligt .ja = some .nein :=
  ausgeschlossen_nie_ooe _ _ _ (by decide) (by decide)

end Oberoesterreich

section Niederoesterreich

open AustrianLawLean.NoeGVG.Ausnahmen

/-- **Frage:** Gilt ein früher bewirtschafteter Acker in Niederösterreich noch als land- und forstwirtschaftlich, wenn die
    Bewirtschaftung seit Jahren ausgesetzt ist?
    **Antwort:** Ja, wenn er als Grünland für Land- und Forstwirtschaft, als Hofstelle oder als Freihaltefläche gewidmet
    ist, nicht im Eisenbahnbuch steht und nicht rechtmäßig einem anderen Zweck zugeführt wurde (§ 3 Z 1). -/
theorem frage_noe_brache : landForst ⟨2026, 1, 1⟩ .gruenlandLuF (.ausgesetzt false) false = some true := by decide

/-- **Frage:** Braucht in Niederösterreich die Einräumung eines Wegerechts über einen Acker eine Genehmigung?
    **Antwort:** Nein: § 5 Abs 1 Z 2 nimmt das aus, wenn das Geschäft ausschließlich solche Rechte einräumt. -/
theorem frage_noe_wegerecht :
    weitereAusnahme .nutzung { liegenschaftsteilung := false, nurDienstbarkeiten := true } = true := by decide

end Niederoesterreich

section Burgenland

open AustrianLawLean.BglGVG.Ausnahmen

/-- **Frage:** Ist ein Privatzimmer, das Sie im Urlaub mieten, im Burgenland ein Freizeitwohnsitz?
    **Antwort:** Nein: Wohnräume der Privatzimmervermietung gelten nicht als Freizeitwohnsitz (§ 2 Abs 6). -/
theorem frage_bgld_privatzimmer : freizeitwohnsitz ⟨2026, 1, 1⟩ .privatzimmer .ja = some .nein :=
  ausgenommene_arten _ _ _ (by decide) (by decide)

/-- **Frage:** Unterliegt im Burgenland ein unbebautes Grundstück, das weder Bauland ist noch landwirtschaftlich genutzt
    wird, dem Grundverkehrsgesetz, wenn ein Ausländer es kauft?
    **Antwort:** Offen, ob das Gesetz gilt: § 1 Abs 2 Z 3 nennt jedes Grundstück, Abs 3 Z 2 nimmt solche Grundstücke aus.
    Eine Genehmigung für Ausländer verlangt § 11 dafür nicht, sie betrifft nur land- und forstwirtschaftliche
    Grundstücke und Baugrundstücke. -/
theorem frage_bgld_auslaender_brache : unterliegt ⟨2026, 1, 1⟩ musterGrund true = some .offen := by decide

end Burgenland

end AustrianLawLean.Fragen.GrundverkehrAusnahmen

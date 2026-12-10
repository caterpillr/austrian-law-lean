import AustrianLawLean.UIG.Verfahren

/-!
# Fragen: Umweltinformationsgesetz (UIG)

Beispielfragen zu §§ 1–9a, 16 UIG im Vergleich mit dem Informationsfreiheitsgesetz (IFG). Die Antworten
gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Umweltinformation

/-! ## Umweltinformationen: Adressaten, Schranken und Teilmitteilung -/

open UIG.Begriff IFG.Pflicht in
/-- **Frage:** Ein börsennotierter Energieversorger steht zu 60 vH im Eigentum einer Stelle nach § 3 Abs 1
    Z 1 bis 3 UIG und erbringt öffentliche Dienstleistungen mit Bezug zu Wasser und Luft in Bundessache. Kann ich
    dort Umweltinformationen verlangen? **Antwort:** Ja (`Wertung.ja`), nach § 3 Abs 1 Z 4 UIG besteht
    Informationspflicht (Kapitalmehrheit begründet nach § 3 Abs 3 Z 1 die Vermutung beherrschenden Einflusses,
    sie ist widerlegbar), während § 13 Abs 3 IFG börsennotierte Gesellschaften vom IFG ausnimmt.
    **Wertungsannahmen:** `umweltOeffentlicheAufgabe := Wertung.ja`, `vermutungWiderlegt := Wertung.nein`
    (`unterAufsicht` und `sonstBeherrschenderEinfluss` bleiben `Wertung.offen`). -/
theorem frage_boersennotierter_versorger :
    informationspflichtig
      (.privat { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 60,
                 vermutungWiderlegt := .nein, boersennotiertOderAbhaengig := true }) true = .ja ∧
    IFG.Pflicht.Privat.informationspflichtig
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
        beteiligungVH := 60, boersennotiertOderAbhaengig := true } = false := by
  decide

open UIG.Begriff UIG.Schranken UIG.Zugang in
/-- **Frage:** Darf die Behörde Messwerte zu einer Überschreitung von Emissionsgrenzwerten mit dem
    Hinweis auf ein Betriebsgeheimnis des Betreibers verweigern? **Antwort:** Nein, nach § 4 Abs 2 Z 4
    iVm § 6 Abs 2 UIG greifen die Ablehnungsgründe des § 6 Abs 2 (einschließlich Geschäfts- und
    Betriebsgeheimnissen) bei solchen Kerndaten nicht; nur ein Grund des § 6 Abs 1 könnte entgegenstehen
    (VwGH Ra 2023/03/0110 L06), und das öffentliche Interesse nach § 6 Abs 4 ist abzuwägen.
    **Wertungsannahmen:** `blossAbstrakteRechtsfrage := Wertung.nein`, `unklarOhnePraezisierung := Wertung.nein`,
    kein Grund nach § 6 Abs 1 (`Abs1.keine`), schutzwürdiges Betriebsgeheimnis nach § 6 Abs 2 Z 4 und Abs 3
    (`geschuetzt`, `rueckschlussMoeglich`, `nichtGeringfuegigerNachteil` jeweils `Wertung.ja`,
    `blossAnsehensminderung := Wertung.nein`); `oeffentlichesInteresseUeberwiegt` bleibt `Wertung.offen`. -/
theorem frage_grenzwertueberschreitung_gegen_geheimnis :
    let geheim : Abs2 :=
      { z4Geschaeftsgeheimnis :=
          { geschuetzt := .ja, rueckschlussMoeglich := .ja,
            nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } }
    entscheide (.behoerdeOderAufsichtsorgan false)
      { gegenstand := { kategorie := some .z2Faktoren, blossAbstrakteRechtsfrage := .nein },
        unklarOhnePraezisierung := .nein,
        schranken := { kern := .kern .grenzwertUeberschreitung, abs1 := Abs1.keine, abs2 := geheim } }
      = .mitteilung := by
  decide

open UIG.Schranken in
/-- **Frage:** Ein angeforderter Umweltbericht enthält in einem eigenständigen Anhang ein schutzwürdiges
    Betriebsgeheimnis (keine Kerndaten), der übrige Bericht ist von vornherein davon trennbar. Darf die
    Behörde den gesamten Bericht verweigern? **Antwort:** Nein, nach § 5 Abs 3 UIG in richtlinienkonformer
    Anwendung von Art 4 Abs 4 RL 2003/4/EG (Analogie zu VwGH Ra 2018/07/0346 L01 und Ra 2019/05/0078 L09 aus
    Verfahren zum NÖ AuskunftsG) ist der von vornherein trennbare freie Teil im Wege der Teilmitteilung
    herauszugeben; nur wenn eine Trennung erst durch aktive Schwärzungen herzustellen wäre, verneint der VwGH
    eine Herausgabepflicht. **Wertungsannahmen:** keine Kerndaten (`kern := KernDatenLage.keine`), kein Grund
    nach § 6 Abs 1 (`Abs1.keine`), kein überwiegendes öffentliches Interesse nach § 6 Abs 4
    (`oeffentlichesInteresseUeberwiegt := Wertung.nein`), schutzwürdiges Betriebsgeheimnis ohne bloße
    Ansehensminderung (`geschuetzt`, `rueckschlussMoeglich`, `nichtGeringfuegigerNachteil` jeweils `Wertung.ja`,
    `blossAnsehensminderung := Wertung.nein`), `nurTeilBetroffen := Wertung.ja`,
    `vonVornhereinTrennbar := Wertung.ja` (bzw. `Wertung.nein` bei `nurDurchSchwaerzungTrennbar := Wertung.ja`). -/
theorem frage_teilmitteilung_und_schwaerzung :
    let geheim : SchrankenLage :=
      { kern := .keine,
        abs1 := Abs1.keine,
        abs2 := { z4Geschaeftsgeheimnis :=
          { geschuetzt := .ja, rueckschlussMoeglich := .ja,
            nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } },
        oeffentlichesInteresseUeberwiegt := .nein }
    pruefeMitAussonderung geheim { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .ja }
      = .teilmitteilung ∧
    pruefeMitAussonderung geheim
      { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .nein, nurDurchSchwaerzungTrennbar := .ja }
      = .vollAblehnungAbs2 := by
  decide

/-! ## Umweltinformationen: Fristen, Kosten und Rechtsschutz -/

open AVG.Fristen UIG.Zugang in
/-- **Frage:** Ich beantrage am 4. Mai 2026 Umweltinformationen. Die Behörde meldet sich erst am
    8. Juni 2026 mit einer Fristverlängerung wegen Komplexität. Wirkt die Verlängerung noch?
    **Antwort:** Nein, die einmonatige Frist endete nach beiden Fristlesarten vor dem 8. Juni 2026 (ohne
    Verschiebung nach § 33 Abs 2 AVG am 4. Juni, mit Verschiebung wegen Fronleichnam am 5. Juni); in beiden
    Lesarten kommt die Verlängerung am 8. Juni zu spät (§ 5 Abs 6 Satz 3 UIG: „vor Ablauf der einmonatigen
    Frist“). **Wertungsannahme:** geprüft in beiden Fristlesarten sowohl für `umfangOderKomplexitaet := Wertung.ja`
    als auch für `Wertung.offen` (die verspätete Verständigung bleibt in beiden Fällen unwirksam, allgemein
    `verspaetete_verlaengerung_unwirksam`). -/
theorem frage_verspaetete_fristverlaengerung :
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 4) ∧
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .offen (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 4) ∧
    geltendeFristEnde .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 5) ∧
    geltendeFristEnde .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .offen (some (tagNr 2026 6 8))
      = .fristEnde (tagNr 2026 6 5) := by
  decide

open UIG.Zugang in
/-- **Frage:** Eine Bundesbehörde verlangt 5,00 Euro Kostenersatz für die Bereitstellung von
    Umweltinformationen; eine Kostenersatz-Verordnung der Bundesregierung nach § 5 Abs 5 Satz 3 UIG wurde im
    RIS nicht gefunden (Abfrage RIS-Bundesrecht); als angemessene Obergrenze nach Satz 4 nimmt das Modell
    10,00 Euro an (Parameter). Ist das zulässig? **Antwort:** Offen, weil für
    Verwaltungsbehörden zwar Art 18 Abs 1 B-VG und die Abgrenzung zur AVG-Phase (Lesart zu VwGH 2013/07/0081 X01:
    kein § 76 AVG in der faktischen Phase) gegen eine Gebühr ohne Verordnung sprechen, § 5 Abs 5 Satz 3 jedoch als
    Kann-Bestimmung gefasst ist, Satz 4 eine angemessene Höhe nennt und im RIS keine VwGH-Rechtsprechung dazu
    gefunden wurde (private Stellen nach § 3 Abs 1 Z 4 trennt das Modell gesondert); Bundesstempelgebühren und
    Bundesverwaltungsabgaben entfallen jedenfalls nach § 16 UIG. **Wertungsannahme:**
    `angemesseneObergrenzeCent := some 1000` (ohne Obergrenze ergibt `pruefeBereitstellungsKosten`
    `KostenBeurteilung.offenAngemessenheit`). -/
theorem frage_kostenersatz_ohne_verordnung :
    pruefeBereitstellungsKosten { betragCent := 500, angemesseneObergrenzeCent := some 1000 }
      = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := 500, angemesseneObergrenzeCent := some 1000, privateStelleZ4 := true }
      = .offenOhneVerordnungPrivat ∧
    abgabenfreiheitUig16 .bundesstempelgebuehr = .befreit := by
  decide

open AVG.Fristen UIG.Verfahren in
/-- **Frage:** Mein UIG-Begehren langt am 4. Mai 2026 bei einem nicht bescheidbefugten Versorger ein und wird
    nach § 8 Abs 3 UIG am 18. Mai 2026 an die Bezirksverwaltungsbehörde weitergeleitet. Ist diese am
    10. Juli 2026 bereits säumig? **Antwort:** Offen, denn zwar sprechen § 8 Abs 1 Satz 2 VwGVG iVm
    VwGH Ra 2018/07/0454 L01 und BVwG W113 2254514-1 für den Fristbeginn ab Ersteinlangen (Ende 6. Juli 2026),
    doch wurde im RIS keine VwGH-Entscheidung zu § 8 Abs 3 gefunden, sodass das Modell die unbelegte
    Gegenlesart ab Einlangen bei der Behörde (Ende 20. Juli 2026) gegenüberstellt; ab dem 21. Juli 2026 besteht
    nach beiden Lesarten Säumnis. -/
theorem frage_weiterleitung_fristlauf_saeumnis :
    pruefeSaeumnisNachWeiterleitung kalender2026 ⟨2026, 5, 4⟩ ⟨2026, 5, 18⟩ false (tagNr 2026 7 10)
      = .offenWeiterleitungFrist ∧
    pruefeSaeumnisNachWeiterleitung kalender2026 ⟨2026, 5, 4⟩ ⟨2026, 5, 18⟩ false (tagNr 2026 7 21)
      = .saeumig := by
  decide

end AustrianLawLean.Fragen.Umweltinformation

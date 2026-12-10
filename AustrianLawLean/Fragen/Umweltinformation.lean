import AustrianLawLean.UIG.Verfahren

/-!
# Fragen: Umweltinformationsgesetz (UIG)

Beispielfragen zu §§ 1–9a UIG im Vergleich mit dem Informationsfreiheitsgesetz (IFG). Die Antworten
gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Umweltinformation

/-! ## Umweltinformationen: Adressaten und Schranken -/

open UIG.Begriff IFG.Pflicht in
/-- **Frage:** Ein börsennotierter Energieversorger steht zu 60 vH im Eigentum einer Stelle nach § 3 Abs 1
    Z 1 bis 3 UIG und erbringt öffentliche Dienstleistungen mit Bezug zu Wasser und Luft in Bundessache. Kann ich
    dort Umweltinformationen verlangen? **Antwort:** Ja, nach § 3 Abs 1 Z 4 UIG besteht
    Informationspflicht (Kapitalmehrheit begründet nach § 3 Abs 3 Z 1 die Vermutung beherrschenden Einflusses,
    sie ist widerlegbar), während § 13 Abs 3 IFG börsennotierte Gesellschaften vom IFG ausnimmt. -/
theorem frage_boersennotierter_versorger :
    informationspflichtig
      (.privat { umweltOeffentlicheAufgabe := true, kapitalAnteilVH := 60,
                 boersennotiertOderAbhaengig := true }) true = true ∧
    IFG.Pflicht.Privat.informationspflichtig
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
        beteiligungVH := 60, boersennotiertOderAbhaengig := true } = false := by
  decide

open UIG.Begriff UIG.Schranken UIG.Zugang in
/-- **Frage:** Darf die Behörde Messwerte zu einer Überschreitung von Emissionsgrenzwerten mit dem
    Hinweis auf ein Betriebsgeheimnis des Betreibers verweigern? **Antwort:** Nein, nach § 4 Abs 2 Z 4
    iVm § 6 Abs 2 UIG greifen die Ablehnungsgründe des § 6 Abs 2 (einschließlich Geschäfts- und
    Betriebsgeheimnissen) bei solchen Kerndaten nicht; nur ein Grund des § 6 Abs 1 könnte entgegenstehen
    (VwGH Ra 2023/03/0110 L06), und das öffentliche Interesse nach § 6 Abs 4 ist abzuwägen. -/
theorem frage_grenzwertueberschreitung_gegen_geheimnis :
    let geheim : Abs2 :=
      { z4Geschaeftsgeheimnis :=
          { geschuetzt := true, rueckschlussMoeglich := true,
            nichtGeringfuegigerNachteil := true } }
    entscheide (.behoerdeOderAufsichtsorgan false)
      { gegenstand := { kategorie := some .z2Faktoren },
        schranken := { kern := some .grenzwertUeberschreitung, abs2 := geheim } } = .mitteilung := by
  decide

open UIG.Begriff UIG.Schranken in
/-- **Frage:** Gilt eine bloße Rufschädigung durch das Bekanntwerden umweltbelastender Tätigkeiten
    außerhalb der Kerndaten als schutzwürdiges Betriebsgeheimnis? **Antwort:** Nein, § 6 Abs 3 Satz 2
    UIG schließt ein schutzwürdiges Geheimhaltungsinteresse ausdrücklich aus, wenn der wirtschaftliche
    Nachteil bloß auf einer Minderung des Ansehens in der Öffentlichkeit beruht. -/
theorem frage_ansehensminderung_kein_geheimnis :
    pruefeSchranken
      { abs2 :=
          { z4Geschaeftsgeheimnis :=
              { geschuetzt := true, rueckschlussMoeglich := true,
                nichtGeringfuegigerNachteil := true, blossAnsehensminderung := true } } } = .frei := by
  decide

/-! ## Umweltinformationen: Fristen, Kosten und Rechtsschutz -/

open AVG.Fristen UIG.Zugang in
/-- **Frage:** Ich beantrage am 4. Mai 2026 Umweltinformationen. Die Behörde meldet sich erst am
    8. Juni 2026 mit einer Fristverlängerung wegen Komplexität. Wirkt die Verlängerung noch?
    **Antwort:** Nein, die einmonatige Frist endete nach der Lesart des Modells (gerechnet ab Einlangen, mit
    Verschiebung nach § 33 Abs 2 AVG wegen Fronleichnam am 4. Juni) am 5. Juni 2026, ohne Verschiebung am
    4. Juni; in beiden Fällen kommt die Verlängerung am 8. Juni zu spät (§ 5 Abs 6 Satz 3 UIG: „vor Ablauf der
    einmonatigen Frist“). -/
theorem frage_verspaetete_fristverlaengerung :
    geltendeFristEnde kalender2026 ⟨2026, 5, 4⟩ true (some (tagNr 2026 6 8)) = tagNr 2026 6 5 := by
  decide

open UIG.Verfahren in
/-- **Frage:** Ein kontrolliertes privates Wasserversorgungsunternehmen ohne Behördenqualität lehnt mein
    UIG-Begehren stillschweigend ab, und eine sachliche Aufsicht besteht nicht. Muss ich selbst binnen
    vier Wochen zum Verwaltungsgericht? **Antwort:** Nein, § 8 Abs 3 UIG sieht hier die Weiterleitung an
    die Bezirksverwaltungsbehörde (oder den Verweis dorthin) vor, während das IFG gegenüber Privaten in
    § 14 Abs 2 einen unmittelbaren Antrag an das Verwaltungsgericht binnen vier Wochen nach Ablauf der Frist zur
    Informationserteilung vorsieht. -/
theorem frage_privatunternehmen_ohne_bescheidbefugnis :
    bescheidZustaendigkeit false false false = .bezirksverwaltungsbehoerde := by
  decide

end AustrianLawLean.Fragen.Umweltinformation

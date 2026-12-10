import AustrianLawLean.StVO.Ueberholen

/-!
# Fragen: Überholverbote, Vorbeifahren und Abstand

Beispielfragen an das Modul `StVO.Ueberholen` (§§ 16 bis 18 StVO). Die Antworten gelten im Modell (siehe Dateikopf des Moduls); die Wertungen
(Gefährdung, Sicht, ausreichender Abstand) sind dabei Parameter. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fahrregeln

open AustrianLawLean.StVO.Ueberholen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Darf ich auf der Landstraße vor einer unübersichtlichen Kurve ein Auto überholen, wenn die Mittellinie als Sperrlinie durchgezogen ist und ich sie überfahren müsste?
    **Antwort:** Nein. Bei ungenügender Sicht und auf unübersichtlichen Straßenstellen ist das Überholen verboten (§ 16 Abs 2 lit b StVO); die Ausnahme gilt nur, wenn die
    Fahrbahn durch eine Sperrlinie geteilt ist und das überholende Fahrzeug sie nicht überragt. -/
theorem frage_kurve_sperrlinie :
    ueberholenErgebnis { freieStrecke with sichtUngenuegend := .ja, sperrlinie := true, sperrlinieNichtUeberragt := false } = .verboten .abs2b ∧
    ueberholenErgebnis { freieStrecke with sichtUngenuegend := .ja, sperrlinie := true, sperrlinieNichtUeberragt := true } = .keinVerbot := by
  decide

open AustrianLawLean.StVO.Ueberholen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Auf der Autobahn überholt ein Lkw einen anderen. Darf ich ihn dabei überholen?
    **Antwort:** Nur bei mindestens drei Fahrstreifen je Fahrtrichtung und getrennten Fahrbahnen (§ 16 Abs 2 lit d Z 1 StVO). Bei zwei Fahrstreifen ist das Überholen
    überholender mehrspuriger Fahrzeuge verboten. -/
theorem frage_ueberholenden_ueberholen :
    let lage : Lage := { freieStrecke with eingeholt := { mehrspurig := true, kraftfahrzeug := true, selbstUeberholend := true },
                                           strasse := .autobahn, getrennteFahrbahnen := true }
    ueberholenErgebnis { lage with fahrstreifen := 2 } = .verboten .abs2d ∧
    ueberholenErgebnis { lage with fahrstreifen := 3 } = .keinVerbot := by
  decide

open AustrianLawLean.StVO.Ueberholen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Linienbus steht in der Haltestelle und lässt Fahrgäste aussteigen. Darf ich an der Türseite vorbeifahren?
    **Antwort:** Nein, solange die Türen offen sind (§ 17 Abs 2 StVO). Erst wenn alle Türen wieder geschlossen sind und ich mich vergewissert habe, dass niemand mehr zum Bus
    zuläuft, darf ich mit Schrittgeschwindigkeit vorbeifahren und muss anhalten, wenn es die Sicherheit erfordert. -/
theorem frage_haltestelle :
    vorbeifahrenErgebnis { freieVorbeifahrt with haltestelleMitFahrzeug := true, einAussteigeSeite := true } = .verboten .abs2 ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with haltestelleMitFahrzeug := true, einAussteigeSeite := true, tuerenGeschlossen := true, vergewissert := true }
      = .nurMitSchrittgeschwindigkeit := by
  decide

open AustrianLawLean.StVO.Ueberholen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Muss ich auf der Landstraße hinter einem Lastwagen 50 Meter Abstand halten?
    **Antwort:** Ja, wenn ich selbst ein Fahrzeug mit größeren Längsabmessungen (Lastfahrzeug, Kraftwagenzug, Omnibus und dergleichen) lenke und dem Lkw auf einer Freilandstraße folge
    (§ 18 Abs 4 StVO). Genau 50 Meter genügen, 49,99 Meter nicht. Für einen Pkw gilt Abs 4 nicht; er muss nach Abs 1 so viel Abstand halten, dass er jederzeit rechtzeitig
    anhalten kann; eine Zahl nennt das Gesetz dafür nicht. -/
theorem frage_abstand_lkw :
    abs4Verstoss true ja ja 5000 = nein ∧ abs4Verstoss true ja ja 4999 = ja ∧ abs4Verstoss true nein ja 100 = nein := by
  decide

end AustrianLawLean.Fragen.Fahrregeln

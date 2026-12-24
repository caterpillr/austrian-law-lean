import AustrianLawLean.WrGarG.Gebaeudearten
import AustrianLawLean.WrGarG.Aenderung
import AustrianLawLean.WrGarG.Erfuellung
import AustrianLawLean.WrGarG.Ladeinfrastruktur

/-!
# Fragen: Wiener Garagengesetz 2008 (Gebäudearten, Umbau, Erfüllung, Ladeinfrastruktur)

Beispielfragen an die Module `WrGarG/Gebaeudearten`, `WrGarG/Aenderung`, `WrGarG/Erfuellung` und
`WrGarG/Ladeinfrastruktur`. Die Antworten gelten im Modell (siehe die Dateiköpfe). Die Fragen zu §§ 50 bis 52 meinen ein
nach dem 13. Dezember 2023 eingeleitetes Verfahren, die zu § 6 ein am 15. Juli 2026 nicht anhängiges Verfahren; Zone und
Stellplatzregulativ sind eigene Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GaragenUmfang

open AustrianLawLean.WrGarG

/-- **Frage:** Ich baue in Wien ein neues Hotel mit 40 Zimmern. Reichen acht Stellplätze für Autos?
**Antwort:** Ja, vor Zone und Ausgleich. Statt der acht Stellplätze nennt das Gesetz auch einen Busstellplatz: „je 5
Zimmereinheiten oder Wohneinheiten ein Stellplatz oder für je 30 Zimmereinheiten oder Wohneinheiten ein Busstellplatz“.
Ob man mischen darf und wer wählt, sagt es nicht. -/
theorem frage_hotel :
    Gebaeudearten.bedarf ⟨2026, 12, 24⟩ false (.beherbergung 40) = some ⟨8, 8⟩ ∧
      Gebaeudearten.busstellplaetze 40 = 1 := by decide

/-- **Frage:** Genügen in einer Wiener Schule mit 1 000 m² Aufenthaltsraum, davon 700 m² für den Unterricht, drei Stellplätze?
**Antwort:** Ja, vor Zone und Ausgleich: Die Unterrichtsräume zählen nicht mit, 300 m² verlangen drei. -/
theorem frage_schule :
    Gebaeudearten.bedarf ⟨2026, 12, 24⟩ false (.bildung 1000 700) = some ⟨3, 3⟩ := by decide

/-- **Frage:** Braucht eine Kapelle in Wien Stellplätze?
**Antwort:** Nein, wenn sie unmittelbar kultischen Zwecken dient (§ 50 Abs 4 Z 2). -/
theorem frage_kapelle : Gebaeudearten.zonenBedarf .drei .kultOderBestattung = some ⟨0, 0⟩ :=
  Gebaeudearten.kult_befreit .drei

/-- **Frage:** Sind in Wien bei der Widmungsänderung eines Raums von 199 m² auf 201 m² Aufenthaltsfläche Stellplätze zu schaffen,
obwohl er nur 2 m² größer wird?
**Antwort:** Ja, vor Zone und Ausgleich ist es einer: Bisherige und neue Widmung werden gesondert gerechnet und abgerundet
(eins und zwei); nach einer Zone mit 70 vH kann der Zuwachs wegfallen. -/
theorem frage_widmung_zwei_m2 :
    Aenderung.widmungsZusatzAm ⟨2026, 12, 24⟩ false (Stellplatzverpflichtung.regelbedarf 199)
      (Stellplatzverpflichtung.regelbedarf 201) = some 1 := by decide

/-- **Frage:** Kann in Wien die Pflicht zu Stellplätzen vorzeitig erlöschen, wenn die Pflichtstellplätze in den letzten zehn
Jahren genau fünf Jahre leer standen?
**Antwort:** Nein. Verlangt sind „mehr als fünf Jahre“, auch wenn kein Bedarf besteht. Ein Tag mehr würde genügen. -/
theorem frage_leerstand :
    Aenderung.erloeschen { Aenderung.musterAntrag with monateUngenutzt := 60 } = .nein ∧
      Aenderung.erloeschen { Aenderung.musterAntrag with monateUngenutzt := 60, tageDarueber := 1 } = .ja := by decide

/-- **Frage:** Reicht in Wien ein Stellplatz in 600 m Entfernung mit Vertrag aus?
**Antwort:** Offen. Der Umkreis beträgt „zirka 500 m“; ob 600 m noch ein geringfügiges Überschreiten sind, ist eine Wertung. -/
theorem frage_sechshundert_meter : Erfuellung.ausserhalb true false 600 .offen = .offen := by decide

/-- **Frage:** Reicht in Wien ein Stellplatz in 950 m Entfernung mit Vertrag aus?
**Antwort:** Nein. „zirka 500 m“ erlaubt nur ein geringfügiges Überschreiten; der VwGH hat das schon bei 940 m verneint
(2006/05/0182, zur Vorgängerbestimmung, die den Umkreis mit derselben Wendung beschrieb). -/
theorem frage_neunhundertfuenfzig_meter : Erfuellung.ausserhalb true false 950 .offen = .nein := by decide

/-- **Frage:** Muss ich in Wien einen Stellplatz bauen, der 16 320 Euro kostet, wenn das der Einheitssatz der Ausgleichsabgabe
ist?
**Antwort:** Ja, wenn er auf dem Bauplatz möglich und zulässig ist und nicht außerhalb erfüllt wird (§ 51): Unwirtschaftlich
ist er erst, wenn die Herstellung mehr kostet. -/
theorem frage_gleiche_kosten : Erfuellung.jeStellplatz false false true 1632000 1632000 = .herstellen := by decide

/-- **Frage:** Muss ein neues Wohnhaus in Wien mit vier Stellplätzen einen Ladepunkt haben?
**Antwort:** Ja, mindestens einen, dazu Vorverkabelung für zwei und Leitungen für die übrigen zwei Stellplätze. -/
theorem frage_wohnhaus_vier :
    Ladeinfrastruktur.pflichtWohn ⟨2026, 12, 24⟩ false .neubau 4 = some ⟨1, 2, 2⟩ := by decide

/-- **Frage:** Verlangt die größere Renovierung desselben Wiener Wohnhauses auch einen Ladepunkt?
**Antwort:** Nein. Der eine Ladepunkt steht nur beim Neubau; bei Kosten unter 10 vH bleiben Vorverkabelung und Leitungen. -/
theorem frage_wohnhaus_renovierung :
    Ladeinfrastruktur.pflichtWohn ⟨2026, 12, 24⟩ false (.renovierung .innen 90000 1000000 true) 4 = some ⟨0, 2, 2⟩ := by
  decide

/-- **Frage:** Verstößt ein bestehendes Wiener Bürohaus oder Geschäftshaus mit 30 Stellplätzen ohne Ladepunkte und Leitungen
am 24. Dezember 2026 schon gegen § 6 Abs 3c?
**Antwort:** Nein, die Frist läuft bis zum 1. Jänner 2027. Ab 5. Jänner 2027 wäre es ein Verstoß, sofern die Ausnahme der
EU-Richtlinie nicht greift. -/
theorem frage_bestand_2026 :
    Ladeinfrastruktur.abs3c ⟨2026, 12, 24⟩ 30 0 0 .nein = some .fristLaeuft ∧
      Ladeinfrastruktur.abs3c ⟨2027, 1, 5⟩ 30 0 0 .nein = some .verletzt := by decide

end AustrianLawLean.Fragen.GaragenUmfang

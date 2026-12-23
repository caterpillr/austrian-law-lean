import AustrianLawLean.GOGNR.AnfragenAllaussagen

/-!
# Fragen: Anfragen im Nationalrat, für alle Fälle (Allaussagen)

Beispielfragen zu `GOGNR/AnfragenAllaussagen.lean` (Anfrage, Debatte über die Beantwortung, Dringliche Anfrage, Aktuelle Stunde im
Geschäftsordnungsgesetz 1975). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NationalratAnfragen

open Grundlagen GOGNR.Anfragen

/-- **Frage:** Eine schriftliche Anfrage wurde am 30. November 2026 an den Präsidenten übergeben. Gilt für jede Übergabe, dass die
    Antwort am Tag zwei Monate danach noch rechtzeitig ist und am Tag darauf nicht mehr? **Antwort:** Ja, im Modell für jeden
    Übergabetag (`beantwortung_letzter_tag`); hier ist das Fristende der 30. Jänner 2027, der 31. Jänner 2027 ist verspätet. Das Fristende folgt der Klemmregel (Lesart, `Grundlagen.Datum.plusMonate`). Welche
    Folge die Verspätung hat, sagt § 91 Abs 4 Satz 1 GOG-NR nicht (das Modell trifft dazu keine Aussage). -/
theorem frage_anfrage_letzter_tag :
    (∀ u : Datum, rechtzeitig u (beantwortungSpaetestens u) = true ∧
      rechtzeitig u (Datum.folgetag (beantwortungSpaetestens u)) = false) ∧
    beantwortungSpaetestens ⟨2026, 11, 30⟩ = ⟨2027, 1, 30⟩ ∧ rechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 1, 30⟩ = true ∧
    rechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 1, 31⟩ = false := by
  exact ⟨beantwortung_letzter_tag, by decide⟩

/-- **Frage:** Fünf Abgeordnete verlangen eine Dringliche Anfrage und alle gehören demselben Klub an, der bisher zwei Verlangen nach § 93 Abs 2 eingebracht hat; zwei von ihnen haben in diesem
    Jahr schon ein Verlangen nach § 93 Abs 1 unterzeichnet. Bleibt ihnen das Kontingent des Klubs? **Antwort:** Ja, solange der Klub
    nicht schon vier Verlangen nach § 93 Abs 2 GOG-NR eingebracht hat (`weg_klub_gdw`): Hier ist es das dritte Verlangen
    des Klubs, also frei; beim fünften wäre es das nicht mehr. Das Verlangen nach Abs 1 steht ihnen nicht offen
    (`weg_verlangen_gdw`), der Antrag nach Abs 3 im Modell schon (Lesart des Moduls `Anfragen`: ein Antrag von fünf Abgeordneten ist stets möglich; `weg_beschluss_gdw`; ob der Nationalrat ihn beschließt, regelt das Modell nicht). -/
theorem frage_dringliche_klubkontingent :
    Weg.klubKontingent ∈ dringlicheWeg 5 false true 2 ∧ Weg.verlangen ∉ dringlicheWeg 5 false true 2 ∧
    Weg.beschluss ∈ dringlicheWeg 5 false true 2 ∧ Weg.klubKontingent ∉ dringlicheWeg 5 false true 4 := by
  decide

/-- **Frage:** Die Verhandlungen gehen um 12:01 Uhr in die Tagesordnung ein. Kann eine Dringliche Anfrage am selben Tag noch
    mündlich begründet werden? **Antwort:** Offen; das Modell wählt die Lesart „beide Grenzen gelten“ und sagt nein: Das Gesetz sagt „spätestens jedoch 15 Uhr, frühestens aber drei Stunden
    nach Eingang“; beide Grenzen zugleich lassen für jeden Eingang nach 12:00 Uhr kein Zeitfenster (`begruendung_fenster_gdw`).
    Das Gesetz sagt nicht, was bei einem späteren Eingang gilt (Issue #364); die (nicht bindenden) Materialien zu einer
    älteren Fassung (damals 16 Uhr) sprechen für den Vorrang der drei Stunden (Analogie, nicht entschieden). Um 11:59 Uhr ist das Fenster von 14:59 bis 15:00 Uhr offen. -/
theorem frage_begruendung_nach_mittag :
    (∀ b, begruendungMoeglich 721 b = false) ∧ begruendungMoeglich 719 899 = true ∧ begruendungMoeglich 719 900 = true := by
  refine ⟨fun b => ?_, by decide, by decide⟩
  cases h : begruendungMoeglich 721 b
  · rfl
  · have := (begruendung_fenster_gdw 721).1 ⟨b, h⟩
    omega

/-- **Frage:** Ein Klub hat in der Debatte über eine Dringliche Anfrage drei Redner mit je zehn Minuten angemeldet. Geht das? **Antwort:** Nein, nach § 93 Abs 5
    GOG-NR hat jeder Redner zehn Minuten, der Klub insgesamt 25: Drei Redner mit je zehn Minuten sind 30 Minuten und nie zulässig,
    auch wenn weitere Redner hinzukommen (`redezeit_drei_zehner`); zwei Redner mit zehn und einer mit fünf Minuten wären
    zulässig. -/
theorem frage_klub_redezeit :
    redezeitZulaessig [10, 10, 10] = false ∧ redezeitZulaessig [10, 10, 5] = true := by
  decide

/-- **Frage:** Unser Klub hat in dieser Sitzungswoche schon eine Debatte über eine Anfragebeantwortung verlangt. Ist ein
    weiteres Verlangen ausgeschlossen, wenn Abgeordnete unseres Klubs nur mitunterzeichnen und zuerst jemand aus einem
    anderen Klub unterschreibt, der sein Kontingent noch hat?
    **Antwort:** Nein. Angerechnet wird dem Klub des Erstunterzeichners (§ 92 Abs 1 Satz 3 GOG-NR); die Antwort setzt
    voraus, dass fünf Abgeordnete unterschreiben und die Beantwortung in den letzten zwei Monaten eingelangt ist. -/
theorem frage_mitunterzeichnen :
    debatteMitUnterzeichnern [some 3, some 2, some 2, some 2, some 2] (fun k => if k = 2 then 1 else 0)
      ⟨2027, 10, 10⟩ ⟨2027, 10, 10⟩ = some true := by
  decide

end AustrianLawLean.Fragen.NationalratAnfragen

import AustrianLawLean.OoeKAG.Patient
import AustrianLawLean.OoeKAG.Gebuehren
import AustrianLawLean.OoeKAG.Betrieb

/-!
# Fragen: Spital in Oberösterreich (Auskunft, Krankengeschichte, Entlassung, Rechnung, Spitalsfinanzierung)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für die am 26. Dezember 2026 geltenden Fassungen des Oö. Krankenanstaltengesetzes 1997. Wo eine Frage ein Spital
‚öffentlich‘ nennt, ist eine Anstalt mit Öffentlichkeitsrecht gemeint. Private Spitäler folgen in vielem anderen Regeln.
-/

namespace AustrianLawLean.Fragen.KrankenanstaltenOoe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.OoeKAG

/-- **Frage:** Sie haben einem Spital in Oberösterreich untersagt, Auskunft über Sie zu geben. Darf man Ihren Namen
    außen an der Zimmertür anbringen?
    **Antwort:** Nein. In Oberösterreich darf der Name nach Ihrer Untersagung außerhalb des Krankenzimmers nicht
    angebracht werden. -/
theorem name_an_der_tuer : Patient.namensschildVerboten ⟨2026, 3, 9⟩ true = .ja := by decide +kernel

/-- **Frage:** Sie waren 2014 in einem Spital in Oberösterreich stationär. Darf das Spital Ihre Krankengeschichte 2025
    wegwerfen?
    **Antwort:** Nein. In Oberösterreich muss sie mindestens dreißig Jahre ab dem Abschluss aufbewahrt werden. -/
theorem krankengeschichte_nach_elf_jahren :
    Patient.vernichtungZulaessig .stationaer ⟨2014, 3, 10⟩ ⟨2025, 4, 10⟩ none = .nein := by decide +kernel

/-- **Frage:** Sie wurden 2014 in einem Spital in Oberösterreich nur ambulant behandelt, und niemand hat eine längere
    Aufbewahrung angeordnet. Darf die Aufzeichnung dazu 2025 vernichtet werden?
    **Antwort:** Ja. In Oberösterreich reichen für ambulante Aufzeichnungen zehn Jahre. -/
theorem ambulante_aufzeichnung_nach_elf_jahren :
    Patient.vernichtungZulaessig .ambulant ⟨2014, 3, 10⟩ ⟨2025, 4, 10⟩ none = .ja := by decide +kernel

/-- **Frage:** Sie waren in einem Spital in Oberösterreich und haben niemandem eine Vollmacht gegeben. Darf Ihr Nachbar,
    der nicht Ihr gesetzlicher Vertreter ist, Ihre Krankengeschichte einsehen?
    **Antwort:** Nein. In Oberösterreich braucht er dafür eine besondere Vollmacht für die Einsicht oder die Ausfolgung.
    -/
theorem nachbar_ohne_vollmacht (g : Wertung) : Patient.einsicht ⟨2026, 3, 9⟩ false false false false g = .nein :=
  Patient.einsicht_ohne_vollmacht g

/-- **Frage:** Sie haben Ihrer privaten Versicherung schriftlich erlaubt, Ihre Krankengeschichte aus einem Spital in
    Oberösterreich zu holen. Bekommt sie die Kopien kostenlos?
    **Antwort:** Nein. In Oberösterreich bekommen andere Versicherungen als die Sozialversicherung die Kopien nur gegen
    Kostenersatz. -/
theorem versicherung_zahlt_kopien : Patient.kopien ⟨2026, 3, 9⟩ (.andereVersicherung true .nein) = .gegenKostenersatz := by
  decide +kernel

/-- **Frage:** Ihre Entbindung steht unmittelbar bevor, und das öffentliche Spital in Oberösterreich sagt, es sei voll.
    Muss es Sie aufnehmen?
    **Antwort:** Ja. In Oberösterreich sind Sie in diesem Fall unabweisbar, und ein öffentliches Spital muss Sie
    aufnehmen. -/
theorem entbindung_muss_aufgenommen :
    Patient.aufnahmepflicht ⟨2026, 3, 9⟩ ⟨.nein, true, false⟩ false false .offen .offen = .muss := by decide +kernel

/-- **Frage:** Die Ärzte eines öffentlichen Spitals in Oberösterreich haben festgestellt, dass Sie keine Spitalspflege
    mehr brauchen. Darf das Spital Sie trotzdem behalten, weil Sie noch bleiben wollen?
    **Antwort:** Nein. In Oberösterreich sind Sie dann ohne Verzug zu entlassen. -/
theorem ohne_bedarf_entlassen : Patient.zuEntlassen ⟨2026, 3, 9⟩ .nein false = .ja := by decide +kernel

/-- **Frage:** Ihr Angehöriger ist in einem öffentlichen Spital in Oberösterreich gestorben, es gibt keinen Grund für
    eine Obduktion, und er hat ihr nicht zugestimmt. Darf trotzdem obduziert werden, wenn Sie als nächste Angehörige
    nicht zustimmen?
    **Antwort:** Nein. In Oberösterreich darf dann ohne Zustimmung der nächsten Angehörigen nicht obduziert werden. -/
theorem keine_obduktion_ohne_zustimmung :
    Patient.obduktion ⟨2026, 3, 9⟩ ⟨false, .nein, false, false⟩ = .nichtZulaessig := by decide +kernel

/-- **Frage:** Sie zahlen selbst und wurden am 9. März 2026 in ein öffentliches Spital in Oberösterreich aufgenommen und
    am 13. März in ein anderes Spital in Oberösterreich überstellt. Darf das erste Spital auch für den 13. März
    Pflegegebühren verlangen?
    **Antwort:** Nein. In Oberösterreich hat für den Tag der Überstellung nur das übernehmende Spital Anspruch. Das
    erste verrechnet vier Tage. -/
theorem ueberstellungstag : Gebuehren.pflegetage ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ true = some 4 := by decide +kernel

/-- **Frage:** Ein öffentliches Spital in Oberösterreich hat Ihnen die Rechnung am 2. März 2026 vorgeschrieben, und Sie
    zahlen erst am 1. April. Fallen Verzugszinsen an?
    **Antwort:** Nein. In Oberösterreich werden Zinsen erst nach sechs Wochen ab der Vorschreibung berechnet, obwohl die
    Zahlungsfrist auf der Rechnung schon nach zwei Wochen endet. -/
theorem noch_keine_zinsen : Gebuehren.zinsenAm ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false = some false := by decide +kernel

/-- **Frage:** Die Rechnung eines öffentlichen Spitals in Oberösterreich wurde Ihnen am 2. März 2026 zugestellt. Ist Ihr
    schriftlicher Einspruch am 17. März noch rechtzeitig?
    **Antwort:** Nein. In Oberösterreich haben Sie zwei Wochen ab Zustellung, die am 16. März endeten. -/
theorem einspruch_zu_spaet : Gebuehren.einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein := by decide +kernel

/-- **Frage:** Sie haben bei einer Rechnung eines öffentlichen Spitals in Oberösterreich nur um Ratenzahlung angesucht,
    und die Einspruchsfrist ist vorbei. Ist die Forderung endgültig?
    **Antwort:** Ja. In Oberösterreich gilt ein Ansuchen um Teilzahlung nicht als Einspruch. -/
theorem raten_ansuchen_kein_einspruch : Gebuehren.endgueltig true .nein = .ja := by decide +kernel

/-- **Frage:** Sie leiten ein kleines Fondsspital in Oberösterreich mit wenigen Pflegetagen. Kann das Land Ihnen weniger
    als 63 Prozent Ihres Betriebsabgangs decken?
    **Antwort:** Nein. In Oberösterreich werden zuerst jedem Fondsspital 63 Prozent seines Abgangs gedeckt. Die
    Pflegetage entscheiden erst über die Verteilung des Restes. -/
theorem kleines_haus_bekommt_vorzug (l : List Betrieb.Haus) (r : List Rat) (h : Betrieb.deckung ⟨2026, 1, 7⟩ l = some r) :
    ∀ (i : Nat) (h1 : i < r.length) (h2 : i < l.length), Betrieb.vorzug l[i] ≤ r[i] :=
  Betrieb.mindestens_vorzugsanteil _ l r h

/-- **Frage:** Ihre verstorbene Ehefrau führte ein privates Spital in Oberösterreich, und die Einantwortung war am 2.
    März 2026. Ist Ihre Anzeige des Fortbetriebs am 4. Mai noch rechtzeitig?
    **Antwort:** Nein. In Oberösterreich muss die Anzeige binnen einem Monat nach der Einantwortung erstattet werden. -/
theorem fortbetrieb_zu_spaet : Betrieb.anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .nein := by decide +kernel

/-- **Frage:** Sie führen in Oberösterreich das private Spital Ihrer verstorbenen Mutter weiter, stehen in
    Berufsausbildung und feiern heute Ihren 32. Geburtstag. Kann das Fortbetriebsrecht noch verlängert werden?
    **Antwort:** Nein. In Oberösterreich reicht die Verlängerung höchstens bis zum vollendeten 32. Lebensjahr, und das
    ist mit dem Geburtstag erreicht. -/
theorem verlaengerung_am_geburtstag :
    Betrieb.verlaengerungMoeglich ⟨1995, 5, 10⟩ ⟨2027, 5, 10⟩ true true = .nein := by decide +kernel

/-- **Frage:** Sie sind in einem privaten Spital in Oberösterreich und brauchen keine Spitalspflege mehr. Muss dieses
    Spital Sie nach dem Spitalsgesetz sofort entlassen?
    **Antwort:** Offen. Die Regel zur sofortigen Entlassung gilt in Oberösterreich für öffentliche Spitäler. Für private
    Spitäler hat das Gesetz sie nicht übernommen. -/
theorem privat_entlassung_offen : Patient.entlassungPrivat ⟨2026, 3, 9⟩ .nein false = .offen := by decide +kernel

end AustrianLawLean.Fragen.KrankenanstaltenOoe

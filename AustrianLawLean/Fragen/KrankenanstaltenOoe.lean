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

/-- **Frage:** Sie haben einem oberösterreichischen Spital ausdrücklich untersagt, Auskunft über Sie zu geben. Darf man an der Zimmertür
Ihren Namen außen anbringen?
    **Antwort:** Nein. Nach einer solchen Untersagung darf der Name außerhalb des Krankenzimmers nicht angebracht werden. -/
theorem name_an_der_tuer : Patient.namensschildVerboten ⟨2026, 3, 9⟩ true = .ja := by decide +kernel

/-- **Frage:** Sie waren 2014 in einem oberösterreichischen Spital stationär. Darf das Spital Ihre Krankengeschichte 2025 wegwerfen?
    **Antwort:** Nein. Sie ist mindestens dreißig Jahre ab ihrem Abschluss aufzubewahren. -/
theorem krankengeschichte_nach_elf_jahren :
    Patient.vernichtungZulaessig .stationaer ⟨2014, 3, 10⟩ ⟨2025, 4, 10⟩ none = .nein := by decide +kernel

/-- **Frage:** Sie wurden 2014 in einem oberösterreichischen Spital nur ambulant behandelt. Darf die Aufzeichnung dazu 2025 vernichtet werden, wenn niemand
eine längere Aufbewahrung angeordnet hat?
    **Antwort:** Ja. Für ambulante Aufzeichnungen reichen zehn Jahre. -/
theorem ambulante_aufzeichnung_nach_elf_jahren :
    Patient.vernichtungZulaessig .ambulant ⟨2014, 3, 10⟩ ⟨2025, 4, 10⟩ none = .ja := by decide +kernel

/-- **Frage:** Sie waren in einem Spital in Oberösterreich und haben niemandem eine Vollmacht gegeben. Darf Ihr Nachbar, der nicht Ihr
gesetzlicher Vertreter ist, in Ihrem Namen die Krankengeschichte einsehen?
    **Antwort:** Nein. Bevollmächtigte brauchen eine besondere Vollmacht für die Einsicht oder Ausfolgung. -/
theorem nachbar_ohne_vollmacht (g : Wertung) : Patient.einsicht ⟨2026, 3, 9⟩ false false false false g = .nein :=
  Patient.einsicht_ohne_vollmacht g

/-- **Frage:** Ihre Versicherung, die kein Sozialversicherungsträger ist, will Ihre Krankengeschichte aus einem oberösterreichischen
Spital. Sie haben schriftlich zugestimmt. Bekommt sie die Kopien kostenlos?
    **Antwort:** Nein. Andere Versicherungsträger bekommen Kopien gegen Kostenersatz. -/
theorem versicherung_zahlt_kopien : Patient.kopien ⟨2026, 3, 9⟩ (.andereVersicherung true .nein) = .gegenKostenersatz := by
  decide +kernel

/-- **Frage:** Die Entbindung steht unmittelbar bevor, das öffentliche Spital in Oberösterreich sagt, es sei voll. Muss es Sie aufnehmen?
    **Antwort:** Ja. Frauen, bei denen die Entbindung unmittelbar bevorsteht, sind unabweisbar. -/
theorem entbindung_muss_aufgenommen :
    Patient.aufnahmepflicht ⟨2026, 3, 9⟩ ⟨.nein, true, false⟩ false false .offen .offen = .muss := by decide +kernel

/-- **Frage:** Sie brauchen keine Spitalspflege mehr, und die Spitalsärzte haben das so festgestellt. Darf das öffentliche Spital Sie
trotzdem behalten, weil Sie noch bleiben wollen?
    **Antwort:** Nein. Wer der Anstaltspflege nicht mehr bedarf, ist ohne Verzug zu entlassen. -/
theorem ohne_bedarf_entlassen : Patient.zuEntlassen ⟨2026, 3, 9⟩ .nein false = .ja := by decide +kernel

/-- **Frage:** Ein Angehöriger ist in einem öffentlichen Spital in Oberösterreich gestorben. Es gibt keinen Grund für eine Obduktion, er
hat ihr nicht zugestimmt. Darf trotzdem obduziert werden, wenn die nächsten Angehörigen nicht zustimmen?
    **Antwort:** Nein. Ohne Zustimmung der nächsten Angehörigen darf dann nicht obduziert werden. -/
theorem keine_obduktion_ohne_zustimmung :
    Patient.obduktion ⟨2026, 3, 9⟩ ⟨false, .nein, false, false⟩ = .nichtZulaessig := by decide +kernel

/-- **Frage:** Sie sind nicht sozialversichert und zahlen selbst. Sie wurden am 9. März 2026 in ein öffentliches Spital aufgenommen und am 13. März in ein anderes oberösterreichisches Spital überstellt. Darf das erste
Spital auch für den 13. März Pflegegebühren verlangen?
    **Antwort:** Nein. Für den Überstellungstag hat nur das übernehmende Spital Anspruch; das erste rechnet vier Tage. -/
theorem ueberstellungstag : Gebuehren.pflegetage ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ true = some 4 := by decide +kernel

/-- **Frage:** Ein öffentliches Spital in Oberösterreich hat Ihnen die Rechnung am 2. März 2026 vorgeschrieben. Sie zahlen am 1. April. Fallen Verzugszinsen an?
    **Antwort:** Nein. Zinsen werden erst nach Ablauf von sechs Wochen ab der Vorschreibung berechnet, auch wenn die Zahlungsfrist auf der
    Rechnung schon nach zwei Wochen endet. -/
theorem noch_keine_zinsen : Gebuehren.zinsenAm ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false = some false := by decide +kernel

/-- **Frage:** Die Rechnung eines öffentlichen Spitals in Oberösterreich wurde Ihnen am 2. März 2026 zugestellt. Ist ein schriftlicher Einspruch am 17. März noch rechtzeitig?
    **Antwort:** Nein. Die zwei Wochen ab Zustellung sind am 16. März abgelaufen. -/
theorem einspruch_zu_spaet : Gebuehren.einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein := by decide +kernel

/-- **Frage:** Bei einer Rechnung eines öffentlichen Spitals in Oberösterreich haben Sie nur um Ratenzahlung angesucht und keinen Einspruch erhoben. Die zwei Wochen sind vorbei. Ist die Forderung
endgültig?
    **Antwort:** Ja. Ein Ansuchen um Teilzahlung gilt nicht als Einspruch. -/
theorem raten_ansuchen_kein_einspruch : Gebuehren.endgueltig true .nein = .ja := by decide +kernel

/-- **Frage:** Ein oberösterreichisches Fondsspital hat denselben Betriebsabgang wie ein zweites, aber nur ein Neuntel so viele
Pflegetage. Bekommt es vom Land weniger als 63 Prozent seines Abgangs?
    **Antwort:** Nein, jedenfalls nicht im gerechneten Beispiel. Das Gesetz sieht für jedes Haus zuerst 63 Prozent als Vorzugsanteil vor; im Beispiel mit je 10 000 Euro
    Abgang und 10 bzw. 90 Pflegetagen kommt das kleine Haus auf 74 Prozent. -/
theorem kleines_haus_bekommt_vorzug :
    Betrieb.deckung ⟨2026, 1, 7⟩ [⟨1000000, 10⟩, ⟨1000000, 90⟩] = some [740000, 960000] :=
  Betrieb.restverteilung_beispiel.1

/-- **Frage:** Die Ärztin, die ein privates Spital in Oberösterreich geführt hat, ist gestorben. Die Einantwortung war am 2. März 2026. Kann
ihr Ehemann den Fortbetrieb noch am 4. Mai 2026 rechtzeitig anzeigen?
    **Antwort:** Nein. Die Anzeige ist binnen einem Monat nach der Einantwortung zu erstatten. -/
theorem fortbetrieb_zu_spaet : Betrieb.anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .nein := by decide +kernel

/-- **Frage:** Ein privates Spital in Oberösterreich wird nach dem Tod der Inhaberin weitergeführt. Ihre Tochter steht in Berufsausbildung
und feiert heute den 32. Geburtstag. Kann das Fortbetriebsrecht noch verlängert werden?
    **Antwort:** Nein. Die Verlängerung reicht höchstens bis zum vollendeten 32. Lebensjahr, und das ist mit dem Geburtstag erreicht. -/
theorem verlaengerung_am_geburtstag :
    Betrieb.verlaengerungMoeglich ⟨1995, 5, 10⟩ ⟨2027, 5, 10⟩ true true = .nein := by decide +kernel

/-- **Frage:** Sie sind in einem privaten Spital in Oberösterreich und brauchen keine Spitalspflege mehr. Verpflichtet das
Spitalsgesetz dieses Spital, Sie zu entlassen?
    **Antwort:** Offen. Die Regel, nicht mehr Pflegebedürftige ohne Verzug zu entlassen, gilt für private Spitäler nicht; ob sich aus
anderem Recht etwas ergibt, sagt das Modell nicht. -/
theorem privat_entlassung_offen : Patient.entlassungPrivat ⟨2026, 3, 9⟩ .nein false = .offen := by decide +kernel

end AustrianLawLean.Fragen.KrankenanstaltenOoe

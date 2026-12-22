import AustrianLawLean.VOG.Anspruch
import AustrianLawLean.VOG.Leistungen
import AustrianLawLean.VOG.Ausschluss
import AustrianLawLean.VOG.Antrag

/-!
# Fragen: Verbrechensopfer

Beispielfragen an die Module von AP 76. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verbrechensopfer

/-! ## Wer Hilfe bekommt -/

open VOG.Anspruch in
/-- **Frage:** Ein Unbekannter hat mir im Gedränge einen Faustschlag ins Gesicht gegeben, die Prellung
    war nach vier Tagen weg. Ist das schon eine Tat, für die ich Hilfe nach dem Verbrechensopfergesetz
    bekommen kann?
    **Antwort:** Ja, dem Grunde nach schon: Eine vorsätzliche Körperverletzung nach § 83 StGB ist mit bis
    zu einem Jahr Freiheitsstrafe bedroht, und das ist „mehr als sechsmonatig“ im Sinn des § 1 Abs 1 Z 1
    VOG. Dass der Täter unbekannt ist, schadet nach § 1 Abs 2 Z 3 nicht. Welche Leistungen es gibt, ist
    eine eigene Frage (die Pauschale für Schmerzengeld etwa nur bei schwerer Körperverletzung). -/
theorem faustschlag_ist_vog_tat :
    (handlungKv faustschlag).istVogTat = true := by
  decide

open VOG.Anspruch in
/-- **Frage:** Ein Radfahrer hat mich aus Unachtsamkeit angefahren, ich war 20 Tage im Krankenstand. Kann ich
    Hilfe nach dem Verbrechensopfergesetz beantragen?
    **Antwort:** Nein, nach § 1 Abs 1 Z 1 VOG muss die Handlung rechtswidrig und vorsätzlich sein und mit mehr
    als sechs Monaten Freiheitsstrafe bedroht; die leicht fahrlässige Körperverletzung nach § 88 StGB ist
    nur mit bis zu drei Monaten bedroht und überdies nicht vorsätzlich. Für den Schaden bleibt der
    Schadenersatz gegen den Radfahrer und seine Versicherung. -/
theorem fahrlaessig_angefahren :
    (handlungKv unfallKv).istVogTat = false := by
  decide

/-! ## Pauschalentschädigung für Schmerzengeld -/

open VOG.Anspruch VOG.Leistungen in
/-- **Frage:** Ich wurde vorsätzlich niedergeschlagen, Kieferbruch, 40 Tage Heilungsdauer, die
    Beschwerden dauerten länger als drei Monate. Was bekomme ich als Pauschalentschädigung für
    Schmerzengeld?
    **Antwort:** Ja, es gibt eine einmalige Pauschale von 4 000 Euro: Der Kieferbruch ist eine schwere
    Körperverletzung (mehr als 24 Tage, § 84 Abs 1 StGB), und die Gesundheitsschädigung dauerte länger als
    drei Monate (§ 6a Abs 1 VOG). Bei kürzerer Dauer wären es 2 000 Euro. -/
theorem pauschale_kieferbruch :
    pauschaleCent schwereKv true false 0 = some 400000 ∧
    pauschaleCent schwereKv false false 0 = some 200000 := by
  decide

open VOG.Anspruch VOG.Leistungen in
/-- **Frage:** Der Täter wurde verurteilt und hat mir schon 1 500 Euro Schmerzengeld bezahlt. Bekomme ich vom
    Bund trotzdem die volle Pauschale von 4 000 Euro dazu?
    **Antwort:** Nein, der Verwaltungsgerichtshof rechnet bereits vom Täter erhaltenes Schmerzengeld auf
    die Pauschale an (VwGH 2011/11/0102): Im Modell zahlt der Bund 2 500 Euro, und diese Summe geht nach
    § 12 VOG als Forderung gegen den Täter auf den Bund über. -/
theorem taeter_hat_schon_gezahlt :
    bundLeistungCent betrag4000 150000 = 250000 ∧ uebergangCent 250000 250000 = 250000 := by
  decide

/-! ## Ausschluss und Frist -/

open VOG.Ausschluss VOG.Leistungen in
/-- **Frage:** Ich habe mich bei einer Rauferei vor dem Lokal beteiligt und dabei einen Kieferbruch
    abbekommen. Kann ich trotzdem Hilfe nach dem Verbrechensopfergesetz bekommen?
    **Antwort:** Nein, wer an einem Raufhandel teilgenommen und dabei die Körperverletzung erlitten hat, ist
    nach § 8 Abs 1 Z 3 VOG von allen Hilfeleistungen ausgeschlossen, auch von der Heilfürsorge und der
    Pauschalentschädigung, gleich wie die grobe Fahrlässigkeit ausfällt (die Frage lässt sie offen). -/
theorem rauferei_ausgeschlossen :
    opferAusgeschlossenW { raufhandel := true } .heilfuersorge = .ja ∧
    opferAusgeschlossenW { raufhandel := true } .pauschalentschaedigung = .ja := by
  decide

open VOG.Antrag VOG.Leistungen in
/-- **Frage:** Die Tat war vor vier Jahren (im Monat 0), die Voraussetzungen für den Ersatz des Verdienstentganges lagen
    seit dem Monat 2 vor, aber ich habe den Antrag erst im Monat 48 gestellt. Bekomme ich den Verdienstentgang
    rückwirkend?
    **Antwort:** Nein, nur ab dem Monat nach dem Antrag, im Modell ab Monat 49: Die Dreijahresfrist des § 10
    Abs 1 VOG war versäumt, deshalb gibt es keine Leistung für die Zeit davor. Für die Pauschalentschädigung sagt
    das Gesetz bei verspätetem Antrag nichts, das Modell lässt sie offen.
    **Annahme:** Die Tat war ab dem 1. Jänner 2020 (§ 16 Abs 22 VOG; für frühere Taten entscheidet das
    Modell nicht). -/
theorem antrag_nach_vier_jahren :
    beginn { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 48,
             monatVoraussetzungen := 2, kostenNach4Abs5 := false, tattag := ⟨2022, 12, 1⟩ } = .abMonat 49 ∧
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 48,
             monatVoraussetzungen := 2, kostenNach4Abs5 := false, tattag := ⟨2022, 12, 1⟩ } = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.Verbrechensopfer

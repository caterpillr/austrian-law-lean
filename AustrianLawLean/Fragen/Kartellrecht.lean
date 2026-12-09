import AustrianLawLean.KartG.Kartellverbot
import AustrianLawLean.KartG.Anmeldeschwellen
import AustrianLawLean.KartG.Pruefverfahren
import AustrianLawLean.KartG.Geldbusse
import AustrianLawLean.WettbG.Kronzeuge

/-!
# Fragen: Kartellrecht

Beispielfragen an die Module von AP 143 (Kartellverbot, Zusammenschlusskontrolle, Geldbußen, Kronzeugenregelung). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und
Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kartellrecht

/-! ## Kartellverbot -/

open KartG.Kartellverbot in
/-- **Frage:** Zwei Bäckereien in einer Kleinstadt (zusammen nur 9 % Marktanteil) vereinbaren einen einheitlichen Brotpreis. Ist das ein erlaubtes Bagatellkartell? Und wenn sie nur gemeinsam Mehl einkaufen?
    **Antwort:** Nein, beim Brotpreis nicht: Wer die Verkaufspreise festsetzt, kann nie ein Bagatellkartell sein, auch bei geringem Marktanteil (§ 2 Abs 2 Z 1 KartG), und eine solche Vereinbarung ist verboten und nichtig, sofern keine Freistellung nach § 2 Abs 1 KartG vorliegt (alle vier Voraussetzungen; im Beispiel nicht) (§ 1 Abs 1 und 3 KartG).
    Ja, beim gemeinsamen Einkauf, wenn er den Wettbewerb beschränkt und sie zusammen höchstens 10 % Marktanteil haben: Dann ist er vom Verbot ausgenommen (Modell: Beschränkung des Wettbewerbs und Marktanteile gegeben, Spürbarkeit eine Eingabe). -/
theorem frage_baeckerei_bagatell :
    beurteile { form := .vereinbarung, beschraenkung := true, beziehung := .horizontal, anteile := [40, 50],
                kern := { verkaufspreise := true }, freistellung := freistellungKeine } = .verboten ∧
    nichtig { form := .vereinbarung, beschraenkung := true, beziehung := .horizontal, anteile := [40, 50],
              kern := { verkaufspreise := true }, freistellung := freistellungKeine } = true ∧
    beurteile { form := .vereinbarung, beschraenkung := true, beziehung := .horizontal, anteile := [40, 50],
                freistellung := freistellungKeine } = .ausgenommen := by
  decide

/-! ## Zusammenschlusskontrolle -/

open KartG.Anmeldeschwellen in
/-- **Frage:** Mein Unternehmen (280 Millionen Euro Umsatz weltweit, 40 Millionen Euro im Inland) kauft ein Unternehmen mit 25 Millionen Euro Umsatz weltweit und 5 Millionen Euro im Inland. Müssen wir den
    Zusammenschluss anmelden? Und wenn das gekaufte Unternehmen 31 Millionen Euro weltweit umsetzt?
    **Antwort:** Nein, nicht beim Kauf des Unternehmens mit 25 Millionen: Die Schwellen des § 9 Abs 1 KartG sind zwar erreicht (305 Millionen weltweit, 45 Millionen im Inland), aber es gilt die Ausnahme des Abs 2: Nur ein
    Unternehmen hat im Inland mehr als 5 Millionen Euro, und das andere hat weltweit nicht mehr als 30 Millionen (Anmeldung nach Abs 4 braucht eine Gegenleistung über 200 Millionen Euro). Ja, wenn es 31 Millionen umsetzt: Dann gilt die
    Ausnahme nicht, und die Anmeldung bei der Bundeswettbewerbsbehörde ist nötig. -/
theorem frage_anmeldepflicht_schwelle :
    anmeldepflicht true .keiner [⟨millionen 280, millionen 40, .keine⟩, ⟨millionen 25, millionen 5, .keine⟩] (millionen 100) true = .keine ∧
    anmeldepflicht true .keiner [⟨millionen 280, millionen 40, .keine⟩, ⟨millionen 31, millionen 5, .keine⟩] (millionen 100) true = .umsatzschwellen := by
  decide

open KartG.Pruefverfahren in
/-- **Frage:** Wir haben einen Zusammenschluss am Dienstag, 5. Jänner 2027, angemeldet und die Gebühr von 6 000 Euro am selben Tag bezahlt. Dürfen wir ihn schon am Montag, 1. Februar 2027, durchführen?
    **Antwort:** Nein: Die Amtsparteien können vier Wochen lang die Prüfung beantragen, die Frist endet am Dienstag, 2. Februar 2027, und bis dahin gilt das Durchführungsverbot (§ 11 Abs 1, § 17 Abs 1 KartG; Fristen nach der
    ZPO gerechnet, Lesart). Ja, ab Mittwoch, 3. Februar 2027, wenn kein Prüfungsantrag gestellt wurde, oder schon früher, wenn die Amtsparteien auf den Antrag verzichten. -/
theorem frage_durchfuehrung_frist :
    pruefungsfristEnde ⟨AVG.Fristen.tagNr 2027 1 5, some (AVG.Fristen.tagNr 2027 1 5), none, false, none, none⟩ = some (AVG.Fristen.tagNr 2027 2 2) ∧
    durchfuehrung true ⟨AVG.Fristen.tagNr 2027 2 1, some (AVG.Fristen.tagNr 2027 2 2), false, false, none, false, false⟩ = .verboten ∧
    durchfuehrung true ⟨AVG.Fristen.tagNr 2027 2 3, some (AVG.Fristen.tagNr 2027 2 2), false, false, none, false, false⟩ = .frei ∧
    durchfuehrung true ⟨AVG.Fristen.tagNr 2027 2 1, some (AVG.Fristen.tagNr 2027 2 2), true, false, none, false, false⟩ = .frei := by
  decide

/-! ## Geldbußen -/

open KartG.Geldbusse in
/-- **Frage:** Ein Konzern hat im Vorjahr 50 Millionen Euro Gesamtumsatz gemacht und sich vorsätzlich an einem Preiskartell beteiligt. Kann das Kartellgericht eine Geldbuße von 6 Millionen Euro verhängen? Und für falsche Angaben in einer
    Zusammenschlussanmeldung eine von 600 000 Euro?
    **Antwort:** Nein, höchstens 5 Millionen Euro: Der Rahmen für das Kartellverbot sind 10 % des im vorausgegangenen Geschäftsjahr erzielten Gesamtumsatzes (§ 29 Abs 1 Z 1 KartG). Nein auch bei der falschen Angabe in der
    Anmeldung: Dort ist der Rahmen nur 1 %, also höchstens 500 000 Euro (§ 29 Abs 1 Z 2 lit b KartG). -/
theorem frage_geldbusse_rahmen :
    pruefe .kartellverbot .vorsatz 5000000000 600000000 = .ueberHoechstbetrag ∧
    pruefe .kartellverbot .vorsatz 5000000000 500000000 = .imRahmen ∧
    pruefe .unrichtigeAnmeldung .vorsatz 5000000000 60000000 = .ueberHoechstbetrag ∧
    pruefe .unrichtigeAnmeldung .vorsatz 5000000000 50000000 = .imRahmen := by
  decide

/-! ## Kronzeuge -/

open WettbG.Kronzeuge in
/-- **Frage:** Ich war an einem Preiskartell beteiligt, melde mich als Erster bei der Bundeswettbewerbsbehörde, arbeite voll mit und habe niemanden zur Teilnahme gezwungen. Bekomme ich dann sicher keine Geldbuße? Und wenn ich
    der Zweite bin und wichtige neue Beweise bringe?
    **Antwort:** Nein, nicht sicher: Die Behörde „kann“ davon Abstand nehmen, die Verhängung einer Geldbuße zu beantragen; das steht in ihrem Ermessen, der Erlass ist nur möglich (§ 11b Abs 1 WettbG). Ja, als Zweiter kommt höchstens
    eine geminderte Geldbuße in Betracht, und nur bei erheblichem Mehrwert der Beweise (§ 11b Abs 2 WettbG). -/
theorem frage_kronzeuge_erster_zweiter :
    bonus ⟨true, true, .litA, true, false⟩ = .erlassMoeglich ∧
    bonus ⟨true, true, .keine, true, true⟩ = .ermaessigungMoeglich ∧
    bonus ⟨true, true, .keine, true, false⟩ = .keiner := by
  decide

end AustrianLawLean.Fragen.Kartellrecht

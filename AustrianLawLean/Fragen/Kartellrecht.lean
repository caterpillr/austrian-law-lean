import AustrianLawLean.KartG.Kartellverbot
import AustrianLawLean.KartG.Anmeldeschwellen
import AustrianLawLean.KartG.Pruefverfahren
import AustrianLawLean.KartG.Geldbusse
import AustrianLawLean.KartG.Geltung
import AustrianLawLean.KartG.NachDemZusammenschluss
import AustrianLawLean.KartG.Abstellung
import AustrianLawLean.KartG.GeldbusseSchuldner
import AustrianLawLean.KartG.Vollstreckung
import AustrianLawLean.KartG.Amtshilfe
import AustrianLawLean.KartG.AntragUndVeroeffentlichung
import AustrianLawLean.WettbG.Kronzeuge

/-!
# Fragen: Kartellrecht

Beispielfragen an die Module von AP 143 (Kartellverbot, Zusammenschlusskontrolle, Geldbußen, Kronzeugenregelung) und zu §§ 3 bis 37 KartG (Geltung, Abstellung, Haftung, Vollstreckung, Anträge). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und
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

/-! ## Geltung, Abstellung, Anträge -/

open KartG.Geltung ZPO.Prozessfaehigkeit in
/-- **Frage:** Zwei ausländische Hersteller, bei denen Sie einkaufen, sprechen sich im Ausland über ihre Preise in Österreich ab. Gilt das österreichische Kartellgesetz?
    **Antwort:** Ja. Es zählt, ob sich die Absprache auf den österreichischen Markt auswirkt, nicht wo sie getroffen wurde. Wirkt sie sich nur im Ausland aus, gilt das Gesetz nicht. (§ 24 Abs 2 KartG) -/
theorem frage_kartell_im_ausland :
    anwendbar .ja .keine = .besteht ∧ anwendbar .nein .keine = .ausgeschlossen := by
  decide

open KartG.AntragUndVeroeffentlichung KartG.Abstellung ZPO.UebergangRegel ZPO.Prozessfaehigkeit in
/-- **Frage:** Ein Preiskartell schadet Ihrem Betrieb. Können Sie selbst beim Kartellgericht beantragen, dass es abgestellt und bestraft wird?
    **Antwort:** Zum Teil. Dass es abgestellt wird, können Sie beantragen, wenn Sie als Unternehmer ein rechtliches oder wirtschaftliches Interesse daran haben und das Kartell noch läuft. Eine Geldbuße können nur die Bundeswettbewerbsbehörde und der Bundeskartellanwalt beantragen. (§§ 26, 36 KartG) -/
theorem frage_kartell_selbst_beantragen :
    (Antragsteller.unternehmer .ja).antragsrecht .sonstiger (kt 2026 12 25) = some .besteht ∧ Stand.andauernd.abstellen .kartell = .besteht ∧ Stand.beendet.abstellen .kartell = .ausgeschlossen ∧
    (Antragsteller.unternehmer .ja).antragsrecht .geldbusse (kt 2026 12 25) = some .ausgeschlossen ∧ Antragsteller.bundeswettbewerbsbehoerde.antragsrecht .geldbusse (kt 2026 12 25) = some .besteht ∧ (Antragsteller.bundeskartellanwalt false).antragsrecht .geldbusse (kt 2026 12 25) = some .besteht := by
  decide

open KartG.Abstellung KartG.AntragUndVeroeffentlichung ZPO.UebergangRegel in
/-- **Frage:** Ein Kartell ist schon beendet, und Sie wollen Schadenersatz. Können Sie das Kartell vorher vom Kartellgericht feststellen lassen?
    **Antwort:** Zum Teil. Als Unternehmer können Sie es beantragen; der Wunsch nach Schadenersatz genügt dafür als Interesse. Als Privatperson können Sie den Antrag nicht stellen. Hat das Kartellgericht das Kartell schon abgestellt, festgestellt oder mit einer Geldbuße belegt oder läuft ein solches Verfahren, brauchen Sie ein anderes berechtigtes Interesse. (§ 28 Abs 1 und 1a, § 36 Abs 4 KartG) -/
theorem frage_kartell_feststellen_schadenersatz :
    (Antragsteller.unternehmer .ja).antragsrecht .sonstiger (kt 2026 12 25) = some .besteht ∧ Antragsteller.anderer.antragsrecht .sonstiger (kt 2026 12 25) = some .nichtGeregelt ∧
    feststellung .ja (.schadenersatz false) (kt 2026 12 25) = some .besteht ∧ feststellung .ja (.schadenersatz true) (kt 2026 12 25) = some .nichtGeregelt ∧ feststellung .ja (.anderes .ja) (kt 2026 12 25) = some .besteht := by
  decide

open KartG.Abstellung in
/-- **Frage:** Sie haben sich bei der Wettbewerbsbehörde über den Missbrauch eines marktbeherrschenden Lieferanten beschwert, der Sie unmittelbar trifft. Darf er Sie deshalb nicht mehr beliefern?
    **Antwort:** Nein, solange Sie zu angemessenen Bedingungen einkaufen wollen. Stellt er die Lieferung aus einem anderen Grund ein, schützt Sie diese Regel nicht. (§ 6 KartG) -/
theorem frage_lieferstopp_nach_beschwerde :
    vergeltung .ja .ja .ja = .ausgeschlossen ∧ vergeltung .nein .ja .ja = .nichtGeregelt := by
  decide

/-! ## Wer zahlt -/

open KartG.GeldbusseSchuldner ZPO.UebergangRegel in
/-- **Frage:** Sie haben 2025 ein Unternehmen übernommen und führen es als Rechtsnachfolger weiter. Es war 2023 an einem Kartell beteiligt. Kann die Geldbuße Sie treffen?
    **Antwort:** Ja. Für Verstöße ab 10. September 2021 haftet auch der Rechtsnachfolger. Bei einem älteren Verstoß ist das offen. (§ 29 Abs 3 KartG) -/
theorem frage_geldbusse_nachfolger :
    Beziehung.rechtlicherNachfolger.haftet .kartellverbot (kt 2023 5 15) = some .besteht ∧ Beziehung.rechtlicherNachfolger.haftet .kartellverbot (kt 2021 9 10) = some .besteht ∧ Beziehung.rechtlicherNachfolger.haftet .kartellverbot (kt 2021 9 9) = some .offen := by
  decide

open KartG.GeldbusseSchuldner ZPO.UebergangRegel in
/-- **Frage:** Ihr Branchenverband kann eine Geldbuße wegen eines Verstoßes gegen das EU-Kartellrecht aus dem Jahr 2025 nicht zahlen, die nach den Umsätzen der Mitglieder bemessen ist. Ihr Betrieb mit 10 Millionen Euro Umsatz war beim Verstoß im Vorstand vertreten. Müssen Sie einspringen?
    **Antwort:** Ja, wenn die Beiträge der Mitglieder nicht reichen und eine Amtspartei es beantragt. Sie zahlen höchstens 10 % Ihres Umsatzes, also 1 Million Euro. Ausgenommen sind Sie, wenn Sie den Beschluss des Verbands nicht umgesetzt haben und außerdem nichts davon wussten oder sich vor dem Verfahren aktiv distanziert haben. (§ 31 KartG) -/
theorem frage_geldbusse_verband :
    Stufe.beitraegeReichenNicht.folge ⟨1000000000, true, true, true⟩ (kt 2025 3 3) true true = .zahlungspflicht ∧ Stufe.beitraegeReichenNicht.folge ⟨1000000000, true, true, true⟩ (kt 2025 3 3) true false = .nichts ∧
    (⟨1000000000, true, true, true⟩ : Mitglied).hoechstensCent 900000000 = 100000000 ∧ ausgenommen .ja .ja .nein = .ja ∧ ausgenommen .ja .nein .ja = .ja ∧ ausgenommen .nein .ja .ja = .nein := by
  decide

open KartG.Vollstreckung KartG.Geldbusse ZPO.UebergangRegel ZPO.Prozessfaehigkeit in
/-- **Frage:** Das Kartellgericht hat Ihrem Unternehmen aufgetragen, einen Vertrag zu ändern. Sie tun das erst 30 Tage zu spät. Müssen Sie Zwangsgeld zahlen?
    **Antwort:** Zum Teil: Hat das Gericht auf Antrag einer Amtspartei ein Zwangsgeld festgesetzt, während Sie noch säumig waren, müssen Sie damit rechnen. Bei 73 Millionen Euro Jahresumsatz sind es höchstens 10 000 Euro am Tag, zusammen 300 000 Euro. Weil Sie den Auftrag inzwischen erfüllt haben, kann das Gericht am Ende weniger festsetzen, sogar null. War noch kein Zwangsgeld festgesetzt, gibt es nach der Erfüllung nichts mehr zu erzwingen. (§ 35 KartG) -/
theorem frage_zwangsgeld_verspaetet :
    Pflicht.abstellung.zwangsgeld (kt 2026 12 25) true .nein = some .besteht ∧ Pflicht.abstellung.zwangsgeld (kt 2026 12 25) true .ja = some .nichtGeregelt ∧ Pflicht.abstellung.zwangsgeld (kt 2026 12 25) false .nein = some .nichtGeregelt ∧ zwangsgeldProTagCent 7300000000 365 = 1000000 ∧ zwangsgeldHoechstCent 7300000000 365 30 = 30000000 ∧ endgueltigMoeglich 30000000 true 0 = .besteht := by
  decide

open KartG.Amtshilfe Grundlagen.Fristende ZPO.UebergangRegel in
/-- **Frage:** Eine ausländische Wettbewerbsbehörde lässt eine Geldbuße bei Ihnen in Österreich eintreiben. Sie halten die Geldbuße für falsch. Können Sie das hier einwenden?
    **Antwort:** Nein, das müssen Sie in dem anderen Staat vorbringen. Tun Sie das, können Sie hier beantragen, dass die Eintreibung aufgeschoben wird. Hier können Sie außerdem einwenden, dass im Ersuchen etwas fehlt oder dass die Eintreibung offensichtlich der öffentlichen Ordnung widerspricht. Dafür haben Sie acht Wochen ab Zustellung der Exekutionsbewilligung: Kam sie am 2. März 2026, ist der 27. April 2026 der letzte Tag. Bei Gründen, die erst später entstanden sind, beginnt die Frist später. (§ 35d Abs 4, 6 und 7 KartG, § 418 EO) -/
theorem frage_auslaendische_geldbusse :
    Einwand.entscheidungNichtVollstreckbar.inOesterreich = false ∧ Einwand.titelRechtswidrig.inOesterreich = false ∧ Einwand.mangelDesErsuchens.inOesterreich = true ∧
    EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 27) .schonBekannt = some .nichtGeregelt ∧ EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 28) .schonBekannt = some .ausgeschlossen ∧
    EO.Versagung418.rechtzeitig418 kalender2026 (kt 2026 3 2) (kt 2026 4 28) (.entstanden (kt 2026 3 10) (kt 2026 3 10)) = some .nichtGeregelt ∧ Lage.einwendungErhoben.exekution true true = .aufschubMoeglich ∧
    (Ersuchen.einbringung true).schritt true [] true .nein false = some .ablehnen ∧ (Ersuchen.einbringung true).schritt true (Ersuchen.einbringung true).erforderlich false .ja true = some .ablehnen := by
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

import AustrianLawLean.WKlG.Bebauung
import AustrianLawLean.WKlG.Verfahren

/-!
# Fragen: Kleingarten in Wien

Beispielfragen an die Module zum Wiener Kleingartengesetz 1996 (`WKlG/Bebauung.lean`, `WKlG/Verfahren.lean`). Die
Antworten gelten im Modell (siehe Dateikopf der Module) und nur für die modellierten Grenzen; ob das Äußere den Charakter des
Gebiets wahrt (§ 15 Abs 1), entscheidet das Modell nicht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kleingarten

/-! ## Kleingarten in Wien -/

open WKlG.Bebauung in
/-- **Frage:** Mein Kleingarten im Wiener „Kleingartengebiet“ hat 120 m², der Bebauungsplan beschränkt die bebaute Fläche nicht. Darf das Kleingartenhaus 35 m² bebaute Fläche haben?
    **Antwort:** Nein. Die bebaute Fläche darf 25 vH der Gartenfläche nicht überschreiten (§ 12 Abs 1 Satz 2 Wiener Kleingartengesetz 1996), das sind hier 30 m². Die vollen 35 m² sind erst ab 140 m² Garten möglich. Nebengebäude zählen mit (§ 12 Abs 3). -/
theorem frage_viertel :
    flaecheEingehalten ⟨.kleingartengebiet, quadratmeter 120, 1000, none⟩ (quadratmeter 35) = false ∧
    flaecheEingehalten ⟨.kleingartengebiet, quadratmeter 120, 1000, none⟩ (quadratmeter 30) = true ∧
    zulaessigeFlaeche ⟨.kleingartengebiet, quadratmeter 140, 1000, none⟩ = quadratmeter 35 := by decide

open WKlG.Bebauung in
/-- **Frage:** Der Balkon meines Kleingartenhauses soll 1,30 m auskragen und 4 m lang sein. Zählt er zur bebauten Fläche?
    **Antwort:** Ja, aber nur der Teil über 1,20 m: 10 cm mal 4 m, also 0,4 m² (§ 12 Abs 5: „im Ausmaß der Überschreitung“). Bei 1,20 m Ausladung zählt er gar nicht. Annahme (Lesart): Das Ausmaß ist die überschießende Ausladung mal der Länge. Nach der Gegenlesart zählte der ganze Balkon (`frage_balkon_lesart`). -/
theorem frage_balkon :
    Bauteil.zugerechnet ⟨.balkon, 130, 400⟩ = 4000 ∧ Bauteil.zugerechnet ⟨.balkon, 120, 400⟩ = 0 := by decide

open WKlG.Bebauung in
/-- **Frage:** Kann ich mich darauf verlassen, dass von diesem Balkon (1,30 m, 4 m lang) nur 0,4 m² zählen?
    **Antwort:** Offen. Nach der einen Lesart von „im Ausmaß der Überschreitung“ (§ 12 Abs 5) zählt nur der Streifen über 1,20 m
    (0,4 m²), nach der anderen der ganze Balkon (5,2 m²). Der Wortlaut entscheidet das nicht ausdrücklich (Issue #1058). Die übrige Grenzprüfung des Modells
    (`maengel`) rechnet mit der ersten Lesart. -/
theorem frage_balkon_lesart :
    Bauteil.zugerechnetNach .streifen ⟨.balkon, 130, 400⟩ = 4000 ∧
    Bauteil.zugerechnetNach .ganzerBauteil ⟨.balkon, 130, 400⟩ = 52000 := by decide

open WKlG.Bebauung WKlG.Verfahren in
/-- **Frage:** Ich stelle in meinen Kleingarten einen Holzschuppen ohne Aufenthaltsraum, 3 m mal 3,60 m (10,80 m²), 2,50 m hoch. Er braucht keine Baubewilligung. Ist er deshalb erlaubt?
    **Antwort:** Nein. Ein Gebäude ohne Aufenthaltsraum darf im Kleingarten nur ein Nebengebäude mit höchstens 5 m² sein (§ 2 Abs 9, § 7 Abs 1); so misst der VwGH einen Holzanbau mit 10,87 m² (4. 3. 2008, 2005/05/0316, dort nicht als Schuppen, sondern als Anbau an ein Kleingartenhaus; die Übertragung auf den freistehenden Schuppen ist Lesart). Dass der Schuppen keine Bewilligung braucht, ist eine Lesart des Modells (§ 8 Abs 1 Satz 2: „Alle anderen Bauführungen“); erlaubt macht ihn das nicht. Mit 5 m² und höchstens 3 m Höhe wäre er ein Nebengebäude (in die bebaute Fläche eingerechnet), als fensterlose, freistehende, nicht unterkellerte Hütte bis 2,20 m sogar frei von der Flächenrechnung (§ 12 Abs 4). -/
theorem frage_schuppen :
    verfahren .kleingartengebiet (.gebaeude ⟨false, false, 108000, 250, 27000⟩) = .wederBewilligungNochAnzeige ∧
    art .kleingartengebiet ⟨false, false, 108000, 250, 27000⟩ = .keineZulaessigeArt ∧
    art .kleingartengebiet ⟨false, false, quadratmeter 5, 250, 12500⟩ = .nebengebaeude := by decide

open WKlG.Bebauung in
/-- **Frage:** Mein Kleingarten ist 9,50 m breit. Darf das Kleingartenhaus 1,50 m von der Nachbargrenze entfernt stehen, ohne dass der Nachbar zustimmt? Und wenn der Garten 10 m breit wäre?
    **Antwort:** Ja bei 9,50 m, nein bei 10 m. Unter 10 m Breite genügt 1 m Abstand (oder angebaut), ab 10 m braucht das Haus 2 m oder muss angebaut werden (§ 14 Abs 3). -/
theorem frage_abstand :
    abstandZulaessig 950 150 = true ∧ abstandZulaessig 1000 150 = false := by decide

open WKlG.Bebauung in
/-- **Frage:** Darf ich in meinen Kleingarten ein Schwimmbecken mit 30 m² Wasserfläche bauen?
    **Antwort:** Nein. Wasserbecken sind bis zu einer Gesamtfläche von 25 m² je Kleingarten erlaubt (§ 16 Abs 2 Satz 2). -/
theorem frage_pool :
    nebenflaechenEingehalten (quadratmeter 35) 0 0 (quadratmeter 30) = false ∧
    nebenflaechenEingehalten (quadratmeter 35) 0 0 (quadratmeter 25) = true := by decide

open WKlG.Verfahren in
/-- **Frage:** Ich habe die vollständigen Unterlagen für mein Kleingartenhaus am 15. März 2027 vorgelegt und am 1. April 2027 mit dem Bau begonnen. Niemand hat Einwendungen erhoben, die Behörde hat nicht untersagt. Gilt das Haus am 1. Juli 2027 schon als bewilligt?
    **Antwort:** Nein, erst ab 2. Juli 2027. Die Nachbarn können bis drei Monate nach dem Baubeginn Einwendungen erheben, also bis 1. Juli 2027 (§ 8 Abs 8); erst danach gilt der Bau als bewilligt (§ 8 Abs 10). Annahmen: bewilligter Kleingarten, Zustimmung des Grundeigentümers liegt vor; der 1. Juli 2027 ist ein Werktag, das Fristende rückt nicht. -/
theorem frage_bewilligt_ab :
    ausgang mustereinreichung ⟨2027, 7, 1⟩ = .schwebend ∧
    ausgang mustereinreichung ⟨2027, 7, 2⟩ = .giltAlsBewilligt := by decide +kernel

open WKlG.Verfahren in
/-- **Frage:** Ich habe die vollständigen Unterlagen am 19. März 2027 vorgelegt. Kann mir die Behörde den Untersagungsbescheid noch am Montag, dem 21. Juni 2027, zustellen?
    **Antwort:** Ja. Die drei Monate des § 8 Abs 6 enden kalendarisch am Samstag, dem 19. Juni 2027, und rücken auf den nächsten Werktag (§ 33 Abs 2 AVG; VwGH 28. 3. 2019, Ra 2018/14/0286: auch für Fristen der
    Behörde; Art 5 EuFrÜb gibt hier dasselbe). Am 22. Juni ist die Zustellung verspätet. -/
theorem frage_untersagung_samstag :
    untersagungRechtzeitigW ⟨2027, 3, 19⟩ ⟨2027, 6, 21⟩ = some .ja ∧
    untersagungRechtzeitigW ⟨2027, 3, 19⟩ ⟨2027, 6, 22⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Kleingarten

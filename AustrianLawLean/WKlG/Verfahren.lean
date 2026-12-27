import AustrianLawLean.WKlG.Bebauung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Kleingartengesetz 1996: Baubewilligung durch Vorlage, Untersagung, Einwendungen, Fristen (§§ 4, 7, 8, 11)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Wiener Kleingartengesetz 1996 (WKlG 1996), LGBl. für Wien
Nr. 57/1996, Gesetzesnummer `20000061`: § 4 (`LWI40013150`, Fassung ab 22. 12. 2018), § 7 (`LWI40001404`, ab 1. 1. 2014),
§ 8 (`LWI40016493`, ab 14. 12. 2023), § 11 (`LWI40001408`, ab 1. 1. 2014).

**Geltungsbeginn:** Die Fristen und der Ausgang gelten für Einreichungen (vollständige Vorlage) ab dem 14. Dezember 2023; davor nicht modelliert.

Zitate:
* **§ 4 Abs 3:** „Der Beschluß über die Zulässigkeit einer vorübergehenden kleingärtnerischen Nutzung tritt nach zehn
  Jahren außer Kraft. Eine Verlängerung ist zulässig; Abs. 1 und 2 gelten sinngemäß.“
* **§ 7 Abs 3 (Satz 3 und 4):** „Die Bewilligung erlischt 10 Jahre nach ihrer Erteilung. Fallen die für die Erteilung der
  Bewilligung maßgeblichen persönlichen Verhältnisse vor Ablauf der 10 Jahre weg, ist die Bewilligung zu widerrufen.“
* **§ 8 Abs 1:** „Im „Grünland - Erholungsgebiet - Kleingartengebiet“ und „Grünland - Erholungsgebiet - Kleingartengebiet
  für ganzjähriges Wohnen“ sowie auf vorübergehend kleingärtnerisch genutzten Flächen ist für Neu-, Zu- und Umbauten von
  Kleingartenhäusern und Kleingartenwohnhäusern sowie für die Umwidmung eines Kleingartenhauses in ein Kleingartenwohnhaus
  nach Maßgabe der folgenden Bestimmungen eine Baubewilligung erforderlich. Alle anderen Bauführungen in Kleingärten und auf
  vorübergehend kleingärtnerisch genutzten Flächen bedürfen weder einer Baubewilligung noch einer Bauanzeige; das
  Erfordernis der Zustimmung des Grundeigentümers nach Maßgabe zivilrechtlicher Bestimmungen bleibt unberührt. Für die
  Errichtung von Gemeinschaftsanlagen gelten ausschließlich die Bestimmungen der Bauordnung für Wien.“
* **§ 8 Abs 2 Z 1a:** „Zustimmung des Eigentümers (aller Miteigentümer), wenn der Bauwerber nicht selbst Eigentümer oder
  nur Miteigentümer des Kleingartens ist;“
* **§ 8 Abs 4:** „Nach Vorlage der vollständigen Unterlagen darf nach Anzeige des Baubeginns (§ 124 Abs. 2 der Bauordnung
  für Wien) mit der Bauführung begonnen werden.“
* **§ 8 Abs 6:** „Ergibt die Prüfung der Angaben in den Bauplänen gemäß Abs. 3, dass die Bauführung unzulässig ist, hat die
  Behörde binnen drei Monaten ab tatsächlicher Vorlage der vollständigen Unterlagen die Bauführung mit schriftlichem
  Bescheid unter Anschluss der Baupläne zu untersagen. Wird die Bauführung untersagt, ist sie einzustellen.“
* **§ 8 Abs 8 (Satz 1 bis 3):** „Nachbarn (§ 134 Abs. 3 der Bauordnung für Wien) können ab Einreichung des Bauvorhabens bei
  der Behörde Akteneinsicht (§ 17 AVG) nehmen und bis längstens drei Monate nach dem Baubeginn (Abs. 4) Einwendungen im
  Sinne des § 134a der Bauordnung für Wien vorbringen und damit beantragen, dass die Baubewilligung versagt wird. Vom
  Zeitpunkt der Erhebung solcher Einwendungen an sind die Nachbarn Parteien. Eine spätere Erlangung der Parteistellung
  (§ 134 Abs. 4 der Bauordnung für Wien) ist ausgeschlossen.“
* **§ 8 Abs 10 und 11:** „(10) Erfolgt keine rechtskräftige Untersagung der Bauführung oder Versagung der Baubewilligung oder
  erlangen die Nachbarn keine Parteistellung gemäß Abs. 8, gilt das Bauvorhaben hinsichtlich der Angaben in den Bauplänen
  gemäß Abs. 3 als gemäß § 70 der Bauordnung für Wien bewilligt; § 70a Abs. 11 der Bauordnung für Wien gilt sinngemäß.
  Maßgebend für die Beurteilung des Bauvorhabens ist die Rechtslage im Zeitpunkt der Vorlage der vollständigen Unterlagen.
  (11) Liegt ein bewilligter Kleingarten nicht vor, sind die Abs. 1 bis 10 sinngemäß anzuwenden, wobei aber die Bewilligung
  nur als gemäß § 71 der Bauordnung für Wien erteilt gilt.“
* **§ 8 Abs 13:** „Die Einreichung von Unterlagen wird unwirksam, wenn binnen zwei Jahren ab vollständiger Vorlage bei der
  Behörde mit der Bauführung nicht begonnen oder der Bau nicht innerhalb zweier Jahre nach Baubeginn vollendet wird.“
* **§ 11 Abs 1 Satz 2:** „Vor Erstattung der Fertigstellungsanzeige darf das Kleingartenhaus oder das Kleingartenwohnhaus
  nicht benützt werden.“

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur "KlGG Wr 1996 §8" --gericht Vwgh --text`, 11. 12. 2026): 48 Rechtssätze. Übernommen:

* **VwGH 11. 5. 2010, 2009/05/0006** (`ECLI:AT:VWGH:2010:2009050006.X01`; gleichlautend VwGH 31. 3. 2008, 2005/05/0328,
  `ECLI:AT:VWGH:2008:2005050328.X02`): »Das Baubewilligungsverfahren nach § 8 Wr. KlGG ist dadurch gekennzeichnet, dass
  nach Vorlage der geforderten Unterlagen entweder die Ausführung gemäß § 8 Abs. 6 Wr. KlGG untersagt bzw. die Bewilligung
  bei Einschreiten von Nachbarn versagt (§ 8 Abs. 8 KlGG) wird oder das Vorhaben "als gemäß § 70 der Wr. BauO bewilligt"
  (§ 8 Abs. 10 Wr. KlGG) gilt. Ein über die Prüfung der Unterlagen hinausgehendes Beweisverfahren oder eine Verhandlung ist
  nicht vorgesehen.« Gestalt von `Ausgang` (drei Ausgänge, dazu `schwebend`, `unvollstaendig` und `unwirksam`).
* **VwGH 26. 2. 2009, 2006/05/0265** (`ECLI:AT:VWGH:2009:2006050265.X01`): Die Zustimmung des Grundeigentümers »muss zudem
  jedenfalls zu Beginn und am Ende des dreimonatigen Zeitraums nach § 8 Abs. 6 leg. cit. liquid sein, das heißt sie muss
  zu diesen Zeitpunkten unzweifelhaft vorliegen. Liegt die Zustimmung des Grundeigentümers oder eines
  Grundmiteigentümers im Zeitpunkt der Vorlage der Baupläne nicht vor oder ist sie bei Beendigung des dreimonatigen
  Zeitraums nicht mehr gegeben, erscheinen die vorgelegten Baupläne als nicht (mehr) vollständig.« Der Rechtssatz betrifft
  eine ältere Fassung (»Gemäß § 8 Abs. 2 Z. 1 Wr KlGG sind die der Behörde vorzulegenden Baupläne vom Grundeigentümer zu
  unterfertigen.«); die geltende Fassung verlangt die Zustimmung in Z 1a. Die Übertragung auf Z 1a ist **Analogie**. Satz:
  `zustimmung_am_fristende`.
* **VwGH 15. 3. 2011, 2008/05/0024** (`ECLI:AT:VWGH:2011:2008050024.X01`): »Auch bewilligungsfreie Bauführungen in
  Kleingärten sind nämlich, wenn sie nicht entsprechend dem Gesetz durchgeführt werden, unzulässig«; ebenso VwGH 13. 4. 2010,
  2008/05/0133 (`ECLI:AT:VWGH:2010:2008050133.X03`): »Auch bewilligungsfreie Bauführungen können das Größenausmaß des
  § 12 Abs. 1 Wr KlGG 1996 überschreiten und zu einem bauvorschriftswidrigen Zustand führen«, und VwGH 4. 3. 2008,
  2005/05/0316 (`ECLI:AT:VWGH:2008:2005050316.X01`, Holzanbau mit 10,87 m², als Nebengebäude geprüft; der Rechtssatz nennt Nebengebäude »auf Grund
  Nichtaufzählung in § 8 Wr KlGG nicht bewilligungspflichtig«). Satz: `bewilligungsfrei_aber_unzulaessig`.

## Befunde

* **Bauen vor der Entscheidung (`baubeginn_vor_fristende`):** Nach § 8 Abs 4 darf schon nach Vorlage der vollständigen
  Unterlagen und Anzeige des Baubeginns gebaut werden; die Behörde kann aber noch drei Monate lang untersagen, und die
  Nachbarn können bis drei Monate nach Baubeginn Einwendungen erheben. Wer am Tag der Vorlage beginnt, baut drei Monate
  auf Risiko.
* **Die Nachbarfrist endet nie vor der Untersagungsfrist (`einwendungsfrist_nicht_frueher`):** Weil der Baubeginn nicht vor
  der Vorlage liegen darf, endet die Frist für Einwendungen (drei Monate ab Baubeginn) für jedes gültige Datum ab 2000 nie
  vor der Frist der Behörde (drei Monate ab Vorlage). Die Bewilligung gilt also frühestens nach der Nachbarfrist als
  erteilt (`ausgang_grenzen`).
* **Bewilligungsfrei ist nicht zulässig (`bewilligungsfrei_aber_unzulaessig`, VwGH 2008/05/0024):** Ein Nebengebäude, das
  die Fläche überschreitet, braucht keine Bewilligung und ist doch unzulässig; ebenso, nach der Lesart in `verfahren`, ein
  Schuppen ohne Aufenthaltsraum mit 10,87 m² (Anwendung der Lesart auf VwGH 2005/05/0316, der einen Holzanbau dieser Größe
  als unzulässig beurteilt).
* **Zwei Jahre für den Beginn, zwei für die Vollendung (`einreichung_grenzen`):** Wer am 15. 3. 2027 vollständig vorlegt, muss
  spätestens am 15. 3. 2029 beginnen; ein Beginn am 16. 3. 2029 macht die Einreichung unwirksam (**Lesart** für „binnen zwei
  Jahren“: Ende am gleichnamigen Tag wie bei § 32 Abs 2 AVG).

## Fristende an freien Tagen

Die Fristen des § 8 Abs 6, 8 und 13 enden kalendarisch (drei Monate bzw. zwei Jahre, mit Klemmregel); fällt das Ende auf einen freien Tag, rückt es auf den nächsten Werktag.
* **Abs 6 und 8** sind Fristen in einem Verwaltungsverfahren: § 33 Abs 2 AVG verschiebt (VwGH 28. 3. 2019, Ra 2018/14/0286, Rn 19, gilt auch für die Frist der Behörde: »§ 33 Abs. 2 AVG sieht vor, dass sich der Ablauf einer Frist, die an einem Samstag, Sonntag oder Feiertag endet, bis zum Ende des nächsten Werktages verlängert. Mangels gegenteiliger gesetzlicher Anordnung, gilt diese Bestimmung auch für von der Behörde einzuhaltende Fristen«). Ist die Frist materiellrechtlich, gilt nach VwGH 95/18/0786 (`Grundlagen.Fristende`) statt § 33 Abs 2 AVG Art 5 EuFrÜb, der Samstag, Sonntag und Feiertag ebenso verschiebt.
* **Abs 13:** „mit der Bauführung nicht begonnen oder der Bau nicht … vollendet“: eine gesetzliche Frist im Verwaltungsrecht, vor deren Ablauf eine Handlung (Beginn, Vollendung) vorzunehmen ist; darauf passt Art 5 EuFrÜb (Art 1 Abs 1), und der Ablauf allein bewirkt nichts, wenn gehandelt wurde. Entschieden ist zu dieser Frist nichts.
Die zwei Regeln gehen am 24. Dezember (nur § 33 Abs 2 AVG rückt) und am Karfreitag (Art 5 offen) auseinander (`Grundlagen.Fristende.endeAvgOderArt5`): Dann ist der Ausgang `fristOffen` und die Rechtzeitigkeit `offen`.
**Stand der Suche (22./23. 12. 2026):** VwGH-Volltextsuchen ‚Untersagungsfrist‘ (92 Treffer, die zehn neuesten gelesen), ‚Untersagungsfrist Samstag‘ (2) und ‚§ 33 Abs 2 AVG Samstag‘ (158, nicht ausgewertet): keine Entscheidung zur Verschiebung der Fristen des § 8.

## Nicht modelliert

* Die Prüfung, ob die Bauführung „unzulässig“ ist, über `WKlG.Bebauung` hinaus; der Inhalt der Unterlagen (§ 8 Abs 2,
  2a, 3) außer der Zustimmung des Grundeigentümers; das elektronische Verfahren.
* Verlängerung des Beschlusses (§ 4 Abs 3 Satz 2), Dauer und Widerruf der Stellplatzbewilligung, Zustellung bei
  Unzustellbarkeit (§ 8 Abs 7) und Beginn der Nachbarfrist bei nachträglicher Bewilligung (§ 8 Abs 8 Satz 4 und 5) stehen in
  `AustrianLawLean.WKlG.Fristen`; § 8 Abs 10 Satz 2 ist die Bedingung am Tag der Vorlage, § 70a Abs 11 BO für Wien, §§ 9, 10
  sind nicht modelliert.
* Rechtskraft und Rechtsmittel (§ 21 Abs 2); der Ausgang nimmt eine rechtskräftige Untersagung oder Versagung als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 7, 8, 11 Wiener Kleingartengesetz 1996, VwGH 2009/05/0006, 2006/05/0265, 2008/05/0024 | `einwendungsfrist_nicht_frueher`, `bewilligungsfrei_aber_unzulaessig`, `ausgang_grenzen`, `untersagung_samstag`, `ausgang_samstag`, `ausgang_heiligabend`

namespace AustrianLawLean.WKlG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusMonate plusJahre toTag le lt)
open AustrianLawLean.WKlG.Bebauung (Gebiet Gebaeude Art art quadratmeter)

/-! ## Welche Bauführung eine Bewilligung braucht (§ 8 Abs 1) -/

/-- Die Art einer Bauführung im Sinn des § 8 Abs 1. -/
inductive Baufuehrung
  /-- Neu-, Zu- oder Umbau eines Gebäudes (welche Art es ist, sagt `Bebauung.art`). -/
  | gebaeude (x : Gebaeude)
  /-- Umwidmung eines Kleingartenhauses in ein Kleingartenwohnhaus. -/
  | umwidmungInWohnhaus
  /-- Errichtung einer Gemeinschaftsanlage. -/
  | gemeinschaftsanlage
  /-- Jede andere Bauführung (Terrasse, Einfriedung, Geländeveränderung, Wasserbecken …). -/
  | sonstige
  deriving Repr

/-- Was § 8 Abs 1 verlangt. -/
inductive Verfahren
  /-- Baubewilligung nach § 8 (Vorlage der Unterlagen, Abs 2 bis 13). -/
  | bewilligungNachAbs8
  /-- Weder Baubewilligung noch Bauanzeige (§ 8 Abs 1 Satz 2); die Bauführung muss trotzdem dem Gesetz entsprechen. -/
  | wederBewilligungNochAnzeige
  /-- Ausschließlich die Bauordnung für Wien (§ 8 Abs 1 Satz 3); nicht modelliert. -/
  | bauordnungFuerWien
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Bewilligung für Neu-, Zu- und Umbauten von Kleingartenhäusern und Kleingartenwohnhäusern und für die
    Umwidmung; Gemeinschaftsanlagen nach der Bauordnung; alles andere frei. **Lesart:** Ein Gebäude, das keine der Arten des
    § 7 Abs 1 ist (etwa ein Schuppen über 5 m² ohne Aufenthaltsraum oder ein Wohnhaus außerhalb der Widmung für ganzjähriges
    Wohnen), fällt unter „Alle anderen Bauführungen“ (Satz 2) und ist bewilligungsfrei, aber unzulässig (`Bebauung.art`).
    Ausdrücklich sagt der VwGH die Bewilligungsfreiheit nur für Nebengebäude (2005/05/0316). -/
def verfahren (g : Gebiet) : Baufuehrung → Verfahren
  | .gebaeude x =>
    match art g x with
    | .kleingartenhaus | .kleingartenwohnhaus => .bewilligungNachAbs8
    | .nebengebaeude | .keineZulaessigeArt => .wederBewilligungNochAnzeige
  | .umwidmungInWohnhaus => .bewilligungNachAbs8
  | .gemeinschaftsanlage => .bauordnungFuerWien
  | .sonstige => .wederBewilligungNochAnzeige

/-- **Rechtsprechungssatz (VwGH 15. 3. 2011, 2008/05/0024: »Auch bewilligungsfreie Bauführungen in Kleingärten sind nämlich,
    wenn sie nicht entsprechend dem Gesetz durchgeführt werden, unzulässig«):** Ein Nebengebäude von 5 m² neben dem
    Mustervorhaben (dessen bebaute Fläche schon 35 m² ist) braucht weder Bewilligung noch Bauanzeige und ist doch unzulässig,
    bei jeder Wertung der übrigen Anforderungen. Ebenso (Anwendung, mit der Lesart in `verfahren`) der Schuppen mit 10,87 m² ohne Aufenthaltsraum (Übertragung des Maßstabs von 2005/05/0316, Lesart). -/
theorem bewilligungsfrei_aber_unzulaessig (w : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    let neben : Gebaeude := ⟨false, false, quadratmeter 5, 250, 12500⟩
    let schuppen : Gebaeude := ⟨false, false, 108700, 250, 27000⟩
    verfahren .kleingartengebiet (.gebaeude neben) = .wederBewilligungNochAnzeige ∧
    Bebauung.zulaessigkeit Bebauung.mustergarten
      { Bebauung.mustervorhaben with nebengebaeude := neben :: Bebauung.mustervorhaben.nebengebaeude } w = .nein ∧
    verfahren .kleingartengebiet (.gebaeude schuppen) = .wederBewilligungNochAnzeige ∧
    Bebauung.zulaessigkeit Bebauung.mustergarten
      { Bebauung.mustervorhaben with nebengebaeude := [schuppen] } w = .nein := by
  refine ⟨by decide, ?_, by decide, ?_⟩
  · exact Bebauung.mangel_entscheidet _ _ w (by decide)
  · exact Bebauung.mangel_entscheidet _ _ w (by decide)

/-- Jeder Ausgang von `verfahren`. -/
theorem verfahren_ausgaenge :
    verfahren .kleingartengebiet (.gebaeude ⟨true, false, quadratmeter 30, 450, 120000⟩) = .bewilligungNachAbs8 ∧
    verfahren .ganzjaehrigesWohnen (.gebaeude ⟨true, true, quadratmeter 50, 550, 265000⟩) = .bewilligungNachAbs8 ∧
    verfahren .kleingartengebiet (.gebaeude ⟨false, false, quadratmeter 4, 250, 9000⟩) = .wederBewilligungNochAnzeige ∧
    verfahren .ganzjaehrigesWohnen .umwidmungInWohnhaus = .bewilligungNachAbs8 ∧
    verfahren .kleingartengebiet .gemeinschaftsanlage = .bauordnungFuerWien ∧
    verfahren .kleingartengebiet .sonstige = .wederBewilligungNochAnzeige := by
  decide

/-! ## Fristen (§ 8 Abs 6, 8, 13) -/

/-- § 8 Abs 6: Ende der Frist für die Untersagung, drei Monate ab tatsächlicher Vorlage der vollständigen Unterlagen
    (kalendarisch mit Klemmregel, **Lesart**, siehe Kopf). -/
def untersagungsfristEnde (vorlage : Datum) : Datum := plusMonate vorlage 3

/-- § 8 Abs 8 Satz 1: Ende der Frist für Einwendungen der Nachbarn, „bis längstens drei Monate nach dem Baubeginn“. -/
def einwendungsfristEnde (baubeginn : Datum) : Datum := plusMonate baubeginn 3

/-- Geltungsbeginn der modellierten Fassung des § 8 (`LWI40016493`). -/
def geltungsbeginn : Datum := ⟨2023, 12, 14⟩

/-- Ist die Frist für dieses Datum der Vorlage modelliert, und ist der Vergleichstag vom Modell (ab 2000) erfasst? -/
def modelliert (vorlage tag : Datum) : Bool := !lt vorlage geltungsbeginn && decide (2000 ≤ tag.jahr)

/-- § 8 Abs 6: Ist die Zustellung des Untersagungsbescheids noch rechtzeitig (drei Monate ab Vorlage, auf den nächsten Werktag gerückt)? `ja` und `nein`, wenn § 33 Abs 2 AVG
    und Art 5 EuFrÜb übereinstimmen, sonst `offen`; `none`: nicht modelliert (Vorlage vor dem 14. 12. 2023 oder Zustellung vor 2000). -/
def untersagungRechtzeitigW (vorlage zustellung : Datum) : Option Grundlagen.Wertung.Wertung :=
  if modelliert vorlage zustellung then
    some (Grundlagen.Fristende.rechtzeitigAvgOderArt5 (untersagungsfristEnde vorlage) zustellung)
  else none

/-- § 8 Abs 8 Satz 1: Die Einwendung ist rechtzeitig, wenn sie ab der Einreichung und bis drei Monate nach dem Baubeginn (auf den nächsten Werktag gerückt) erhoben wird.
    `einreichung`: Tag der Einreichung des Bauvorhabens (er kann vor der vollständigen Vorlage nach Abs 6 liegen; in den Beispielen fallen beide zusammen). `none`: nicht
    modelliert (Einreichung vor dem 14. 12. 2023, Baubeginn oder Einwendung vor 2000). `einwendung` ist der Tag des Einlangens, bei Postaufgabe der Tag der Aufgabe (§ 33 Abs 3 AVG). -/
def einwendungRechtzeitigW (einreichung baubeginn einwendung : Datum) : Option Grundlagen.Wertung.Wertung :=
  if modelliert einreichung einwendung && decide (2000 ≤ baubeginn.jahr) then
    some (if le einreichung einwendung then
      Grundlagen.Fristende.rechtzeitigAvgOderArt5 (einwendungsfristEnde baubeginn) einwendung
    else .nein)
  else none

/-- Grenzen der Untersagungsfrist beidseitig: Vorlage am 15. 3. 2027, Zustellung am 15. 6. 2027 (Dienstag) rechtzeitig, am 16. 6. 2027 nicht mehr; bei Vorlage am 30. 11. 2027 endet die
    Frist am 29. 2. 2028 (Klemmregel, Schaltjahr); eine Vorlage vor dem 14. 12. 2023 ist nicht modelliert. -/
theorem untersagung_grenzen :
    untersagungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = some .ja ∧
    untersagungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = some .nein ∧
    untersagungsfristEnde ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ ∧
    untersagungRechtzeitigW ⟨2023, 12, 13⟩ ⟨2024, 1, 1⟩ = none ∧
    untersagungRechtzeitigW ⟨2023, 12, 14⟩ ⟨2024, 1, 1⟩ = some .ja := by
  decide +kernel

/-- Grenzen der Einwendungsfrist beidseitig: Baubeginn 1. 4. 2027, Einwendung am 1. 7. 2027 rechtzeitig, am 2. 7. 2027 nicht
    mehr; vor der Einreichung (15. 3. 2027) nicht. -/
theorem einwendung_grenzen :
    einwendungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    einwendungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    einwendungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 3, 14⟩ = some .nein := by
  decide +kernel

/-- **Satz (die Nachbarfrist endet nie vor der Untersagungsfrist):** Liegt der Baubeginn nicht vor der Vorlage (§ 8 Abs 4),
    endet die Einwendungsfrist nicht vor der Untersagungsfrist. Für alle gültigen Daten ab 2000. -/
theorem einwendungsfrist_nicht_frueher (vorlage baubeginn : Datum) (hv : vorlage.gueltig = true)
    (hb : baubeginn.gueltig = true) (h2000 : 2000 ≤ vorlage.jahr) (h : le vorlage baubeginn = true) :
    toTag (untersagungsfristEnde vorlage) ≤ toTag (einwendungsfristEnde baubeginn) :=
  Grundlagen.Datum.plusMonate_mono vorlage baubeginn 3 hv hb (Datum.ab1600 h2000) h

/-- Beispiel dazu: Vorlage 15. 3. 2027, Baubeginn 1. 4. 2027; die Behörde kann bis 15. 6. 2027 untersagen, die Nachbarn
    können bis 1. 7. 2027 einwenden. -/
example : untersagungsfristEnde ⟨2027, 3, 15⟩ = ⟨2027, 6, 15⟩ ∧ einwendungsfristEnde ⟨2027, 4, 1⟩ = ⟨2027, 7, 1⟩ ∧
    toTag (untersagungsfristEnde ⟨2027, 3, 15⟩) ≤ toTag (einwendungsfristEnde ⟨2027, 4, 1⟩) := by
  decide

/-- Die Wirksamkeit mit je einer Verschiebung `s` des letzten Tages jeder der beiden Zweijahresfristen. -/
def einreichungWirksamMit (s : Datum → Datum) (vorlage stichtag : Datum) (baubeginn vollendung : Option Datum) : Bool :=
  -- Ereignisse nach dem `stichtag` sind an diesem Tag noch nicht eingetreten.
  let baubeginn := baubeginn.filter (fun b => le b stichtag)
  let vollendung := vollendung.filter (fun v => le v stichtag)
  match baubeginn with
  | none => le stichtag (s (plusJahre vorlage 2))
  | some b =>
    le b (s (plusJahre vorlage 2)) &&
      (match vollendung with
       | none => le stichtag (s (plusJahre b 2))
       | some v => le v (s (plusJahre b 2)))

/-- Die zwei Rechnungen zum letzten Tag einer Frist: der frühere und der spätere Tag nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb (`Grundlagen.Fristende.endeAvgOderArt5`). -/
def fristLesarten : List (Datum → Datum) :=
  [fun d => Datum.ofTag (Grundlagen.Fristende.endeAvgOderArt5 d).frueh, fun d => Datum.ofTag (Grundlagen.Fristende.endeAvgOderArt5 d).spaet]

/-- § 8 Abs 13: Die Einreichung bleibt wirksam, solange (am `stichtag`) nicht feststeht, dass binnen zwei Jahren ab der
    Vorlage nicht begonnen oder binnen zwei Jahren ab Baubeginn nicht vollendet wurde. `baubeginn`, `vollendung`: Tag des
    Ereignisses, `none`, wenn es (noch) nicht eingetreten ist. **Lesart:** „binnen zwei Jahren“ endet am gleichnamigen Tag
    (`plusJahre`), auf freien Tagen nach Art 5 EuFrÜb verschoben (siehe Kopf). `offen`, wo die beiden Rechnungen auseinandergehen; `none`: nicht modelliert
    (Vorlage vor dem 14. 12. 2023, Stichtag oder Baubeginn vor 2000). -/
def einreichungWirksam (vorlage stichtag : Datum) (baubeginn vollendung : Option Datum) : Option Grundlagen.Wertung.Wertung :=
  if modelliert vorlage stichtag && baubeginn.all (fun b => decide (2000 ≤ b.jahr)) then
    let e := fristLesarten.map fun s => einreichungWirksamMit s vorlage stichtag baubeginn vollendung
    some (if e.all id then .ja else if e.any id then .offen else .nein)
  else none

/-- Grenzen des § 8 Abs 13 beidseitig: Vorlage 15. 3. 2027; Beginn am 15. 3. 2029 noch rechtzeitig, am 16. 3. 2029 nicht; ohne Beginn ist die Einreichung am 15. 3. 2029
    noch wirksam, am 16. 3. 2029 nicht mehr; Beginn 1. 4. 2027, die zwei Jahre enden rechnerisch am Ostersonntag, 1. 4. 2029, also erst am Dienstag, 3. 4.: Vollendung am
    3. 4. rechtzeitig, am 4. 4. nicht. -/
theorem einreichung_grenzen :
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2029, 6, 1⟩ (some ⟨2029, 3, 15⟩) none = some .ja ∧
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2029, 6, 1⟩ (some ⟨2029, 3, 16⟩) none = some .nein ∧
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2029, 3, 15⟩ none none = some .ja ∧
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2029, 3, 16⟩ none none = some .nein ∧
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2030, 1, 1⟩ (some ⟨2027, 4, 1⟩) (some ⟨2029, 4, 3⟩) = some .ja ∧
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2030, 1, 1⟩ (some ⟨2027, 4, 1⟩) (some ⟨2029, 4, 4⟩) = some .nein := by
  decide +kernel

/-- Eine erst später eintretende Fristüberschreitung wirkt nicht auf frühere Stichtage zurück: Vollendung erst am 1. 5. 2029
    (nach zwei Jahren ab Baubeginn 1. 4. 2027) lässt die Einreichung am 1. 8. 2027 wirksam, am 1. 5. 2029 unwirksam. -/
example :
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2027, 8, 1⟩ (some ⟨2027, 4, 1⟩) (some ⟨2029, 5, 1⟩) = some .ja ∧
    einreichungWirksam ⟨2027, 3, 15⟩ ⟨2029, 5, 1⟩ (some ⟨2027, 4, 1⟩) (some ⟨2029, 5, 1⟩) = some .nein := by
  decide +kernel

/-! ## Ausgang des Verfahrens (§ 8 Abs 6, 8, 10, 11, 13) -/

/-- Stand der Einwendungen der Nachbarn (§ 8 Abs 8, 9). -/
inductive Einwendungen
  /-- Keine rechtzeitige Einwendung. -/
  | keine
  /-- Rechtzeitig erhoben, noch nicht rechtskräftig entschieden. -/
  | anhaengig
  /-- Erhoben, die Baubewilligung ist rechtskräftig versagt. -/
  | versagung
  /-- Erhoben, die Versagung ist rechtskräftig abgelehnt (die Einwendungen sind abgewiesen). -/
  | abgewiesen
  deriving DecidableEq, Repr

/-- Eine Einreichung nach § 8 mit allen Tatsachen, die den Ausgang bestimmen. Pflichtfelder.
    `vorlage`: tatsächliche Vorlage der (sonst) vollständigen Unterlagen; `zustimmungBeiVorlage`,
    `zustimmungBeiFristende`: Zustimmung des Grundeigentümers (aller Miteigentümer, § 8 Abs 2 Z 1a) liegt zu diesem Zeitpunkt
    unzweifelhaft vor (bei Eigentum des Bauwerbers `true`; Zeitpunkte nach VwGH 2006/05/0265, Analogie); `untersagt`: rechtskräftige Untersagung nach Abs 6;
    `kleingartenBewilligt`: ein bewilligter Kleingarten liegt vor (Abs 11). -/
structure Einreichung where
  vorlage : Datum
  zustimmungBeiVorlage : Bool
  zustimmungBeiFristende : Bool
  baubeginn : Option Datum
  vollendung : Option Datum
  untersagt : Bool
  einwendungen : Einwendungen
  kleingartenBewilligt : Bool
  deriving Repr

/-- Die Ausgänge des Verfahrens nach § 8 an einem Stichtag. -/
inductive Ausgang
  /-- Rechtskräftig untersagt (Abs 6). -/
  | untersagt
  /-- Auf Einwendung der Nachbarn rechtskräftig versagt (Abs 8, 9). -/
  | versagt
  /-- Gilt als nach § 70 BO für Wien bewilligt (Abs 10). -/
  | giltAlsBewilligt
  /-- Gilt nur als nach § 71 BO für Wien bewilligt, weil kein bewilligter Kleingarten vorliegt (Abs 11). -/
  | giltAlsBewilligtNach71
  /-- Noch nicht entschieden: eine Frist läuft oder eine Einwendung ist anhängig. -/
  | schwebend
  /-- Die Unterlagen gelten als nicht vollständig, weil die Zustimmung des Grundeigentümers am Anfang oder am Ende der
      Frist fehlt (VwGH 2006/05/0265); keine Bewilligung. -/
  | unvollstaendig
  /-- Die Einreichung ist nach Abs 13 unwirksam geworden. -/
  | unwirksam
  /-- Der Ausgang hängt daran, ob eine Frist am 24. Dezember oder Karfreitag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG gegen Art 5 EuFrÜb). -/
  | fristOffen
  /-- Nicht modelliert: Vorlage vor dem 14. Dezember 2023 oder ein Tag vor 2000. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Der Ausgang mit je einer Verschiebung des letzten Tages für die Fristen des § 8 Abs 6 (`s6`), Abs 8 (`s8`) und Abs 13 (`s13`). Reihenfolge: rechtskräftige Untersagung oder
    Versagung (**Lesart**: sie gehen einer fehlenden Zustimmung vor, denn der Bescheid steht fest), fehlende Zustimmung, Unwirksamkeit nach Abs 13, dann die
    Bewilligungsfiktion des Abs 10, sobald beide Fristen abgelaufen sind und keine Einwendung anhängig ist; sonst `schwebend`. **Lesart:** Die Fiktion tritt mit dem Tag
    nach dem Ende der späteren Frist ein; dass die spätere die Nachbarfrist ist, zeigt `einwendungsfrist_nicht_frueher`. Ebenfalls **Lesart**: Wird die Einreichung nach
    Abs 13 unwirksam, entfällt auch eine schon eingetretene Bewilligungsfiktion. **Vereinfachung (VwGH 2006/05/0265):** Die Zustimmung bei der Vorlage fehlt, sobald sie
    fehlt, `unvollstaendig` gilt dann an jedem Stichtag; die Zustimmung am Ende des dreimonatigen Zeitraums ist erst von diesem Tag an maßgeblich, davor bleibt der
    Ausgang `schwebend`, auch wenn `zustimmungBeiFristende` schon `false` ist (der Rechtssatz, wörtlich im Kopf, knüpft an die Vorlage und an die Beendigung des
    dreimonatigen Zeitraums an und sagt ‚jedenfalls‘ zu diesen Zeitpunkten; ob eine schon vorher zurückgezogene Zustimmung früher schadet, sagt er nicht, darum bis dahin
    `schwebend` und nicht schon `unvollstaendig`). -/
def ausgangMit (s6 s8 s13 : Datum → Datum) (e : Einreichung) (stichtag : Datum) : Ausgang :=
  if e.untersagt then .untersagt
  else if e.einwendungen = .versagung then .versagt
  else if !e.zustimmungBeiVorlage
      || (!e.zustimmungBeiFristende && !lt stichtag (s6 (untersagungsfristEnde e.vorlage))) then .unvollstaendig
  else if !einreichungWirksamMit s13 e.vorlage stichtag e.baubeginn e.vollendung then .unwirksam
  else match e.baubeginn with
    | none => .schwebend
    | some b =>
      if e.einwendungen != .anhaengig && lt (s6 (untersagungsfristEnde e.vorlage)) stichtag
          && lt (s8 (einwendungsfristEnde b)) stichtag then
        (if e.kleingartenBewilligt then .giltAlsBewilligt else .giltAlsBewilligtNach71)
      else .schwebend

/-- Alle Ausgänge über beide Rechnungen je Frist (acht Kombinationen). -/
def ausgaenge (e : Einreichung) (stichtag : Datum) : List Ausgang :=
  fristLesarten.flatMap fun s6 => fristLesarten.flatMap fun s8 => fristLesarten.map fun s13 => ausgangMit s6 s8 s13 e stichtag

/-- Der Ausgang am `stichtag` (nach seinem Ende, gezählt in ganzen Tagen), mit den nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb verschobenen Fristenden. `fristOffen`, wenn die
    beiden Rechnungen verschieden ausgehen; `nichtModelliert`, wenn die Vorlage vor dem 14. 12. 2023 liegt oder ein Tag vor 2000. -/
def ausgang (e : Einreichung) (stichtag : Datum) : Ausgang :=
  if modelliert e.vorlage stichtag && e.baubeginn.all (fun b => decide (2000 ≤ b.jahr)) then
    match ausgaenge e stichtag with
    | a :: rest => if rest.all (· == a) then a else .fristOffen
    | [] => .fristOffen
  else .nichtModelliert

/-- Eine Muster-Einreichung: Vorlage 15. 3. 2027, Zustimmung liegt vor, Baubeginn 1. 4. 2027, Vollendung 1. 10. 2027, keine
    Untersagung, keine Einwendung, bewilligter Kleingarten. -/
def mustereinreichung : Einreichung :=
  ⟨⟨2027, 3, 15⟩, true, true, some ⟨2027, 4, 1⟩, some ⟨2027, 10, 1⟩, false, .keine, true⟩

/-- Grenzen des Ausgangs beidseitig: Am 1. 7. 2027 (letzter Tag der Nachbarfrist) noch schwebend, am 2. 7. 2027 gilt der Bau
    als bewilligt; am 16. 6. 2027 (Behördenfrist vorbei) ebenso noch schwebend. Eine Vorlage vor dem 14. 12. 2023 ist nicht modelliert. -/
theorem ausgang_grenzen :
    ausgang mustereinreichung ⟨2027, 6, 16⟩ = .schwebend ∧
    ausgang mustereinreichung ⟨2027, 7, 1⟩ = .schwebend ∧
    ausgang mustereinreichung ⟨2027, 7, 2⟩ = .giltAlsBewilligt ∧
    ausgang { mustereinreichung with vorlage := ⟨2023, 12, 13⟩ } ⟨2027, 7, 2⟩ = .nichtModelliert := by
  decide +kernel

/-- **Fristende am Samstag (Issue #1173):** Vorlage am 19. 3. 2027, die Untersagungsfrist endet kalendarisch am Samstag, 19. 6. 2027, und rückt auf Montag, 21. 6.
    Ein Untersagungsbescheid, der am 21. 6. zugestellt wird, ist rechtzeitig, am 22. 6. verspätet. -/
theorem untersagung_samstag :
    untersagungsfristEnde ⟨2027, 3, 19⟩ = ⟨2027, 6, 19⟩ ∧
    untersagungRechtzeitigW ⟨2027, 3, 19⟩ ⟨2027, 6, 21⟩ = some .ja ∧
    untersagungRechtzeitigW ⟨2027, 3, 19⟩ ⟨2027, 6, 22⟩ = some .nein := by
  decide +kernel

/-- Dieselbe Frist im Übergang von `schwebend` zu `unvollstaendig`: Fehlt bei Vorlage am 19. 3. 2027 die Zustimmung am Fristende, ist die Einreichung am 20. 6. noch
    `schwebend`, am 21. 6. `unvollstaendig`. -/
theorem ausgang_samstag :
    let e := { mustereinreichung with vorlage := ⟨2027, 3, 19⟩, zustimmungBeiFristende := false }
    ausgang e ⟨2027, 6, 19⟩ = .schwebend ∧
    ausgang e ⟨2027, 6, 20⟩ = .schwebend ∧
    ausgang e ⟨2027, 6, 21⟩ = .unvollstaendig := by
  decide +kernel

/-- **Heiligabend:** Vorlage am 24. 9. 2027, die Untersagungsfrist endet rechnerisch am Freitag, 24. 12. § 33 Abs 2 AVG rückt auf den 27. 12., Art 5 EuFrÜb nicht:
    Ein Bescheid am 27. 12. ist `offen`, am 28. 12. verspätet; fehlt die Zustimmung am Fristende, ist der Ausgang am 24. 12. offen. -/
theorem ausgang_heiligabend :
    untersagungRechtzeitigW ⟨2027, 9, 24⟩ ⟨2027, 12, 24⟩ = some .ja ∧
    untersagungRechtzeitigW ⟨2027, 9, 24⟩ ⟨2027, 12, 27⟩ = some .offen ∧
    untersagungRechtzeitigW ⟨2027, 9, 24⟩ ⟨2027, 12, 28⟩ = some .nein ∧
    ausgang { mustereinreichung with vorlage := ⟨2027, 9, 24⟩, zustimmungBeiFristende := false } ⟨2027, 12, 24⟩ = .fristOffen := by
  decide +kernel

/-- Stimmen alle acht Rechnungen überein, ist das der Ausgang (für modellierte Einreichungen). -/
theorem ausgang_von_allen (e : Einreichung) (stichtag : Datum) (a : Ausgang) (hm : modelliert e.vorlage stichtag = true)
    (hb : e.baubeginn.all (fun b => decide (2000 ≤ b.jahr)) = true)
    (h : ∀ s6 ∈ fristLesarten, ∀ s8 ∈ fristLesarten, ∀ s13 ∈ fristLesarten, ausgangMit s6 s8 s13 e stichtag = a) :
    ausgang e stichtag = a := by
  have alle : ∀ x ∈ ausgaenge e stichtag, x = a := by
    intro x hx
    simp only [ausgaenge, List.mem_flatMap, List.mem_map] at hx
    obtain ⟨s6, m6, s8, m8, s13, m13, rfl⟩ := hx
    exact h s6 m6 s8 m8 s13 m13
  have nichtleer : ausgaenge e stichtag ≠ [] := by simp [ausgaenge, fristLesarten]
  unfold ausgang
  rw [hm, hb]
  simp only [Bool.and_self, ite_true]
  split
  · next x rest heq =>
    rw [heq] at alle
    have h1 := alle x (List.mem_cons_self ..)
    have h2 : rest.all (· == x) = true := by
      simp only [List.all_eq_true, beq_iff_eq]
      intro y hy
      rw [alle y (List.mem_cons_of_mem _ hy), h1]
    rw [h2]
    exact h1
  · next heq => exact absurd heq nichtleer

/-- **Die offene Frage wirkt nur über freie Tage:** Verschiebt keine der beiden Rechnungen eines der vier möglichen Fristenden (Untersagung, Einwendungen, die beiden
    Zweijahresfristen), so ist der Ausgang an jedem modellierten Stichtag entschieden und gleich der Rechnung ohne Verschiebung. -/
theorem ausgang_werktage (e : Einreichung) (stichtag : Datum) (hm : modelliert e.vorlage stichtag = true)
    (hb2 : e.baubeginn.all (fun b => decide (2000 ≤ b.jahr)) = true)
    (h6 : ∀ s ∈ fristLesarten, s (untersagungsfristEnde e.vorlage) = untersagungsfristEnde e.vorlage)
    (h13 : ∀ s ∈ fristLesarten, s (plusJahre e.vorlage 2) = plusJahre e.vorlage 2)
    (h8 : ∀ b, e.baubeginn = some b → ∀ s ∈ fristLesarten, s (einwendungsfristEnde b) = einwendungsfristEnde b)
    (h13b : ∀ b, e.baubeginn = some b → ∀ s ∈ fristLesarten, s (plusJahre b 2) = plusJahre b 2) :
    ausgang e stichtag = ausgangMit id id id e stichtag := by
  refine ausgang_von_allen e stichtag _ hm hb2 (fun s6 m6 s8 m8 s13 m13 => ?_)
  unfold ausgangMit einreichungWirksamMit
  cases hb : e.baubeginn with
  | none => simp [h6 s6 m6, h13 s13 m13]
  | some b =>
    cases hle : le b stichtag <;>
      simp [Option.filter, hle, h6 s6 m6, h13 s13 m13, h8 b hb s8 m8, h13b b hb s13 m13]

/-- Die Voraussetzungen des Satzes bei der Muster-Einreichung mit Baubeginn am 5. 4. 2027: keines der vier möglichen Fristenden rückt. -/
private theorem muster_werktage :
    (∀ s ∈ fristLesarten, s (untersagungsfristEnde ⟨2027, 3, 15⟩) = untersagungsfristEnde ⟨2027, 3, 15⟩) ∧
    (∀ s ∈ fristLesarten, s (plusJahre ⟨2027, 3, 15⟩ 2) = plusJahre ⟨2027, 3, 15⟩ 2) ∧
    (∀ s ∈ fristLesarten, s (einwendungsfristEnde ⟨2027, 4, 5⟩) = einwendungsfristEnde ⟨2027, 4, 5⟩) ∧
    (∀ s ∈ fristLesarten, s (plusJahre ⟨2027, 4, 5⟩ 2) = plusJahre ⟨2027, 4, 5⟩ 2) := by
  simp only [fristLesarten, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
  decide +kernel

/-- Beispiel zum Satz: Mit Baubeginn am 5. 4. 2027 ist der Ausgang am 6. 7. 2027 entschieden. -/
example :
    let e := { mustereinreichung with baubeginn := some ⟨2027, 4, 5⟩ }
    ausgang e ⟨2027, 7, 6⟩ = ausgangMit id id id e ⟨2027, 7, 6⟩ :=
  ausgang_werktage _ _ (by decide) (by decide) muster_werktage.1 muster_werktage.2.1
    (fun _ h => (Option.some.inj h) ▸ muster_werktage.2.2.1) (fun _ h => (Option.some.inj h) ▸ muster_werktage.2.2.2)

/-- **Rechtsprechungssatz (VwGH 26. 2. 2009, 2006/05/0265; Analogie: zur Unterfertigung nach § 8 Abs 2 Z 1 alter Fassung,
    übertragen auf die Zustimmung nach Z 1a):** Die Zustimmung des Grundeigentümers muss am Anfang und am Ende
    der Dreimonatsfrist vorliegen. Fehlt sie bei der Vorlage, oder fehlt sie am Ende der Frist (am letzten Tag und danach),
    gilt der Bau nie als bewilligt: Für jede modellierte Einreichung ohne rechtskräftige Untersagung oder Versagung und jeden Stichtag, der nach keiner der beiden
    Rechnungen vor dem Fristende liegt. *Ausgewiesen:* folgt aus den ersten Zeilen von `ausgangMit`; die Rechtsaussage steckt dort. -/
theorem zustimmung_am_fristende (e : Einreichung) (stichtag : Datum) (hm : modelliert e.vorlage stichtag = true)
    (hb : e.baubeginn.all (fun b => decide (2000 ≤ b.jahr)) = true)
    (hu : e.untersagt = false) (hv : e.einwendungen ≠ .versagung)
    (hf : ∀ s ∈ fristLesarten, lt stichtag (s (untersagungsfristEnde e.vorlage)) = false)
    (h : e.zustimmungBeiVorlage = false ∨ e.zustimmungBeiFristende = false) :
    ausgang e stichtag = .unvollstaendig := by
  refine ausgang_von_allen e stichtag _ hm hb (fun s6 m6 _ _ _ _ => ?_)
  have hv' : (e.einwendungen = .versagung) = False := by simp [hv]
  rcases h with h | h <;> simp [ausgangMit, hu, hv', hf s6 m6, h]

/-- Beispiel dazu: Die Muster-Einreichung ohne Zustimmung am Fristende oder bei der Vorlage ist am 1. 8. 2027 unvollständig;
    ohne Zustimmung am Fristende gilt das schon am letzten Tag der Frist (15. 6. 2027), nicht aber am Tag davor. -/
example :
    ausgang { mustereinreichung with zustimmungBeiFristende := false } ⟨2027, 8, 1⟩ = .unvollstaendig ∧
    ausgang { mustereinreichung with zustimmungBeiVorlage := false } ⟨2027, 8, 1⟩ = .unvollstaendig ∧
    ausgang { mustereinreichung with zustimmungBeiFristende := false } ⟨2027, 6, 15⟩ = .unvollstaendig ∧
    ausgang { mustereinreichung with zustimmungBeiFristende := false } ⟨2027, 6, 14⟩ = .schwebend := by
  decide +kernel

/-- **Satz (Zustimmung fehlt schon bei der Vorlage):** Fehlt die Zustimmung des Grundeigentümers bei der Vorlage, ist die
    modellierte Einreichung ohne rechtskräftige Untersagung oder Versagung an **jedem** Stichtag `unvollstaendig`, auch vor dem Ende des
    dreimonatigen Zeitraums (Analogie zu VwGH 2006/05/0265 wie oben). *Ausgewiesen:* folgt aus den ersten Zeilen von `ausgangMit`. -/
theorem zustimmung_bei_vorlage_fehlt (e : Einreichung) (stichtag : Datum) (hm : modelliert e.vorlage stichtag = true)
    (hb : e.baubeginn.all (fun b => decide (2000 ≤ b.jahr)) = true)
    (hu : e.untersagt = false) (hv : e.einwendungen ≠ .versagung) (h : e.zustimmungBeiVorlage = false) :
    ausgang e stichtag = .unvollstaendig := by
  refine ausgang_von_allen e stichtag _ hm hb (fun _ _ _ _ _ _ => ?_)
  have hv' : (e.einwendungen = .versagung) = False := by simp [hv]
  simp [ausgangMit, hu, hv', h]

/-- Beispiel dazu: ohne Zustimmung bei der Vorlage schon am Tag der Vorlage (15. 3. 2027) unvollständig. -/
example : ausgang { mustereinreichung with zustimmungBeiVorlage := false } ⟨2027, 3, 15⟩ = .unvollstaendig :=
  zustimmung_bei_vorlage_fehlt _ _ (by decide) (by decide) rfl (by decide) rfl

/-- **Satz (vor dem Fristende noch offen, Vereinfachung zu VwGH 2006/05/0265):** Vor dem Ende des dreimonatigen Zeitraums (nach beiden Rechnungen)
    ist die Einreichung, deren Zustimmung bei der Vorlage vorlag, nicht schon wegen einer am Ende fehlenden Zustimmung
    `unvollstaendig`, sondern `schwebend` (ohne Untersagung, Versagung und solange sie wirksam ist, ohne Baubeginn). Für
    jede modellierte Vorlage und jeden Stichtag vor dem Fristende. *Ausgewiesen:* folgt aus der Definition von `ausgangMit`. -/
theorem fehlende_zustimmung_vor_fristende_schwebend (v : Datum) (stichtag : Datum) (ew : Einwendungen) (kb : Bool)
    (hm : modelliert v stichtag = true) (hew : ew ≠ .versagung)
    (hf : ∀ s ∈ fristLesarten, lt stichtag (s (untersagungsfristEnde v)) = true)
    (hw : ∀ s ∈ fristLesarten, einreichungWirksamMit s v stichtag none none = true) :
    ausgang ⟨v, true, false, none, none, false, ew, kb⟩ stichtag = .schwebend := by
  refine ausgang_von_allen _ stichtag _ hm rfl (fun s6 m6 _ _ s13 m13 => ?_)
  have hew' : (ew = .versagung) = False := by simp [hew]
  simp [ausgangMit, hew', hf s6 m6, hw s13 m13]

/-- Die Annahmen des Satzes sind erfüllbar: Vorlage 15. 3. 2027, Stichtag 14. 6. 2027, keine Einwendung. -/
example : ausgang ⟨⟨2027, 3, 15⟩, true, false, none, none, false, .keine, true⟩ ⟨2027, 6, 14⟩ = .schwebend :=
  fehlende_zustimmung_vor_fristende_schwebend ⟨2027, 3, 15⟩ ⟨2027, 6, 14⟩ .keine true (by decide) (by decide)
    (by simp only [fristLesarten, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]; decide +kernel)
    (by simp only [fristLesarten, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]; decide +kernel)

/-- **Satz (Bescheid vor fehlender Zustimmung):** Eine rechtskräftige Untersagung nach Abs 6 geht jeder fehlenden Zustimmung
    vor, eine rechtskräftige Versagung nach Abs 8 ebenso, sofern nicht schon untersagt ist (**Lesart**: der Bescheid steht
    fest, auch wenn die Unterlagen als unvollständig gälten). Für jede modellierte Einreichung und jeden Stichtag. *Ausgewiesen:* folgt
    aus den ersten beiden Zweigen von `ausgangMit`. -/
theorem bescheid_vor_zustimmung (e : Einreichung) (stichtag : Datum) (hm : modelliert e.vorlage stichtag = true)
    (hb : e.baubeginn.all (fun b => decide (2000 ≤ b.jahr)) = true) :
    (e.untersagt = true → ausgang e stichtag = .untersagt) ∧
    (e.untersagt = false → e.einwendungen = .versagung → ausgang e stichtag = .versagt) := by
  refine ⟨fun h => ausgang_von_allen e stichtag _ hm hb (fun _ _ _ _ _ _ => by simp [ausgangMit, h]),
    fun h h' => ausgang_von_allen e stichtag _ hm hb (fun _ _ _ _ _ _ => by simp [ausgangMit, h, h'])⟩

/-- Beispiel dazu: Ohne Zustimmung bei der Vorlage ist die Muster-Einreichung `untersagt` bzw. `versagt`, wenn der Bescheid
    ergangen ist, sonst `unvollstaendig`. -/
example :
    ausgang { mustereinreichung with zustimmungBeiVorlage := false, untersagt := true } ⟨2027, 8, 1⟩ = .untersagt ∧
    ausgang { mustereinreichung with zustimmungBeiVorlage := false, einwendungen := .versagung } ⟨2027, 8, 1⟩ = .versagt ∧
    ausgang { mustereinreichung with zustimmungBeiVorlage := false } ⟨2027, 8, 1⟩ = .unvollstaendig := by
  decide +kernel

/-- **Satz (Bauen auf Risiko):** Wer am Tag der Vorlage beginnt (§ 8 Abs 4 erlaubt es), hat bis zum Ende des dritten Monats noch
    keine Bewilligung: Für jeden Vorlagetag ist der Ausgang an jedem Stichtag bis zum Fristende `schwebend`, solange niemand untersagt, versagt
    oder die Zustimmung fehlt und die Einreichung wirksam ist. -/
theorem baubeginn_vor_fristende (v stichtag : Datum) (vollendung : Option Datum) (ew : Einwendungen) (kb : Bool)
    (hm : modelliert v stichtag = true) (hv2 : 2000 ≤ v.jahr) (hew : ew ≠ .versagung)
    (hf : ∀ s ∈ fristLesarten, lt (s (untersagungsfristEnde v)) stichtag = false)
    (hw : ∀ s ∈ fristLesarten, einreichungWirksamMit s v stichtag (some v) vollendung = true) :
    ausgang ⟨v, true, true, some v, vollendung, false, ew, kb⟩ stichtag = .schwebend := by
  refine ausgang_von_allen _ stichtag _ hm (by simp [hv2]) (fun s6 m6 _ _ s13 m13 => ?_)
  have hew' : (ew = .versagung) = False := by simp [hew]
  simp [ausgangMit, hew', hw s13 m13, hf s6 m6]

/-- Die Annahmen von `baubeginn_vor_fristende` sind erfüllbar: Vorlage und Baubeginn am 15. 3. 2027, keine Einwendung; am
    15. 6. 2027 schwebend. -/
example : ausgang ⟨⟨2027, 3, 15⟩, true, true, some ⟨2027, 3, 15⟩, none, false, .keine, true⟩ ⟨2027, 6, 15⟩ = .schwebend :=
  baubeginn_vor_fristende ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ none .keine true (by decide) (by decide) (by decide)
    (by simp only [fristLesarten, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]; decide +kernel)
    (by simp only [fristLesarten, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]; decide +kernel)

/-- Jeder Ausgang wird erreicht. -/
theorem ausgang_ausgaenge :
    ausgang { mustereinreichung with untersagt := true } ⟨2027, 8, 1⟩ = .untersagt ∧
    ausgang { mustereinreichung with einwendungen := .versagung } ⟨2027, 8, 1⟩ = .versagt ∧
    ausgang mustereinreichung ⟨2027, 8, 1⟩ = .giltAlsBewilligt ∧
    ausgang { mustereinreichung with kleingartenBewilligt := false } ⟨2027, 8, 1⟩ = .giltAlsBewilligtNach71 ∧
    ausgang { mustereinreichung with einwendungen := .anhaengig } ⟨2027, 8, 1⟩ = .schwebend ∧
    ausgang { mustereinreichung with einwendungen := .abgewiesen } ⟨2027, 8, 1⟩ = .giltAlsBewilligt ∧
    ausgang { mustereinreichung with zustimmungBeiFristende := false } ⟨2027, 8, 1⟩ = .unvollstaendig ∧
    ausgang { mustereinreichung with vollendung := none } ⟨2029, 4, 4⟩ = .unwirksam ∧
    ausgang { mustereinreichung with vorlage := ⟨2027, 9, 24⟩, zustimmungBeiFristende := false } ⟨2027, 12, 24⟩ = .fristOffen ∧
    ausgang { mustereinreichung with vorlage := ⟨2023, 1, 1⟩ } ⟨2027, 8, 1⟩ = .nichtModelliert := by
  decide +kernel

/-! ## Weitere Fristen (§ 4 Abs 3, § 7 Abs 3, § 11 Abs 1) -/

/-- § 4 Abs 3 Satz 1 und § 7 Abs 3 Satz 3: Beschluss über die vorübergehende kleingärtnerische Nutzung und Bewilligung eines
    Stellplatzes gelten zehn Jahre; am `stichtag` noch in Kraft, wenn er nicht nach dem Tag zehn Jahre nach dem Beschluss
    bzw. der Erteilung liegt (**Lesart** für den letzten Tag). Verlängerung (§ 4 Abs 3 Satz 2) und Widerruf (§ 7 Abs 3 Satz 4)
    sind nicht modelliert: `true` heißt nur: die zehn Jahre sind nicht abgelaufen. -/
def zehnJahreInKraft (beginn stichtag : Datum) : Bool := le stichtag (plusJahre beginn 10)

/-- Grenzen beidseitig: Erteilung 1. 7. 2026, am 1. 7. 2036 noch in Kraft, am 2. 7. 2036 nicht mehr; ein 29. Februar wird zum
    28. Februar (Klemmregel). -/
theorem zehn_jahre_grenzen :
    zehnJahreInKraft ⟨2026, 7, 1⟩ ⟨2036, 7, 1⟩ = true ∧ zehnJahreInKraft ⟨2026, 7, 1⟩ ⟨2036, 7, 2⟩ = false ∧
    plusJahre ⟨2028, 2, 29⟩ 10 = ⟨2038, 2, 28⟩ := by
  decide

/-- § 11 Abs 1 Satz 2: Das Kleingartenhaus oder Kleingartenwohnhaus darf erst nach Erstattung der Fertigstellungsanzeige
    benützt werden; am Tag der Anzeige schon (**Lesart**: „vor Erstattung“ schließt den Tag der Erstattung nicht aus). -/
def benuetzungErlaubt (fertigstellungsanzeige : Option Datum) (tag : Datum) : Bool :=
  match fertigstellungsanzeige with
  | none => false
  | some a => le a tag

/-- Grenzen: ohne Anzeige (am Beispiel 1. 1. 2030) nicht, mit Anzeige am 1. 10. 2027 am 30. 9. 2027 nicht, am 1. 10. 2027 schon. -/
theorem benuetzung_grenzen :
    benuetzungErlaubt none ⟨2030, 1, 1⟩ = false ∧ benuetzungErlaubt (some ⟨2027, 10, 1⟩) ⟨2027, 9, 30⟩ = false ∧
    benuetzungErlaubt (some ⟨2027, 10, 1⟩) ⟨2027, 10, 1⟩ = true := by
  decide

/-- Die beiden Fristen sind verschieden lang und haben eigene Grenzen; für Tage vor 2000 und Vorlagen vor der Geltung keine Antwort. -/
example :
    untersagungRechtzeitigW ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    untersagungRechtzeitigW ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    untersagungRechtzeitigW ⟨2026, 3, 2⟩ ⟨2000, 1, 1⟩ = some .ja ∧
    untersagungRechtzeitigW ⟨2026, 3, 2⟩ ⟨1999, 12, 31⟩ = none ∧
    einwendungRechtzeitigW ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = some .ja ∧
    einwendungRechtzeitigW ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = some .nein ∧
    einwendungRechtzeitigW ⟨2023, 3, 2⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = none ∧
    einwendungRechtzeitigW ⟨2026, 3, 2⟩ ⟨1999, 9, 1⟩ ⟨2026, 12, 1⟩ = none ∧
    einwendungRechtzeitigW ⟨2026, 3, 2⟩ ⟨2000, 1, 1⟩ ⟨2000, 1, 2⟩ = some .nein := by
  decide +kernel

/-- § 8 Abs 13 am Heiligen Abend: Vorlage 24. 12. 2024, die zwei Jahre enden rechnerisch am 24. 12. 2026. Am 28. 12. 2026 ist offen, ob die
    Einreichung noch wirksam ist. -/
example : einreichungWirksam ⟨2024, 12, 24⟩ ⟨2026, 12, 28⟩ none none = some .offen := by decide +kernel

end AustrianLawLean.WKlG.Verfahren

import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Bemessung
import AustrianLawLean.FinStrG.Einleitung
import AustrianLawLean.FinStrG.Zeugen
import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Das Untersuchungsverfahren (§§ 115 bis 124 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 115 `NOR40144906`, § 116 `NOR40144907`, § 117 `NOR40144908`, § 118 `NOR40144909`, § 119 `NOR40144910`, § 120 `NOR40271140`, § 121 `NOR12043151`, § 122 `NOR40144912`, § 123 `NOR40144913`, § 124 `NOR40144914`.

* **§ 115:** Der Sachverhalt ist „von Amts wegen“ festzustellen; Beschuldigter und Nebenbeteiligte erhalten Gelegenheit, „ihre Rechte und rechtlichen Interessen geltend zu machen“.
* **§§ 116, 118:** Der Beschuldigte ist zu vernehmen oder zur schriftlichen Rechtfertigung aufzufordern. Das „kann“ nach einer Vernehmung gemäß § 83 Abs 3 unterbleiben. Ist es „im Interesse der Wahrheitsfindung untunlich“, darf die Behörde Abstand nehmen; „Gelegenheit zur Rechtfertigung“ muss sie trotzdem geben.
* **§ 117 Abs 1:** Ladung und Aufforderung nennen „die zur Last gelegte Tat sowie die in Betracht kommende Strafbestimmung“ und fordern auf, Beweismittel mitzubringen oder rechtzeitig anzuzeigen.
* **§ 117 Abs 2:** Zwangsweise Vorführung nur, wenn „sein persönliches Erscheinen ausdrücklich gefordert wurde“, ohne „Krankheit, Behinderung oder ein sonstiges begründetes Hindernis“, wenn „geboten“, mit schriftlicher Anordnung und „wenn dies in der Vorladung angedroht war“.
* **§ 119:** Ermittlungen „jeder Art“, selbst oder durch andere Dienststellen der Bundesfinanzverwaltung.
* **§ 120 Abs 2:** Andere Behörden dürfen Ersuchen zu einer bestimmten Person „nur dann“ ablehnen, wenn ihnen die Geheimhaltung „Abgabenbehörden gegenüber ausdrücklich auferlegt“ ist oder „überwiegende öffentliche Interessen entgegenstehen, die im einzelnen anzuführen und zu begründen sind“.
* **§ 120 Abs 3:** Einsicht in Daten der Sicherheitsbehörden nur bei Vergehen, die „gemäß § 58 Abs. 2 lit. a in die Zuständigkeit eines Spruchsenates“ fallen, soweit „erforderlich“, nicht, wenn Geheimhaltungsinteressen überwiegen.
* **§ 121:** Wer einer Ladung nicht folgt, hält das Verfahren nicht auf; „§ 115 wird hiedurch nicht berührt“.
* **§ 122:** Verfallsbeteiligte und jene Haftungsbeteiligten, „deren Haftung in Anspruch genommen werden soll“, sind zuzuziehen, „wenn ihr Aufenthalt bekannt ist“; sonst ein Kurator, „wenn die Wichtigkeit der Sache es erfordert“. Davon „kann abgesehen werden“ (Abs 2); dann entscheidet ein abgesondertes Verfahren (§ 149).
* **§ 123:** Vorfragen beurteilt die Behörde nach „eigenen Anschauung“. An Gerichtsentscheidungen über privatrechtliche Vorfragen ist sie „nicht gebunden, es sei denn“, dort war „von Amts wegen vorzugehen“.
* **§ 124 Abs 1:** Einstellung „mit Bescheid“, wenn die Tat „nicht erwiesen werden kann“ oder ein Grund nach „§ 82 Abs. 3 lit. b bis e“ vorliegt; dagegen „ist ein Rechtsmittel unzulässig“. Auch „von der weiteren Durchführung“ des Verfahrens hat die Behörde bei geringfügigem Verschulden und höchstens unbedeutenden Folgen abzusehen (§ 25 Abs 1, `NOR40088711`). Seit 2011 darf der Beschuldigte die Einstellung „nach Ablauf von sechs Monaten ab der Einleitung“ oder ab der „Rechtskraft der Entscheidung über einen solchen Antrag“ beantragen.
* **§ 124 Abs 2:** Vor dem Spruchsenat vertritt ein Amtsbeauftragter die Behörde. Seine Stellungnahme enthält die „deutliche Beschreibung“ der Tat, Strafvorschrift, Wertbetrag und Beweismittel und wird dem Beschuldigten zugestellt.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 115 (227/1/4, beim VwGH die ersten 40 gelesen), § 116 (12/0/2), § 117 (5/0/2), § 118 (0), § 119 (4/0/0), § 120 (3/0/0), § 121 (0/0/2), § 122 (7/0/0), § 123 (4/1/0), § 124 (17/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 2011/16/0238:** »Im Finanzstrafverfahren besteht somit auch keine Bindung an die Ergebnisse des Abgabenverfahrens«. **VwGH Ra 2025/16/0044:** »Die Feststellung des verkürzten Abgabenbetrages ist keine Vorfrage, sondern vielmehr Hauptfrage des Finanzstrafverfahrens.«
* **VwGH 2009/16/0190:** Bei Schätzungen trägt die Finanzstrafbehörde »anders als im Abgabenverfahren - die Beweislast für die Richtigkeit der Schätzung«.
* **VwGH 2008/15/0105:** Dem Verfahren ist »ein Grundsatz der Unmittelbarkeit fremd«. Aussagen aus anderen Verfahren sind verwertbar, die Behörde »muss aber diese den Parteien vorhalten«. **VwGH 82/13/0169:** Der Beschuldigte darf Beweise aus dem Abgabenverfahren »wiederholen oder ergänzen« lassen.
* **VwGH 81/14/0062:** Von der mitgeteilten Strafbestimmung darf die Behörde abgehen, »wenn es den Beschuldigten in seiner Verteidigung nicht beeinträchtigt«.
* **VwGH 98/13/0089:** Die Vorführung ergeht »in Ausübung unmittelbarer verwaltungsbehördlicher Befehlsgewalt und Zwangsgewalt«. **VfGH B 426a/67:** Die Ladung greift, auch mit angedrohter Vorführung, »in die persönliche Freiheit noch nicht« ein.
* **OGH RS0039251:** Die Finanzstrafbehörde ist »gemäß § 123 FinStrG an ein Urteil des Zivilgerichtes nicht gebunden«; ohne Bedeutung ist es nicht. Der Rechtssatz betrifft das Interesse an einer Feststellungsklage (§ 228 ZPO) und sagt das nur nebenbei.
* **VwGH 0151/54** (zum Vorgänger): Zuzuziehen ist nur, »wem ein Recht an den einzuziehenden Gegenständen oder ein Anspruch auf diese Gegenstände zusteht«.
* **VwGH 89/13/0134:** Im Untersuchungsverfahren stellt die Finanzstrafbehörde auch dann ein, wenn das Erkenntnis »dem Spruchsenat obliegen würde«. **VwGH 1604/80:** Eine Einstellung nur für einzelne Taten braucht eine klare Einschränkung im Bescheid.
* **VwGH 91/14/0100** (vor dem Antragsrecht von 2011): Bis zur rechtskräftigen Abgabenfestsetzung bestand »keine Verpflichtung der Behörde, über Anträge, das Verfahren gemäß § 124 Abs 1 FinStrG einzustellen, abzusprechen«. Zum geltenden Recht ist keine Entscheidung gefunden.
* **VwGH 98/16/0142:** Ob eine Selbstanzeige wirkt, klärt im Zweifel »der das Finanzstrafverfahren abschließenden Entscheidung«, nicht die Einleitung.

## Befunde

* **Eine Ladung ohne den Hinweis auf persönliches Erscheinen trägt keine Vorführung** (`ohne_persoenlich_keine_vorfuehrung`), auch wenn sie sonst alles enthält.
* **Der Zweifel an der Selbstanzeige wirkt zweimal verschieden** (`selbstanzeige_im_zweifel`): Er hindert die Einleitung nicht, muss aber bis zur Einstellung oder zum Erkenntnis geklärt sein.
* **Auf das Urteil eines Zivilgerichts über eine Rechnung kommt es nicht zwingend an** (`finstrg_vorfragen_beispiele`): Im gewöhnlichen Zivilprozess ermittelt das Gericht nicht von Amts wegen.

## Auslegung

* **Entscheidungen anderer Verwaltungsbehörden:** § 123 Abs 2 nennt nur Gerichte. Lesart 1: Abs 1 erlaubt die eigene Beurteilung nur, solange noch niemand entschieden hat. Lesart 2: Die Behörde bleibt frei; so der VwGH für Abgabenbescheide. Für andere Bescheide ist `gebunden` deshalb `offen`, ebenso für Strafurteile.
* **Ersuchen ohne bestimmte Person (§ 120 Abs 2):** Wann ein allgemeines Ersuchen abgelehnt werden darf, sagt das Gesetz nicht: `offen`.
* **Einsicht nach § 120 Abs 3, wenn das Gericht zuständig ist:** Lesart 1: Der Wortlaut nennt nur Spruchsenatsfälle. Lesart 2: Der höhere Betrag darf die Befugnis nicht nehmen. `offen`.
* **Sechs Monate:** Der Antrag ist nach dem Wortlaut erst „nach Ablauf“ erlaubt, also am Tag danach. Fällt das Ende auf ein Wochenende oder einen Feiertag: Lesart 1 (Modell): Die Wartezeit wird nicht länger, weil bis dahin nichts zu tun ist und eine Verlängerung dem Beschuldigten nur schadet. Lesart 2: § 108 Abs 3 BAO (`NOR12043881`) gilt über § 56 Abs 2 für jede Frist, dann endet sie erst am nächsten Werktag (`wartezeitEndeMitVerschiebung`). Wo sich die Lesarten trennen, zeigt `wartezeit_lesarten`.
* **Einstellung nach § 25 Abs 1:** § 124 Abs 1 nennt diesen Grund nicht eigens. Das Modell behandelt das Absehen „von der weiteren Durchführung“ als Einstellung, wie der VwGH beim Erkenntnis (91/13/0210, siehe `Erkenntnis`).

## Zeitlicher Bereich

* § 117 Abs 2 nannte bis 17. August 1999 „Gebrechlichkeit“ statt „Behinderung“ (`NOR12043147`). Das Einstellungsrecht auf Antrag gibt es seit 1. Jänner 2011 (`NOR40123247`), die Dateneinsicht seit 1. Jänner 2016 (`NOR40173960`). `ablehnung` gilt für Ersuchen seit 1. Jänner 1995 (`NOR12054027`; davor „Bundesinteressen“).
* Dass die Finanzstrafbehörden Daten den Abgabenbehörden „übermitteln“ (§ 120 Abs 5), gilt seit 25. Mai 2018 (`NOR40202640`).

## Nicht modelliert

* Registerabfragen nach § 158 Abs 4 BAO, die Daten nach dem Sicherheitspolizeigesetz im Einzelnen, der Verkehr mit ausländischen Behörden (§ 120 Abs 3 und 4), das abgesonderte Verfahren (§ 149), Rechtsschutz bei Säumnis der Behörde.
* Reine Befugnisse und Folgen ohne weitere Voraussetzung: Beweisaufnahmen „jeder Art“, auch durch andere Dienststellen (§ 119); das Verfahren läuft weiter, wenn der Beschuldigte oder ein Nebenbeteiligter einer Vorladung nicht folgt (§§ 121, 122 Abs 3).
* Was zugezogenen Nebenbeteiligten bekanntzugeben ist (§ 122 Abs 1 Satz 3): Person des Beschuldigten, Tat, bei Verfallsbeteiligten der Gegenstand. Das Gesetz nennt keine Folge, wenn es unterbleibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115 bis 124 FinStrG (Vernehmung, Ladung, Vorführung, Amtshilfe, Nebenbeteiligte, Vorfragen, Einstellung), VwGH 2011/16/0238, Ra 2025/16/0044, 98/13/0089, 91/14/0100, OGH RS0039251 | `ohne_persoenlich_keine_vorfuehrung`, `selbstanzeige_im_zweifel`, `finstrg_vorfragen_beispiele`, `finstrg_einstellungsantrag_beispiele`

namespace AustrianLawLean.FinStrG.Untersuchungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Den Beschuldigten hören (§§ 116 bis 118) -/

/-- Was die Behörde dem Beschuldigten schuldet, bevor sie weiter vorgeht. -/
inductive Anhoerung where
  /-- Vorladung zur Vernehmung oder Aufforderung zur schriftlichen Rechtfertigung (§ 116 Abs 1). -/
  | geboten
  /-- Er wurde schon nach § 83 Abs 3 vernommen; beides darf unterbleiben (§ 116 Abs 2). -/
  | darfUnterbleiben
  /-- Ladung und Aufforderung sind untunlich, Gelegenheit zur Rechtfertigung muss er bekommen (§ 118). -/
  | nurGelegenheit
  | offen
  deriving DecidableEq, Repr

/-- §§ 116, 118: Muss der Beschuldigte geladen oder aufgefordert werden? `untunlich`: Das wäre im Interesse der Wahrheitsfindung untunlich. -/
def anhoerung (schonVernommen : Bool) (untunlich : Wertung) : Anhoerung :=
  if schonVernommen then .darfUnterbleiben
  else match untunlich with
    | .ja => .nurGelegenheit
    | .nein => .geboten
    | .offen => .offen

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_anhoerung_faelle : anhoerung false .nein = .geboten ∧ anhoerung false .ja = .nurGelegenheit ∧ anhoerung false .offen = .offen ∧ ∀ w, anhoerung true w = .darfUnterbleiben := by
  refine ⟨rfl, rfl, rfl, fun w => rfl⟩

/-- § 117 Abs 1: Inhalt der Ladung oder der Aufforderung zur schriftlichen Rechtfertigung. -/
structure Ladung where
  tat : Bool
  strafbestimmung : Bool
  /-- Aufforderung, Beweismittel mitzubringen oder rechtzeitig anzuzeigen. -/
  beweismittel : Bool
  deriving DecidableEq, Repr

/-- § 117 Abs 1: Enthält die Ladung alles? -/
def ladungVollstaendig (l : Ladung) : Bool := l.tat && l.strafbestimmung && l.beweismittel

/-- Beispiele: Jeder Teil muss dabei sein. -/
theorem finstrg_ladung_beispiele :
    ladungVollstaendig ⟨true, true, true⟩ = true ∧ ladungVollstaendig ⟨false, true, true⟩ = false ∧ ladungVollstaendig ⟨true, false, true⟩ = false ∧ ladungVollstaendig ⟨true, true, false⟩ = false := by
  decide

/-- § 117 Abs 2: Darf der ausgebliebene Beschuldigte zwangsweise vorgeführt werden? Voraussetzungen wie beim Zeugen (`Zeugen.vorfuehrung`), dazu muss die Vorladung sein persönliches Erscheinen ausdrücklich gefordert haben. Dass der Eingriff verhältnismäßig sein muss, steht nicht in § 117 Abs 2; das Modell führt es wie in `Zeugen` als Eingabe, weil die Vorführung in die persönliche Freiheit eingreift. `l.entschuldigt`: Krankheit, Behinderung oder ein anderes begründetes Hindernis. -/
def vorfuehrung (persoenlichGefordert : Bool) (l : Zeugen.Vorfuehrungslage) : Wertung := Wertung.und (Wertung.ofBool persoenlichGefordert) (Zeugen.vorfuehrung l)

/-- **Satz:** Ohne ausdrückliche Forderung des persönlichen Erscheinens gibt es keine Vorführung. -/
theorem ohne_persoenlich_keine_vorfuehrung (l : Zeugen.Vorfuehrungslage) : vorfuehrung false l = .nein := by
  cases h : Zeugen.vorfuehrung l <;> simp [vorfuehrung, h, Wertung.ofBool, Wertung.und]

/-- Beispiele zu jeder Voraussetzung. -/
theorem finstrg_beschuldigter_vorfuehrung_beispiele :
    let l := Zeugen.musterVorfuehrung
    vorfuehrung true l = .ja ∧ vorfuehrung true { l with entschuldigt := .ja } = .nein ∧ vorfuehrung true { l with entschuldigt := .offen } = .offen ∧ vorfuehrung true { l with geboten := .nein } = .nein ∧ vorfuehrung true { l with schriftlich := false } = .nein ∧
    vorfuehrung true { l with angedroht := false } = .nein ∧ vorfuehrung true { l with verhaeltnismaessig := .nein } = .nein := by
  decide

/-! ## Amtshilfe (§ 120) -/

/-- Womit die ersuchte Behörde ihre Weigerung begründet (§ 120 Abs 2). Beide Gründe können zugleich vorliegen; einer genügt. -/
structure Weigerung where
  /-- Eine Pflicht zur Geheimhaltung (auch bei automationsunterstützt verarbeiteten Daten) ist ihr gerade auch Abgabenbehörden gegenüber ausdrücklich auferlegt. -/
  geheimGegenAbgabenbehoerden : Bool
  /-- Der Beantwortung stehen überwiegende öffentliche Interessen entgegen. -/
  interessenUeberwiegen : Wertung
  /-- Diese Interessen sind im Einzelnen angeführt und begründet. -/
  begruendet : Bool
  deriving DecidableEq, Repr

/-- § 120 Abs 2: Darf die ersuchte Behörde ablehnen? `bestimmtePerson`: Das Ersuchen betrifft Straftaten einer bestimmten Person. -/
def ablehnung (bestimmtePerson : Bool) (w : Weigerung) : Wertung :=
  if !bestimmtePerson then .offen
  else Wertung.oder (Wertung.ofBool w.geheimGegenAbgabenbehoerden) (Wertung.und w.interessenUeberwiegen (Wertung.ofBool w.begruendet))

/-- Beispiele zu beiden Gründen, auch zugleich: Die gewöhnliche Geheimhaltung genügt nicht, daneben begründete überwiegende Interessen schon. -/
theorem finstrg_amtshilfe_beispiele :
    ablehnung true ⟨false, .nein, false⟩ = .nein ∧ ablehnung true ⟨true, .nein, false⟩ = .ja ∧ ablehnung true ⟨false, .ja, true⟩ = .ja ∧ ablehnung true ⟨false, .ja, false⟩ = .nein ∧
    ablehnung true ⟨false, .nein, true⟩ = .nein ∧ ablehnung true ⟨false, .offen, true⟩ = .offen ∧ ablehnung true ⟨true, .ja, true⟩ = .ja ∧ ablehnung false ⟨false, .nein, false⟩ = .offen := by
  decide

/-- § 120 Abs 3 Satz 2 und 3: Darf die Finanzstrafbehörde in die dort genannten Daten der Sicherheits-, Pass- und Waffenbehörden einsehen? `none` vor 2016. `o`: das zuständige Organ (`Zustaendigkeit.organ`). -/
def dateneinsicht (tag : Datum) (o : Zustaendigkeit.Organ) (erforderlich geheimhaltungUeberwiegt : Wertung) : Option Wertung :=
  if !seit .amtshilfe2016 tag then none
  else
    let fall : Wertung := match o with
      | .spruchsenatWertbetrag => .ja
      | .gericht => .offen
      | .spruchsenatAufAntrag | .finanzstrafbehoerde => .nein
    some (Wertung.und fall (Wertung.und erforderlich (Wertung.nicht geheimhaltungUeberwiegt)))

/-- Beispiele und Grenztag 1. Jänner 2016. -/
theorem finstrg_dateneinsicht_beispiele :
    let d := dateneinsicht ⟨2026, 3, 2⟩
    d .spruchsenatWertbetrag .ja .nein = some .ja ∧ d .spruchsenatWertbetrag .nein .nein = some .nein ∧ d .spruchsenatWertbetrag .ja .ja = some .nein ∧ d .spruchsenatAufAntrag .ja .nein = some .nein ∧ d .finanzstrafbehoerde .ja .nein = some .nein ∧ d .gericht .ja .nein = some .offen ∧
    dateneinsicht ⟨2015, 12, 31⟩ .spruchsenatWertbetrag .ja .nein = none ∧ dateneinsicht ⟨2016, 1, 1⟩ .spruchsenatWertbetrag .ja .nein = some .ja := by
  decide +kernel

/-! ## Nebenbeteiligte (§ 122) -/

/-- Wer als Nebenbeteiligter in Frage kommt. -/
inductive Nebenbeteiligter where
  | verfallsbeteiligter
  /-- `inAnspruch`: Seine Haftung soll in Anspruch genommen werden. -/
  | haftungsbeteiligter (inAnspruch : Bool)
  deriving DecidableEq, Repr

/-- Was mit ihm im Verfahren gegen den Beschuldigten geschieht. -/
inductive Zuziehung where
  | zuzuziehen
  /-- Für ihn ist ein Kurator zu bestellen. -/
  | kurator
  /-- Er wird nicht zugezogen. -/
  | nicht
  /-- Die Behörde darf von der Zuziehung absehen; dann entscheidet ein abgesondertes Verfahren über seine Sache (§§ 122 Abs 2, 149). -/
  | darfVorbehalten
  | offen
  deriving DecidableEq, Repr

/-- § 122 Abs 1 und 2. `dienlich`: Das Absehen scheint dienlich, um Verzögerungen, Erschwerungen oder eine längere Haft zu vermeiden; `wichtig`: Die Wichtigkeit der Sache erfordert einen Kurator. -/
def zuziehung (n : Nebenbeteiligter) (aufenthaltBekannt : Bool) (dienlich wichtig : Wertung) : Zuziehung :=
  if n = .haftungsbeteiligter false then .nicht
  else match dienlich with
    | .ja => .darfVorbehalten
    | .offen => .offen
    | .nein =>
      if aufenthaltBekannt then .zuzuziehen
      else match wichtig with
        | .ja => .kurator
        | .nein => .nicht
        | .offen => .offen

/-- Beispiele zu jedem Ausgang. -/
theorem finstrg_zuziehung_beispiele :
    zuziehung .verfallsbeteiligter true .nein .nein = .zuzuziehen ∧ zuziehung (.haftungsbeteiligter true) true .nein .nein = .zuzuziehen ∧ zuziehung (.haftungsbeteiligter false) true .nein .ja = .nicht ∧ zuziehung .verfallsbeteiligter false .nein .ja = .kurator ∧
    zuziehung .verfallsbeteiligter false .nein .nein = .nicht ∧ zuziehung .verfallsbeteiligter false .nein .offen = .offen ∧ zuziehung .verfallsbeteiligter true .ja .nein = .darfVorbehalten ∧ zuziehung .verfallsbeteiligter true .offen .nein = .offen := by
  decide

/-! ## Vorfragen (§ 123) -/

/-- Was zu einer Frage, von der das Finanzstrafverfahren abhängt, schon vorliegt. -/
inductive Vorentscheidung where
  /-- Noch keine Entscheidung. -/
  | keine
  /-- Rechtskräftiger Abgabenbescheid. -/
  | abgabenbescheid
  /-- Bescheid einer anderen Verwaltungsbehörde. -/
  | andererBescheid
  /-- Gerichtsentscheidung über eine privatrechtliche Frage; `amtswegig`: Das Gericht hatte den Sachverhalt von Amts wegen zu ermitteln. -/
  | privatrecht (amtswegig : Bool)
  /-- Urteil eines Strafgerichtes. -/
  | strafurteil
  deriving DecidableEq, Repr

/-- § 123 mit VwGH 2011/16/0238: Ist die Finanzstrafbehörde an die Entscheidung gebunden? -/
def gebunden : Vorentscheidung → Wertung
  | .keine | .abgabenbescheid | .privatrecht false => .nein
  | .privatrecht true => .ja
  | .andererBescheid | .strafurteil => .offen

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_vorfragen_beispiele : gebunden .keine = .nein ∧ gebunden .abgabenbescheid = .nein ∧ gebunden (.privatrecht false) = .nein ∧ gebunden (.privatrecht true) = .ja ∧ gebunden .andererBescheid = .offen ∧ gebunden .strafurteil = .offen := by
  decide

/-! ## Einstellung (§ 124 Abs 1) -/

/-- § 124 Abs 1 Satz 1 mit § 82 Abs 3 lit b bis e und § 25 Abs 1: Ist das Strafverfahren einzustellen? `nichtErweisbar`: Nach den Ergebnissen kann die Tat nicht erwiesen werden. `geringfuegig`: Das Verschulden ist geringfügig, und die Tat hatte keine oder nur unbedeutende Folgen (`Wertung.und` der beiden Eingaben von `Bemessung.absehenVonStrafe`). Aus `p` zählen die Gründe der lit b bis e samt einer wirksamen Selbstanzeige; die Prognose der lit a wird durch `nichtErweisbar` ersetzt. -/
def einstellen (nichtErweisbar geringfuegig : Wertung) (p : Einleitung.Pruefung) : Wertung :=
  Wertung.oder nichtErweisbar <| Wertung.oder geringfuegig (Wertung.oder p.selbstanzeige (Einleitung.andererGrund { p with nichtErweislich := .nein }))

/-- Beispiele zu jedem Grund; war die Prognose zu Beginn ungewiss, schadet das nicht mehr. -/
theorem finstrg_einstellung_beispiele :
    let p := Einleitung.musterPruefung
    einstellen .nein .nein p = .nein ∧ einstellen .nein .ja p = .ja ∧ einstellen .nein .offen p = .offen ∧ einstellen .ja .nein p = .ja ∧ einstellen .offen .nein p = .offen ∧ einstellen .nein .nein { p with keinFinanzvergehen := .ja } = .ja ∧ einstellen .nein .nein { p with nichtStrafbar := .ja } = .ja ∧ einstellen .nein .nein { p with selbstanzeige := .ja } = .ja ∧
    einstellen .nein .nein { p with verfolgungshindernis := .ja } = .ja ∧ einstellen .nein .nein { p with imAuslandBestraft := true } = .ja ∧ einstellen .nein .nein { p with imAuslandBestraft := true, hierStrenger := .ja } = .nein ∧ einstellen .nein .nein { p with nichtErweislich := .ja } = .nein := by
  decide

/-- **Satz:** Muss die Behörde nach § 25 Abs 1 von der Strafe absehen (`Bemessung.absehenVonStrafe`), mit oder ohne Verwarnung, ist das Verfahren einzustellen, was sonst auch vorliegt. -/
theorem absehen_heisst_einstellen (n verschulden folgen verwarnung : Wertung) (p : Einleitung.Pruefung)
    (h : Bemessung.absehenVonStrafe verschulden folgen verwarnung = .absehen ∨ Bemessung.absehenVonStrafe verschulden folgen verwarnung = .absehenMitVerwarnung) : einstellen n (Wertung.und verschulden folgen) p = .ja := by
  have h' : Wertung.und verschulden folgen = .ja := by
    revert h
    cases verschulden <;> cases folgen <;> cases verwarnung <;> decide
  rw [h']
  cases n <;> simp [einstellen, Wertung.oder]

/-- **Befund:** Ist ungewiss, ob die Selbstanzeige wirkt, wird das Verfahren trotzdem eingeleitet; ob es einzustellen ist, bleibt bis zur Klärung offen. -/
theorem selbstanzeige_im_zweifel :
    let p := { Einleitung.musterPruefung with selbstanzeige := .offen }
    Einleitung.folge p = .einleiten ∧ einstellen .nein .nein p = .offen := by
  decide

/-- § 124 Abs 1 Satz 4: Ab welchem Tag darf der Beschuldigte die Einstellung beantragen? Sechs Monate müssen ab der Einleitung abgelaufen sein, nach einer Entscheidung über einen früheren Antrag ab deren Rechtskraft. -/
def wartezeitEnde (einleitung : Datum) (fruehereEntscheidung : Option Datum) : Datum := Datum.plusMonate (fruehereEntscheidung.getD einleitung) 6

/-- Gegenlesart: Ende der Wartezeit, wenn § 108 Abs 3 BAO es von einem freien Tag auf den nächsten Werktag verschiebt. -/
def wartezeitEndeMitVerschiebung (k : AVG.Fristen.Kalender) (einleitung : Datum) (fruehereEntscheidung : Option Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.monate 6) (fruehereEntscheidung.getD einleitung))

/-- Wo sich die Lesarten trennen: Einleitung am 5. März 2026, sechs Monate enden am Samstag, 5. September; mit Verschiebung erst am Montag, 7. September. Bei Einleitung am 2. März enden sie nach beiden am Mittwoch, 2. September. -/
theorem wartezeit_lesarten :
    wartezeitEnde ⟨2026, 3, 5⟩ none = ⟨2026, 9, 5⟩ ∧ wartezeitEndeMitVerschiebung AVG.Fristen.kalender2026 ⟨2026, 3, 5⟩ none = ⟨2026, 9, 7⟩ ∧ wartezeitEnde ⟨2026, 3, 2⟩ none = ⟨2026, 9, 2⟩ ∧ wartezeitEndeMitVerschiebung AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ none = ⟨2026, 9, 2⟩ := by
  decide +kernel

/-- § 124 Abs 1 Satz 4 und 6: Darf der Beschuldigte heute die Einstellung beantragen? Nach Abschluss des Untersuchungsverfahrens nicht mehr; unerledigte Anträge sind dann gegenstandslos. `none` vor 2011. -/
def antragErlaubt (heute einleitung : Datum) (fruehereEntscheidung : Option Datum) (abgeschlossen : Bool) : Option Bool :=
  if !seit .novelle2011 heute then none
  else some (!abgeschlossen && Datum.lt (wartezeitEnde einleitung fruehereEntscheidung) heute)

/-- Beispiele: Einleitung am 2. März 2026, Antrag ab 3. September; nach einer am 10. September rechtskräftigen Abweisung wieder ab 11. März 2027. Grenztag 1. Jänner 2011. -/
theorem finstrg_einstellungsantrag_beispiele :
    let e : Datum := ⟨2026, 3, 2⟩
    antragErlaubt ⟨2026, 9, 2⟩ e none false = some false ∧ antragErlaubt ⟨2026, 9, 3⟩ e none false = some true ∧ antragErlaubt ⟨2026, 9, 3⟩ e none true = some false ∧ antragErlaubt ⟨2027, 3, 10⟩ e (some ⟨2026, 9, 10⟩) false = some false ∧
    antragErlaubt ⟨2027, 3, 11⟩ e (some ⟨2026, 9, 10⟩) false = some true ∧ antragErlaubt ⟨2010, 12, 31⟩ ⟨2010, 1, 4⟩ none false = none ∧ antragErlaubt ⟨2011, 1, 1⟩ ⟨2010, 1, 4⟩ none false = some true := by
  decide +kernel

/-- Entscheidungen über die Einstellung im Untersuchungsverfahren. -/
inductive Erledigung where
  | einstellung
  /-- Der Antrag des Beschuldigten wird abgewiesen. -/
  | abweisung
  deriving DecidableEq, Repr

/-- § 124 Abs 1 Satz 3, 5 und 6: Ist gegen den Bescheid eine Beschwerde möglich? Nach Abschluss des Untersuchungsverfahrens ist sie gegenstandslos. -/
def beschwerdeMoeglich (e : Erledigung) (abgeschlossen : Bool) : Bool := decide (e = .abweisung) && !abgeschlossen

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_einstellung_beschwerde : beschwerdeMoeglich .einstellung false = false ∧ beschwerdeMoeglich .einstellung true = false ∧ beschwerdeMoeglich .abweisung false = true ∧ beschwerdeMoeglich .abweisung true = false := by
  decide

/-! ## Amtsbeauftragter (§ 124 Abs 2) -/

/-- § 124 Abs 2 Satz 1: Ist ein Amtsbeauftragter zu bestellen? Immer, wenn ein Spruchsenat entscheidet, auch auf Antrag. -/
def amtsbeauftragterNoetig : Zustaendigkeit.Organ → Bool
  | .spruchsenatWertbetrag | .spruchsenatAufAntrag => true
  | .finanzstrafbehoerde | .gericht => false

/-- § 124 Abs 2 Satz 4: Mindestinhalt seiner Stellungnahme. -/
structure Stellungnahme where
  tatbeschreibung : Bool
  strafvorschrift : Bool
  wertbetrag : Bool
  beweismittel : Bool
  deriving DecidableEq, Repr

/-- § 124 Abs 2 Satz 4: Ist die Stellungnahme vollständig? -/
def stellungnahmeVollstaendig (s : Stellungnahme) : Bool := s.tatbeschreibung && s.strafvorschrift && s.wertbetrag && s.beweismittel

/-- Ausgewiesen (alle Organe) und Beispiele zu jedem Teil. -/
theorem finstrg_amtsbeauftragter_beispiele :
    [Zustaendigkeit.Organ.spruchsenatWertbetrag, .spruchsenatAufAntrag, .finanzstrafbehoerde, .gericht].map amtsbeauftragterNoetig = [true, true, false, false] ∧ stellungnahmeVollstaendig ⟨true, true, true, true⟩ = true ∧ stellungnahmeVollstaendig ⟨false, true, true, true⟩ = false ∧
    stellungnahmeVollstaendig ⟨true, false, true, true⟩ = false ∧ stellungnahmeVollstaendig ⟨true, true, false, true⟩ = false ∧ stellungnahmeVollstaendig ⟨true, true, true, false⟩ = false := by
  decide

end AustrianLawLean.FinStrG.Untersuchungsverfahren

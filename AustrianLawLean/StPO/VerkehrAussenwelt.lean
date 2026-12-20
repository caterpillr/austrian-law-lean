import AustrianLawLean.StPO.VollzugUntersuchungshaft
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Verkehr der Untersuchungshäftlinge mit der Außenwelt und Zuständigkeit für Entscheidungen (§§ 188, 189 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 188 (`NOR40189440`), § 189 (`NOR40189441`).

Das Modul rechnet, **wann angehaltene Beschuldigte Besuche empfangen** und welches **Mindestmaß** ihnen zusteht (§ 188 Abs 1), **wann Gespräche überwacht, Besuche untersagt oder abgebrochen werden dürfen**,
**wann sie schriftlich verkehren und telefonieren und wann Schreiben zurückzuhalten sind** (Abs 2), **dass der Verkehr mit dem Verteidiger nicht überwacht wird** (Abs 3) sowie, in § 189,
**wer was entscheidet** (Staatsanwaltschaft im Ermittlungsverfahren, Gericht im Hauptverfahren, Anstaltsleiter im Übrigen), **wann die Überwachung unterbleiben darf**, **wer vor den Entscheidungen zu hören ist** und **was mitzuteilen ist**.
Den Vollzug im Übrigen (§§ 182 bis 187) rechnet `StPO.VollzugUntersuchungshaft`.

Zitate:
* **§ 188 StPO:**
  * § 188 Abs 1 Satz 1: „Angehaltene Beschuldigte dürfen Besuche innerhalb der festgesetzten Besuchszeiten so oft und in dem zeitlichen Ausmaß empfangen, als die Abwicklung ohne unvertretbaren Aufwand gewährleistet werden kann.“
  * § 188 Abs 1 Satz 2: „Im Übrigen gelten für den Empfang von Besuchen die §§ 85 bis 87 und 93 bis 96 StVG sinngemäß mit folgenden Maßgaben:“
  * § 188 Abs 1 Z 1: „Beschuldigten darf nicht verwehrt werden, wenigstens zweimal in jeder Woche einen Besuch in der Dauer von mindestens einer halben Stunde zu empfangen,“
  * § 188 Abs 1 Z 2: „auf den Inhalt des zwischen einem Beschuldigten und einem Besucher geführten Gesprächs hat sich die Überwachung nur zu erstrecken, wenn dies die Staatsanwaltschaft zur Sicherung des Haftzwecks oder der Anstaltsleiter zur Aufrechterhaltung der Sicherheit in der Anstalt anordnet,“
  * § 188 Abs 1 Z 3: „der Besuch bestimmter Personen, von denen eine Gefährdung des Zweckes der Untersuchungshaft oder der Sicherheit der Anstalt zu befürchten ist, kann untersagt oder abgebrochen werden.“
  * § 188 Abs 2 Satz 1: „Angehaltene Beschuldigte sind berechtigt, auf eigene Kosten mit anderen Personen und Stellen schriftlich zu verkehren und zu telefonieren, es sei denn, dass durch den außerordentlichen Umfang des Brief- oder Telefonverkehrs die Überwachung beeinträchtigt wird.“
  * § 188 Abs 2 Satz 2: „In diesem Fall sind diejenigen Beschränkungen anzuordnen, die für eine einwandfreie Überwachung notwendig sind.“
  * § 188 Abs 2 Satz 3: „Schreiben, von denen eine Beeinträchtigung des Haftzweckes zu befürchten ist, sind zurückzuhalten, soweit sich nicht aus den Bestimmungen der §§ 90a bis 90b und 96a des Strafvollzugsgesetzes über den schriftlichen Verkehr mit Behörden und Rechtsbeiständen etwas anderes ergibt.“
  * § 188 Abs 2 Satz 4: „Schreiben angehaltener Beschuldigter an einen inländischen allgemeinen Vertretungskörper, ein inländisches Gericht, eine andere inländische Behörde oder an Organe der Europäischen Union sowie an den Europäischen Gerichtshof für Menschenrechte dürfen in keinem Fall zurückgehalten werden.“
  * § 188 Abs 2 Satz 5: „Für die Überwachung des Inhalts von Telefongesprächen gilt Abs. 1 Z 2.“
  * § 188 Abs 3: „Für die Überwachung des mündlichen und schriftlichen Verkehrs des angehaltenen Beschuldigten mit seinem Verteidiger gilt § 59 Abs. 3.“
* **§ 189 StPO:**
  * § 189 Abs 1 Satz 1: „Die Entscheidung darüber, mit welchen Personen angehaltene Beschuldigte schriftlich und telefonisch verkehren und welche Besuche sie empfangen dürfen, die Überwachung ihres Brief- und Telefonverkehrs und ihrer Besuche sowie alle übrigen Anordnungen und Entscheidungen, die sich auf den Verkehr der angehaltenen Beschuldigten mit der Außenwelt (§§ 86 bis 100 des Strafvollzugsgesetzes) beziehen, stehen, mit Ausnahme der Überwachung der Paketsendungen, im Ermittlungsverfahren der Staatsanwaltschaft, im Hauptverfahren dem Gericht zu.“
  * § 189 Abs 1 Satz 2: „Von der Überwachung des Brief- und Telefonverkehrs darf nur insoweit abgesehen werden, als davon keine Beeinträchtigung des Haftzweckes zu befürchten ist.“
  * § 189 Abs 2: „Die Entscheidungen nach § 16 Abs. 2 Z 4 und 5 des Strafvollzugsgesetzes stehen dem für die Entscheidung über die Verhängung und Fortsetzung der Untersuchungshaft zuständigen Gericht zu.“
  * § 189 Abs 3 Satz 1: „Im Übrigen stehen alle Anordnungen und Entscheidungen hinsichtlich der Anhaltung in Untersuchungshaft dem Anstaltsleiter oder dem von diesem dazu bestellten Vollzugsbediensteten zu.“
  * § 189 Abs 3 Satz 2: „Vor jeder Entscheidung nach den §§ 185 Abs. 2, 186 Abs. 2 und 187 Abs. 1 ist im Ermittlungsverfahren die Staatsanwaltschaft, nach Einbringung der Anklage das Gericht zu hören.“
  * § 189 Abs 3 Satz 3: „Ordnungswidrigkeiten, die von angehaltenen Beschuldigten begangen wurden, sind der Staatsanwaltschaft und dem Gericht mitzuteilen.“
  * § 189 Abs 3 Satz 4: „Das gleiche gilt von Vorfällen, von denen eine Beeinträchtigung der Haftzwecke zu befürchten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 188: 13 Treffer (10 gelesen), § 189: 1 Treffer (gelesen). Nicht abgefragt: VwGH und VfGH.

* **OLG Graz RG0000115** (`ECLI:AT:OLG0639:2014:RG0000115`, 10Bs85/14x; 2014-04-10; zu § 188 Abs 1 Z 2 und Abs 2 Satz 5): »Wird der Zweck der Untersuchungshaft durch die telefonische Kontaktaufnahme eines angehaltenen Beschuldigten mit einem bestimmten Telefonanschluss gefährdet, so ist ungeachtet des Wortlautes des § 188 Abs 1 Z 2 StPO die Untersagung dieses Verkehrs mit der Außenwelt zulässig, sofern die Beschränkung im angemessenen Verhältnis zum Gewicht der Straftat, zum Grad des Verdachts und zum angestrebten Erfolg steht.«
  Gerechnet in `telefonkontaktUntersagbar`: ‚Ungeachtet des Wortlautes des § 188 Abs 1 Z 2‘ ist die Untersagung des Verkehrs zulässig, wenn der Haftzweck gefährdet wird und die Beschränkung verhältnismäßig ist; sie ist hinreichend, kein Ausschluss anderer Fälle. Der Rechtssatz stammt vom OLG Graz (zweite Instanz) von 2014.

Gelesen und nicht übernommen:
* RS0060991 (OGH): Gegenstand der Grundrechtsbeschwerde (strafgerichtliche Entscheidung, die die Verhängung oder Aufrechterhaltung der Haft betrifft); gehört zum Grundrechtsbeschwerdegesetz.
* RS0097783 (OGH, Disziplinarsache, erste Entscheidung 1979): Gespräche mit Beamten des sozialen Betreuungsdienstes unterliegen nicht der ‚richterlichen Entscheidung gemäß § 188 Abs 1‘, wohl aber, wenn der Beamte einen Kontakt mit der Außenwelt herstellt. Der Rechtssatz geht vom früheren Entscheidungsträger (Richter statt Staatsanwaltschaft nach § 189 Abs 1) aus und zählt den sozialen Dienst nicht zu den Besuchern; ob ein Kontakt Besuch oder mittelbarer Verkehr ist, ist Wertung des Einzelfalls und nicht gerechnet. RS0097793 (OGH, 1979): ‚Besuch‘ ist nur das Aufsuchen durch andere als mit dem Haftvollzug befasste Personen; frühere Fassung, Inhalt durch RS0097783 gedeckt.
* RI0000132 (OLG Innsbruck): Haftunterbrechung nach ‚§ 188 Abs 1 iVm § 99 StVG‘ bei Fortdauer der Haftgründe unvorstellbar; Beschwerde gegen Entscheidungen des Vorsitzenden unzulässig; nennt den Entscheidungsträger und die Bestimmungen der früheren Zählung (der Vorsitzende als Einzelrichter, Haftunterbrechung heute nicht in § 188).
* RW0000234 (OLG Wien): richterliche Überwachung des Briefverkehrs unter Beachtung des § 90b StVG und der ‚§§ 187 Abs 1 und 2, 188 Abs 1‘ in der früheren Zählung; das Öffnen von Schreiben an öffentliche Stellen nur unter engen Voraussetzungen. Frühere Zählung und früherer Entscheidungsträger; die Voraussetzungen des § 90b StVG sind im Modell nicht gerechnet.
* RS0075298, RS0075277 (OGH, 1992): Briefzensur und Verwertung der Kopien sind mit Art 8 MRK vereinbar; nennen ‚§ 187 aF‘ und ‚§§ 187, 188 nF‘ in früherer Zählung; Auslegung der MRK, keine Rechenregel.
* RS0097826, RS0097824 (OGH, 1979): zu Äußerung des Untersuchungsrichters und Anstaltsleiters (‚im Abs 3 des § 188‘); früherer Entscheidungsträger und frühere Fassung.
* RS0059638 (OGH): Gefangenhausvisitationen des Vorsitzenden als Justizverwaltungsorgan nach ‚§ 189 StPO, § 621 Geo‘ begründen keine Befangenheit; frühere Fassung des § 189 mit anderem Inhalt.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚So oft … als … gewährleistet werden kann‘ (§ 188 Abs 1 Satz 1):** Das Recht besteht, soweit die Abwicklung ohne unvertretbaren Aufwand möglich ist (`besteht` bei erfüllter Bedingung, sonst `ausgeschlossen`).
* **‚Wenigstens zweimal in jeder Woche … mindestens einer halben Stunde‘ (Abs 1 Z 1):** Ein Mindestanspruch, unabhängig von der gewünschten Dauer: Das Modell schließt die Verwehrung aus, solange in der Woche weniger als zwei Besuche stattgefunden haben. Wer länger als eine halbe Stunde besuchen will, darf ebenso nicht ganz abgewiesen werden; die halbe Stunde ist ein Mindestmaß, keine Obergrenze des Anspruchs. Für weitere Besuche und für die Dauer darüber hinaus regelt Satz 1.
* **‚Nur zu erstrecken, wenn … anordnet‘ (Abs 1 Z 2):** notwendige Bedingung: Ohne Anordnung der Staatsanwaltschaft (Haftzweck) oder des Anstaltsleiters (Sicherheit) darf sich die Überwachung nicht auf den Inhalt erstrecken; mit Anordnung sagt der Satz nichts über die Zulässigkeit (`nichtGeregelt`).
* **‚Kann untersagt oder abgebrochen werden‘ (Abs 1 Z 3):** Befugnis, hinreichend: bei zu befürchtender Gefährdung `besteht`, sonst `nichtGeregelt`.
* **‚In keinem Fall zurückgehalten‘ (Abs 2 Satz 4):** Das Verbot geht dem Zurückhalten nach Satz 3 vor.
* **‚Soweit im Ermittlungsverfahren … im Hauptverfahren‘ (§ 189 Abs 1 Satz 1) und ‚nach Einbringung der Anklage‘ (Abs 3 Satz 2):** Die beiden Absätze nennen verschiedene Abgrenzungen; das Modell folgt je dem Wortlaut (`Verfahrensabschnitt` in Abs 1, ‚Anklage eingebracht‘ in Abs 3 Satz 2).

## Befunde

* **Besuche (`besuch_beispiele`):** Das Mindestmaß (zwei Besuche je Woche zu mindestens 30 Minuten) ist ausgeschlossen zu verwehren; Überwachung nur auf Anordnung; Untersagung bei Gefährdung.
* **Schriftlicher Verkehr (`schriftverkehr_beispiele`):** Berechtigung bei nicht beeinträchtigter Überwachung; Zurückhalten bei befürchteter Beeinträchtigung des Haftzwecks, nie bei Schreiben an Gerichte, Behörden, Organe der Europäischen Union und den EGMR; der Verteidigerverkehr wird nicht überwacht (§ 59 Abs 3).
* **Telefon (`telefon_verkehr_beispiele`):** Die Überwachung folgt Abs 1 Z 2; die Untersagung eines gefährdenden Kontakts bei Verhältnismäßigkeit ist zulässig (RG0000115).
* **Zuständigkeit (`zustaendigkeit_verkehr_beispiele`):** Staatsanwaltschaft im Ermittlungsverfahren, Gericht im Hauptverfahren (außer Paketüberwachung), Gericht nach § 16 Abs 2 Z 4 und 5 StVG, Anstaltsleiter im Übrigen; Anhörung; Mitteilungen.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 34 Mutanten, 32 gültig, 30 getötet, 2 überlebt, 2 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Voraussetzungen der §§ 85 bis 87, 90a, 90b, 93 bis 96a StVG im Einzelnen (Verweise auf das Strafvollzugsgesetz, Inhalt des Verkehrs mit Behörden und Rechtsbeiständen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 188, 189 StPO, OLG Graz RG0000115 | `besuch_beispiele`, `schriftverkehr_beispiele`, `telefon_verkehr_beispiele`, `zustaendigkeit_verkehr_beispiele`

namespace AustrianLawLean.StPO.VerkehrAussenwelt

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VollzugUntersuchungshaft (rechtSoweit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 188 Abs 1: Besuche -/

/-- § 188 Abs 1 Satz 1: Angehaltene Beschuldigte dürfen Besuche innerhalb der festgesetzten Besuchszeiten so oft und in dem zeitlichen Ausmaß empfangen, als die Abwicklung ohne unvertretbaren Aufwand gewährleistet werden kann: Das Recht (`besteht`) besteht innerhalb der Besuchszeiten, wenn der Aufwand nicht unvertretbar ist (Kleene-„und“); sonst `ausgeschlossen`, bei offener Wertung `offen`.
    * @key p188/abs1/satz1 -/
def besuchErlaubt (innerhalbDerBesuchszeiten : Bool) (aufwandUnvertretbar : Wertung) : Ausgang :=
  rechtSoweit (Wertung.und (Wertung.ofBool innerhalbDerBesuchszeiten) (Wertung.nicht aufwandUnvertretbar))

/-- § 188 Abs 1 Satz 2: Im Übrigen gelten für den Empfang von Besuchen die §§ 85 bis 87 und 93 bis 96 StVG sinngemäß mit den Maßgaben der Z 1 bis 3: `besteht` für alles, was die Maßgaben nicht abweichend regeln; wo eine Maßgabe abweichend regelt, sagt die Verweisung dazu nichts (`nichtGeregelt`; es gilt die Maßgabe, kein Ausschluss), bei offener Wertung `offen`. Dieselbe Rechnung wie bei § 182 Abs 4 und Abs 5 (`StPO.VollzugUntersuchungshaft.strafvollzugsgesetzGilt`, `StPO.VollzugUntersuchungshaft.vollzugsbestimmungenGelten`).
    * @key p188/abs1/satz2 -/
def strafvollzugsgesetzGiltBeiBesuchen (massgabeRegeltAbweichend : Wertung) : Ausgang :=
  match massgabeRegeltAbweichend with
  | .nein => .besteht
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- § 188 Abs 1 Z 1: Beschuldigten darf nicht verwehrt werden, wenigstens zweimal in jeder Woche einen Besuch in der Dauer von mindestens einer halben Stunde zu empfangen: Die Verwehrung ist `ausgeschlossen`, solange in der Woche weniger als zwei Besuche stattgefunden haben; die gewünschte Dauer spielt keine Rolle (die halbe Stunde ist ein Mindestmaß des Anspruchs, keine Bedingung dafür). Sonst sagt die Ziffer nichts (`nichtGeregelt`; Satz 1 gilt).
    * @key p188/abs1/z1 -/
def verwehrungDesMindestbesuchs (besucheInDerWoche : Nat) : Ausgang :=
  if besucheInDerWoche < 2 then .ausgeschlossen else .nichtGeregelt

/-- Wer die Überwachung des Gesprächsinhalts anordnen kann. -/
inductive Anordnender where
  | staatsanwaltschaft
  | anstaltsleiter
  | andere
  deriving DecidableEq, Repr

/-- § 188 Abs 1 Z 2 (und Abs 2 Satz 5 für Telefongespräche): Auf den Inhalt des zwischen einem Beschuldigten und einem Besucher geführten Gesprächs hat sich die Überwachung nur zu erstrecken, wenn dies die Staatsanwaltschaft zur Sicherung des Haftzwecks oder der Anstaltsleiter zur Aufrechterhaltung der Sicherheit in der Anstalt anordnet. Notwendige Bedingung (‚nur‘): Fehlt die Anordnung einer dieser Stellen oder der jeweilige Zweck (Wertung), `ausgeschlossen`; sonst `nichtGeregelt`; bei offener Wertung `offen`.
    * @key p188/abs1/z2
    * @key p188/abs2/satz5 -/
def inhaltsueberwachung (a : Anordnender) (haftzweckGesichert sicherheitDerAnstalt : Wertung) : Ausgang :=
  match a with
  | .staatsanwaltschaft => vonWertungNotwendig haftzweckGesichert
  | .anstaltsleiter => vonWertungNotwendig sicherheitDerAnstalt
  | .andere => .ausgeschlossen

/-- § 188 Abs 1 Z 3: Der Besuch bestimmter Personen, von denen eine Gefährdung des Zweckes der Untersuchungshaft oder der Sicherheit der Anstalt zu befürchten ist, kann untersagt oder abgebrochen werden. Hinreichend (Befugnis): bei Gefährdung (Wertung) `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p188/abs1/z3 -/
def besuchUntersagbar (gefaehrdungZuBefuerchten : Wertung) : Ausgang :=
  vonWertungHinreichend gefaehrdungZuBefuerchten

/-- RG0000115 (OLG Graz): Wird der Zweck der Untersuchungshaft durch die telefonische Kontaktaufnahme mit einem bestimmten Telefonanschluss gefährdet, so ist ungeachtet des Wortlautes des § 188 Abs 1 Z 2 die Untersagung dieses Verkehrs zulässig, sofern die Beschränkung im angemessenen Verhältnis zum Gewicht der Straftat, zum Grad des Verdachts und zum angestrebten Erfolg steht. Hinreichend: Gefährdung und Verhältnismäßigkeit (Kleene-„und“) ergeben `besteht`, sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p188/abs2/satz5
    * Rechtsprechung zu § 188 Abs 1 Z 2 und Abs 2 Satz 5 (RG0000115). -/
def telefonkontaktUntersagbar (zweckGefaehrdet beschraenkungVerhaeltnismaessig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und zweckGefaehrdet beschraenkungVerhaeltnismaessig)

/-! ## § 188 Abs 2 und 3: Schriftlicher Verkehr, Telefon, Verteidiger -/

/-- § 188 Abs 2 Satz 1: Angehaltene Beschuldigte sind berechtigt, auf eigene Kosten mit anderen Personen und Stellen schriftlich zu verkehren und zu telefonieren, es sei denn, dass durch den außerordentlichen Umfang des Brief- oder Telefonverkehrs die Überwachung beeinträchtigt wird: Ohne Beeinträchtigung `besteht` das Recht; bei Beeinträchtigung entfällt es nicht ganz (Satz 2 ordnet Beschränkungen an), daher `nichtGeregelt`; bei offener Wertung `offen`.
    * @key p188/abs2/satz1 -/
def schriftlichUndTelefonischVerkehren (umfangBeeintraechtigtUeberwachung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht umfangBeeintraechtigtUeberwachung)

/-- § 188 Abs 2 Satz 2: In diesem Fall (außerordentlicher Umfang beeinträchtigt die Überwachung) sind diejenigen Beschränkungen anzuordnen, die für eine einwandfreie Überwachung notwendig sind: Pflicht (`besteht`) bei Beeinträchtigung; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p188/abs2/satz2 -/
def beschraenkungenAnzuordnen (umfangBeeintraechtigtUeberwachung : Wertung) : Ausgang :=
  vonWertungHinreichend umfangBeeintraechtigtUeberwachung

/-- Die Empfänger von Schreiben angehaltener Beschuldigter (§ 188 Abs 2 Satz 4). -/
inductive Empfaenger where
  | allgemeinerVertretungskoerperImInland
  | gerichtImInland
  | behoerdeImInland
  | organDerEuropaeischenUnion
  | europaeischerGerichtshofFuerMenschenrechte
  | andere
  deriving DecidableEq, Repr

/-- § 188 Abs 2 Satz 4: Schreiben an einen inländischen allgemeinen Vertretungskörper, ein inländisches Gericht, eine andere inländische Behörde oder an Organe der Europäischen Union sowie an den Europäischen Gerichtshof für Menschenrechte dürfen in keinem Fall zurückgehalten werden (`ausgeschlossen`); für andere Empfänger sagt der Satz nichts (`nichtGeregelt`).
    * @key p188/abs2/satz4 -/
def zurueckhaltenVerboten : Empfaenger → Ausgang
  | .andere => .nichtGeregelt
  | _ => .ausgeschlossen

/-- § 188 Abs 2 Satz 3: Schreiben, von denen eine Beeinträchtigung des Haftzweckes zu befürchten ist, sind zurückzuhalten, soweit sich nicht aus §§ 90a bis 90b und 96a StVG über den schriftlichen Verkehr mit Behörden und Rechtsbeiständen etwas anderes ergibt. Ein Verbot nach Satz 4 geht vor (`ausgeschlossen`). Sonst Pflicht (`besteht`) bei befürchteter Beeinträchtigung, wenn das Strafvollzugsgesetz nichts anderes bestimmt; `nichtGeregelt` ohne Beeinträchtigung oder bei abweichender Bestimmung; bei offener Wertung `offen`.
    * @key p188/abs2/satz3 -/
def schreibenZurueckzuhalten (e : Empfaenger) (beeintraechtigungDesHaftzwecksZuBefuerchten : Wertung) (strafvollzugsgesetzBestimmtAnderes : Bool) : Ausgang :=
  if zurueckhaltenVerboten e = .ausgeschlossen then .ausgeschlossen
  else if strafvollzugsgesetzBestimmtAnderes then .nichtGeregelt
  else vonWertungHinreichend beeintraechtigungDesHaftzwecksZuBefuerchten

/-- Mit wem der Beschuldigte verkehrt (§ 188 Abs 3). -/
inductive Gespraechspartner where
  | verteidiger
  | andere
  deriving DecidableEq, Repr

/-- § 188 Abs 3 mit § 59 Abs 3: Für die Überwachung des mündlichen und schriftlichen Verkehrs mit dem Verteidiger gilt § 59 Abs 3: Der Beschuldigte kann sich mit seinem Verteidiger verständigen, ohne dabei überwacht zu werden (`ausgeschlossen` ist die Überwachung). Für andere Gesprächspartner gilt Abs 1 Z 2 (`inhaltsueberwachung`).
    * @key p188/abs3 -/
def verkehrUeberwachbar (partner : Gespraechspartner) (a : Anordnender) (haftzweckGesichert sicherheitDerAnstalt : Wertung) : Ausgang :=
  match partner with
  | .verteidiger => .ausgeschlossen
  | .andere => inhaltsueberwachung a haftzweckGesichert sicherheitDerAnstalt

/-! ## § 189: Zuständigkeit für Entscheidungen -/

/-- Wer entscheidet. -/
inductive Entscheider where
  | staatsanwaltschaft
  | gericht
  | anstaltsleiter
  | andere
  deriving DecidableEq, Repr

/-- § 189 Abs 1 Satz 1: Die Entscheidung darüber, mit welchen Personen angehaltene Beschuldigte schriftlich und telefonisch verkehren und welche Besuche sie empfangen dürfen, die Überwachung ihres Brief- und Telefonverkehrs und ihrer Besuche sowie alle übrigen Anordnungen und Entscheidungen, die sich auf den Verkehr mit der Außenwelt (§§ 86 bis 100 StVG) beziehen, stehen, mit Ausnahme der Überwachung der Paketsendungen, im Ermittlungsverfahren der Staatsanwaltschaft, im Hauptverfahren dem Gericht zu: `besteht` für die Staatsanwaltschaft im Ermittlungsverfahren und das Gericht im Hauptverfahren (nicht für die Paketüberwachung); sonst `nichtGeregelt` (im Rechtsmittelverfahren nennt der Satz niemanden).
    * @key p189/abs1/satz1 -/
def entscheidungUeberVerkehr (e : Entscheider) (a : Verfahrensabschnitt) (paketueberwachung : Bool) : Ausgang :=
  if paketueberwachung then .nichtGeregelt
  else match e, a with
    | .staatsanwaltschaft, .ermittlungsverfahren => .besteht
    | .gericht, .hauptverfahren => .besteht
    | _, _ => .nichtGeregelt

/-- § 189 Abs 1 Satz 2: Von der Überwachung des Brief- und Telefonverkehrs darf nur insoweit abgesehen werden, als davon keine Beeinträchtigung des Haftzweckes zu befürchten ist. Notwendige Bedingung: Ist die Beeinträchtigung zu befürchten (Wertung), ist das Absehen `ausgeschlossen`; sonst `nichtGeregelt`; bei offener Wertung `offen`.
    * @key p189/abs1/satz2 -/
def absehenVonUeberwachung (beeintraechtigungDesHaftzwecksZuBefuerchten : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.nicht beeintraechtigungDesHaftzwecksZuBefuerchten)

/-- § 189 Abs 2: Die Entscheidungen nach § 16 Abs 2 Z 4 und 5 StVG stehen dem für die Entscheidung über die Verhängung und Fortsetzung der Untersuchungshaft zuständigen Gericht zu (`besteht`); für andere Stellen sagt der Absatz nichts (`nichtGeregelt`).
    * @key p189/abs2 -/
def entscheidungNach16Abs2StVG (e : Entscheider) : Ausgang :=
  if e = .gericht then .besteht else .nichtGeregelt

/-- § 189 Abs 3 Satz 1: Im Übrigen stehen alle Anordnungen und Entscheidungen hinsichtlich der Anhaltung in Untersuchungshaft dem Anstaltsleiter oder dem von diesem dazu bestellten Vollzugsbediensteten zu: `besteht` für den Anstaltsleiter bei einer Entscheidung, die nicht schon nach Abs 1 oder 2 zugewiesen ist; sonst `nichtGeregelt`.
    * @key p189/abs3/satz1 -/
def uebrigeEntscheidung (e : Entscheider) (bereitsNachAbs1Oder2Zugewiesen : Bool) : Ausgang :=
  if e = .anstaltsleiter && !bereitsNachAbs1Oder2Zugewiesen then .besteht else .nichtGeregelt

/-- Die Entscheidungen im Vollzug der Untersuchungshaft, vor denen angehört wird (§ 189 Abs 3 Satz 2): nach § 185 Abs 2, § 186 Abs 2 oder § 187 Abs 1; alle anderen Entscheidungen des Anstaltsleiters nennt der Satz nicht. -/
inductive Vollzugsentscheidung where
  | nach185Abs2
  | nach186Abs2
  | nach187Abs1
  | andere
  deriving DecidableEq, Repr

/-- § 189 Abs 3 Satz 2: Vor jeder Entscheidung nach den §§ 185 Abs 2, 186 Abs 2 und 187 Abs 1 ist im Ermittlungsverfahren die Staatsanwaltschaft, nach Einbringung der Anklage das Gericht zu hören: Pflicht (`besteht`) zur Anhörung der Staatsanwaltschaft vor der Anklage und des Gerichts nach Einbringung der Anklage, aber nur bei einer dieser drei Entscheidungen; bei jeder anderen Entscheidung und bei einer anderen Stelle sagt der Satz nichts (`nichtGeregelt`).
    * @key p189/abs3/satz2 -/
def anzuhoeren (art : Vollzugsentscheidung) (e : Entscheider) (anklageEingebracht : Bool) : Ausgang :=
  if art = .andere then .nichtGeregelt
  else match e with
    | .staatsanwaltschaft => if anklageEingebracht then .nichtGeregelt else .besteht
    | .gericht => if anklageEingebracht then .besteht else .nichtGeregelt
    | _ => .nichtGeregelt

/-- § 189 Abs 3 Satz 3: Ordnungswidrigkeiten, die von angehaltenen Beschuldigten begangen wurden, sind der Staatsanwaltschaft und dem Gericht mitzuteilen: Pflicht (`besteht`) gegenüber beiden bei begangener Ordnungswidrigkeit; sonst `nichtGeregelt`.
    * @key p189/abs3/satz3 -/
def ordnungswidrigkeitMitzuteilen (begangen : Bool) (an : Entscheider) : Ausgang :=
  if begangen && (an = .staatsanwaltschaft || an = .gericht) then .besteht else .nichtGeregelt

/-- § 189 Abs 3 Satz 4: Das Gleiche gilt von Vorfällen, von denen eine Beeinträchtigung der Haftzwecke zu befürchten ist: Pflicht (`besteht`) gegenüber Staatsanwaltschaft und Gericht bei dieser Wertung; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p189/abs3/satz4 -/
def vorfallMitzuteilen (beeintraechtigungDerHaftzweckeZuBefuerchten : Wertung) (an : Entscheider) : Ausgang :=
  if an = .staatsanwaltschaft || an = .gericht then vonWertungHinreichend beeintraechtigungDerHaftzweckeZuBefuerchten else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 188 Abs 1: Besuche innerhalb der Besuchszeiten ohne unvertretbaren Aufwand; die Strafvollzugsbestimmungen gelten, soweit die Maßgaben nichts anderes bestimmen; Mindestbesuch (der erste und der zweite Besuch der Woche sind ausgeschlossen zu verwehren, gleichgültig wie lange der Beschuldigte besuchen will; der dritte Besuch: nicht geregelt); Überwachung nur auf Anordnung; Untersagung bei Gefährdung. -/
theorem besuch_beispiele :
    besuchErlaubt true .nein = .besteht ∧ besuchErlaubt false .nein = .ausgeschlossen ∧ besuchErlaubt true .ja = .ausgeschlossen ∧
    besuchErlaubt true .offen = .offen ∧
    strafvollzugsgesetzGiltBeiBesuchen .nein = .besteht ∧ strafvollzugsgesetzGiltBeiBesuchen .ja = .nichtGeregelt ∧
    strafvollzugsgesetzGiltBeiBesuchen .offen = .offen ∧
    verwehrungDesMindestbesuchs 0 = .ausgeschlossen ∧ verwehrungDesMindestbesuchs 1 = .ausgeschlossen ∧
    verwehrungDesMindestbesuchs 2 = .nichtGeregelt ∧ verwehrungDesMindestbesuchs 3 = .nichtGeregelt ∧
    inhaltsueberwachung .staatsanwaltschaft .ja .nein = .nichtGeregelt ∧ inhaltsueberwachung .staatsanwaltschaft .nein .ja = .ausgeschlossen ∧
    inhaltsueberwachung .anstaltsleiter .nein .ja = .nichtGeregelt ∧ inhaltsueberwachung .anstaltsleiter .ja .nein = .ausgeschlossen ∧
    inhaltsueberwachung .andere .ja .ja = .ausgeschlossen ∧ inhaltsueberwachung .staatsanwaltschaft .offen .nein = .offen ∧
    besuchUntersagbar .ja = .besteht ∧ besuchUntersagbar .nein = .nichtGeregelt ∧ besuchUntersagbar .offen = .offen := by
  decide

/-- Beispiele zum schriftlichen Verkehr: Das Recht besteht ohne Beeinträchtigung der Überwachung; bei Beeinträchtigung sind Beschränkungen anzuordnen; Schreiben an Gerichte, Behörden, Vertretungskörper, Organe der EU und den EGMR dürfen nie zurückgehalten werden, an andere nur bei befürchteter Beeinträchtigung des Haftzwecks und wenn das Strafvollzugsgesetz nichts anderes bestimmt; der Verteidigerverkehr wird nicht überwacht (§ 59 Abs 3). -/
theorem schriftverkehr_beispiele :
    schriftlichUndTelefonischVerkehren .nein = .besteht ∧ schriftlichUndTelefonischVerkehren .ja = .nichtGeregelt ∧
    schriftlichUndTelefonischVerkehren .offen = .offen ∧
    beschraenkungenAnzuordnen .ja = .besteht ∧ beschraenkungenAnzuordnen .nein = .nichtGeregelt ∧
    zurueckhaltenVerboten .gerichtImInland = .ausgeschlossen ∧ zurueckhaltenVerboten .behoerdeImInland = .ausgeschlossen ∧
    zurueckhaltenVerboten .allgemeinerVertretungskoerperImInland = .ausgeschlossen ∧ zurueckhaltenVerboten .organDerEuropaeischenUnion = .ausgeschlossen ∧
    zurueckhaltenVerboten .europaeischerGerichtshofFuerMenschenrechte = .ausgeschlossen ∧ zurueckhaltenVerboten .andere = .nichtGeregelt ∧
    schreibenZurueckzuhalten .andere .ja false = .besteht ∧ schreibenZurueckzuhalten .andere .nein false = .nichtGeregelt ∧
    schreibenZurueckzuhalten .andere .ja true = .nichtGeregelt ∧ schreibenZurueckzuhalten .gerichtImInland .ja false = .ausgeschlossen ∧
    schreibenZurueckzuhalten .andere .offen false = .offen ∧
    verkehrUeberwachbar .verteidiger .staatsanwaltschaft .ja .ja = .ausgeschlossen ∧
    verkehrUeberwachbar .andere .staatsanwaltschaft .ja .nein = .nichtGeregelt ∧ verkehrUeberwachbar .andere .andere .ja .ja = .ausgeschlossen := by
  decide

/-- Beispiele zum Telefon: Die Untersagung eines gefährdenden Telefonkontakts ist bei Gefährdung und Verhältnismäßigkeit zulässig (RG0000115); fehlt eines, `nichtGeregelt`. -/
theorem telefon_verkehr_beispiele :
    telefonkontaktUntersagbar .ja .ja = .besteht ∧ telefonkontaktUntersagbar .ja .nein = .nichtGeregelt ∧
    telefonkontaktUntersagbar .nein .ja = .nichtGeregelt ∧ telefonkontaktUntersagbar .ja .offen = .offen := by
  decide

/-- Beispiele zu § 189: Zuständig sind die Staatsanwaltschaft im Ermittlungsverfahren und das Gericht im Hauptverfahren (nicht für Paketüberwachung); der Anstaltsleiter im Übrigen; das Gericht nach § 16 Abs 2 Z 4 und 5 StVG; Anhörung vor und nach Einbringung der Anklage, nur vor den Entscheidungen nach §§ 185 Abs 2, 186 Abs 2 und 187 Abs 1; Mitteilungen; das Absehen von der Überwachung nur ohne befürchtete Beeinträchtigung. -/
theorem zustaendigkeit_verkehr_beispiele :
    entscheidungUeberVerkehr .staatsanwaltschaft .ermittlungsverfahren false = .besteht ∧ entscheidungUeberVerkehr .gericht .hauptverfahren false = .besteht ∧
    entscheidungUeberVerkehr .gericht .ermittlungsverfahren false = .nichtGeregelt ∧ entscheidungUeberVerkehr .staatsanwaltschaft .hauptverfahren false = .nichtGeregelt ∧
    entscheidungUeberVerkehr .staatsanwaltschaft .ermittlungsverfahren true = .nichtGeregelt ∧ entscheidungUeberVerkehr .staatsanwaltschaft .rechtsmittelverfahren false = .nichtGeregelt ∧
    absehenVonUeberwachung .nein = .nichtGeregelt ∧ absehenVonUeberwachung .ja = .ausgeschlossen ∧ absehenVonUeberwachung .offen = .offen ∧
    entscheidungNach16Abs2StVG .gericht = .besteht ∧ entscheidungNach16Abs2StVG .anstaltsleiter = .nichtGeregelt ∧
    uebrigeEntscheidung .anstaltsleiter false = .besteht ∧ uebrigeEntscheidung .anstaltsleiter true = .nichtGeregelt ∧ uebrigeEntscheidung .gericht false = .nichtGeregelt ∧
    anzuhoeren .nach185Abs2 .staatsanwaltschaft false = .besteht ∧ anzuhoeren .nach186Abs2 .staatsanwaltschaft false = .besteht ∧
    anzuhoeren .nach187Abs1 .staatsanwaltschaft true = .nichtGeregelt ∧
    anzuhoeren .nach187Abs1 .gericht true = .besteht ∧ anzuhoeren .nach185Abs2 .gericht false = .nichtGeregelt ∧
    anzuhoeren .nach185Abs2 .anstaltsleiter false = .nichtGeregelt ∧
    anzuhoeren .andere .staatsanwaltschaft false = .nichtGeregelt ∧ anzuhoeren .andere .gericht true = .nichtGeregelt ∧
    ordnungswidrigkeitMitzuteilen true .staatsanwaltschaft = .besteht ∧ ordnungswidrigkeitMitzuteilen true .gericht = .besteht ∧
    ordnungswidrigkeitMitzuteilen false .gericht = .nichtGeregelt ∧ ordnungswidrigkeitMitzuteilen true .anstaltsleiter = .nichtGeregelt ∧
    vorfallMitzuteilen .ja .gericht = .besteht ∧ vorfallMitzuteilen .nein .gericht = .nichtGeregelt ∧ vorfallMitzuteilen .offen .staatsanwaltschaft = .offen ∧
    vorfallMitzuteilen .ja .anstaltsleiter = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerkehrAussenwelt

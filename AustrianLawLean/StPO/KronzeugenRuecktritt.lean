import AustrianLawLean.StPO.AntragFortfuehrung
import AustrianLawLean.StPO.EinstellungFortfuehrung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.VbVG.Ruecktritt

/-!
# Rücktritt von der Verfolgung wegen Zusammenarbeit mit der Staatsanwaltschaft (§§ 209a, 209b StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 209a (`NOR40240951`), § 209b (`NOR40240952`).

Das Modul rechnet die Kronzeugenregelung: **wer ein Vorgehen nach den §§ 199, 200 bis 203 und 205 bis 209 verlangen kann** (§ 209a Abs 1: Katalogtat, freiwilliges Herantreten, reumütiges Geständnis, Offenbarung wesentlichen Wissens), **den vorläufigen Rücktritt** (Abs 2), **die Auflagen und die höhere Obergrenze des Geldbetrags** (Abs 3: 360 statt 180 Tagessätze), **die Einstellung unter Vorbehalt und ihre Wiederaufnahme** (Abs 4 und 5, 14 Tage), **die Kontrolle durch den Rechtsschutzbeauftragten** (Abs 6, drei Monate), **die Verbände** (Abs 7: 100 Tagessätze) und den kartellrechtlichen Parallelfall des **§ 209b**. Brücken führen zu `StPO.Diversion` (Geldbetrag), `StPO.EinstellungFortfuehrung` (Kollegialgericht, Fristen), `StPO.AntragFortfuehrung` (Entscheidung über den Antrag) und `VbVG.Ruecktritt` (Höchstbetrag des Verbandes).

Zitate:
* **§ 209a StPO:**
  * § 209a Abs 1 Satz 1: „Der Täter einer Straftat,“
  * § 209a Abs 1 Z 1: „die der Zuständigkeit des Landesgerichts als Schöffen- oder Geschworenengericht (§ 31 Abs. 2 und 3) unterliegt,“
  * § 209a Abs 1 Z 2: „die der Zuständigkeit der WKStA (§ 20a) unterliegt oder die Kriterien des § 20b erfüllt, oder“
  * § 209a Abs 1 Z 3: „nach den §§ 277, 278, 278a oder 278b StGB oder einer Tat, die mit einer solchen Verabredung, Vereinigung oder Organisation im Zusammenhang steht,“
  * § 209a Abs 1 Schlussteil: „hat nach Maßgabe der Abs. 2 und 3 das Recht, ein Vorgehen nach den §§ 199, 200 bis 203 und 205 bis 209 zu verlangen, wenn er freiwillig an die Staatsanwaltschaft oder die Kriminalpolizei herantritt, ein reumütiges Geständnis (§ 34 Abs. 1 Z 17 StGB) über seinen Tatbeitrag ablegt und sein Wissen über neue Tatsachen oder Beweismittel offenbart, deren Kenntnis wesentlich dazu beiträgt, die umfassende Aufklärung einer in den Z 1 bis 3 genannten Straftaten über seinen eigenen Tatbeitrag hinaus zu fördern oder eine Person auszuforschen, die an einer solchen Verabredung führend teilgenommen hat oder in einer solchen Vereinigung oder Organisation führend tätig war (Z 3).“
  * § 209a Abs 2: „Soweit der Täter wegen seiner Kenntnisse über in Abs. 1 genannte Taten noch nicht als Beschuldigter vernommen (§§ 48 Abs. 1 Z 2, 164, 165) und wegen dieser Taten kein Zwang gegen ihn ausgeübt wurde, hat die Staatsanwaltschaft von der Verfolgung der Straftat dieser Person vorläufig zurückzutreten, es sei denn, das Vorliegen der Voraussetzungen nach Abs. 1 ist von vornherein ausgeschlossen.“
  * § 209a Abs 3 Satz 1: „Sobald feststeht, dass die Voraussetzungen des Abs. 1 vorliegen und eine Bestrafung unter Berücksichtigung des Gewichts des Beitrags der Informationen zur Aufklärung oder Ausforschung im Verhältnis zu Art und Ausmaß seines Tatbeitrages nicht geboten erscheint, um ihn von der Begehung strafbarer Handlungen abzuhalten, hat die Staatsanwaltschaft dem Beschuldigten in sinngemäßer Anwendung der Bestimmungen der §§ 200 bis 203 und 205 bis 209 die Erbringung der dort vorgesehenen Leistungen und die weitere Zusammenarbeit bei der Aufklärung aufzutragen.“
  * § 209a Abs 3 Satz 2: „Abweichend von § 200 Abs. 2 darf der zu entrichtende Geldbetrag einer Geldstrafe von 360 Tagessätzen entsprechen.“
  * § 209a Abs 3 Satz 3: „Liegen jedoch die Voraussetzungen nicht vor, so hat die Staatsanwaltschaft das Verfahren fortzusetzen und bei Vorliegen der Voraussetzungen des § 41a StGB dessen Anwendung zu beantragen und dies auch dem Beschuldigten mitzuteilen.“
  * § 209a Abs 4: „Nach Erbringung der Leistungen hat die Staatsanwaltschaft das Ermittlungsverfahren unter dem Vorbehalt späterer Verfolgung einzustellen.“
  * § 209a Abs 5 Satz 1: „Wenn“
  * § 209a Abs 5 Z 1: „die eingegangene Verpflichtung zur Zusammenarbeit bei der Aufklärung verletzt wurde oder“
  * § 209a Abs 5 Z 2: „die zur Verfügung gestellten Unterlagen und Informationen falsch waren, keinen wesentlichen Beitrag im Sinn des Abs. 1 zu liefern vermochten oder nur zur Verschleierung der eigenen führenden Tätigkeit in einer in Abs. 1 Z 3 genannten Verabredung, Vereinigung oder Organisation gegeben wurden,“
  * § 209a Abs 5 Schlussteil: „kann die nach Abs. 4 vorbehaltene Verfolgung wieder aufgenommen werden, es sei denn, dass die Staatsanwaltschaft die für die Wiederaufnahme erforderlichen Anordnungen nicht binnen einer Frist von vierzehn Tagen ab Zustellung der das Verfahren beendenden Entscheidung gestellt hat, in der einer der in Z 1 oder 2 umschriebenen Umstände festgestellt wurde.“
  * § 209a Abs 6 Satz 1: „Die Staatsanwaltschaft hat ihre Anordnung nach Abs. 4 dem Rechtsschutzbeauftragten samt einer Begründung für das Vorgehen zuzustellen.“
  * § 209a Abs 6 Satz 2: „Der Rechtsschutzbeauftragte ist berechtigt, binnen drei Monaten die Fortführung des Verfahrens zu beantragen.“
  * § 209a Abs 6 Satz 3: „Auf sein Verlangen ist ihm der Ermittlungsakt zu übersenden, in welchem Fall der Fristenlauf mit dem Einlangen des Aktes beginnt.“
  * § 209a Abs 6 Satz 4: „§§ 195 Abs. 3 und 196 gelten sinngemäß.“
  * § 209a Abs 7 Satz 1: „Im Verfahren gegen Verbände nach dem Verbandsverantwortlichkeitsgesetz (VbVG), BGBl. I Nr. 151/2005, ist sinngemäß mit der Maßgabe vorzugehen, dass die Bestimmungen des § 19 Abs. 1 Z 1 bis 3 VbVG anzuwenden sind.“
  * § 209a Abs 7 Satz 2: „Der zu entrichtende Geldbetrag darf abweichend von § 19 Abs. 1 Z 1 VbVG einer Verbandsgeldbuße von 100 Tagessätzen entsprechen.“
* **§ 209b StPO:**
  * § 209b Abs 1: „Der Bundeskartellanwalt hat die Staatsanwaltschaft von einem Vorgehen der Bundeswettbewerbsbehörde nach § 11b Abs. 1 oder 2 des Wettbewerbsgesetzes, BGBl. I Nr. 62/2002, oder von einem solchen Vorgehen der Europäischen Kommission oder von Wettbewerbsbehörden der anderen Mitgliedstaaten (§ 84 des Kartellgesetzes, BGBl. I Nr. 61/2005) zu verständigen, wenn es im Hinblick auf das Gewicht des Beitrags des Unternehmens zur Aufklärung einer Zuwiderhandlung im Sinne von § 11b Abs. 1 Z 3 Wettbewerbsgesetz und die aktive Mitwirkung der einzelnen Mitarbeiter daran unverhältnismäßig wäre, diese Mitarbeiter, die für das Unternehmen an einer solchen Zuwiderhandlung beteiligt waren, wegen einer durch eine solche Zuwiderhandlung begangenen Straftat zu verfolgen.“
  * § 209b Abs 2 Satz 1: „Die Staatsanwaltschaft hat sodann das Ermittlungsverfahren gegen die Mitarbeiter, die Staatsanwaltschaft und Gericht ihr gesamtes Wissen über die eigenen Taten und andere Tatsachen, die für die Aufklärung der durch die Zuwiderhandlung begangenen Straftaten von Bedeutung sind, offenbart haben, unter dem Vorbehalt späterer Verfolgung einzustellen.“
  * § 209b Abs 2 Satz 2: „§ 209a Abs. 5 und 6 gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text): § 209a: 2 Treffer, beide gelesen; § 209b: 0 Treffer (heißt nur: Unter der Norm „StPO §209b“ ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0133340** (`ECLI:AT:OGH0002:2020:RS0133340`, 14Os108/20v; 2020-11-03; zu § 209a): »Voraussetzung für die Anwendung von § 209a StPO ist, dass der Täter freiwillig an die Staatsanwaltschaft herantritt, um sein Wissen zu offenbaren. Eine bloße Kontaktaufnahme mit der Polizei genügt nicht.«
  Gerechnet in `herantretenGenuegt` (beide Lesarten, siehe Spannung): Nach dem Rechtssatz genügt das Herantreten an die Staatsanwaltschaft, die bloße Kontaktaufnahme mit der Polizei nicht.

Gelesen und nicht übernommen:
* RS0134760 (OGH, zu § 209a): Es betrifft die Haftung eines Rechtsanwalts, der einen Verband nicht über die Kronzeugenregelung belehrt hat, und das Verhältnis eines Schadenersatzanspruchs zum Strafanspruch und zur Verbandsgeldbuße; das Modell rechnet keine Anwaltshaftung (nicht modelliert).

## Spannungen

### Wortlaut: „an die Staatsanwaltschaft oder die Kriminalpolizei herantritt“ (Abs 1 Schlussteil); Rechtssatz: nur an die Staatsanwaltschaft
**Art:** Einschränkung

**Wortlaut:** § 209a Abs 1 Schlussteil „hat nach Maßgabe der Abs. 2 und 3 das Recht, ein Vorgehen nach den §§ 199, 200 bis 203 und 205 bis 209 zu verlangen, wenn er freiwillig an die Staatsanwaltschaft oder die Kriminalpolizei herantritt, ein reumütiges Geständnis (§ 34 Abs. 1 Z 17 StGB) über seinen Tatbeitrag ablegt und sein Wissen über neue Tatsachen oder Beweismittel offenbart, …“ (NOR40240951)

**Rechtsprechung:** OGH RS0133340 (`ECLI:AT:OGH0002:2020:RS0133340`), 2020: »Voraussetzung für die Anwendung von § 209a StPO ist, dass der Täter freiwillig an die Staatsanwaltschaft herantritt, um sein Wissen zu offenbaren. Eine bloße Kontaktaufnahme mit der Polizei genügt nicht.«

**Modell:** Beide Lesarten stehen nebeneinander: `herantretenGenuegt` hat die Eingabe Lesart (Wortlaut: Staatsanwaltschaft und Kriminalpolizei genügen; Rechtssatz: nur die Staatsanwaltschaft, bloße Kontaktaufnahme mit der Polizei nein, mehr als bloße Kontaktaufnahme mit der Kriminalpolizei bleibt offen, da der Rechtssatz sie nicht nennt). `rechtAufVorgehen` verbindet die Lesart mit dem Recht: Nach dem Wortlaut ist das Herantreten eine hinreichende Bedingung neben den übrigen; nach dem Rechtssatz ist es eine Voraussetzung (notwendig), ohne freiwilliges Herantreten an die Staatsanwaltschaft ist das Recht `ausgeschlossen`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚360 Tagessätze‘ in Abs 3 Satz 2 und ‚100 Tagessätze‘ in Abs 7 Satz 2:** Ob zu dem Geldbetrag, der einer Geldstrafe von 360 Tagessätzen entspricht, die Kosten des Strafverfahrens hinzukommen (so § 200 Abs 2 Satz 1 für 180 Tagessätze), sagt der Text nicht. Das Modell führt beide Lesarten als Eingabe (`Kostenlesart`); die Brücken zu `StPO.Diversion.geldbetragHoechstCent` und `VbVG.Ruecktritt.geldbetragHoechstCent` rechnen mit den Kosten.
* **Beginn der Dreimonatsfrist (Abs 6 Satz 2):** Der Text nennt für ‚binnen drei Monaten‘ keinen Beginn; Satz 1 verlangt die Zustellung der Anordnung samt Begründung, Satz 3 nennt für den Fall der Aktenübersendung das Einlangen des Aktes. Das Modell beginnt mit der Zustellung (Satz 1) und, wenn der Akt auf Verlangen übersandt wird, mit dessen Einlangen (Satz 3).
* **‚Sinngemäß‘ in § 209b Abs 2 Satz 2:** § 209a Abs 5 Z 2 nennt als dritte Alternative die Verschleierung der eigenen führenden Tätigkeit in einer in Abs 1 Z 3 genannten Verabredung, Vereinigung oder Organisation; ob sie bei § 209b sinngemäß gilt, sagt der Text nicht (eine Verabredung, Vereinigung oder Organisation im Sinn des Abs 1 Z 3 ist die kartellrechtliche Zuwiderhandlung nicht, eine führende Tätigkeit im Unternehmen könnte aber sinngemäß gemeint sein). Das Modell führt die Lesart als Eingabe verschleierungSinngemaessBei209b (`z2Umstaende`); die Lesarten gehen nur auseinander, wenn allein die Verschleierung vorliegt, dann ist das Ergebnis `offen`.
* **‚Frist von vierzehn Tagen‘ (Abs 5 Schlussteil) und ‚binnen drei Monaten‘ (Abs 6 Satz 2):** Die vorwärts laufende Tagesfrist des Abs 5 rechnet das Modell nach § 84 Abs 1 Z 3 und 5 mit einem Ende (`anordnungInFrist`, `StPO.Fristberechnung84.fristende`): Z 5 ordnet die Verschiebung auf den nächsten Werktag für Fristen ohne Vorbehalt an, und `StPO.Fristberechnung84` rechnet Tagesfristen ebenso. Die Monatsfrist des Abs 6 führt dagegen beide Enden, weil § 84 die Zählung nach Monaten nicht regelt (siehe dort); zwei Enden führt das Modell überall dort, wo der Text die Rechnung offen lässt (rückwärts laufende oder nach Monaten bemessene Fristen).
* **‚Es sei denn, die Staatsanwaltschaft hat … nicht binnen vierzehn Tagen … gestellt‘ (Abs 5 Schlussteil):** Gemeint sind die für die Wiederaufnahme erforderlichen Anordnungen; das Modell prüft sie am Tag der Anordnung, fehlt eine, am gegebenen Tag.

## Befunde

* **Anspruch und vorläufiger Rücktritt (`kronzeuge_anspruch_beispiele`):** Der Anspruch setzt alle vier Bedingungen voraus (hinreichend, wenn sie vorliegen); der vorläufige Rücktritt hängt davon ab, dass der Täter nicht als Beschuldigter vernommen und kein Zwang ausgeübt wurde, und entfällt nur, wenn die Voraussetzungen von vornherein ausgeschlossen sind.
* **Auflagen, Einstellung und Wiederaufnahme (`kronzeuge_einstellung_beispiele`):** Aufzutragen ist nur, wenn feststeht, dass die Voraussetzungen vorliegen, und Bestrafung nicht geboten erscheint; sonst ist das Verfahren fortzusetzen. Die Wiederaufnahme ist an die Frist von vierzehn Tagen gebunden.
* **Rechtsschutzbeauftragter und Verbände (`kronzeuge_kontrolle_beispiele`, `kronzeuge_verband_beispiele`):** Die Zustellung der Anordnung, die Frist von drei Monaten (mit der Aktenübersendung ab Einlangen) und die Entscheidung über seinen Antrag nach § 196; für Verbände die Zahlen 100 statt 50 Tagessätze.
* **Kartell (`kartell_beispiele`):** Der Bundeskartellanwalt verständigt die Staatsanwaltschaft; sie stellt unter Vorbehalt ein, wenn das gesamte Wissen offenbart wurde.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 73 Mutanten, 71 gültig, 62 getötet, 9 überlebt, 2 ungültig. Die 9 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` oder die Argumente von `fristende` (die Addition von Tag und Anzahl ist vertauschbar); sie sind gleichwertig. Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Beurteilung, ob der Beitrag wesentlich zur Aufklärung beiträgt oder ob eine Bestrafung nicht geboten erscheint (Eingaben), und der Inhalt der Leistungen im Einzelnen (siehe `StPO.Diversion`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 209a, 209b StPO, OGH RS0133340 | `kronzeuge_anspruch_beispiele`, `kronzeuge_einstellung_beispiele`, `kronzeuge_kontrolle_beispiele`, `kronzeuge_verband_beispiele`, `kartell_beispiele`

namespace AustrianLawLean.StPO.KronzeugenRuecktritt

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Anklagetat)
open AustrianLawLean.StPO.AntragFortfuehrung (Entscheidung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 209a Abs 1: Anspruch auf ein Vorgehen nach dem 11. Hauptstück -/

/-- Die Katalogtaten der Z 3: Verabredung, Vereinigung oder Organisation nach den §§ 277, 278, 278a oder 278b StGB oder eine Tat im Zusammenhang damit. -/
inductive KatalogtatZ3 where
  | nach277
  | nach278
  | nach278a
  | nach278b
  | imZusammenhangMitVerabredungVereinigungOderOrganisation
  | andere
  deriving DecidableEq, Repr

/-- § 209a Abs 1 Satz 1, Z 1 bis 3: Der Täter einer Straftat, die der Zuständigkeit des Landesgerichts als Schöffen- oder Geschworenengericht (§ 31 Abs 2 und 3) unterliegt (Z 1, Brücke zu `StPO.EinstellungFortfuehrung.kollegialgerichtZustaendig`), die der Zuständigkeit der WKStA (§ 20a) unterliegt oder die Kriterien des § 20b erfüllt (Z 2, Eingaben), oder nach den §§ 277, 278, 278a oder 278b StGB oder einer damit im Zusammenhang stehenden Tat (Z 3).
    * @key p209a/abs1/satz1
    * @key p209a/abs1/z1
    * @key p209a/abs1/z2
    * @key p209a/abs1/z3 -/
def katalogtat (t : Anklagetat) (wkstaZustaendigOderKriterien20bErfuellt : Wertung) (z3 : KatalogtatZ3) : Wertung :=
  Wertung.oder (Wertung.oder (EinstellungFortfuehrung.kollegialgerichtZustaendig t) wkstaZustaendigOderKriterien20bErfuellt)
    (match z3 with
      | .andere => .nein
      | _ => .ja)

/-- Wem gegenüber der Täter herantritt. -/
inductive Herantreten where
  | staatsanwaltschaft
  | kriminalpolizeiBlosseKontaktaufnahme
  | kriminalpolizeiMehrAlsKontaktaufnahme
  deriving DecidableEq, Repr

/-- Die zwei Lesarten des Herantretens (siehe Spannungen): der Wortlaut des Abs 1 oder der Rechtssatz RS0133340. -/
inductive Lesart where
  | wortlaut
  | rechtssatz
  deriving DecidableEq, Repr

/-- § 209a Abs 1 Schlussteil (freiwilliges Herantreten) mit RS0133340: Nach dem Wortlaut genügt das Herantreten an die Staatsanwaltschaft oder die Kriminalpolizei; nach dem Rechtssatz muss der Täter an die Staatsanwaltschaft herantreten, die bloße Kontaktaufnahme mit der Polizei genügt nicht (`nein`); mehr als eine Kontaktaufnahme mit der Kriminalpolizei nennt der Rechtssatz nicht (`offen`). Die Freiwilligkeit ist Eingabe.
    * @key p209a/abs1/s1 -/
def herantretenGenuegt (l : Lesart) (h : Herantreten) (freiwillig : Wertung) : Wertung :=
  match l with
  | .wortlaut => freiwillig
  | .rechtssatz =>
    match h with
    | .staatsanwaltschaft => freiwillig
    | .kriminalpolizeiBlosseKontaktaufnahme => .nein
    | .kriminalpolizeiMehrAlsKontaktaufnahme => Wertung.und freiwillig .offen

/-- § 209a Abs 1 Schlussteil: Der Täter hat nach Maßgabe der Abs 2 und 3 das Recht, ein Vorgehen nach den §§ 199, 200 bis 203 und 205 bis 209 zu verlangen, wenn er freiwillig herantritt, ein reumütiges Geständnis (§ 34 Abs 1 Z 17 StGB) über seinen Tatbeitrag ablegt und sein Wissen über neue Tatsachen oder Beweismittel offenbart, deren Kenntnis wesentlich dazu beiträgt, die umfassende Aufklärung der Taten über den eigenen Tatbeitrag hinaus zu fördern oder eine führende Person auszuforschen (Recht, hinreichende Bedingungen; nach Maßgabe der Abs 2 und 3: hier nicht gerechnet, siehe dort). Das Herantreten rechnet `herantretenGenuegt` in der gewählten Lesart: Nach dem Wortlaut ist es eine der Bedingungen; nach RS0133340 ist das freiwillige Herantreten an die Staatsanwaltschaft eine »Voraussetzung«, also notwendig: Fehlt es (`nein`), ist das Recht `ausgeschlossen`, und die Erfüllung der anderen Bedingungen ändert daran nichts (Spannung, siehe oben).
    * @key p209a/abs1/s1 -/
def rechtAufVorgehen (l : Lesart) (h : Herantreten) (freiwillig : Wertung) (katalogtat reumuetigesGestaendnis wissenOffenbartUndWesentlich : Wertung) : Ausgang :=
  let herantritt := herantretenGenuegt l h freiwillig
  let hinreichend := vonWertungHinreichend (Wertung.und (Wertung.und katalogtat herantritt) (Wertung.und reumuetigesGestaendnis wissenOffenbartUndWesentlich))
  match l with
  | .wortlaut => hinreichend
  | .rechtssatz => if vonWertungNotwendig herantritt = .ausgeschlossen then .ausgeschlossen else hinreichend

/-! ## Abs 2 bis 4: vorläufiger Rücktritt, Auflagen, Einstellung -/

/-- § 209a Abs 2: Soweit der Täter wegen seiner Kenntnisse über die Taten noch nicht als Beschuldigter vernommen und wegen dieser Taten kein Zwang gegen ihn ausgeübt wurde, hat die Staatsanwaltschaft von der Verfolgung vorläufig zurückzutreten, es sei denn, das Vorliegen der Voraussetzungen nach Abs 1 ist von vornherein ausgeschlossen (Pflicht, hinreichende Bedingungen; die Ausnahme nimmt die Pflicht weg, ohne etwas zu verbieten: nicht geregelt).
    * @key p209a/abs2 -/
def vorlaeufigerRuecktritt (alsBeschuldigterVernommen zwangAusgeuebt : Bool) (vorliegenVonVornhereinAusgeschlossen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool (!alsBeschuldigterVernommen && !zwangAusgeuebt)) (Wertung.nicht vorliegenVonVornhereinAusgeschlossen))

/-- § 209a Abs 3 Satz 1: Sobald feststeht, dass die Voraussetzungen des Abs 1 vorliegen und eine Bestrafung unter Berücksichtigung des Gewichts des Beitrags der Informationen zur Aufklärung oder Ausforschung im Verhältnis zu Art und Ausmaß seines Tatbeitrags nicht geboten erscheint, um ihn von der Begehung strafbarer Handlungen abzuhalten, hat die Staatsanwaltschaft dem Beschuldigten in sinngemäßer Anwendung der §§ 200 bis 203 und 205 bis 209 die dort vorgesehenen Leistungen und die weitere Zusammenarbeit aufzutragen (Pflicht, hinreichende Bedingungen; beide Wertungen sind Eingaben).
    * @key p209a/abs3/satz1 -/
def leistungenAufzutragen (voraussetzungenAbs1FestgestelltVorliegend bestrafungNichtGeboten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und voraussetzungenAbs1FestgestelltVorliegend bestrafungNichtGeboten)

/-- Die Lesart, ob zum Geldbetrag nach Abs 3 Satz 2 und Abs 7 Satz 2 die Kosten des Strafverfahrens hinzukommen (siehe Spannungen). -/
inductive Kostenlesart where
  | mitKosten
  | ohneKosten
  deriving DecidableEq, Repr

/-- § 209a Abs 3 Satz 2: Abweichend von § 200 Abs 2 darf der zu entrichtende Geldbetrag einer Geldstrafe von 360 Tagessätzen entsprechen (in Cent; mit oder ohne die Kosten, die im Fall einer Verurteilung zu ersetzen wären, je nach Lesart; Brücke zu `StPO.Diversion.geldbetragHoechstCent`: 180 Tagessätze zuzüglich Kosten).
    * @key p209a/abs3/satz2 -/
def geldbetragHoechstCent (l : Kostenlesart) (tagessatzCent kostenCent : Nat) : Nat :=
  match l with
  | .mitKosten => 360 * tagessatzCent + kostenCent
  | .ohneKosten => 360 * tagessatzCent

/-- Die Folgen, wenn die Voraussetzungen nicht vorliegen (Abs 3 Satz 3). -/
inductive Folge where
  | verfahrenFortsetzen
  | antragNach41aStgb
  | mitteilungAnBeschuldigten
  deriving DecidableEq, Repr

/-- § 209a Abs 3 Satz 3: Liegen die Voraussetzungen nicht vor, so hat die Staatsanwaltschaft das Verfahren fortzusetzen (Pflicht) und bei Vorliegen der Voraussetzungen des § 41a StGB dessen Anwendung zu beantragen (Pflicht, wenn diese vorliegen) und dies auch dem Beschuldigten mitzuteilen (Pflicht, wenn sie beantragt). Alle hinreichend (`besteht`, sonst nicht geregelt).
    * @key p209a/abs3/satz3 -/
def folgeBeiFehlenderVoraussetzung (f : Folge) (voraussetzungenLiegenVor voraussetzungen41aStgb : Wertung) : Ausgang :=
  match f with
  | .verfahrenFortsetzen => vonWertungHinreichend (Wertung.nicht voraussetzungenLiegenVor)
  | .antragNach41aStgb | .mitteilungAnBeschuldigten =>
    vonWertungHinreichend (Wertung.und (Wertung.nicht voraussetzungenLiegenVor) voraussetzungen41aStgb)

/-- § 209a Abs 4: Nach Erbringung der Leistungen hat die Staatsanwaltschaft das Ermittlungsverfahren unter dem Vorbehalt späterer Verfolgung einzustellen (Pflicht, `besteht`; vorher nicht geregelt).
    * @key p209a/abs4 -/
def einstellungUnterVorbehalt (leistungenErbracht : Bool) : Ausgang :=
  if leistungenErbracht then .besteht else .nichtGeregelt

/-! ## Abs 5 und 6: Wiederaufnahme und Rechtsschutzbeauftragter -/

/-- Die Grundlage der Einstellung unter Vorbehalt: Kronzeugenregelung (§ 209a) oder kartellrechtliche Zusammenarbeit (§ 209b; Abs 5 und 6 gelten dort sinngemäß, § 209b Abs 2 Satz 2). -/
inductive Grundlage where
  | kronzeuge209a
  | kartell209b
  deriving DecidableEq, Repr

/-- § 209a Abs 5 Z 2 (und § 209b Abs 2 Satz 2): Die zur Verfügung gestellten Unterlagen und Informationen waren falsch, vermochten keinen wesentlichen Beitrag im Sinn des Abs 1 zu liefern oder wurden nur zur Verschleierung der eigenen führenden Tätigkeit in einer in Abs 1 Z 3 genannten Verabredung, Vereinigung oder Organisation gegeben; die Verschleierungsalternative gilt bei der Kronzeugenregelung stets; bei § 209b („sinngemäß“) ist sie eine Lesart, die Eingabe verschleierungSinngemaessBei209b (`ja`: auch bei § 209b, `nein`: nur die ersten beiden Alternativen, `offen`: offen, sobald allein die Verschleierung vorliegt; siehe Spannungen).
    * @key p209a/abs5/z2
    * @key p209b/abs2/satz2 -/
def z2Umstaende (g : Grundlage) (falsch keinWesentlicherBeitrag nurZurVerschleierung verschleierungSinngemaessBei209b : Wertung) : Wertung :=
  match g with
  | .kronzeuge209a => Wertung.oder (Wertung.oder falsch keinWesentlicherBeitrag) nurZurVerschleierung
  | .kartell209b => Wertung.oder (Wertung.oder falsch keinWesentlicherBeitrag) (Wertung.und verschleierungSinngemaessBei209b nurZurVerschleierung)

/-- § 209a Abs 5 Schlussteil, Frist: Die Anordnungen der Staatsanwaltschaft für die Wiederaufnahme müssen binnen vierzehn Tagen ab Zustellung der das Verfahren beendenden Entscheidung gestellt sein, in der einer der Umstände der Z 1 oder 2 festgestellt wurde. `ja` bis zum letzten Tag, `nein` danach; ohne Anordnung zählt der gegebene Tag. Fristen über `StPO.Fristberechnung84.fristende`.
    * @key p209a/abs5/s1 -/
def anordnungInFrist (k : Fristkalender) (zustellung : { d : Datum // d.gueltig = true }) (anordnung : Option Tag) (heute : Tag) : Wertung :=
  (Ende.am (fristende k zustellung.val.toTag 14)).rechtzeitig (anordnung.getD heute)

/-- § 209a Abs 5 Satz 1, Z 1 und Z 2 und Schlussteil (und § 209b Abs 2 Satz 2): Die nach Abs 4 vorbehaltene Verfolgung kann wieder aufgenommen werden, wenn die eingegangene Verpflichtung zur Zusammenarbeit verletzt wurde (Z 1) oder Z 2 vorliegt, es sei denn, die Staatsanwaltschaft hat die Anordnungen nicht binnen vierzehn Tagen gestellt (Ermächtigung, hinreichende Bedingungen, sonst nicht geregelt).
    * @key p209a/abs5/satz1
    * @key p209a/abs5/z1 -/
def wiederaufnahmeMoeglich (z1VerpflichtungVerletzt z2 anordnungRechtzeitig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.oder z1VerpflichtungVerletzt z2) anordnungRechtzeitig)

/-- § 209a Abs 6 Satz 1: Die Staatsanwaltschaft hat ihre Anordnung nach Abs 4 dem Rechtsschutzbeauftragten samt einer Begründung für das Vorgehen zuzustellen (Pflicht, `besteht`; sinngemäß auch bei § 209b Abs 2 Satz 2).
    * @key p209a/abs6/satz1 -/
def anordnungZuzustellen (anordnungNachAbs4Ergangen : Bool) : Ausgang :=
  if anordnungNachAbs4Ergangen then .besteht else .nichtGeregelt

/-- § 209a Abs 6 Satz 2 und 3: Der Rechtsschutzbeauftragte ist berechtigt, binnen drei Monaten die Fortführung des Verfahrens zu beantragen; auf sein Verlangen ist ihm der Ermittlungsakt zu übersenden, in welchem Fall der Fristenlauf mit dem Einlangen des Aktes beginnt. Das Ende rechnet nach der Zustellung der Anordnung (Satz 1) oder dem Einlangen des Aktes (Satz 3) zwei Enden (Brücke zu `StPO.AntragEinstellung.endeMitOderOhneVerschiebung`).
    * @key p209a/abs6/satz2
    * @key p209a/abs6/satz3 -/
def rechtsschutzbeauftragterFristEnde (k : Fristkalender) (zustellung : { d : Datum // d.gueltig = true }) (einlangenAkt : Option { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k ((einlangenAkt.getD zustellung).val.plusMonate 3).toTag

/-- § 209a Abs 6 Satz 4: Die §§ 195 Abs 3 und 196 gelten sinngemäß, sodass über den Antrag des Rechtsschutzbeauftragten das Gericht nach § 196 entscheidet (Brücke zu `StPO.AntragFortfuehrung.entscheidung`): Der Rechtsschutzbeauftragte ist nach Satz 2 antragsberechtigt (`ja`), Rechtzeitigkeit und Form sind Wertungen, das Ergebnis richtet sich nach dem Fortführungsgrund.
    * @key p209a/abs6/satz4 -/
def entscheidungUeberAntrag (e : Entscheidung) (rechtzeitig formErfuellt : Wertung) (bereitsRechtskraeftigErledigt : Bool) (grundZurFortfuehrung : Wertung) : Ausgang :=
  AntragFortfuehrung.entscheidung e rechtzeitig .ja formErfuellt bereitsRechtskraeftigErledigt grundZurFortfuehrung

/-! ## Abs 7: Verbände -/

/-- § 209a Abs 7 Satz 1: Im Verfahren gegen Verbände nach dem VbVG ist sinngemäß mit der Maßgabe vorzugehen, dass die Bestimmungen des § 19 Abs 1 Z 1 bis 3 VbVG anzuwenden sind (Z 1 bis 3 anwendbar, jede andere Ziffer nicht geregelt; Brücke zu `VbVG.Ruecktritt`).
    * @key p209a/abs7/satz1 -/
def vbvgZAnwendbar (verbandsverfahren : Bool) (z : Nat) : Ausgang :=
  if verbandsverfahren && decide (1 ≤ z) && decide (z ≤ 3) then .besteht else .nichtGeregelt

/-- § 209a Abs 7 Satz 2: Der zu entrichtende Geldbetrag darf abweichend von § 19 Abs 1 Z 1 VbVG einer Verbandsgeldbuße von 100 Tagessätzen entsprechen (in Cent; Brücke zu `VbVG.Ruecktritt.geldbetragHoechstCent`: 50 Tagessätze zuzüglich Kosten).
    * @key p209a/abs7/satz2 -/
def geldbetragVerbandHoechstCent (l : Kostenlesart) (tagessatzCent kostenCent : Nat) : Nat :=
  match l with
  | .mitKosten => 100 * tagessatzCent + kostenCent
  | .ohneKosten => 100 * tagessatzCent

/-! ## § 209b: Kartellrechtliche Zuwiderhandlung -/

/-- § 209b Abs 1: Der Bundeskartellanwalt hat die Staatsanwaltschaft von einem Vorgehen der Bundeswettbewerbsbehörde nach § 11b Abs 1 oder 2 WettbewerbsG, der Europäischen Kommission oder von Wettbewerbsbehörden anderer Mitgliedstaaten zu verständigen, wenn es im Hinblick auf das Gewicht des Beitrags des Unternehmens und die aktive Mitwirkung der einzelnen Mitarbeiter unverhältnismäßig wäre, diese Mitarbeiter zu verfolgen (Pflicht, hinreichende Bedingungen; die Unverhältnismäßigkeit ist Eingabe).
    * @key p209b/abs1 -/
def bundeskartellanwaltVerstaendigt (vorgehenDerWettbewerbsbehoerde : Bool) (verfolgungUnverhaeltnismaessig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool vorgehenDerWettbewerbsbehoerde) verfolgungUnverhaeltnismaessig)

/-- § 209b Abs 2 Satz 1: Die Staatsanwaltschaft hat sodann das Ermittlungsverfahren gegen die Mitarbeiter, die Staatsanwaltschaft und Gericht ihr gesamtes Wissen über die eigenen Taten und andere für die Aufklärung bedeutende Tatsachen offenbart haben, unter dem Vorbehalt späterer Verfolgung einzustellen (Pflicht nach der Verständigung des Abs 1; hinreichende Bedingung: das Wissen gegenüber beiden offenbart).
    * @key p209b/abs2/satz1 -/
def einstellungDerMitarbeiter (verstaendigtNachAbs1 : Bool) (wissenGegenueberStaatsanwaltschaftUndGerichtOffenbart : Wertung) : Ausgang :=
  if verstaendigtNachAbs1 then vonWertungHinreichend wissenGegenueberStaatsanwaltschaftUndGerichtOffenbart else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 209a Abs 1 und 2 (Anspruch, Herantreten in beiden Lesarten, vorläufiger Rücktritt). -/
theorem kronzeuge_anspruch_beispiele :
    katalogtat (SachlicheZustaendigkeit.muster .lebenslang) .nein .andere = .ja ∧
    katalogtat (SachlicheZustaendigkeit.muster (.freiheitsstrafeMonate 0 6)) .nein .andere = .nein ∧
    katalogtat (SachlicheZustaendigkeit.muster (.freiheitsstrafeMonate 0 6)) .ja .andere = .ja ∧
    katalogtat (SachlicheZustaendigkeit.muster (.freiheitsstrafeMonate 0 6)) .nein .nach278 = .ja ∧
    herantretenGenuegt .wortlaut .kriminalpolizeiBlosseKontaktaufnahme .ja = .ja ∧
    herantretenGenuegt .rechtssatz .kriminalpolizeiBlosseKontaktaufnahme .ja = .nein ∧
    herantretenGenuegt .rechtssatz .staatsanwaltschaft .ja = .ja ∧
    herantretenGenuegt .rechtssatz .kriminalpolizeiMehrAlsKontaktaufnahme .ja = .offen ∧
    herantretenGenuegt .rechtssatz .staatsanwaltschaft .nein = .nein ∧
    rechtAufVorgehen .wortlaut .staatsanwaltschaft .ja .ja .ja .ja = .besteht ∧ rechtAufVorgehen .wortlaut .staatsanwaltschaft .ja .ja .nein .ja = .nichtGeregelt ∧
    rechtAufVorgehen .wortlaut .staatsanwaltschaft .ja .ja .ja .offen = .offen ∧
    rechtAufVorgehen .wortlaut .staatsanwaltschaft .ja .nein .ja .ja = .nichtGeregelt ∧
    rechtAufVorgehen .wortlaut .kriminalpolizeiBlosseKontaktaufnahme .ja .ja .ja .ja = .besteht ∧
    rechtAufVorgehen .wortlaut .staatsanwaltschaft .nein .ja .ja .ja = .nichtGeregelt ∧
    rechtAufVorgehen .rechtssatz .staatsanwaltschaft .ja .ja .ja .ja = .besteht ∧
    rechtAufVorgehen .rechtssatz .kriminalpolizeiBlosseKontaktaufnahme .ja .ja .ja .ja = .ausgeschlossen ∧
    rechtAufVorgehen .rechtssatz .staatsanwaltschaft .nein .ja .ja .ja = .ausgeschlossen ∧
    rechtAufVorgehen .rechtssatz .staatsanwaltschaft .ja .ja .nein .ja = .nichtGeregelt ∧
    rechtAufVorgehen .rechtssatz .kriminalpolizeiMehrAlsKontaktaufnahme .ja .ja .ja .ja = .offen ∧
    vorlaeufigerRuecktritt false false .nein = .besteht ∧ vorlaeufigerRuecktritt true false .nein = .nichtGeregelt ∧
    vorlaeufigerRuecktritt false true .nein = .nichtGeregelt ∧ vorlaeufigerRuecktritt false false .ja = .nichtGeregelt ∧
    vorlaeufigerRuecktritt false false .offen = .offen := by
  decide

/-- Beispiele zu § 209a Abs 3 und 4 (Auflagen, Geldbetrag, Folgen, Einstellung). -/
theorem kronzeuge_einstellung_beispiele :
    leistungenAufzutragen .ja .ja = .besteht ∧ leistungenAufzutragen .ja .nein = .nichtGeregelt ∧
    leistungenAufzutragen .nein .ja = .nichtGeregelt ∧ leistungenAufzutragen .ja .offen = .offen ∧
    geldbetragHoechstCent .mitKosten 5000 20000 = 360 * 5000 + 20000 ∧ geldbetragHoechstCent .ohneKosten 5000 20000 = 1800000 ∧
    StPO.Diversion.geldbetragHoechstCent 5000 20000 < geldbetragHoechstCent .mitKosten 5000 20000 ∧
    folgeBeiFehlenderVoraussetzung .verfahrenFortsetzen .nein .nein = .besteht ∧
    folgeBeiFehlenderVoraussetzung .verfahrenFortsetzen .ja .nein = .nichtGeregelt ∧
    folgeBeiFehlenderVoraussetzung .antragNach41aStgb .nein .ja = .besteht ∧
    folgeBeiFehlenderVoraussetzung .antragNach41aStgb .nein .nein = .nichtGeregelt ∧
    folgeBeiFehlenderVoraussetzung .mitteilungAnBeschuldigten .ja .ja = .nichtGeregelt ∧
    folgeBeiFehlenderVoraussetzung .antragNach41aStgb .offen .ja = .offen ∧
    einstellungUnterVorbehalt true = .besteht ∧ einstellungUnterVorbehalt false = .nichtGeregelt := by
  decide

/-- Brücke: Der Höchstbetrag nach § 209a Abs 3 Satz 2 mit Kosten ist um 180 Tagessätze höher als der nach § 200 Abs 2 (`StPO.Diversion.geldbetragHoechstCent`). -/
theorem bruecke_geldbetrag_200 (t k : Nat) :
    geldbetragHoechstCent .mitKosten t k = StPO.Diversion.geldbetragHoechstCent t k + 180 * t := by
  simp only [geldbetragHoechstCent, StPO.Diversion.geldbetragHoechstCent]
  omega

/-- Beispiele zu § 209a Abs 5 und 6 (Wiederaufnahme, Frist, Zustellung, Entscheidung). -/
theorem kronzeuge_kontrolle_beispiele :
    z2Umstaende .kronzeuge209a .nein .nein .ja .nein = .ja ∧ z2Umstaende .kartell209b .nein .nein .ja .nein = .nein ∧
    z2Umstaende .kartell209b .nein .nein .ja .ja = .ja ∧ z2Umstaende .kartell209b .nein .nein .ja .offen = .offen ∧
    z2Umstaende .kartell209b .ja .nein .nein .nein = .ja ∧ z2Umstaende .kronzeuge209a .ja .nein .nein .nein = .ja ∧
    z2Umstaende .kronzeuge209a .nein .ja .nein .nein = .ja ∧ z2Umstaende .kronzeuge209a .nein .nein .nein .nein = .nein ∧
    wiederaufnahmeMoeglich .ja .nein .ja = .besteht ∧ wiederaufnahmeMoeglich .nein .ja .ja = .besteht ∧
    wiederaufnahmeMoeglich .nein .nein .ja = .nichtGeregelt ∧ wiederaufnahmeMoeglich .ja .nein .nein = .nichtGeregelt ∧
    wiederaufnahmeMoeglich .ja .offen .ja = .besteht ∧ wiederaufnahmeMoeglich .nein .offen .ja = .offen ∧
    anordnungInFrist (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2026 12 24) = .ja ∧
    anordnungInFrist (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ none (tagNr 2026 12 25) = .nein ∧
    anordnungInFrist (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (some (tagNr 2026 12 24)) (tagNr 2027 1 15) = .ja ∧
    anordnungInFrist (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (some (tagNr 2026 12 25)) (tagNr 2026 12 11) = .nein ∧
    rechtsschutzbeauftragterFristEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ none = .am (tagNr 2027 3 10) ∧
    rechtsschutzbeauftragterFristEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (some ⟨⟨2026, 12, 17⟩, by decide⟩) = .am (tagNr 2027 3 17) ∧
    rechtsschutzbeauftragterFristEnde (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ none = .offen (tagNr 2027 3 13) (tagNr 2027 3 15) ∧
    anordnungZuzustellen true = .besteht ∧ anordnungZuzustellen false = .nichtGeregelt ∧
    entscheidungUeberAntrag .stattgabe .ja .ja false .ja = .besteht ∧
    entscheidungUeberAntrag .zurueckweisung .nein .ja false .ja = .besteht ∧
    entscheidungUeberAntrag .abweisung .ja .ja false .nein = .besteht := by
  decide +kernel

/-- Beispiele zu § 209a Abs 7 (Verbände) und die Brücke zum Höchstbetrag nach `VbVG.Ruecktritt`. -/
theorem kronzeuge_verband_beispiele :
    vbvgZAnwendbar true 1 = .besteht ∧ vbvgZAnwendbar true 3 = .besteht ∧ vbvgZAnwendbar true 4 = .nichtGeregelt ∧
    vbvgZAnwendbar true 0 = .nichtGeregelt ∧ vbvgZAnwendbar false 2 = .nichtGeregelt ∧
    geldbetragVerbandHoechstCent .mitKosten 5000 20000 = 100 * 5000 + 20000 ∧ geldbetragVerbandHoechstCent .ohneKosten 5000 20000 = 500000 ∧
    VbVG.Ruecktritt.geldbetragHoechstCent 5000 20000 < geldbetragVerbandHoechstCent .mitKosten 5000 20000 := by
  decide

/-- Beispiele zu § 209b. -/
theorem kartell_beispiele :
    bundeskartellanwaltVerstaendigt true .ja = .besteht ∧ bundeskartellanwaltVerstaendigt true .nein = .nichtGeregelt ∧
    bundeskartellanwaltVerstaendigt false .ja = .nichtGeregelt ∧ bundeskartellanwaltVerstaendigt true .offen = .offen ∧
    einstellungDerMitarbeiter true .ja = .besteht ∧ einstellungDerMitarbeiter true .nein = .nichtGeregelt ∧
    einstellungDerMitarbeiter false .ja = .nichtGeregelt ∧ einstellungDerMitarbeiter true .offen = .offen := by
  decide

end AustrianLawLean.StPO.KronzeugenRuecktritt

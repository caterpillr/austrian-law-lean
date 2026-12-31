import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte
import AustrianLawLean.StGB.Betrugsdelikte
import AustrianLawLean.Grundlagen.Datum

/-!
# Hehlerei, Geldwäscherei und tätige Reue bei Geldwäscherei (§§ 164, 165, 165a StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), § 165 Fassung vom 30. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 164 (`NOR40173669`), § 165 (`NOR40283197`), § 165a (`NOR12036318`).

§ 165 Abs 5 nennt seit dem 24. Dezember 2026 (BGBl. I Nr. 109/2026, § 325 Abs 2) auch § 16b des Sanktionengesetzes 2024 als Vortat. Für Geldwäscherei, die vor diesem Tag begangen wurde, gilt die frühere Aufzählung (§§ 1, 61 StGB; Vorfassung `NOR40235982`).

Das Modul prüft die Hehlerei (§ 164), die Geldwäscherei (§ 165) und die tätige Reue bei der Geldwäscherei (§ 165a). Der Prüfausgang
ist `Vermoegensrahmen.Ergebnis`: „Tatbestand nicht erfüllt“ ist nie „straflos“, eine fehlende Wertung führt zu `offen`. Geld in Cent;
die Wertgrenzen 5 000 und 300 000 Euro stammen aus `StGB.Delikte` (streng „übersteigt“), die Grenze 50 000 Euro (§ 165 Abs 4) ist
eine lokale Konstante. Die „Behörde“ der tätigen Reue ist die des § 151 Abs 3 (`Betrugsdelikte.Stelle`). Beteiligung (§ 12),
Versuch (§ 15) und Schuld prüft der Aufrufer getrennt.

Zitate:
* **§ 164 StGB Abs 1:** „Wer den Täter einer mit Strafe bedrohten Handlung gegen fremdes Vermögen nach der Tat dabei unterstützt, eine Sache, die dieser durch sie erlangt hat, zu verheimlichen oder zu verwerten, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 164 StGB Abs 2:** „Ebenso ist zu bestrafen, wer eine solche Sache kauft, sonst an sich bringt oder einem Dritten verschafft.“
* **§ 164 StGB Abs 3:** „Wer eine Sache im Wert von mehr als 5 000 Euro verhehlt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 164 StGB Abs 4:** „Wer eine Sache im Wert von mehr als 300 000 Euro verhehlt oder wer die Hehlerei gewerbsmäßig betreibt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. […] Ebenso ist der Hehler zu bestrafen, wenn die mit Strafe bedrohte Handlung, durch die die Sache erlangt worden ist, aus einem anderen Grund als wegen gewerbsmäßiger Begehung mit einer Freiheitsstrafe bedroht ist, die fünf Jahre erreicht oder übersteigt, und der Hehler die Umstände kennt, die diese Strafdrohung begründen.“
* **§ 164 StGB Abs 5:** „Wer eine Tat nach Abs. 1 oder Abs. 2 aus Not, aus Unbesonnenheit oder zur Befriedigung eines Gelüstes in Bezug auf eine Sache geringen Wertes begeht, ist mit Freiheitsstrafe bis zu einem Monat oder mit Geldstrafe bis zu 60 Tagessätzen zu bestrafen, sofern es sich bei der Vortat nicht um einen Diebstahl durch Einbruch oder mit Waffen nach § 129 Abs. 2, einen räuberischen Diebstahl nach § 131, einen schweren Eingriff in fremdes Jagd- oder Fischereirecht nach § 138 Z 2, einen Raub nach § 142, einen schweren Raub nach § 143, eine Erpressung nach § 144 oder eine schwere Erpressung nach § 145 handelt.“
* **§ 164 StGB Abs 6:** „Wer eine Tat nach Abs. 5 begeht, ist nur mit Ermächtigung des durch die Vortat Verletzten zu verfolgen.“
* **§ 164 StGB Abs 7:** „Wer eine Tat nach Abs. 5 begeht, ist nicht zu bestrafen, wenn die Vortat zum Nachteil seines Ehegatten, seines eingetragenen Partners, eines Verwandten in gerader Linie, seines Bruders oder seiner Schwester oder zum Nachteil eines anderen Angehörigen, sofern er mit diesem in Hausgemeinschaft lebt, begangen wurde.“
* **§ 165 StGB Abs 1:** „Wer […] Vermögensbestandteile, die aus einer kriminellen Tätigkeit (Abs. 5) herrühren, mit dem Vorsatz, ihren illegalen Ursprung zu verheimlichen oder zu verschleiern oder eine andere Person, die an einer solchen kriminellen Tätigkeit beteiligt ist, zu unterstützen, damit diese den Rechtsfolgen ihrer Tat entgeht, umwandelt oder einem anderen überträgt, oder […] die wahre Natur, Herkunft, Lage, Verfügung oder Bewegung von Vermögensbestandteilen, die aus einer kriminellen Tätigkeit (Abs. 5) herrühren, verheimlicht oder verschleiert, […] ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 165 StGB Abs 2:** „Ebenso ist zu bestrafen, wer Vermögensbestandteile erwirbt, sonst an sich bringt, besitzt, umwandelt, einem anderen überträgt oder sonst verwendet, wenn er zur Zeit des Erlangens weiß, dass sie aus einer kriminellen Tätigkeit (Abs. 5) eines anderen herrühren.“
* **§ 165 StGB Abs 3:** „Ebenso ist zu bestrafen, wer Vermögensbestandteile, die der Verfügungsmacht einer kriminellen Organisation (§ 278a) oder einer terroristischen Vereinigung (§ 278b) unterliegen, in deren Auftrag oder Interesse erwirbt, sonst an sich bringt, besitzt, umwandelt, einem anderen überträgt oder sonst verwendet, wenn er zur Zeit des Erlangens von dieser Verfügungsmacht weiß.“
* **§ 165 StGB Abs 4:** „Wer die Tat in Bezug auf einen Vermögensbestandteil, dessen Wert 50 000 Euro übersteigt, oder als Mitglied einer kriminellen Vereinigung begeht, die sich zur fortgesetzten Geldwäscherei verbunden hat, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 165 StGB Abs 5:** „Kriminelle Tätigkeiten sind mit mehr als einjähriger Freiheitsstrafe oder nach den §§ 223, 229, 289, 293 oder 295, den §§ 27 oder 30 des Suchtmittelgesetzes oder § 16b des Sanktionengesetzes 2024 (SanktG 2024), BGBl. I Nr. 5/2025, mit Strafe bedrohte Handlungen, wenn sie […] den österreichischen Strafgesetzen unterliegen und rechtswidrig begangen wurden oder […] im Ausland begangen wurden, ohne den österreichischen Strafgesetzen zu unterliegen, aber sowohl nach den österreichischen Strafgesetzen als auch – sofern es sich nicht um Taten nach Art. 2 Z 1 lit. a bis e und h der Richtlinie (EU) 2018/1673 über die strafrechtliche Bekämpfung der Geldwäsche, ABl. […] Nr. L 284 vom 12.11.2018 S 22, und geltendem Unionsrecht handelt – nach den Gesetzen des Tatorts den Tatbestand einer mit gerichtlicher Strafe bedrohten Handlung erfüllen und rechtswidrig begangen wurden. […] Es ist weder erforderlich, dass der Täter wegen der kriminellen Tätigkeit verurteilt werden kann, noch dass alle Sachverhaltselemente oder alle Umstände im Zusammenhang mit dieser Tätigkeit, wie etwa die Identität des Täters, feststehen.“
* **§ 165 StGB Abs 6:** „Vermögensbestandteile sind Vermögenswerte aller Art, ob körperlich oder unkörperlich, beweglich oder unbeweglich, materiell oder immateriell, und Rechtstitel oder Urkunden in jeder – einschließlich elektronischer oder digitaler – Form, die das Eigentumsrecht oder Rechte an solchen Vermögenswerten belegen, weiters Einheiten virtueller Währungen und die auf diese entfallenden Wertzuwächse oder durch diese belegte Rechte, nicht aber bloße Ersparnisse, wie etwa nicht eingetretene Wertverluste, Forderungsverzichte oder ersparte Aus- und Abgaben.“
* **§ 165 StGB Abs 7:** „Ein Vermögensbestandteil rührt aus einer kriminellen Tätigkeit (Abs. 5) her, wenn ihn der Täter der kriminellen Tätigkeit durch die Tat erlangt oder für ihre Begehung empfangen hat oder wenn sich in ihm der Wert des ursprünglich erlangten oder empfangenen Vermögensbestandteils verkörpert.“
* **§ 165a StGB Abs 1:** „Wegen Geldwäscherei ist nicht zu bestrafen, wer freiwillig und bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, durch Mitteilung an die Behörde oder auf andere Weise die Sicherstellung wesentlicher Vermögensbestandteile, auf die sich die Geldwäscherei bezogen hat, bewirkt.“
* **§ 165a StGB Abs 2:** „Wenn ohne Zutun des Täters wesentliche Vermögensbestandteile, auf die sich die Geldwäscherei bezogen hat, sichergestellt werden, ist der Täter nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich um die Sicherstellung bemüht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 164 (146 Treffer), § 165 (32), § 165a (0 Treffer). Alle zehn
je Paragraph gelesen; mehr als zehn Treffer, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* **Vortat (§ 164):** OGH RS0120218: »Eine mit gerichtlicher Strafe bedrohte Handlung liegt nur dann vor, wenn sowohl der objektive als auch der subjektive Tatbestand erfüllt sind.« Das ist die Wertung `vortat` (Tatbestand der Vortat, ohne Schuld und Rechtswidrigkeit zu entscheiden).
* **Tathandlung:** OGH RS0119272: »Als Unterstützung durch den Hehler ist jede Handlung anzusehen, die objektiv geeignet ist, dem Täter das Verheimlichen oder Verhandeln zu ermöglichen. Ein Erfolg der Unterstützungshandlung ist für die Erfüllung des Tatbestands nicht erforderlich.« OGH RS0094947: Ein Verheimlichen setzt einen eingesetzten Verschleierungseffekt voraus. OGH RS0095357: »1.) ist ein alternativer Mischtatbestand, 2.) läßt Wahlfeststellungen innert der (nach Ordnungszahlen getrennt beschriebenen) Tatbehandlungen zu.«
* **Vortäter und Beteiligte:** OGH RS0091358: »Der an der Vortat als Täter oder als Mitschuldiger Beteiligte kann sich einer Teilnehmung an derselben strafbaren Handlung (Verwertung des gestohlenen oder veruntreuten Gutes) nicht gesondert schuldig machen.« OGH RS0090397: »Eine nach der materiellen Vollendung des Diebstahls gewährte Unterstützung der Täter durch einen Dritten kann regelmäßig nur dem Tatbestand der Hehlerei nach § 164 Abs 1 Z 1 (allenfalls auch Abs 2 und Abs 3) StGB unterstellt werden«. Deshalb das Feld `anVortatBeteiligt`; die Beteiligung selbst (§ 12) prüft der Aufrufer. OGH RS0090384 (vorherige Zusage kann psychische Beitragstäterschaft sein), RS0094974 (echte Konkurrenz mit Begünstigung) sind Beteiligung und Konkurrenz.
* **Eigentum und Hehlerei:** OGH RS0095488: »Wer an einer Sache bereits Eigentum erworben hat (hier: durch gutgläubigen Erwerb vom befugten Gewerbsmann nach § 367 ABGB) kann, auch wenn er später die wahre Herkunft erfährt, nicht mehr Hehlerei daran begehen« Das ist Teil der Wertung `vortat` (die Sache ist durch die Vortat erlangt und noch „diese Sache“); nicht eigens modelliert.
* **Geldwäscherei Vortäter (§ 165):** OGH RS0133923: »Jede Form der Beteiligung an der Vortat macht zum Vortäter und verhindert damit eine Strafbarkeit nach § 165 Abs 2 StGB.« OGH RS0134848: »Wer selbst Vortäter ist, kann sich seit BGBl I 2010/38 (Inkrafttreten am 1. Juli 2010) der Geldwäscherei nach § 165 Abs 1 StGB strafbar machen ("Eigengeldwäscherei").« Daher wirkt die Beteiligung an der Vortat nur bei Abs 2 (Feld `anVortatBeteiligt`), nicht bei Abs 1 und nicht bei Abs 3 (dort verlangt der Wortlaut keine Vortat, der Rechtssatz betrifft Abs 2).
* **Vortat bei Geldwäscherei:** OGH RS0134411: »Die von § 165 Abs 2 StGB verlangte Vortat muss in dem von § 165 Abs 7 StGB bezeichneten Ursachenzusammenhang ("rührt ... her") für den Täter einen Vermögensbestandteil erbracht haben, tatbestandsmäßig und rechtswidrig begangen worden sein« OGH RS0130928: »Die von § 165 Abs 1 und 2 StGB verlangte Vortat kann auch im Ausland begangen worden sein, muss aber jedenfalls – nach österreichischem Recht beurteilt – einer strafbaren Handlung aus dem in § 165 Abs 1 StGB normierten Vortatenkatalog subsumiert werden können und am Tatort strafbar sein.« Zur Tatortstrafbarkeit sagt § 165 Abs 5 Z 2 selbst eine Ausnahme (Auslandstat); der Rechtssatz nennt sie nicht (siehe Spannungen).
* **Vermögensbestandteile:** OGH RS0142707: »Ein auf einem Konto eingelangter, aus einer Vortat iSd § 165 StGB herrührender Buchgeldbetrag ist grundsätzlich ein geldwäschereitauglicher Vermögensbestandteil iSd § 165 Abs 6 StGB.« OGH RS0093878 (Giralgeld), RS0129615 (alternatives Mischdelikt: mehrere Begehungsformen am selben Vermögensbestandteil sind eine Tat), RS0129616 (»An sich gebracht« bei faktischer Verfügungsmacht) und RS0094983 (Geldkoffer, Tarnungseffekt) sind Auslegung von Tathandlung und Gegenstand.
* **§ 165a:** Zu § 165a wurden keine Rechtssätze gefunden (0 Treffer).

## Spannungen

### Der Rechtssatz verlangt Strafbarkeit am Tatort bei Auslandstaten, ohne die Ausnahme der Richtlinientaten zu nennen
**Art:** Höchstgericht

**Wortlaut:** § 165 Abs 5 Z 2 Satz 1: „im Ausland begangen wurden, ohne den österreichischen Strafgesetzen zu unterliegen, aber sowohl nach den österreichischen Strafgesetzen als auch – sofern es sich nicht um Taten nach Art. 2 Z 1 lit. a bis e und h der Richtlinie (EU) 2018/1673 über die strafrechtliche Bekämpfung der Geldwäsche, ABl.“

**Rechtsprechung:** OGH RS0130928 (22. Februar 2022): »muss aber jedenfalls – nach österreichischem Recht beurteilt – einer strafbaren Handlung aus dem in § 165 Abs 1 StGB normierten Vortatenkatalog subsumiert werden können und am Tatort strafbar sein.«

**Modell:** Das Modell folgt dem Wortlaut: Die Tatortstrafbarkeit wird bei den Taten nach Art 2 Z 1 lit a bis e und h der Richtlinie nicht verlangt (`istKriminelleTaetigkeit`, Feld `richtlinientat`). Ob der Rechtssatz die Ausnahme verneint, ist nicht entschieden; der Rechtssatz sagt über sie nichts. Die Ausnahme für Richtlinientaten steht seit BGBl I Nr 159/2021 in der Gesamtfassung; der Rechtssatz trägt eine Entscheidung vom 22. Februar 2022, also nach dieser Änderung. Dass er die Ausnahme übergeht, ist deshalb keine belegte Folge einer Novelle.

**Wortlautfragen:**
* § 164 Abs 4 Satz 2 verlangt eine Vortat, die „aus einem anderen Grund als wegen gewerbsmäßiger Begehung“ mit mindestens fünf Jahren bedroht ist; das Modell nimmt den Höchstrahmen der Vortat ohne Gewerbsmäßigkeit als Eingabe (`vortatDrohungOhneGewerbsmaessigkeit`).
* § 164 Abs 5 nennt unter den ausgeschlossenen Vortaten auch § 138 Z 2 (Eingriff in Jagd- oder Fischereirecht); das Modell führt die ausgeschlossenen Vortaten nur als Bool (`vortatAusgeschlossen`).

## Befunde

* **Stufen der Hehlerei streng (`hehlerei_stufen`):** Genau 5 000 Euro: bis zu sechs Monaten oder Geldstrafe, ein Cent mehr bis zu zwei Jahre; 300 000 Euro:
  bis zu zwei Jahre, ein Cent mehr sechs Monate bis fünf Jahre; ebenso bei Gewerbsmäßigkeit.
* **Geringer Wert aus Not (`hehlerei_privileg`):** Bis zu einem Monat oder 60 Tagessätze, es sei denn, die Vortat gehört zu den ausgeschlossenen; bei Angehörigen nicht zu bestrafen.
* **Geldwäscherei: Vortäter (`geldwaescherei_vortaeter`):** Der Vortäter kann nach Abs 1 strafbar sein, nach Abs 2 nicht (OGH RS0133923 betrifft Abs 2); nach Abs 3 schließt der Wortlaut ihn nicht aus.
* **Geldwäscherei für eine Organisation (`geldwaescherei_organisation`):** Abs 3 verlangt Verfügungsmacht der Organisation, Auftrag oder Interesse und Wissen davon, aber keine kriminelle Tätigkeit nach Abs 5 und kein Herrühren; fehlt eines der drei Merkmale, ist der Tatbestand nicht erfüllt.
* **Stufe bei 50 000 Euro streng (`geldwaescherei_stufe`):** Genau 50 000 Euro: sechs Monate bis fünf Jahre; ein Cent mehr: ein bis zehn Jahre.
* **Kriminelle Tätigkeit (`kriminelleTaetigkeit_grenze`, `kriminelleTaetigkeit_sanktG16b`):** Mehr als ein Jahr (genau 12 Monate nicht), oder eine der aufgezählten Vortaten; die unterlassene Meldung nach § 16b Sanktionengesetz 2024 zählt für Geldwäscherei ab dem 24. Dezember 2026.
* **Tätige Reue (`taetigeReue165a_pruefung`):** Abs 1 und Abs 2.

**Annahmen:**
* Alle Wertungen (Vortat, Verheimlichen, Wissen) und der Wert in Cent sind Eingaben des Aufrufers.
* Gewerbsmäßigkeit (§ 70) und die Zugehörigkeit zu einer kriminellen Vereinigung (§ 278) sind Eingaben.

## Nicht modelliert

* Zusammenrechnung (§ 29), Konkurrenz, Verjährung, Beteiligung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 164, 165, 165a StGB, OGH RS0120218, RS0119272, RS0094947, RS0095357, RS0091358, RS0090397, RS0090384, RS0094974 | `hehlerei_stufen`, `hehlerei_vortat`, `hehlerei_privileg`, `kriminelleTaetigkeit_grenze`, `kriminelleTaetigkeit_sanktG16b`

namespace AustrianLawLean.StGB.Hehlerei

open AustrianLawLean.Grundlagen (Datum)

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis Verfolgung aus ausMitAufhebung uebersteigt)
open AustrianLawLean.StGB.Betrugsdelikte (Stelle)

/-! ## § 164: Hehlerei -/

/-- Tathandlung der Hehlerei. -/
inductive Handlung164 where
  /-- Abs 1: den Täter nach der Tat dabei unterstützen, die Sache zu verheimlichen oder zu verwerten. -/
  | unterstuetzen
  /-- Abs 2: eine solche Sache kaufen, sonst an sich bringen oder einem Dritten verschaffen. -/
  | erwerben
  /-- Keine der beiden. -/
  | keine
  deriving DecidableEq, Repr

/-- Sachverhalt der Hehlerei. -/
structure Hehlerei where
  handlung : Handlung164
  /-- Die Vortat ist eine mit Strafe bedrohte Handlung gegen fremdes Vermögen (objektiver und subjektiver Tatbestand, OGH RS0120218),
      und die Sache wurde durch sie erlangt. -/
  vortat : Wertung
  /-- Der Hehler ist an der Vortat beteiligt (macht ihn zum Vortäter, OGH RS0091358). -/
  anVortatBeteiligt : Bool
  /-- Wert der Sache in Cent. -/
  wertCent : Nat
  /-- Gewerbsmäßig (§ 70). -/
  gewerbsmaessig : Bool
  /-- Abs 4 Satz 2: Höchstrahmen der Vortat in Monaten, ohne die Gewerbsmäßigkeit als Grund (die Vortat ist „aus einem anderen
      Grund“ mit mindestens fünf Jahren bedroht). -/
  vortatDrohungOhneGewerbsmaessigkeit : Nat
  /-- Der Hehler kennt die Umstände, die die Strafdrohung der Vortat begründen. -/
  kenntnisUmstaende : Bool
  /-- Abs 5: aus Not, Unbesonnenheit oder zur Befriedigung eines Gelüstes. -/
  notUnbesonnenheitGeluest : Wertung
  /-- Abs 5: Sache geringen Wertes. -/
  geringerWert : Wertung
  /-- Abs 5 letzter Halbsatz: Die Vortat ist ein Einbruchs- oder Waffendiebstahl nach § 129 Abs 2, räuberischer Diebstahl (§ 131),
      schwerer Eingriff nach § 138 Z 2, Raub (§ 142), schwerer Raub (§ 143), Erpressung (§ 144) oder schwere Erpressung (§ 145). -/
  vortatAusgeschlossen : Bool
  /-- Abs 7: Die Vortat wurde zum Nachteil eines nahen Angehörigen (Ehegatte, eingetragener Partner, Verwandter in gerader Linie,
      Bruder, Schwester) begangen. -/
  vortatNaherAngehoeriger : Bool
  /-- Abs 7: Nachteil eines anderen Angehörigen mit Hausgemeinschaft. -/
  vortatAndererAngehoerigerHausgemeinschaft : Bool

/-- § 164 Abs 1 und 2: Tatbestand (die Sache stammt aus einer Vortat; der Täter ist nicht an ihr beteiligt).
    @key p164/abs1 p164/abs2 -/
def tatbestand164 (h : Hehlerei) : Wertung :=
  match h.handlung with
  | .keine => .nein
  | _ => if h.anVortatBeteiligt then .nein else h.vortat

/-- § 164 Abs 4 Satz 2: Die Vortat ist aus einem anderen Grund als wegen Gewerbsmäßigkeit mit mindestens fünf Jahren (60 Monate)
    bedroht, und der Hehler kennt die Umstände.
    @key p164/abs4/satz2 -/
def qualifiziertDurchVortat (h : Hehlerei) : Bool := decide (60 ≤ h.vortatDrohungOhneGewerbsmaessigkeit) && h.kenntnisUmstaende

/-- § 164 Abs 3 und 4: Strafdrohung. Abs 1 und 2: bis sechs Monate oder 360 Tagessätze; Wert über 5 000 Euro: bis zwei Jahre;
    Wert über 300 000 Euro, Gewerbsmäßigkeit oder qualifizierende Vortat: sechs Monate bis fünf Jahre.
    @key p164/abs3 p164/abs4/satz1 -/
def rahmen164 (h : Hehlerei) : Rahmen :=
  if uebersteigt h.wertCent Delikte.wertgrenzeGrossCent || h.gewerbsmaessig || qualifiziertDurchVortat h then Rahmen.vonBis 6 60
  else if uebersteigt h.wertCent Delikte.wertgrenzeKleinCent then Rahmen.bis' 24
  else Rahmen.bisOderGeld 6 360

/-- § 164 Abs 5: Das Privileg: Not, Unbesonnenheit oder Gelüste bei einer Sache geringen Wertes, sofern die Vortat keine der
    ausgeschlossenen ist (bis ein Monat oder 60 Tagessätze).
    @key p164/abs5 -/
def privileg (h : Hehlerei) : Wertung :=
  if h.vortatAusgeschlossen then .nein else Wertung.und h.notUnbesonnenheitGeluest h.geringerWert

/-- § 164 Abs 7: Das Privileg wird nicht bestraft, wenn die Vortat zum Nachteil eines Angehörigen begangen wurde.
    @key p164/abs7 -/
def angehoerigenprivileg (h : Hehlerei) : Wertung :=
  Wertung.ofBool (h.vortatNaherAngehoeriger || h.vortatAndererAngehoerigerHausgemeinschaft)

/-- § 164: Prüfausgang. Das Privileg (Abs 5) ersetzt den Rahmen; ist es offen, ist der Ausgang offen.
    Abs 7 hebt die Strafe nur in diesem Fall auf. -/
def hehlerei (h : Hehlerei) : Ergebnis :=
  match tatbestand164 h with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match privileg h with
    | .ja => ausMitAufhebung .ja (angehoerigenprivileg h) (Rahmen.bisOderGeld 1 60)
    | .nein => .strafbar (rahmen164 h)
    | .offen => .offen

/-- § 164 Abs 6: Verfolgung nur mit Ermächtigung des durch die Vortat Verletzten, wenn die Tat nach Abs 5 begangen wurde.
    @key p164/abs6 -/
def verfolgung164 (h : Hehlerei) : Verfolgung :=
  if privileg h = .ja then .nurMitErmaechtigung else .allgemein

/-- Beispiel: Ein Händler kauft eine gestohlene Sache. -/
def beispielHehlerei : Hehlerei :=
  { handlung := .erwerben, vortat := .ja, anVortatBeteiligt := false, wertCent := 100000, gewerbsmaessig := false,
    vortatDrohungOhneGewerbsmaessigkeit := 0, kenntnisUmstaende := false, notUnbesonnenheitGeluest := .nein, geringerWert := .nein,
    vortatAusgeschlossen := false, vortatNaherAngehoeriger := false, vortatAndererAngehoerigerHausgemeinschaft := false }

/-- **Satz (Stufen, streng):** 5 000 Euro: bis sechs Monate oder Geldstrafe; ein Cent mehr: bis zwei Jahre; 300 000 Euro: bis zwei
    Jahre; ein Cent mehr oder Gewerbsmäßigkeit: sechs Monate bis fünf Jahre; ebenso bei Vortat mit mindestens fünf Jahren und
    Kenntnis (59 Monate genügen nicht). -/
theorem hehlerei_stufen :
    hehlerei beispielHehlerei = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    hehlerei { beispielHehlerei with wertCent := Delikte.wertgrenzeKleinCent } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    hehlerei { beispielHehlerei with wertCent := Delikte.wertgrenzeKleinCent + 1 } = .strafbar (Rahmen.bis' 24) ∧
    hehlerei { beispielHehlerei with wertCent := Delikte.wertgrenzeGrossCent } = .strafbar (Rahmen.bis' 24) ∧
    hehlerei { beispielHehlerei with wertCent := Delikte.wertgrenzeGrossCent + 1 } = .strafbar (Rahmen.vonBis 6 60) ∧
    hehlerei { beispielHehlerei with gewerbsmaessig := true } = .strafbar (Rahmen.vonBis 6 60) ∧
    hehlerei { beispielHehlerei with vortatDrohungOhneGewerbsmaessigkeit := 60, kenntnisUmstaende := true } =
      .strafbar (Rahmen.vonBis 6 60) ∧
    hehlerei { beispielHehlerei with vortatDrohungOhneGewerbsmaessigkeit := 59, kenntnisUmstaende := true } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    hehlerei { beispielHehlerei with vortatDrohungOhneGewerbsmaessigkeit := 60, kenntnisUmstaende := false } =
      .strafbar (Rahmen.bisOderGeld 6 360) := by decide

/-- **Satz (Vortat, Beteiligte):** Ohne Vortat oder bei Beteiligung an der Vortat ist § 164 nicht erfüllt; ist die Vortat offen, ist
    der Ausgang offen. -/
theorem hehlerei_vortat :
    hehlerei { beispielHehlerei with vortat := .nein } = .nichtErfuellt ∧
    hehlerei { beispielHehlerei with anVortatBeteiligt := true } = .nichtErfuellt ∧
    hehlerei { beispielHehlerei with vortat := .offen } = .offen ∧
    hehlerei { beispielHehlerei with handlung := .keine } = .nichtErfuellt := by decide

/-- **Satz (Privileg, Abs 5 bis 7):** Aus Not bei geringem Wert: bis ein Monat oder 60 Tagessätze, mit Ermächtigung; ist die Vortat
    eine der ausgeschlossenen, gilt die Regel nicht; bei Angehörigen als Opfer der Vortat ist nicht zu bestrafen. -/
theorem hehlerei_privileg :
    hehlerei { beispielHehlerei with notUnbesonnenheitGeluest := .ja, geringerWert := .ja } = .strafbar (Rahmen.bisOderGeld 1 60) ∧
    verfolgung164 { beispielHehlerei with notUnbesonnenheitGeluest := .ja, geringerWert := .ja } = .nurMitErmaechtigung ∧
    verfolgung164 beispielHehlerei = .allgemein ∧
    hehlerei { beispielHehlerei with notUnbesonnenheitGeluest := .ja, geringerWert := .ja, vortatAusgeschlossen := true } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    hehlerei { beispielHehlerei with notUnbesonnenheitGeluest := .ja, geringerWert := .ja, vortatNaherAngehoeriger := true } =
      .strafaufgehoben (Rahmen.bisOderGeld 1 60) ∧
    hehlerei { beispielHehlerei with notUnbesonnenheitGeluest := .ja, geringerWert := .ja,
                                     vortatAndererAngehoerigerHausgemeinschaft := true } = .strafaufgehoben (Rahmen.bisOderGeld 1 60) ∧
    hehlerei { beispielHehlerei with vortatNaherAngehoeriger := true } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    hehlerei { beispielHehlerei with notUnbesonnenheitGeluest := .offen, geringerWert := .ja } = .offen := by decide

/-! ## § 165: Geldwäscherei -/

/-- Wertgrenze des § 165 Abs 4: 50 000 Euro (in Cent). -/
def wertgrenzeGeldwaescherei : Nat := 5000000

/-- Ab diesem Tag (§ 325 Abs 2) nennt § 165 Abs 5 auch § 16b Sanktionengesetz 2024. -/
def sanktG16bAb : Datum := ⟨2026, 12, 24⟩

/-- § 165 Abs 5: Kriminelle Tätigkeit. -/
structure KriminelleTaetigkeit where
  /-- Höchststrafe der Tat in Monaten (Freiheitsstrafe). -/
  drohungBisMonate : Nat
  /-- Eine der aufgezählten Taten: §§ 223, 229, 289, 293, 295 StGB, §§ 27 oder 30 Suchtmittelgesetz. -/
  aufgezaehlteTat : Bool
  /-- Z 1: unterliegt den österreichischen Strafgesetzen und wurde rechtswidrig begangen. -/
  inlandUndRechtswidrig : Bool
  /-- Z 2: im Ausland begangen, ohne den österreichischen Strafgesetzen zu unterliegen, aber nach österreichischem Recht
      tatbestandsmäßig und rechtswidrig. -/
  auslandNachOesterreichischemRecht : Bool
  /-- Z 2: Taten nach Art 2 Z 1 lit a bis e und h der Richtlinie (EU) 2018/1673: Tatortstrafbarkeit nicht verlangt. -/
  richtlinientat : Bool
  /-- Z 2: auch nach den Gesetzen des Tatorts eine mit gerichtlicher Strafe bedrohte Handlung. -/
  tatortStrafbar : Bool
  /-- Eine Tat nach § 16b Sanktionengesetz 2024 (unterlassene Meldung von Vermögenswerten oder Informationen), seit
      24. Dezember 2026 aufgezählt. -/
  sanktG16b : Bool

/-- § 165 Abs 5: Kriminelle Tätigkeiten sind mit mehr als einjähriger Freiheitsstrafe oder nach den aufgezählten Vorschriften mit
    Strafe bedrohte Handlungen, wenn sie Z 1 oder Z 2 erfüllen. Ob jemand verurteilt werden kann, ist nicht verlangt (Z 2 Satz 2).
    `tatTag` ist der Tag der Geldwäscherei: § 16b Sanktionengesetz 2024 steht erst seit dem 24. Dezember 2026 in der Aufzählung.
    @key p165/abs5/satz1 p165/abs5/z1 p165/abs5/z2/satz1 p165/abs5/z2/satz2 -/
def istKriminelleTaetigkeit (tatTag : Datum) (k : KriminelleTaetigkeit) : Bool :=
  (decide (12 < k.drohungBisMonate) || k.aufgezaehlteTat || (k.sanktG16b && Datum.le sanktG16bAb tatTag)) &&
    (k.inlandUndRechtswidrig || (k.auslandNachOesterreichischemRecht && (k.tatortStrafbar || k.richtlinientat)))

/-- Eine Tat ist erst bei mehr als einem Jahr eine kriminelle Tätigkeit: Genau zwölf Monate genügen nicht, dreizehn schon. -/
theorem kriminelleTaetigkeit_grenze :
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨12, false, true, false, false, false, false⟩ = false ∧
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨13, false, true, false, false, false, false⟩ = true ∧
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨0, true, true, false, false, false, false⟩ = true ∧
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨60, false, false, true, false, true, false⟩ = true ∧
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨60, false, false, true, false, false, false⟩ = false ∧
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨60, false, false, true, true, false, false⟩ = true ∧
    istKriminelleTaetigkeit ⟨2026, 12, 30⟩ ⟨60, false, false, false, false, true, false⟩ = false := by decide

/-- **Satz (§ 16b Sanktionengesetz 2024):** Die unterlassene Meldung (höchstens ein Jahr) ist seit 24. Dezember 2026 eine kriminelle Tätigkeit, für Geldwäscherei davor nicht; sonst ändert sich nichts. -/
theorem kriminelleTaetigkeit_sanktG16b :
    istKriminelleTaetigkeit ⟨2026, 12, 24⟩ ⟨12, false, true, false, false, false, true⟩ = true ∧
    istKriminelleTaetigkeit ⟨2026, 12, 23⟩ ⟨12, false, true, false, false, false, true⟩ = false ∧
    istKriminelleTaetigkeit ⟨2027, 1, 1⟩ ⟨12, false, true, false, false, false, false⟩ = false ∧
    istKriminelleTaetigkeit ⟨2026, 12, 23⟩ ⟨12, true, true, false, false, false, true⟩ = true ∧
    istKriminelleTaetigkeit ⟨2027, 1, 1⟩ ⟨12, false, false, false, false, false, true⟩ = false := by decide

/-- Der Gegenstand: ein Vermögensbestandteil im Sinn des Abs 6 und 7. -/
structure Vermoegensbestandteil where
  /-- Wert in Cent. -/
  wertCent : Nat
  /-- Bloße Ersparnis (nicht eingetretene Wertverluste, Forderungsverzichte, ersparte Aus- und Abgaben): kein Vermögensbestandteil. -/
  blosseErsparnis : Bool
  /-- Der Vermögensbestandteil rührt aus der kriminellen Tätigkeit her (erlangt, empfangen oder Wert verkörpert, Abs 7). -/
  herruehrt : Wertung

/-- Tathandlung der Geldwäscherei (Einleitung des Abs 1).
    @key p165/abs1/satz1 -/
inductive Handlung165 where
  /-- Abs 1 Z 1: umwandeln oder einem anderen übertragen, mit Verschleierungs- oder Unterstützungsvorsatz. -/
  | umwandelnMitVorsatz
  /-- Abs 1 Z 2: wahre Natur, Herkunft, Lage, Verfügung oder Bewegung verheimlichen oder verschleiern. -/
  | verheimlichen
  /-- Abs 2: erwerben, an sich bringen, besitzen, umwandeln, übertragen oder sonst verwenden; Wissen um die Herkunft zur Zeit des
      Erlangens. -/
  | erwerbenMitWissen
  /-- Abs 3: Vermögensbestandteile unter der Verfügungsmacht einer kriminellen Organisation oder terroristischen Vereinigung im
      Auftrag oder Interesse erwerben usw., mit Wissen. -/
  | organisationMitWissen
  | keine
  deriving DecidableEq, Repr

/-- Sachverhalt der Geldwäscherei. -/
structure Geldwaescherei where
  /-- Tag der Geldwäscherei (bestimmt, welche Aufzählung in § 165 Abs 5 gilt). -/
  tatTag : Datum
  handlung : Handlung165
  gegenstand : Vermoegensbestandteil
  taetigkeit : KriminelleTaetigkeit
  /-- Vorsatz oder Wissen, wie die Handlung es verlangt (Abs 1: Verschleierungsvorsatz, Abs 2: Wissen um die Herkunft zur Zeit des Erlangens, Abs 3: Wissen von der Verfügungsmacht der Organisation zur Zeit des Erlangens). -/
  vorsatzOderWissen : Wertung
  /-- Der Täter ist an der Vortat beteiligt (kein Täter nach Abs 2, OGH RS0133923; Abs 1 „Eigengeldwäscherei“ bleibt möglich,
      OGH RS0134848). -/
  anVortatBeteiligt : Bool
  /-- Abs 4: Mitglied einer kriminellen Vereinigung, die sich zur fortgesetzten Geldwäscherei verbunden hat. -/
  vereinigung : Bool
  /-- Abs 3: Der Vermögensbestandteil unterliegt der Verfügungsmacht einer kriminellen Organisation (§ 278a) oder einer
      terroristischen Vereinigung (§ 278b); nur bei `organisationMitWissen` erheblich. -/
  verfuegungsmachtOrganisation : Wertung
  /-- Abs 3: Der Täter handelt im Auftrag oder Interesse der Organisation; nur bei `organisationMitWissen` erheblich. -/
  imAuftragOderInteresse : Wertung

/-- § 165 Abs 1 bis 3, 6 und 7: Tatbestand. Abs 3 knüpft an die Verfügungsmacht der Organisation, an Auftrag oder Interesse und an
    das Wissen an; eine kriminelle Tätigkeit nach Abs 5, das Herrühren und der Ausschluss des Vortäters (er stützt sich auf OGH
    RS0133923, die Abs 2 betrifft) gelten dort nicht. Eine bloße Ersparnis ist auch hier kein Vermögensbestandteil.
    @key p165/abs3 -/
def tatbestand165 (g : Geldwaescherei) : Wertung :=
  if g.handlung = .keine || g.gegenstand.blosseErsparnis then .nein
  else if g.handlung = .organisationMitWissen then
    Wertung.und g.verfuegungsmachtOrganisation (Wertung.und g.imAuftragOderInteresse g.vorsatzOderWissen)
  else if !istKriminelleTaetigkeit g.tatTag g.taetigkeit then .nein
  else if g.anVortatBeteiligt && g.handlung = .erwerbenMitWissen then .nein
  else Wertung.und g.gegenstand.herruehrt g.vorsatzOderWissen

/-- § 165 Abs 1 bis 4: sechs Monate bis fünf Jahre; Wert über 50 000 Euro oder Vereinigung: ein bis zehn Jahre.
    @key p165/abs1/z1 p165/abs1/z2 p165/abs1/s1 p165/abs2 p165/abs4 p165/abs6 p165/abs7 -/
def geldwaescherei (g : Geldwaescherei) : Ergebnis :=
  aus (tatbestand165 g)
    (if uebersteigt g.gegenstand.wertCent wertgrenzeGeldwaescherei || g.vereinigung then Rahmen.vonBis 12 120 else Rahmen.vonBis 6 60)

/-- Beispiel: Ein Täter wandelt Geld aus einem Betrug um, um die Herkunft zu verschleiern. -/
def beispielGeldwaesche : Geldwaescherei :=
  { tatTag := ⟨2026, 12, 30⟩, handlung := .umwandelnMitVorsatz, gegenstand := ⟨100000, false, .ja⟩, taetigkeit := ⟨36, false, true, false, false, false, false⟩,
    vorsatzOderWissen := .ja, anVortatBeteiligt := false, vereinigung := false, verfuegungsmachtOrganisation := .ja,
    imAuftragOderInteresse := .ja }

/-- **Satz (Stufe bei 50 000 Euro, streng):** Genau 50 000 Euro: sechs Monate bis fünf Jahre; ein Cent mehr oder Vereinigung: ein bis
    zehn Jahre. -/
theorem geldwaescherei_stufe :
    geldwaescherei beispielGeldwaesche = .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨wertgrenzeGeldwaescherei, false, .ja⟩ } = .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨wertgrenzeGeldwaescherei + 1, false, .ja⟩ } =
      .strafbar (Rahmen.vonBis 12 120) ∧
    geldwaescherei { beispielGeldwaesche with vereinigung := true } = .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (Vortäter):** Wer an der Vortat beteiligt ist, ist nach Abs 2 und 3 nicht Täter der Geldwäscherei, kann es aber nach Abs 1
    sein (Eigengeldwäscherei). -/
theorem geldwaescherei_vortaeter :
    geldwaescherei { beispielGeldwaesche with anVortatBeteiligt := true } = .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaescherei { beispielGeldwaesche with handlung := .erwerbenMitWissen, anVortatBeteiligt := true } = .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with handlung := .erwerbenMitWissen, anVortatBeteiligt := false } =
      .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaescherei { beispielGeldwaesche with handlung := .organisationMitWissen, anVortatBeteiligt := true } =
      .strafbar (Rahmen.vonBis 6 60) := by
  decide

/-- **Satz (Abs 3, Organisation):** Die Geldwäscherei für eine kriminelle Organisation verlangt weder eine kriminelle Tätigkeit nach
    Abs 5 noch das Herrühren und schließt den Vortäter nicht aus; es braucht die Verfügungsmacht der Organisation, Auftrag oder
    Interesse und das Wissen. Fehlt eines davon, ist der Tatbestand nicht erfüllt; ist es offen, ist der Ausgang offen. -/
theorem geldwaescherei_organisation :
    geldwaescherei { beispielGeldwaesche with taetigkeit := ⟨0, false, false, false, false, false, false⟩,
                                              gegenstand := ⟨100000, false, .nein⟩, handlung := .organisationMitWissen } =
      .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaescherei { beispielGeldwaesche with handlung := .organisationMitWissen, verfuegungsmachtOrganisation := .nein } =
      .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with handlung := .organisationMitWissen, imAuftragOderInteresse := .nein } =
      .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with handlung := .organisationMitWissen, vorsatzOderWissen := .nein } = .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with handlung := .organisationMitWissen, imAuftragOderInteresse := .offen } = .offen ∧
    geldwaescherei { beispielGeldwaesche with handlung := .organisationMitWissen, gegenstand := ⟨100000, true, .ja⟩ } =
      .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with handlung := .erwerbenMitWissen, verfuegungsmachtOrganisation := .nein } =
      .strafbar (Rahmen.vonBis 6 60) := by decide

/-- **Satz (Gegenstand, Vortat, Wissen):** Eine bloße Ersparnis ist kein Vermögensbestandteil; ohne kriminelle Tätigkeit keine
    Geldwäscherei; ist das Wissen oder das Herrühren offen, ist der Ausgang offen. -/
theorem geldwaescherei_gegenstand :
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨100000, true, .ja⟩ } = .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with taetigkeit := ⟨12, false, true, false, false, false, false⟩ } = .nichtErfuellt ∧
    geldwaescherei { beispielGeldwaesche with vorsatzOderWissen := .offen } = .offen ∧
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨100000, false, .offen⟩ } = .offen ∧
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨100000, false, .nein⟩ } = .nichtErfuellt := by decide

/-! ## § 165a: Tätige Reue -/

/-- Sachverhalt der tätigen Reue bei Geldwäscherei. -/
structure Reue165a where
  /-- Abs 1: Der Täter hat freiwillig durch Mitteilung oder auf andere Weise die Sicherstellung wesentlicher Vermögensbestandteile
      bewirkt. -/
  sicherstellungBewirkt : Bool
  /-- Abs 2: Wesentliche Vermögensbestandteile wurden ohne Zutun des Täters sichergestellt. -/
  sichergestelltOhneZutun : Bool
  /-- Abs 2: Der Täter hat sich in Unkenntnis dessen freiwillig und ernstlich um die Sicherstellung bemüht. -/
  ernstlichBemueht : Bool
  /-- Freiwilligkeit. -/
  freiwillig : Bool
  /-- Die Stelle, die vom Verschulden des Täters schon erfahren hat (`none`: noch keine). Eine Behörde im Sinn des § 151 Abs 3
      schließt Abs 1 aus. -/
  kenntnisVon : Option Stelle

/-- § 165a Abs 1: Bevor eine Behörde (§ 151 Abs 3) vom Verschulden erfahren hat.
    @key p165a/abs1 -/
def vorKenntnis (k : Option Stelle) : Bool :=
  match k with
  | none => true
  | some s => !s.istBehoerde

/-- § 165a: Wirkt die tätige Reue? Abs 1 (freiwillige Sicherstellung vor der Kenntnis der Behörde) oder Abs 2 (Sicherstellung ohne
    Zutun, ernstliches Bemühen in Unkenntnis; die Kenntnis der Behörde ist dort nicht genannt).
    @key p165a/abs2 -/
def taetigeReue165a (r : Reue165a) : Bool :=
  (r.freiwillig && vorKenntnis r.kenntnisVon && r.sicherstellungBewirkt) ||
    (r.sichergestelltOhneZutun && r.freiwillig && r.ernstlichBemueht)

/-- **Satz:** Abs 1 verlangt, dass noch keine Behörde Kenntnis hat (Konkursgericht ist keine Behörde, OGH RS0119506 zu § 151 Abs 3);
    Abs 2 nennt diese Voraussetzung nicht. -/
theorem taetigeReue165a_pruefung :
    taetigeReue165a ⟨true, false, false, true, none⟩ = true ∧
    taetigeReue165a ⟨true, false, false, true, some .strafverfolgungsbehoerde⟩ = false ∧
    taetigeReue165a ⟨true, false, false, true, some .konkursOderAusgleichsgericht⟩ = true ∧
    taetigeReue165a ⟨true, false, false, false, none⟩ = false ∧
    taetigeReue165a ⟨false, true, true, true, some .strafverfolgungsbehoerde⟩ = true ∧
    taetigeReue165a ⟨false, true, false, true, none⟩ = false := by decide

/-- § 165a mit Strafaufhebung: Tatbestand erfüllt, aber „nicht zu bestrafen“. -/
def geldwaeschereiMitReue (g : Geldwaescherei) (r : Reue165a) : Ergebnis :=
  ausMitAufhebung (tatbestand165 g) (Wertung.ofBool (taetigeReue165a r))
    (if uebersteigt g.gegenstand.wertCent wertgrenzeGeldwaescherei || g.vereinigung then Rahmen.vonBis 12 120 else Rahmen.vonBis 6 60)

/-- **Satz:** Mit wirksamer tätiger Reue ist die Geldwäscherei nicht zu bestrafen (`strafaufgehoben`); ohne sie bleibt sie strafbar. -/
theorem geldwaescherei_reue :
    geldwaeschereiMitReue beispielGeldwaesche ⟨true, false, false, true, none⟩ = .strafaufgehoben (Rahmen.vonBis 6 60) ∧
    geldwaeschereiMitReue beispielGeldwaesche ⟨false, false, false, true, none⟩ = .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaeschereiMitReue { beispielGeldwaesche with handlung := .keine } ⟨true, false, false, true, none⟩ = .nichtErfuellt := by decide

/-- **Satz (Wertgrenze der Geldwäscherei, 50 000 Euro, Zahl festgehalten):** Genau 50 000 Euro bleiben in der unteren Stufe, ein Cent
    mehr hebt auf die obere; die Stufe hängt nicht an der Beispielzahl, sondern am Wert der Grenze. -/
theorem geldwaescherei_grenze_zahl :
    wertgrenzeGeldwaescherei = 5000000 ∧
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨5000000, false, .ja⟩ } = .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaescherei { beispielGeldwaesche with gegenstand := ⟨5000001, false, .ja⟩ } = .strafbar (Rahmen.vonBis 12 120) ∧
    geldwaeschereiMitReue { beispielGeldwaesche with gegenstand := ⟨5000000, false, .ja⟩ } ⟨false, false, false, true, none⟩ =
      .strafbar (Rahmen.vonBis 6 60) ∧
    geldwaeschereiMitReue { beispielGeldwaesche with gegenstand := ⟨5000001, false, .ja⟩ } ⟨false, false, false, true, none⟩ =
      .strafbar (Rahmen.vonBis 12 120) ∧
    geldwaeschereiMitReue { beispielGeldwaesche with vereinigung := true } ⟨false, false, false, true, none⟩ =
      .strafbar (Rahmen.vonBis 12 120) := by decide

end AustrianLawLean.StGB.Hehlerei

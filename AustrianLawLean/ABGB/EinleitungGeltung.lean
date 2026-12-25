import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Einleitung des ABGB: Geltung der Gesetze (§§ 1, 2, 3, 5, 8, 9 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`), Einleitung „Von den bürgerlichen Gesetzen überhaupt“: § 1 (`NOR12017691`, „Begriff des bürgerlichen Rechtes“), § 2 (`NOR12017692`), § 3 (`NOR12017693`, „Anfang der Wirksamkeit der Gesetze“), § 5 (`NOR12017695`), § 8 (`NOR12017698`). Zur Gegenüberstellung bei § 3: Bundes-Verfassungsgesetz Art. 49 (`NOR40152501`), Modul `BVG.Gesetzgebung`. § 4, § 6 und § 7 gehören zu anderen Paketen (§ 6 und § 7: Modul `ABGB.Auslegung`).

Zitate:
* **§ 1 ABGB:** „Der Inbegriff der Gesetze, wodurch die Privat-Rechte und Pflichten der Einwohner des Staates unter sich bestimmt werden, macht das bürgerliche Recht in demselben aus.“
* **§ 2 ABGB:** „Sobald ein Gesetz gehörig kund gemacht worden ist, kann sich niemand damit entschuldigen, daß ihm dasselbe nicht bekannt geworden sey.“
* **§ 3 ABGB:** „Die Wirksamkeit eines Gesetzes und die daraus entspringenden rechtlichen Folgen nehmen gleich nach der Kundmachung ihren Anfang; es wäre denn, daß in dem kund gemachten Gesetze selbst der Zeitpunct seiner Wirksamkeit weiter hinaus bestimmt würde.“
* **§ 5 ABGB:** „Gesetze wirken nicht zurück; sie haben daher auf vorhergegangene Handlungen und auf vorher erworbene Rechte keinen Einfluß.“
* **§ 9 ABGB** (`NOR12017699`): „Gesetze behalten so lange ihre Kraft, bis sie von dem Gesetzgeber abgeändert oder ausdrücklich aufgehoben werden.“
* **§ 8 ABGB:** „Nur dem Gesetzgeber steht die Macht zu, ein Gesetz auf eine allgemein verbindliche Art zu erklären. Eine solche Erklärung muß auf alle noch zu entscheidende Rechtsfälle angewendet werden, dafern der Gesetzgeber nicht hinzufügt, daß seine Erklärung bey Entscheidung solcher Rechtsfälle, welche die vor der Erklärung unternommenen Handlungen und angesprochenen Rechte zum Gegenstande haben, nicht bezogen werden solle.“
* **Art. 49 Abs. 1 B-VG (nur zur Gegenüberstellung bei § 3):** „Soweit nicht ausdrücklich anderes bestimmt ist, treten sie mit Ablauf des Tages ihrer Kundmachung in Kraft und gelten für das gesamte Bundesgebiet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1 drei (alle gelesen), § 2 dreiundzwanzig (die ersten zehn gelesen, weitere nicht abgefragt), § 3 acht (alle gelesen), § 5 hundertfünfzehn (die ersten zehn gelesen, weitere nicht abgefragt), § 8 fünfzehn (die ersten zehn gelesen, weitere nicht abgefragt). Gelesen, hier verwendet:
* **OGH RS0008650** (`ECLI:AT:OGH0002:1977:RS0008650`, zu § 1): Unter „bürgerlichem Recht“ im Sinn der EGZPO sei nicht nur inländisches Recht zu verstehen; es seien »sämtliche materielle Vorschriften des jeweils auf einen Rechtsfall in Österreich anzuwendenden Privatrechtes« gemeint (nur zitiert, nicht modelliert).
* **OGH RS0008652** (`ECLI:AT:OGH0002:1979:RS0008652`, zu § 2): »Das Gesetz ist daher ohne Rücksicht auf die Unkenntnis der davon Betroffenen anzuwenden. Aus der erwähnten Bestimmung ist aber nicht zu folgern, dass solche Unkenntnis für sich allein schon ein Verschulden, namentlich ein grobes Verschulden, bedeuten muss.« **OGH RS0013253** (`ECLI:AT:OGH0002:1993:RS0013253`): Die Verletzung der Pflicht, sich Rechtskenntnis zu verschaffen, führe »nur dann zu einem Verschuldensvorwurf, wenn mindestens leichte Fahrlässigkeit vorliegt, wenn bei Anwendung gehöriger Sorgfalt eines Durchschnittsmenschen die Rechtskenntnis in zumutbarer Weise erlangt hätte werden können«. **OGH RS0118363** (`ECLI:AT:OGH0002:2003:RS0118363`): »Rechtsunkenntnis und Rechtsirrtum sind nur dann nicht vorwerfbar, wenn die (richtige) Gesetzeslage einem Betroffenen trotz zumutbarer Aufmerksamkeit nicht erkennbar war.« **OGH RS0008663** (`ECLI:AT:OGH0002:1977:RS0008663`): Bei der Frage der Zumutbarkeit sei »stets – auch bei Ausländern – ein strenger Maßstab anzulegen«. **OGH RS0008654** (`ECLI:AT:OGH0002:1982:RS0008654`): Ein entschuldbarer Irrtum könne »bei vorsätzlicher Missachtung einer im Gesetz deutlich formulierten Pflicht nicht bestehen«. **OGH RS0008675** (`ECLI:AT:OGH0002:1976:RS0008675`): keine Berufung des Ehemannes auf seine Rechtsunkenntnis betreffend die gesetzliche Befristung der Bestreitungsklage (§ 156 ABGB). **OGH RS0142713** (`ECLI:AT:OGH0002:2025:RS0142713`): Ein Rechtsirrtum wegen mangelnder Kenntnis des Verbots einer Abschalteinrichtung (Verordnung (EG) 715/2007) könne »aufgrund unionsrechtlicher Vorgaben nicht geltend gemacht werden« (nur zitiert, nicht modelliert).
* **OGH RS0008679** (`ECLI:AT:OGH0002:1948:RS0008679`, zu § 3, BGBlG § 4): Es gelte die unwiderlegliche Vermutung (»Präsumptio iuris et de iure«), dass die Nummer des Bundesgesetzblattes an dem Tag versendet worden sei, der als Tag der Herausgabe und Versendung auf dem Stück angegeben ist. **OGH RS0008680** (`ECLI:AT:OGH0002:1947:RS0008680`): Ist im Bundesgesetzblatt der Tag der Verlautbarung nicht angegeben, gelte der Tag der Herausgabe als Tag der Verlautbarung. **OGH RS0008677** (`ECLI:AT:OGH0002:1953:RS0008677`): Die Frage der Geltung eines Gesetzes sei »nicht eine Tatfrage, sondern eine Rechtsfrage«. RS0008678 und RS0008689 betreffen den Zeitpunkt des Inkrafttretens bestimmter Gesetze und die Rückwirkung eines Staatsvertrags (nur zitiert).
* **OGH RS0008694** (`ECLI:AT:OGH0002:1951:RS0008694`, zu § 5): »Die Rückwirkung eines Gesetzes bezieht sich nur auf jene Tatbestände, für die die Rückwirkung ausdrücklich ausgesprochen wird.« **OGH RS0008686** (`ECLI:AT:OGH0002:1989:RS0008686`): Der Gesetzgeber sei, vom Verbot rückwirkender Strafgesetze abgesehen, verfassungsrechtlich nicht gehindert, Gesetze mit rückwirkender Kraft zu erlassen, soweit das mit dem Gleichheitsgebot vereinbar ist; er könne im Abgehen von der Regel des § 5 ABGB den Beginn der verbindenden Kraft anders bestimmen. **OGH RS0008687** (`ECLI:AT:OGH0002:1989:RS0008687`): Keine Verfassungsvorschrift gewährleiste den Schutz wohlerworbener Rechte (nur zitiert). **OGH RS0008715** (`ECLI:AT:OGH0002:1984:RS0008715`): »Nach § 5 ABGB sind nur die nach dem Inkrafttreten eines Gesetzes verwirklichten Sachverhalte nach dem neuen Gesetz zu beurteilen, vorher geschehene Handlungen und analog sonstige Sachverhalte aber wie vorher entstandene Rechte weiterhin dem alten Gesetz zu unterwerfen«; für den Dauersachverhalt gälten die Rechtsfolgen des neuen Gesetzes ab seinem Inkrafttreten. **OGH RS0008745** (`ECLI:AT:OGH0002:1976:RS0008745`): An ein Dauerrechtsverhältnis geknüpfte Rechtsfolgen seien, in Ermangelung einer anderen Anordnung des Gesetzgebers, für den Abschnitt vor dem Inkrafttreten nach altem Recht, für den danach weiter verwirklichten Tatbestand nach dem neuen Gesetz zu beurteilen. **OGH RS0008733** (`ECLI:AT:OGH0002:1982:RS0008733`): »Verfahrensgesetze sind, sofern nicht ausdrücklich eine andere Regelung getroffen wurde, immer nach dem letzten Stand anzuwenden.« **OGH RS0031419** (`ECLI:AT:OGH0002:1994:RS0031419`) und **OGH RS0106868** (`ECLI:AT:OGH0002:1996:RS0106868`): Auf eine Änderung der Rechtslage habe das Gericht in jeder Lage des Verfahrens Bedacht zu nehmen; ob das für ein laufendes Verfahren gilt, sei nach den Übergangsbestimmungen zu beurteilen; Änderungen zwingenden Rechts seien, sofern das Übergangsrecht nichts anderes bestimmt, auch bei vor dem Inkrafttreten verwirklichtem Sachverhalt zugrunde zu legen. **OGH RS0109026** (`ECLI:AT:OGH0002:1997:RS0109026`): Für zivilgerichtliche Erkenntnisse bestehe kein Rückwirkungsverbot (nur zitiert, siehe `ABGB.EinleitungRechtsquellen`). **OGH RS0037660** (`ECLI:AT:OGH0002:1994:RS0037660`): Der Unterlassungsanspruch sei durch Unterlassungspflicht und Gefahr der Zuwiderhandlung konkretisiert (hier ohne Bezug zur Rückwirkung).
* **OGH RS0008905** (`ECLI:AT:OGH0002:1988:RS0008905`, zu § 8): »Von einer authentischen Interpretation spricht man, wenn das zur Aufstellung oder Änderung der Grundnorm berechtigte Organ bestimmt, in welchem Sinn sie zu verstehen ist. Dies bedeutet die Anordnung einer Rückwirkung.« **OGH RS0008908** (`ECLI:AT:OGH0002:1990:RS0008908`): Die authentische Auslegung könne »auch schlüssig erfolgen«; es genüge, wenn der „disponierende Teil“ des Gesetzes logisch eine Aussage über das bestehende Recht in sich schließt. **OGH RS0008907** (`ECLI:AT:OGH0002:1974:RS0008907`): Ausführungen eines Abgeordneten in der Nationalratsdebatte seien nicht als authentische Interpretation des Gesetzgebers aufzufassen. **OGH RS0008911** (`ECLI:AT:OGH0002:1956:RS0008911`): Authentische Interpretationen seien auf alle noch zu entscheidenden Rechtsfälle anzuwenden, soferne der Gesetzgeber nichts anderes verfügt hat. **OGH RS0008913** (`ECLI:AT:OGH0002:1968:RS0008913`): Keine unmittelbare Anwendung des § 8 ABGB auf Kollektivverträge. RS0120289, RS0028611, RS0131363 und RS0108537 betreffen einzelne Gesetze und Verträge (nur zitiert).

## Spannungen

### Der Wortlaut des § 2 schließt jede Entschuldigung mit Unkenntnis aus, nach der Rechtsprechung entschuldigt sie bei fehlendem Verschulden
**Art:** Einschränkung

**Wortlaut:** § 2 „kann sich niemand damit entschuldigen, daß ihm dasselbe nicht bekannt geworden sey“ (`NOR12017692`)

**Rechtsprechung:** OGH RS0008652: Das Gesetz sei ohne Rücksicht auf die Unkenntnis anzuwenden, aus § 2 sei aber nicht zu folgern, dass die Unkenntnis für sich allein schon ein Verschulden bedeute; sie könne entschuldbar sein. OGH RS0118363, RS0013253: Rechtsunkenntnis sei nur dann nicht vorwerfbar, wenn die Gesetzeslage trotz zumutbarer Aufmerksamkeit nicht erkennbar war.

**Modell:** `LesartKenntnis` führt beide: Nach `wortlaut` ist die Unkenntnis nie entschuldigend, nach `rechtsprechung` ist sie vorwerfbar genau dann, wenn die Gesetzeslage zumutbar erkennbar war (Eingabe `erkennbar`, eine Wertung). Dass das Gesetz ohne Rücksicht auf die Unkenntnis gilt, ist in beiden Lesarten gleich (`gesetzGiltUnabhaengigVonKenntnis`). Die Lesarten weichen genau dann ab, wenn die Erkennbarkeit nicht feststeht (`lesarten_kenntnis_weichen_ab_gdw`).

### Der Wortlaut des § 5 nimmt vorhergegangene Handlungen vom neuen Gesetz aus, nach der Rechtsprechung gelten Verfahrensgesetze auch für früher verwirklichte Sachverhalte
**Art:** Einschränkung

**Wortlaut:** § 5 „Gesetze wirken nicht zurück; sie haben daher auf vorhergegangene Handlungen und auf vorher erworbene Rechte keinen Einfluß.“ (`NOR12017695`)

**Rechtsprechung:** OGH RS0008733: Verfahrensgesetze seien, sofern nicht ausdrücklich eine andere Regelung getroffen wurde, immer nach dem letzten Stand anzuwenden, auch auf Sachverhalte, die sich vor dem Inkrafttreten verwirklichten. OGH RS0106868 und RS0031419: Auf Änderungen der Rechtslage sei in jeder Lage des Verfahrens Bedacht zu nehmen, soweit das Übergangsrecht nichts anderes bestimme.

**Modell:** `LesartZeit` führt beide: Nach `wortlaut` gilt für einen vor dem Inkrafttreten abgeschlossenen Sachverhalt auch bei einem Verfahrensgesetz das alte Recht, nach `rechtsprechung` gilt das neue. Die Lesarten weichen genau dann ab, wenn es um ein Verfahrensgesetz ohne ausdrückliche Anordnung geht und der zeitliche Ausgang nicht schon das neue Recht ist (`lesarten_zeit_weichen_ab_gdw`).

**Wortlautfragen ohne Rechtssatz zur selben Frage** (nicht als Spannung geführt):
* § 3 sagt, die Wirksamkeit beginne „gleich nach der Kundmachung“; ob am Tag der Kundmachung selbst oder am Folgetag, sagt er nicht. Art. 49 Abs. 1 B-VG bestimmt für Bundesgesetze „mit Ablauf des Tages ihrer Kundmachung“. Das Modell führt beide Lesarten (`LesartBeginn`) und sagt nicht, welche gilt; sie weichen ab, wenn das Gesetz keinen späteren Zeitpunkt bestimmt (`beginn_lesarten_weichen_ab`). Die Rechtssätze RS0008679 und RS0008680 betreffen nur, welcher Tag als Tag der Kundmachung gilt.
* § 3 sagt nicht, wie der Tag der Kundmachung bei einem Landesgesetz oder einer Verordnung zu bestimmen ist; das Modell nimmt den Tag als Eingabe (`herausgabe`).
* § 5 sagt nicht, was ein „vorher erworbenes Recht“ ist und was eine „vorhergegangene Handlung“; das Modell nimmt Beginn und Ende des Sachverhalts als Eingabe. Für einmalige Sachverhalte am Tag des Inkrafttretens selbst rechnet das Modell mit dem neuen Recht (das Gesetz wirkt ab diesem Tag); die Rechtssätze sagen dazu nichts Ausdrückliches.
* § 8 nennt als Wirkung der Erklärung nur die Anwendung auf „noch zu entscheidende Rechtsfälle“; was „noch zu entscheiden“ heißt (Verfahrensstand, Rechtskraft), sagt der Wortlaut nicht; das Modell nimmt es als Eingabe.
* § 1 enthält keine Rechtsfolge; die Einheit „Staat“ und „Einwohner“ bleibt offen (RS0008650 zum anwendbaren fremden Privatrecht).

## Befunde

* **§ 9 (`gesetz_gilt_bis_aufhebung`):** Ein Gesetz gilt, bis der Gesetzgeber es abändert oder ausdrücklich aufhebt; Nichtanwendung beendet seine Kraft nicht, andere Gründe (stillschweigende Ablösung, Aufhebung durch den VfGH) regelt § 9 nicht.
* **§ 2 (`gesetz_gilt_unabhaengig_von_kenntnis`, `wortlaut_nie_entschuldigend`, `rechtsprechung_vorwerfbar_gdw_erkennbar`, `lesarten_kenntnis_weichen_ab_gdw`):** Ob das Gesetz gilt, hängt nicht von der Kenntnis ab. Ob die Unkenntnis vorwerfbar ist, hängt nach der Rechtsprechung davon ab, ob die Gesetzeslage zumutbar erkennbar war; stand die Erkennbarkeit nicht fest, bleibt es `offen`.
* **§ 3 (`beginn_bestimmter_zeitpunkt_geht_vor`, `beginn_lesarten_weichen_ab`, `beginn_beispiele`):** Ein im Gesetz bestimmter späterer Zeitpunkt geht in beiden Lesarten vor; ohne ihn beginnt die Wirksamkeit am Tag der Kundmachung oder am Folgetag.
* **§ 5 (`rueckwirkung_ausdruecklich_neues`, `einmalig_altes_gdw`, `uebergangsregel_geht_vor`, `verfahrensrecht_neues`, `dauersachverhalt_ab_inkrafttreten`, `recht_beispiele`, `lesarten_zeit_weichen_ab_gdw`):** Ohne ausdrückliche Anordnung gilt für einen Sachverhalt, der ganz vor dem Inkrafttreten liegt, das alte Recht; liegt er ganz an oder nach dem Inkrafttretenstag, das neue; ein Dauersachverhalt, der über den Tag hinausreicht, wird ab dem Inkrafttreten nach neuem Recht beurteilt. Verfahrensrecht gilt nach der Rechtsprechung immer in der letzten Fassung. Eine ausdrückliche Rückwirkung geht vor, eine Übergangsregel führt aufs Übergangsrecht.
* **§ 8 (`authentisch_nur_vom_gesetzgeber`, `authentisch_ausschluss_nur_fuer_fruehere_handlungen`, `authentisch_entschiedene_nicht`, `authentisch_beispiele`):** Die Erklärung des Gesetzgebers ist auf alle noch zu entscheidenden Rechtsfälle anzuwenden, außer er schließt Rechtsfälle über frühere Handlungen und Rechte aus.
* **Nicht-Leerheit:** `beginn_beispiele`, `recht_beispiele`, `authentisch_beispiele` und `kenntnis_beispiele` erreichen jeden Ausgang.

**Annahmen:** (1) Daten sind gültige Kalendertage nach 2000 (`Grundlagen.Datum`). (2) Alle Angaben sind Tatsachen als Eingabe (Tag der Kundmachung, Beginn und Ende des Sachverhalts, ob ein Verfahrensgesetz vorliegt, ob eine Rückwirkung oder Übergangsregel ausdrücklich angeordnet ist, ob die Gesetzeslage zumutbar erkennbar war). (3) Eine Rückwirkung wirkt für den Tatbestand, für den sie angeordnet ist (RS0008694). (4) „Zumutbar erkennbar“ ist die Eingabe `erkennbar`; das Modell beurteilt sie nicht (RS0008663: strenger Maßstab).

## Nicht modelliert

* § 1: nur Begriff, keine Rechtsfolge; das anzuwendende Privatrecht bei Auslandsbezug (RS0008650) ist nur zitiert.
* § 2: das Unionsrecht (RS0142713, Diesel-Abgasskandal) und die Rechtsfolgen der Vorwerfbarkeit im Einzelnen (Schadenersatz, Fahrlässigkeitsgrade); die Pflicht zur Kenntnisnahme „nach dem Lebenskreis“ nur im Zitat (RS0013253).
* § 3: Kundmachung von Landesgesetzen und Verordnungen; die Pflicht zur Kundmachung selbst; die Staatsverträge (Art. 49 Abs. 2 B-VG).
* § 5: der Begriff des „erworbenen Rechts“, Anwartschaften (RS0008687), die verfassungsrechtlichen Grenzen der Rückwirkung (Gleichheitssatz, RS0008686), das Rückwirkungsverbot für Strafgesetze und die Rückwirkung von Gerichtsentscheidungen (RS0109026); die einzelnen Übergangsbestimmungen (zum Beispiel § 1503).
* § 8: Ausführungen einzelner Abgeordneter und Verfasser von Gesetzentwürfen als Quelle (RS0008907, RS0008879) sind nur durch die Eingabe `vomGesetzgeber` berücksichtigt; Kollektivverträge (RS0008913) nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 5, 8, 9 ABGB (Art. 49 B-VG zur Gegenüberstellung), OGH RS0008652, RS0118363, RS0008733, RS0008745, RS0008905 | `gesetz_gilt_bis_aufhebung`, `gesetz_gilt_unabhaengig_von_kenntnis`, `rechtsprechung_vorwerfbar_gdw_erkennbar`, `lesarten_kenntnis_weichen_ab_gdw`, `beginn_bestimmter_zeitpunkt_geht_vor`, `beginn_lesarten_weichen_ab`, `einmalig_altes_gdw`, `dauersachverhalt_ab_inkrafttreten`, `lesarten_zeit_weichen_ab_gdw`, `authentisch_ausschluss_nur_fuer_fruehere_handlungen`

namespace AustrianLawLean.ABGB.EinleitungGeltung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

/-! ## Unkenntnis des Gesetzes (§ 2) -/

/-- Lesarten zu § 2 (Spannung im Dateikopf). -/
inductive LesartKenntnis where
  /-- Die Unkenntnis des kundgemachten Gesetzes entschuldigt nie. -/
  | wortlaut
  /-- Die Unkenntnis ist vorwerfbar genau dann, wenn die Gesetzeslage zumutbar erkennbar war (RS0118363, RS0013253). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 2 und RS0008652: Das gehörig kundgemachte Gesetz gilt ohne Rücksicht auf die Kenntnis des Betroffenen. -/
def gesetzGiltUnabhaengigVonKenntnis (kundgemacht : Bool) (_kenntnis : Bool) : Bool := kundgemacht

/-- Ist dem Betroffenen die Unkenntnis des gehörig kundgemachten Gesetzes vorzuwerfen? `erkennbar`: Die Gesetzeslage war ihm trotz
    zumutbarer Aufmerksamkeit erkennbar. Vorausgesetzt ist, dass das Gesetz gehörig kundgemacht wurde.
    * @key 10001622/p2/t1 -/
def vorwerfbar (l : LesartKenntnis) (erkennbar : Wertung) : Wertung :=
  match l with
  | .wortlaut => ja
  | .rechtsprechung => erkennbar

/-- **Befund (§ 2):** Ob das Gesetz gilt, hängt nur von der Kundmachung ab, nicht von der Kenntnis. -/
theorem gesetz_gilt_unabhaengig_von_kenntnis (k1 k2 : Bool) (kundgemacht : Bool) :
    gesetzGiltUnabhaengigVonKenntnis kundgemacht k1 = gesetzGiltUnabhaengigVonKenntnis kundgemacht k2 := by
  rfl

/-- **Befund (§ 2, Wortlaut):** Nach dem Wortlaut ist die Unkenntnis stets vorwerfbar, gleich was erkennbar war. -/
theorem wortlaut_nie_entschuldigend (e : Wertung) : vorwerfbar .wortlaut e = ja := by
  rfl

/-- **Befund (§ 2, Rechtsprechung):** Vorwerfbar ist die Unkenntnis genau dann, wenn die Erkennbarkeit feststeht. -/
theorem rechtsprechung_vorwerfbar_gdw_erkennbar (e : Wertung) :
    vorwerfbar .rechtsprechung e = ja ↔ e = ja := by
  simp [vorwerfbar]

/-- **Befund (Spannung zu § 2):** Die Lesarten weichen genau dann ab, wenn die Erkennbarkeit nicht feststeht. -/
theorem lesarten_kenntnis_weichen_ab_gdw (e : Wertung) :
    vorwerfbar .wortlaut e ≠ vorwerfbar .rechtsprechung e ↔ e ≠ ja := by
  cases e <;> simp [vorwerfbar]

/-- Beispiele: Nicht erkennbar, die Rechtsprechung entschuldigt (`nein`); erkennbar: vorwerfbar; offen: offen; der Wortlaut sagt immer `ja`. -/
theorem kenntnis_beispiele :
    vorwerfbar .rechtsprechung nein = nein ∧ vorwerfbar .rechtsprechung ja = ja ∧ vorwerfbar .rechtsprechung offen = offen ∧
    vorwerfbar .wortlaut nein = ja := by decide

/-! ## Anfang der Wirksamkeit (§ 3) -/

/-- Tatsachen zur Kundmachung eines Gesetzes. Keine Voreinstellungen. -/
structure Kundmachung where
  /-- Tag der Herausgabe (Versendung) des Stücks, der als Tag der Kundmachung gilt (RS0008679, RS0008680). -/
  herausgabe : Datum
  /-- Zeitpunkt der Wirksamkeit, den das kundgemachte Gesetz selbst später bestimmt (`none`: keiner). -/
  bestimmterBeginn : Option Datum
  deriving DecidableEq, Repr

/-- Lesarten zum Beginn ohne bestimmten Zeitpunkt. -/
inductive LesartBeginn where
  /-- „gleich nach der Kundmachung“: Wirksamkeit am Tag der Kundmachung. -/
  | amTag
  /-- Mit Ablauf des Tages der Kundmachung (Art. 49 Abs. 1 B-VG): Wirksamkeit am Folgetag. -/
  | folgetag
  deriving DecidableEq, Repr

/-- Erster Tag der Wirksamkeit.
    * @key 10001622/p3/t1
    * @nicht-modelliert 10000138/art49: Zur Gegenüberstellung; die Kundmachung rechnet `BVG.Gesetzgebung`. -/
def beginn (l : LesartBeginn) (k : Kundmachung) : Datum :=
  match k.bestimmterBeginn with
  | some d => d
  | none =>
    match l with
    | .amTag => k.herausgabe
    | .folgetag => Datum.folgetag k.herausgabe

/-- **Befund (§ 3):** Ein im Gesetz selbst bestimmter Zeitpunkt geht in beiden Lesarten vor. -/
theorem beginn_bestimmter_zeitpunkt_geht_vor (k : Kundmachung) (d : Datum) (h : k.bestimmterBeginn = some d) :
    beginn .amTag k = d ∧ beginn .folgetag k = d := by
  simp [beginn, h]

/-- Hilfssatz: Der Folgetag ist nie der Tag selbst. -/
theorem folgetag_ne (d : Datum) : d ≠ Datum.folgetag d := by
  rcases d with ⟨j, m, t⟩
  unfold Datum.folgetag
  split
  · simp
  · split <;> simp

/-- **Befund (§ 3):** Ohne bestimmten Zeitpunkt weichen die Lesarten ab, für jeden Tag der Kundmachung. -/
theorem beginn_lesarten_weichen_ab (k : Kundmachung) (h : k.bestimmterBeginn = none) :
    beginn .amTag k ≠ beginn .folgetag k := by
  simp only [beginn, h]
  exact folgetag_ne _

/-- Beispiele: Kundmachung am 31. 12. 2025 ohne Bestimmung: 31. 12. 2025 oder 1. 1. 2026; mit Bestimmung des 1. 7. 2026: dieser Tag. -/
theorem beginn_beispiele :
    beginn .amTag ⟨⟨2025, 12, 31⟩, none⟩ = ⟨2025, 12, 31⟩ ∧ beginn .folgetag ⟨⟨2025, 12, 31⟩, none⟩ = ⟨2026, 1, 1⟩ ∧
    beginn .folgetag ⟨⟨2025, 12, 31⟩, some ⟨2026, 7, 1⟩⟩ = ⟨2026, 7, 1⟩ := by decide

/-! ## Rückwirkung (§ 5) -/

/-- Welches Recht für einen Sachverhalt gilt. -/
inductive Folge where
  /-- Das alte Recht. -/
  | altes
  /-- Das neue Recht. -/
  | neues
  /-- Bis zum Inkrafttreten das alte, danach das neue Recht (Dauersachverhalt, RS0008745, RS0008715). -/
  | abInkrafttretenNeues
  /-- Die Übergangsbestimmung des Gesetzes entscheidet; das Modell rechnet sie nicht. -/
  | uebergangsrecht
  deriving DecidableEq, Repr

/-- Zeitliche Lage des Sachverhalts. Keine Voreinstellungen. -/
structure Sachverhalt where
  /-- Erster Tag des Sachverhalts. -/
  beginn : Datum
  /-- Letzter Tag des Sachverhalts (`none`: dauert noch an). -/
  ende : Option Datum
  deriving DecidableEq, Repr

/-- Anordnungen des Gesetzes und Art der Norm. Keine Voreinstellungen. -/
structure Anordnung where
  /-- Das Gesetz ordnet für diesen Tatbestand ausdrücklich Rückwirkung an (RS0008694). -/
  rueckwirkend : Bool
  /-- Das Gesetz trifft eine ausdrückliche Übergangsregelung (RS0008733, RS0106868). -/
  uebergangsregel : Bool
  /-- Es handelt sich um ein Verfahrensgesetz (RS0008733). -/
  verfahrensrecht : Bool
  deriving DecidableEq, Repr

/-- Lesarten zu § 5 (Spannung im Dateikopf). -/
inductive LesartZeit where
  /-- Vorhergegangene Handlungen unterliegen immer dem alten Recht, auch bei Verfahrensgesetzen. -/
  | wortlaut
  /-- Verfahrensgesetze gelten ohne ausdrückliche andere Regelung immer in der letzten Fassung (RS0008733). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Zeitliche Zuordnung allein: Liegt der Sachverhalt ganz vor dem Inkrafttretenstag, gilt das alte Recht; beginnt er am Inkrafttretenstag oder
    danach, das neue; reicht er über den Tag hinaus, gilt ab dem Inkrafttreten das neue. -/
def zeitlich (inkraft : Datum) (s : Sachverhalt) : Folge :=
  if Datum.le inkraft s.beginn then .neues
  else
    match s.ende with
    | some e => if Datum.lt e inkraft then .altes else .abInkrafttretenNeues
    | none => .abInkrafttretenNeues

/-- Das anzuwendende Recht. Reihenfolge: ausdrückliche Rückwirkung, ausdrückliche Übergangsregel, Verfahrensrecht (nur in der Lesart der
    Rechtsprechung), sonst die zeitliche Zuordnung.
    * @key 10001622/p5/t1 -/
def recht (l : LesartZeit) (inkraft : Datum) (a : Anordnung) (s : Sachverhalt) : Folge :=
  if a.rueckwirkend then .neues
  else if a.uebergangsregel then .uebergangsrecht
  else if a.verfahrensrecht && l == .rechtsprechung then .neues
  else zeitlich inkraft s

/-- **Befund (§ 5, RS0008694):** Eine ausdrücklich angeordnete Rückwirkung führt zum neuen Recht. -/
theorem rueckwirkung_ausdruecklich_neues (l : LesartZeit) (i : Datum) (a : Anordnung) (s : Sachverhalt) (h : a.rueckwirkend = true) :
    recht l i a s = .neues := by
  simp [recht, h]

/-- **Befund (§ 5, RS0008733):** Eine ausdrückliche Übergangsregel, ohne Rückwirkung, führt zum Übergangsrecht. -/
theorem uebergangsregel_geht_vor (l : LesartZeit) (i : Datum) (a : Anordnung) (s : Sachverhalt) (h1 : a.rueckwirkend = false)
    (h2 : a.uebergangsregel = true) : recht l i a s = .uebergangsrecht := by
  simp [recht, h1, h2]

/-- **Befund (§ 5, RS0008733):** Ein Verfahrensgesetz gilt nach der Rechtsprechung in der letzten Fassung, sofern nichts ausdrücklich angeordnet ist. -/
theorem verfahrensrecht_neues (i : Datum) (a : Anordnung) (s : Sachverhalt) (h1 : a.rueckwirkend = false)
    (h2 : a.uebergangsregel = false) (h3 : a.verfahrensrecht = true) : recht .rechtsprechung i a s = .neues := by
  simp [recht, h1, h2, h3]

/-- **Befund (§ 5, Grenzfall):** Ohne Anordnung und ohne Verfahrensrecht gilt für einen einmaligen Sachverhalt (Beginn und Ende am selben Tag) das alte Recht
    genau dann, wenn er vor dem Inkrafttretenstag liegt. -/
theorem einmalig_altes_gdw (l : LesartZeit) (i tag : Datum) (a : Anordnung) (h1 : a.rueckwirkend = false) (h2 : a.uebergangsregel = false)
    (h3 : a.verfahrensrecht = false) :
    recht l i a ⟨tag, some tag⟩ = .altes ↔ Datum.lt tag i = true := by
  simp only [recht, zeitlich, h1, h2, h3, Bool.false_and]
  simp only [Bool.false_eq_true, ↓reduceIte]
  by_cases h : Datum.le i tag = true
  · have hl : Datum.lt tag i = false := Datum.lt_eq_false_of_le tag i h
    simp [h, hl]
  · have h' : Datum.le i tag = false := by simpa using h
    have hl : Datum.lt tag i = true := by
      simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h'
      simp only [Datum.lt, Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq]
      omega
    simp [h', hl]

/-- **Befund (§ 5, RS0008745, RS0008715):** Ein Dauersachverhalt, der vor dem Inkrafttretenstag beginnt und an oder nach ihm noch andauert, wird ab dem
    Inkrafttreten nach neuem Recht beurteilt. -/
theorem dauersachverhalt_ab_inkrafttreten (l : LesartZeit) (i : Datum) (a : Anordnung) (b : Datum) (h1 : a.rueckwirkend = false)
    (h2 : a.uebergangsregel = false) (h3 : a.verfahrensrecht = false) (hb : Datum.lt b i = true) :
    recht l i a ⟨b, none⟩ = .abInkrafttretenNeues := by
  have hle : Datum.le i b = false := Datum.le_eq_false_of_lt i b hb
  simp [recht, zeitlich, h1, h2, h3, hle]

/-- Beispiele zum Inkrafttreten am 1. 1. 2026 (ohne Anordnung, kein Verfahrensrecht): Ein Sachverhalt am 31. 12. 2025 untersteht dem alten, am
    1. 1. 2026 dem neuen Recht; ein Dauersachverhalt ab 1. 6. 2025 ab 1. 1. 2026 dem neuen; ein Sachverhalt, der am 31. 12. 2025 endet, dem alten;
    ein Sachverhalt, der am 1. 1. 2026 endet, aber vorher begann, dem Dauerrecht; Rückwirkung: neues Recht. -/
theorem recht_beispiele :
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, false, false⟩ ⟨⟨2025, 12, 31⟩, some ⟨2025, 12, 31⟩⟩ = .altes ∧
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, false, false⟩ ⟨⟨2026, 1, 1⟩, some ⟨2026, 1, 1⟩⟩ = .neues ∧
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, false, false⟩ ⟨⟨2025, 6, 1⟩, none⟩ = .abInkrafttretenNeues ∧
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, false, false⟩ ⟨⟨2025, 6, 1⟩, some ⟨2025, 12, 31⟩⟩ = .altes ∧
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, false, false⟩ ⟨⟨2025, 6, 1⟩, some ⟨2026, 1, 1⟩⟩ = .abInkrafttretenNeues ∧
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨true, false, false⟩ ⟨⟨2025, 12, 31⟩, some ⟨2025, 12, 31⟩⟩ = .neues ∧
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, true, false⟩ ⟨⟨2025, 12, 31⟩, some ⟨2025, 12, 31⟩⟩ = .uebergangsrecht := by decide

/-- **Befund (Spannung zu § 5):** Die Lesarten stimmen überein, wenn kein Verfahrensgesetz vorliegt. -/
theorem lesarten_zeit_gleich_ohne_verfahrensrecht (i : Datum) (a : Anordnung) (s : Sachverhalt) (h : a.verfahrensrecht = false) :
    recht .wortlaut i a s = recht .rechtsprechung i a s := by
  simp [recht, h]

/-- **Befund (Spannung zu § 5):** Die Lesarten weichen genau dann ab, wenn ein Verfahrensgesetz ohne ausdrückliche Rückwirkung oder Übergangsregel
    vorliegt und die zeitliche Zuordnung nicht schon das neue Recht ergibt. -/
theorem lesarten_zeit_weichen_ab_gdw (i : Datum) (a : Anordnung) (s : Sachverhalt) :
    recht .wortlaut i a s ≠ recht .rechtsprechung i a s ↔
      (a.rueckwirkend = false ∧ a.uebergangsregel = false ∧ a.verfahrensrecht = true ∧ zeitlich i s ≠ .neues) := by
  rcases a with ⟨r, u, v⟩
  cases r <;> cases u <;> cases v <;> simp [recht]

/-- Ein vor dem Inkrafttreten abgeschlossener Sachverhalt bei einem Verfahrensgesetz: alt nach dem Wortlaut, neu nach der Rechtsprechung. -/
theorem verfahren_lesarten_beispiel :
    recht .wortlaut ⟨2026, 1, 1⟩ ⟨false, false, true⟩ ⟨⟨2025, 12, 31⟩, some ⟨2025, 12, 31⟩⟩ = .altes ∧
    recht .rechtsprechung ⟨2026, 1, 1⟩ ⟨false, false, true⟩ ⟨⟨2025, 12, 31⟩, some ⟨2025, 12, 31⟩⟩ = .neues := by decide

/-! ## Authentische Auslegung (§ 8) -/

/-- Verlangt § 8 Satz 2 die Anwendung der Erklärung auf den noch zu entscheidenden Rechtsfall? `vomGesetzgeber`: Die Erklärung stammt vom Gesetzgeber (auch
    schlüssig, RS0008908; nicht die Äußerung eines Abgeordneten, RS0008907). `ausgeschlossen`: Der Gesetzgeber fügt hinzu, dass sie auf Rechtsfälle über
    vor der Erklärung unternommene Handlungen und angesprochene Rechte nicht bezogen werden soll. `fruehereHandlung`: Der Rechtsfall betrifft solche
    Handlungen oder Rechte. `nochNichtEntschieden`: Der Rechtsfall ist noch zu entscheiden.
    * @key 10001622/p8/t1/satz1
    * @key 10001622/p8/t1/satz2 -/
def authentischAnzuwenden (vomGesetzgeber ausgeschlossen fruehereHandlung nochNichtEntschieden : Bool) : Bool :=
  vomGesetzgeber && nochNichtEntschieden && !(ausgeschlossen && fruehereHandlung)

/-- **Befund (§ 8 Satz 1):** Nur eine Erklärung des Gesetzgebers verlangt die Anwendung. -/
theorem authentisch_nur_vom_gesetzgeber (a f n : Bool) : authentischAnzuwenden false a f n = false := by
  simp [authentischAnzuwenden]

/-- **Befund (§ 8 Satz 2):** Ein Ausschluss wirkt nur für Rechtsfälle über frühere Handlungen und Rechte; für andere Rechtsfälle bleibt die Anwendung. -/
theorem authentisch_ausschluss_nur_fuer_fruehere_handlungen (n : Bool) :
    authentischAnzuwenden true true false n = n := by
  simp [authentischAnzuwenden]

/-- **Befund (§ 8 Satz 2):** Ein bereits entschiedener Rechtsfall ist von der Pflicht zur Anwendung nicht erfasst. -/
theorem authentisch_entschiedene_nicht (g a f : Bool) : authentischAnzuwenden g a f false = false := by
  simp [authentischAnzuwenden]

/-- Beispiele: Erklärung des Gesetzgebers, noch nicht entschieden, ohne Ausschluss: Anwendung; mit Ausschluss und früherer Handlung: keine; bereits entschieden: keine;
    Erklärung eines Abgeordneten: keine. -/
theorem authentisch_beispiele :
    authentischAnzuwenden true false true true = true ∧ authentischAnzuwenden true true true true = false ∧
    authentischAnzuwenden true false true false = false ∧ authentischAnzuwenden false false true true = false := by decide

/-! ## Fortgeltung der Gesetze (§ 9) -/

/-- Weshalb die Kraft eines Gesetzes in Frage steht. -/
inductive Endegrund where
  /-- Der Gesetzgeber hat es abgeändert. -/
  | abgeaendert
  /-- Der Gesetzgeber hat es ausdrücklich aufgehoben. -/
  | ausdruecklichAufgehoben
  /-- Es wurde lange nicht angewendet. -/
  | nichtAngewendet
  /-- Etwas anderes, etwa eine spätere Regelung ohne ausdrückliche Aufhebung oder ein Erkenntnis des VfGH. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 9: Verliert das Gesetz dadurch seine Kraft? Nichtanwendung beendet sie nicht (bis Abänderung oder Aufhebung); zu
    anderen Gründen sagt § 9 nichts (`offen`).
    * @key 10001622/p9/t1
    * @nicht-modelliert 10001622/p1/t1: Begriff des bürgerlichen Rechts. -/
def verliertKraft : Endegrund → Wertung
  | .abgeaendert | .ausdruecklichAufgehoben => .ja
  | .nichtAngewendet => .nein
  | .sonstiges => .offen

/-- **Befund (§ 9):** Nur Abänderung und ausdrückliche Aufhebung beenden die Kraft; die Nichtanwendung nicht; die stillschweigende
    Ablösung durch spätere Regeln nennt der Satz nicht. -/
theorem gesetz_gilt_bis_aufhebung :
    verliertKraft .abgeaendert = .ja ∧ verliertKraft .ausdruecklichAufgehoben = .ja ∧ verliertKraft .nichtAngewendet = .nein ∧
    verliertKraft .sonstiges = .offen := by decide

end AustrianLawLean.ABGB.EinleitungGeltung

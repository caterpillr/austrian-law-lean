import AustrianLawLean.JGG.Vollzug
import AustrianLawLean.StPO.HaftHoechstdauer

/-!
# Festnahme und Untersuchungshaft bei Jugendlichen (§§ 35, 35a, 36 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 35 (`NOR40261200`), § 35a (`NOR40177419`), § 36 (`NOR40221716`). Die Haftfristen und Höchstdauern der StPO stehen in `StPO.Haft` und `StPO.HaftHoechstdauer`.

Zitate:
* **§ 35 JGG 1988** (`NOR40261200`):
  * § 35 Abs 1 Satz 1: „Wenn und sobald der Zweck der Festnahme (§§ 170 bis 172 StPO) oder der Untersuchungshaft (§ 173 StPO) durch familienrechtliche Verfügungen, allenfalls in Verbindung mit einem gelinderen Mittel (§§ 172 Abs. 2 und 173 Abs. 5 StPO), erreicht werden kann oder bereits erreicht ist, ist der Jugendliche freizulassen.“
  * § 35 Abs 1 Satz 2: „Überdies darf die Untersuchungshaft nur dann verhängt werden, wenn die mit ihr verbundenen Nachteile für die Persönlichkeitsentwicklung und für das Fortkommen des Jugendlichen nicht außer Verhältnis zur Bedeutung der Tat und zu der zu erwartenden Strafe stehen.“
  * § 35 Abs 1a: „Sofern für das Hauptverfahren das Bezirksgericht zuständig wäre, ist die Verhängung der Untersuchungshaft über einen jugendlichen Beschuldigten unzulässig.“
  * § 35 Abs 1b: „Ist der Beschuldigte einer Jugendstraftat verdächtig, so ist § 170 Abs. 2 StPO nicht anzuwenden.“
  * § 35 Abs 2: „Die Ermittlung der für die Entscheidung über die Untersuchungshaft maßgeblichen Umstände kann insbesondere auch durch Organe der Jugendgerichtshilfe erfolgen; diese sind den Haftverhandlungen nach Möglichkeit beizuziehen.“
  * § 35 Abs 3 Satz 1: „Ein jugendlicher Beschuldigter ist jedenfalls zu enthaften, wenn er sich schon drei Monate, handelt es sich jedoch um ein Verbrechen, das in die Zuständigkeit des des Landesgerichts als Schöffen- oder Geschworenengericht fällt, schon ein Jahr in Untersuchungshaft befindet, ohne daß die Hauptverhandlung begonnen hat.“
  * § 35 Abs 3 Satz 2: „Im zuletzt genannten Fall darf die Untersuchungshaft über sechs Monate hinaus nur dann aufrechterhalten oder fortgesetzt werden, wenn dies wegen besonderer Schwierigkeiten oder besonderen Umfangs der Untersuchung im Hinblick auf das Gewicht des Haftgrundes unvermeidbar ist.“
  * § 35 Abs 3a Satz 1: „Bei jugendlichen Angeklagten sind die §§ 174 Abs. 4 und 175 Abs. 5 StPO nicht anzuwenden.“
  * § 35 Abs 3a Satz 2: „Mit Einbringen der Anklage verlängert sich die jeweilige Haftfrist (§ 175 Abs. 2 StPO) um eine Woche.“
  * § 35 Abs 3a Satz 3: „Die Rechtswirksamkeit der Anklageschrift (§§ 213 Abs. 4, 215 Abs. 6 StPO) oder die Anordnung der Hauptverhandlung nach § 485 Abs. 1 Z 4 StPO löst sodann eine Haftfrist von einem Monat aus; ab weiterer Fortsetzung der Untersuchungshaft beträgt die Haftfrist zwei Monate.“
  * § 35 Abs 3a Satz 4: „Würde die Haftfrist vor Beginn der Hauptverhandlung ablaufen und kann der Angeklagte nicht enthaftet werden, so hat das Gericht eine Haftverhandlung durchzuführen.“
  * § 35 Abs 3a Satz 5: „Gleiches gilt, wenn der Angeklagte seine Enthaftung beantragt und darüber nicht ohne Verzug in einer Hauptverhandlung entschieden werden kann.“
  * § 35 Abs 3a Satz 6: „Nach Zustellung der Urteilsausfertigung ist die Wirksamkeit eines Beschlusses auf Verhängung oder Fortsetzung der Untersuchungshaft durch die Haftfrist nicht mehr begrenzt.“
  * § 35 Abs 4: „Von der Festnahme eines Jugendlichen, der nicht sogleich wieder freigelassen werden kann, sind ohne unnötigen Aufschub jedenfalls ein Erziehungsberechtigter oder ein mit dem Jugendlichen in Hausgemeinschaft lebender Angehöriger sowie die Jugendgerichtshilfe, ein für den Jugendlichen allenfalls bereits bestellter Bewährungshelfer und der Kinder- und Jugendhilfeträger zu verständigen, es sei denn, daß der Jugendliche dem aus einem triftigen Grund oder die Verständigung dem Kindeswohl widerspricht.“
* **§ 35a JGG 1988** (`NOR40177419`):
  * § 35a Abs 1 Satz 1: „Wurde über den Beschuldigten in einer Jugendstrafsache die Untersuchungshaft verhängt, so kann das Gericht einen Leiter einer Geschäftsstelle für Bewährungshilfe mit der Ausrichtung einer Sozialnetzkonferenz (§ 29e BewHG) beauftragen.“
  * § 35a Abs 1 Satz 2: „Andernfalls ist eine Äußerung der Jugendgerichtshilfe über die Zweckmäßigkeit einer Sozialnetzkonferenz einzuholen (§ 48 Z 4).“
  * § 35a Abs 2 Satz 1: „Der Leiter der Geschäftsstelle für Bewährungshilfe hat in diesem Fall unter Mitwirkung der Jugendgerichtshilfe Entscheidungsgrundlagen für die Subsidiaritäts- und Verhältnismäßigkeitsprüfung (§ 35 Abs. 1) zu schaffen und aktiv darauf hinzuwirken, dass die Untersuchungshaft unter Anwendung gelinderer Mittel (§ 173 Abs. 5 StPO) aufgehoben werden kann.“
  * § 35a Abs 2 Satz 2: „Dem Kinder- und Jugendhilfeträger ist Gelegenheit zur Mitwirkung im Rahmen seiner gesetzlichen Aufgaben zu geben.“
  * § 35a Abs 3: „Untersuchungshaftkonferenzen bedürfen der Zustimmung des Beschuldigten.“
* **§ 36 JGG 1988** (`NOR40221716`):
  * § 36 Abs 1 Satz 1: „Muß die Haft verhängt werden, so ist sie womöglich in einer besonderen Abteilung der Justizanstalt zu vollziehen.“
  * § 36 Abs 1 Satz 2: „Für die Festnahme gelten, soweit im folgenden nichts anderes bestimmt ist, die allgemeinen Vorschriften.“
  * § 36 Abs 2: „Eine Änderung des Haftortes (§ 183 Abs. 3 StPO) ist nur insofern zulässig, als die Zuständigkeit einer Sonderanstalt für Jugendliche angeordnet wird.“
  * § 36 Abs 3 Satz 1: „Jugendliche Häftlinge sind, soweit nicht wegen ihres körperlichen, geistigen oder seelischen Zustandes eine Ausnahme geboten ist, von erwachsenen Häftlingen abzusondern und jedenfalls von solchen Gefangenen zu trennen, von denen ein schädlicher Einfluß zu befürchten ist.“
  * § 36 Abs 3 Satz 2: „Von der Verwahrung in Einzelhaft ist abzusehen, wenn davon ein Nachteil für den Verhafteten zu besorgen wäre und er ohne Gefahr für seine Mitgefangenen mit anderen gemeinsam verwahrt werden kann.“
  * § 36 Abs 4: „Jugendliche Häftlinge sind zu beschäftigen und, soweit es möglich und tunlich ist, zu unterrichten.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0134882** (12Os54/24v): § 35 Abs 1a ist analog auf die Fortsetzung der Untersuchungshaft anzuwenden.
* **OGH RS0087040**: Die Zeiträume des § 35 Abs 3 sind keine Fristen im prozessualen Sinn; § 6 StPO (Verschiebung) ist nicht anzuwenden.
* **OGH RS0107397**: Ab Beginn der Hauptverhandlung ist die Untersuchungshaft zeitlich nicht mehr begrenzt.

## Spannungen

* § 35 Abs 3 nennt »des des Landesgerichts« (Schreibfehler im RIS-Text).
* Am Tag, an dem die drei Monate oder das Jahr genau ablaufen, antwortet `enthaftungZwingend35` `offen`.
* § 35 Abs 3a Satz 2 verlängert die Haftfrist um eine Woche; ob das Ende nach § 84 Abs 1 Z 5 StPO verschoben wird, sagt er nicht: `haftfristEnde35` führt beide Enden.
* §§ 35 Abs 1 Satz 2 und 1b, 35a, 36 gelten nach § 46a Abs 2 auch für Taten vor dem 21. Geburtstag; für ältere Personen mit früherer Tat ist das Ergebnis offen. § 35 Abs 1a, 3 und 3a nennt § 46a Abs 2 nicht.

## Annahmen

* Alter in vollendeten Jahren. Die Zuständigkeit (Bezirksgericht, Schöffen- oder Geschworenengericht) ist Eingabe.

## Nicht modelliert

* Die Haftgründe nach § 173 StPO, die gelinderen Mittel und die Verhältnismäßigkeit als Wertung; die Fassungen vor den genannten Tagen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 35a, 36 JGG 1988, §§ 170, 175 StPO, OGH RS0134882, RS0087040 | `jggEnthaftung35_grenzen`, `jggHaftfrist35_beispiel`

namespace AustrianLawLean.JGG.Haft

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StPO.Haft (Dauer haftfrist)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Vollzug

/-! ## § 35: Festnahme und Untersuchungshaft -/

/-- § 35 Abs 1 Satz 1: Ist der Jugendliche freizulassen, weil der Haftzweck durch familienrechtliche Verfügungen (allenfalls mit gelinderem Mittel) erreicht werden kann oder ist?
    @key p35/abs1/satz1 -/
def freizulassen35 (alterBeiHandlung : Option Nat) (zweckFamilienrechtlichErreichbar : Wertung) : Wertung :=
  if jugendlicherBeschuldigter alterBeiHandlung then zweckFamilienrechtlichErreichbar else .nein

/-- § 35 Abs 1 Satz 2 (mit § 46a Abs 2): Untersuchungshaft nur, wenn die Nachteile für Entwicklung und Fortkommen nicht außer Verhältnis zur Tat und zur zu erwartenden Strafe stehen. `ausgeschlossen` bei Missverhältnis, sonst hat diese Voraussetzung keine weitere Folge.
    @key p35/abs1/satz2 -/
def uHaftNachVerhaeltnis35 (alterBeiTat alterBeiHandlung : Nat) (nachteileAusserVerhaeltnis : Wertung) : Wertung :=
  match verfahrensbestimmungFuerJunge alterBeiTat alterBeiHandlung with
  | .nein => .ja
  | .offen => Wertung.oder (Wertung.nicht nachteileAusserVerhaeltnis) .offen
  | .ja => Wertung.nicht nachteileAusserVerhaeltnis

/-- § 35 Abs 1a mit RS0134882: Über einen Jugendlichen keine Untersuchungshaft (und keine Fortsetzung), wenn für das Hauptverfahren das Bezirksgericht zuständig wäre. `none`: vor dem 1. Jänner 2016.
    @key p35/abs1a -/
def uHaftUnzulaessigBg35 (alterBeiHandlung : Option Nat) (tag : Datum) (bezirksgerichtZustaendig : Bool) : Option Bool :=
  if !gilt .bgbl154_2015 tag then none
  else some (jugendlicherBeschuldigter alterBeiHandlung && bezirksgerichtZustaendig)

/-- § 35 Abs 1b: Ist § 170 Abs 2 StPO (Pflicht zur Festnahme) anzuwenden? Nicht bei Verdacht einer Jugendstraftat (mit § 46a Abs 2 auch Tat vor 21).
    @key p35/abs1b -/
def p170Abs2Anwendbar35 (alterBeiTat alterBeiHandlung : Nat) : Wertung :=
  Wertung.nicht (verfahrensbestimmungFuerJunge alterBeiTat alterBeiHandlung)

/- @nicht-modelliert p35/abs2: Ermittlung durch die Jugendgerichtshilfe und deren Beiziehung nach Möglichkeit; keine prüfbare Voraussetzung. -/

/-- § 35 Abs 3 Satz 1: Ist ein jugendlicher Beschuldigter zu enthaften, weil die Untersuchungshaft ohne Beginn der Hauptverhandlung schon drei Monate, bei einem Verbrechen vor Schöffen oder Geschworenen ein Jahr dauert? Keine Verschiebung des Ablaufs (RS0087040); ab Beginn der Hauptverhandlung keine zeitliche Grenze (RS0107397).
    @key p35/abs3/satz1 -/
def enthaftungZwingend35 (alterBeiHandlung : Option Nat) (hauptverhandlungBegonnen verbrechenVorSchoeffenOderGeschworenen : Bool) (haftbeginn heute : Datum) : Wertung :=
  if !jugendlicherBeschuldigter alterBeiHandlung || hauptverhandlungBegonnen then .nein
  else nachJahrestag (haftbeginn.plusMonate (if verbrechenVorSchoeffenOderGeschworenen then 12 else 3)) heute

/-- § 35 Abs 3 Satz 2: Über sechs Monate hinaus (Verbrechen vor Schöffen oder Geschworenen) nur, wenn wegen besonderer Schwierigkeiten oder besonderen Umfangs unvermeidbar.
    @key p35/abs3/satz2 -/
def aufrechtUeberSechsMonate35 (schwierigkeitOderUmfang unvermeidbar : Wertung) : Wertung :=
  Wertung.und schwierigkeitOderUmfang unvermeidbar

/-- **Satz (§ 35 Abs 3):** Grenzen beider Fristen. -/
theorem jggEnthaftung35_grenzen :
    enthaftungZwingend35 (some 17) false false ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ = .nein ∧
    enthaftungZwingend35 (some 17) false false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .offen ∧
    enthaftungZwingend35 (some 17) false false ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .ja ∧
    enthaftungZwingend35 (some 17) false true ⟨2026, 1, 15⟩ ⟨2027, 1, 14⟩ = .nein ∧
    enthaftungZwingend35 (some 17) false true ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ = .ja ∧
    enthaftungZwingend35 (some 17) true false ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = .nein := by
  decide

/-- Stand des Verfahrens für die Haftfrist des § 35 Abs 3a. -/
inductive Phase35 where
  /-- Vor der Anklage: `fortsetzungen` wie in § 175 Abs 2 StPO. -/
  | vorAnklage (fortsetzungen : Nat)
  /-- Anklage eingebracht: die jeweilige Haftfrist um eine Woche länger. -/
  | anklageEingebracht (fortsetzungen : Nat)
  /-- Anklage rechtswirksam (oder Hauptverhandlung nach § 485 Abs 1 Z 4 StPO angeordnet); `weitereFortsetzung`: danach schon einmal fortgesetzt. -/
  | rechtswirksam (weitereFortsetzung : Bool)
  /-- Urteilsausfertigung zugestellt. -/
  | urteilZugestellt
  deriving DecidableEq, Repr

/-- Haftfrist als Dauer und zusätzliche Tage, oder unbegrenzt. -/
inductive Wirkung35 where
  | frist (dauer : Dauer) (zusatzTage : Nat)
  | unbegrenzt
  deriving DecidableEq, Repr

/-- § 35 Abs 3a: Haftfrist bei jugendlichen Angeklagten; §§ 174 Abs 4 und 175 Abs 5 StPO gelten nicht. `none`: vor dem 1. Jänner 2016 oder nicht jugendlich (dann § 175 StPO).
    @key p35/abs3a/satz1, p35/abs3a/satz2, p35/abs3a/satz3, p35/abs3a/satz6 -/
def haftfrist35 (alterBeiHandlung : Option Nat) (tag : Datum) : Phase35 → Option Wirkung35
  | p =>
    if !gilt .bgbl154_2015 tag || !jugendlicherBeschuldigter alterBeiHandlung then none
    else some (match p with
      | .vorAnklage n => .frist (haftfrist n) 0
      | .anklageEingebracht n => .frist (haftfrist n) 7
      | .rechtswirksam w => .frist (.monate (if w then 2 else 1)) 0
      | .urteilZugestellt => .unbegrenzt)

/-- § 35 Abs 3a Satz 4 und 5: Ist eine Haftverhandlung durchzuführen? Frist liefe vor Beginn der Hauptverhandlung ab und keine Enthaftung möglich, oder Enthaftungsantrag, über den nicht ohne Verzug in einer Hauptverhandlung entschieden werden kann.
    @key p35/abs3a/satz4, p35/abs3a/satz5 -/
def haftverhandlung35 (fristLaeuftVorHauptverhandlungAb enthaftungUnmoeglich enthaftungBeantragt entscheidungOhneVerzugMoeglich : Bool) : Bool :=
  (fristLaeuftVorHauptverhandlungAb && enthaftungUnmoeglich) || (enthaftungBeantragt && !entscheidungOhneVerzugMoeglich)

/-- § 35 Abs 3a Satz 2: Ende der Haftfrist ab `beginn`, ohne und mit Verschiebung nach § 84 Abs 1 Z 5 StPO; Tage zählen ab dem Beginn, Monate als Tag gleicher Zahl.
    @key p35/abs3a/satz2 -/
def haftfristEnde35 (k : Fristkalender) (beginn : Datum) (dauer : Dauer) (zusatzTage : Nat) : Ende :=
  let t := match dauer with
    | .tage n => beginn.toTag + n
    | .monate n => (beginn.plusMonate n).toTag
  endeMitOderOhneVerschiebung k (t + zusatzTage)

/-- **Beispiel (§ 35 Abs 3a):** Haftbeschluss mit Anklage am 2. März 2026 nach einer weiteren Fortsetzung: zwei Monate und eine Woche, bis 9. Mai 2026 (Samstag, also auch bis Montag, den 11. Mai, offen); nach § 175 Abs 5 StPO wäre sie bei Erwachsenen unbegrenzt. -/
theorem jggHaftfrist35_beispiel :
    haftfrist35 (some 17) ⟨2026, 3, 2⟩ (.anklageEingebracht 2) = some (.frist (.monate 2) 7) ∧
    StPO.Haft.wirksamkeit true 2 = .unbegrenztNachAnklage ∧
    (haftfristEnde35 kalender2026 ⟨2026, 3, 2⟩ (.monate 2) 7).rechtzeitig (⟨2026, 5, 9⟩ : Datum).toTag = .ja ∧
    (haftfristEnde35 kalender2026 ⟨2026, 3, 2⟩ (.monate 2) 7).rechtzeitig (⟨2026, 5, 10⟩ : Datum).toTag = .offen ∧
    (haftfristEnde35 kalender2026 ⟨2026, 3, 2⟩ (.monate 2) 7).rechtzeitig (⟨2026, 5, 12⟩ : Datum).toTag = .nein := by
  decide

/-- § 35 Abs 4: Sind nach der Festnahme Erziehungsberechtigte oder Angehörige, Jugendgerichtshilfe, Bewährungshelfer und Träger zu verständigen? Nur bei Jugendlichen, die nicht sogleich freikommen; nicht, wenn sie aus triftigem Grund widersprechen oder (seit 18. April 2024) die Verständigung dem Kindeswohl widerspricht. `none`: vor dem 1. Jänner 2008.
    @key p35/abs4 -/
def festnahmeVerstaendigen35 (alterBeiHandlung : Option Nat) (tag : Datum) (nichtSogleichFrei : Bool) (widersprichtTriftig widersprichtKindeswohl : Wertung) : Option Wertung :=
  if !gilt .bgbl93_2007 tag then none
  else some (if !jugendlicherBeschuldigter alterBeiHandlung || !nichtSogleichFrei then .nein
    else if gilt .bgbl34_2024 tag then Wertung.und (Wertung.nicht widersprichtTriftig) (Wertung.nicht widersprichtKindeswohl)
    else Wertung.nicht widersprichtTriftig)

/-! ## § 35a: Untersuchungshaftkonferenz -/

/-- Was das Gericht nach der Verhängung der Untersuchungshaft tut. -/
inductive Konferenz35a where
  /-- Abs 1 Satz 1: Auftrag an eine Geschäftsstelle für Bewährungshilfe (mit Zustimmung). -/
  | auftrag
  /-- Abs 1 Satz 2: Sonst ist eine Äußerung der Jugendgerichtshilfe einzuholen. -/
  | aeusserungDerJugendgerichtshilfe
  deriving DecidableEq, Repr

/-- § 35a Abs 1 und 3: Das Gericht kann den Auftrag erteilen (nur mit Zustimmung), andernfalls ist die Äußerung einzuholen. `none`: vor dem 1. Jänner 2016 oder keine Untersuchungshaft in einer Jugendstrafsache.
    @key p35a/abs1/satz1, p35a/abs1/satz2, p35a/abs3 -/
def konferenz35a (tag : Datum) (uHaftInJugendsache gerichtBeauftragt zustimmung : Bool) : Option Konferenz35a :=
  if !gilt .bgbl154_2015 tag || !uHaftInJugendsache then none
  else some (if gerichtBeauftragt && zustimmung then .auftrag else .aeusserungDerJugendgerichtshilfe)

/- @nicht-modelliert p35a/abs2/satz1: Aufgabe des Leiters der Geschäftsstelle; keine Entscheidungsregel. -/
/- @nicht-modelliert p35a/abs2/satz2: Gelegenheit zur Mitwirkung des Trägers. -/

/-! ## § 36: Vollzug der Untersuchungshaft -/

/-- § 36 Abs 2: Eine Änderung des Haftortes nach § 183 Abs 3 StPO nur, soweit die Zuständigkeit einer Sonderanstalt für Jugendliche angeordnet wird.
    @key p36/abs2 -/
def haftortAenderungZulaessig36 (ordnetSonderanstaltFuerJugendlicheAn : Bool) : Bool := ordnetSonderanstaltFuerJugendlicheAn

/-- § 36 Abs 3 Satz 1: Von Erwachsenen abzusondern, außer der Zustand gebietet eine Ausnahme; von Gefangenen mit schädlichem Einfluss jedenfalls.
    @key p36/abs3/satz1 -/
def zuTrennen36 (ausnahmeWegenZustand : Wertung) (schaedlicherEinfluss : Bool) : Wertung :=
  if schaedlicherEinfluss then .ja else Wertung.nicht ausnahmeWegenZustand

/-- § 36 Abs 3 Satz 2: Von Einzelhaft ist abzusehen, wenn Nachteil zu besorgen und gemeinsame Verwahrung gefahrlos ist.
    @key p36/abs3/satz2 -/
def einzelhaftAbsehen36 (nachteilZuBesorgen gefahrlosGemeinsam : Wertung) : Wertung := Wertung.und nachteilZuBesorgen gefahrlosGemeinsam

/- @nicht-modelliert p36/abs1/satz1: Vollzug womöglich in besonderer Abteilung; keine Bedingung, die das Modell prüfen könnte. -/
/- @nicht-modelliert p36/abs1/satz2: Verweis auf die allgemeinen Vorschriften zur Festnahme. -/
/- @nicht-modelliert p36/abs4: Beschäftigungs- und Unterrichtungsgebot soweit möglich und tunlich. -/

/-- **Beispiele (§§ 35, 36):** -/
theorem jggHaft_beispiele :
    uHaftUnzulaessigBg35 (some 17) ⟨2026, 1, 1⟩ true = some true ∧ uHaftUnzulaessigBg35 (some 18) ⟨2026, 1, 1⟩ true = some false ∧
    uHaftNachVerhaeltnis35 20 20 .ja = .nein ∧ p170Abs2Anwendbar35 20 20 = .nein ∧ p170Abs2Anwendbar35 25 25 = .ja ∧
    festnahmeVerstaendigen35 (some 16) ⟨2026, 1, 1⟩ true .nein .ja = some .nein ∧
    festnahmeVerstaendigen35 (some 16) ⟨2024, 4, 17⟩ true .nein .ja = some .ja ∧
    zuTrennen36 .ja false = .nein ∧ zuTrennen36 .ja true = .ja := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§§ 35 Abs 1, 1a, 1b):** -/
theorem jggHaft_tabelle :
    freizulassen35 (some 16) .ja = .ja ∧ freizulassen35 (some 19) .ja = .nein ∧
    uHaftNachVerhaeltnis35 25 25 .ja = .ja ∧ uHaftNachVerhaeltnis35 17 30 .ja = .offen ∧ uHaftNachVerhaeltnis35 17 30 .nein = .ja ∧
    uHaftNachVerhaeltnis35 30 17 .ja = .ja ∧
    uHaftUnzulaessigBg35 (some 16) ⟨2015, 12, 31⟩ true = none ∧ uHaftUnzulaessigBg35 (some 16) ⟨2024, 1, 1⟩ false = some false ∧
    p170Abs2Anwendbar35 30 17 = .ja ∧
    aufrechtUeberSechsMonate35 .ja .ja = .ja ∧ aufrechtUeberSechsMonate35 .nein .ja = .nein ∧ aufrechtUeberSechsMonate35 .ja .nein = .nein := by
  decide

/-- **Sätze (§ 35 Abs 3a):** Alle Phasen, Datum und Personenkreis. -/
theorem jggHaftfrist35_tabelle :
    haftfrist35 (some 17) ⟨2016, 1, 1⟩ (.vorAnklage 0) = some (.frist (.tage 14) 0) ∧
    haftfrist35 (some 17) ⟨2016, 1, 1⟩ (.anklageEingebracht 1) = some (.frist (.monate 1) 7) ∧
    haftfrist35 (some 17) ⟨2016, 1, 1⟩ (.rechtswirksam false) = some (.frist (.monate 1) 0) ∧
    haftfrist35 (some 17) ⟨2016, 1, 1⟩ (.rechtswirksam true) = some (.frist (.monate 2) 0) ∧
    haftfrist35 (some 17) ⟨2016, 1, 1⟩ .urteilZugestellt = some .unbegrenzt ∧
    haftfrist35 (some 17) ⟨2015, 12, 31⟩ (.vorAnklage 0) = none ∧ haftfrist35 (some 19) ⟨2024, 1, 1⟩ (.vorAnklage 0) = none ∧
    (haftfristEnde35 kalender2026 ⟨2026, 3, 2⟩ (.tage 14) 0).rechtzeitig (⟨2026, 3, 16⟩ : Datum).toTag = .ja ∧
    (haftfristEnde35 kalender2026 ⟨2026, 3, 2⟩ (.tage 14) 0).rechtzeitig (⟨2026, 3, 17⟩ : Datum).toTag = .nein := by
  decide

/-- **Sätze (§ 35 Abs 3a Satz 4 und 5, Abs 4, §§ 35a, 36):** -/
theorem jggHaftverhandlung_tabelle (a b : Bool) :
    haftverhandlung35 true true a true = true ∧ haftverhandlung35 true false false b = false ∧
    haftverhandlung35 false true false a = false ∧ haftverhandlung35 false false true false = true ∧
    haftverhandlung35 false false true true = false := by
  cases a <;> cases b <;> decide

theorem jggHaftUeberige_tabelle :
    festnahmeVerstaendigen35 (some 16) ⟨2024, 1, 1⟩ false .nein .nein = some .nein ∧
    festnahmeVerstaendigen35 (some 19) ⟨2024, 1, 1⟩ true .nein .nein = some .nein ∧
    festnahmeVerstaendigen35 (some 16) ⟨2024, 5, 1⟩ true .ja .nein = some .nein ∧
    festnahmeVerstaendigen35 (some 16) ⟨2024, 5, 1⟩ true .nein .nein = some .ja ∧
    konferenz35a ⟨2015, 12, 31⟩ true true true = none ∧ konferenz35a ⟨2016, 1, 1⟩ false true true = none ∧
    konferenz35a ⟨2024, 1, 1⟩ true true true = some .auftrag ∧ konferenz35a ⟨2024, 1, 1⟩ true false true = some .aeusserungDerJugendgerichtshilfe ∧
    konferenz35a ⟨2024, 1, 1⟩ true true false = some .aeusserungDerJugendgerichtshilfe ∧
    haftortAenderungZulaessig36 true = true ∧ haftortAenderungZulaessig36 false = false ∧
    einzelhaftAbsehen36 .ja .ja = .ja ∧ einzelhaftAbsehen36 .ja .nein = .nein ∧ einzelhaftAbsehen36 .nein .ja = .nein := by
  decide

end AustrianLawLean.JGG.Haft

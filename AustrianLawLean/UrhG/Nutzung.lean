import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Freie Werknutzung: Privatkopie, Schulgebrauch, Zitat und Parodie (§§ 40d, 40h, 42, 42f UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 4. Dezember 2026, CC BY 4.0. UrhG § 42 (`NOR40241392`), § 42f
(`NOR40241393`), § 40d (`NOR12036607`), § 40h (`NOR40041613`).

**Geltung:** §§ 42 und 42f gelten in dieser Fassung seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft.

Zitate:
* **§ 40d Abs 1 UrhG:** „§ 42 gilt für Computerprogramme nicht.“
* **§ 40h Abs 1 UrhG:** „§ 42 Abs. 1, 3 und 4 ist auf Datenbankwerke nicht anzuwenden. Jedoch darf jede natürliche Person von
  einem Datenbankwerk, dessen Elemente nicht einzeln mit Hilfe elektronischer Mittel zugänglich sind, einzelne
  Vervielfältigungsstücke zum privaten Gebrauch und weder für unmittelbare noch mittelbare kommerzielle Zwecke herstellen.“
* **§ 42 Abs 1 UrhG:** „Jedermann darf von einem Werk einzelne Vervielfältigungsstücke auf Papier oder
  einem ähnlichen Träger zum eigenen Gebrauch herstellen.“
* **§ 42 Abs 4 UrhG:** „Jede natürliche Person darf von einem Werk einzelne Vervielfältigungsstücke auf
  anderen als den in Abs. 1 genannten Trägern zum privaten Gebrauch und weder für unmittelbare noch
  mittelbare kommerzielle Zwecke herstellen.“
* **§ 42 Abs 5 UrhG:** „Eine Vervielfältigung zum eigenen oder privaten Gebrauch liegt vorbehaltlich
  der Abs. 6 und 7 nicht vor, wenn sie zu dem Zweck vorgenommen wird, das Werk mit Hilfe des
  Vervielfältigungsstückes der Öffentlichkeit zugänglich zu machen, oder wenn hiefür eine
  offensichtlich rechtswidrig hergestellte oder öffentlich zugänglich gemachte Vorlage verwendet
  wird.“
* **§ 42 Abs 6 UrhG:** „Schulen, Universitäten und andere Bildungseinrichtungen dürfen für Zwecke des
  Unterrichts beziehungsweise der Lehre in dem dadurch gerechtfertigten Umfang
  Vervielfältigungsstücke in der für eine bestimmte Schulklasse beziehungsweise Lehrveranstaltung
  erforderlichen Anzahl herstellen (Vervielfältigung zum eigenen Schulgebrauch) und verbreiten; dies
  gilt auch für Musiknoten. Auf anderen als den im Abs. 1 genannten Trägern ist dies aber nur zur
  Verfolgung nicht kommerzieller Zwecke zulässig. Die Befugnis zur Vervielfältigung zum eigenen
  Schulgebrauch gilt nicht für Werke, die ihrer Beschaffenheit und Bezeichnung nach zum Schul- oder
  Unterrichtsgebrauch bestimmt sind.“
* **§ 42 Abs 8 UrhG:** „Die folgenden Vervielfältigungen sind – unbeschadet des Abs. 6 – jedoch stets
  nur mit Einwilligung des Berechtigten zulässig: 1. die Vervielfältigung ganzer Bücher, ganzer
  Zeitschriften oder von Musiknoten; […] jedoch ist auch in diesen Fällen die Vervielfältigung durch
  Abschreiben, die Vervielfältigung nicht erschienener oder vergriffener Werke sowie die
  Vervielfältigung unter den Voraussetzungen des Abs. 7 zulässig; 2. die Ausführung eines Werkes der
  Baukunst nach einem Plan oder Entwurf oder der Nachbau eines solchen Werkes.“
* **§ 42f Abs 1 Satz 1 UrhG:** „Ein veröffentlichtes Werk darf zum Zweck des Zitats vervielfältigt,
  verbreitet, durch Rundfunk gesendet, der Öffentlichkeit zur Verfügung gestellt und zu öffentlichen
  Vorträgen, Aufführungen und Vorführungen benutzt werden, sofern die Nutzung in ihrem Umfang durch
  den besonderen Zweck gerechtfertigt ist.“
* **§ 42f Abs 2 UrhG:** „Ein veröffentlichtes Werk darf überdies für die Nutzung zum Zweck von
  Karikaturen, Parodien oder Pastiches über eine große Online-Plattform gesendet oder der
  Öffentlichkeit zur Verfügung gestellt (§ 18c) und für diese Zwecke vervielfältigt werden.“
* **§ 42f Abs 3 UrhG:** „Für die Zwecke dieser Bestimmung ist einem erschienenen Werk ein Werk
  gleichzuhalten, das mit Zustimmung des Urhebers der Öffentlichkeit in einer Weise zur Verfügung
  gestellt wurde, dass es für die Allgemeinheit zugänglich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §42"` (34 Treffer, Justiz, zehn gesichtet) und `"UrhG §42f"` (5
Treffer):
* **RS0142726:** Die freie Werknutzung nach § 42 Abs 4 iVm Abs 1 UrhG »umfasst auch das Abspeichern
  urheberrechtlich geschützter Inhalte in einer Cloud« (einzelne Vervielfältigungsstücke von
  natürlichen Personen zum privaten Gebrauch, nicht gewerblich). Das Modell macht keinen Unterschied
  nach der Speichertechnik; die Cloud ist ein „anderer Träger“.
* **RS0131705:** »Ein nach § 42f UrhG zulässiges Bildzitat muss erkennbar der Auseinandersetzung mit
  dem übernommenen Werk dienen, etwa als Beleg oder Hilfsmittel der eigenen Darstellung. Es muss eine
  innere Verbindung zwischen dem eigenen und dem fremden Werk hergestellt werden.« Im Modell ist das
  der Parameter `zitatzweck`; eine bloße Illustration erfüllt ihn nicht (RS0124069: das Bild »nicht nur dazu diente, die Berichterstattung zu illustrieren«).
* **RS0076725** (Sprachwerke, Zitat): »Das Zitat darf kein Ersatz und keine Konkurrenz der
  unmittelbaren Verwertung des benutzten fremden Werkes sein.« Das ist ein Gesichtspunkt für
  `umfangGerechtfertigt` (Parameter), nicht eigens modelliert.

## Befunde

* **Privatkopie nur auf Vorlagen ohne offensichtlichen Rechtsbruch (`rechtswidrige_vorlage_keine_privatkopie`):**
  Wer eine offensichtlich rechtswidrig öffentlich zugänglich gemachte Vorlage kopiert, kann sich weder
  auf Abs 1 noch auf Abs 4 berufen (Abs 5 Satz 1). Das Gleiche gilt, wenn die Kopie dazu dient, das Werk
  öffentlich zugänglich zu machen.
* **„Offensichtlich rechtswidrig“ ist eine Wertung (`pruefePrivatkopie_wie_bisher`, `pruefePrivatkopie_monoton`,
  `pruefePrivatkopie_exakt`, `privatkopie_offen_beispiele`):** Ob die Vorlage offensichtlich rechtswidrig hergestellt oder
  öffentlich zugänglich gemacht wurde, ist kein Faktum, sondern eine Wertung der Umstände (Rechtswidrigkeit der Quelle, und
  zwar „offensichtlich“); sie steht im Modell auf `offen`, bis jemand sie entscheidet (früher `Bool := false`, also stillschweigend
  „rechtmäßige Vorlage“). Bei offener Wertung ist das Ergebnis `abs5Offen`, nie „zulässig“: mit `ja` greift Abs 5 Satz 1, mit `nein`
  entscheiden Abs 1, 4 und 8. Steht schon das Zugänglichmachen fest, schlägt das Feststehende das Offene
  (`zugaenglichmachen_keine_privatkopie`).
* **Sicht ohne Grund `schrankeW` (Paket F1, `schrankeW_ja_gdw`, `schrankeW_monoton_exakt`, `schrankeW_beispiele`):** Neben
  `pruefePrivatkopie` gibt es die Antwort auf die Frage, ob eine Schranke die Kopie ohne Einwilligung trägt, als `Wertung`: `ja` bei `zulaessigAbs1` und
  `zulaessigAbs4`, `nein` bei `keineSchrankeAbs5`, `nurMitEinwilligungAbs8` und `keineSchrankeImModell`, auch wo `pruefePrivatkopie`
  `abs5Offen` sagt, aber in beiden Verfeinerungen keine Schranke trägt; `offen` nur, wenn die Antwort an der Wertung der Vorlage hängt.
  Von 512 offenen Ergebnissen (Kopien ohne Zugänglichmachen, Wertung offen) ist die Sicht in 449 `nein` (davon 368 Fälle
  `keineSchrankeImModell` gegen `keineSchrankeAbs5`, 81 mit Einwilligungspflicht nach Abs 8) und in 63 `offen`. Bestehende Ergebnisse
  ändern sich nicht. Regel dazu: AGENTS.md 3.2.
* **Ganzes Buch: zum eigenen oder privaten Gebrauch nur mit Einwilligung, in der Schule schon
  (`ganzes_buch_privat_vs_schule`):** Das ganze Buch darf nach Abs 8 Z 1 (auf Papier, Abs 1, auch bei
  privatem Gebrauch) nur mit Einwilligung kopiert werden; die Schule darf ein
  ganzes Buch nach Abs 6 in der erforderlichen Anzahl kopieren (Abs 8 ist „unbeschadet des Abs 6“),
  nicht aber Schulbücher (`schulbuch_nie_schulgebrauch`), und auf anderen Trägern als Papier nur
  nicht kommerziell. Das Modell geht dabei vom Wortlaut des Abs 6 aus (Umfang „dadurch gerechtfertigt“
  als Parameter).
* **Zitat braucht Veröffentlichung (`unveroeffentlichtes_werk_kein_zitat`):** Ein unveröffentlichtes
  Werk fällt nie unter § 42f Abs 1; Umfang und Zweck sind unbestimmte Begriffe (Parameter).

## Nicht modelliert

* Die Abs 2, 3, 5 Satz 2 und 7 des § 42 rechnet `UrhG/Vervielfaeltigung.lean`, die Vergütung § 42b
  `UrhG/Speichermedienverguetung.lean`, die digitalen Unterrichtsnutzungen § 42g `UrhG/Unterricht.lean`.
* Die Rechtmäßigkeit des erworbenen Werkstücks (vgl. RS0109510: »Das Gesetz setzt als
  selbstverständlich voraus, dass die Vervielfältigung mittels eines rechtmäßig erworbenen Werkstückes
  geschieht«), Lichtbilder (§ 74 Abs 7 verweist auf § 42 und § 42f). Auch der Schulgebrauch (Abs 6) und die
  Kopien nach Abs 7 gelten für Computerprogramme nicht (§ 40d Abs 1).
* @nicht-modelliert 10001848/p40d/abs2: Vervielfältigen und Bearbeiten für die bestimmungsgemäße Benutzung, eigene Befugnis.
* @nicht-modelliert 10001848/p40d/abs3/satz1: Sicherungskopie und Programmbeobachtung, eigene Befugnisse (Z 1 und 2).
* @nicht-modelliert 10001848/p40d/abs3/z1: Sicherungskopie, eigene Befugnis.
* @nicht-modelliert 10001848/p40d/abs3/z2: Beobachten und Testen, eigene Befugnis.
* @nicht-modelliert 10001848/p40d/abs4: Verzichtsverbot für die Rechte nach Abs 2 und 3.
* @nicht-modelliert 10001848/p40h/abs3/satz1: Benutzungshandlungen der berechtigten Person, eigene Befugnis.
* @nicht-modelliert 10001848/p40h/abs3/satz2: Verzichtsverbot für die Benutzungsrechte.
* Die Regelbeispiele des § 42f Abs 1 Z 1 bis 5 und die Quellenangabe (§ 57) rechnet
  `UrhG/Quellenangabe.lean`. Nicht gerechnet: Karikatur, Parodie und Pastiche in der Sache (§ 42f
  Abs 2; im Modell nur die Plattformfrage).
* Nicht von der Schranke gedeckt ist nicht verboten: Die Ergebnistypen sagen nur, ob die
  jeweilige Bestimmung greift. Ob eine Nutzung sonst erlaubt ist (Einwilligung, Lizenz, andere
  Schranken), regelt das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40d, 40h, 42, 42f UrhG, OGH RS0142726, RS0131705, RS0124069 | `rechtswidrige_vorlage_keine_privatkopie`, `zugaenglichmachen_keine_privatkopie`, `kommerziell_nie_abs4`, `schulbuch_nie_schulgebrauch`, `ganzes_buch_privat_vs_schule`, `unveroeffentlichtes_werk_kein_zitat`, `zitat_gdw`, `pruefePrivatkopie_wie_bisher`, `pruefePrivatkopie_exakt` (offensichtliche Rechtswidrigkeit der Vorlage als Wertung, Ausgang `abs5Offen`), `schrankeW` (Sicht ohne Grund)

namespace AustrianLawLean.UrhG.Nutzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Träger einer Vervielfältigung: Papier oder ähnlicher Träger (§ 42 Abs 1) oder ein anderer. -/
inductive Traeger where
  | papier
  | andere
  deriving DecidableEq, Repr

/-- Zweck der Kopie. -/
inductive Gebrauch where
  /-- „privater Gebrauch“ (§ 42 Abs 4). -/
  | privat
  /-- „eigener Gebrauch“, aber nicht privat, zum Beispiel beruflich (§ 42 Abs 1). -/
  | beruflichEigen
  deriving DecidableEq, Repr

/-- Art des kopierten Werkes, soweit §§ 40d und 40h die Privatkopie anders regeln. -/
inductive Werksorte where
  /-- Weder Computerprogramm noch Datenbankwerk. -/
  | anderes
  /-- Computerprogramm (§ 40d). -/
  | computerprogramm
  /-- Datenbankwerk, dessen Elemente einzeln mit elektronischen Mitteln zugänglich sind (§ 40h Abs 1 Satz 1). -/
  | datenbankElektronisch
  /-- Datenbankwerk, dessen Elemente nicht einzeln mit elektronischen Mitteln zugänglich sind (§ 40h Abs 1 Satz 2). -/
  | datenbankNichtElektronisch
  deriving DecidableEq, Repr

/-- Eine Vervielfältigung. -/
structure Kopie where
  traeger : Traeger
  gebrauch : Gebrauch
  natuerlichePerson : Bool := true
  /-- „einzelne“ Vervielfältigungsstücke (unbestimmt, Parameter) -/
  einzelne : Bool := true
  /-- unmittelbar oder mittelbar kommerzielle Zwecke (§ 42 Abs 4) -/
  kommerziell : Bool := false
  /-- Zweck, das Werk damit der Öffentlichkeit zugänglich zu machen (§ 42 Abs 5 Satz 1). -/
  zumZugaenglichmachen : Bool := false
  /-- Offensichtlich rechtswidrig hergestellte oder öffentlich zugänglich gemachte Vorlage
      (§ 42 Abs 5 Satz 1). Eine Wertung der Umstände, kein Faktum; Voreinstellung offen. -/
  vorlageOffensichtlichRechtswidrig : Wertung := .offen
  /-- Ganzes Buch, ganze Zeitschrift oder Musiknoten (§ 42 Abs 8 Z 1). -/
  ganzesBuchZeitschriftNoten : Bool := false
  /-- Vervielfältigung durch Abschreiben (§ 42 Abs 8 Z 1 Halbsatz 2). -/
  abschreiben : Bool := false
  /-- Nicht erschienenes oder vergriffenes Werk (§ 42 Abs 8 Z 1 Halbsatz 2). -/
  nichtErschienenOderVergriffen : Bool := false
  /-- Ausführung oder Nachbau eines Werkes der Baukunst (§ 42 Abs 8 Z 2). -/
  baukunstNachbau : Bool := false
  /-- Art des Werkes (§§ 40d, 40h). -/
  werksorte : Werksorte := .anderes
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 42 Abs 1, 4, 5, 8. „Keine Schranke“ heißt nicht „verboten“. -/
inductive Privatkopie where
  /-- Zulässig nach § 42 Abs 1 (eigener Gebrauch auf Papier). -/
  | zulaessigAbs1
  /-- Zulässig nach § 42 Abs 4 (privater Gebrauch auf anderen Trägern). -/
  | zulaessigAbs4
  /-- Abs 5 Satz 1: keine Vervielfältigung zum eigenen oder privaten Gebrauch. -/
  | keineSchrankeAbs5
  /-- Abs 8: nur mit Einwilligung des Berechtigten zulässig. -/
  | nurMitEinwilligungAbs8
  /-- Zulässig nach § 40h Abs 1 Satz 2 (privat, Datenbankwerk ohne einzeln elektronisch zugängliche Elemente). -/
  | zulaessigDatenbank40h
  /-- § 40d Abs 1 oder § 40h Abs 1 Satz 1: Computerprogramm oder elektronisch einzeln zugängliches Datenbankwerk, die Privatkopie
      des § 42 gilt nicht. -/
  | keineSchranke40d40h
  /-- Weder Abs 1 noch Abs 4 treffen zu (zum Beispiel juristische Person auf Datenträger, kommerziell,
      mehr als einzelne Stücke). -/
  | keineSchrankeImModell
  /-- Ob die Vorlage „offensichtlich rechtswidrig“ ist (Abs 5 Satz 1), ist nicht entschieden: Mit `ja` greift Abs 5 Satz 1
      (`keineSchrankeAbs5`), mit `nein` entscheiden Abs 1, 4 und 8. Weder „zulässig“ noch „unzulässig“. Bewusst grob: Auch wo ohne Abs 5 ohnehin keine
      Schranke greift (kommerziell, juristische Person), bleibt es bei `abs5Offen`, weil sich der Grund unterscheidet (`keineSchrankeAbs5` gegen
      `keineSchrankeImModell`; die Sicht `schrankeW` sagt dort `nein`). -/
  | abs5Offen
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Jedermann, einzelne Stücke, Papier, eigener Gebrauch.
    * @key 10001848/p42/abs1 -/
def abs1 (k : Kopie) : Bool :=
  k.traeger == .papier && k.einzelne

/-- § 42 Abs 4: natürliche Person, einzelne Stücke, andere Träger, privater Gebrauch, nicht
    kommerziell.
    * @key 10001848/p42/abs4 -/
def abs4 (k : Kopie) : Bool :=
  k.natuerlichePerson && k.einzelne && k.traeger == .andere && k.gebrauch == .privat &&
    !k.kommerziell

/-- § 42 Abs 5 Satz 1: Zugänglichmachen (Tatsache) oder offensichtlich rechtswidrige Vorlage (Wertung), Kleene-`oder`. Steht das
    Zugänglichmachen fest, ist das Ergebnis `ja`, auch bei offener Wertung.
    * @key 10001848/p42/abs5/satz1 -/
def abs5AusschlussW (k : Kopie) : Wertung :=
  Wertung.oder (Wertung.ofBool k.zumZugaenglichmachen) k.vorlageOffensichtlichRechtswidrig

/-- § 42 Abs 8: nur mit Einwilligung (ganzes Buch ohne die Ausnahmen Abschreiben und nicht erschienen oder vergriffen; Nachbau von Baukunst).
    Die dritte Ausnahme (Voraussetzungen des Abs 7) rechnet `abs8EinwilligungMitAbs7`.
    * @key 10001848/p42/abs8/satz1
    * @key 10001848/p42/abs8/z1
    * @key 10001848/p42/abs8/z2 -/
def abs8Einwilligung (k : Kopie) : Bool :=
  (k.ganzesBuchZeitschriftNoten && !k.abschreiben && !k.nichtErschienenOderVergriffen) ||
    k.baukunstNachbau

/-- § 42 Abs 8 Z 1 mit der dritten Ausnahme: Liegen die Voraussetzungen des Abs 7 vor (etwa die Erhaltungskopie einer Bibliothek,
    `Vervielfaeltigung.erhaltungskopieGreift`), braucht das ganze Buch keine Einwilligung. Der Nachbau von Baukunst (Z 2) bleibt.
    * @key 10001848/p42/abs8/z1 -/
def abs8EinwilligungMitAbs7 (k : Kopie) (voraussetzungenAbs7 : Bool) : Bool :=
  abs8Einwilligung k && (!voraussetzungenAbs7 || k.baukunstNachbau)

/-- § 40d Abs 1 und § 40h Abs 1 Satz 1: Computerprogramme und elektronisch einzeln zugängliche Datenbankwerke haben keine Privatkopie
    nach § 42 Abs 1 und 4.
    * @key 10001848/p40d/abs1
    * @key 10001848/p40h/abs1/satz1 -/
def gesperrt40d40h (k : Kopie) : Bool :=
  k.werksorte == .computerprogramm || k.werksorte == .datenbankElektronisch

/-- § 40h Abs 1 Satz 2: natürliche Person, einzelne Stücke, privat, nicht kommerziell, auf jedem Träger.
    * @key 10001848/p40h/abs1/satz2 -/
def datenbankPrivatkopie (k : Kopie) : Bool :=
  k.natuerlichePerson && k.einzelne && k.gebrauch == .privat && !k.kommerziell

/-- Trägt eine der Grundschranken die Kopie, ohne Abs 5 und Abs 8? § 42 Abs 1 und 4 für andere Werke, § 40h Abs 1 Satz 2 für das
    nicht elektronisch zugängliche Datenbankwerk. -/
def grundschranke (k : Kopie) : Bool :=
  match k.werksorte with
  | .anderes => abs1 k || abs4 k
  | .datenbankNichtElektronisch => datenbankPrivatkopie k
  | .computerprogramm | .datenbankElektronisch => false

/-- Abs 5 Satz 1, soweit er die Antwort bestimmt: Gilt § 42 für das Werk ohnehin nicht (§§ 40d, 40h), kommt es auf die Vorlage nicht an. -/
def abs5Wirksam (k : Kopie) : Wertung :=
  Wertung.und (Wertung.ofBool (!gesperrt40d40h k)) (abs5AusschlussW k)

/-- Prüfung der Privatkopie nach § 42 Abs 1, 4, 5 und 8 (ohne Abs 2, 3, 6, 7), samt §§ 40d und 40h Abs 1. Zuerst Abs 5 Satz 1: `ja` schließt aus, bei `offen`
    ist das Ergebnis `abs5Offen` (nie „zulässig“), bei `nein` entscheiden Abs 1, 4 und 8. -/
def pruefePrivatkopie (k : Kopie) : Privatkopie :=
  match abs5Wirksam k with
  | .ja => .keineSchrankeAbs5
  | .offen => .abs5Offen
  | .nein =>
    if gesperrt40d40h k then .keineSchranke40d40h
    else if grundschranke k then
      (if abs8Einwilligung k then .nurMitEinwilligungAbs8
       else if k.werksorte == .datenbankNichtElektronisch then .zulaessigDatenbank40h
       else if abs1 k then .zulaessigAbs1 else .zulaessigAbs4)
    else .keineSchrankeImModell

/-- Eine offensichtlich rechtswidrige Vorlage schließt Abs 1 und Abs 4 immer aus. -/
theorem rechtswidrige_vorlage_keine_privatkopie (k : Kopie)
    (h : k.vorlageOffensichtlichRechtswidrig = .ja) (h40 : gesperrt40d40h k = false) :
    pruefePrivatkopie k = .keineSchrankeAbs5 := by
  cases hz : k.zumZugaenglichmachen <;>
    simp [pruefePrivatkopie, abs5Wirksam, abs5AusschlussW, h, h40, hz, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Dasselbe gilt für Kopien, die das Werk öffentlich zugänglich machen sollen, **auch wenn die Vorlage offen ist**
    (feststehend schlägt offen). -/
theorem zugaenglichmachen_keine_privatkopie (k : Kopie)
    (h : k.zumZugaenglichmachen = true) (h40 : gesperrt40d40h k = false) :
    pruefePrivatkopie k = .keineSchrankeAbs5 := by
  simp [pruefePrivatkopie, abs5Wirksam, abs5AusschlussW, h, h40, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Ein Computerprogramm oder elektronisch zugängliches Datenbankwerk hat nie eine Privatkopie nach § 42 (§ 40d Abs 1, § 40h Abs 1). -/
theorem urhg_programm_und_datenbank_nie_privatkopie (k : Kopie) (h : gesperrt40d40h k = true) :
    pruefePrivatkopie k = .keineSchranke40d40h := by
  simp [pruefePrivatkopie, abs5Wirksam, h, Wertung.und, Wertung.ofBool]

/-- **Software und Datenbank:** Die Software auf dem Datenträger und die elektronische Datenbank sind gesperrt. Das gedruckte
    Verzeichnis (Datenbankwerk, nicht elektronisch zugänglich) darf man privat kopieren, für den Beruf nicht. -/
theorem urhg_werksorte_beispiele :
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .computerprogramm } = .keineSchranke40d40h ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .privat, werksorte := .computerprogramm } = .keineSchranke40d40h ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankElektronisch } = .keineSchranke40d40h ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch } = .zulaessigDatenbank40h ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch } = .zulaessigDatenbank40h ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .beruflichEigen, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch } = .keineSchrankeImModell ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, kommerziell := true, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch } = .keineSchrankeImModell ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, natuerlichePerson := false, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch } = .keineSchrankeImModell ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, einzelne := false, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch } = .keineSchrankeImModell ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, werksorte := .datenbankNichtElektronisch } = .abs5Offen := by decide

/-- Kopie einer Seite auf Papier zum eigenen Gebrauch (Annahme: Vorlage nicht offensichtlich rechtswidrig). -/
def seiteAufPapier : Kopie :=
  { traeger := .papier, gebrauch := .beruflichEigen, vorlageOffensichtlichRechtswidrig := .nein }

/-- Digitale Privatkopie einer Datei durch eine natürliche Person (Annahme: Vorlage nicht offensichtlich rechtswidrig). -/
def digitaleKopie : Kopie := { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein }

/-- Nicht-Leerheit: jeder Ausgang kommt vor. -/
example :
    pruefePrivatkopie seiteAufPapier = .zulaessigAbs1 ∧
    pruefePrivatkopie digitaleKopie = .zulaessigAbs4 ∧
    pruefePrivatkopie { digitaleKopie with vorlageOffensichtlichRechtswidrig := .ja }
      = .keineSchrankeAbs5 ∧
    pruefePrivatkopie { digitaleKopie with ganzesBuchZeitschriftNoten := true }
      = .nurMitEinwilligungAbs8 ∧
    pruefePrivatkopie { digitaleKopie with ganzesBuchZeitschriftNoten := true, abschreiben := true }
      = .zulaessigAbs4 ∧
    pruefePrivatkopie { digitaleKopie with kommerziell := true } = .keineSchrankeImModell ∧
    pruefePrivatkopie { digitaleKopie with natuerlichePerson := false } = .keineSchrankeImModell ∧
    pruefePrivatkopie { digitaleKopie with vorlageOffensichtlichRechtswidrig := .offen } = .abs5Offen := by
  decide

/-- Eine Kopie zu kommerziellen Zwecken auf anderen Trägern ist nie nach Abs 4 zulässig. -/
theorem kommerziell_nie_abs4 (k : Kopie) (h : k.kommerziell = true) :
    pruefePrivatkopie k ≠ .zulaessigAbs4 := by
  have h4 : abs4 k = false := by simp [abs4, h]
  unfold pruefePrivatkopie grundschranke
  by_cases a1 : abs1 k = true <;> by_cases a8 : abs8Einwilligung k = true <;> by_cases g : gesperrt40d40h k = true <;>
    cases hs : k.werksorte <;> cases abs5Wirksam k <;> simp [h4, a1, a8, g, datenbankPrivatkopie, h]

/-- Vervielfältigung für den Schulgebrauch nach § 42 Abs 6. -/
structure Schulkopie where
  /-- Schule, Universität oder andere Bildungseinrichtung. -/
  bildungseinrichtung : Bool
  /-- Zweck des Unterrichts beziehungsweise der Lehre. -/
  zweckUnterricht : Bool
  /-- Zahl der hergestellten Stücke. -/
  anzahl : Nat
  /-- Für die Schulklasse beziehungsweise Lehrveranstaltung erforderliche Anzahl. -/
  erforderlicheAnzahl : Nat
  /-- „in dem dadurch gerechtfertigten Umfang“ (unbestimmt, Parameter). -/
  umfangGerechtfertigt : Bool
  traeger : Traeger
  kommerziell : Bool := false
  /-- Werk, das der Beschaffenheit und Bezeichnung nach zum Schul- oder Unterrichtsgebrauch
      bestimmt ist (zum Beispiel Schulbuch, Arbeitsheft). -/
  fuerSchulgebrauchBestimmt : Bool := false
  /-- Computerprogramm: § 42 gilt dafür nicht (§ 40d Abs 1). -/
  computerprogramm : Bool
  deriving DecidableEq, Repr

/-- Ergebnis von § 42 Abs 6. -/
inductive Schulgebrauch where
  | zulaessigAbs6
  | keineBildungseinrichtungOderZweck
  /-- § 40d Abs 1: § 42 gilt für Computerprogramme nicht. -/
  | computerprogrammAusgenommen
  | schulgebrauchswerkAusgenommen
  | mehrAlsErforderlich
  | umfangNichtGerechtfertigt
  | nurNichtKommerziellAufAnderenTraegern
  deriving DecidableEq, Repr

/-- § 42 Abs 6 UrhG in der Reihenfolge der Sätze: Einrichtung und Zweck, Computerprogramm (§ 40d Abs 1), Ausnahme für
    Schulgebrauchswerke (Satz 3), Anzahl und Umfang (Satz 1), nicht kommerziell auf anderen Trägern
    (Satz 2).
    * @key 10001848/p42/abs6/satz1
    * @key 10001848/p42/abs6/satz2
    * @key 10001848/p42/abs6/satz3 -/
def pruefeSchulgebrauch (s : Schulkopie) : Schulgebrauch :=
  if !(s.bildungseinrichtung && s.zweckUnterricht) then .keineBildungseinrichtungOderZweck
  else if s.computerprogramm then .computerprogrammAusgenommen
  else if s.fuerSchulgebrauchBestimmt then .schulgebrauchswerkAusgenommen
  else if s.erforderlicheAnzahl < s.anzahl then .mehrAlsErforderlich
  else if !s.umfangGerechtfertigt then .umfangNichtGerechtfertigt
  else if s.traeger == .andere && s.kommerziell then .nurNichtKommerziellAufAnderenTraegern
  else .zulaessigAbs6

/-- Ein Werk, das zum Schul- oder Unterrichtsgebrauch bestimmt ist, darf nie nach Abs 6 kopiert
    werden. -/
theorem schulbuch_nie_schulgebrauch (s : Schulkopie) (h : s.fuerSchulgebrauchBestimmt = true) :
    pruefeSchulgebrauch s ≠ .zulaessigAbs6 := by
  unfold pruefeSchulgebrauch
  intro hk
  cases hc : s.computerprogramm <;> split at hk <;> simp_all

/-- 25 Kopien eines Aufsatzes für eine Klasse mit 25 Schülern. -/
def klassensatz : Schulkopie :=
  { bildungseinrichtung := true, zweckUnterricht := true, anzahl := 25, erforderlicheAnzahl := 25,
    umfangGerechtfertigt := true, traeger := .papier, computerprogramm := false }

/-- § 40d Abs 1: Ein Computerprogramm darf nie nach Abs 6 für die Klasse kopiert werden. -/
theorem urhg_programm_nie_schulgebrauch (s : Schulkopie) (h : s.computerprogramm = true) :
    pruefeSchulgebrauch s ≠ .zulaessigAbs6 := by
  unfold pruefeSchulgebrauch
  intro hk
  split at hk <;> simp_all

/-- Nicht-Leerheit von Abs 6: alle Ausgänge kommen vor. -/
example :
    pruefeSchulgebrauch klassensatz = .zulaessigAbs6 ∧
    pruefeSchulgebrauch { klassensatz with bildungseinrichtung := false }
      = .keineBildungseinrichtungOderZweck ∧
    pruefeSchulgebrauch { klassensatz with fuerSchulgebrauchBestimmt := true }
      = .schulgebrauchswerkAusgenommen ∧
    pruefeSchulgebrauch { klassensatz with traeger := .andere, computerprogramm := true }
      = .computerprogrammAusgenommen ∧
    pruefeSchulgebrauch { klassensatz with anzahl := 30 } = .mehrAlsErforderlich ∧
    pruefeSchulgebrauch { klassensatz with umfangGerechtfertigt := false }
      = .umfangNichtGerechtfertigt ∧
    pruefeSchulgebrauch { klassensatz with traeger := .andere, kommerziell := true }
      = .nurNichtKommerziellAufAnderenTraegern := by
  decide

/-- Ein ganzes Buch: zum eigenen Gebrauch auf Papier (Abs 1, `seiteAufPapier` mit
    `gebrauch := .beruflichEigen`, ebenso mit `.privat`) nur mit Einwilligung (Abs 8 Z 1), in der Schule für die
    Klasse nach Abs 6 aber zulässig (Abs 8 gilt „unbeschadet des Abs 6“), sofern es kein
    Schulbuch ist. -/
theorem ganzes_buch_privat_vs_schule :
    pruefePrivatkopie { seiteAufPapier with ganzesBuchZeitschriftNoten := true }
      = .nurMitEinwilligungAbs8 ∧
    pruefePrivatkopie { seiteAufPapier with gebrauch := .privat, ganzesBuchZeitschriftNoten := true }
      = .nurMitEinwilligungAbs8 ∧
    pruefeSchulgebrauch klassensatz = .zulaessigAbs6 ∧
    pruefeSchulgebrauch { klassensatz with fuerSchulgebrauchBestimmt := true }
      = .schulgebrauchswerkAusgenommen := by
  decide

/-- Eine Werknutzung zum Zitat nach § 42f Abs 1 und 3. -/
structure Zitat where
  /-- Das Werk ist veröffentlicht. -/
  veroeffentlicht : Bool
  /-- Zweck des Zitats (Auseinandersetzung mit dem Werk, RS0131705; Parameter). -/
  zitatzweck : Bool
  /-- „in ihrem Umfang durch den besonderen Zweck gerechtfertigt“ (Parameter). -/
  umfangGerechtfertigt : Bool
  deriving DecidableEq, Repr

/-- Ergebnis von § 42f Abs 1. „Nicht gedeckt“ ist nicht „verboten“ (Einwilligung bleibt möglich). -/
inductive ZitatErgebnis where
  | zulaessigAbs1
  | werkNichtVeroeffentlicht
  | keinZitatzweck
  | umfangNichtGerechtfertigt
  deriving DecidableEq, Repr

/-- § 42f Abs 1 Satz 1 UrhG.
    * @key 10001848/p42f/abs1/satz1 -/
def pruefeZitat (z : Zitat) : ZitatErgebnis :=
  if !z.veroeffentlicht then .werkNichtVeroeffentlicht
  else if !z.zitatzweck then .keinZitatzweck
  else if !z.umfangGerechtfertigt then .umfangNichtGerechtfertigt
  else .zulaessigAbs1

/-- Ein unveröffentlichtes Werk ist nie nach § 42f Abs 1 zitierbar. -/
theorem unveroeffentlichtes_werk_kein_zitat (z : Zitat) (h : z.veroeffentlicht = false) :
    pruefeZitat z = .werkNichtVeroeffentlicht := by
  simp [pruefeZitat, h]

/-- Zulässig ist ein Zitat genau dann, wenn alle drei Voraussetzungen vorliegen. -/
theorem zitat_gdw (z : Zitat) :
    pruefeZitat z = .zulaessigAbs1 ↔
      z.veroeffentlicht = true ∧ z.zitatzweck = true ∧ z.umfangGerechtfertigt = true := by
  cases z with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp [pruefeZitat]

/-- Nicht-Leerheit von § 42f: alle Ausgänge kommen vor. -/
example :
    pruefeZitat ⟨true, true, true⟩ = .zulaessigAbs1 ∧
    pruefeZitat ⟨false, true, true⟩ = .werkNichtVeroeffentlicht ∧
    pruefeZitat ⟨true, false, true⟩ = .keinZitatzweck ∧
    pruefeZitat ⟨true, true, false⟩ = .umfangNichtGerechtfertigt := by
  decide

/-- § 42f Abs 3 UrhG: einem erschienenen Werk gleichgehalten ist ein mit Zustimmung des Urhebers
    allgemein zugänglich gemachtes Werk.
    * @key 10001848/p42f/abs3 -/
def alsErschienenGleichgehalten (erschienen mitZustimmungAllgemeinZugaenglich : Bool) : Bool :=
  erschienen || mitZustimmungAllgemeinZugaenglich

/-- § 42f Abs 2 UrhG: Karikatur, Parodie oder Pastiche über eine große Online-Plattform; das Werk
    muss veröffentlicht sein.
    * @key 10001848/p42f/abs2 -/
def parodieAufPlattform (veroeffentlicht grosseOnlinePlattform zweckKarikaturParodiePastiche : Bool) :
    Bool :=
  veroeffentlicht && grosseOnlinePlattform && zweckKarikaturParodiePastiche

/-- Nicht-Leerheit: ein im Internet mit Zustimmung des Urhebers frei abrufbares Werk gilt als
    erschienen; Parodie auf einer großen Plattform ist nur bei Veröffentlichung erfasst. -/
example :
    alsErschienenGleichgehalten false true = true ∧ alsErschienenGleichgehalten false false = false ∧
    parodieAufPlattform true true true = true ∧ parodieAufPlattform false true true = false := by
  decide

/-! ## Offene Wertung: offensichtlich rechtswidrige Vorlage -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `pruefePrivatkopie` wie die frühere Bool-Fassung
    (`vorlageOffensichtlichRechtswidrig : Bool`, `ja` als `true`): Abs 5 Satz 1 schließt aus, sonst entscheiden Abs 1, 4 und 8. -/
theorem pruefePrivatkopie_wie_bisher (k : Kopie) (h : k.vorlageOffensichtlichRechtswidrig ≠ .offen) (hw0 : k.werksorte = .anderes) :
    pruefePrivatkopie k =
      if k.zumZugaenglichmachen || decide (k.vorlageOffensichtlichRechtswidrig = .ja) then .keineSchrankeAbs5
      else if abs1 k || abs4 k then
        (if abs8Einwilligung k then .nurMitEinwilligungAbs8
         else if abs1 k then .zulaessigAbs1 else .zulaessigAbs4)
      else .keineSchrankeImModell := by
  have hg : gesperrt40d40h k = false := by simp [gesperrt40d40h, hw0]
  have hb : grundschranke k = (abs1 k || abs4 k) := by simp [grundschranke, hw0]
  unfold pruefePrivatkopie abs5Wirksam abs5AusschlussW
  rw [hg, hb, hw0]
  cases hw : k.vorlageOffensichtlichRechtswidrig <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals cases hz : k.zumZugaenglichmachen <;> simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Die Kopie als Eingabe: `k'` verfeinert `k`, wenn es sich nur in der Wertung `vorlageOffensichtlichRechtswidrig` unterscheidet
    und diese verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kopie :=
  ⟨fun k k' => ∃ w, k' = { k with vorlageOffensichtlichRechtswidrig := w } ∧
      Wertung.Verfeinert k.vorlageOffensichtlichRechtswidrig w,
   fun k => k.vorlageOffensichtlichRechtswidrig ≠ .offen⟩

/-- Die Privatkopie-Prüfung als flacher Ergebnistyp mit dem Offen-Ausgang `Privatkopie.abs5Offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Privatkopie :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Privatkopie.abs5Offen

/-- Hilfssatz: Der Ausschluss nach Abs 5 Satz 1 ist monoton und exakt (aus den Kombinatoren: `Exakt.ofBool_oder`,
    `exakt_wertung`, `Exakt.zerlegt`): eine feststehende Tatsache (Zugänglichmachen) links, die Wertung rechts, Kleene-`oder`. -/
private theorem abs5_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton abs5AusschlussW ∧ Grundlagen.WertungSchnittstelle.Exakt abs5AusschlussW := by
  have hfix : ∀ k k' : Kopie, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k' →
      (fun c => Wertung.oder (Wertung.ofBool k'.zumZugaenglichmachen) c) =
      (fun c => Wertung.oder (Wertung.ofBool k.zumZugaenglichmachen) c) := by
    rintro k _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (k : Kopie) (c : Wertung) => Wertung.oder (Wertung.ofBool k.zumZugaenglichmachen) c)
      (r := fun (k : Kopie) => k.vorlageOffensichtlichRechtswidrig)
      (fun k c c' h => Wertung.oder_mono (Wertung.verfeinert_refl _) h) hfix
      (by rintro k _ ⟨w, rfl, hw⟩; exact hw),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (k : Kopie) (c : Wertung) => Wertung.oder (Wertung.ofBool k.zumZugaenglichmachen) c)
      (r := fun (k : Kopie) => k.vorlageOffensichtlichRechtswidrig)
      (fun k => Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ Grundlagen.WertungSchnittstelle.exakt_wertung)
      hfix (fun k c h => ⟨{ k with vorlageOffensichtlichRechtswidrig := c }, ⟨c, rfl, h⟩, rfl⟩)⟩

/-- Hilfssatz: `abs5Wirksam` ist monoton und exakt (eine feststehende Tatsache der Kopie, Kleene-`und`). -/
private theorem abs5Wirksam_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton abs5Wirksam ∧ Grundlagen.WertungSchnittstelle.Exakt abs5Wirksam := by
  obtain ⟨hm, he⟩ := abs5_monoton_exakt
  have hb : ∀ k k' : Kopie, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k' →
      (!gesperrt40d40h k') = !gesperrt40d40h k := by
    rintro k _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (fun k => !gesperrt40d40h k) hb hm,
    Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (fun k => !gesperrt40d40h k) hb he⟩

/-- **Satz (Monotonie und Exaktheit, `pruefePrivatkopie`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich das
    Ergebnis: `abs5Offen` darf sich entscheiden, Entschiedenes bleibt. Und das Ergebnis ist genau dann `abs5Offen`, wenn zwei
    Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): mit `ja` ist es
    `keineSchrankeAbs5`, mit `nein` nie. Der Beweis folgt aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem pruefePrivatkopie_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton pruefePrivatkopie ∧
      Grundlagen.WertungSchnittstelle.Exakt pruefePrivatkopie := by
  obtain ⟨hm, he⟩ := abs5Wirksam_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Privatkopie.abs5Offen abs5Wirksam
    (fun _ => .keineSchrankeAbs5)
    (fun k => if gesperrt40d40h k then .keineSchranke40d40h
      else if grundschranke k then
        (if abs8Einwilligung k then .nurMitEinwilligungAbs8
         else if k.werksorte == .datenbankNichtElektronisch then .zulaessigDatenbank40h
         else if abs1 k then .zulaessigAbs1 else .zulaessigAbs4)
      else .keineSchrankeImModell)
    (fun k => by unfold pruefePrivatkopie; cases abs5Wirksam k <;> rfl) hm he
    (fun _ _ _ => rfl) (by rintro k _ ⟨w, rfl, _⟩; rfl)
    (fun _ => by simp) (fun k => by repeat' split
                                    all_goals simp)
    (fun k _ => by repeat' split
                   all_goals simp)

/-- **Satz (Monotonie, `pruefePrivatkopie`):** Aus `pruefePrivatkopie_monoton_exakt`. -/
theorem pruefePrivatkopie_monoton : Grundlagen.WertungSchnittstelle.Monoton pruefePrivatkopie :=
  pruefePrivatkopie_monoton_exakt.1

/-- **Satz (Exaktheit, `pruefePrivatkopie`):** Aus `pruefePrivatkopie_monoton_exakt`. -/
theorem pruefePrivatkopie_exakt : Grundlagen.WertungSchnittstelle.Exakt pruefePrivatkopie :=
  pruefePrivatkopie_monoton_exakt.2

/-- **Satz (Vollständigkeit, `pruefePrivatkopie`, Schnittstelle):** Ist die Wertung entschieden, ist das Ergebnis nie `abs5Offen`. -/
theorem pruefePrivatkopie_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig pruefePrivatkopie :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro k _ hk ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw hk])
    pruefePrivatkopie_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Kopie` (`pruefePrivatkopie_vollstaendig`). -/
example :
    let k : Kopie := { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden k ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (pruefePrivatkopie k) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } : Kopie) := by
    intro h; cases h
  exact ⟨h, pruefePrivatkopie_vollstaendig _ h⟩

/-! ## Sicht ohne Grund: Greift die Schranke? (Paket F1, Issue #601 Teil, Bericht A1) -/

/-- Hilfsdefinition: Eine Grundschranke (Abs 1, Abs 4 oder § 40h Abs 1 Satz 2) trägt die Kopie, und Abs 8 verlangt keine Einwilligung. Eine Tatsache der Kopie, unabhängig von
    der Wertung der Vorlage. -/
def schrankeOhneAbs5 (k : Kopie) : Bool := grundschranke k && !abs8Einwilligung k

/-- **Sicht `…W` neben `pruefePrivatkopie` (Paket F1):** Trägt eine Schranke die Kopie ohne Einwilligung, das heißt `zulaessigAbs1` oder
    `zulaessigAbs4`? `ja` ist es dort, `nein` bei `keineSchrankeAbs5`, `nurMitEinwilligungAbs8` und `keineSchrankeImModell` (die
    Schranke trägt die Kopie nicht oder nur mit Einwilligung), `offen` nur, wenn die Antwort wirklich an der Wertung der Vorlage hängt.
    Wo `pruefePrivatkopie` bei offener Wertung `abs5Offen` sagt, weil sich nur der Grund unterscheidet (`keineSchrankeAbs5` gegen
    `keineSchrankeImModell`, oder `nurMitEinwilligungAbs8`), sagt `schrankeW` `nein`. Ändert kein bestehendes Ergebnis; Kleene-`und`
    aus der festen Tatsache und der Verneinung des Ausschlusses nach Abs 5 Satz 1 (`abs5AusschlussW`). -/
def schrankeW (k : Kopie) : Wertung :=
  Wertung.und (Wertung.ofBool (schrankeOhneAbs5 k)) (Wertung.nicht (abs5AusschlussW k))

/-- **Satz (Sicht und Ergebnis):** `schrankeW` ist `ja` genau dann, wenn `pruefePrivatkopie` `zulaessigAbs1`, `zulaessigAbs4` oder
    `zulaessigDatenbank40h` sagt. -/
theorem schrankeW_ja_gdw (k : Kopie) :
    schrankeW k = .ja ↔ pruefePrivatkopie k = .zulaessigAbs1 ∨ pruefePrivatkopie k = .zulaessigAbs4 ∨
      pruefePrivatkopie k = .zulaessigDatenbank40h := by
  unfold schrankeW schrankeOhneAbs5 pruefePrivatkopie abs5Wirksam grundschranke gesperrt40d40h
  cases abs5AusschlussW k <;> cases hs : k.werksorte <;> cases h1 : abs1 k <;> cases h4 : abs4 k <;>
    cases hd : datenbankPrivatkopie k <;> cases h8 : abs8Einwilligung k <;>
    simp (config := { decide := true })

/-- **Satz (die Sicht ist nie gröber als das Ergebnis):** Ist `schrankeW` offen, ist `pruefePrivatkopie` `abs5Offen`. Wo
    `pruefePrivatkopie` entschieden ist, ist also auch die Sicht entschieden (nach `schrankeW_ja_gdw`). -/
theorem schrankeW_offen_dann_abs5Offen (k : Kopie) (h : schrankeW k = .offen) : pruefePrivatkopie k = .abs5Offen := by
  revert h
  unfold schrankeW schrankeOhneAbs5 pruefePrivatkopie abs5Wirksam grundschranke gesperrt40d40h
  cases abs5AusschlussW k <;> cases hs : k.werksorte <;> cases h1 : abs1 k <;> cases h4 : abs4 k <;>
    cases hd : datenbankPrivatkopie k <;> cases h8 : abs8Einwilligung k <;>
    simp (config := { decide := true })

/-- **Satz (Monotonie und Exaktheit, `schrankeW`, Schnittstelle):** Entscheidet man die Wertung der Vorlage, verfeinert sich die Sicht,
    und sie ist genau dann offen, wenn zwei Verfeinerungen verschieden ausgehen. Aus `Monoton.ofBool_und_fest`, `Exakt.ofBool_und_fest`
    und der Verneinung des Ausschlusses nach Abs 5 Satz 1. -/
theorem schrankeW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton schrankeW ∧ Grundlagen.WertungSchnittstelle.Exakt schrankeW := by
  obtain ⟨hm, he⟩ := abs5_monoton_exakt
  have hb : ∀ k k' : Kopie, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k' →
      schrankeOhneAbs5 k' = schrankeOhneAbs5 k := by
    rintro k _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest schrankeOhneAbs5 hb
      (Grundlagen.WertungSchnittstelle.Monoton.nicht hm),
    Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest schrankeOhneAbs5 hb
      (Grundlagen.WertungSchnittstelle.Exakt.nicht he)⟩

/-- **Satz (Monotonie, `schrankeW`):** Aus `schrankeW_monoton_exakt`. -/
theorem schrankeW_monoton : Grundlagen.WertungSchnittstelle.Monoton schrankeW := schrankeW_monoton_exakt.1

/-- **Satz (Exaktheit, `schrankeW`):** Aus `schrankeW_monoton_exakt`. -/
theorem schrankeW_exakt : Grundlagen.WertungSchnittstelle.Exakt schrankeW := schrankeW_monoton_exakt.2

/-- **Beispiel (Sicht `schrankeW`, jeder Ausgang):** Digital und privat mit entschiedener Vorlage `nein`: die Schranke trägt (`ja`). Ist die
    Vorlage offen und sonst alles wie dort, ist die Sicht `offen`. Bei kommerzieller Kopie ist `pruefePrivatkopie` bei offener Vorlage
    `abs5Offen`, die Sicht aber `nein`: In beiden Verfeinerungen trägt keine Schranke (nur der Grund unterscheidet sich). Ebenso `nein` bei
    entschiedener Vorlage `ja` und bei der Einwilligungspflicht nach Abs 8. -/
theorem schrankeW_beispiele :
    schrankeW { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .ja ∧
    schrankeW { traeger := .papier, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .ja ∧
    schrankeW { traeger := .andere, gebrauch := .privat } = .offen ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, kommerziell := true } = .abs5Offen ∧
    schrankeW { traeger := .andere, gebrauch := .privat, kommerziell := true } = .nein ∧
    schrankeW { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .ja } = .nein ∧
    schrankeW { traeger := .andere, gebrauch := .privat, zumZugaenglichmachen := true } = .nein ∧
    schrankeW { traeger := .andere, gebrauch := .privat, ganzesBuchZeitschriftNoten := true,
                vorlageOffensichtlichRechtswidrig := .nein } = .nein := by
  decide

/-- **Beispiel (offene Wertung, AP 209c):** Bei der Voreinstellung (Vorlage offen) ist die Privatkopie weder zulässig noch
    ausgeschlossen (`abs5Offen`), auf Papier wie digital. Mit `ja` greift Abs 5 Satz 1, mit `nein` entscheiden Abs 1, 4 und 8. Steht das
    Zugänglichmachen fest, bleibt es bei `keineSchrankeAbs5`, auch bei offener Vorlage. Hängt es nicht an Abs 5 (kommerziell, juristische
    Person), ist das Ergebnis dennoch `abs5Offen`: erst Abs 5, dann Abs 1 und 4. -/
theorem privatkopie_offen_beispiele :
    ({ traeger := .andere, gebrauch := .privat } : Kopie).vorlageOffensichtlichRechtswidrig = .offen ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat } = .abs5Offen ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .beruflichEigen } = .abs5Offen ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .ja } = .keineSchrankeAbs5 ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs4 ∧
    pruefePrivatkopie { traeger := .papier, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs1 ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, zumZugaenglichmachen := true } = .keineSchrankeAbs5 ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, kommerziell := true } = .abs5Offen ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, kommerziell := true,
                        vorlageOffensichtlichRechtswidrig := .nein } = .keineSchrankeImModell ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, ganzesBuchZeitschriftNoten := true,
                        vorlageOffensichtlichRechtswidrig := .nein } = .nurMitEinwilligungAbs8 := by
  decide

/-- **Bibliothek:** Liegen die Voraussetzungen des Abs 7 vor, braucht das ganze Buch keine Einwilligung (Abs 8 Z 1). -/
theorem ganzes_buch_unter_abs7 :
    abs8EinwilligungMitAbs7 { seiteAufPapier with ganzesBuchZeitschriftNoten := true } true = false ∧
    abs8EinwilligungMitAbs7 { seiteAufPapier with ganzesBuchZeitschriftNoten := true } false = true ∧
    abs8EinwilligungMitAbs7 seiteAufPapier false = false ∧
    abs8EinwilligungMitAbs7 { seiteAufPapier with baukunstNachbau := true } true = true := by decide

end AustrianLawLean.UrhG.Nutzung

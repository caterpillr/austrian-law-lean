import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Freie Werknutzung: Privatkopie, Schulgebrauch, Zitat und Parodie (§§ 42, 42f UrhG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UrhG § 42 (`NOR40241392`), § 42f
(`NOR40241393`).

Zitate:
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
* **RS0142726:** Die freie Werknutzung nach § 42 Abs 4 iVm Abs 1 UrhG „umfasst auch das Abspeichern
  urheberrechtlich geschützter Inhalte in einer Cloud“ (einzelne Vervielfältigungsstücke von
  natürlichen Personen zum privaten Gebrauch, nicht gewerblich). Das Modell macht keinen Unterschied
  nach der Speichertechnik; die Cloud ist ein „anderer Träger“.
* **RS0131705:** „Ein nach § 42f UrhG zulässiges Bildzitat muss erkennbar der Auseinandersetzung mit
  dem übernommenen Werk dienen, etwa als Beleg oder Hilfsmittel der eigenen Darstellung. Es muss eine
  innere Verbindung zwischen dem eigenen und dem fremden Werk hergestellt werden.“ Im Modell ist das
  der Parameter `zitatzweck`; eine bloße Illustration erfüllt ihn nicht (RS0124069: das Bild
  „nicht nur dazu diente, die Berichterstattung zu illustrieren“).
* **RS0076725** (Sprachwerke, Zitat): „Das Zitat darf kein Ersatz und keine Konkurrenz der
  unmittelbaren Verwertung des benutzten fremden Werkes sein.“ Das ist ein Gesichtspunkt für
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

* Abs 2 und 3 des § 42 (Forschung, Tagesereignisse), Abs 7 (Einrichtungen des Kulturerbes), die
  Speichermedienvergütung (§ 42b), die Rechtmäßigkeit des erworbenen Werkstücks (vgl. RS0109510:
  „Das Gesetz setzt als selbstverständlich voraus, dass die Vervielfältigung mittels eines
  rechtmäßig erworbenen Werkstückes geschieht“), freie Werknutzungen im Unterricht außerhalb des
  Vervielfältigens (§ 42g), Computerprogramme (§ 40d), Lichtbilder (§ 74 Abs 7 verweist auf § 42 und
  § 42f).
* Die Regelbeispiele des § 42f Abs 1 Z 1 bis 5 und die Erläuterungsgrenze für Werke der bildenden
  Künste (§ 42f Abs 1 Z 1), die Karikatur, Parodie und das Pastiche in der Sache (§ 42f Abs 2; im
  Modell nur die Plattformfrage), Quellenangabe (§ 57), Wirkungen auf das Urheberpersönlichkeitsrecht.
* Nicht von der Schranke gedeckt ist nicht verboten: Die Ergebnistypen sagen nur, ob die
  jeweilige Bestimmung greift. Ob eine Nutzung sonst erlaubt ist (Einwilligung, Lizenz, andere
  Schranken), regelt das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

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
  /-- Weder Abs 1 noch Abs 4 treffen zu (zum Beispiel juristische Person auf Datenträger, kommerziell,
      mehr als einzelne Stücke). -/
  | keineSchrankeImModell
  /-- Ob die Vorlage „offensichtlich rechtswidrig“ ist (Abs 5 Satz 1), ist nicht entschieden: Mit `ja` greift Abs 5 Satz 1
      (`keineSchrankeAbs5`), mit `nein` entscheiden Abs 1, 4 und 8. Weder „zulässig“ noch „unzulässig“. Bewusst grob: Auch wo ohne Abs 5 ohnehin keine
      Schranke greift (kommerziell, juristische Person), bleibt es bei `abs5Offen`, weil sich der Grund unterscheidet (`keineSchrankeAbs5` gegen
      `keineSchrankeImModell`). -/
  | abs5Offen
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Jedermann, einzelne Stücke, Papier, eigener Gebrauch. -/
def abs1 (k : Kopie) : Bool :=
  k.traeger == .papier && k.einzelne

/-- § 42 Abs 4: natürliche Person, einzelne Stücke, andere Träger, privater Gebrauch, nicht
    kommerziell. -/
def abs4 (k : Kopie) : Bool :=
  k.natuerlichePerson && k.einzelne && k.traeger == .andere && k.gebrauch == .privat &&
    !k.kommerziell

/-- § 42 Abs 5 Satz 1: Zugänglichmachen (Tatsache) oder offensichtlich rechtswidrige Vorlage (Wertung), Kleene-`oder`. Steht das
    Zugänglichmachen fest, ist das Ergebnis `ja`, auch bei offener Wertung. -/
def abs5AusschlussW (k : Kopie) : Wertung :=
  Wertung.oder (Wertung.ofBool k.zumZugaenglichmachen) k.vorlageOffensichtlichRechtswidrig

/-- § 42 Abs 8: nur mit Einwilligung (ganzes Buch ohne die drei Ausnahmen; Nachbau von Baukunst).
    Die Ausnahme „Abs 7“ (Kulturerbe) ist nicht modelliert. -/
def abs8Einwilligung (k : Kopie) : Bool :=
  (k.ganzesBuchZeitschriftNoten && !k.abschreiben && !k.nichtErschienenOderVergriffen) ||
    k.baukunstNachbau

/-- Prüfung der Privatkopie nach § 42 Abs 1, 4, 5 und 8 (ohne Abs 2, 3, 6, 7). Zuerst Abs 5 Satz 1: `ja` schließt aus, bei `offen`
    ist das Ergebnis `abs5Offen` (nie „zulässig“), bei `nein` entscheiden Abs 1, 4 und 8. -/
def pruefePrivatkopie (k : Kopie) : Privatkopie :=
  match abs5AusschlussW k with
  | .ja => .keineSchrankeAbs5
  | .offen => .abs5Offen
  | .nein =>
    if abs1 k || abs4 k then
      (if abs8Einwilligung k then .nurMitEinwilligungAbs8
       else if abs1 k then .zulaessigAbs1 else .zulaessigAbs4)
    else .keineSchrankeImModell

/-- Eine offensichtlich rechtswidrige Vorlage schließt Abs 1 und Abs 4 immer aus. -/
theorem rechtswidrige_vorlage_keine_privatkopie (k : Kopie)
    (h : k.vorlageOffensichtlichRechtswidrig = .ja) :
    pruefePrivatkopie k = .keineSchrankeAbs5 := by
  simp [pruefePrivatkopie, abs5AusschlussW, h]
  cases k.zumZugaenglichmachen <;> simp [Wertung.oder, Wertung.ofBool]

/-- Dasselbe gilt für Kopien, die das Werk öffentlich zugänglich machen sollen, **auch wenn die Vorlage offen ist**
    (feststehend schlägt offen). -/
theorem zugaenglichmachen_keine_privatkopie (k : Kopie)
    (h : k.zumZugaenglichmachen = true) :
    pruefePrivatkopie k = .keineSchrankeAbs5 := by
  simp [pruefePrivatkopie, abs5AusschlussW, h, Wertung.oder, Wertung.ofBool]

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
  unfold pruefePrivatkopie
  simp only [h4, Bool.or_false]
  by_cases a1 : abs1 k = true <;> by_cases a8 : abs8Einwilligung k = true <;>
    cases abs5AusschlussW k <;> simp [a1, a8]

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
  deriving DecidableEq, Repr

/-- Ergebnis von § 42 Abs 6. -/
inductive Schulgebrauch where
  | zulaessigAbs6
  | keineBildungseinrichtungOderZweck
  | schulgebrauchswerkAusgenommen
  | mehrAlsErforderlich
  | umfangNichtGerechtfertigt
  | nurNichtKommerziellAufAnderenTraegern
  deriving DecidableEq, Repr

/-- § 42 Abs 6 UrhG in der Reihenfolge der Sätze: Einrichtung und Zweck, Ausnahme für
    Schulgebrauchswerke (Satz 3), Anzahl und Umfang (Satz 1), nicht kommerziell auf anderen Trägern
    (Satz 2). -/
def pruefeSchulgebrauch (s : Schulkopie) : Schulgebrauch :=
  if !(s.bildungseinrichtung && s.zweckUnterricht) then .keineBildungseinrichtungOderZweck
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
  split at hk <;> simp_all

/-- 25 Kopien eines Aufsatzes für eine Klasse mit 25 Schülern. -/
def klassensatz : Schulkopie :=
  { bildungseinrichtung := true, zweckUnterricht := true, anzahl := 25, erforderlicheAnzahl := 25,
    umfangGerechtfertigt := true, traeger := .papier }

/-- Nicht-Leerheit von Abs 6: alle Ausgänge kommen vor. -/
example :
    pruefeSchulgebrauch klassensatz = .zulaessigAbs6 ∧
    pruefeSchulgebrauch { klassensatz with bildungseinrichtung := false }
      = .keineBildungseinrichtungOderZweck ∧
    pruefeSchulgebrauch { klassensatz with fuerSchulgebrauchBestimmt := true }
      = .schulgebrauchswerkAusgenommen ∧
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

/-- § 42f Abs 1 Satz 1 UrhG. -/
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
    allgemein zugänglich gemachtes Werk. -/
def alsErschienenGleichgehalten (erschienen mitZustimmungAllgemeinZugaenglich : Bool) : Bool :=
  erschienen || mitZustimmungAllgemeinZugaenglich

/-- § 42f Abs 2 UrhG: Karikatur, Parodie oder Pastiche über eine große Online-Plattform; das Werk
    muss veröffentlicht sein. -/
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
theorem pruefePrivatkopie_wie_bisher (k : Kopie) (h : k.vorlageOffensichtlichRechtswidrig ≠ .offen) :
    pruefePrivatkopie k =
      if k.zumZugaenglichmachen || decide (k.vorlageOffensichtlichRechtswidrig = .ja) then .keineSchrankeAbs5
      else if abs1 k || abs4 k then
        (if abs8Einwilligung k then .nurMitEinwilligungAbs8
         else if abs1 k then .zulaessigAbs1 else .zulaessigAbs4)
      else .keineSchrankeImModell := by
  unfold pruefePrivatkopie abs5AusschlussW
  cases hw : k.vorlageOffensichtlichRechtswidrig <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals cases hz : k.zumZugaenglichmachen <;> simp [Wertung.oder, Wertung.ofBool]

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

/-- **Satz (Monotonie und Exaktheit, `pruefePrivatkopie`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich das
    Ergebnis: `abs5Offen` darf sich entscheiden, Entschiedenes bleibt. Und das Ergebnis ist genau dann `abs5Offen`, wenn zwei
    Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): mit `ja` ist es
    `keineSchrankeAbs5`, mit `nein` nie. Der Beweis folgt aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem pruefePrivatkopie_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton pruefePrivatkopie ∧
      Grundlagen.WertungSchnittstelle.Exakt pruefePrivatkopie := by
  obtain ⟨hm, he⟩ := abs5_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Privatkopie.abs5Offen abs5AusschlussW
    (fun _ => .keineSchrankeAbs5)
    (fun k => if abs1 k || abs4 k then
        (if abs8Einwilligung k then .nurMitEinwilligungAbs8 else if abs1 k then .zulaessigAbs1 else .zulaessigAbs4)
      else .keineSchrankeImModell)
    (fun k => by unfold pruefePrivatkopie; cases abs5AusschlussW k <;> rfl) hm he
    (fun _ _ _ => rfl) (by rintro k _ ⟨w, rfl, _⟩; rfl)
    (fun _ => by simp) (fun k => by split <;> (try split) <;> (try split) <;> simp)
    (fun k _ => by split <;> (try split) <;> (try split) <;> simp)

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

end AustrianLawLean.UrhG.Nutzung

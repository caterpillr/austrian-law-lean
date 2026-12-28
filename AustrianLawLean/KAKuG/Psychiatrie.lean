import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KAKuG.Aufnahme
import AustrianLawLean.KAKuG.Krankengeschichte

/-!
# Psychiatrie im Spital (§§ 37 bis 38f KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 37 (`NOR12130391`), § 38 (`NOR12130392`), § 38a (`NOR40129959`), § 38b (`NOR12130394`), § 38c (`NOR12130395`), § 38d (`NOR40211932`), § 38e (`NOR40112687`), § 38f (`NOR12130398`).

* **Offen als Regel:** Psychiatrische Abteilungen sind grundsätzlich offen. Geschlossene Bereiche sind erlaubt, müssen erkennbar getrennt sein und brauchen eine Bewilligung.
* **Freiwillig da:** Wer nicht untergebracht ist, kann auf eigenen Wunsch gehen wie in jedem anderen Spital. Für Untergebrachte gilt das Unterbringungsgesetz (UbG).
* **Aufzeichnungen:** Das Spital führt elektronisch und tagesaktuell, wer untergebracht ist, wer fixiert oder im Zimmer festgehalten wird, wer das angeordnet hat und wer sich dabei verletzt hat. Volksanwaltschaft und internationale Prüfer dürfen das einsehen.
* **Leitung:** Ein Facharzt für Psychiatrie leitet die Abteilung, bei Kindern einer für Kinder- und Jugendpsychiatrie.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** Nach dem RIS gelten §§ 37, 38, 38b, 38c und 38f in dieser Fassung seit 22. März 1990, § 38a seit 30. Juli 2011, § 38d seit 16. Jänner 2019, § 38e seit 17. Dezember 2009. Frühere Zeiten sind nicht geprüft.

Wann jemand gegen seinen Willen untergebracht oder in seiner Bewegung beschränkt werden darf, steht in den Modulen unter `UbG/`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §37`, `§38` und `§38a` bis `§38f`, dazu Entscheidungstexte des OGH zu §§ 38a und 38d (keine Treffer).

* **OGH RS0127805 (7 Ob 15/12z, 7 Ob 146/16w):** Die Überstellung eines untergebrachten Kranken in eine andere psychiatrische Abteilung gehört zur Unterbringung. Das Gericht prüft sie, eine neue Bescheinigung nach § 8 UbG ist nicht nötig.
* **VfGH 7. 3. 2024, V 5/2022:** Ein Antrag gegen Teile der Anstaltsordnung eines Tiroler Spitals war unzulässig. Zu den Regeln für die Psychiatrie sagt der VfGH nichts.

## Zweifel

* **Vorläufige Unterbringung im Strafverfahren:** § 38a Abs 3 verweist auf § 429 Abs 4 StPO. Diesen Absatz gibt es heute nicht mehr, die vorläufige Unterbringung steht in §§ 431 und 432 StPO. Das Modell nimmt an, dass sie gemeint ist.
* **Geschlossener Bereich in einer Abteilung für Straftäter:** § 38a Abs 3 nennt dafür nur Sonderkrankenanstalten. § 432 Abs 1 StPO lässt auch ein Spital mit psychiatrischer Abteilung zu. Das Ergebnis ist `offen`.
* **Ausnahme des Landes bei der Leitung:** § 38e Abs 2 zählt die Kinder- und Jugendpsychiatrie nicht auf, Abs 1 schon. Das Modell folgt dem Wortlaut.
* **Unheilbar Kranke:** Abs 3 erlaubt ihre Aufnahme, um eine Verschlechterung zu verhindern oder zur nötigen Pflege. Für Untersuchung und Behandlung zur Besserung nennt er sie nicht, das Ergebnis ist `offen`.
* **Private Häuser:** §§ 37 bis 38f stehen im Abschnitt über öffentliche Spitäler. § 40 nennt sie für private nicht. Das Ergebnis ist dort `offen`, soweit nicht § 7 Abs 4 oder § 24 Abs 4 gilt.
* **Kinder- und Jugendpsychiater an einer allgemeinen Abteilung:** § 7 Abs 4 verlangt das „einschlägige“ Sonderfach. Die Liste der Fächer in § 38e Abs 1 nennt die Kinder- und Jugendpsychiatrie, meint aber zunächst Sonderkrankenanstalten. Das Ergebnis ist `offen`.
* **Geschlossener Bereich ohne Psychiatrie:** § 38a erlaubt ihn in Abteilungen und Sonderkrankenanstalten für Psychiatrie. Zu anderen Stationen sagt er nichts, das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p37/abs1: Zweck der Abteilungen, Beschreibung.
* @nicht-modelliert 10010285/p38c/abs1: Inhalt der Anstaltsordnung, Besonderheiten der Betreuung, allgemein gehalten.
* @nicht-modelliert 10010285/p38c/abs2/satz1: Anstaltsordnung sichert die Arbeit von Patientenanwälten und Gerichten, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p38c/abs2/satz2: Geeignete Räume für Verhandlungen und Patientenanwälte, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p38d/abs2/s1: Die Dokumentation muss Statistiken ermöglichen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 37 bis 38f KAKuG: Aufnahme in die Psychiatrie, geschlossene Bereiche, Aufzeichnungen, Einsicht, ärztliche Leitung, Verhältnis zum UbG, OGH RS0127805 | `psychiatrie_auf_wunsch_gehen`, `geschlossener_bereich`, `psychiatrie_aufzeichnungen`, `psychiatrie_leitung`

namespace AustrianLawLean.KAKuG.Psychiatrie

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Aufnahme und Entlassung (§§ 37, 38f) -/

/-- Zweck der Aufnahme nach § 37 Abs 2. -/
inductive Zweck where
  /-- Untersuchung, um den Gesundheitszustand festzustellen (Z 1). -/
  | untersuchung
  /-- Behandlung zur Heilung, Besserung oder Rehabilitation (Z 2). -/
  | behandlung
  /-- Behandlung, damit es nicht schlechter wird (Z 3). -/
  | verschlechterungVerhindern
  /-- Erforderliche Betreuung und besondere Pflege (Z 4). `nurImSpital`: Nur das Spital kann sie leisten. -/
  | pflege (nurImSpital : Wertung)
  deriving DecidableEq, Repr

/-- § 37 Abs 2 und 3: Darf eine psychisch kranke Person zu diesem Zweck in die Psychiatrie aufgenommen werden? `unheilbar`: Die Krankheit ist unheilbar. Für private Spitäler ist es `offen`.
    * @key 10010285/p37/abs2/satz1
    * @key 10010285/p37/abs2/z1
    * @key 10010285/p37/abs2/z2
    * @key 10010285/p37/abs2/z3
    * @key 10010285/p37/abs2/z4
    * @key 10010285/p37/abs3 -/
def aufnehmen (oeffentlich unheilbar : Bool) (z : Zweck) : Wertung :=
  if oeffentlich then (match z with
    | .untersuchung | .behandlung => if unheilbar then .offen else .ja
    | .verschlechterungVerhindern => .ja
    | .pflege nurImSpital => nurImSpital)
  else .offen

/-- **Aufnahme in die Psychiatrie:** Pflege allein genügt nur, wenn sie anderswo nicht möglich ist. Auch unheilbar Kranke dürfen aufgenommen werden, damit es nicht schlechter wird. -/
theorem psychiatrie_aufnahme :
    aufnehmen true false .untersuchung = .ja ∧ aufnehmen true false .behandlung = .ja ∧ aufnehmen true true .verschlechterungVerhindern = .ja ∧ aufnehmen true true (.pflege .ja) = .ja ∧ aufnehmen true false (.pflege .nein) = .nein ∧
    aufnehmen true true .untersuchung = .offen ∧ aufnehmen true true .behandlung = .offen ∧ aufnehmen false false .behandlung = .offen := by decide

/-- § 37 Abs 2 am Ende: Gehört auch die Abwehr einer Gefahr zum Zweck der Aufnahme? Das setzt voraus, dass die Aufnahme selbst zulässig ist. `noetig`: Die Abwehr ist nötig. `ernstlichUndErheblich`: Gefahr für Leben oder Gesundheit des Kranken oder anderer. `wegenDerKrankheit`: Sie hängt mit der psychischen Krankheit zusammen. Ob dafür Zwang erlaubt ist, sagt das UbG.
    * @key 10010285/p37/abs2/s1 -/
def gefahrAbwehren (oeffentlich unheilbar : Bool) (noetig ernstlichUndErheblich wegenDerKrankheit : Wertung) (z : Zweck) : Wertung :=
  if z ≠ .untersuchung ∧ und (aufnehmen oeffentlich unheilbar z) (und noetig (und ernstlichUndErheblich wegenDerKrankheit)) = .ja then .ja else .offen

/-- **Gefahr abwehren:** Das gehört zur Aufnahme zur Behandlung und Pflege, wenn die Abwehr nötig ist und die Gefahr ernstlich, erheblich und mit der Krankheit verbunden ist. Für die bloße Untersuchung sagt das Gesetz es nicht. -/
theorem psychiatrie_gefahr :
    gefahrAbwehren true false .ja .ja .ja .behandlung = .ja ∧ gefahrAbwehren true true .ja .ja .ja .verschlechterungVerhindern = .ja ∧ gefahrAbwehren true true .ja .ja .ja .behandlung = .offen ∧ gefahrAbwehren true false .ja .ja .ja .untersuchung = .offen ∧
    gefahrAbwehren true false .ja .ja .nein .behandlung = .offen ∧ gefahrAbwehren true false .ja .nein .ja .behandlung = .offen ∧ gefahrAbwehren true false .nein .ja .ja .behandlung = .offen ∧
    gefahrAbwehren true false .ja .ja .ja (.pflege .nein) = .offen ∧ gefahrAbwehren false false .ja .ja .ja .behandlung = .offen := by decide

/-- §§ 38f und 24 Abs 4: Darf ein Patient der Psychiatrie auf eigenen Wunsch vorzeitig gehen? `untergebracht`: nach dem UbG untergebracht, dann entscheidet das UbG und das Ergebnis ist hier `offen`. `eingewiesen`: von einer Behörde nach besonderen Vorschriften ins Spital eingewiesen. § 24 Abs 4 gilt auch für private Spitäler (§ 40 Abs 1 lit c).
    * @key 10010285/p38f/t1 -/
def aufWunschGehen (untergebracht eingewiesen : Bool) : Wertung :=
  if untergebracht then .offen else ofBool (Aufnahme.entlassung true true true eingewiesen == .vorzeitigMitNiederschrift)

/-- **Freiwillig in der Psychiatrie:** Wer weder untergebracht noch von einer Behörde eingewiesen ist, darf auf eigenen Wunsch gehen. -/
theorem psychiatrie_auf_wunsch_gehen :
    aufWunschGehen false false = .ja ∧ aufWunschGehen false true = .nein ∧ aufWunschGehen true false = .offen := by decide

/-! ## Offene und geschlossene Bereiche (§§ 38, 38a, 38b) -/

/-- §§ 38, 38a Abs 1 und 2: Darf das Spital einen geschlossenen Bereich führen? `fuerPsychiatrie`: Er liegt in einer Abteilung oder Sonderkrankenanstalt für Psychiatrie. `unterscheidbar`: Er ist von den übrigen Bereichen unterscheidbar. `bewilligt`: Das Land hat ihn bewilligt. Er gilt immer als wesentliche Veränderung nach § 4 Abs 1.
    * @key 10010285/p38/t1
    * @key 10010285/p38a/abs1/satz1
    * @key 10010285/p38a/abs1/satz2
    * @key 10010285/p38a/abs2 -/
def geschlossenErlaubt (oeffentlich fuerPsychiatrie : Bool) (unterscheidbar : Wertung) (bewilligt : Bool) : Wertung :=
  if oeffentlich && fuerPsychiatrie then und unterscheidbar (ofBool bewilligt) else .offen

/-- **Geschlossener Bereich:** in der Psychiatrie öffentlicher Spitäler erlaubt, wenn er erkennbar getrennt und bewilligt ist. -/
theorem geschlossener_bereich :
    geschlossenErlaubt true true .ja true = .ja ∧ geschlossenErlaubt true true .ja false = .nein ∧ geschlossenErlaubt true true .nein true = .nein ∧ geschlossenErlaubt true false .ja true = .offen ∧ geschlossenErlaubt false true .ja true = .offen := by decide

/-- Wer im geschlossenen Bereich angehalten werden soll. -/
inductive Person where
  /-- Psychisch Kranker, für den das UbG gilt. -/
  | nachUbG
  /-- Angehalten wegen einer Straftat: Unterbringung nach § 21 Abs 1 StGB, vorläufige Unterbringung oder Überstellung aus der Haft nach §§ 71 Abs 3 und 167a StVG. -/
  | strafrechtlich
  /-- Jemand anderer, etwa freiwillig aufgenommen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 38a Abs 3: Ist der geschlossene Bereich für diese Person bestimmt? `sonderkrankenanstalt`: Sonderkrankenanstalt für Psychiatrie, sonst Abteilung in einem anderen Spital. Für private Spitäler ist es `offen`.
    * @key 10010285/p38a/abs3/satz1
    * @key 10010285/p38a/abs3/satz2 -/
def bereichBestimmtFuer (oeffentlich sonderkrankenanstalt : Bool) (p : Person) : Wertung :=
  if oeffentlich && (p = .nachUbG || p = .strafrechtlich && sonderkrankenanstalt) then .ja else .offen

/-- **Wer in den geschlossenen Bereich kommt:** Kranke, für die das UbG gilt. In Sonderkrankenanstalten auch Menschen, die wegen einer Straftat angehalten werden. -/
theorem geschlossener_bereich_fuer :
    bereichBestimmtFuer true false .nachUbG = .ja ∧ bereichBestimmtFuer true true .nachUbG = .ja ∧ bereichBestimmtFuer true true .strafrechtlich = .ja ∧ bereichBestimmtFuer true false .strafrechtlich = .offen ∧ bereichBestimmtFuer true true .andere = .offen ∧ bereichBestimmtFuer false true .nachUbG = .offen := by decide

/-- § 38b: Darf die Bewegungsfreiheit eines Kranken auch außerhalb des geschlossenen Bereichs beschränkt werden? `nachUbG`: Die Beschränkung selbst ist nach dem UbG zulässig. `andereFrei`: Andere Kranke werden dadurch in ihrer Bewegungsfreiheit nicht beeinträchtigt. Welche organisatorischen Maßnahmen geeignet sind, fragt das Modell nicht ab. Für private Spitäler ist es `offen`.
    * @key 10010285/p38b/t1/satz1
    * @key 10010285/p38b/t1/satz2 -/
def imOffenenBereichBeschraenken (oeffentlich : Bool) (nachUbG andereFrei : Wertung) : Wertung := if oeffentlich then und nachUbG andereFrei else .offen

/-- **Beschränkung im offenen Bereich:** Sie muss nach dem UbG erlaubt sein und darf andere Kranke nicht treffen. -/
theorem beschraenkung_im_offenen_bereich :
    imOffenenBereichBeschraenken true .ja .ja = .ja ∧ imOffenenBereichBeschraenken true .ja .nein = .nein ∧ imOffenenBereichBeschraenken true .nein .ja = .nein ∧ imOffenenBereichBeschraenken false .ja .ja = .offen := by decide

/-! ## Aufzeichnungen und Einsicht (§ 38d) -/

/-- Was tagesaktuell in der elektronischen Dokumentation stehen muss. -/
inductive Angabe where
  | name
  /-- Festhalten in einem Raum oder innerhalb eines Raumes, etwa eine Fixierung (§ 33 Abs 3 UbG). -/
  | weitergehendeBeschraenkung
  /-- Beginn und Ende der Unterbringung und der weitergehenden Beschränkung. -/
  | beginnUndEnde
  | anordnenderArzt
  /-- Verletzungen des Kranken oder des Personals im Zusammenhang mit der weitergehenden Beschränkung. -/
  | verletzung
  deriving DecidableEq, Repr

/-- § 38d Abs 2: Welche Angaben muss die Dokumentation eines öffentlichen Spitals zu einer untergebrachten Person enthalten? `none`: privates Spital, § 40 nennt § 38d nicht. `beschraenkt`: Es gab eine weitergehende Beschränkung. `verletzt`: Dabei hat sich der Kranke oder jemand vom Personal verletzt.
    * @key 10010285/p38d/abs2/satz1
    * @key 10010285/p38d/abs2/z1
    * @key 10010285/p38d/abs2/z2
    * @key 10010285/p38d/abs2/z3
    * @key 10010285/p38d/abs2/z4
    * @key 10010285/p38d/abs2/z5 -/
def angaben (oeffentlich beschraenkt verletzt : Bool) : Option (List Angabe) :=
  if oeffentlich then some ([.name, .beginnUndEnde, .anordnenderArzt] ++ (if beschraenkt then .weitergehendeBeschraenkung :: (if verletzt then [.verletzung] else []) else []))
  else none

/-- **Dokumentation in der Psychiatrie:** Name, Beginn und Ende und der anordnende Arzt stehen immer darin. Fixierungen und Verletzungen dabei kommen dazu. -/
theorem psychiatrie_aufzeichnungen :
    angaben true false false = some [.name, .beginnUndEnde, .anordnenderArzt] ∧ angaben true true false = some [.name, .beginnUndEnde, .anordnenderArzt, .weitergehendeBeschraenkung] ∧
    angaben true true true = some [.name, .beginnUndEnde, .anordnenderArzt, .weitergehendeBeschraenkung, .verletzung] ∧ angaben true false true = angaben true false false ∧ angaben false true true = none := by decide

/-- § 38d Abs 1: Genügt es, wenn das Spital die Aufzeichnungen nach dem UbG so viele Jahre aufhebt? § 10 gilt sinngemäß, gerechnet ist die Regel für die Krankengeschichte. Für Röntgenbilder, Videos und Ähnliches kann das Land auf mindestens zehn Jahre verkürzen (`Krankengeschichte.fristZulaessig`). Für private Spitäler ist es `offen`, für ihre Krankengeschichten gilt § 10 selbst.
    * @key 10010285/p38d/abs1 -/
def ubgAufzeichnungenLangeGenug (oeffentlich : Bool) (jahre : Nat) : Wertung := if oeffentlich then ofBool (Krankengeschichte.fristZulaessig .krankengeschichte jahre) else .offen

/-- **Aufzeichnungen über die Unterbringung:** Im öffentlichen Spital sind sie mindestens 30 Jahre aufzuheben, wie die Krankengeschichte. -/
theorem ubg_aufzeichnungen_dreissig_jahre : ubgAufzeichnungenLangeGenug true 30 = .ja ∧ ubgAufzeichnungenLangeGenug true 29 = .nein ∧ ubgAufzeichnungenLangeGenug false 30 = .offen := by decide

/-- Wer in die Dokumentation schauen will. -/
inductive Pruefer where
  /-- Volksanwaltschaft und Mitglieder ihrer Kommissionen. -/
  | volksanwaltschaft
  /-- Internationale Besuchsmechanismen: CPT (Europarat) und CAT (Vereinte Nationen). -/
  | international
  | andere
  deriving DecidableEq, Repr

/-- § 38d Abs 3: Darf diese Stelle in die elektronische Dokumentation einsehen? Für andere sagt Abs 3 nichts, etwa für Patienten und ihre Vertreter gilt § 39 UbG. Für private Spitäler ist es `offen`.
    * @key 10010285/p38d/abs3 -/
def einsehen (oeffentlich : Bool) (p : Pruefer) : Wertung := if oeffentlich && p != .andere then .ja else .offen

/-- **Kontrolle von außen:** Volksanwaltschaft und internationale Prüfer dürfen die Dokumentation öffentlicher Spitäler einsehen. -/
theorem psychiatrie_einsicht :
    einsehen true .volksanwaltschaft = .ja ∧ einsehen true .international = .ja ∧ einsehen true .andere = .offen ∧ einsehen false .volksanwaltschaft = .offen := by decide

/-! ## Ärztliche Leitung (§ 38e) -/

/-- Fach des leitenden Arztes. -/
inductive Fach where
  /-- Psychiatrie, Psychiatrie und Neurologie oder Neurologie und Psychiatrie. -/
  | psychiatrie
  | kinderUndJugendpsychiatrie
  | anderes
  deriving DecidableEq, Repr

/-- Was geleitet wird. -/
inductive Einheit where
  /-- Psychiatrische Einheit für die Behandlung von Kindern. -/
  | fuerKinder
  /-- Psychiatrische Abteilung. -/
  | abteilung
  /-- Sonderkrankenanstalt für Psychiatrie. `beschraenkt`: Dort gibt es einen geschlossenen Bereich oder sonst Beschränkungen der Bewegungsfreiheit. `ausnahme`: Das Landesgesetz sieht von der Regel ab und das Haus ist in Abteilungen gegliedert, angegeben ist dann das Fach des Leiters der betroffenen Abteilung. -/
  | sonderkrankenanstalt (beschraenkt : Bool) (ausnahme : Option Fach)
  deriving DecidableEq, Repr

/-- § 38e mit § 7 Abs 4: Darf ein Arzt dieses Fachs die Einheit leiten? Für Sonderkrankenanstalten ohne Beschränkungen sagt § 38e nichts. Für private Spitäler gilt nur § 7 Abs 4, also die Regel für Abteilungen.
    * @key 10010285/p38e/abs1
    * @key 10010285/p38e/abs2/satz1
    * @key 10010285/p38e/abs2/satz2 -/
def leiten (oeffentlich : Bool) (f : Fach) : Einheit → Wertung
  | .fuerKinder => if oeffentlich then ofBool (f == .kinderUndJugendpsychiatrie) else .offen
  | .abteilung => match f with
    | .psychiatrie => .ja
    | .kinderUndJugendpsychiatrie => .offen
    | .anderes => .nein
  | .sonderkrankenanstalt beschraenkt ausnahme => if oeffentlich && beschraenkt then ofBool (f != .anderes || ausnahme == some .psychiatrie) else .offen

/-- **Leitung der Psychiatrie:** eine Abteilung leitet ein Facharzt für Psychiatrie, eine Einheit für Kinder einer für Kinder- und Jugendpsychiatrie. Das Land kann bei Sonderkrankenanstalten genügen lassen, dass ein Psychiater die betroffene Abteilung leitet. -/
theorem psychiatrie_leitung :
    leiten true .kinderUndJugendpsychiatrie .fuerKinder = .ja ∧ leiten true .psychiatrie .fuerKinder = .nein ∧ leiten true .psychiatrie .abteilung = .ja ∧ leiten true .anderes .abteilung = .nein ∧
    leiten true .psychiatrie (.sonderkrankenanstalt true none) = .ja ∧ leiten true .kinderUndJugendpsychiatrie (.sonderkrankenanstalt true none) = .ja ∧ leiten true .anderes (.sonderkrankenanstalt true none) = .nein ∧
    leiten true .anderes (.sonderkrankenanstalt true (some .psychiatrie)) = .ja ∧ leiten true .anderes (.sonderkrankenanstalt true (some .kinderUndJugendpsychiatrie)) = .nein ∧ leiten true .psychiatrie (.sonderkrankenanstalt false none) = .offen ∧
    leiten true .kinderUndJugendpsychiatrie .abteilung = .offen ∧ leiten false .psychiatrie .abteilung = .ja ∧ leiten false .kinderUndJugendpsychiatrie .fuerKinder = .offen ∧ leiten false .psychiatrie (.sonderkrankenanstalt true none) = .offen := by decide

end AustrianLawLean.KAKuG.Psychiatrie

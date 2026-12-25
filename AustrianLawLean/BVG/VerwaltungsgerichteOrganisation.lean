import AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Organisation der Verwaltungsgerichte: Spruchkörper, Geschäftsverteilung, nichtrichterliche Bedienstete und Gesetzgebungszuständigkeit (Art 135, 135a und 136 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 135 (`NOR40139697`), Art. 135a (`NOR40139718`), Art. 136 (`NOR40211958`).

Das Modul erfasst, was an Art 135, 135a und 136 B-VG eine Rechenregel hat: wer entscheidet (Einzelrichter oder Senat, Zustimmung der Länder), wer die Senate und die Geschäftsverteilung bestimmt (Vollversammlung oder Ausschuss mit Präsident, Vizepräsident und gesetzlicher Zahl), die Verteilung im Voraus, die Voraussetzungen für die Abnahme einer Sache, die Übertragung von Geschäften an nichtrichterliche Bedienstete samt Vorbehalt und Weisungsbindung (Art 135a) und die Gesetzgebungszuständigkeit für Organisation und Verfahren (Art 136). Die Gerichte (`VerwaltungsgerichteRechtsschutz.Gericht`) und der Rechtsschutz (Beschwerde, Revision, Fristsetzung) stehen in `VerwaltungsgerichteRechtsschutz`. Das Verfahren selbst regeln das VwGVG und das VwGG (`VwGVG.Beschwerde`, `VwGG.Eingabengebuehr`). Art 130 (Zuständigkeit der Verwaltungsgerichte), Art 89 (Verweis in Art 135 Abs 4) und Art 20 Abs 1 (Verweis in Art 135a Abs 3) liegen außerhalb dieses Pakets und werden nur im Text genannt.

Zitate:
* **Art. 135 B-VG:**
  * Art 135 Abs 1 Satz 1: „Die Verwaltungsgerichte erkennen durch Einzelrichter.“
  * Art 135 Abs 1 Satz 2: „Im Gesetz über das Verfahren der Verwaltungsgerichte oder in Bundes- oder Landesgesetzen kann vorgesehen werden, dass die Verwaltungsgerichte durch Senate entscheiden.“
  * Art 135 Abs 1 Satz 3: „Die Größe der Senate wird durch das Gesetz über die Organisation des Verwaltungsgerichtes festgelegt.“
  * Art 135 Abs 1 Satz 4: „Die Senate sind von der Vollversammlung oder einem aus ihrer Mitte zu wählenden Ausschuss, der aus dem Präsidenten, dem Vizepräsidenten und einer gesetzlich zu bestimmenden Zahl von sonstigen Mitgliedern des Verwaltungsgerichtes zu bestehen hat, aus den Mitgliedern des Verwaltungsgerichtes und, soweit in Bundes- oder Landesgesetzen die Mitwirkung von fachkundigen Laienrichtern an der Rechtsprechung vorgesehen ist, aus einer in diesen zu bestimmenden Anzahl von fachkundigen Laienrichtern zu bilden.“
  * Art 135 Abs 1 Satz 5: „Insoweit ein Bundesgesetz vorsieht, dass ein Verwaltungsgericht des Landes in Senaten zu entscheiden hat oder dass fachkundige Laienrichter an der Rechtsprechung mitwirken, muss hiezu die Zustimmung der beteiligten Länder eingeholt werden.“
  * Art 135 Abs 1 Satz 6: „Der Verwaltungsgerichtshof erkennt durch Senate, die von der Vollversammlung oder einem aus ihrer Mitte zu wählenden Ausschuss, der aus dem Präsidenten, dem Vizepräsidenten und einer gesetzlich zu bestimmenden Zahl von sonstigen Mitgliedern des Verwaltungsgerichtshofes zu bestehen hat, aus den Mitgliedern des Verwaltungsgerichtshofes zu bilden sind.“
  * Art 135 Abs 2 Satz 1: „Die vom Verwaltungsgericht zu besorgenden Geschäfte sind durch die Vollversammlung oder einen aus ihrer Mitte zu wählenden Ausschuss, der aus dem Präsidenten, dem Vizepräsidenten und einer gesetzlich zu bestimmenden Zahl von sonstigen Mitgliedern des Verwaltungsgerichtes zu bestehen hat, auf die Einzelrichter und die Senate für die gesetzlich bestimmte Zeit im Voraus zu verteilen.“
  * Art 135 Abs 2 Satz 2: „Die vom Verwaltungsgerichtshof zu besorgenden Geschäfte sind durch die Vollversammlung oder einen aus ihrer Mitte zu wählenden Ausschuss, der aus dem Präsidenten, dem Vizepräsidenten und einer gesetzlich zu bestimmenden Zahl von sonstigen Mitgliedern des Verwaltungsgerichtshofes zu bestehen hat, auf die Senate für die gesetzlich bestimmte Zeit im Voraus zu verteilen.“
  * Art 135 Abs 3: „Eine nach der Geschäftsverteilung einem Mitglied zufallende Sache darf ihm nur durch das gemäß Abs. 2 zuständige Organ und nur im Fall seiner Verhinderung oder dann abgenommen werden, wenn es wegen des Umfangs seiner Aufgaben an deren Erledigung innerhalb einer angemessenen Frist gehindert ist.“
  * Art 135 Abs 4: „Art. 89 ist auf die Verwaltungsgerichte und den Verwaltungsgerichtshof sinngemäß anzuwenden.“
* **Art. 135a B-VG:**
  * Art 135a Abs 1: „Im Gesetz über die Organisation des Verwaltungsgerichtes kann die Besorgung einzelner, genau zu bezeichnender Arten von Geschäften besonders ausgebildeten nichtrichterlichen Bediensteten übertragen werden.“
  * Art 135a Abs 2: „Das nach der Geschäftsverteilung zuständige Mitglied des Verwaltungsgerichtes kann jedoch jederzeit die Erledigung solcher Geschäfte sich vorbehalten oder an sich ziehen.“
  * Art 135a Abs 3: „Bei der Besorgung der im Abs. 1 bezeichneten Geschäfte sind die nichtrichterlichen Bediensteten nur an die Weisungen des nach der Geschäftsverteilung zuständigen Mitgliedes des Verwaltungsgerichtes gebunden. Art. 20 Abs. 1 dritter Satz ist anzuwenden.“
* **Art. 136 B-VG:**
  * Art 136 Abs 1: „Die Organisation der Verwaltungsgerichte der Länder wird durch Landesgesetz geregelt, die Organisation der Verwaltungsgerichte des Bundes durch Bundesgesetz.“
  * Art 136 Abs 2 Satz 1: „Das Verfahren der Verwaltungsgerichte mit Ausnahme des Verwaltungsgerichtes des Bundes für Finanzen wird durch ein besonderes Bundesgesetz einheitlich geregelt.“
  * Art 136 Abs 2 Satz 2: „Der Bund hat den Ländern Gelegenheit zu geben, an der Vorbereitung solcher Gesetzesvorhaben mitzuwirken.“
  * Art 136 Abs 2 Satz 3: „Durch Bundes- oder Landesgesetz können Regelungen über das Verfahren der Verwaltungsgerichte getroffen werden, wenn sie zur Regelung des Gegenstandes erforderlich sind oder soweit das im ersten Satz genannte besondere Bundesgesetz dazu ermächtigt.“
  * Art 136 Abs 3 Satz 1: „Das Verfahren des Verwaltungsgerichtes des Bundes für Finanzen wird durch Bundesgesetz geregelt.“
  * Art 136 Abs 3 Satz 2: „Durch Bundesgesetz kann auch das Abgabenverfahren vor den Verwaltungsgerichten der Länder geregelt werden.“
  * Art 136 Abs 3a: „Das Bundesgesetz über die Geschäftsordnung des Nationalrates kann für das Verfahren des Verwaltungsgerichtes des Bundes gemäß Art. 130 Abs. 1a besondere Bestimmungen treffen.“
  * Art 136 Abs 3b: „In den Fällen des Art. 130 Abs. 2 Z 4 können für das Verfahren der Verwaltungsgerichte durch Bundes- oder Landesgesetz besondere Bestimmungen getroffen werden.“
  * Art 136 Abs 4: „Die Organisation und das Verfahren des Verwaltungsgerichtshofes werden durch ein besonderes Bundesgesetz geregelt.“
  * Art 136 Abs 5: „Die Vollversammlungen der Verwaltungsgerichte und des Verwaltungsgerichtshofes beschließen auf Grund der nach den vorstehenden Absätzen erlassenen Gesetze Geschäftsordnungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, je Artikel): Art 135, 135a und 136 ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen: Zu diesen Artikeln liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abwiche.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob am selben Tag wie der Beginn der Geschäftsverteilungsperiode die Verteilung noch „im Voraus“ erfolgt, sagt der Text nicht; `geschaeftsverteilungImVoraus` liefert dort `offen` (`voraus_beispiele`).
* Ob nach Art 135 Abs 1 Satz 5 die Zustimmung der Länder auch erforderlich ist, wenn nur Landesgesetze Senate vorsehen (der Satz nennt nur ein Bundesgesetz); das Modell sagt dort nichts (`offen`, `laenderzustimmung_beispiele`).
* Wann ein Mitglied „wegen des Umfangs seiner Aufgaben an deren Erledigung innerhalb einer angemessenen Frist gehindert ist“ (Art 135 Abs 3), ist unbestimmt und Wertung (Eingabe).
* Was „besonders ausgebildet“ (Art 135a Abs 1) verlangt, sagt der Text nicht; Wertung.
* Wie sich „einheitlich“ geregeltes Verfahren (Art 136 Abs 2 Satz 1) zu den ergänzenden Regelungen nach Satz 3 verhält, sagt der Text nur in zwei Fällen (wenn die Regelung zur Regelung des Gegenstandes erforderlich ist oder soweit das besondere Bundesgesetz dazu ermächtigt); das Modell rechnet sie als `Wertung`-Eingaben.

**Befunde zu den Rechenregeln:**
* **Der Verwaltungsgerichtshof entscheidet immer durch Senate, die Verwaltungsgerichte nur, wenn ein Gesetz es vorsieht (`spruchkoerper_beispiele`, `vwgh_immer_senat`).**
* **Ein Ausschuss braucht Präsident, Vizepräsident und die gesetzliche Zahl sonstiger Mitglieder (`bildungsorgan_grenzen`):** fehlt einer der drei, ist der Ausschuss nicht zulässig; die Vollversammlung ist immer zulässig. Dieselbe Regel gilt für die Senatsbildung und für die Geschäftsverteilung bei Verwaltungsgerichten und beim Verwaltungsgerichtshof.
* **Die Abnahme einer Sache ist doppelt beschränkt (`abnahme_beispiele`):** nur durch das zuständige Organ und nur bei Verhinderung oder bei Überlastung; fehlt das zuständige Organ, ist es `nein`, auch wenn die Überlastung offen ist (feststehend schlägt offen, `abnahme_falsches_organ_nein`).
* **Weisungen erhält der nichtrichterliche Bedienstete nur vom zuständigen Mitglied (`weisung_beispiele`);** das Mitglied kann die Erledigung jederzeit an sich ziehen (`an_sich_ziehen_beispiele`).
* **Verfahrensgesetzgebung ist je Gericht verschieden (`verfahrensgrundlagen_beispiele`; die Liste führt nur die Hauptgrundlagen, ergänzende Regelungen nach Abs 2 Satz 3, Abs 3a und 3b stehen nicht darin):** Landes- und Bundesverwaltungsgericht nach dem besonderen Bundesgesetz, das Bundesfinanzgericht nach einem Bundesgesetz, der Verwaltungsgerichtshof nach einem besonderen Bundesgesetz; für das Abgabenverfahren vor den Landesverwaltungsgerichten kann ein Bundesgesetz hinzukommen. Die Organisation der Landesverwaltungsgerichte ist Landessache, die der übrigen Bundessache (`organisationsgesetzgeber_beispiele`).

**Annahmen:** (1) Die Gerichte sind die aus `VerwaltungsgerichteRechtsschutz.Gericht`; Wien ist ein Land. (2) „Gesetzlich bestimmte Zahl“ ist Eingabe; was das Gesetz bestimmt, ist hier nicht modelliert. (3) Geschäftsverteilungsperioden und Beschlusstage sind Daten; die Dauer der Periode bestimmt das Gesetz („für die gesetzlich bestimmte Zeit“). (4) Verweise auf andere Artikel (Art 20 Abs 1, Art 89, Art 130) sind nicht aufgelöst.

**Mutationstest** (`tools/mutiere.py`, 15. Dezember 2026, nach der Korrekturrunde): 54 Mutanten, 54 gültig, 51 getötet, 3 überlebt, 0 ungültig. Überlebende: Vertauschungen der Argumente von `Wertung.und` beziehungsweise `Wertung.oder` in `abnahmeZulaessig`, `geschaeftUebertragbar` und `zusatzregelungZulaessig`: gleichwertig, die Kleene-Verknüpfungen sind kommutativ. Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert art135/abs1/satz3: Verweis auf das Gesetz über die Organisation des Verwaltungsgerichtes für die Größe der Senate; der Inhalt steht nicht im B-VG
* @nicht-modelliert art135/abs4: Verweis auf die sinngemäße Anwendung des Art 89 auf Verwaltungsgerichte und Verwaltungsgerichtshof; die Rechenregel steht im verwiesenen Artikel (B-VG Art 82 bis 120c, anderes Paket)
* @nicht-modelliert art135a/abs3: Verweis auf Art 20 Abs 1 dritter Satz (anderes Paket); die Rechenregel steht im verwiesenen Artikel
* @nicht-modelliert art136/abs2/satz2: Pflicht des Bundes, den Ländern Gelegenheit zur Mitwirkung an der Vorbereitung zu geben, ohne Frist, Zahl oder Ausnahme
* @nicht-modelliert art136/abs3a: Ermächtigung des Geschäftsordnungsgesetzes für das Verfahren des Bundesverwaltungsgerichtes nach Art 130 Abs 1a, ohne Voraussetzung; der verwiesene Artikel liegt außerhalb dieses Pakets
* @nicht-modelliert art136/abs3b: Ermächtigung für besondere Bestimmungen in den Fällen des Art 130 Abs 2 Z 4, ohne Voraussetzung; der verwiesene Artikel liegt außerhalb dieses Pakets
* @nicht-modelliert art136/abs5: Auftrag an die Vollversammlungen, Geschäftsordnungen zu beschließen, Organisationsnorm ohne Zahl, Frist oder Quorum im Text

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 135, 135a, 136 B-VG: Einzelrichter und Senate, Bildung durch Vollversammlung oder Ausschuss, Geschäftsverteilung im Voraus, Abnahme einer Sache, nichtrichterliche Bedienstete, Gesetzgebungszuständigkeit für Organisation und Verfahren | `spruchkoerper_beispiele`, `bildungsorgan_grenzen`, `voraus_beispiele`, `abnahme_beispiele`, `weisung_beispiele`, `verfahrensgrundlagen_beispiele`

namespace AustrianLawLean.BVG.VerwaltungsgerichteOrganisation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz (Gericht)

/-! ## Einzelrichter, Senate und ihre Bildung (Art 135 Abs 1) -/

/-- Wer in der Sache entscheidet. -/
inductive Spruchkoerper where
  /-- Ein Einzelrichter. -/
  | einzelrichter
  /-- Ein Senat. -/
  | senat
  deriving DecidableEq, Repr

/-- Art 135 Abs 1 Satz 1, 2 und 6: Die Verwaltungsgerichte erkennen durch Einzelrichter; im Gesetz über das Verfahren oder
    in Bundes- oder Landesgesetzen kann vorgesehen werden, dass sie durch Senate entscheiden (`senatVorgesehen`). Der
    Verwaltungsgerichtshof erkennt durch Senate.
    @key art135/abs1/satz1
    @key art135/abs1/satz2
    @key art135/abs1/satz6 -/
def spruchkoerper (g : Gericht) (senatVorgesehen : Bool) : Spruchkoerper :=
  match g with
  | .verwaltungsgerichtshof => .senat
  | _ => if senatVorgesehen then .senat else .einzelrichter

/-- Beide Seiten für ein Verwaltungsgericht, der Verwaltungsgerichtshof immer als Senat. -/
theorem spruchkoerper_beispiele :
    spruchkoerper .bundesverwaltungsgericht false = .einzelrichter ∧ spruchkoerper .bundesverwaltungsgericht true = .senat ∧
    spruchkoerper (.landesgericht .tirol) false = .einzelrichter ∧ spruchkoerper (.landesgericht .tirol) true = .senat ∧
    spruchkoerper .bundesfinanzgericht false = .einzelrichter ∧ spruchkoerper .verwaltungsgerichtshof false = .senat := by
  decide

/-- Ob ein Senat vorgesehen ist, ändert beim Verwaltungsgerichtshof nichts. -/
theorem vwgh_immer_senat (b : Bool) : spruchkoerper .verwaltungsgerichtshof b = .senat := by
  rfl

/-- Art 135 Abs 1 Satz 5: Insoweit ein Bundesgesetz vorsieht, dass ein Verwaltungsgericht des Landes in Senaten zu
    entscheiden hat oder dass fachkundige Laienrichter mitwirken, muss die Zustimmung der beteiligten Länder eingeholt
    werden. Für ein Landesgericht und ein solches Bundesgesetz `ja`; sonst sagt der Satz nichts (`offen`).
    @key art135/abs1/satz5 -/
def laenderzustimmungErforderlich (g : Gericht) (bundesgesetzSenateOderLaienrichter : Bool) : Wertung :=
  match g with
  | .landesgericht _ => if bundesgesetzSenateOderLaienrichter then .ja else .offen
  | _ => .offen

/-- Beide Seiten: nur beim Landesgericht und Bundesgesetz; bei Bundesgerichten nie. -/
theorem laenderzustimmung_beispiele :
    laenderzustimmungErforderlich (.landesgericht .wien) true = .ja ∧
    laenderzustimmungErforderlich (.landesgericht .wien) false = .offen ∧
    laenderzustimmungErforderlich .bundesverwaltungsgericht true = .offen ∧
    laenderzustimmungErforderlich .verwaltungsgerichtshof true = .offen := by
  decide

/-- Das Organ, das Senate bildet oder Geschäfte verteilt (Art 135 Abs 1 Satz 4 und 6, Abs 2). -/
inductive Bildungsorgan where
  /-- Die Vollversammlung. -/
  | vollversammlung
  /-- Ein aus ihrer Mitte zu wählender Ausschuss aus Präsident, Vizepräsident und einer gesetzlich bestimmten Zahl
      sonstiger Mitglieder: `praesidentDabei`, `vizepraesidentDabei`, die Zahl der sonstigen Mitglieder und die vom
      Gesetz bestimmte Zahl. -/
  | ausschuss (praesidentDabei vizepraesidentDabei : Bool) (sonstige gesetzlicheZahl : Nat)
  deriving DecidableEq, Repr

/-- Art 135 Abs 1 Satz 4 und 6, Abs 2 Satz 1 und 2: Senate werden von der Vollversammlung oder von einem Ausschuss
    gebildet (ebenso die Geschäfte verteilt); der Ausschuss hat aus dem Präsidenten, dem Vizepräsidenten und der gesetzlich
    bestimmten Zahl von sonstigen Mitgliedern zu bestehen. Gilt für die Verwaltungsgerichte und für den
    Verwaltungsgerichtshof.
    @key art135/abs1/satz4
    @key art135/abs1/satz6
    @key art135/abs2/satz1
    @key art135/abs2/satz2 -/
def bildungsorganZulaessig : Bildungsorgan → Bool
  | .vollversammlung => true
  | .ausschuss p v s z => p && v && decide (s = z)

/-- Grenzfälle beidseitig: Der Ausschuss mit allen drei Bestandteilen ist zulässig; fehlt der Präsident, der Vizepräsident
    oder ein sonstiges Mitglied (oder ist eines zu viel), nicht; die Vollversammlung stets. -/
theorem bildungsorgan_grenzen :
    bildungsorganZulaessig .vollversammlung = true ∧ bildungsorganZulaessig (.ausschuss true true 3 3) = true ∧
    bildungsorganZulaessig (.ausschuss false true 3 3) = false ∧ bildungsorganZulaessig (.ausschuss true false 3 3) = false ∧
    bildungsorganZulaessig (.ausschuss true true 2 3) = false ∧ bildungsorganZulaessig (.ausschuss true true 4 3) = false ∧
    bildungsorganZulaessig (.ausschuss true true 0 0) = true := by
  decide

/-- Art 135 Abs 1 Satz 4, zweiter Teil: Die Senate sind aus den Mitgliedern und, soweit in Gesetzen die Mitwirkung von
    fachkundigen Laienrichtern vorgesehen ist, aus einer in diesen zu bestimmenden Anzahl von Laienrichtern zu bilden.
    Ist die Mitwirkung vorgesehen, gilt die gesetzliche Anzahl (`ja`, sonst `nein`). Ist sie nicht vorgesehen, sind keine
    Laienrichter im Senat in Ordnung (`ja`); sitzen dennoch welche, folgt das aus „soweit“ nur als Zuständigkeitsschluss
    und bleibt `offen`.
    @key art135/abs1/satz4 -/
def laienrichterZulaessig (vorgesehen : Bool) (anzahl gesetzlicheAnzahl : Nat) : Wertung :=
  if vorgesehen then (if anzahl = gesetzlicheAnzahl then .ja else .nein)
  else if anzahl = 0 then .ja else .offen

/-- Grenzfälle beidseitig. -/
theorem laienrichter_grenzen :
    laienrichterZulaessig true 2 2 = .ja ∧ laienrichterZulaessig true 1 2 = .nein ∧ laienrichterZulaessig true 3 2 = .nein ∧
    laienrichterZulaessig false 0 2 = .ja ∧ laienrichterZulaessig false 2 2 = .offen := by
  decide

/-! ## Geschäftsverteilung und Abnahme (Art 135 Abs 2 und 3) -/

/-- Art 135 Abs 2: Die Geschäfte sind für die gesetzlich bestimmte Zeit im Voraus zu verteilen. Liegt der Beschluss vor dem
    Beginn der Periode, `ja`; danach `nein`; am Beginn selbst sagt der Text nichts (`offen`).
    @key art135/abs2/satz1
    @key art135/abs2/satz2 -/
def geschaeftsverteilungImVoraus (beschluss periodenbeginn : Datum) : Wertung :=
  if beschluss.lt periodenbeginn then .ja else if beschluss = periodenbeginn then .offen else .nein

/-- Alle drei Ausgänge. -/
theorem voraus_beispiele :
    geschaeftsverteilungImVoraus ⟨2026, 12, 15⟩ ⟨2027, 1, 1⟩ = .ja ∧
    geschaeftsverteilungImVoraus ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen ∧
    geschaeftsverteilungImVoraus ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .nein := by
  decide +kernel

/-- Art 135 Abs 3: Eine nach der Geschäftsverteilung einem Mitglied zufallende Sache darf ihm nur durch das nach Abs 2
    zuständige Organ und nur im Fall seiner Verhinderung oder dann abgenommen werden, wenn es wegen des Umfangs seiner
    Aufgaben an deren Erledigung innerhalb einer angemessenen Frist gehindert ist (Wertung). Kleene-Verknüpfung: Fehlt
    das zuständige Organ, ist die Abnahme `nein`, auch wenn die Hinderung offen ist.
    @key art135/abs3 -/
def abnahmeZulaessig (durchZustaendigesOrgan verhindert : Bool) (umfangsbedingtGehindert : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool durchZustaendigesOrgan) (Wertung.oder (Wertung.ofBool verhindert) umfangsbedingtGehindert)

/-- Alle Zweige: Verhinderung genügt, Überlastung genügt, beides fehlend nicht; ohne zuständiges Organ nie. -/
theorem abnahme_beispiele :
    abnahmeZulaessig true true .nein = .ja ∧ abnahmeZulaessig true false .ja = .ja ∧
    abnahmeZulaessig true false .nein = .nein ∧ abnahmeZulaessig true false .offen = .offen ∧
    abnahmeZulaessig false true .ja = .nein ∧ abnahmeZulaessig false false .offen = .nein := by
  decide

/-- Feststehend schlägt offen: Fehlt das zuständige Organ, ist die Abnahme `nein`, welche Hinderung auch vorliegt. -/
theorem abnahme_falsches_organ_nein (v : Bool) (w : Wertung) : abnahmeZulaessig false v w = .nein := by
  cases v <;> cases w <;> rfl

/-! ## Nichtrichterliche Bedienstete (Art 135a) -/

/-- Art 135a Abs 1: Im Gesetz über die Organisation des Verwaltungsgerichtes kann die Besorgung einzelner, genau zu
    bezeichnender Arten von Geschäften besonders ausgebildeten nichtrichterlichen Bediensteten übertragen werden.
    Übertragbar (`ja`), wenn das Organisationsgesetz es vorsieht, die Arten genau bezeichnet sind und die Bediensteten
    besonders ausgebildet sind (Wertung); sind die Arten nicht genau bezeichnet, `nein` („genau zu bezeichnender“).
    Steht es nicht im Organisationsgesetz, ist das ein Zuständigkeitsschluss aus der Formulierung, dass im Gesetz übertragen werden kann,
    und bleibt `offen`.
    @key art135a/abs1 -/
def geschaeftUebertragbar (imOrganisationsgesetz genauBezeichneteArt : Bool) (besondersAusgebildet : Wertung) : Wertung :=
  if imOrganisationsgesetz then Wertung.und (Wertung.ofBool genauBezeichneteArt) besondersAusgebildet else .offen

/-- Alle Zweige: Eine nicht genau bezeichnete Art macht es `nein`, auch bei offener Ausbildung; fehlt das
    Organisationsgesetz, bleibt es offen; offene Ausbildung bei sonst erfüllten Merkmalen bleibt offen. -/
theorem uebertragbar_beispiele :
    geschaeftUebertragbar true true .ja = .ja ∧ geschaeftUebertragbar true true .offen = .offen ∧
    geschaeftUebertragbar true true .nein = .nein ∧ geschaeftUebertragbar false true .ja = .offen ∧ geschaeftUebertragbar false false .nein = .offen ∧
    geschaeftUebertragbar true false .offen = .nein := by
  decide

/-- Art 135a Abs 2: Das nach der Geschäftsverteilung zuständige Mitglied kann die Erledigung solcher Geschäfte jederzeit
    sich vorbehalten oder an sich ziehen. Für das zuständige Mitglied `ja`; für andere sagt der Absatz nichts (`offen`).
    @key art135a/abs2 -/
def anSichZiehenMoeglich (zustaendigesMitglied : Bool) : Wertung :=
  if zustaendigesMitglied then .ja else .offen

/-- Beide Ausgänge. -/
theorem an_sich_ziehen_beispiele :
    anSichZiehenMoeglich true = .ja ∧ anSichZiehenMoeglich false = .offen := by
  decide

/-- Wer dem nichtrichterlichen Bediensteten Weisungen erteilen kann. -/
inductive Weisungsgeber where
  /-- Das nach der Geschäftsverteilung zuständige Mitglied des Verwaltungsgerichtes. -/
  | zustaendigesMitglied
  /-- Jede andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 135a Abs 3 Satz 1: Bei der Besorgung der übertragenen Geschäfte sind die nichtrichterlichen Bediensteten nur an
    die Weisungen des nach der Geschäftsverteilung zuständigen Mitgliedes gebunden. „Nur“ schließt andere Stellen aus
    (`nein`). Der Verweis in Satz 2 auf Art 20 Abs 1 dritter Satz ist nicht modelliert.
    @key art135a/abs3 -/
def weisungsgebunden : Weisungsgeber → Wertung
  | .zustaendigesMitglied => .ja
  | .andere => .nein

/-- Beide Seiten. -/
theorem weisung_beispiele :
    weisungsgebunden .zustaendigesMitglied = .ja ∧ weisungsgebunden .andere = .nein := by
  decide

/-! ## Gesetzgebungszuständigkeit für Organisation und Verfahren (Art 136) -/

/-- Wer ein Gesetz erlässt. -/
inductive Gesetzgeber where
  /-- Der Bundesgesetzgeber. -/
  | bund
  /-- Der Landesgesetzgeber. -/
  | land
  deriving DecidableEq, Repr

/-- Art 136 Abs 1 und 4: Die Organisation der Verwaltungsgerichte der Länder wird durch Landesgesetz geregelt, die der
    Verwaltungsgerichte des Bundes durch Bundesgesetz; die Organisation des Verwaltungsgerichtshofes durch ein
    besonderes Bundesgesetz.
    @key art136/abs1
    @key art136/abs4 -/
def organisationsgesetzgeber : Gericht → Gesetzgeber
  | .landesgericht _ => .land
  | _ => .bund

/-- Alle Gerichtsarten. -/
theorem organisationsgesetzgeber_beispiele :
    organisationsgesetzgeber (.landesgericht .kaernten) = .land ∧ organisationsgesetzgeber .bundesverwaltungsgericht = .bund ∧
    organisationsgesetzgeber .bundesfinanzgericht = .bund ∧ organisationsgesetzgeber .verwaltungsgerichtshof = .bund := by
  decide

/-- Die Grundlage der Regelung des Verfahrens. -/
inductive Verfahrensgrundlage where
  /-- Das besondere Bundesgesetz, das das Verfahren der Verwaltungsgerichte einheitlich regelt (Abs 2 Satz 1). -/
  | besonderesBundesgesetzEinheitlich
  /-- Ein Bundesgesetz (Verfahren des Bundesfinanzgerichtes, Abs 3 Satz 1; Abgabenverfahren vor den
      Landesverwaltungsgerichten, Abs 3 Satz 2). -/
  | bundesgesetz
  /-- Das besondere Bundesgesetz über Organisation und Verfahren des Verwaltungsgerichtshofes (Abs 4). -/
  | besonderesBundesgesetzVwGH
  deriving DecidableEq, Repr

/-- Art 136 Abs 2 Satz 1, Abs 3 und Abs 4: Das Verfahren der Verwaltungsgerichte mit Ausnahme des Bundesfinanzgerichtes
    regelt ein besonderes Bundesgesetz einheitlich; das Verfahren des Bundesfinanzgerichtes ein Bundesgesetz, und durch
    Bundesgesetz kann auch das Abgabenverfahren vor den Landesverwaltungsgerichten geregelt werden; das Verfahren des
    Verwaltungsgerichtshofes regelt ein besonderes Bundesgesetz. Die Liste nennt die Hauptgrundlagen. Die
    ergänzenden Regelungen nach Abs 2 Satz 3 (Bundes- und Landesgesetze, siehe `zusatzregelungZulaessig`), das
    Geschäftsordnungsgesetz nach Abs 3a und die besonderen Bestimmungen nach Abs 3b stehen nicht in der Liste.
    @key art136/abs2/satz1
    @key art136/abs3/satz1
    @key art136/abs3/satz2
    @key art136/abs4 -/
def verfahrensgrundlagen (g : Gericht) (abgabenverfahren : Bool) : List Verfahrensgrundlage :=
  match g with
  | .landesgericht _ =>
    if abgabenverfahren then [.besonderesBundesgesetzEinheitlich, .bundesgesetz] else [.besonderesBundesgesetzEinheitlich]
  | .bundesverwaltungsgericht => [.besonderesBundesgesetzEinheitlich]
  | .bundesfinanzgericht => [.bundesgesetz]
  | .verwaltungsgerichtshof => [.besonderesBundesgesetzVwGH]

/-- Alle Gerichtsarten, beide Seiten beim Abgabenverfahren. -/
theorem verfahrensgrundlagen_beispiele :
    verfahrensgrundlagen (.landesgericht .salzburg) false = [.besonderesBundesgesetzEinheitlich] ∧
    verfahrensgrundlagen (.landesgericht .salzburg) true = [.besonderesBundesgesetzEinheitlich, .bundesgesetz] ∧
    verfahrensgrundlagen .bundesverwaltungsgericht true = [.besonderesBundesgesetzEinheitlich] ∧
    verfahrensgrundlagen .bundesfinanzgericht false = [.bundesgesetz] ∧
    verfahrensgrundlagen .verwaltungsgerichtshof false = [.besonderesBundesgesetzVwGH] := by
  decide

/-- Art 136 Abs 2 Satz 3: Durch Bundes- oder Landesgesetz können Regelungen über das Verfahren der Verwaltungsgerichte
    getroffen werden, wenn sie zur Regelung des Gegenstandes erforderlich sind oder soweit das besondere Bundesgesetz dazu
    ermächtigt. Eines der beiden genügt (`ja`); fehlen beide feststehend, `nein`; sonst `offen`.
    @key art136/abs2/satz3 -/
def zusatzregelungZulaessig (erforderlich ermaechtigt : Wertung) : Wertung :=
  Wertung.oder erforderlich ermaechtigt

/-- Alle Zweige. -/
theorem zusatzregelung_beispiele :
    zusatzregelungZulaessig .ja .nein = .ja ∧ zusatzregelungZulaessig .nein .ja = .ja ∧
    zusatzregelungZulaessig .nein .nein = .nein ∧ zusatzregelungZulaessig .nein .offen = .offen ∧
    zusatzregelungZulaessig .offen .ja = .ja := by
  decide

end AustrianLawLean.BVG.VerwaltungsgerichteOrganisation

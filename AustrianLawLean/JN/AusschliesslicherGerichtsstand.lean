import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Handelssachen
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Besondere und ausschließliche Gerichtsstände (§§ 79 und 82 bis 84 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 79 (`NOR12020861`), § 82 (`NOR12020864`), § 83 (`NOR12020865`), § 83a (`NOR12020866`), § 83b (`NOR12020867`), § 83c (`NOR12020868`), § 84 (`NOR12020869`).

Zitate:
* **§ 79 JN:**
  * § 79 Abs 1 Satz 1: „Klagen gegen Personen, die bei dem nach den Bestimmungen über die sachliche und örtliche Zuständigkeit zur Verhandlung und Entscheidung berufenen Bezirksgerichte als Einzelrichter in Verwendung stehen, gehören vor das Landesgericht, in dessen Sprengel sich das Bezirksgericht befindet.“
  * § 79 Abs 1 Satz 2: „Klagen gegen den Vorsteher eines Gerichtshofes erster Instanz, welche vor diesen Gerichtshof oder vor ein im Sprengel desselben gelegenes Bezirksgericht gehören würden, sind bei einem der Gerichtshöfe erster Instanz anzubringen, deren Sprengel an den jenes ersten Gerichtshofes unmittelbar angrenzt.“
  * § 79 Abs 2: „Dieselben Vorschriften haben zur Anwendung zu kommen, wenn ein Einzelrichter eine Klage erhebt, für welche an sich das Bezirksgericht, bei dem er zur Zeit thätig ist, zuständig wäre, oder wenn der Vorsteher eines Gerichtshofes erster Instanz in einer Rechtssache als Kläger auftritt, welche durch die Bestimmungen dieses Gesetzes dem Gerichtshofe, dem er vorsteht, oder einem Bezirksgerichte im Gerichtshofsprengel zugewiesen ist.“
* **§ 82 JN:**
  * § 82 Satz 1: „Streitigkeiten wegen Störung des Besitzes (§.“
  * § 82 Satz 2: „49, Z 4 … ) an Wasserrechten gehören vor das Gericht, in dessen Sprengel die Störung erfolgte.“
* **§ 83 JN:**
  * § 83 Abs 1: „Die im § 49 Abs. 2 Z 5 bezeichneten Streitigkeiten gehören vor das Gericht, in dessen Sprengel die Sache liegt.“
  * § 83 Abs 2: „Dieses Gericht ist auch zur Erlassung der im § 49 Abs. 4 angeführten Verfügungen und Aufträge in Bestandsachen zuständig.“
* **§ 83a JN:**
  * § 83a Abs 1: „Streitigkeiten über Ansprüche, die nach dem Gesetze durch oder gegen einen gemeinsamen Kurator geltend gemacht werden müssen, gehören vor jenen Gerichtshof, der den Kurator zu bestellen hat.“
  * § 83a Abs 2: „Für Streitigkeiten über Ansprüche aus Teilschuldverschreibungen und ähnlichen Schuldtiteln, auf die gemäß § 17 des Gesetzes vom 24. April 1874, RGBl. Nr. 49, die Bestimmungen dieses Gesetzes keine Anwendung finden, ist das Gericht des allgemeinen Gerichtsstandes des Schuldners ausschließlich zuständig.“
  * § 83a Abs 3: „Die Änderung dieser Gerichtsstände durch Vereinbarung der Parteien ist unzulässig.“
* **§ 83b JN:**
  * § 83b Abs 1: „Streitigkeiten aus dem Rechtsverhältnisse zwischen einer Aktiengesellschaft, Kommanditgesellschaft auf Aktien, einem Aktienvereine, einer Gesellschaft mit beschränkter Haftung oder Erwerbs- und Wirtschaftsgenossenschaft und den Mitgliedern, sofern es sich um Ansprüche handelt, die allen oder einer bestimmten Gruppe von Teilnehmern gemeinsam sind, sowie Klagen wegen Anfechtung der Generalversammlungsbeschlüsse der genannten Vereinigungen gehören vor den sachlich zuständigen Gerichtshof des Sitzes der Vereinigung.“
  * § 83b Abs 2: „Die Änderung dieses Gerichtsstandes durch Vereinbarung der Parteien ist unzulässig.“
* **§ 83c JN:**
  * § 83c Abs 1 Satz 1: „Sind in dem im § 51 Abs. 1 Z 8b und Abs. 2 Z 9 und 10 angeführten Streitigkeiten Personen geklagt, deren Unternehmen sich im Inland befindet oder die mit Rücksicht auf ihre Tätigkeit bei einem im Inland befindlichen Unternehmen in Anspruch genommen werden, ist hiefür – soweit nicht andere gesetzliche Vorschriften bestehen – ausschließlich das Gericht zuständig, in dessen Sprengel dieses Unternehmen liegt, bei Vorhandensein mehrerer Niederlassungen wahlweise das Gericht der Hauptniederlassung oder derjenigen Niederlassung, auf die sich die Handlung bezieht.“
  * § 83c Abs 1 Satz 2: „In Ermangelung eines Unternehmens im Inland richtet sich die Zuständigkeit nach dem allgemeinen Gerichtsstand des Beklagten.“
  * § 83c Abs 1 Satz 3: „Für Personen, die im Inland weder ein Unternehmen noch ihren allgemeinen Gerichtsstand haben, ist zuständig das Gericht des inländischen Aufenthaltsortes oder, wenn ein solcher nicht bekannt ist, das Gericht, in dessen Sprengel die Handlung begangen worden ist.“
  * § 83c Abs 2: „Mehrere Personen, für die auf Grund des Abs. 1 der Gerichtsstand bei verschiedenen Gerichten begründet ist, können, wenn sonst die Voraussetzungen des § 11 ZPO gegeben sind, als Streitgenossen vor jedem dieser Gerichte geklagt werden.“
  * § 83c Abs 3: „Wird die gesetzwidrige Handlung durch den Inhalt von Schriften oder Druckwerken oder durch andere Gegenstände bewirkt, die vom Ausland abgesendet worden sind, so gilt für die Zuständigkeit jeder Ort des Inlandes als Begehungsort, wo der Gegenstand eingelangt oder zur Abgabe oder Verbreitung gelangt ist.“
* **§ 84 JN:**
  * § 84 Abs 1 Satz 1: „Ist eine Sache in den Sprengeln mehrerer Gerichte gelegen, so hat in allen Fällen, in welchen die Lage der Sache für die Bestimmung des Gerichtsstandes maßgebend ist, der Kläger die Wahl, bei welchem dieser Gerichte er die Klage anbringen wolle.“
  * § 84 Abs 1 Satz 2: „Gleiches gilt, wenn es mit Rücksicht auf die Grenzen verschiedener Gerichtsbezirke zweifelhaft ist, welches von mehreren Gerichten als das nach dem Orte der gelegenen Sache zuständige anzusehen ist.“
  * § 84 Abs 2: „Wenn in einer Klage mehrere Ansprüche verbunden werden, welche nach den vorstehenden Bestimmungen mit Rücksicht auf die Lage der Sache, auf welche sie sich beziehen, vor verschiedene Gerichte gehören würden, so kann diese Klage nach Wahl des Klägers bei jedem dieser Gerichte erhoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** § 79 seit dem 1. März 1993, § 83 seit dem 1. August 1989, §§ 83a und 83b seit 1914, § 83c seit dem 1. Jänner 1993
(BGBl Nr. 756/1992), §§ 82 und 84 seit 1898. Ältere Fassungen wurden nicht gelesen.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 79 (1 Treffer), § 82 (0), § 83 (12), § 83a (0), § 83b (3), § 83c (25), § 84 (0); die
angezeigten gesichtet. Nicht abgefragt: VwGH und VfGH.
* § 79: OGH RS0046597 (Richter des übergeordneten Gerichtshofs sind nicht betroffen, auch im Rechtsmittel- oder Personalsenat).
* § 83: OGH RS0046661 (nur zwischen den Parteien des Bestandvertrags), RS0020570 (keine Ausdehnung auf den Gastaufnahmevertrag),
  RS0046440 (auch die Räumung wegen Nichtbestehens), RS0046668 (bei Aufkündigungen ist eine Gerichtsstandsvereinbarung zulässig),
  RS0115225 (liegt die Sache in einem Drittstaat, dessen Urteile nicht vollstreckt werden können, gilt der allgemeine Gerichtsstand).
* § 83b: OGH RS0064467 (nicht für individuelle Streitigkeiten; der Streit muss über den Einzelfall hinausgehen).
* § 83c: OGH RS0118828 (Abs 3 bestimmt nur den subsidiären Begehungsort), RS0119808 (es genügt, dass sich die Handlung auch auf die
  Zweigniederlassung bezieht).

## Spannungen

* § 82 verweist auf ‚§. 49, Z 4‘ für die Besitzstörung; § 49 ist seither anders gegliedert, die Besitzstörung steht heute in § 49
  Abs 2 Z 4. Das RIS merkt selbst an: richtig ist § 49 Abs 2 Z 4. `wasserrechtsStoerung` rechnet mit der Besitzstörung.

## Befunde

* § 83 Abs 1 sagt ‚gehören vor das Gericht‘; die Ausschließlichkeit stammt aus der Rechtsprechung (RS0020570). § 91 Abs 3 lässt für die Übergabe derselben Sachen daneben das Gericht der Lage zu;
  siehe `uebergabeAnSprengelDerLage` in `JN.Wahlgerichtsstand`.

**Annahmen:**
* Die Sprengel sind Eingaben (Nummern). Ob eine Sache ‚gelegen‘ ist, ein Unternehmen ‚sich befindet‘ und wo eine Handlung begangen
  wurde, bestimmt der Aufrufer.

## Nicht modelliert

* § 81 (dinglicher Gerichtsstand): nur Abs 1 steht in `JN.Zustaendigkeit`. § 80 ist aufgehoben (BGBl. Nr. 20/1949); §§ 85 und 86
  stehen nicht in der geltenden Fassung.
* Ob eine Streitigkeit unter § 49 Abs 2 Z 5 oder § 51 fällt (Paket 1 und 2); diese Einordnung ist Eingabe.
* Die Streitgenossenschaft selbst (§ 11 ZPO); ihr Vorliegen ist eine Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 82 bis 84 JN, OGH RS0046661, RS0118828, RS0064467 | `jnKuratorUndVereinigungOhneVereinbarung`, `jnBegehungsortNurSubsidiaer`, `jnRichterKlageGeht`

namespace AustrianLawLean.JN.AusschliesslicherGerichtsstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 79: Klagen von und gegen Richter -/

/-- Die am Verfahren beteiligte Justizperson. Gleich, ob sie klagt (Abs 2) oder geklagt wird (Abs 1). -/
inductive Justizperson where
  /-- Einzelrichter bei dem sachlich und örtlich zuständigen Bezirksgericht; `landesgericht` ist der Sprengel darüber. -/
  | einzelrichterAmZustaendigenBezirksgericht (landesgericht : Nat)
  /-- Vorsteher eines Gerichtshofes erster Instanz in einer Sache, die vor diesen oder ein Bezirksgericht seines Sprengels gehört;
  `angrenzende` sind die Sprengel der unmittelbar angrenzenden Gerichtshöfe. -/
  | gerichtshofsvorsteherInEigenerSache (angrenzende : List Nat)
  /-- Keine dieser Lagen; etwa ein Richter des übergeordneten Gerichtshofs (RS0046597). -/
  | keine
  deriving DecidableEq, Repr

/-- § 79: Die Gerichte, bei denen die Klage anzubringen ist. `none`: § 79 greift nicht.
@key p79/abs1/satz1
@key p79/abs1/satz2
@key p79/abs2 -/
def gerichtsstandJustizperson : Justizperson → Option (List Nat)
  | .einzelrichterAmZustaendigenBezirksgericht l => some [l]
  | .gerichtshofsvorsteherInEigenerSache a => some a
  | .keine => none

theorem jnRichterKlageGeht (l : Nat) :
    gerichtsstandJustizperson (.einzelrichterAmZustaendigenBezirksgericht l) = some [l] := rfl

/-! ## §§ 82 bis 83b: Gerichtsstände nach Lage und Gesellschaftssitz -/

/-- § 82: Besitzstörung an Wasserrechten: das Gericht, in dessen Sprengel die Störung erfolgte. `none`: nicht diese Sache.
@key p82/t1/satz1
@key p82/t1/satz2 -/
def wasserrechtsStoerung (besitzstoerung anWasserrechten : Bool) (ortDerStoerung : Nat) : Option Nat :=
  if besitzstoerung && anWasserrechten then some ortDerStoerung else none

/-- § 83 Abs 1: Bestandstreitigkeiten nach § 49 Abs 2 Z 5 gehören vor das Gericht, in dessen Sprengel die Sache liegt, soweit der
Streit zwischen den Parteien des Bestandvertrags geführt wird (RS0046661). `none`: nicht § 83.
@key p83/abs1 -/
def bestandGerichtsstand (streitNachParagraph49Abs2Z5 zwischenVertragsparteien : Bool) (lageDerSache : Nat) : Option Nat :=
  if streitNachParagraph49Abs2Z5 && zwischenVertragsparteien then some lageDerSache else none

/-- § 83 Abs 2: Dasselbe Gericht erlässt auch die Verfügungen und Aufträge in Bestandsachen nach § 49 Abs 4.
@key p83/abs2 -/
def bestandVerfuegungen (verfuegungNachParagraph49Abs4 : Bool) (lageDerSache : Nat) : Option Nat :=
  if verfuegungNachParagraph49Abs4 then some lageDerSache else none

/-- Die Gegenstände des § 83a. -/
inductive Kuratorsache where
  /-- Ansprüche, die durch oder gegen einen gemeinsamen Kurator geltend gemacht werden müssen. -/
  | gemeinsamerKurator (bestellenderGerichtshof : Nat)
  /-- Teilschuldverschreibungen und ähnliche Titel, auf die das Kuratorengesetz nach seinem § 17 nicht anzuwenden ist. -/
  | teilschuldverschreibung (allgemeinerGerichtsstandDesSchuldners : Nat)
  | sonstige
  deriving DecidableEq, Repr

/-- § 83a Abs 1 und 2.
@key p83a/abs1
@key p83a/abs2 -/
def gerichtsstandKurator : Kuratorsache → Option Nat
  | .gemeinsamerKurator g => some g
  | .teilschuldverschreibung s => some s
  | .sonstige => none

/-- § 83b Abs 1: Streitigkeiten aus dem Rechtsverhältnis zwischen AG, KGaA, Aktienverein, GmbH oder Genossenschaft und Mitgliedern über
Ansprüche, die allen oder einer Gruppe gemeinsam sind, und die Anfechtung von Generalversammlungsbeschlüssen: der Gerichtshof am
Sitz der Vereinigung. Individuelle Streitigkeiten fallen nicht darunter (RS0064467).
@key p83b/abs1 -/
def vereinigungsStreit (vereinigungDerGenanntenArt anspruchAllerOderEinerGruppe anfechtungVonBeschluessen : Bool)
    (gerichtshofAmSitz : Nat) : Option Nat :=
  if vereinigungDerGenanntenArt && (anspruchAllerOderEinerGruppe || anfechtungVonBeschluessen) then some gerichtshofAmSitz else none

/-- Die Gerichtsstände, deren Änderung durch Vereinbarung § 83a Abs 3 und § 83b Abs 2 ausschließen: die Kuratorsachen und der
Streit mit der Vereinigung. Für andere, etwa die Bestandsachen des § 83 (RS0046668: Aufkündigung), gilt das Verbot nicht. -/
inductive Unabdingbar where
  | kurator (sache : Kuratorsache)
  | vereinigung (vereinigungDerGenanntenArt anspruchAllerOderEinerGruppe anfechtungVonBeschluessen : Bool)
  deriving DecidableEq, Repr

/-- § 83a Abs 3 und § 83b Abs 2: Die Änderung dieser Gerichtsstände durch Vereinbarung ist unzulässig. `nichtGeregelt`: kein Fall
der §§ 83a oder 83b.
@key p83a/abs3
@key p83b/abs2 -/
def vereinbarungZulaessig : Unabdingbar → Ausgang
  | .kurator s => if (gerichtsstandKurator s).isSome then .ausgeschlossen else .nichtGeregelt
  | .vereinigung v a b => if (vereinigungsStreit v a b 0).isSome then .ausgeschlossen else .nichtGeregelt

theorem jnKuratorUndVereinigungOhneVereinbarung (g : Nat) :
    vereinbarungZulaessig (.kurator (.gemeinsamerKurator g)) = .ausgeschlossen ∧
      vereinbarungZulaessig (.vereinigung true true false) = .ausgeschlossen := ⟨rfl, rfl⟩

/-! ## § 83c: Streitigkeiten in Wettbewerbs- und Schutzrechtssachen -/

/-- Das inländische Unternehmen der beklagten Person oder dasjenige, bei dem sie tätig ist. -/
structure Unternehmen where
  hauptniederlassung : Nat
  /-- Sprengel weiterer Niederlassungen, auf die sich die Handlung bezieht (RS0119808: ‚auch‘ genügt). -/
  betroffeneNiederlassungen : List Nat
  deriving DecidableEq, Repr

structure Lage83c where
  /-- Streitigkeit nach § 51 Abs 1 Z 8b oder Abs 2 Z 9 oder 10 (Paket 2, Handelssachen). -/
  streitNachParagraph51 : Bool
  /-- Andere gesetzliche Vorschriften bestehen. -/
  andereVorschrift : Bool
  unternehmen : Option Unternehmen
  allgemeinerGerichtsstand : Option Nat
  aufenthalt : Option Nat
  /-- Sprengel im Inland, in denen die Handlung begangen wurde. -/
  tatorte : List Nat
  /-- Die Handlung wird durch Schriften, Druckwerke oder andere Gegenstände bewirkt, die vom Ausland abgesendet wurden. -/
  vomAuslandAbgesendet : Bool
  /-- Sprengel, wo ein solcher Gegenstand eingelangt oder zur Abgabe oder Verbreitung gelangt ist. -/
  empfangsorte : List Nat

/-- § 83c Abs 3: die Begehungsorte. Bei vom Ausland abgesendeten Gegenständen gilt auch jeder Ort des Einlangens, der Abgabe oder
Verbreitung als Begehungsort.
@key p83c/abs3 -/
def begehungsorte83c (l : Lage83c) : List Nat :=
  if l.vomAuslandAbgesendet then (l.tatorte ++ l.empfangsorte).eraseDups else l.tatorte

/-- § 83c Abs 1 und 3: die wählbaren Gerichte. Unternehmen im Inland: Hauptniederlassung oder betroffene Niederlassung (Satz 1); ohne
Unternehmen der allgemeine Gerichtsstand (Satz 2); ohne beides der inländische Aufenthaltsort, sonst jeder Begehungsort
(Satz 3, RS0118828; Begehungsorte nach `begehungsorte83c`). `[]`: nicht § 83c.
@key p83c/abs1/satz1
@key p83c/abs1/satz2
@key p83c/abs1/satz3 -/
def gerichte83c (l : Lage83c) : List Nat :=
  if !l.streitNachParagraph51 || l.andereVorschrift then []
  else match l.unternehmen with
    | some u => u.hauptniederlassung :: u.betroffeneNiederlassungen
    | none =>
      match l.allgemeinerGerichtsstand with
      | some s => [s]
      | none =>
        match l.aufenthalt with
        | some s => [s]
        | none => begehungsorte83c l

theorem jnBegehungsortNurSubsidiaer (l : Lage83c) (s : Nat) (hu : l.unternehmen = none)
    (ha : l.allgemeinerGerichtsstand = some s) (hs : l.streitNachParagraph51 = true) (hv : l.andereVorschrift = false) :
    gerichte83c l = [s] := by
  simp [gerichte83c, hu, ha, hs, hv]

/-- Anschluss an `JN.Handelssachen`: Ein Wettbewerbsstreit (§ 51 Abs 2 Z 10), der keine Arbeitsrechtssache ist und nicht unter § 53
fällt, geht bei inländischem Unternehmen an dessen Gerichte. -/
theorem jnWettbewerbsstreitBeimUnternehmen (l : Lage83c) (klage : AustrianLawLean.Grundlagen.Datum) (u : Unternehmen)
    (hu : l.unternehmen = some u) :
    gerichte83c { l with streitNachParagraph51 := AustrianLawLean.JN.Handelssachen.erfuellt (.z10Wettbewerb false),
                         andereVorschrift := AustrianLawLean.JN.Handelssachen.vorParagraph53 klage (.z10Wettbewerb false) }
      = u.hauptniederlassung :: u.betroffeneNiederlassungen := by
  simp [gerichte83c, AustrianLawLean.JN.Handelssachen.erfuellt, AustrianLawLean.JN.Handelssachen.vorParagraph53, hu]

/-- Anschluss an § 53: Bei der Verletzung eines gewerblichen Schutzrechts (Klage ab 2014) besteht eine andere gesetzliche
Vorschrift, und § 83c gibt keinen Gerichtsstand. -/
theorem jnSchutzrechtGehtParagraph83cVor (l : Lage83c) :
    gerichte83c { l with andereVorschrift := AustrianLawLean.JN.Handelssachen.vorParagraph53 ⟨2014, 1, 1⟩ (.z9 false true) } = [] := by
  have h : AustrianLawLean.JN.Handelssachen.vorParagraph53 ⟨2014, 1, 1⟩ (.z9 false true) = true := by decide
  simp [gerichte83c, h]

/-- Ergebnis des § 83c Abs 2. -/
inductive Streitgenossen where
  /-- Die Beklagten können gemeinsam vor jedem dieser Gerichte geklagt werden. -/
  | vor (gerichte : List Nat)
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- § 83c Abs 2: Sind die Voraussetzungen des § 11 ZPO gegeben, können mehrere Beklagte vor jedem der für sie begründeten Gerichte
gemeinsam geklagt werden. `nicht`: die Voraussetzungen fehlen; `offen`: sie stehen nicht fest.
@key p83c/abs2 -/
def streitgenossen83c (voraussetzungenDesParagraph11 : Wertung) (gerichteJeBeklagten : List (List Nat)) : Streitgenossen :=
  match voraussetzungenDesParagraph11 with
  | .ja => .vor gerichteJeBeklagten.flatten.eraseDups
  | .nein => .nicht
  | .offen => .offen

/-! ## § 84: Lage der Sache -/

/-- § 84 Abs 1: Liegt die Sache in mehreren Sprengeln, wählt der Kläger (Satz 1); ‚Gleiches gilt‘ für die Gerichte, die wegen der
Grenzen zweifelhaft sind (Satz 2). Beide Gruppen stehen zur Wahl, ohne Doppelte.
@key p84/abs1/satz1
@key p84/abs1/satz2 -/
def wahlNachLage (gelegenIn zweifelhaft : List Nat) : List Nat := (gelegenIn ++ zweifelhaft).eraseDups

/-- § 84 Abs 2: Werden mehrere Ansprüche verbunden, die nach der Lage der Sache vor verschiedene Gerichte gehören, kann die Klage bei
jedem davon erhoben werden.
@key p84/abs2 -/
def verbundeneAnsprueche (gerichteJeAnspruch : List (List Nat)) : List Nat := gerichteJeAnspruch.flatten.eraseDups

theorem jnAusschliesslicherGerichtsstandBeispiele :
    gerichtsstandJustizperson (.gerichtshofsvorsteherInEigenerSache [2, 3]) = some [2, 3] ∧
      gerichtsstandJustizperson .keine = none ∧ wasserrechtsStoerung true true 1 = some 1 ∧
      wasserrechtsStoerung true false 1 = none ∧ wasserrechtsStoerung false true 1 = none ∧
      bestandGerichtsstand true true 2 = some 2 ∧ bestandGerichtsstand true false 2 = none ∧
      bestandGerichtsstand false true 2 = none ∧ bestandVerfuegungen true 2 = some 2 ∧ bestandVerfuegungen false 2 = none ∧
      gerichtsstandKurator (.gemeinsamerKurator 4) = some 4 ∧ gerichtsstandKurator (.teilschuldverschreibung 5) = some 5 ∧
      gerichtsstandKurator .sonstige = none ∧ vereinbarungZulaessig (.kurator .sonstige) = .nichtGeregelt ∧
      vereinbarungZulaessig (.kurator (.teilschuldverschreibung 5)) = .ausgeschlossen ∧
      vereinbarungZulaessig (.vereinigung true false true) = .ausgeschlossen ∧
      vereinbarungZulaessig (.vereinigung true false false) = .nichtGeregelt ∧
      vereinbarungZulaessig (.vereinigung false true true) = .nichtGeregelt ∧
      vereinigungsStreit true true false 6 = some 6 ∧ vereinigungsStreit true false true 6 = some 6 ∧
      vereinigungsStreit true false false 6 = none ∧ vereinigungsStreit false true true 6 = none ∧
      gerichte83c ⟨true, false, some ⟨1, [2]⟩, some 3, some 4, [5], false, []⟩ = [1, 2] ∧
      gerichte83c ⟨true, false, none, some 3, some 4, [5], false, []⟩ = [3] ∧
      gerichte83c ⟨true, false, none, none, some 4, [5], false, []⟩ = [4] ∧
      gerichte83c ⟨true, false, none, none, none, [5, 6], false, [7]⟩ = [5, 6] ∧
      gerichte83c ⟨true, false, none, none, none, [5], true, [5, 7]⟩ = [5, 7] ∧
      gerichte83c ⟨true, false, none, none, none, [], true, [7, 8]⟩ = [7, 8] ∧
      gerichte83c ⟨false, false, none, some 3, none, [], false, []⟩ = [] ∧
      gerichte83c ⟨true, true, none, some 3, none, [], false, []⟩ = [] ∧ streitgenossen83c .ja [[1], [2, 1]] = .vor [1, 2] ∧
      streitgenossen83c .nein [[1], [2]] = .nicht ∧ streitgenossen83c .offen [[1], [2]] = .offen ∧
      wahlNachLage [1, 2] [] = [1, 2] ∧ wahlNachLage [1, 2] [3] = [1, 2, 3] ∧ wahlNachLage [1] [1, 2] = [1, 2] ∧ wahlNachLage [1] [] = [1] ∧
      verbundeneAnsprueche [[1, 2], [2, 3]] = [1, 2, 3] := by decide

end AustrianLawLean.JN.AusschliesslicherGerichtsstand

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Geltung

/-!
# Verfahrensart und Prüfung der Zuständigkeit (§§ 40a bis 43 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 40a (`NOR12020818`), § 41 (`NOR40119946`), § 42 (`NOR12039777`), § 43 (`NOR40057866`).

§ 40a gilt seit 1. Mai 1983, § 41 seit 1. August 2010, § 42 seit 1. Jänner 1998, § 43 seit 1. Jänner 2005. Welche Fassung der §§ 42 und 43 gilt, bestimmt der Tag, an dem die Klage angebracht wurde (Art. XXXII Z 8 BGBl. I Nr. 140/1997, `NOR12160346`: nach dem 31. Dezember 1997 die neue). Zu § 42 rechnet das Modul auch die Fassung davor (`NOR12020820`): sie kennt die Ausnahme der Heilung nach § 104 nicht, und Abs 2 ist nicht auf Immunität beschränkt. Zu § 43 davor (`NOR12020821`): die Einrede ist die Einrede der Unzuständigkeit, und die fehlende inländische Gerichtsbarkeit gehört nicht zu § 43, sondern zu § 42.

Zitate:
* **§ 40a JN:**
  * § 40a Satz 1: „In welchem Verfahren eine Rechtssache zu behandeln und zu erledigen ist, richtet sich nicht nach der Bezeichnung durch die Partei, sondern nach dem Inhalt des Begehrens und des Vorbringens der Partei.“
  * § 40a Satz 2: „Ist zweifelhaft, welches Verfahren anzuwenden ist, so hat das Gericht darüber zu entscheiden; dieser Beschluß ist selbständig anfechtbar.“
* **§ 41 JN:**
  * § 41 Abs 1: „Sobald eine Rechtssache der streitigen oder freiwilligen Gerichtsbarkeit bei einem Gerichte anhängig wird, hat dasselbe seine Zuständigkeit von amtswegen zu prüfen.“
  * § 41 Abs 2: „Diese Prüfung erfolgt in bürgerlichen Streitsachen auf Grund der Angaben des Klägers, dafern diese nicht dem Gerichte bereits als unrichtig bekannt sind.“
  * § 41 Abs 3 Satz 1: „In nicht streitigen bürgerlichen Rechtssachen jedoch, ferner im Executionsverfahren, sowie bei Erlassung einstweiliger Verfügungen und bei Eröffnung eines Insolvenzverfahrens hat das Gericht, ohne an die Angaben der Parteien gebunden zu sein, die für die Zuständigkeit maßgebenden Verhältnisse von amtswegen zu untersuchen.“
  * § 41 Abs 3 Satz 2: „Es kann zu diesem Zwecke von den Betheiligten alle nöthigen Aufklärungen fordern.“
* **§ 42 JN:**
  * § 42 Abs 1 Satz 1: „Ist die anhängig gewordene Rechtssache der inländischen Gerichtsbarkeit oder doch den ordentlichen Gerichten entzogen, so hat das angerufene Gericht in jeder Lage des Verfahrens seine Unzuständigkeit und die Nichtigkeit des vorangegangenen Verfahrens sofort durch Beschluß auszusprechen; dies gilt nicht, wenn das Fehlen der inländischen Gerichtsbarkeit nach § 104 geheilt ist.“
  * § 42 Abs 1 Satz 2: „Das Gleiche hat seitens der Gerichte höherer Instanz zu geschehen, wenn der Mangel erst hier offenbar wird.“
  * § 42 Abs 2: „Ist eine Rechtssache auf Grund einer Immunität der inländischen Gerichtsbarkeit oder doch den ordentlichen Gerichten entzogen und wird ein solcher Mangel erst nach rechtskräftigem Abschluß des Verfahrens offenbar, so ist auf Antrag der obersten Verwaltungsbehörde vom Obersten Gerichtshof die Nichtigkeit des durchgeführten gerichtlichen Verfahrens auszusprechen.“
  * § 42 Abs 3: „Ein Ausspruch im Sinne des Absatzes 1 und 2 kann nicht erfolgen, wenn demselben in Ansehung des Grundes der Nichtigkeit eine von demselben oder von einem anderen Gerichte gefällte, noch bindende Entscheidung entgegensteht.“
  * § 42 Abs 4: „Die Bestimmungen des Absatzes 1 und 3 haben auch Anwendung zu finden, wenn eine Angelegenheit, welche einen Gegenstand der freiwilligen Gerichtsbarkeit nicht bildet, im Verfahren außer Streitsachen bei Gericht anhängig gemacht wurde.“
* **§ 43 JN:**
  * § 43 Abs 1 Satz 1: „Hält sich das angerufene Gericht aus anderen als den im §.“
  * § 43 Abs 1 Satz 2: „42 angeführten Gründen für unzuständig (§.“
  * § 43 Abs 1 Satz 3: „41, Absatz 2), so ist die Klage von amtswegen zurückzuweisen.“
  * § 43 Abs 1 Satz 4: „Sobald jedoch über die Klage die Tagsatzung zur mündlichen Verhandlung bestimmt, die Beantwortung der Klage aufgetragen oder ein bedingter Zahlungsbefehl erlassen worden ist, kann sich das Gericht nur dann für unzuständig erklären, wenn“
  * § 43 Abs 1 Z 1: „der Beklagte rechtzeitig die Einrede des Fehlens der sachlichen oder örtlichen Zuständigkeit erhebt;“
  * § 43 Abs 1 Z 2: „der Umstand noch nicht geheilt ist (§ 104), daß entweder die inländische Gerichtsbarkeit fehlt oder das Gericht nach den Bestimmungen des gegenwärtigen Gesetzes selbst durch ausdrückliche Vereinbarung der Parteien für die betreffende Rechtssache nicht sachlich oder örtlich zuständig gemacht werden kann.“
  * § 43 Abs 2: „Dieser Ausspruch erfolgt mittels Beschluss.“
  * § 43 Abs 3 Satz 1: „Wenn über die Streitsache der Einzelrichter eines Gerichtshofes zu entscheiden hat (§ 7a), kann die Einrede der Unzuständigkeit nicht darauf gestützt werden, daß für die Streitsache ein anderer Gerichtshof sachlich zuständig ist.“
  * § 43 Abs 3 Satz 2: „Ebenso kann in Streitsachen, die vor ein Bezirksgericht gehören, die Einrede der Unzuständigkeit nicht darauf gestützt werden, daß für die Streitsache ein anderes Bezirksgericht sachlich zuständig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

1. § 43 Abs 1 Satz 1 bis 3 ist wegen der Schreibweise ‚§. 42‘ und ‚§. 41, Absatz 2‘ in drei Teile zerlegt; inhaltlich ist es ein Satz.
2. § 43 Abs 1 nach Anberaumung der Tagsatzung: Z 1 und Z 2 sind Alternativen (‚entweder … oder‘ in Z 2; zwischen Z 1 und Z 2 fehlt
   das Bindewort, sie stehen nach ‚wenn‘ als selbständige Fälle).
3. § 42 Abs 1: die Heilung nach § 104 nimmt nur das Fehlen der inländischen Gerichtsbarkeit aus, nicht das Fehlen des Rechtswegs.

## Rechtsprechung

Abfragen ‚JN §40a‘ (41), ‚JN §41‘ (62), ‚JN §42‘ (143), ‚JN §43‘ (32 Treffer), Justiz mit Text, 23. Dezember 2026; bei mehr als zehn
Treffern die ersten dreißig gelesen. VwGH und VfGH: nicht abgefragt.
* § 40a, OGH **RS0046265**: »Wenn eine Partei allerdings die Wahl zwischen Verfahrensarten hat, kommt es in erster Linie auf die
  Bezeichnung der Partei oder auf vergleichbare Umstände an«. Im Modell die Angabe zum Wahlrecht.
* § 40a, OGH **RS0116390**: »Ein in der falschen Verfahrensart gestelltes Rechtsschutzgesuch ist nicht zurückzuweisen, sondern
  umzudeuten und im richtigen Verfahren zu behandeln.« **RS0116776**: »Das anzuwendende Verfahren ist zweifelhaft, wenn die
  verfehlte Verfahrenswahl nicht völlig unbeabsichtigt war.«
* § 41, OGH **RS0046200**: »Die Bestimmung des § 41 Abs 2 JN gilt nur für die amtswegige Prüfung der Zuständigkeit durch das Gericht
  vor Anberaumung einer Tagsatzung.« **RS0056159**: bei doppelrelevanten Tatsachen ist »nur von den Klagebehauptungen auszugehen«.
* § 42 Abs 3, OGH **RS0046234**: die Rechtsfolgen »gelten nach Lehre und Rechtsprechung für alle Prozesshindernisse.« **RS0114196**:
  die Bindung setzt keine Bejahung im Spruch voraus.
* § 43, OGH **RS0039948**: »Eine prorogable Unzuständigkeit darf vom Gericht, an das gemäß § 261 Abs 6 ZPO überwiesen wurde, gar
  nicht mehr berücksichtigt werden.« **RS0119313**: ohne Einrede der örtlichen Unzuständigkeit ist diese nach Verhandlung geheilt.

## Annahmen

Ob eine Einrede rechtzeitig war, ob ein Mangel geheilt ist, ob eine Unzuständigkeit prorogabel ist und welches Gericht angerufen wurde
(für § 43 Abs 3), wird eingegeben. Die Änderungen des § 43 zwischen 1998 und 2004 sind nicht gelesen; für Klagen ab 1998 rechnet das Modul
den heutigen Text.

## Nicht modelliert

§ 104 selbst (Modul zu den §§ 104 und 104a), § 261 ZPO, die ZPO-Folgen der Nichtigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40a bis 43 JN, OGH RS0046265, RS0116390, RS0116776, RS0046200, RS0056159, RS0046234, RS0114196, RS0039948, RS0119313 | `jn42_nichtigkeit_in_jeder_lage`, `jn43_nach_ladung_nur_einrede`

namespace AustrianLawLean.JN.Zustaendigkeitspruefung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 40a: Welches Verfahren -/

inductive Verfahrensart where
  | streitig
  | ausserstreitig
  | exekution
  | insolvenz
  deriving DecidableEq, Repr

/-- Ergebnis: eine Art, oder Zweifel, über den mit selbständig anfechtbarem Beschluss zu entscheiden ist. -/
inductive Verfahrenswahl where
  | zu (art : Verfahrensart)
  | zweifelhaftMitAnfechtbaremBeschluss
  deriving DecidableEq, Repr

/-- § 40a: Maßgebend ist der Inhalt, nicht die Bezeichnung; nur bei Wahlrecht zwischen den Arten gilt die Wahl (RS0046265).
    `inhalt = none` heißt: nach Inhalt zweifelhaft.
    @key p40a/t1/satz1
    @key p40a/t1/satz2 -/
def verfahrenswahl (inhalt : Option Verfahrensart) (wahlrecht : Bool) (bezeichnung : Verfahrensart) : Verfahrenswahl :=
  if wahlrecht then .zu bezeichnung
  else match inhalt with
    | some a => .zu a
    | none => .zweifelhaftMitAnfechtbaremBeschluss

/-! ## § 41: Prüfung von Amts wegen -/

/-- Worauf das Gericht die Prüfung stützt. -/
inductive Pruefungsgrundlage where
  | angabenDesKlaegers
  | muendlicheVerhandlung
  | eigeneUntersuchung
  deriving DecidableEq, Repr

/-- Die Art der Sache für die Prüfung nach § 41. -/
inductive Pruefsache where
  | streitig
  | ausserstreitig
  | exekution
  | einstweiligeVerfuegung
  | insolvenzeroeffnung
  deriving DecidableEq, Repr

/-- § 41 Abs 1 bis 3: Grundlage der Prüfung. Im Streitverfahren die Angaben des Klägers, solange nicht schon als unrichtig bekannt und
    die Tagsatzung nicht anberaumt ist (RS0046200); doppelrelevante Tatsachen bleiben bei den Klagebehauptungen (RS0056159).
    @key p41/abs1
    @key p41/abs2
    @key p41/abs3/satz1 -/
def pruefungsgrundlage (sache : Pruefsache) (angabenBekanntUnrichtig tagsatzungAnberaumt doppelrelevant : Bool) : Pruefungsgrundlage :=
  match sache with
  | .streitig =>
    if doppelrelevant then .angabenDesKlaegers
    else if tagsatzungAnberaumt then .muendlicheVerhandlung
    else if angabenBekanntUnrichtig then .eigeneUntersuchung else .angabenDesKlaegers
  | .ausserstreitig | .exekution | .einstweiligeVerfuegung | .insolvenzeroeffnung => .eigeneUntersuchung

/-- § 41 Abs 3 Satz 2: Aufklärungen dürfen die Beteiligten dort gefragt werden, wo das Gericht selbst untersucht.
    @key p41/abs3/satz2 -/
def aufklaerungenForderbar (sache : Pruefsache) : Bool := sache != .streitig

/-! ## § 42: Entzogene Rechtssachen -/

inductive Entzug where
  | inlaendischeGerichtsbarkeit
  | ordentlicheGerichte
  deriving DecidableEq, Repr

structure Lage42 where
  /-- Der Tag, an dem die Klage oder der Antrag angebracht wurde. -/
  klageAm : Datum
  entzug : Entzug
  geheiltNach104 : Wertung
  wegenImmunitaet : Bool
  verfahrenRechtskraeftigBeendet : Bool
  antragDerObersterVerwaltungsbehoerde : Bool
  bindendeEntscheidungUeberDenGrund : Wertung

inductive Ausspruch42 where
  | unzustaendigUndNichtig
  | nichtigDurchOGH
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- Wie die Heilung nach § 104 wirkt: nur beim Fehlen der inländischen Gerichtsbarkeit, und erst bei Klagen nach dem 31. Dezember 1997. -/
def heilungNimmtAus (l : Lage42) : Wertung :=
  if !JN.Geltung.angebrachtNachWgn1997 l.klageAm || l.entzug != .inlaendischeGerichtsbarkeit then .nein else l.geheiltNach104

/-- § 42 Abs 1 bis 3. Während des Verfahrens spricht das angerufene Gericht (auch das höhere) aus; nach Rechtskraft nur noch der OGH
    auf Antrag, bei Klagen ab 1998 nur bei Immunität. Eine bindende Entscheidung sperrt (RS0046234: gilt für alle Prozesshindernisse).
    @key p42/abs1/satz1
    @key p42/abs1/satz2
    @key p42/abs2
    @key p42/abs3 -/
def ausspruch42 (l : Lage42) : Ausspruch42 :=
  match l.bindendeEntscheidungUeberDenGrund with
  | .ja => .keiner
  | .offen => .offen
  | .nein =>
    if l.verfahrenRechtskraeftigBeendet then
      if l.antragDerObersterVerwaltungsbehoerde && (l.wegenImmunitaet || !JN.Geltung.angebrachtNachWgn1997 l.klageAm) then .nichtigDurchOGH else .keiner
    else match heilungNimmtAus l with
      | .ja => .keiner
      | .nein => .unzustaendigUndNichtig
      | .offen => .offen

/-- § 42 Abs 4: Abs 1 und 3 gelten auch, wenn eine Angelegenheit, die nicht zur freiwilligen Gerichtsbarkeit gehört, im Außerstreitverfahren
    anhängig gemacht wurde.
    @key p42/abs4 -/
def abs4Anwendbar (imAusserstreitverfahren gehoertZurFreiwilligen : Bool) : Bool := imAusserstreitverfahren && !gehoertZurFreiwilligen

/-! ## § 43: Sonstige Unzuständigkeit -/

/-- Der Mangel, um den es geht. -/
inductive Mangel where
  | inlaendischeGerichtsbarkeit
  | prorogabel
  | unprorogabel
  deriving DecidableEq, Repr

/-- Was das Verfahren schon erreicht hat. -/
inductive Stadium where
  | vorLadung
  | tagsatzungBestimmt
  | beantwortungAufgetragen
  | bedingterZahlungsbefehl
  deriving DecidableEq, Repr

/-- Die Gerichte, zwischen denen § 43 Abs 3 die Einrede der sachlichen Unzuständigkeit ausschließt. -/
inductive Anrufung where
  | einzelrichterEinesGerichtshofs (andererGerichtshofZustaendig : Bool)
  | bezirksgericht (anderesBezirksgerichtZustaendig : Bool)
  | sonst

/-- @key p43/abs3/satz1
    @key p43/abs3/satz2 -/
def sachlicheEinredeAusgeschlossen : Anrufung → Bool
  | .einzelrichterEinesGerichtshofs anderer => anderer
  | .bezirksgericht anderes => anderes
  | .sonst => false

structure Lage43 where
  mangel : Mangel
  stadium : Stadium
  einredeRechtzeitig : Bool
  geheilt : Wertung
  /-- Der Tag, an dem die Klage angebracht wurde. -/
  klageAm : Datum
  /-- Bei wem geklagt wurde, für den Ausschluss der Einrede nach Abs 3. -/
  anrufung : Anrufung

inductive Ausspruch43 where
  | klageZurueckweisen
  | unzustaendigErklaeren
  | nichtsMehr
  /-- Vor 1998 gehört die fehlende inländische Gerichtsbarkeit nicht zu § 43, sondern zu § 42. -/
  | nachParagraph42
  | offen
  deriving DecidableEq, Repr

/-- Sind Ladung, Beantwortungsauftrag oder Zahlungsbefehl schon ergangen? -/
def schonAngelaufen (s : Stadium) : Bool := s != .vorLadung

/-- § 43 Abs 1 bis 3: Vor der Ladung weist das Gericht die Klage von Amts wegen zurück; danach nur auf rechtzeitige Einrede (Z 1), die
    nicht nach Abs 3 ausgeschlossen ist, oder wenn der Mangel nicht geheilt ist und entweder die inländische Gerichtsbarkeit fehlt oder keine
    Vereinbarung helfen kann (Z 2). Bei Klagen vor 1998 ist die fehlende inländische Gerichtsbarkeit nicht Sache des § 43.
    @key p43/abs1/satz1
    @key p43/abs1/satz2
    @key p43/abs1/satz3
    @key p43/abs1/satz4
    @key p43/abs1/z1
    @key p43/abs1/z2 -/
def ausspruch43 (l : Lage43) : Ausspruch43 :=
  if !JN.Geltung.angebrachtNachWgn1997 l.klageAm && l.mangel == .inlaendischeGerichtsbarkeit then .nachParagraph42
  else if !schonAngelaufen l.stadium then .klageZurueckweisen
  else if l.einredeRechtzeitig && l.mangel != .inlaendischeGerichtsbarkeit && !sachlicheEinredeAusgeschlossen l.anrufung then
    .unzustaendigErklaeren
  else match l.mangel with
    | .prorogabel => .nichtsMehr
    | .inlaendischeGerichtsbarkeit | .unprorogabel => match l.geheilt with
      | .nein => .unzustaendigErklaeren
      | .ja => .nichtsMehr
      | .offen => .offen

/-- § 43 Abs 2: Der Ausspruch ergeht mit Beschluss.
    @key p43/abs2 -/
def formDesAusspruchs : Ausspruch43 → Option String
  | .klageZurueckweisen | .unzustaendigErklaeren => some "Beschluss"
  | .nichtsMehr | .nachParagraph42 | .offen => none

/-! ## Sätze -/

/-- Die Bezeichnung zählt ohne Wahlrecht nicht. -/
theorem jn40a_bezeichnung_egal (i : Option Verfahrensart) (a b : Verfahrensart) :
    verfahrenswahl i false a = verfahrenswahl i false b ∧ verfahrenswahl (some .exekution) true .ausserstreitig = .zu .ausserstreitig ∧
      verfahrenswahl none false .streitig = .zweifelhaftMitAnfechtbaremBeschluss := by
  exact ⟨rfl, by decide, by decide⟩

/-- Klageangaben nur vor der Ladung und solange nicht als unrichtig bekannt; außer Streit untersucht das Gericht selbst. -/
theorem jn41_grundlage :
    pruefungsgrundlage .streitig false false false = .angabenDesKlaegers ∧
      pruefungsgrundlage .streitig true false false = .eigeneUntersuchung ∧
      pruefungsgrundlage .streitig false true false = .muendlicheVerhandlung ∧
      pruefungsgrundlage .streitig true true true = .angabenDesKlaegers ∧
      pruefungsgrundlage .ausserstreitig false false false = .eigeneUntersuchung ∧
      pruefungsgrundlage .exekution false true false = .eigeneUntersuchung ∧
      aufklaerungenForderbar .insolvenzeroeffnung = true ∧ aufklaerungenForderbar .streitig = false := by decide

/-- Ein geheiltes Fehlen der inländischen Gerichtsbarkeit führt bei Klagen ab 1998 zu keinem Ausspruch; die Heilung hilft aber nicht beim
    Rechtsweg. Vor Rechtskraft entscheidet allein der Zustand, nicht die Instanz. -/
theorem jn42_nichtigkeit_in_jeder_lage :
    ausspruch42 ⟨⟨2026, 1, 1⟩, .inlaendischeGerichtsbarkeit, .ja, false, false, false, .nein⟩ = .keiner ∧
      ausspruch42 ⟨⟨1997, 12, 31⟩, .inlaendischeGerichtsbarkeit, .ja, false, false, false, .nein⟩ = .unzustaendigUndNichtig ∧
      ausspruch42 ⟨⟨2026, 1, 1⟩, .ordentlicheGerichte, .ja, false, false, false, .nein⟩ = .unzustaendigUndNichtig ∧
      ausspruch42 ⟨⟨2026, 1, 1⟩, .inlaendischeGerichtsbarkeit, .offen, false, false, false, .nein⟩ = .offen := by decide

/-- Nach Rechtskraft nur auf Antrag der obersten Verwaltungsbehörde, bei Klagen ab 1998 nur bei Immunität; eine bindende Entscheidung sperrt. -/
theorem jn42_nach_rechtskraft :
    ausspruch42 ⟨⟨2026, 1, 1⟩, .ordentlicheGerichte, .nein, true, true, true, .nein⟩ = .nichtigDurchOGH ∧
      ausspruch42 ⟨⟨2026, 1, 1⟩, .ordentlicheGerichte, .nein, false, true, true, .nein⟩ = .keiner ∧
      ausspruch42 ⟨⟨1997, 1, 1⟩, .ordentlicheGerichte, .nein, false, true, true, .nein⟩ = .nichtigDurchOGH ∧
      ausspruch42 ⟨⟨2026, 1, 1⟩, .ordentlicheGerichte, .nein, true, true, false, .nein⟩ = .keiner ∧
      ausspruch42 ⟨⟨2026, 1, 1⟩, .ordentlicheGerichte, .nein, false, false, false, .ja⟩ = .keiner ∧
      ausspruch42 ⟨⟨2026, 1, 1⟩, .ordentlicheGerichte, .nein, false, false, false, .offen⟩ = .offen ∧
      abs4Anwendbar true false = true ∧ abs4Anwendbar true true = false ∧ abs4Anwendbar false false = false := by decide

/-- Die heutige Fassung gilt für Klagen ab dem 1. Jänner 1998, für Klagen vom Tag davor die alte. -/
theorem jn42_stichtag :
    ausspruch42 ⟨⟨1998, 1, 1⟩, .inlaendischeGerichtsbarkeit, .ja, false, false, false, .nein⟩ = .keiner ∧
      ausspruch42 ⟨⟨1998, 1, 1⟩, .ordentlicheGerichte, .nein, false, true, true, .nein⟩ = .keiner ∧
      ausspruch42 ⟨⟨1997, 12, 31⟩, .ordentlicheGerichte, .nein, false, true, true, .nein⟩ = .nichtigDurchOGH := by decide

/-- Vor der Ladung wird zurückgewiesen; danach braucht eine prorogable Unzuständigkeit die rechtzeitige Einrede. -/
theorem jn43_nach_ladung_nur_einrede :
    ausspruch43 ⟨.prorogabel, .vorLadung, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .klageZurueckweisen ∧
      ausspruch43 ⟨.prorogabel, .tagsatzungBestimmt, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .nichtsMehr ∧
      ausspruch43 ⟨.prorogabel, .beantwortungAufgetragen, true, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .unzustaendigErklaeren ∧
      ausspruch43 ⟨.prorogabel, .bedingterZahlungsbefehl, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .nichtsMehr := by decide

/-- Unprorogabel und fehlende Gerichtsbarkeit: ungeheilt noch nachher, geheilt nicht; die Einrede allein hilft bei der
    Gerichtsbarkeit nicht (Z 1 nennt nur sachliche und örtliche Zuständigkeit). -/
theorem jn43_heilung :
    ausspruch43 ⟨.unprorogabel, .tagsatzungBestimmt, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .unzustaendigErklaeren ∧
      ausspruch43 ⟨.unprorogabel, .tagsatzungBestimmt, false, .ja, ⟨2026, 1, 1⟩, .sonst⟩ = .nichtsMehr ∧
      ausspruch43 ⟨.unprorogabel, .tagsatzungBestimmt, false, .offen, ⟨2026, 1, 1⟩, .sonst⟩ = .offen ∧
      ausspruch43 ⟨.inlaendischeGerichtsbarkeit, .tagsatzungBestimmt, true, .ja, ⟨2026, 1, 1⟩, .sonst⟩ = .nichtsMehr ∧
      ausspruch43 ⟨.inlaendischeGerichtsbarkeit, .tagsatzungBestimmt, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .unzustaendigErklaeren ∧
      formDesAusspruchs .klageZurueckweisen = some "Beschluss" ∧ formDesAusspruchs .nichtsMehr = none := by decide

/-- Abs 3 sperrt die Einrede der sachlichen Unzuständigkeit, wenn nur ein anderes gleiches Gericht zuständig wäre. -/
theorem jn43_abs3_sperrt_einrede :
    ausspruch43 ⟨.prorogabel, .tagsatzungBestimmt, true, .nein, ⟨2026, 1, 1⟩, .bezirksgericht true⟩ = .nichtsMehr ∧
      ausspruch43 ⟨.prorogabel, .tagsatzungBestimmt, true, .nein, ⟨2026, 1, 1⟩, .einzelrichterEinesGerichtshofs true⟩ = .nichtsMehr ∧
      ausspruch43 ⟨.prorogabel, .tagsatzungBestimmt, true, .nein, ⟨2026, 1, 1⟩, .bezirksgericht false⟩ = .unzustaendigErklaeren := by
  decide

/-- Bei Klagen vor 1998 führt die fehlende inländische Gerichtsbarkeit zu § 42, in jedem Stadium; ab 1998 nicht. -/
theorem jn43_alte_fassung_gerichtsbarkeit :
    ausspruch43 ⟨.inlaendischeGerichtsbarkeit, .vorLadung, false, .nein, ⟨1997, 12, 31⟩, .sonst⟩ = .nachParagraph42 ∧
      ausspruch43 ⟨.inlaendischeGerichtsbarkeit, .tagsatzungBestimmt, false, .nein, ⟨1997, 12, 31⟩, .sonst⟩ = .nachParagraph42 ∧
      ausspruch43 ⟨.inlaendischeGerichtsbarkeit, .vorLadung, false, .nein, ⟨1998, 1, 1⟩, .sonst⟩ = .klageZurueckweisen ∧
      ausspruch43 ⟨.prorogabel, .tagsatzungBestimmt, true, .nein, ⟨1997, 12, 31⟩, .sonst⟩ = .unzustaendigErklaeren ∧
      formDesAusspruchs .nachParagraph42 = none := by decide

/-- Beim Einzelrichter des Gerichtshofs und beim Bezirksgericht hilft die Einrede nicht, wenn nur ein anderes gleiches Gericht
    sachlich zuständig wäre. -/
theorem jn43_gleiche_gerichte :
    sachlicheEinredeAusgeschlossen (.einzelrichterEinesGerichtshofs true) = true ∧
      sachlicheEinredeAusgeschlossen (.einzelrichterEinesGerichtshofs false) = false ∧
      sachlicheEinredeAusgeschlossen (.bezirksgericht true) = true ∧ sachlicheEinredeAusgeschlossen (.bezirksgericht false) = false ∧
      sachlicheEinredeAusgeschlossen .sonst = false := by decide

end AustrianLawLean.JN.Zustaendigkeitspruefung

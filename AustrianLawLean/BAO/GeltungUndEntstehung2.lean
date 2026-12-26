import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Geltung der BAO und Entstehung des Abgabenanspruchs (§§ 0, 2, 2a, 3a, 4, 5 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 0 (`NOR30007067`),
§ 2 (`NOR40218794`), § 2a (`NOR40149203`), § 3a (`NOR40104624`), § 4 (`NOR40218796`), § 5 (`NOR12043776`).

Zitate:
* **§ 2 BAO:** „Die Bestimmungen dieses Bundesgesetzes gelten, soweit sie hierauf nicht unmittelbar anwendbar sind und
  nicht anderes bestimmt ist, sinngemäß in Angelegenheiten“ (es folgt die Aufzählung:) „der von den Abgabenbehörden des
  Bundes zuzuerkennenden oder rückzufordernden bundesrechtlich geregelten“ „Beihilfen aller Art und“ „Erstattungen,
  Vergütungen und Abgeltungen von Abgaben und Beiträgen;“ „des Tabakmonopols, soweit Abgabenbehörden des Bundes aufgrund
  des Tabakmonopolgesetzes 1996, BGBl. Nr. 830/1995, behördliche Aufgaben zu besorgen haben;“ „der von den
  Abgabenbehörden der Länder und Gemeinden zuzuerkennenden oder rückzufordernden landesrechtlich geregelten Erstattungen
  von Abgaben;“ „der Rückforderungen (§ 241a).“
* **§ 2a BAO:** „Die Bestimmungen dieses Bundesgesetzes gelten sinngemäß im Verfahren vor den Verwaltungsgerichten,
  soweit sie im Verfahren der belangten Abgabenbehörde gelten.“ „In solchen Verfahren ist das
  Verwaltungsgerichtsverfahrensgesetz (VwGVG) nicht anzuwenden.“ „§ 54 VwGVG gilt jedoch sinngemäß für das Verfahren
  der Verwaltungsgerichte der Länder.“
* **§ 3a BAO:** „Für Landes- und Gemeindeabgaben gilt ergänzend zu § 3 Folgendes:“ „Mahngebühren (§ 227a) sind
  Nebengebühren (§ 3 Abs. 2 lit. d),“ „Nebenansprüche (§ 3 Abs. 1 und 2) sind Einnahmen der sie erhebenden
  Körperschaften öffentlichen Rechts.“
* **§ 4 Abs 1 BAO:** „Der Abgabenanspruch entsteht, sobald der Tatbestand verwirklicht ist, an den das Gesetz die
  Abgabepflicht knüpft.“
* **§ 4 Abs 2 BAO:** „Der Abgabenanspruch entsteht insbesondere“ „bei der Einkommensteuer und bei der
  Körperschaftsteuer“ „für die Vorauszahlungen mit Beginn des Kalendervierteljahres, für das die Vorauszahlungen zu
  entrichten sind, oder, wenn die Abgabepflicht erst im Lauf des Kalendervierteljahres begründet wird, mit der
  Begründung der Abgabepflicht;“ „für die zu veranlagende Abgabe mit Ablauf des Kalenderjahres, für das die Veranlagung
  vorgenommen wird, soweit nicht der Abgabenanspruch nach Z 1 schon früher entstanden ist, oder wenn die Abgabepflicht
  im Lauf eines Veranlagungszeitraumes erlischt, mit dem Zeitpunkt des Erlöschens der Abgabepflicht;“ „für
  Steuerabzugsbeträge im Zeitpunkt des Zufließens der steuerabzugspflichtigen Einkünfte;“ „bei sonstigen jährlich
  wiederkehrend zu entrichtenden Abgaben und Beiträgen mit dem Beginn des Kalenderjahres, für das die Abgabe (der
  Beitrag) erhoben wird.“
* **§ 4 Abs 3 und 4 BAO:** „In Abgabenvorschriften enthaltene Bestimmungen über den Zeitpunkt der Entstehung des
  Abgabenanspruches (der Steuerschuld) bleiben unberührt.“ „Der Zeitpunkt der Festsetzung und der Fälligkeit einer
  Abgabe ist ohne Einfluß auf die Entstehung des Abgabenanspruches.“
* **§ 5 BAO:** „Soweit der Zeitpunkt des Todes einer Person nach den Abgabenvorschriften für die Entstehung, den Umfang
  oder den Wegfall eines Abgabenanspruches von Bedeutung ist, gilt als Todestag“ „im Fall der Todeserklärung der im
  gerichtlichen Beschluß als Tag des vermuteten Todes und“ „im Fall der Beweisführung des Todes der im gerichtlichen
  Beschluß als bewiesener Todestag oder nicht überlebter Tag“ „angegebene Zeitpunkt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 0 trägt Titel und Fundstellen der Novellen und keinen Normtext. § 323c BAO (Frühjahr 2020) unterbrach nur Fristen im
ordentlichen Rechtsmittelverfahren und ändert an diesen Bestimmungen nichts.

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §4 Abs1" --gericht Vwgh --text` (183 Treffer, die ersten zehn gelesen). Zu §§ 2, 2a, 3a und 5 nicht gesucht.
* **VwGH Ra 2023/13/0132** (ECLI:AT:VWGH:2023:RA2023130132.L02): »Der Abgabenanspruch entsteht bereits mit der
  Tatbestandsverwirklichung (§ 4 Abs. 1 BAO). Davon zu unterscheiden ist aber der Abgabenzahlungsanspruch, das ist die
  Verpflichtung einen Abgabenbetrag bestimmter Höhe bis zu einem bestimmten Zeitpunkt zu entrichten.« Das Modell
  rechnet nur den Abgabenanspruch.
* **VwGH Ra 2026/15/0065** (ECLI:AT:VWGH:2026:RA2026150065.L02): »Nach diesem sogenannten Grundsatz der
  Zeitbezogenheit der Abgaben ist also die im Zeitpunkt (Zeitraum) der Entstehung des Abgabenanspruches geltende
  Rechtslage heranzuziehen« (Grundsatz der Zeitbezogenheit).
* **VwGH Ra 2024/15/0073** (ECLI:AT:VWGH:2025:RA2024150073.L03): »sind rückwirkende Rechtsgeschäfte ungeachtet ihrer
  zivil- oder unternehmensrechtlichen Zulässigkeit für den Bereich des Steuerrechtes nicht anzuerkennen« Das Modell
  rechnet den Tag der Tatbestandsverwirklichung; ein rückwirkendes Geschäft ist keine Eingabe.

## Befunde

* **Der Zeitpunkt der Festsetzung ändert nichts am Entstehen (`bao_festsetzung_ohne_einfluss`).**
* **Die Veranlagung verschiebt die Vorauszahlungen nicht (`bao_veranlagung_rest`):** Was als Vorauszahlung schon
  entstanden ist, entsteht zum Jahresende nicht noch einmal; zum Jahresende entsteht nur der Rest.
* **Kein Umkehrschluss (`bao_todestag_ohne_beschluss`):** Ohne Todeserklärung und ohne Beschluss über den Todesbeweis
  sagt § 5 nichts; das Modell gibt dann keinen Tag an.

**Annahmen:** Zeiten sind Tage (`AVG.Fristen.Tag`). Ein Anspruch, der „mit Ablauf“ eines Jahres entsteht, trägt den
31. Dezember (wie `BAO.Verjaehrung`). Ob ein Tatbestand verwirklicht ist, ist Eingabe.

## Nicht modelliert

* § 2, § 2a und § 3a werden nur so weit gerechnet, wie sie eine Fallunterscheidung tragen; was ‚sinngemäß‘ im Einzelnen
  heißt, entscheidet die jeweilige Vorschrift.
* § 4 Abs 2 lit b ist aufgehoben (BGBl. I Nr. 14/2013); die Entstehung der Verbrauchsteuern und anderer Abgaben regeln
  die Abgabenvorschriften (Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0, 2, 2a, 3a, 4, 5 BAO (Geltung, Entstehung des Abgabenanspruchs, Todestag) | `bao_festsetzung_ohne_einfluss`, `bao_vorauszahlung_beispiele`, `bao_veranlagung_rest`, `bao_todestag_ohne_beschluss`

namespace AustrianLawLean.BAO.GeltungUndEntstehung2

open AustrianLawLean.AVG.Fristen (Tag Datum tagNr)

/-! ## Geltung (§§ 2, 2a, 3a) -/

/-- Die Angelegenheiten des § 2.
    @key p2/lita/satz1
    @key p2/lita/z1
    @key p2/lita/z2
    @key p2/litb
    @key p2/litc
    @key p2/litd -/
inductive Angelegenheit where
  /-- lit a Z 1: bundesrechtlich geregelte Beihilfe, zuzuerkennen oder rückzufordern von Abgabenbehörden des Bundes. -/
  | bundesbeihilfe
  /-- lit a Z 2: bundesrechtliche Erstattung, Vergütung oder Abgeltung von Abgaben und Beiträgen. -/
  | bundeserstattung
  /-- lit b: Tabakmonopol; `aufgabe` heißt, die Abgabenbehörde des Bundes hat nach dem TabMG 1996 eine behördliche Aufgabe. -/
  | tabakmonopol (aufgabe : Bool)
  /-- lit c: landesrechtlich geregelte Erstattung von Abgaben durch Abgabenbehörden der Länder und Gemeinden. -/
  | landeserstattung
  /-- lit d: Rückforderung nach § 241a. -/
  | rueckforderung241a
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- Wie die BAO auf eine Angelegenheit wirkt. -/
inductive Wirkung where
  /-- § 2: Die BAO gilt sinngemäß. -/
  | sinngemaess
  /-- Die BAO ist schon unmittelbar anwendbar, § 2 braucht es nicht. -/
  | unmittelbar
  /-- Die Angelegenheit hat anderes bestimmt; § 2 ordnet nichts an. -/
  | anderesBestimmt
  /-- § 2 nennt die Angelegenheit nicht. -/
  | nichtNachParagraph2
  deriving DecidableEq, Repr

/-- § 2: sinngemäße Geltung, soweit nicht unmittelbar anwendbar und nichts anderes bestimmt ist.
    @key p2/t1/satz1 -/
def bao_wirkung (a : Angelegenheit) (unmittelbar anderesBestimmt : Bool) : Wirkung :=
  if unmittelbar then .unmittelbar
  else match a with
    | .andere | .tabakmonopol false => .nichtNachParagraph2
    | _ => if anderesBestimmt then .anderesBestimmt else .sinngemaess

/-- Je Buchstabe ein Fall; beim Tabakmonopol nur, wenn eine Behördenaufgabe besteht. -/
theorem bao_wirkung_beispiele :
    bao_wirkung .bundesbeihilfe false false = .sinngemaess ∧ bao_wirkung .bundeserstattung false false = .sinngemaess ∧
    bao_wirkung (.tabakmonopol true) false false = .sinngemaess ∧
    bao_wirkung (.tabakmonopol false) false false = .nichtNachParagraph2 ∧
    bao_wirkung .landeserstattung false false = .sinngemaess ∧ bao_wirkung .rueckforderung241a false false = .sinngemaess ∧
    bao_wirkung .andere false false = .nichtNachParagraph2 ∧ bao_wirkung .bundesbeihilfe true false = .unmittelbar ∧
    bao_wirkung .bundesbeihilfe false true = .anderesBestimmt := by
  decide

/-! Kopf des Gesetzes und aufgehobene Stelle.

@nicht-modelliert p0: Titel und Fundstellen der Novellen, kein Normtext.

@nicht-modelliert p4/abs2/lita/s1: Anmerkung, dass lit b durch BGBl. I Nr. 14/2013 aufgehoben ist. -/

/-! § 2a Satz 1.

@nicht-modelliert p2a/t1/satz1: sinngemäße Geltung vor den Verwaltungsgerichten, soweit die Bestimmung vor der
belangten Abgabenbehörde gilt; welche das ist, sagt die jeweilige Vorschrift. -/

/-- § 2a Satz 2 und 3: Das VwGVG ist nicht anzuwenden, ausgenommen § 54 VwGVG sinngemäß vor den Verwaltungsgerichten der
    Länder.
    @key p2a/t1/satz2
    @key p2a/t1/satz3 -/
def bao_vwgvg (paragraph54 landesverwaltungsgericht : Bool) : Bool := paragraph54 && landesverwaltungsgericht

/-- Nur § 54 VwGVG und nur vor einem Landesverwaltungsgericht. -/
theorem bao_vwgvg_beispiele :
    bao_vwgvg true true = true ∧ bao_vwgvg true false = false ∧ bao_vwgvg false true = false := by
  decide

/-- § 3a Z 1: Ist eine Mahngebühr eine Nebengebühr nach § 3 Abs 2 lit d? Für Landes- und Gemeindeabgaben ja; für
    Bundesabgaben sagt § 3a nichts (`none`).
    @key p3a/t1/satz1
    @key p3a/z1 -/
def bao_mahngebuehrNebengebuehr (landOderGemeinde : Bool) : Option Bool :=
  if landOderGemeinde then some true else none

/-- § 3a Z 2: Wem die Nebenansprüche zufließen: der sie erhebenden Körperschaft; für Bundesabgaben sagt § 3a nichts.
    @key p3a/z2 -/
def bao_nebenanspruchEinnahme (landOderGemeinde : Bool) (erhebend : Nat) : Option Nat :=
  if landOderGemeinde then some erhebend else none

/-- Land und Gemeinde: ja und die erhebende Körperschaft; Bund: nicht geregelt. -/
theorem bao_nebenansprueche_beispiele :
    bao_mahngebuehrNebengebuehr true = some true ∧ bao_mahngebuehrNebengebuehr false = none ∧
    bao_nebenanspruchEinnahme true 7 = some 7 ∧ bao_nebenanspruchEinnahme false 7 = none := by
  decide

/-! ## Entstehung des Abgabenanspruchs (§ 4) -/

/-- Abgaben nach § 4: der Zeitpunkt jeder Art. -/
inductive Anspruchsart where
  /-- Vorauszahlung zur Einkommen- oder Körperschaftsteuer für ein Kalendervierteljahr. -/
  | vorauszahlung (quartalsbeginn : Tag) (begruendung : Option Tag)
  /-- Zu veranlagende Einkommen- oder Körperschaftsteuer; `erloeschen`: die Abgabepflicht erlischt im Lauf des Jahres. -/
  | veranlagung (jahr : Nat) (erloeschen : Option Tag)
  /-- Steuerabzugsbetrag: Zufluss der Einkünfte. -/
  | abzugsteuer (zufluss : Tag)
  /-- Sonstige jährlich wiederkehrende Abgabe oder Beitrag für das Jahr. -/
  | jaehrlich (jahr : Nat)
  /-- Jeder andere Fall: die Verwirklichung des Tatbestands (Abs 1). -/
  | tatbestand (verwirklicht : Option Tag)
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und 2: der Tag, an dem der Anspruch entsteht. `sonderregel` ist eine Abgabenvorschrift über den Zeitpunkt
    (Abs 3); sie geht vor. Für die Abgabepflicht, die erst nach dem Vierteljahresbeginn begründet wird, zählt die
    Begründung. `none` heißt: Tatbestand noch nicht verwirklicht, oder der Tag des Erlöschens liegt nicht im Jahr der
    Veranlagung.
    @key p4/abs1
    @key p4/abs2/satz1
    @key p4/abs2/lita/satz1
    @key p4/abs2/lita/z1
    @key p4/abs2/lita/z2
    @key p4/abs2/lita/z3
    @key p4/abs2/litc
    @key p4/abs3 -/
def bao_entstehung (sonderregel : Option Tag) (a : Anspruchsart) : Option Tag :=
  match sonderregel with
  | some t => some t
  | none =>
    match a with
    | .vorauszahlung q b => some (match b with | some t => max q t | none => q)
    | .veranlagung j e =>
      match e with
      | none => some (tagNr j 12 31)
      | some t => if tagNr j 1 1 ≤ t ∧ t ≤ tagNr j 12 31 then some t else none
    | .abzugsteuer z => some z
    | .jaehrlich j => some (tagNr j 1 1)
    | .tatbestand t => t

/-- Vorauszahlung: Vierteljahresbeginn, bei späterer Begründung der Pflicht diese; Abzug beim Zufluss; jährlich
    wiederkehrende Abgabe am 1. Jänner; Veranlagung mit Jahresende oder beim Erlöschen der Pflicht; Sonderregel vor. -/
theorem bao_vorauszahlung_beispiele :
    bao_entstehung none (.vorauszahlung (tagNr 2026 4 1) none) = some (tagNr 2026 4 1) ∧
    bao_entstehung none (.vorauszahlung (tagNr 2026 4 1) (some (tagNr 2026 5 15))) = some (tagNr 2026 5 15) ∧
    bao_entstehung none (.vorauszahlung (tagNr 2026 4 1) (some (tagNr 2026 1 15))) = some (tagNr 2026 4 1) ∧
    bao_entstehung none (.veranlagung 2026 none) = some (tagNr 2026 12 31) ∧
    bao_entstehung none (.veranlagung 2026 (some (tagNr 2026 6 30))) = some (tagNr 2026 6 30) ∧
    bao_entstehung none (.veranlagung 2026 (some (tagNr 2026 1 1))) = some (tagNr 2026 1 1) ∧
    bao_entstehung none (.veranlagung 2026 (some (tagNr 2026 12 31))) = some (tagNr 2026 12 31) ∧
    bao_entstehung none (.veranlagung 2026 (some (tagNr 2025 12 31))) = none ∧
    bao_entstehung none (.veranlagung 2026 (some (tagNr 2027 1 1))) = none ∧
    bao_entstehung none (.abzugsteuer (tagNr 2026 3 3)) = some (tagNr 2026 3 3) ∧
    bao_entstehung none (.jaehrlich 2026) = some (tagNr 2026 1 1) ∧
    bao_entstehung none (.tatbestand none) = none ∧
    bao_entstehung (some (tagNr 2026 7 1)) (.jaehrlich 2026) = some (tagNr 2026 7 1) := by
  decide

/-- § 4 Abs 2 lit a Z 2: Zum Ablauf des Jahres (oder beim Erlöschen) entsteht die zu veranlagende Abgabe nur, soweit sie
    nicht nach Z 1 schon früher entstanden ist; Beträge in Cent.
    @key p4/abs2/lita/z2 -/
def bao_restVeranlagung (abgabe vorauszahlungen : Nat) : Nat := abgabe - vorauszahlungen

/-- Nur der Rest entsteht; sind die Vorauszahlungen höher, entsteht nichts Neues. -/
theorem bao_veranlagung_rest :
    bao_restVeranlagung 500000 300000 = 200000 ∧ bao_restVeranlagung 300000 300000 = 0 ∧
    bao_restVeranlagung 300000 300001 = 0 ∧ bao_restVeranlagung 300001 300000 = 1 := by
  decide

/-- § 4 Abs 4: Festsetzung und Fälligkeit ändern den Entstehungstag nicht.
    @key p4/abs4 -/
def bao_entstehungBeiFestsetzung (sonderregel : Option Tag) (a : Anspruchsart) (_festsetzung _faelligkeit : Option Tag) :
    Option Tag := bao_entstehung sonderregel a

/-- Zwei Festsetzungs- und Fälligkeitstage, derselbe Entstehungstag. -/
theorem bao_festsetzung_ohne_einfluss (s : Option Tag) (a : Anspruchsart) (f f' g g' : Option Tag) :
    bao_entstehungBeiFestsetzung s a f g = bao_entstehungBeiFestsetzung s a f' g' := rfl

/-! ## Todestag (§ 5) -/

/-- Wie der Tod festgestellt ist. -/
inductive Todesfeststellung where
  /-- lit a: Todeserklärung; der im Beschluss als Tag des vermuteten Todes angegebene Tag. -/
  | todeserklaerung (vermutet : Tag)
  /-- lit b: Beweisführung des Todes; bewiesener Todestag oder nicht überlebter Tag. -/
  | todesbeweis (tag : Tag)
  /-- Keines von beiden. -/
  | keinBeschluss
  deriving DecidableEq, Repr

/-- § 5: der Todestag, soweit er für Entstehung, Umfang oder Wegfall eines Abgabenanspruchs von Bedeutung ist.
    @key p5/t1/satz1
    @key p5/lita
    @key p5/litb
    @key p5/s1 -/
def bao_todestag (vonBedeutung : Bool) (f : Todesfeststellung) : Option Tag :=
  if vonBedeutung then
    match f with
    | .todeserklaerung t => some t
    | .todesbeweis t => some t
    | .keinBeschluss => none
  else none

/-- Ohne Beschluss sagt § 5 nichts; ohne Bedeutung für den Anspruch wird nichts fingiert. -/
theorem bao_todestag_ohne_beschluss :
    bao_todestag true .keinBeschluss = none ∧ bao_todestag false (.todeserklaerung 5) = none ∧
    bao_todestag true (.todeserklaerung 5) = some 5 ∧ bao_todestag true (.todesbeweis 9) = some 9 := by
  decide

end AustrianLawLean.BAO.GeltungUndEntstehung2

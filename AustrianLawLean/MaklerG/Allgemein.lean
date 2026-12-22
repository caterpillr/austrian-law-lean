import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MaklerG.Uebergang

/-!
# Makler: Begriff, Befugnisse, Rechte und Pflichten, Doppeltätigkeit (§§ 1 bis 5 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 1 (`NOR12038513`), § 2 (`NOR12038514`), § 3 (`NOR12038515`), § 4 (`NOR12038516`), § 5 (`NOR12038517`).

Zitate:
* **§ 1 MaklerG** (`NOR12038513`):
  * § 1: „Makler ist, wer auf Grund einer privatrechtlichen Vereinbarung (Maklervertrag) für einen Auftraggeber Geschäfte mit einem Dritten vermittelt, ohne ständig damit betraut zu sein.“
* **§ 2 MaklerG** (`NOR12038514`):
  * § 2 Abs 1: „Ohne ausdrückliche Vereinbarung ist der Makler nicht befugt, für den Auftraggeber das vermittelte Geschäft zu schließen oder Zahlungen vom Dritten entgegenzunehmen.“
  * § 2 Abs 2: „Der Auftraggeber kann, solange ihm der Dritte weder bekannt ist noch bekannt sein muß, Erklärungen zur Wahrung seiner Rechte an den Makler richten, wenn der Makler befugt ist, Erklärungen, die zum Abschluß des Vertrags mit dem Dritten führen können, mit Rechtswirkung für den Dritten entgegenzunehmen.“
* **§ 3 MaklerG** (`NOR12038515`):
  * § 3 Abs 1 Satz 1: „Der Makler hat die Interessen des Auftraggebers redlich und sorgfältig zu wahren.“
  * § 3 Abs 1 Satz 2: „Dies gilt auch, wenn er zugleich für den Dritten tätig ist.“
  * § 3 Abs 2: „Der Auftraggeber hat den Makler bei der Ausübung seiner Vermittlungstätigkeit redlich zu unterstützen und eine Weitergabe von mitgeteilten Geschäftsgelegenheiten zu unterlassen.“
  * § 3 Abs 3: „Makler und Auftraggeber sind verpflichtet, einander die erforderlichen Nachrichten zu geben.“
  * § 3 Abs 4 Satz 1: „Bei Verletzung der Pflichten nach den Abs. 1 bis 3 kann Schadenersatz verlangt werden.“
  * § 3 Abs 4 Satz 2: „Soweit dem Makler ein Provisionsanspruch zusteht, kann der Auftraggeber wegen Verletzung wesentlicher Pflichten auch eine Mäßigung nach Maßgabe der durch den Pflichtverstoß bedingten geringeren Verdienstlichkeit des Maklers verlangen.“
* **§ 4 MaklerG** (`NOR12038516`):
  * § 4 Abs 1: „Mangels anderer Vereinbarung ist der Makler nicht verpflichtet, sich um die Vermittlung zu bemühen.“
  * § 4 Abs 2: „Der Auftraggeber ist nicht verpflichtet, das angebahnte Geschäft zu schließen.“
* **§ 5 MaklerG** (`NOR12038517`):
  * § 5 Abs 1: „Der Makler darf ohne ausdrückliche Einwilligung des Auftraggebers nicht zugleich für den Dritten tätig werden oder von diesem eine Belohnung annehmen, wenn nicht für den betreffenden Geschäftszweig ein abweichender Gebrauch besteht.“
  * § 5 Abs 2 Satz 1: „Bei Zuwiderhandeln kann der Auftraggeber vom Makler die Herausgabe der unrechtmäßig empfangenen Belohnung und den Ersatz des diesen Betrag übersteigenden Schadens verlangen.“
  * § 5 Abs 2 Satz 2: „§ 3 Abs. 4 zweiter Satz bleibt unberührt.“
  * § 5 Abs 3 Satz 1: „Sobald der Makler als Doppelmakler tätig wird, hat er dies beiden Auftraggebern mitzuteilen.“
  * § 5 Abs 3 Satz 2: „Diese Mitteilungspflicht entfällt, wenn er den Umständen nach annehmen darf, daß seine Doppeltätigkeit den Auftraggebern bekannt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul rechnet die Maklereigenschaft, die Befugnisse des Maklers, die Pflichtverletzungen samt Schadenersatz und Mäßigung, die Bemühenspflicht und die Doppeltätigkeit. Unbestimmte Merkmale (Vermitteln, Redlichkeit, Sorgfalt, Erforderlichkeit, Wesentlichkeit, geringere Verdienstlichkeit) sind Wertungen. Dazu gehören zwei Bausteine, die mehrere Teile des Gesetzes brauchen: die Mitteilung des nur für eine Partei tätigen Maklers (§§ 17, 20 Abs 2) und das Verbot nachteiliger Abweichungen (§§ 18, 32, 40).

Die Funktionen mit einem Ergebnis für den konkreten Fall fragen den Tag des Maklervertrags ab (`Uebergang.nurAbStamm`): vor dem 1. 7. 1996 oder ohne Tag `offen`. Der Begriff (`istMakler`) und die Teilbausteine `maessigung`, `provisionNachMaessigung`, `schadenersatzVerlangbar`, `bemuehenPflicht`, `ansprueche52` und `abweichungWirksam` prüfen den Tag nicht; sie gelten nur für Verträge ab dem 1. 7. 1996.

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz, je erste zehn Treffer): § 1 (3), § 2 (2), § 3 (15), § 4 (0), § 5 (1). 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist. VwGH: nur zu §§ 1 und 26 (Ro 2025/15/0017), dort Versicherungsmakler (`MaklerG.Versicherungsmakler`). VfGH: G168/2024 nennt §§ 1 und 5, Gegenstand ist § 17a.

* **OGH RS0118755** (`ECLI:AT:OGH0002:2004:RS0118755`): »Der Makler ist ein Geschäftsvermittler. Die Vermittlungstätigkeit selbst entzieht sich einer gesetzlichen Definition, da die an sie zu stellenden Anforderungen je nach Geschäftszweig und Lage des Falls sehr variieren. Selbstverständlich ist, dass der Begriff "Vermitteln" bedeutet, zwei potentielle Vertragspartner zusammenzubringen und zum Geschäftsabschluss zu bewegen.« Das Modell führt ‚vermittelt‘ als Wertung.
* **OGH RS0115716** (`ECLI:AT:OGH0002:2001:RS0115716`): »Auf einen Kreditverschaffungsvertrag ist Maklerrecht anzuwenden.« Kreditvermittlung steht in `MaklerG.Personalkredit`.
* **OGH RS0118792** (`ECLI:AT:OGH0002:2004:RS0118792`): »§ 2 Abs 2 MaklerG ist eine auf den Fall der Doppelbeauftragung eines Maklers zugeschnittene Bestimmung.« und **OGH RS0118791** (`ECLI:AT:OGH0002:2004:RS0118791`): »§ 2 Abs 2 MaklerG stellt eine gesetzliche Vermutung auf, dass ein Makler unter bestimmten Voraussetzungen Erklärungsbote des Geschäftsherrn ist, dass also ihm zugehende Erklärungen eines Dritten Rechtswirkung für seinen Geschäftsherrn entfalten.«
* **OGH RS0109996** (`ECLI:AT:OGH0002:1998:RS0109996`): »Der Immobilienmakler ist Sachverständiger im Sinne des § 1299 ABGB.« Inhalt der Pflichten nach § 3, nicht gesondert modelliert.
* **OGH RS0109995** (`ECLI:AT:OGH0002:1998:RS0109995`): »Ähnlich der Vertragsstrafe gemäß § 1336 ABGB ist der Provisionsanspruch des Maklers bei schuldhafter Pflichtverletzung auch dann zu mäßigen, wenn kein Schade eingetreten ist.« Das Modell kennt bei der Mäßigung keinen Schaden (`maessigung`).
* **OGH RS0116638** (`ECLI:AT:OGH0002:2002:RS0116638`): »Hat der Makler seine Pflichten gegenüber dem Auftraggeber verletzt, kann bei Vorliegen auch der übrigen Voraussetzungen nach allgemeinen Grundsätzen Schadenersatz verlangt werden.« Das Modell verlangt für den Schadenersatz die übrigen Voraussetzungen als eigene Wertung.
* **OGH RS0111058** (`ECLI:AT:OGH0002:1998:RS0111058`): »Eine Mäßigung des Provisionsanspruches nach § 30b KSchG in Verbindung mit § 3 Abs 4 MaklerG hat nur dann zu erfolgen, wenn die Verdienstlichkeit des Maklers durch diesen Pflichtverstoß geringer als ohne diesen einzustufen ist« Entspricht Abs 4 Satz 2; `KSchG.Immobiliengeschaefte.maessigungMoeglich` ist aus `maessigung` definiert.
* **OGH RS0123712** (`ECLI:AT:OGH0002:2008:RS0123712`): »Aus § 3 Abs 1 in Verbindung mit § 5 Abs 3 MaklerG lässt sich ableiten, dass im Fall der zulässigen Doppelbeauftragung anders als im Fall der Einzelbeauftragung die beiden Maklerverträge dahin gehend zu interpretieren sind, dass der Makler zur Wahrung der Interessen der Auftraggeber lediglich im Rahmen des zu erwirkenden Interessenausgleichs verpflichtet ist.« Bei Doppelbeauftragung ist der Inhalt der Interessenwahrung der Interessenausgleich; die Frage, ob die Interessen gewahrt wurden, bleibt Wertung.
* **OGH RS0112587** (`ECLI:AT:OGH0002:1999:RS0112587`): »Aus der Lehre und der Judikatur ist eine besondere Nachforschungspflicht des Maklers nicht ableitbar.« Inhalt der Nachrichtenpflicht (Abs 3), nicht gesondert modelliert.
* **OGH RS0062688** (`ECLI:AT:OGH0002:1985:RS0062688`): »Grundsätzlich besteht kein Verbot der Doppelvertretung für Immobilienmakler.« Für die Immobilienmakler ist der abweichende Gebrauch des § 5 Abs 1 also regelmäßig gegeben; im Modell Eingabe.

**Gelesen, nicht einschlägig oder nicht im Modell:** RS0115514 und RS0127529 (Mäßigung nach § 30b KSchG, `KSchG.Immobiliengeschaefte`), RS0116465 und RS0127179 (Inhalt der Aufklärung), RW0001054 (OLG Linz, Entlohnung beim Kreditvermittlungsvertrag).

## Befunde

* **Ohne ausdrückliche Vereinbarung weder Abschluss noch Zahlung vom Dritten (`ohne_vereinbarung_keine_befugnis`); mit Vereinbarung sagt § 2 Abs 1 nichts.**
* **Mäßigung nur, soweit dem Makler eine Provision zusteht, die verletzte Pflicht wesentlich war und die Verdienstlichkeit deswegen geringer ist (`maessigung_braucht_alles`).**
* **Herausgabe und Schaden (§ 5 Abs 2): zusammen der höhere der beiden Beträge (`herausgabe_und_ersatz`).**

**Annahmen:** (1) Die Pflichten aus § 3 Abs 1 bis 3 werden je Partei als eine Wertung geführt. (2) § 5 Abs 1 spricht von ‚darf nicht‘; bei Einwilligung oder Gebrauch verneint das Modell das Verbot, sagt aber nichts über andere Schranken.

## Nicht modelliert

* @nicht-modelliert p4/abs2: Freiheit des Auftraggebers ohne eigene Rechenregel; die Folge einer Ablehnung für die Provision regeln § 6 (ohne Geschäft keine Provision, `MaklerG.Provision`) und § 15 (`MaklerG.Beendigung`).
* Die einzelnen Inhalte der Aufklärungspflicht nach § 3 Abs 3 (Rechtsprechung oben).

Keine Rechtsauskunft. Siehe README.

## Mutation

Stand 22. Dezember 2026, die bei der Review-Behebung geänderten Definitionen: 19 gültige Mutanten, 19 getötet; `einParteiMitteilungNoetig` mit einem Mutanten von Hand (getötet).
-/

-- Modultabelle: §§ 1–5 MaklerG, OGH RS0118755, RS0109995, RS0116638, RS0111058 | `ohne_vereinbarung_keine_befugnis`, `maessigung_braucht_alles`, `herausgabe_und_ersatz`, `doppeltaetigkeit_grenzen`

namespace AustrianLawLean.MaklerG.Allgemein

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Tatsache mit unbekanntem Stand als Wertung. -/
def ausTatsache : Option Bool → Wertung
  | none => .offen
  | some b => ofBool b

/-- Ergebnis der Regel ‚gilt, wenn‘ ohne Umkehrschluss: `ja` bleibt `ja`, alles andere ist nicht geregelt. -/
def nurWennFeststeht : Wertung → Wertung
  | .ja => .ja
  | _ => .offen

/-- @key p1/t1

    § 1: Makler ist, wer auf Grund einer privatrechtlichen Vereinbarung für einen Auftraggeber Geschäfte mit einem Dritten vermittelt, ohne ständig damit betraut zu sein. -/
def istMakler (privatrechtlicheVereinbarung : Option Bool) (vermitteltFuerAuftraggeber : Wertung) (staendigBetraut : Option Bool) : Wertung :=
  und (und (ausTatsache privatrechtlicheVereinbarung) vermitteltFuerAuftraggeber) (nicht (ausTatsache staendigBetraut))

/-- @key p2/abs1

    § 2 Abs 1: Ist der Makler befugt, für den Auftraggeber das Geschäft zu schließen oder Zahlungen vom Dritten entgegenzunehmen? Ohne ausdrückliche Vereinbarung `nein`, mit ihr `offen` (die Befugnis folgt aus der Vereinbarung). -/
def befugtZumAbschlussOderInkasso (vertrag : Option Datum) (ausdruecklicheVereinbarung : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (match ausdruecklicheVereinbarung with
    | some false => .nein
    | _ => .offen)

/-- @key p2/abs2

    § 2 Abs 2: Kann der Auftraggeber Erklärungen zur Wahrung seiner Rechte an den Makler richten? Solange der Dritte weder bekannt ist noch bekannt sein muss und der Makler befugt ist, abschlusserhebliche Erklärungen mit Wirkung für den Dritten entgegenzunehmen; sonst regelt die Bestimmung nichts. -/
def erklaerungAnMaklerMoeglich (vertrag : Option Datum) (dritterBekannt dritterMussBekanntSein : Option Bool) (maklerEmpfangsbefugt : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (nurWennFeststeht (und (und (nicht (ausTatsache dritterBekannt)) (nicht (ausTatsache dritterMussBekanntSein))) (ausTatsache maklerEmpfangsbefugt)))

/-- @key p3/abs1/satz1, p3/abs1/satz2, p3/abs2, p3/abs3

    Verletzt der Makler seine Pflichten aus § 3 Abs 1 (redliche und sorgfältige Interessenwahrung, auch als Doppelmakler) oder Abs 3 (erforderliche Nachrichten)? -/
def maklerPflichtVerletzt (vertrag : Option Datum) (interessenRedlichUndSorgfaeltigGewahrt erforderlicheNachrichtenGegeben : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (oder (nicht interessenRedlichUndSorgfaeltigGewahrt) (nicht erforderlicheNachrichtenGegeben))

/-- @key p3/abs2, p3/abs3

    Verletzt der Auftraggeber seine Pflichten aus § 3 Abs 2 (redliche Unterstützung, keine Weitergabe mitgeteilter Geschäftsgelegenheiten) oder Abs 3 (Nachrichten)? -/
def auftraggeberPflichtVerletzt (vertrag : Option Datum) (redlichUnterstuetzt : Wertung) (gelegenheitWeitergegeben : Option Bool) (erforderlicheNachrichtenGegeben : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (oder (oder (nicht redlichUnterstuetzt) (ausTatsache gelegenheitWeitergegeben)) (nicht erforderlicheNachrichtenGegeben))

/-- @key p3/abs4/satz1

    § 3 Abs 4 Satz 1 (RS0116638): Schadenersatz bei Verletzung der Pflichten nach Abs 1 bis 3, wenn auch die übrigen Voraussetzungen des Schadenersatzrechts vorliegen (Schaden, Verschulden, Ursächlichkeit; Wertung). -/
def schadenersatzVerlangbar (verletzung uebrigeVoraussetzungen : Wertung) : Wertung := und verletzung uebrigeVoraussetzungen

/-- @key p3/abs4/satz2, p5/abs2/satz2

    § 3 Abs 4 Satz 2 (nach § 5 Abs 2 Satz 2 von Herausgabe und Ersatz unberührt): Kann der Auftraggeber die Provision wegen Verletzung wesentlicher Pflichten mäßigen lassen? Nur soweit dem Makler ein Provisionsanspruch zusteht und die Verdienstlichkeit durch den Verstoß geringer ist. Ein Schaden ist nicht nötig (RS0109995). -/
def maessigung (provisionSteht wesentlichePflichtVerletzt verdienstlichkeitGeringer : Wertung) : Wertung :=
  und provisionSteht (und wesentlichePflichtVerletzt verdienstlichkeitGeringer)

/-- @key p3/abs4/satz2

    Der Betrag nach der Mäßigung: nie über der Provision; ohne Entscheidung über den Umfang `none`. -/
def provisionNachMaessigung (provision : Nat) (festgesetzterAbzug : Option Nat) : Option Nat :=
  festgesetzterAbzug.map fun a => provision - a

/-- @key p4/abs1, p14/abs1/satz2

    § 4 Abs 1 mit § 14 Abs 1 Satz 2 und § 27 Abs 2: Muss sich der Makler um die Vermittlung bemühen? Als Alleinvermittler und als Versicherungsmakler ja; sonst ohne andere Vereinbarung nein, mit ihr offen. -/
def bemuehenPflicht (alleinvermittlung versicherungsmakler andereVereinbarung : Option Bool) : Wertung :=
  if alleinvermittlung == some true || versicherungsmakler == some true then .ja
  else if alleinvermittlung == some false && versicherungsmakler == some false && andereVereinbarung == some false then .nein
  else .offen

/-- @key p5/abs1

    § 5 Abs 1: Ist es dem Makler verboten, auch für den Dritten tätig zu werden oder von ihm eine Belohnung anzunehmen? Verboten ohne ausdrückliche Einwilligung, wenn für den Geschäftszweig kein abweichender Gebrauch besteht. -/
def doppeltaetigkeitVerboten (vertrag : Option Datum) (ausdruecklicheEinwilligung : Option Bool) (abweichenderGebrauch : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (und (nicht (ausTatsache ausdruecklicheEinwilligung)) (nicht abweichenderGebrauch))

/-- Die Ansprüche des Auftraggebers bei Zuwiderhandeln (§ 5 Abs 2 Satz 1). -/
structure HerausgabeUndErsatz where
  herausgabe : Nat
  schadenUeberHerausgabe : Nat
  deriving DecidableEq, Repr

/-- @key p5/abs2/satz1

    § 5 Abs 2 Satz 1: Herausgabe der unrechtmäßig empfangenen Belohnung und Ersatz des diesen Betrag übersteigenden Schadens; `none`, solange nicht feststeht, dass verbotswidrig gehandelt wurde, oder wenn gar kein Verbot besteht. -/
def ansprueche52 (verboten : Wertung) (belohnung schaden : Nat) : Option HerausgabeUndErsatz :=
  match verboten with
  | .ja => some ⟨belohnung, schaden - belohnung⟩
  | _ => none

/-- @key p5/abs3/satz1, p5/abs3/satz2

    § 5 Abs 3: Muss der Makler beiden Auftraggebern mitteilen, dass er als Doppelmakler tätig ist? Ja, sobald er es ist, außer er darf nach den Umständen annehmen, dass die Doppeltätigkeit bekannt ist. Ohne Doppeltätigkeit regelt Abs 3 nichts. -/
def doppelmaklerMitteilungNoetig (vertrag : Option Datum) (alsDoppelmaklerTaetig : Option Bool) (darfBekanntheitAnnehmen : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (match alsDoppelmaklerTaetig with
    | some false => .offen
    | t => und (ausTatsache t) (nicht darfBekanntheitAnnehmen))

/-- @key p17/t1, p20/abs2

    §§ 17 und 20 Abs 2: Wird der Makler auftragsgemäß nur für eine Partei tätig, hat er das dem Dritten mitzuteilen; sonst regeln diese Bestimmungen nichts. -/
def einParteiMitteilungNoetig (vertrag : Option Datum) (auftragsgemaessNurEinePartei : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (nurWennFeststeht (ausTatsache auftragsgemaessNurEinePartei))

/-- Ist eine Abweichung von einer zwingenden Bestimmung zum Nachteil des geschützten Teils wirksam? Bei genannten Bestimmungen: nachteilig `nein`; über andere Abweichungen sagt die Bestimmung nichts (`offen`). Baustein für §§ 18, 32 und 40. -/
def abweichungWirksam (genannt : Bool) (nachteil : Wertung) : Wertung :=
  if genannt && nachteil == .ja then .nein else .offen

/-- Ohne ausdrückliche Vereinbarung ist der Makler weder zum Abschluss noch zum Inkasso befugt (§ 2 Abs 1). -/
theorem ohne_vereinbarung_keine_befugnis :
    befugtZumAbschlussOderInkasso (some ⟨2026, 3, 2⟩) (some false) = .nein ∧ befugtZumAbschlussOderInkasso (some ⟨2026, 3, 2⟩) (some true) = .offen ∧
    befugtZumAbschlussOderInkasso (some ⟨2026, 3, 2⟩) none = .offen := by
  decide

/-- Art 3 Abs 2: Vor dem 1. 7. 1996 oder ohne Vertragstag sagt das MaklerG zu diesen Fragen nichts. -/
theorem vertragstag_allgemein :
    befugtZumAbschlussOderInkasso (some ⟨1996, 6, 30⟩) (some false) = .offen ∧ befugtZumAbschlussOderInkasso none (some false) = .offen ∧
    befugtZumAbschlussOderInkasso (some ⟨1996, 7, 1⟩) (some false) = .nein ∧
    erklaerungAnMaklerMoeglich (some ⟨1996, 6, 30⟩) (some false) (some false) (some true) = .offen ∧
    maklerPflichtVerletzt (some ⟨1996, 6, 30⟩) .nein .ja = .offen ∧ auftraggeberPflichtVerletzt (some ⟨1996, 6, 30⟩) .nein (some false) .ja = .offen ∧
    doppeltaetigkeitVerboten (some ⟨1996, 6, 30⟩) (some false) .nein = .offen ∧ doppelmaklerMitteilungNoetig (some ⟨1996, 6, 30⟩) (some true) .nein = .offen ∧
    einParteiMitteilungNoetig (some ⟨1996, 6, 30⟩) (some true) = .offen := by
  decide

/-- § 1: alle Merkmale ja ergibt ja; ständige Betrauung, fehlende Vereinbarung oder fehlendes Vermitteln ergibt nein; ein unbekanntes Merkmal offen. -/
theorem makler_grenzfaelle :
    istMakler (some true) .ja (some false) = .ja ∧ istMakler (some true) .ja (some true) = .nein ∧
    istMakler (some false) .ja (some false) = .nein ∧ istMakler (some true) .nein (some false) = .nein ∧
    istMakler (some true) .ja none = .offen ∧ istMakler (some true) .offen (some false) = .offen := by
  decide

/-- § 2 Abs 2: nur wenn alle drei Voraussetzungen feststehen; sonst offen, nie nein. -/
theorem erklaerung_an_makler_grenzfaelle :
    erklaerungAnMaklerMoeglich (some ⟨2026, 3, 2⟩) (some false) (some false) (some true) = .ja ∧
    erklaerungAnMaklerMoeglich (some ⟨2026, 3, 2⟩) (some true) (some false) (some true) = .offen ∧
    erklaerungAnMaklerMoeglich (some ⟨2026, 3, 2⟩) (some false) (some true) (some true) = .offen ∧
    erklaerungAnMaklerMoeglich (some ⟨2026, 3, 2⟩) (some false) (some false) (some false) = .offen ∧
    erklaerungAnMaklerMoeglich (some ⟨2026, 3, 2⟩) none (some false) (some true) = .offen := by
  decide

/-- § 3: eine verletzte Pflicht genügt, beide Parteien. -/
theorem pflichtverletzung_grenzfaelle :
    maklerPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja .ja = .nein ∧ maklerPflichtVerletzt (some ⟨2026, 3, 2⟩) .nein .ja = .ja ∧ maklerPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja .nein = .ja ∧
    maklerPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja .offen = .offen ∧
    auftraggeberPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja (some false) .ja = .nein ∧ auftraggeberPflichtVerletzt (some ⟨2026, 3, 2⟩) .nein (some false) .ja = .ja ∧
    auftraggeberPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja (some true) .ja = .ja ∧ auftraggeberPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja (some false) .nein = .ja ∧
    auftraggeberPflichtVerletzt (some ⟨2026, 3, 2⟩) .ja none .ja = .offen := by
  decide

/-- § 3 Abs 4 Satz 1: Ohne die übrigen Voraussetzungen kein Schadenersatz. -/
theorem schadenersatz_grenzfaelle :
    schadenersatzVerlangbar .ja .ja = .ja ∧ schadenersatzVerlangbar .ja .nein = .nein ∧ schadenersatzVerlangbar .nein .ja = .nein ∧
    schadenersatzVerlangbar .ja .offen = .offen := by
  decide

/-- § 3 Abs 4 Satz 2: Mäßigung verlangt Provisionsanspruch, wesentliche Verletzung und geringere Verdienstlichkeit. -/
theorem maessigung_braucht_alles :
    maessigung .ja .ja .ja = .ja ∧ maessigung .nein .ja .ja = .nein ∧ maessigung .ja .nein .ja = .nein ∧ maessigung .ja .ja .nein = .nein ∧
    maessigung .ja .ja .offen = .offen := by
  decide

/-- § 3 Abs 4 Satz 2: Der gemäßigte Betrag übersteigt die Provision nie; ohne Entscheidung offen. -/
theorem nach_maessigung_hoechstens_provision (p a : Nat) :
    provisionNachMaessigung p none = none ∧ provisionNachMaessigung p (some a) = some (p - a) ∧ p - a ≤ p := by
  exact ⟨rfl, rfl, Nat.sub_le p a⟩

/-- § 4 Abs 1: Bemühen als Alleinvermittler oder Versicherungsmakler, sonst ohne andere Vereinbarung nicht. -/
theorem bemuehen_grenzfaelle :
    bemuehenPflicht (some false) (some false) (some false) = .nein ∧ bemuehenPflicht (some true) (some false) (some false) = .ja ∧
    bemuehenPflicht (some false) (some true) (some false) = .ja ∧ bemuehenPflicht (some false) (some false) (some true) = .offen ∧
    bemuehenPflicht (some false) (some false) none = .offen ∧ bemuehenPflicht none (some false) (some false) = .offen ∧
    bemuehenPflicht (some false) none (some false) = .offen := by
  decide

/-- § 5 Abs 1: Verbot nur ohne Einwilligung und ohne Gebrauch. -/
theorem doppeltaetigkeit_grenzen :
    doppeltaetigkeitVerboten (some ⟨2026, 3, 2⟩) (some false) .nein = .ja ∧ doppeltaetigkeitVerboten (some ⟨2026, 3, 2⟩) (some true) .nein = .nein ∧
    doppeltaetigkeitVerboten (some ⟨2026, 3, 2⟩) (some false) .ja = .nein ∧ doppeltaetigkeitVerboten (some ⟨2026, 3, 2⟩) none .nein = .offen ∧
    doppeltaetigkeitVerboten (some ⟨2026, 3, 2⟩) (some false) .offen = .offen := by
  decide

/-- § 5 Abs 2: Herausgabe und übersteigender Schaden ergeben zusammen den höheren der beiden Beträge. -/
theorem herausgabe_und_ersatz (b s : Nat) :
    ansprueche52 .ja b s = some ⟨b, s - b⟩ ∧ b + (s - b) = max b s ∧ ansprueche52 .offen b s = none ∧ ansprueche52 .nein b s = none := by
  refine ⟨rfl, ?_, rfl, rfl⟩
  omega

/-- § 5 Abs 3: Mitteilung, außer die Bekanntheit darf angenommen werden. -/
theorem doppelmakler_mitteilung_grenzfaelle :
    doppelmaklerMitteilungNoetig (some ⟨2026, 3, 2⟩) (some true) .nein = .ja ∧ doppelmaklerMitteilungNoetig (some ⟨2026, 3, 2⟩) (some true) .ja = .nein ∧
    doppelmaklerMitteilungNoetig (some ⟨2026, 3, 2⟩) (some true) .offen = .offen ∧ doppelmaklerMitteilungNoetig (some ⟨2026, 3, 2⟩) (some false) .nein = .offen ∧
    doppelmaklerMitteilungNoetig (some ⟨2026, 3, 2⟩) none .nein = .offen := by
  decide

/-- §§ 17 und 20 Abs 2: nur bei nur einer Partei. -/
theorem eine_partei_grenzfaelle :
    einParteiMitteilungNoetig (some ⟨2026, 3, 2⟩) (some true) = .ja ∧ einParteiMitteilungNoetig (some ⟨2026, 3, 2⟩) (some false) = .offen ∧ einParteiMitteilungNoetig (some ⟨2026, 3, 2⟩) none = .offen := by
  decide

/-- Nachteilige Abweichung von einer genannten Bestimmung ist unwirksam, sonst nichts geregelt. -/
theorem abweichung_grenzfaelle :
    abweichungWirksam true .ja = .nein ∧ abweichungWirksam true .nein = .offen ∧ abweichungWirksam true .offen = .offen ∧
    abweichungWirksam false .ja = .offen := by
  decide

end AustrianLawLean.MaklerG.Allgemein

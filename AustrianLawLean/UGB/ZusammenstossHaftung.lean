import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Schaden durch Zusammenstoß von Schiffen: wer haftet wem wofür (§§ 734 bis 739a UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 734 (`NOR12022271`), § 735 (`NOR12022272`), § 736 (`NOR12022273`), § 737 (`NOR12022274`), § 738 (`NOR12022275`), § 739 (`NOR12022276`), § 739a (`NOR40070079`).

Den Tag, ab dem § 739a gilt, regelt nicht § 739a selbst. Aus den Übergangsbestimmungen ist nur § 906 Abs 14 UGB herangezogen (Dokumentnummer `NOR40279624`, geltende Fassung): 1. 1. 2007.

Zum Vorrang: Übereinkommen über den Zusammenstoß von Schiffen (Brüssel, 23. September 1910, RGBl. Nr. 33/1913, Gesetzesnummer `10011192`): Art 1 (`NOR40057603`), Art 2 (`NOR40057604`), Art 3 (`NOR40057605`), Art 4 (`NOR40057606`), Art 5 (`NOR40057607`), Art 11 (`NOR40057613`), Art 12 (`NOR40057614`), Zusatzartikel als Art 18 (`NOR40057620`). Geltungsbereich BGBl. Nr. 363/1935 (Gesetzesnummer `20003737`, `NOR40057651`) und BGBl. Nr. 302/1936 (Gesetzesnummer `20003738`, `NOR40057652`).

Fünftes Buch ‚Seehandel‘, Siebenter Abschnitt ‚Haverei‘, Zweiter Titel ‚Schaden durch Zusammenstoß von Schiffen‘. Laut RIS in Kraft: §§ 734 bis 739 seit 1. 3. 1939 (zuletzt geändert durch dRGBl. I S 90/1913), § 739a seit 1. 1. 2007 (zuletzt geändert durch BGBl. I Nr. 120/2005); zu § 739a ist keine frühere Fassung gespeichert. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (Paket 10; RIS-Anmerkung zu § 662: keine österreichischen Häfen). Beträge in Cent.

**Vorrang des Übereinkommens.** Österreich ist laut RIS Vertragspartei. Art 1 erfasst nur Zusammenstöße von Seeschiffen oder von Seeschiffen und Binnenschiffen; ist kein Seeschiff beteiligt, ist im Modell offen, welches Recht gilt (bei zwei Binnenschiffen auch, ob der Titel des UGB gilt, denn § 739 Abs 1 sagt nur, dass ein Binnenschiff beteiligt sein darf). Art 11 nimmt Kriegsschiffe und ausschließlich öffentlich genutzte Staatsschiffe vom Übereinkommen aus; welches nationale Recht dann gilt, sagt er nicht (Kollisionsrecht), außer alle Beteiligten sind aus Österreich. Bei offenem Recht rechnet `haftung` nichts. Art 12: Anwendung auf alle Beteiligten, wenn alle beteiligten Schiffe Vertragsstaaten angehören, sonst in den durch das Recht des Staates bestimmten Fällen; gehören alle Beteiligten dem Staat des angerufenen Gerichts an, gilt nationales Recht. Die Art 2 bis 4 entsprechen den §§ 734 bis 736. **Abweichung bei Zwangslotsen:** Art 5 erklärt die Haftung auch bei Verschulden eines Zwangslotsen für gegeben, der Zusatzartikel lässt Art 5 aber erst nach einem Übereinkommen über die Haftungsbeschränkung der Schiffseigentümer in Kraft treten. Ob ein solches Übereinkommen Art 5 in Kraft gesetzt hat, ist nicht geprüft; im Übereinkommensfall mit Zwangslotse ist das Ergebnis deshalb offen.

Zitate:
* **§ 734 UGB:**
  * § 734: „Im Falle eines Zusammenstoßes von Schiffen findet, wenn der Zusammenstoß durch Zufall oder höhere Gewalt herbeigeführt ist oder Ungewißheit über seine Ursachen besteht, kein Anspruch auf Ersatz des Schadens statt, der den Schiffen oder den an Bord befindlichen Personen oder Sachen durch den Zusammenstoß zugefügt ist.“
* **§ 735 UGB:**
  * § 735: „Ist der Zusammenstoß durch Verschulden der Besatzung eines der Schiffe herbeigeführt, so ist der Reeder dieses Schiffes zum Ersatze des Schadens verpflichtet.“
* **§ 736 UGB:**
  * § 736 Abs 1 Satz 1: „Ist der Zusammenstoß durch gemeinsames Verschulden der Besatzung der beteiligten Schiffe herbeigeführt, so sind die Reeder dieser Schiffe zum Ersatze des Schadens, der durch den Zusammenstoß den Schiffen oder den an Bord befindlichen Sachen zugefügt wird, nach Verhältnis der Schwere des auf jeder Seite obwaltenden Verschuldens verpflichtet.“
  * § 736 Abs 1 Satz 2: „Kann nach den Umständen ein solches Verhältnis nicht festgesetzt werden oder erscheint das auf jeder Seite obwaltende Verschulden als gleich schwer, so sind die Reeder zu gleichen Teilen ersatzpflichtig.“
  * § 736 Abs 2 Satz 1: „Für den Schaden, der durch die Tötung oder die Verletzung des Körpers oder der Gesundheit einer an Bord befindlichen Person entstanden ist, haften die Reeder der Schiffe, wenn der Zusammenstoß durch gemeinsames Verschulden herbeigeführt ist, dem Verletzten als Gesamtschuldner.“
  * § 736 Abs 2 Satz 2: „Im Verhältnis der Reeder zueinander gelten auch für einen solchen Schaden die Vorschriften des Abs. 1.“
* **§ 737 UGB:**
  * § 737: „Hat sich das Schiff unter der Führung eines Zwangslotsen befunden, so ist der Reeder des Schiffes für den von dem Lotsen verschuldeten Zusammenstoß nicht verantwortlich, es sei denn, daß die zur Schiffsbesatzung gehörigen Personen die ihnen obliegenden Pflichten nicht erfüllt haben.“
* **§ 738 UGB:**
  * § 738: „Fügt ein Schiff durch Ausführung oder Unterlassung eines Manövers oder durch Nichtbeobachtung einer Verordnung einem anderen Schiffe oder den an Bord der Schiffe befindlichen Personen oder Sachen einen Schaden zu, ohne daß ein Zusammenstoß stattfindet, so finden die Vorschriften dieses Titels entsprechende Anwendung.“
* **§ 739 UGB:**
  * § 739 Abs 1: „Die Vorschriften dieses Titels gelten auch dann, wenn bei dem Unfall ein der Binnenschiffahrt dienendes Schiff beteiligt ist.“
  * § 739 Abs 2: „Unberührt bleiben die Vorschriften über die Beschränkung der Haftung des Reeders auf Schiff und Fracht und über seine Haftung aus Verträgen sowie die Vorschriften, nach denen die zur Schiffsbesatzung gehörigen Personen verpflichtet sind, für die Folgen ihres Verschuldens aufzukommen.“
* **§ 739a UGB:**
  * § 739a: „Die Vorschriften der §§ 734 bis 739 finden auch Anwendung, wenn die Verwendung eines Schiffes zur Seefahrt nicht des Erwerbes wegen erfolgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 734 bis 739a: Treffer nur unter ‚HGB §735‘ (3) und ‚HGB §737‘ (1); außerdem die Suchworte ‚Haverei‘, ‚Havarei‘, ‚Havarie‘, ‚große Haverei‘, ‚Dispache‘, ‚Schiffszusammenstoß‘, ‚Zusammenstoß UND Schiffe‘, ‚Schiffskollision‘, ‚Bergelohn‘, ‚Hilfslohn‘, ‚Seenot‘ und ‚Hilfeleistung UND Seenot‘ in Rechtssätzen und Entscheidungstexten der Justiz, des VwGH und des VfGH (die Entscheidungstexte der Justiz ohne Normfilter).

* **RS0075256** (OGH 24. 3. 1994, 2 Ob 10/94, Seerecht: Zusammenstoß zweier Segeljachten vor Sardinien bei einer Regatta): »Unter dem Verschulden eines der Schiffe im Sinne des Art 3 dieses Übereinkommens ist jedes auf seiten eines der Schiffe ursächliche Verschulden zu verstehen.« Die Entscheidung wendet das Übereinkommen von 1910 an, weil die Schiffe verschiedener Nationalität waren und keine Ausnahme vorlag, und zählt das Verschulden des Kapitäns gegen den Reeder; die Haftung des Kapitäns selbst richtet sich nach dem nach § 48 IPRG bestimmten Recht. Ein eigenes Verschulden des Reeders war nicht Gegenstand der Entscheidung; dass auch es zählt (`haftung`, `sonstAufSeitenDesSchiffes`), folgt aus dem Wortlaut des Rechtssatzes.
* OGH 24. 8. 1995, 2 Ob 42/95 (Zusammenstoß bei einer Regatta vor den Kornaten): die Ausweichregeln der Seestraßenordnung gelten unter den Teilnehmern; das Übereinkommen von 1910 und die §§ 734 ff. werden nicht erörtert.
* RS0033348, RS0033358 (OGH 1. 7. 1976, 2 Ob 81/76, Binnenschifffahrt) führen § 735 HGB nur in den Normen; RS0038230 (Binnenschifffahrt, Übereinkommen BGBl. Nr. 204/1966) betrifft Binnenschiffe. Diese Entscheidungen sind nicht zum Seerecht herangezogen.
* RS0053983 (OGH 27. 9. 1988, 4 Ob 63/88) führt ‚HGB §737 Abs 2‘ als Norm, betrifft aber den Begriff des freihändigen Verkaufs und nicht den Zusammenstoß.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 737 befreit den Reeder für den ‚von dem Lotsen verschuldeten Zusammenstoß‘; was bei gleichzeitigem Verschulden des Lotsen (auf der einen) und der Besatzung des anderen Schiffes gilt, sagt er nicht. Das Modell gibt dann ‚offen‘.
* § 737 Halbsatz 2 sagt nicht, ob die Pflichtverletzung der Besatzung für den Zusammenstoß ursächlich sein muss.
* Der Titel regelt nicht, ob bei einem Zusammenstoß zweier Binnenschiffe die §§ 734 ff. gelten (§ 739 Abs 1 sagt nur, dass sie ‚auch dann‘ gelten, wenn ein Binnenschiff beteiligt ist).
* § 736 Abs 1 regelt den Schaden an Schiffen und Sachen an Bord, Abs 2 die Tötung oder Verletzung an Bord befindlicher Personen; Schäden außerhalb der Schiffe nennen sie nicht.

## Befunde

* **Kein Ersatz (`kein_anspruch_734`):** Zufall, höhere Gewalt und Ungewissheit über die Ursache begründen keinen Anspruch aus diesen Vorschriften.
* **Gemeinsames Verschulden (`anteile_736_summe`, `gleiche_teile_736`, `personenschaden_736`):** Sachschäden nach der Schwere, sonst zu gleichen Teilen; für Tote und Verletzte haften beide nach außen als Gesamtschuldner und gleichen innen nach derselben Quote aus.
* **Verletzte warten nicht auf die Quote (`aussenhaftung_736_ohne_quote`):** Steht das Verschuldensverhältnis noch nicht fest, haften beide Reeder dem Verletzten trotzdem für den ganzen Betrag; offen ist nur ihr Ausgleich untereinander.
* **Zwangslotse (`zwangslotse_737`, `zwangslotse_uebereinkommen_offen`):** Nach dem UGB ist der Reeder für das Verschulden des Zwangslotsen nicht verantwortlich; im Anwendungsbereich des Übereinkommens ist die Frage offen.
* **Übereinkommen (`regime_zusammenstoss_beispiele`):** Bei Seeschiffen aus Vertragsstaaten und nicht lauter österreichischen Beteiligten geht das Übereinkommen vor.

**Annahmen:**
* Das angerufene Gericht ist ein österreichisches; ‚alle Beteiligten demselben Staate‘ heißt dann alle aus Österreich.
* Das Verschuldensverhältnis ist festgestellt, nicht feststellbar oder gleich schwer, oder noch nicht beurteilt.

## Nicht modelliert

* @nicht-modelliert 10001702/p739/abs2: Vorbehalt („Unberührt bleiben die Vorschriften über die Beschränkung der Haftung des Reeders“, Vertragshaftung, Haftung der Besatzung) ohne eigene Rechtsfolge in diesem Titel.
* Verjährung (im Übereinkommen Art 7, im UGB nicht in diesen Vorschriften), Haftungsbeschränkung auf Schiff und Fracht, Haftung aus Verträgen und die persönliche Haftung der Besatzung (§ 739 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 734 bis 739a UGB (Zusammenstoß von Schiffen: Zufall, einseitiges und gemeinsames Verschulden, Zwangslotse, Vorrang des Übereinkommens) | `kein_anspruch_734`, `anteile_736_summe`, `personenschaden_736`, `zwangslotse_737`, `regime_zusammenstoss_beispiele`

namespace AustrianLawLean.UGB.ZusammenstossHaftung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Anwendungsbereich: Übereinkommen und Titel -/

/-- Welches Recht den Zusammenstoß regelt. -/
inductive Regime where
  | uebereinkommen
  | unternehmensgesetzbuch
  | offen
  deriving DecidableEq, Repr

/-- Art 1, 11 und 12 des Übereinkommens von 1910: Ist kein Seeschiff beteiligt (oder unbekannt), ist offen, welches Recht gilt. Sonst gilt bei lauter österreichischen Beteiligten österreichisches Recht. Gehören alle beteiligten Schiffe Vertragsstaaten an, nicht alle Beteiligten Österreich, und ist kein Kriegs- oder ausschließlich öffentlich genutztes Staatsschiff beteiligt, geht das Übereinkommen vor. In den übrigen Fällen (Kriegs- oder Staatsschiff, Nichtvertragsstaat) ist offen, welches Recht gilt. -/
def regime (seeschiffBeteiligt kriegsOderStaatsschiff alleSchiffeAusVertragsstaaten alleBeteiligtenAusOesterreich : Wertung) : Regime :=
  if seeschiffBeteiligt ≠ .ja then .offen
  else if alleBeteiligtenAusOesterreich = .ja then .unternehmensgesetzbuch
  else if kriegsOderStaatsschiff = .nein ∧ alleSchiffeAusVertragsstaaten = .ja ∧ alleBeteiligtenAusOesterreich = .nein then .uebereinkommen
  else .offen

/-- § 739 Abs 1 und § 739a: Ist ein Seeschiff beteiligt, gelten die Vorschriften des Titels auch, wenn daneben ein der Binnenschifffahrt dienendes Schiff beteiligt ist, und (ab 1. 1. 2007, § 906 Abs 14) auch, wenn das Schiff nicht des Erwerbes wegen zur Seefahrt verwendet wird. Für Seeschiffe zum Erwerb gilt der Titel ohne weiteres. Ohne Seeschiff (etwa zwei Binnenschiffe) und in den übrigen Fällen vor 2007 ist die Antwort `offen`.
    @key 10001702/p739/abs1, 10001702/p739a/t1 -/
def titelAnwendbar (seeschiffBeteiligt binnenschiffBeteiligt zumErwerb : Wertung) (unfalltag : Datum) : Wertung :=
  if seeschiffBeteiligt ≠ .ja then .offen
  else if zumErwerb = .ja ∨ binnenschiffBeteiligt = .ja then .ja
  else if zumErwerb = .nein ∧ Datum.le ⟨2007, 1, 1⟩ unfalltag then .ja
  else .offen

/-- § 738: Fügt ein Schiff durch Ausführung oder Unterlassung eines Manövers oder durch Nichtbeachtung einer Verordnung einem anderen Schiff oder Personen oder Sachen an Bord Schaden zu, ohne dass ein Zusammenstoß stattfindet, gelten die Vorschriften entsprechend.
    @key 10001702/p738/t1 -/
def gilt738 (manoeverOderVerordnungsverstoss schadenAnSchiffPersonenOderSachen zusammenstoss : Wertung) : Wertung :=
  if Wertung.und manoeverOderVerordnungsverstoss (Wertung.und schadenAnSchiffPersonenOderSachen (Wertung.nicht zusammenstoss)) = .ja
  then .ja else .offen

/-! ## Ursache -/

/-- Das Verschulden auf der Seite eines Schiffes (§§ 735 bis 737). -/
inductive Seite where
  | ohneVerschulden
  | besatzung
  /-- Allein der Zwangslotse, die Besatzung hat ihre Pflichten erfüllt. -/
  | nurZwangslotse
  /-- Der Zwangslotse, und die Besatzung hat ihre Pflichten nicht erfüllt. -/
  | zwangslotseUndBesatzungspflichtverletzung
  /-- Ein anderes Verschulden auf der Seite des Schiffes, namentlich des Reeders selbst, aber keines der Besatzung. In diesem Titel des UGB ist es nicht geregelt. -/
  | sonstAufSeitenDesSchiffes
  deriving DecidableEq, Repr

/-- § 736 Abs 1: Das Verhältnis der Schwere des Verschuldens. -/
inductive Schwere where
  | festgesetzt (ersteCent zweiteCent : Nat)
  | nichtFestsetzbarOderGleich
  | nichtBeurteilt
  deriving DecidableEq, Repr

/-- Wie der Zusammenstoß entstand. -/
inductive Ursache where
  | zufall
  | hoehereGewalt
  | ungewiss
  | verschulden (ersteSeite zweiteSeite : Seite) (schwere : Schwere)
  deriving DecidableEq, Repr

/-- Die Art des Schadens. -/
inductive Schadensart where
  | schiffeOderSachenAnBord
  | toetungOderVerletzungAnBord
  deriving DecidableEq, Repr

/-- Wer wofür haftet; Beträge in Cent, `erste` und `zweite` sind die Reeder. -/
inductive Haftung where
  /-- § 734: kein Anspruch nach diesen Vorschriften. -/
  | keinAnspruch
  /-- Jeder Reeder haftet für seinen Teil, bei der Rundung bleiben `restCent` offen. -/
  | anteile (ersteCent zweiteCent restCent : Nat)
  /-- Beide haften dem Verletzten als Gesamtschuldner für den ganzen Betrag, gleichen innen aber nach den Anteilen aus. -/
  | gesamtschuld (aussenCent innenErsteCent innenZweiteCent restCent : Nat)
  /-- Beide haften dem Verletzten als Gesamtschuldner für den ganzen Betrag; wie sie innen ausgleichen, ist offen. -/
  | gesamtschuldInnenOffen (aussenCent : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 737: Unter Zwangslotse haftet der Reeder nicht für den vom Lotsen verschuldeten Zusammenstoß, außer die Besatzung hat ihre Pflichten nicht erfüllt (dann zählt die Seite wie Verschulden der Besatzung).
    @key 10001702/p737/t1 -/
def seiteNach737 (s : Seite) : Seite :=
  match s with
  | .zwangslotseUndBesatzungspflichtverletzung => .besatzung
  | s => s

/-- § 736 Abs 1: Anteile am Schaden nach Schwere, sonst gleich (abgerundet, Rest offen).
    @key 10001702/p736/abs1/satz1, 10001702/p736/abs1/satz2 -/
def anteile736 (schadenCent : Nat) (s : Schwere) : Option (Nat × Nat × Nat) :=
  match s with
  | .festgesetzt a b =>
    if a + b = 0 then none
    else
      let x := schadenCent * a / (a + b)
      let y := schadenCent * b / (a + b)
      some (x, y, schadenCent - x - y)
  | .nichtFestsetzbarOderGleich => some (schadenCent / 2, schadenCent / 2, schadenCent - schadenCent / 2 - schadenCent / 2)
  | .nichtBeurteilt => none

/-- §§ 734 bis 737 (und Art 2 bis 4 des Übereinkommens): Wer haftet wem wofür. Ist offen, welches Recht gilt (`regime`), ist auch das Ergebnis offen. Zufall, höhere Gewalt und Ungewissheit über die Ursache geben keinen Anspruch; einseitiges Verschulden trifft den Reeder dieses Schiffes; bei gemeinsamem Verschulden Sachschäden nach Anteilen, Personenschäden als Gesamtschuld mit Innenausgleich. Unter Zwangslotse haftet der Reeder nach § 737 nicht; im Übereinkommensfall ist die Lotsenfrage offen (Art 5 noch nicht in Kraft, wie weit ist nicht geprüft). Ist eine Seite allein beim Zwangslotsen und die andere schuldhaft, ist es offen. Bei gemeinsamem Verschulden ohne feststehendes Verhältnis haften die Reeder bei Personenschäden trotzdem als Gesamtschuldner; offen ist nur der Innenausgleich.
    @key 10001702/p734/t1, 10001702/p735/t1, 10001702/p737/t1, 10001702/p736/abs2/satz1, 10001702/p736/abs2/satz2 -/
def haftung (r : Regime) (u : Ursache) (art : Schadensart) (schadenCent : Nat) : Haftung :=
  if r = .offen then .offen else
  match u with
  | .zufall | .hoehereGewalt | .ungewiss => .keinAnspruch
  | .verschulden a b s =>
    if r ≠ .uebereinkommen ∧ (a = .sonstAufSeitenDesSchiffes ∨ b = .sonstAufSeitenDesSchiffes) then .offen
    else if a = .nurZwangslotse ∨ b = .nurZwangslotse then
      if r = .unternehmensgesetzbuch ∧ (a = .nurZwangslotse ∨ a = .ohneVerschulden) ∧ (b = .nurZwangslotse ∨ b = .ohneVerschulden)
      then .keinAnspruch else .offen
    else
    match (if a = .sonstAufSeitenDesSchiffes then .besatzung else seiteNach737 a),
          (if b = .sonstAufSeitenDesSchiffes then .besatzung else seiteNach737 b) with
    | .besatzung, .ohneVerschulden => .anteile schadenCent 0 0
    | .ohneVerschulden, .besatzung => .anteile 0 schadenCent 0
    | .besatzung, .besatzung =>
      match anteile736 schadenCent s with
      | none =>
        match art with
        | .schiffeOderSachenAnBord => .offen
        | .toetungOderVerletzungAnBord => .gesamtschuldInnenOffen schadenCent
      | some (x, y, rest) =>
        match art with
        | .schiffeOderSachenAnBord => .anteile x y rest
        | .toetungOderVerletzungAnBord => .gesamtschuld schadenCent x y rest
    | _, _ => .offen

theorem kein_anspruch_734 (r : Regime) (h : r ≠ .offen) (a : Schadensart) (s : Nat) :
    haftung r .zufall a s = .keinAnspruch ∧ haftung r .hoehereGewalt a s = .keinAnspruch ∧ haftung r .ungewiss a s = .keinAnspruch := by
  cases r <;> cases a <;> simp_all [haftung]

/-- **Befund (§ 736 Abs 2 Satz 1):** Ohne feststehendes Verschuldensverhältnis haften beide Reeder dem Verletzten dennoch für den ganzen Betrag; bei Sachschäden ist das Ergebnis offen. -/
theorem aussenhaftung_736_ohne_quote :
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung .nichtBeurteilt) .toetungOderVerletzungAnBord 100 = .gesamtschuldInnenOffen 100 ∧
    haftung .uebereinkommen (.verschulden .besatzung .besatzung (.festgesetzt 0 0)) .toetungOderVerletzungAnBord 100 = .gesamtschuldInnenOffen 100 ∧
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung (.festgesetzt 0 0)) .schiffeOderSachenAnBord 100 = .offen ∧
    haftung .offen (.verschulden .besatzung .besatzung .nichtBeurteilt) .toetungOderVerletzungAnBord 100 = .offen ∧
    haftung .offen .zufall .schiffeOderSachenAnBord 100 = .offen := by decide

/-- **Befund (§ 736 Abs 1):** Die beiden Anteile und der Rundungsrest ergeben den Schaden. -/
theorem anteile_736_summe (d : Nat) (s : Schwere) (x y rest : Nat) (h : anteile736 d s = some (x, y, rest)) : x + y + rest = d ∧ rest ≤ 1 := by
  unfold anteile736 at h
  cases s with
  | festgesetzt a b =>
    simp only at h
    split at h
    · contradiction
    next hab =>
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨hx, hy, hr⟩ := h
      have hg : 0 < a + b := by omega
      have h1 := Nat.div_add_mod (d * a) (a + b)
      have h2 := Nat.div_add_mod (d * b) (a + b)
      have m1 := Nat.mod_lt (d * a) hg
      have m2 := Nat.mod_lt (d * b) hg
      rw [hx] at h1
      rw [hy] at h2
      have hsum : (a + b) * (x + y) ≤ (a + b) * d := by
        rw [Nat.mul_add]
        have : d * a + d * b = (a + b) * d := by rw [← Nat.mul_add, Nat.mul_comm]
        omega
      have hle : x + y ≤ d := Nat.le_of_mul_le_mul_left hsum hg
      have hlt : (a + b) * d < (a + b) * (x + y + 2) := by
        have : d * a + d * b = (a + b) * d := by rw [← Nat.mul_add, Nat.mul_comm]
        rw [Nat.mul_add, Nat.mul_add]
        omega
      have hlt' : d < x + y + 2 := Nat.lt_of_mul_lt_mul_left hlt
      omega
  | nichtFestsetzbarOderGleich =>
    simp only [Option.some.injEq, Prod.mk.injEq] at h
    omega
  | nichtBeurteilt => contradiction

theorem gleiche_teile_736 :
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung .nichtFestsetzbarOderGleich) .schiffeOderSachenAnBord 101 = .anteile 50 50 1 ∧
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung (.festgesetzt 2 1)) .schiffeOderSachenAnBord 100 = .anteile 66 33 1 ∧
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung (.festgesetzt 3 1)) .schiffeOderSachenAnBord 100 = .anteile 75 25 0 ∧
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .offen ∧
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .anteile 100 0 0 ∧
    haftung .unternehmensgesetzbuch (.verschulden .ohneVerschulden .besatzung .nichtBeurteilt) .toetungOderVerletzungAnBord 100 = .anteile 0 100 0 ∧
    haftung .unternehmensgesetzbuch (.verschulden .ohneVerschulden .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .offen ∧
    anteile736 100 (.festgesetzt 0 0) = none ∧ anteile736 100 (.festgesetzt 1 3) = some (25, 75, 0) := by decide

/-- **Befund (Art 3 des Übereinkommens, RS0075256):** Im Übereinkommensfall zählt auch das Verschulden des Reeders selbst (über ein solches hat der OGH nicht entschieden); nach dem UGB, das nur das Verschulden der Besatzung nennt, ist der Fall offen. -/
theorem reederverschulden_art_3 :
    haftung .uebereinkommen (.verschulden .sonstAufSeitenDesSchiffes .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .anteile 100 0 0 ∧
    haftung .unternehmensgesetzbuch (.verschulden .sonstAufSeitenDesSchiffes .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .offen ∧
    haftung .uebereinkommen (.verschulden .sonstAufSeitenDesSchiffes .besatzung .nichtFestsetzbarOderGleich) .schiffeOderSachenAnBord 100 = .anteile 50 50 0 ∧
    haftung .uebereinkommen (.verschulden .ohneVerschulden .sonstAufSeitenDesSchiffes .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .anteile 0 100 0 := by decide

theorem personenschaden_736 :
    haftung .unternehmensgesetzbuch (.verschulden .besatzung .besatzung (.festgesetzt 3 1)) .toetungOderVerletzungAnBord 100 = .gesamtschuld 100 75 25 0 ∧
    haftung .uebereinkommen (.verschulden .besatzung .besatzung .nichtFestsetzbarOderGleich) .toetungOderVerletzungAnBord 101 = .gesamtschuld 101 50 50 1 := by decide

/-- **Befund (§ 737):** Allein der Zwangslotse: kein Anspruch; mit Pflichtverletzung der Besatzung haftet der Reeder. -/
theorem zwangslotse_737 :
    haftung .unternehmensgesetzbuch (.verschulden .nurZwangslotse .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .keinAnspruch ∧
    haftung .unternehmensgesetzbuch (.verschulden .zwangslotseUndBesatzungspflichtverletzung .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .anteile 100 0 0 ∧
    haftung .unternehmensgesetzbuch (.verschulden .nurZwangslotse .besatzung .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .offen ∧
    haftung .unternehmensgesetzbuch (.verschulden .ohneVerschulden .nurZwangslotse .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .keinAnspruch ∧
    haftung .unternehmensgesetzbuch (.verschulden .nurZwangslotse .nurZwangslotse .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .keinAnspruch := by decide

theorem zwangslotse_uebereinkommen_offen :
    haftung .uebereinkommen (.verschulden .nurZwangslotse .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .offen ∧
    haftung .offen (.verschulden .nurZwangslotse .ohneVerschulden .nichtBeurteilt) .schiffeOderSachenAnBord 100 = .offen := by decide

theorem regime_zusammenstoss_beispiele :
    regime .ja .nein .ja .nein = .uebereinkommen ∧ regime .ja .ja .ja .nein = .offen ∧ regime .ja .ja .ja .ja = .unternehmensgesetzbuch ∧
    regime .ja .nein .ja .ja = .unternehmensgesetzbuch ∧ regime .ja .nein .nein .nein = .offen ∧ regime .ja .nein .nein .ja = .unternehmensgesetzbuch ∧
    regime .ja .offen .ja .nein = .offen ∧ regime .ja .nein .ja .offen = .offen ∧
    regime .nein .nein .ja .nein = .offen ∧ regime .nein .nein .ja .ja = .offen ∧ regime .offen .nein .ja .nein = .offen ∧
    titelAnwendbar .ja .nein .ja ⟨2000, 1, 1⟩ = .ja ∧ titelAnwendbar .ja .ja .offen ⟨2000, 1, 1⟩ = .ja ∧
    titelAnwendbar .ja .nein .nein ⟨2007, 1, 1⟩ = .ja ∧ titelAnwendbar .ja .nein .nein ⟨2006, 12, 31⟩ = .offen ∧
    titelAnwendbar .ja .nein .offen ⟨2026, 1, 1⟩ = .offen ∧
    titelAnwendbar .nein .ja .ja ⟨2026, 1, 1⟩ = .offen ∧ titelAnwendbar .offen .ja .ja ⟨2026, 1, 1⟩ = .offen ∧
    gilt738 .ja .ja .nein = .ja ∧ gilt738 .ja .ja .ja = .offen ∧ gilt738 .nein .ja .nein = .offen ∧ gilt738 .ja .nein .nein = .offen := by decide

end AustrianLawLean.UGB.ZusammenstossHaftung

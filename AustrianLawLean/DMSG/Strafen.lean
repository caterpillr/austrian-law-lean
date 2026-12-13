import AustrianLawLean.DMSG.Veraenderung
import AustrianLawLean.DMSG.Bodenfunde

/-!
# Strafbestimmungen (§ 37 DMSG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (BGBl. I Nr. 41/2024). DMSG § 37 (`NOR40261044`). Eine
Abfrage mit `--datum 2030-01-01` liefert dieselbe Dokumentnummer; eine angekündigte Änderung gibt es im RIS
nicht. Die Beträge stehen nur hier im Wortlaut des RIS; es gibt keine Valorisierung im Text.

Zitate (Auszüge, Delikte und Strafrahmen wörtlich):
* **§ 37 Abs 1 DMSG:** „Wer entgegen § 4 Abs. 2 und Abs. 3 ein Einzeldenkmal oder ein als Einheit unter
  Denkmalschutz gestelltes Ensemble oder eine als Einheit unter Denkmalschutz gestellte Sammlung zerstört,
  ist, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer gerichtlicher Strafe bedroht ist, vom
  Einzelrichter des Landesgerichts mit einer Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 37 Abs 2 DMSG:** „Wer vorsätzlich 1. entgegen § 4 Abs. 1 ein Denkmal nicht in einem ordnungsgemäßen
  Zustand hält oder entgegen § 4 Abs. 2und Abs. 3 ein Denkmal verändert, [...] ist von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis 50 800 Euro zu bestrafen.“
* **§ 37 Abs 3 DMSG:** „Wer vorsätzlich 1. entgegen § 6 Abs. 5 ein Denkmal aus einer Sammlung veräußert,
  belastet oder erwirbt oder 2. entgegen § 10 Abs. 1 Nachforschungen ohne die hiefür vorgesehene Bewilligung
  durchführt, ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis 25 400 Euro zu bestrafen. Auch können
  die aus einer Sammlung ohne Bewilligung gemäß § 6 Abs. 5 veräußerten Gegenstände sowie die aus einer
  Nachforschung stammenden Gegenstände für verfallen erklärt werden.“
* **§ 37 Abs 4 DMSG** (Auszug): „Wer vorsätzlich 1. Fundmeldungen gemäß § 8 unterlässt oder unrichtig
  erstattet, 2. den Zustand einer Fundstelle oder der Fundgegenstände entgegen den Bestimmungen des § 9
  Abs. 1 und 2 verändert, [...] 5. Metallsuchgeräte entgegen der Bestimmung des § 10 Abs. 2 verwendet, [...]
  ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis 5 000 Euro zu bestrafen.“
* **§ 37 Abs 5 DMSG:** „Wer vorsätzlich 1. ohne Bewilligung gemäß § 6 Abs. 1 ein Denkmal veräußert oder 2. die
  gemäß § 6 Abs. 4 vorgesehene Verständigung des Bundesdenkmalamtes von der Veräußerung eines Denkmals
  unterlässt, ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis 2 100 Euro zu bestrafen.“
* **§ 37 Abs 7 DMSG:** „Bei den Entscheidungen gemäß den Abs. 2 bis 5 sind Kriterien der Verhältnismäßigkeit
  und Zumutbarkeit zu berücksichtigende Umstände.“
* **§ 37 Abs 9 DMSG** (Ende): „die Frist endet jedenfalls fünf Jahre nach Beendigung der Tat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurden die Kernnormen des Pakets beim VwGH (`ris.py judikatur "DMSG §1"`, `"DMSG §3"`, `"DMSG §5"`
und `"DMSG §8"`, `"DMSG §10"`); zu § 37 wurde nicht eigens abgefragt, keine Rechtsprechung verwendet.
Abgefragt (Issue 83, Stand 10. 12. 2026), ohne Treffer zum Verfall nach § 37 Abs 3 Satz 2 und zum Verhältnis
zur Schatzteilung nach §§ 399, 400 ABGB: Volltextsuche der RIS-OGD-API bei VwGH, Lvwg, Justiz und Bvwg mit den
Suchworten Denkmalschutzgesetz, Verfall, Grabung, Nachforschung, Schatz, Sondengänger, Metalldetektor
(Landesverwaltungsgericht nur ein Treffer zu § 31 DMSG, Bundesverwaltungsgericht nur Unterschutzstellungen);
ris.py judikatur "DMSG §37" beim VwGH nennt nur Entscheidungen zu Abs 2, Abs 6 alt und zur Verjährung. Die
frühere Fassung (Stichtag 1. 1. 2023, NOR40152005, in Kraft bis 31. 8. 2024, § 37 Abs 2 Z 2) sagt dasselbe: „die aus einer Grabung
stammenden Gegenstände für verfallen erklärt werden“ (können); § 10 DMSG enthält keine Eigentumsregel.
Zu § 7 Abs 1 StGB (Zitat: „Wenn das Gesetz nichts anderes bestimmt, ist nur vorsätzliches Handeln
strafbar.“, `NOR12029548`) im Review vom 5. Dezember 2026 beim OGH `"StGB §7"` nach Nebenstrafrecht
gesucht, nichts gefunden.

## Befunde

Annahme: Beträge in Cent (Euro mal 100); Tagessätze sind eigene Einheit. Die Höhe der tatsächlichen Strafe
ist Ermessen und nicht modelliert; das Modell gibt nur den Rahmen an.
* **Zerstörung vor das Gericht, alles andere zur Bezirksverwaltungsbehörde (`nur_zerstoerung_gerichtlich`):**
  Nur die Zerstörung nach Abs 1 ist gerichtlich strafbar (Landesgericht, bis 360 Tagessätze); alle anderen
  Delikte sind Verwaltungsübertretungen mit Höchstbeträgen von 2 100 bis 50 800 Euro.
* **Rangfolge der Verwaltungsstrafen (`rangfolge_hoechstbetraege`):** Verändern oder Nichterhalten (50 800
  Euro) vor Nachforschung ohne Bewilligung (25 400 Euro) vor Fundmeldung, Fundstelle und Metallsuchgerät
  nach § 10 Abs 2 (5 000 Euro) vor Veräußerung ohne Bewilligung (2 100 Euro).
* **Ohne Vorsatz keine Strafe nach § 37 (`fahrlaessig_nicht_nach_37`):** Abs 2 bis 5 verlangen Vorsatz;
  wer fahrlässig verändert oder nicht meldet, ist nach § 37 nicht strafbar (das heißt nicht, dass keine
  Wiederherstellung nach § 36 angeordnet werden kann, nicht modelliert). Für die Zerstörung (Abs 1) nennt
  der Wortlaut den Vorsatz nicht; **Anwendung** von § 7 Abs 1 StGB („Wenn das Gesetz nichts anderes
  bestimmt, ist nur vorsätzliches Handeln strafbar“) auf die gerichtlich strafbare Zerstörung: auch sie
  ist ohne Vorsatz nicht nach § 37 strafbar. Das Modell gab dafür zuvor einen Strafrahmen aus.
* **Sondengänger (`fund_delikte_beispiel`):** Der Sondengänger ohne Bewilligung auf einem Acker (Nachforschung
  nach § 10 Abs 1) riskiert bis 25 400 Euro und den Verfall der gefundenen Gegenstände; wer das Gerät auf
  geschütztem Grund zu einem anderen Zweck benutzt (§ 10 Abs 2), bis 5 000 Euro.
* **Allgemeine Sätze zur Suche (`delikt_gdw_verboten`, `beide_verbote_schwereres_delikt`, `suche_verfall_gdw_abs1`,
  `bewilligt_kein_delikt`):** Für jede Nachforschung stellt das Modell genau dann ein Delikt fest, wenn § 10 Abs 1
  oder 2 verletzt ist; bei beiden Verstößen wählt es (Lesart) die Nachforschung mit dem höheren Höchstbetrag; der
  Verfall kommt nur bei einem Verstoß gegen Abs 1 in Betracht; mit Bewilligung gibt es nie ein Delikt.
  `hoechstCent_schranken` und `abs9_antiton` gelten für alle Delikte bzw. alle Zeiträume.
* **Absolute Grenze (`nach_fuenf_jahren_nicht_mehr`):** Nach fünf Jahren (60 Monate) seit Beendigung der Tat
  ist die Verfolgung nach Abs 9 jedenfalls ausgeschlossen; der Beginn der Frist ab Kenntnis des
  Bundesdenkmalamtes ist nicht modelliert.

## Nicht modelliert

* Die Zuständigkeit im Einzelnen, das Verfahren nach dem VStG, die Strafbemessung und die Berücksichtigung
  von Verhältnismäßigkeit und Zumutbarkeit (§ 37 Abs 7; Ermessen), Äußerung des Bundesdenkmalamtes (Abs 8).
* Ob § 7 Abs 1 StGB auf Abs 1 anzuwenden ist (Anwendung, keine Rechtsprechung zu § 37 gefunden), die
  Subsidiarität gegenüber strengeren gerichtlichen Strafen (etwa
  schwere Sachbeschädigung, StGB).
* Weitere Delikte des § 37 (Abs 2 Z 2 und 3, Abs 3 Z 1, Abs 4 Z 3, 4, 6 bis 8), Wertersatzstrafe (Abs 6),
  Verjährungsbeginn (Abs 9 Satz 1), Verfall (Abs 3 Satz 2; ob er den Eigentumsanteil nach § 399 ABGB
  verdrängt, ist offen), Verbleib der Gelder (Abs 10).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DMSG.Strafen

open Bodenfunde (sondengaenger)

/-- Delikte des § 37, die das Paket modelliert. -/
inductive Delikt where
  /-- Abs 1: Zerstörung eines Einzeldenkmals, geschützten Ensembles oder einer geschützten Sammlung. -/
  | zerstoerung
  /-- Abs 2 Z 1: Veränderung entgegen § 4 Abs 2 und 3. -/
  | veraenderung
  /-- Abs 2 Z 1: Denkmal nicht in ordnungsgemäßem Zustand gehalten (§ 4 Abs 1). -/
  | erhaltungspflichtVerletzt
  /-- Abs 3 Z 2: Nachforschung ohne Bewilligung (§ 10 Abs 1). -/
  | nachforschungOhneBewilligung
  /-- Abs 4 Z 1: Fundmeldung nach § 8 unterlassen oder unrichtig erstattet. -/
  | fundmeldungUnterlassen
  /-- Abs 4 Z 2: Fundstelle oder Fundgegenstände entgegen § 9 Abs 1 und 2 verändert. -/
  | fundstelleVerandert
  /-- Abs 4 Z 5: Metallsuchgerät entgegen § 10 Abs 2 verwendet. -/
  | metallsuchgeraetAufGeschuetztemGrund
  /-- Abs 5 Z 1: ohne Bewilligung gemäß § 6 Abs 1 ein Denkmal veräußert. -/
  | veraeusserungOhneBewilligung
  deriving DecidableEq, Repr

/-- Zuständige Behörde. -/
inductive Behoerde where
  /-- Abs 1: Einzelrichter des Landesgerichts. -/
  | landesgericht
  /-- Abs 2 bis 5: Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- Höchststrafe: Tagessätze (Abs 1) oder Euro-Cent (Abs 2 bis 5). -/
inductive Hoechststrafe where
  | tagessaetze (n : Nat)
  | geldCent (cent : Nat)
  deriving DecidableEq, Repr

/-- Strafrahmen. -/
structure Rahmen where
  behoerde : Behoerde
  hoechst : Hoechststrafe
  deriving DecidableEq, Repr

/-- § 37: Der Strafrahmen, falls das Delikt nach § 37 strafbar ist (`none`: nicht nach § 37 strafbar, weil
    der Vorsatz fehlt). Für die Zerstörung (Abs 1) nennt der Wortlaut den Vorsatz nicht; wie bei den
    übrigen Delikten verlangt ihn die Funktion nach § 7 Abs 1 StGB (Anwendung, siehe Dateikopf). -/
def rahmen (d : Delikt) (vorsatz : Bool) : Option Rahmen :=
  match d with
  | .zerstoerung => if vorsatz then some ⟨.landesgericht, .tagessaetze 360⟩ else none
  | .veraenderung | .erhaltungspflichtVerletzt =>
    if vorsatz then some ⟨.bezirksverwaltungsbehoerde, .geldCent 5080000⟩ else none
  | .nachforschungOhneBewilligung =>
    if vorsatz then some ⟨.bezirksverwaltungsbehoerde, .geldCent 2540000⟩ else none
  | .fundmeldungUnterlassen | .fundstelleVerandert | .metallsuchgeraetAufGeschuetztemGrund =>
    if vorsatz then some ⟨.bezirksverwaltungsbehoerde, .geldCent 500000⟩ else none
  | .veraeusserungOhneBewilligung =>
    if vorsatz then some ⟨.bezirksverwaltungsbehoerde, .geldCent 210000⟩ else none

/-- Höchstbetrag in Cent für die Verwaltungsstrafen (`none` bei Tagessätzen oder ohne Strafbarkeit). -/
def hoechstCent (d : Delikt) (vorsatz : Bool) : Option Nat :=
  match rahmen d vorsatz with
  | some ⟨_, .geldCent c⟩ => some c
  | _ => none

/-- Welches Delikt verwirklicht die verbotene Suche aus dem Bodenfund-Modell? Die Nachforschung ohne
    Bewilligung nach § 10 Abs 1 oder die Verwendung des Metallsuchgeräts nach § 10 Abs 2. -/
def deliktFuerSuche (n : Bodenfunde.Nachforschung) : Option Delikt :=
  if Bodenfunde.verbotenAbs1 n then some .nachforschungOhneBewilligung
  else if Bodenfunde.verbotenAbs2 n then some .metallsuchgeraetAufGeschuetztemGrund
  else none

/-- § 37 Abs 3 Satz 2: Die aus einer Nachforschung ohne Bewilligung stammenden Gegenstände können für
    verfallen erklärt werden (Ermessen der Behörde, hier nur die Möglichkeit). -/
def verfallMoeglich (d : Delikt) : Bool :=
  match d with
  | .nachforschungOhneBewilligung => true
  | _ => false

/-- Befund (§ 37): Nur die Zerstörung ist gerichtlich strafbar; alle anderen Delikte sind
    Verwaltungsübertretungen der Bezirksverwaltungsbehörde. -/
theorem nur_zerstoerung_gerichtlich (d : Delikt) (v : Bool) (r : Rahmen) (h : rahmen d v = some r) :
    r.behoerde = .landesgericht ↔ d = .zerstoerung := by
  cases d <;> cases v <;> simp [rahmen] at h <;> subst h <;> simp

/-- Befund (§ 37 Abs 1 bis 5, mit § 7 Abs 1 StGB für Abs 1): Ohne Vorsatz ist keines der Delikte nach § 37
    strafbar. -/
theorem fahrlaessig_nicht_nach_37 (d : Delikt) : rahmen d false = none := by
  cases d <;> simp [rahmen]

/-- Befund (§ 37 Abs 2 bis 5): Rangfolge der Höchstbeträge (vorsätzlich), in Cent: Veränderung 50 800 Euro,
    Nachforschung 25 400 Euro, Fund- und Metallsuchgerät-Delikte 5 000 Euro, Veräußerung 2 100 Euro. -/
theorem rangfolge_hoechstbetraege :
    hoechstCent .veraenderung true = some 5080000 ∧
    hoechstCent .erhaltungspflichtVerletzt true = some 5080000 ∧
    hoechstCent .nachforschungOhneBewilligung true = some 2540000 ∧
    hoechstCent .fundmeldungUnterlassen true = some 500000 ∧
    hoechstCent .fundstelleVerandert true = some 500000 ∧
    hoechstCent .metallsuchgeraetAufGeschuetztemGrund true = some 500000 ∧
    hoechstCent .veraeusserungOhneBewilligung true = some 210000 ∧
    hoechstCent .zerstoerung true = none := by
  decide

/-- Befund (§ 10 Abs 1 und 2, § 37 Abs 3 und 4): Der Sondengänger ohne Bewilligung auf dem Acker verwirklicht
    die Nachforschung ohne Bewilligung (bis 25 400 Euro, Verfall möglich); suchte er nicht nach Denkmalen,
    benutzte aber das Gerät auf geschütztem Grund, die Metallsuchgerät-Übertretung (bis 5 000 Euro);
    bei Bewilligung oder bei der Ringsuche auf einer gewöhnlichen Wiese nichts. -/
theorem fund_delikte_beispiel :
    deliktFuerSuche sondengaenger = some .nachforschungOhneBewilligung ∧
    verfallMoeglich .nachforschungOhneBewilligung = true ∧
    deliktFuerSuche { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true }
      = some .metallsuchgeraetAufGeschuetztemGrund ∧
    verfallMoeglich .metallsuchgeraetAufGeschuetztemGrund = false ∧
    deliktFuerSuche { sondengaenger with bewilligt := true } = none ∧
    deliktFuerSuche { sondengaenger with suchtDenkmale := false } = none := by
  decide

/-- Befund: Wo das Modell der Suche ein Delikt feststellt, hat es bei Vorsatz einen Strafrahmen nach § 37. -/
theorem suche_delikt_hat_rahmen (n : Bodenfunde.Nachforschung) (d : Delikt)
    (h : deliktFuerSuche n = some d) : (rahmen d true).isSome = true := by
  unfold deliktFuerSuche at h
  split at h <;> try split at h
  all_goals simp_all [rahmen]
  all_goals subst h; rfl

/-- Beispiel (Issue 83, offen): Wann hält das Modell den Verfall für möglich, und was geschieht mit den
    Hälften nach §§ 399, 400 ABGB? Der Sondengänger ohne Bewilligung (Nachforschung nach § 10 Abs 1) hat
    Münzen im Wert von 4 000 Euro gefunden: Verfall ist möglich. Die Teilung nach § 399 ABGB gibt dem Finder
    2 000 Euro und der Grundeigentümerin 2 000 Euro, **wenn § 400 ABGB den Finder nicht trifft**. Hat er den
    Schatz ohne Wissen und Willen des Nutzungseigentümers aufgesucht oder sich dabei einer unerlaubten
    Handlung schuldig gemacht, fällt seine Hälfte nach § 400 ABGB dem Angeber, sonst dem Staat zu (hier:
    Finder 0, Grundeigentümerin 2 000 Euro, Staat 2 000 Euro; `Bodenfunde.sondengaenger_verliert_anteil`).
    Ob schon die Nachforschung ohne Bewilligung nach dem DMSG eine „unerlaubte Handlung“ im Sinn von § 400
    ABGB ist, ist nicht entschieden. Ob der Verfall nach § 37 Abs 3 DMSG diese Hälften erfasst (Finderanteil,
    gar Anteil der Grundeigentümerin), sagen weder das DMSG noch die Rechtsprechung; das Modell trifft darüber
    keine Aussage, es gibt die Teilung nach ABGB und die bloße Möglichkeit des Verfalls nebeneinander an. Für
    das Delikt nach § 10 Abs 2 (Gerät auf geschütztem Grund) sieht das Modell keinen Verfall vor. Was mit dem
    Finderanteil geschieht, wenn der Verfall ausgesprochen wird, ist hier nicht bewiesen. -/
theorem verfall_und_schatzanteil_beispiel :
    deliktFuerSuche sondengaenger = some .nachforschungOhneBewilligung ∧
    verfallMoeglich .nachforschungOhneBewilligung = true ∧
    ABGB.Fund.schatzteilung { wert := 400000 } = ⟨200000, 200000, 0, 0⟩ ∧
    ABGB.Fund.schatzteilung { wert := 400000, finderVerwirkt := true } = ⟨0, 200000, 0, 200000⟩ ∧
    verfallMoeglich .metallsuchgeraetAufGeschuetztemGrund = false := by
  decide

/-- § 37 Abs 9: Nach fünf Jahren (60 Monaten) seit Beendigung der Tat ist die Verfolgung jedenfalls
    ausgeschlossen. -/
def verfolgbarNachAbs9 (monateSeitBeendigung : Nat) : Bool := decide (monateSeitBeendigung ≤ 60)

/-- Befund (§ 37 Abs 9): Die absolute Grenze fällt mit dem Ablauf von 60 Monaten. -/
theorem nach_fuenf_jahren_nicht_mehr (m : Nat) : verfolgbarNachAbs9 m = false ↔ 60 < m := by
  simp [verfolgbarNachAbs9]

/-- Beispiele: Mit Vorsatz erhält die Veränderung ohne Bewilligung den Rahmen der Bezirksverwaltungsbehörde
    (50 800 Euro), die Zerstörung den des Landesgerichts (360 Tagessätze); ohne Vorsatz ist die
    Veränderung und die Zerstörung nicht nach § 37 strafbar; 60 Monate sind noch verfolgbar,
    61 nicht. -/
theorem rahmen_beispiele :
    rahmen .veraenderung true = some ⟨.bezirksverwaltungsbehoerde, .geldCent 5080000⟩ ∧
    rahmen .zerstoerung true = some ⟨.landesgericht, .tagessaetze 360⟩ ∧
    rahmen .veraenderung false = none ∧
    rahmen .zerstoerung false = none ∧
    verfolgbarNachAbs9 60 = true ∧ verfolgbarNachAbs9 61 = false := by
  decide

/-! ### Allgemeine Sätze (für alle Eingaben)

Die Beispielsätze oben prüfen einzelne Werte. Die folgenden gelten für jede Nachforschung und jede Dauer; sie
sind Folgerungen aus den Definitionen des Modells (Lesart der Zuordnung in `deliktFuerSuche`), keine
Aussagen über Rechtsprechung. -/

/-- Allgemein: Das Modell stellt zu einer Suche genau dann ein Delikt fest, wenn die Suche nach § 10
    Abs 1 oder 2 verboten ist. -/
theorem delikt_gdw_verboten (n : Bodenfunde.Nachforschung) :
    (deliktFuerSuche n).isSome = Bodenfunde.verboten n := by
  unfold deliktFuerSuche Bodenfunde.verboten
  cases h1 : Bodenfunde.verbotenAbs1 n <;> cases h2 : Bodenfunde.verbotenAbs2 n <;> simp

/-- Allgemein (Lesart): Treffen Abs 1 und Abs 2 des § 10 zusammen, wählt das Modell die Nachforschung
    ohne Bewilligung (§ 37 Abs 3), also das Delikt mit dem höheren Höchstbetrag (25 400 gegen 5 000 Euro). -/
theorem beide_verbote_schwereres_delikt (n : Bodenfunde.Nachforschung)
    (h1 : Bodenfunde.verbotenAbs1 n = true) (_h2 : Bodenfunde.verbotenAbs2 n = true) :
    deliktFuerSuche n = some .nachforschungOhneBewilligung ∧
    (500000 < 2540000) ∧
    hoechstCent .metallsuchgeraetAufGeschuetztemGrund true = some 500000 ∧
    hoechstCent .nachforschungOhneBewilligung true = some 2540000 := by
  refine ⟨by simp [deliktFuerSuche, h1], by decide, ?_⟩
  decide

/-- Allgemein: Der Verfall nach Abs 3 Satz 2 kommt für eine Suche nur in Betracht, wenn Abs 1 des § 10
    verletzt ist; die bloße Verwendung des Geräts auf geschütztem Grund (Abs 2) genügt nicht. -/
theorem suche_verfall_gdw_abs1 (n : Bodenfunde.Nachforschung) (d : Delikt)
    (h : deliktFuerSuche n = some d) :
    verfallMoeglich d = Bodenfunde.verbotenAbs1 n := by
  unfold deliktFuerSuche at h
  cases h1 : Bodenfunde.verbotenAbs1 n <;> simp [h1] at h
  · rw [← h.2]; simp [verfallMoeglich]
  · subst h; simp [verfallMoeglich]

/-- Allgemein: Mit Bewilligung des Bundesdenkmalamtes stellt das Modell nie ein Delikt der Suche fest. -/
theorem bewilligt_kein_delikt (n : Bodenfunde.Nachforschung) (h : n.bewilligt = true) :
    deliktFuerSuche n = none := by
  have := Bodenfunde.bewilligt_nie_verboten n h
  have h2 := delikt_gdw_verboten n
  rw [this] at h2
  cases hd : deliktFuerSuche n <;> simp_all

/-- Allgemein: Liefert das Modell für ein vorsätzlich begangenes Delikt einen Höchstbetrag in Euro-Cent, liegt
    er zwischen 2 100 und 50 800 Euro. Dass jedes Delikt außer der Zerstörung einen solchen Betrag hat und die
    Zerstörung keinen (Tagessätze), zeigen `rangfolge_hoechstbetraege` und `nur_zerstoerung_gerichtlich`. -/
theorem hoechstCent_schranken (d : Delikt) (c : Nat) (h : hoechstCent d true = some c) :
    210000 ≤ c ∧ c ≤ 5080000 := by
  cases d <;> simp [hoechstCent, rahmen] at h <;> subst h <;> decide

/-- Allgemein (§ 37 Abs 9): Die Verfolgbarkeit hört nie wieder auf zu enden: ist die Verfolgung nach `m`
    Monaten ausgeschlossen, dann auch nach jeder längeren Zeit. -/
theorem abs9_antiton (m k : Nat) (h : verfolgbarNachAbs9 m = false) :
    verfolgbarNachAbs9 (m + k) = false := by
  simp [verfolgbarNachAbs9] at *
  omega

/-- Beispiele zu den allgemeinen Sätzen: Auf dem geschützten Grundstück sucht der Sondengänger nach Denkmalen
    (beide Verbote): Nachforschung, Verfall möglich; ohne Suche nach Denkmalen nur das Gerät, kein Verfall;
    mit Bewilligung kein Delikt; die Schranken der Höchstbeträge werden an beiden Enden erreicht; 61 Monate
    sind nicht verfolgbar, 60 noch, und 61 + 12 auch nicht. -/
theorem allgemeine_saetze_beispiele :
    Bodenfunde.verbotenAbs1 { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } = true ∧
    Bodenfunde.verbotenAbs2 { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } = true ∧
    deliktFuerSuche { sondengaenger with grundstueckMitGeschuetztemDenkmal := true }
      = some .nachforschungOhneBewilligung ∧
    verfallMoeglich .nachforschungOhneBewilligung = true ∧
    deliktFuerSuche { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true }
      = some .metallsuchgeraetAufGeschuetztemGrund ∧
    verfallMoeglich .metallsuchgeraetAufGeschuetztemGrund = false ∧
    hoechstCent .veraeusserungOhneBewilligung true = some 210000 ∧
    hoechstCent .veraenderung true = some 5080000 ∧
    verfolgbarNachAbs9 60 = true ∧ verfolgbarNachAbs9 61 = false ∧
    deliktFuerSuche { sondengaenger with bewilligt := true,
                                         grundstueckMitGeschuetztemDenkmal := true } = none ∧
    verfolgbarNachAbs9 (61 + 12) = false := by
  decide

end AustrianLawLean.DMSG.Strafen

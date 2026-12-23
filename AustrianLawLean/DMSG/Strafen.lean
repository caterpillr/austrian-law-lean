import AustrianLawLean.DMSG.Veraenderung
import AustrianLawLean.DMSG.Bodenfunde
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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
* **§ 37 Abs 9 DMSG:** „Die Verjährungsfrist gemäß § 31 Abs. 1 und 2 des Verwaltungsstrafgesetzes 1991 (VStG),
  BGBl. I Nr. 52, beginnt bei den in den Abs. 2 bis 5 aufgezählten Delikten erst ab dem Zeitpunkt, zu dem das
  Bundesdenkmalamt von den unerlaubt vorgenommenen Handlungen oder Unterlassungen Kenntnis erlangt hat und die
  schuldtragende Person ausgeforscht ist; die Frist endet jedenfalls fünf Jahre nach Beendigung der Tat.“
* **§ 22 Abs 2 VStG** (`NOR40147707`, abgerufen am 22. Dezember 2026; Auszug): „Hat jemand durch mehrere
  selbstständige Taten mehrere Verwaltungsübertretungen begangen oder fällt eine Tat unter mehrere einander nicht
  ausschließende Strafdrohungen, so sind die Strafen nebeneinander zu verhängen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurden die Kernnormen des Pakets beim VwGH (`ris.py judikatur "DMSG §1"`, `"DMSG §3"`, `"DMSG §5"`
und `"DMSG §8"`, `"DMSG §10"`); zu § 37 wurde damals nicht eigens abgefragt (später siehe unten), keine Rechtsprechung verwendet.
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
Zum Zusammentreffen und zur Verjährung (Issue #1003, abgefragt am 22. Dezember 2026): `ris.py judikatur "DMSG §37"`
beim VwGH (10 Treffer in den Rechtssätzen) und `"VStG §22 Abs2"` beim VwGH (184 Treffer, die ersten zehn gezeigt);
unter den gezeigten keine Entscheidung zum Verhältnis von § 37 Abs 3 Z 2 zu Abs 4 Z 5 und keine zu Abs 9.
Zum allgemeinen Maßstab der Konsumtion (**nicht** zum DMSG): VwGH RS zu Ro 2025/04/0007, 2026-06-24,
`ECLI:AT:VWGH:2026:RO2025040007.J15` (Stammrechtssatz Ro 2022/02/0024): »Das Vorliegen einer Konsumtion ist zu
bejahen, wenn durch zwei Übertretungen dasselbe Rechtsgut verletzt wird und das eine Delikt das andere zwingend
nach sich zieht«. Ob das hier zutrifft, entscheidet das Modell nicht.

Zur früheren Fassung der Verjährungsregel (§ 37 Abs 7, `NOR40152005`) auch bei den Landesverwaltungsgerichten gesucht
(23. Dezember 2026): `ris.py judikatur "DMSG §37" --gericht Lvwg` (8 Treffer) und zusätzlich `--suchworte "Bundesdenkmalamt
Kenntnis Verfolgungsverjährung ausgeforscht" --entscheidungstexte` (3 Treffer: Burgenland, Niederösterreich, Kärnten;
die Kärntner Entscheidung wurde nicht gelesen).
LVwG Niederösterreich, LVwG-S-2897/001-2019, 16. 9. 2020,
`ECLI:AT:LVWGNI:2020:LVwG.S.2897.001.2019`: »Demnach beginnt die Verjährungsfrist gemäß § 31 Abs. 2 VStG (gemeint: § 31 Abs. 1 VStG idgF, siehe dazu im nachfolgenden Absatz) erst ab dem Zeitpunkt, zu dem das Bundesdenkmalamt von den unerlaubt vorgenommenen Handlungen oder Unterlassungen Kenntnis erlangt hat und die schuldtragende Person ausgeforscht ist.«
Zur unterbliebenen Anpassung an BGBl. I Nr. 33/2013 sagt das Gericht in derselben Entscheidung,
`ECLI:AT:LVWGNI:2020:LVwG.S.2897.001.2019`, sie »beruht offenkundig auf einem Versehen«.
Das LVwG Burgenland (E 161/10/2022.001/010, 3. 3. 2022, `ECLI:AT:LVWGBU:2022:E.161.10.2022.001.010`) rechnet die
Jahresfrist ab dem Ende des angelasteten Tatzeitraums, ohne § 37 Abs 7 zu erörtern.

## Spannungen

### Frühere Fassung: Hinausschieben auch der Verfolgungsverjährung
**Art:** Novelle

**Wortlaut:** § 37 Abs 7 DMSG in der bis 31. August 2024 geltenden Fassung: „Die Verjährungsfrist gemäß § 31 Abs. 2 VStG beginnt bei den in den Abs. 2 bis 4 aufgezählten Delikten erst ab dem Zeitpunkt“ (`NOR40152005`)

**Rechtsprechung:** LVwG Niederösterreich, LVwG-S-2897/001-2019, 16. 9. 2020, `ECLI:AT:LVWGNI:2020:LVwG.S.2897.001.2019`: »Demnach beginnt die Verjährungsfrist gemäß § 31 Abs. 2 VStG (gemeint: § 31 Abs. 1 VStG idgF, siehe dazu im nachfolgenden Absatz)«

**Modell:** Für Taten, die vor dem 1. September 2024 beendet wurden, gibt `verjaehrungAbs9` keine Antwort (`altfallNichtModelliert`): weder die Lesart nach dem Wortlaut noch die des Gerichts wird gerechnet.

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
  oder 2 verletzt ist; bei beiden Verstößen nennt `deliktFuerSuche` nur die Nachforschung (höherer Höchstbetrag),
  ob daneben die Verwendung des Geräts nach Abs 4 Z 5 gesondert zu bestrafen ist (§ 22 Abs 2 VStG) oder darin
  aufgeht, führt `geraetGesondert` als Wertung mit Voreinstellung offen (`geraetGesondert_offen_gdw`); der Verfall kommt nur bei einem Verstoß gegen Abs 1 in Betracht; mit
  Bewilligung stellt es nie ein Delikt der Suche fest (die Berichtspflicht nach § 10 Abs 9, Abs 4 Z 6, und die
  Fundmeldung bleiben davon unberührt und sind nicht modelliert).
  `hoechstCent_schranken` gilt für alle Delikte.
* **Verjährung nach Abs 9 (`verjaehrungAbs9`):** Für vor dem 1. September 2024 beendete Taten sagt die Funktion
  nur `altfallNichtModelliert` (`abs9_altfall_grenze`). Abs 9 gilt nur für die Delikte der Abs 2 bis 5, für die Zerstörung
  gibt die Funktion `none` (`abs9_nicht_fuer_zerstoerung`). Die Fristen des § 31 Abs 1 und 2 VStG laufen erst ab dem
  späteren der Tage, an denen das Bundesdenkmalamt Kenntnis erlangt hat und die schuldtragende Person ausgeforscht
  ist; fehlt eines von beiden, tritt nur die Höchstfrist ein (`ohne_kenntnis_nur_hoechstfrist`). Ein Verfahren kann
  so noch zulässig sein, wo nach § 31 VStG allein Verfolgungsverjährung eingetreten wäre
  (`abs9_spaeter_als_vstg`). Spätestens nach den fünf Jahren ab Beendigung, um die nicht eingerechneten Tage und
  die Verschiebung verlängert (Lesart, siehe unten), ist Schluss (`hoechstfrist_endgueltig`, `hoechstfrist_bleibt`).

**Lesarten zu Abs 9:**
* Die Höchstfrist „jedenfalls fünf Jahre“ begrenzt die Jahresfrist und die Dreijahresfrist; geprüft wird der Tag
  des Straferkenntnisses.
* Ob sich ihr Ende nach § 33 Abs 2 AVG verschiebt und ob die nach § 31 Abs 2 VStG nicht eingerechneten Zeiten sie
  verlängern, sagt der Text nicht: Nach dem rechnerischen Tag bis zum Ende mit beiden Verlängerungen zusammen ist das
  Ergebnis offen, sofern nicht schon eine Frist des § 31 VStG abgelaufen ist. Die Fristen des § 31 VStG selbst rechnet
  `VStG.Verjaehrung` (mit Verschiebung).
* Die nicht eingerechneten Tage sind getrennt einzugeben: die vor dem Beginn nach Abs 9 (sie zählen nur für die
  Höchstfrist) und die ab dem Beginn (sie verlängern auch die drei Jahre).
* Eine Verfolgungshandlung, die nach der Beendigung, aber vor Beginn der Frist gesetzt wurde, wahrt die Jahresfrist.
* Die Tat ist mit dem Tag beendet (kein später eingetretener Erfolg, § 31 Abs 1 Satz 2 VStG).

## Nicht modelliert

* Die Zuständigkeit im Einzelnen, das Verfahren nach dem VStG, die Strafbemessung und die Berücksichtigung
  von Verhältnismäßigkeit und Zumutbarkeit (§ 37 Abs 7; Ermessen), Äußerung des Bundesdenkmalamtes (Abs 8).
* Ob § 7 Abs 1 StGB auf Abs 1 anzuwenden ist (Anwendung, keine Rechtsprechung zu § 37 gefunden), die
  Subsidiarität gegenüber strengeren gerichtlichen Strafen (etwa
  schwere Sachbeschädigung, StGB).
* Weitere Delikte des § 37 (Abs 2 Z 2 und 3, Abs 3 Z 1, Abs 4 Z 3, 4, 6 bis 8), Wertersatzstrafe (Abs 6),
  die Verjährung der Zerstörung (StGB), Übergangsrecht für Taten vor dem Inkrafttreten der Fassung
  BGBl. I Nr. 41/2024 (`altfallNichtModelliert`), Vollstreckungsverjährung (§ 31 Abs 3 VStG), Verfall (Abs 3 Satz 2; ob er den Eigentumsanteil nach § 399 ABGB
  verdrängt, ist offen), Verbleib der Gelder (Abs 10).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37 DMSG, § 22 Abs 2 VStG | `nur_zerstoerung_gerichtlich`, `rangfolge_hoechstbetraege`, `fahrlaessig_nicht_nach_37`, `abs9_spaeter_als_vstg`

namespace AustrianLawLean.DMSG.Strafen

open Bodenfunde (sondengaenger)
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle (Monoton)
open AVG.Fristen
open VStG.Verjaehrung (Tat verfolgungsfristEnde strafbarkeitsfristEndeKal)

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

/-! ### Verjährung (§ 37 Abs 9) -/

/-- Ergebnis der Verjährungsprüfung eines Delikts nach Abs 2 bis 5. -/
inductive Verjaehrung where
  /-- Zum geprüften Tag weder nach § 31 VStG noch nach der Höchstfrist verjährt. -/
  | nichtVerjaehrt
  /-- § 31 Abs 1 VStG: binnen eines Jahres ab dem Beginn nach Abs 9 keine Verfolgungshandlung. -/
  | verfolgungsverjaehrt
  /-- § 31 Abs 2 VStG: Straferkenntnis erst nach drei Jahren ab dem Beginn nach Abs 9. -/
  | strafbarkeitsverjaehrt
  /-- Abs 9: Die fünf Jahre nach Beendigung der Tat sind jedenfalls abgelaufen. -/
  | hoechstfristAbgelaufen
  /-- Straferkenntnis nach dem rechnerischen Ende der fünf Jahre, aber nicht nach dem Ende mit nicht eingerechneten
      Zeiten und Verschiebung, und keine Frist des § 31 VStG abgelaufen (Lesart, siehe Kopf). -/
  | offen
  /-- Tat vor dem 1. September 2024 beendet. § 42 Abs 2 DMSG (`NOR40261049`): „§ 37 samt Überschrift, § 38, § 39 Abs. 2, § 40 samt Überschrift, § 41 samt Überschrift sowie § 43 samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 41/2024 treten mit 1. September 2024 in Kraft.“
      Die frühere Fassung (§ 37 Abs 7, `NOR40152005`) nennt nur § 31 Abs 2 VStG; LVwG Niederösterreich wendet sie auch auf
      Abs 1 an (siehe Spannungen), und welche Fassung nach § 1 Abs 2 VStG gilt, ist nicht modelliert. -/
  | altfallNichtModelliert
  deriving DecidableEq, Repr

/-- § 37 Abs 9: Beginn der Fristen des § 31 Abs 1 und 2 VStG: erst wenn das Bundesdenkmalamt Kenntnis hat
    **und** die schuldtragende Person ausgeforscht ist, frühestens mit der Beendigung. `none`: Die Fristen
    laufen noch nicht. -/
def beginnAbs9 (beendet : Datum) (kenntnisBda ausgeforscht : Option Datum) : Option Datum :=
  match kenntnisBda, ausgeforscht with
  | some k, some a =>
    let spaeter := if Grundlagen.Datum.le k a then a else k
    some (if Grundlagen.Datum.le spaeter beendet then beendet else spaeter)
  | _, _ => none

/-- § 37 Abs 9, letzter Halbsatz: rechnerisches Ende der fünf Jahre nach Beendigung der Tat. -/
def hoechstfristEnde (beendet : Datum) : Tag := (plusJahre beendet 5).toTag

/-- Die Fristen des § 31 Abs 1 und 2 VStG ab dem Beginn nach Abs 9. `none`: nichts davon abgelaufen. -/
def vstgAbgelaufen (k : Kalender) (beendet beginn : Datum) (nichtEingerechnet : Nat) (handlungen : List Tag)
    (erlassen : Tag) : Option Verjaehrung :=
  let jahr := verfolgungsfristEnde (some k) { abgeschlossen := beginn }
  if jahr < erlassen ∧ handlungen.any (fun h => decide (beendet.toTag ≤ h ∧ h ≤ jahr)) = false then
    some .verfolgungsverjaehrt
  else if strafbarkeitsfristEndeKal (some k) { abgeschlossen := beginn } nichtEingerechnet < erlassen then
    some .strafbarkeitsverjaehrt
  else none

/-- § 37 Abs 9 DMSG mit § 31 Abs 1 und 2 VStG: Ist die Bestrafung am Tag `erlassen` (Straferkenntnis) noch
    zulässig? `beendet` ist der Tag der Beendigung der Tat, `handlungen` sind die Tage der Verfolgungshandlungen,
    `gehemmtVorBeginn` und `gehemmtAbBeginn` die nach § 31 Abs 2 VStG nicht eingerechneten Tage vor bzw. ab dem Beginn nach Abs 9 (laufen die Fristen noch nicht, sind alle „vor Beginn“), `k` der Kalender der Verschiebung. `none`: Abs 9 gilt
    nicht (Zerstörung nach Abs 1) oder die Eingabe ist unmöglich (ein Straferkenntnis vor der Beendigung der Tat; bei
    Taten vor dem 1. September 2024 wird das nicht geprüft). -/
def verjaehrungAbs9 (k : Kalender) (d : Delikt) (beendet : Datum) (kenntnisBda ausgeforscht : Option Datum)
    (gehemmtVorBeginn gehemmtAbBeginn : Nat) (handlungen : List Tag) (erlassen : Tag) : Option Verjaehrung :=
  if d = .zerstoerung then none
  else if beendet.toTag < (⟨2024, 9, 1⟩ : Datum).toTag then some .altfallNichtModelliert
  else if erlassen < beendet.toTag then none
  else
    let ende := hoechstfristEnde beendet
    if verschiebe k maxVerschiebung (ende + gehemmtVorBeginn + gehemmtAbBeginn) < erlassen then
      some .hoechstfristAbgelaufen
    else
      match (beginnAbs9 beendet kenntnisBda ausgeforscht).bind
          (fun b => vstgAbgelaufen k beendet b gehemmtAbBeginn handlungen erlassen) with
      | some v => some v
      | none => if ende < erlassen then some .offen else some .nichtVerjaehrt

/-- Befund (§ 37 Abs 9): Die Funktion antwortet genau dann nicht, wenn es um die Zerstörung (Abs 1) geht oder das
    Straferkenntnis vor der Beendigung einer Tat läge, die ab dem 1. September 2024 beendet wurde. -/
theorem abs9_nicht_fuer_zerstoerung (k : Kalender) (d : Delikt) (b : Datum) (kb a : Option Datum) (m n : Nat)
    (hs : List Tag) (e : Tag) : verjaehrungAbs9 k d b kb a m n hs e = none ↔
      d = .zerstoerung ∨ (¬ b.toTag < (⟨2024, 9, 1⟩ : Datum).toTag ∧ e < b.toTag) := by
  unfold verjaehrungAbs9
  by_cases h : d = .zerstoerung
  · simp [h]
  · simp only [h, ite_false, false_or]
    by_cases halt : b.toTag < (⟨2024, 9, 1⟩ : Datum).toTag
    · simp [halt]
    · by_cases he : e < b.toTag
      · simp [halt, he]
      · simp only [halt, he, ite_false, and_false, iff_false]
        split
        · simp
        · split
          · simp
          · split <;> simp

/-- Befund (§ 37 Abs 9 letzter Halbsatz): Nach dem spätesten in Betracht kommenden Ende (fünf Jahre,
    nicht eingerechnete Zeiten, dann Verschiebung) ist die Höchstfrist abgelaufen, gleichgültig wann das Bundesdenkmalamt Kenntnis
    erlangt hat und welche Verfolgungshandlungen es gab. -/
theorem hoechstfrist_endgueltig (k : Kalender) (d : Delikt) (hd : d ≠ .zerstoerung) (b : Datum)
    (kb a : Option Datum) (m n : Nat) (hs : List Tag) (e : Tag)
    (hneu : ¬ b.toTag < (⟨2024, 9, 1⟩ : Datum).toTag) (he : ¬ e < b.toTag)
    (h1 : verschiebe k maxVerschiebung (hoechstfristEnde b + m + n) < e) :
    verjaehrungAbs9 k d b kb a m n hs e = some .hoechstfristAbgelaufen := by
  simp [verjaehrungAbs9, hd, hneu, he, h1]

/-- Befund: Ist die Höchstfrist an einem Tag abgelaufen, dann auch an jedem späteren. -/
theorem hoechstfrist_bleibt (k : Kalender) (d : Delikt) (b : Datum) (kb a : Option Datum) (m n : Nat)
    (hs : List Tag) (e e' : Tag) (hle : e ≤ e')
    (h : verjaehrungAbs9 k d b kb a m n hs e = some .hoechstfristAbgelaufen) :
    verjaehrungAbs9 k d b kb a m n hs e' = some .hoechstfristAbgelaufen := by
  have hd : d ≠ .zerstoerung := fun hz => by simp [verjaehrungAbs9, hz] at h
  have hneu : ¬ b.toTag < (⟨2024, 9, 1⟩ : Datum).toTag := fun hz => by simp [verjaehrungAbs9, hd, hz] at h
  have he : ¬ e < b.toTag := fun hz => by simp [verjaehrungAbs9, hd, hneu, hz] at h
  have he' : ¬ e' < b.toTag := fun hz => he (Nat.lt_of_le_of_lt hle hz)
  have hb : verschiebe k maxVerschiebung (hoechstfristEnde b + m + n) < e := by
    by_cases hc : verschiebe k maxVerschiebung (hoechstfristEnde b + m + n) < e
    · exact hc
    · exfalso
      simp only [verjaehrungAbs9, hd, hneu, he, hc, ite_false] at h
      split at h
      · rename_i v hv
        obtain ⟨bg, _, hbg⟩ := Option.bind_eq_some_iff.mp hv
        unfold vstgAbgelaufen at hbg
        dsimp only at hbg
        split at hbg
        · simp_all
        · split at hbg <;> simp_all
      · split at h <;> simp at h
  exact hoechstfrist_endgueltig k d hd b kb a m n hs e' hneu he' (Nat.lt_of_lt_of_le hb hle)

/-- Befund (§ 37 Abs 9): Solange das Bundesdenkmalamt keine Kenntnis hat oder die schuldtragende Person nicht
    ausgeforscht ist, gibt es weder Verfolgungs- noch Strafbarkeitsverjährung; es bleibt die Höchstfrist. -/
theorem ohne_kenntnis_nur_hoechstfrist (k : Kalender) (d : Delikt) (b : Datum) (kb a : Option Datum)
    (h : kb = none ∨ a = none) (m n : Nat) (hs : List Tag) (e : Tag) :
    verjaehrungAbs9 k d b kb a m n hs e ≠ some .verfolgungsverjaehrt ∧
    verjaehrungAbs9 k d b kb a m n hs e ≠ some .strafbarkeitsverjaehrt := by
  have hb : beginnAbs9 b kb a = none := by
    rcases h with h | h <;> subst h
    · rfl
    · cases kb <;> rfl
  unfold verjaehrungAbs9
  rw [hb]
  dsimp only [Option.bind]
  split
  · simp
  · split
    · simp
    · split
      · simp
      · split
        · simp
        · split <;> simp

/-- Befund (§ 37 Abs 9 gegen § 31 VStG allein), an einem Beispiel: Veränderung beendet am 1. Juni 2025, Kenntnis
    des Bundesdenkmalamtes am 1. März 2028, Person ausgeforscht am 1. März 2029, Verfolgungshandlung am 15. März
    2029. Nach § 31 Abs 1 VStG allein wäre längst Verfolgungsverjährung eingetreten, nach Abs 9 ist ein
    Straferkenntnis am 31. Mai 2030 noch möglich. Die fünf Jahre enden rechnerisch am Samstag, 1. Juni 2030: von
    da bis Montag, 3. Juni, offen, ab dem 4. Juni abgelaufen. Der Beispielkalender `kalender2026` kennt nur die
    Feiertage 2026 und 2027; keiner der geprüften Tage ist ein Feiertag. -/
theorem abs9_spaeter_als_vstg :
    VStG.Verjaehrung.pruefe (some kalender2026) { abgeschlossen := ⟨2025, 6, 1⟩ } 0 [tagNr 2029 3 15]
      (tagNr 2030 5 31) = .verfolgungsverjaehrt ∧
    (let f := verjaehrungAbs9 kalender2026 .veraenderung ⟨2025, 6, 1⟩ (some ⟨2028, 3, 1⟩) (some ⟨2029, 3, 1⟩) 0 0
      [tagNr 2029 3 15]
     f (tagNr 2030 5 31) = some .nichtVerjaehrt ∧ f (tagNr 2030 6 1) = some .nichtVerjaehrt ∧
     f (tagNr 2030 6 2) = some .offen ∧ f (tagNr 2030 6 3) = some .offen ∧
     f (tagNr 2030 6 4) = some .hoechstfristAbgelaufen) := by
  decide

/-- Grenzen der Jahresfrist ab dem Beginn nach Abs 9 (Beginn Donnerstag, 1. März 2029, Ende Freitag, 1. März
    2030): ohne Verfolgungshandlung am 1. März noch nicht verjährt, am 2. März schon; eine Handlung vor Kenntnis
    des Bundesdenkmalamtes (Lesart) wahrt die Frist; die frühere Kenntnis allein, ohne Ausforschung, setzt nichts
    in Gang; 30 nicht eingerechnete Tage machen aus dem 4. Juni 2030 offen, letzter offener Tag ist Montag, 1. Juli 2030. -/
theorem abs9_grenzen :
    let f := fun a hs m e =>
      verjaehrungAbs9 kalender2026 .metallsuchgeraetAufGeschuetztemGrund ⟨2025, 6, 1⟩ (some ⟨2028, 3, 1⟩) a m 0 hs e
    f (some ⟨2029, 3, 1⟩) [] 0 (tagNr 2030 3 1) = some .nichtVerjaehrt ∧
    f (some ⟨2029, 3, 1⟩) [] 0 (tagNr 2030 3 2) = some .verfolgungsverjaehrt ∧
    f (some ⟨2029, 3, 1⟩) [tagNr 2026 3 2] 0 (tagNr 2030 3 4) = some .nichtVerjaehrt ∧
    f none [] 0 (tagNr 2030 3 4) = some .nichtVerjaehrt ∧
    f none [] 30 (tagNr 2030 6 4) = some .offen ∧
    f none [] 30 (tagNr 2030 7 1) = some .offen ∧
    f none [] 30 (tagNr 2030 7 2) = some .hoechstfristAbgelaufen := by
  decide

/-- Grenze der Dreijahresfrist: Kenntnis und Ausforschung am 2. März 2026 (Montag), die drei Jahre enden am
    Freitag, 2. März 2029: an diesem Tag noch nicht verjährt, am Samstag, 3. März, schon; 30 nicht eingerechnete
    Tage vor dem Beginn ändern daran nichts, 30 Tage ab dem Beginn verlängern die drei Jahre. -/
theorem abs9_dreijahresfrist :
    let f := fun m n e => verjaehrungAbs9 kalender2026 .veraenderung ⟨2025, 6, 1⟩ (some ⟨2026, 3, 2⟩)
      (some ⟨2026, 3, 2⟩) m n [tagNr 2026 4 1] e
    f 0 0 (tagNr 2029 3 2) = some .nichtVerjaehrt ∧ f 0 0 (tagNr 2029 3 3) = some .strafbarkeitsverjaehrt ∧
    f 30 0 (tagNr 2029 3 3) = some .strafbarkeitsverjaehrt ∧ f 0 30 (tagNr 2029 3 3) = some .nichtVerjaehrt := by
  decide

/-- Grenze des Übergangs: Beendigung am 31. August 2024 gibt keine Aussage, am 1. September 2024 gilt Abs 9. -/
theorem abs9_altfall_grenze :
    let f := fun b => verjaehrungAbs9 kalender2026 .veraenderung b none none 0 0 [] (tagNr 2026 6 1)
    f ⟨2024, 8, 31⟩ = some .altfallNichtModelliert ∧ f ⟨2024, 9, 1⟩ = some .nichtVerjaehrt := by
  decide

/-- Beginn nach Abs 9 ist der spätere der beiden Tage, auch wenn die Kenntnis nach der Ausforschung liegt: Beendigung
    am 1. Juni 2025, ausgeforscht am 1. März 2028, Kenntnis am 1. März 2029; die Jahresfrist endet am Freitag, 1. März
    2030. Eine Verfolgungshandlung an diesem letzten Tag oder am Tag der Beendigung wahrt sie, eine am Tag danach oder vor
    der Beendigung nicht (geprüft wird am 4. März 2030). -/
theorem abs9_beginn_und_handlung :
    let f := fun h => verjaehrungAbs9 kalender2026 .metallsuchgeraetAufGeschuetztemGrund ⟨2025, 6, 1⟩
      (some ⟨2029, 3, 1⟩) (some ⟨2028, 3, 1⟩) 0 0 [h] (tagNr 2030 3 4)
    f (tagNr 2030 3 1) = some .nichtVerjaehrt ∧ f (tagNr 2030 3 2) = some .verfolgungsverjaehrt ∧
    f (tagNr 2025 5 31) = some .verfolgungsverjaehrt ∧ f (tagNr 2025 6 1) = some .nichtVerjaehrt := by
  decide

/-- Grenze der unmöglichen Eingabe: Ein Straferkenntnis am Tag vor der Beendigung der Tat gibt keine Antwort, eines am
    Tag der Beendigung schon. -/
theorem abs9_vor_beendigung :
    let f := fun e => verjaehrungAbs9 kalender2026 .veraenderung ⟨2025, 6, 1⟩ none none 0 0 [] e
    f (tagNr 2025 5 31) = none ∧ f (tagNr 2025 6 1) = some .nichtVerjaehrt := by
  decide

/-- Die Fristen des § 31 VStG nach Abs 9 rücken von einem freien Tag auf den nächsten Werktag: Die Jahresfrist ab dem
    2. März 2029 endet am Samstag, 2. März 2030, also am Montag, 4. März; die drei Jahre ab dem 6. März 2029 enden am
    Samstag, 6. März 2032, also am Montag, 8. März (Beendigung am 1. Jänner 2028, damit die fünf Jahre nicht früher
    ablaufen). -/
theorem abs9_freie_tage :
    let f := fun b hs e => verjaehrungAbs9 kalender2026 .veraenderung ⟨2028, 1, 1⟩ (some b) (some b) 0 0 hs e
    f ⟨2029, 3, 2⟩ [] (tagNr 2030 3 4) = some .nichtVerjaehrt ∧
    f ⟨2029, 3, 2⟩ [] (tagNr 2030 3 5) = some .verfolgungsverjaehrt ∧
    f ⟨2029, 3, 6⟩ [tagNr 2029 4 2] (tagNr 2032 3 8) = some .nichtVerjaehrt ∧
    f ⟨2029, 3, 6⟩ [tagNr 2029 4 2] (tagNr 2032 3 9) = some .strafbarkeitsverjaehrt := by
  decide

/-! ### Zusammentreffen der Verbote des § 10 -/

/-- § 37 Abs 3 Z 2 und Abs 4 Z 5 mit § 22 Abs 2 VStG: Ist die Verwendung des Metallsuchgeräts nach § 10 Abs 2
    gesondert zu bestrafen? Nein ohne Verstoß gegen Abs 2, ja, wenn nur Abs 2 verletzt ist (den Vorsatz prüft `rahmen`, nicht diese Funktion). Sind beide Verbote
    verletzt, ist es die Rechtsfrage `echteKonkurrenz`: Schließen die Strafdrohungen einander nicht aus (dann
    nebeneinander), oder geht die Geräteverwendung in der Nachforschung auf? -/
def geraetGesondert (n : Bodenfunde.Nachforschung) (echteKonkurrenz : Wertung := .offen) : Wertung :=
  if Bodenfunde.verbotenAbs2 n = false then .nein
  else if Bodenfunde.verbotenAbs1 n = false then .ja
  else echteKonkurrenz

/-- Befund: Offen ist die gesonderte Bestrafung genau dann, wenn beide Verbote verletzt sind und die Rechtsfrage
    offen ist. -/
theorem geraetGesondert_offen_gdw (n : Bodenfunde.Nachforschung) (w : Wertung) :
    geraetGesondert n w = .offen ↔
      Bodenfunde.verbotenAbs1 n = true ∧ Bodenfunde.verbotenAbs2 n = true ∧ w = .offen := by
  unfold geraetGesondert
  cases Bodenfunde.verbotenAbs1 n <;> cases Bodenfunde.verbotenAbs2 n <;> simp

/-- Wer die Rechtsfrage entscheidet, ändert nichts an schon feststehenden Antworten. -/
theorem geraetGesondert_monoton (n : Bodenfunde.Nachforschung) : Monoton (fun w => geraetGesondert n w) := by
  intro a a' h
  unfold geraetGesondert
  split
  · exact Or.inr rfl
  · split
    · exact Or.inr rfl
    · exact h

/-- Beispiele: Der Sondengänger, der auf geschütztem Grund nach Denkmalen sucht, verletzt beide Verbote: offen,
    mit entschiedener Rechtsfrage ja oder nein; wer nicht nach Denkmalen sucht, nur Abs 2: ja; auf gewöhnlichem
    Acker nur Abs 1: nein. -/
theorem geraetGesondert_beispiele :
    geraetGesondert { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } = .offen ∧
    geraetGesondert { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } .ja = .ja ∧
    geraetGesondert { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } .nein = .nein ∧
    geraetGesondert { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true }
      = .ja ∧
    geraetGesondert sondengaenger = .nein := by
  decide

/-- Beispiele: Mit Vorsatz erhält die Veränderung ohne Bewilligung den Rahmen der Bezirksverwaltungsbehörde
    (50 800 Euro), die Zerstörung den des Landesgerichts (360 Tagessätze); ohne Vorsatz ist die
    Veränderung und die Zerstörung nicht nach § 37 strafbar. -/
theorem rahmen_beispiele :
    rahmen .veraenderung true = some ⟨.bezirksverwaltungsbehoerde, .geldCent 5080000⟩ ∧
    rahmen .zerstoerung true = some ⟨.landesgericht, .tagessaetze 360⟩ ∧
    rahmen .veraenderung false = none ∧
    rahmen .zerstoerung false = none := by
  decide

/-! ### Allgemeine Sätze (für alle Eingaben)

Die Beispielsätze oben prüfen einzelne Werte. Die folgenden gelten für jede Nachforschung und jede Dauer; sie
sind Folgerungen aus den Definitionen des Modells (Lesart der Zuordnung in `deliktFuerSuche`), keine
Aussagen über Rechtsprechung. Eigene Folgerungen sind `delikt_gdw_verboten`, `suche_verfall_gdw_abs1` und
`bewilligt_kein_delikt`; `hoechstCent_schranken` ist eine Fallunterscheidung über die acht Delikte (nur ausgewiesen:
kein Satz über das Gesetz, die Schranken sind die kleinste und die größte Zahl in § 37). -/

/-- Allgemein: Das Modell stellt zu einer Suche genau dann ein Delikt fest, wenn die Suche nach § 10
    Abs 1 oder 2 verboten ist. -/
theorem delikt_gdw_verboten (n : Bodenfunde.Nachforschung) :
    (deliktFuerSuche n).isSome = Bodenfunde.verboten n := by
  unfold deliktFuerSuche Bodenfunde.verboten
  cases h1 : Bodenfunde.verbotenAbs1 n <;> cases h2 : Bodenfunde.verbotenAbs2 n <;> simp

/-- Allgemein: Treffen Abs 1 und Abs 2 des § 10 zusammen, nennt `deliktFuerSuche` nur die Nachforschung
    ohne Bewilligung (§ 37 Abs 3 Z 2), also das Delikt mit dem höheren Höchstbetrag (25 400 gegen 5 000 Euro).
    Das ist eine Vereinfachung des Modells, keine Aussage über das Zusammentreffen: Ob daneben die Verwendung
    des Metallsuchgeräts nach § 37 Abs 4 Z 5 gesondert zu bestrafen ist (§ 22 Abs 2 VStG: mehrere einander nicht
    ausschließende Strafdrohungen, die Strafen sind nebeneinander zu verhängen) oder darin aufgeht, führt
    `geraetGesondert` als offene Wertung. Die Voraussetzung `_h2` wird im Beweis nicht gebraucht (Abs 1 hat im Modell Vorrang); sie nennt den
    Fall, für den der Satz gedacht ist. Der Satz ist mit `decide` an den Konstanten ausgewiesen, keine echte Allaussage
    über den Vergleich der Strafrahmen. -/
theorem beide_verbote_schwereres_delikt (n : Bodenfunde.Nachforschung)
    (h1 : Bodenfunde.verbotenAbs1 n = true) (_h2 : Bodenfunde.verbotenAbs2 n = true) :
    deliktFuerSuche n = some .nachforschungOhneBewilligung ∧
    ∃ a b, hoechstCent .metallsuchgeraetAufGeschuetztemGrund true = some a ∧
      hoechstCent .nachforschungOhneBewilligung true = some b ∧ a < b := by
  exact ⟨by simp [deliktFuerSuche, h1], 500000, 2540000, by decide, by decide, by decide⟩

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

/-- Beispiele zu den allgemeinen Sätzen: Auf dem geschützten Grundstück sucht der Sondengänger nach Denkmalen
    (beide Verbote): Nachforschung, Verfall möglich; ohne Suche nach Denkmalen nur das Gerät, kein Verfall;
    mit Bewilligung kein Delikt; die Schranken der Höchstbeträge werden an beiden Enden erreicht. -/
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
    deliktFuerSuche { sondengaenger with bewilligt := true,
                                         grundstueckMitGeschuetztemDenkmal := true } = none := by
  decide

end AustrianLawLean.DMSG.Strafen

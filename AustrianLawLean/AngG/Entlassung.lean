import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Entlassung wegen Vertrauensunwürdigkeit und erheblicher Ehrverletzung (§ 27 Z 1 und Z 6 AngG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Angestelltengesetz (BGBl. Nr. 292/1921, Gesetzesnummer 10008069): Art. 1 § 27 (`NOR12092396`). Keine kundgemachte künftige Fassung.

Zitate:
* **§ 27 (Einleitung):** „Als ein wichtiger Grund, der den Dienstgeber zur vorzeitigen Entlassung berechtigt, ist insbesondere anzusehen:“
* **§ 27 Z 1:** „Wenn der Angestellte im Dienste untreu ist, sich in seiner Tätigkeit ohne Wissen oder Willen des Dienstgebers von dritten Personen unberechtigte Vorteile zuwenden läßt, insbesondere entgegen der Bestimmung des § 13 eine Provision oder eine sonstige Belohnung annimmt, oder wenn er sich einer Handlung schuldig macht, die ihn des Vertrauens des Dienstgebers unwürdig erscheinen läßt;“
* **§ 27 Z 6:** „wenn der Angestellte sich Tätlichkeiten, Verletzungen der Sittlichkeit oder erhebliche Ehrverletzungen gegen den Dienstgeber, dessen Stellvertreter, deren Angehörige oder gegen Mitbedienstete zuschulden kommen läßt.“

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze; die Entscheidungen selbst nicht):

* **OGH RS0029845:** „Bei der Beurteilung der Frage, ob eine Äußerung als erhebliche Ehrverletzung und damit als Entlassungsgrund zu qualifizieren ist, kommt es darauf an, ob die Äußerung objektiv geeignet ist, ehrverletzend zu wirken und in concreto auch diese Wirkung gehabt hat.“
* **OGH RS0029827** (zuletzt 9 ObA 25/22z, 24. 3. 2022): „Der Ehrenbeleidigung muss eine Verletzungsabsicht in Bezug auf die im Tatbestand angeführten Personen zugrunde liegen. Sie muss objektiv geeignet sein, im erheblichen Maße ehrverletzend zu wirken und muss im gegenständlichen Fall diese Wirkung auch hervorgerufen haben.“
* **OGH RS0029876:** „Nicht notwendig ist, daß die Ehrverletzung öffentlich erfolgt und gerichtlich strafbar ist, doch haben Öffentlichkeit und Strafbarkeit der Ehrverletzung in der Regel ihre besondere Bedeutung für die Beurteilung der Erheblichkeit.“
* **OGH RS0029630:** „Entscheidend für die Beurteilung der Tatbestandsmäßigkeit einer Ehrenbeleidigung und der Zumutbarkeit der Weiterbeschäftigung sind die Umstände des Einzelfalles, wie Stellung des Arbeitnehmers im Betrieb, sein Bildungsgrad, die Art des Betriebes, der dort herrschende Umgangston, die Gelegenheit, bei der die Äußerung gefallen ist und das bisherige Verhalten des Arbeitnehmers.“
* **OGH RS0029646:** Werden ehrenrührige Tatsachen „nicht in beleidigender Absicht, sondern in Wahrung berechtigter Interessen oder in Ausübung einer berechtigten Kritik oder in einer subjektiv nicht unbegründeten, unter angemessener Schonung erstatteten Anzeige vorgebracht, dann fehlt ihnen der Charakter einer Ehrverletzung im Sinne des zitierten Entlassungstatbestandes“.
* **OGH RS0029754** (9 ObA 186/89 und weitere, 30. 8. 2022): „Bei Entlassung wegen grober Ehrverletzung trifft den Arbeitgeber die Beweislast für die ehrverletzende Behauptung, den Arbeitnehmer aber für die Wahrheit der erhobenen Beschuldigung bzw dafür, daß er hinreichende Gründe hatte, die Behauptung für wahr zu halten.“
* **OGH RS0060938:** „Eine an sich erhebliche Ehrverletzung rechtfertigt die Entlassung nicht, wenn besondere Umstände, etwa Erregung über das vorausgegangene Verhalten des Beleidigten, Verteidigung gegen einen vermeintlich ungerechtfertigten Vorwurf, langjährige Dienstzeit, Einmaligkeit des Vorfalles, sie im Einzelfall als noch entschuldbar erscheinen lassen.“
* **OGH RS0029868:** „Für das Vorliegen von Schuldausschließungsgründen ist der Arbeitnehmer beweispflichtig.“
* **OGH RS0029870:** „Auch wenn in einem Betrieb ein etwas rauherer Umgangston herrscht, rechtfertigt dies nicht ernstliche Angriffe gegen die Ehre eines anderen.“
* Zu Z 1 (Vertrauensunwürdigkeit) wurden keine Rechtssätze gelesen; ein RIS-Treffer zu „Facebook“ in der Norm-Suche zu § 27 AngG blieb aus (0 Treffer am 11. 12. 2026). Rechtsprechung zur Äußerung im Netz gegen den Dienstgeber ist hier nicht belegt.

## Modell

`wichtigerGrund` verbindet Z 1 (eine Wertung: Untreue, unberechtigter Vorteil oder Handlung, die den Angestellten des Vertrauens unwürdig erscheinen lässt) mit Z 6 (`Z6.pruefe`): Adressat im Kreis der Z 6 (`Adressat.geschuetzt`), Ehrverletzung (objektiv geeignet, tatsächliche Wirkung, Verletzungsabsicht), Erheblichkeit, keine berechtigte Kritik und keine erwiesene Wahrheit oder hinreichende Gründe, nicht entschuldbar.
Das Ergebnis `Ergebnis` hat einen Offen-Ausgang. `berechtigtOderNicht` führt es auf den Bool-Parameter von `AngG.Arbeitsvertrag.vorzeitigeAufloesungBerechtigt` zurück, ohne ein offenes Ergebnis zu verbergen.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Alle Wertungs-Felder haben die Voreinstellung `Wertung.offen`. Ein offenes Merkmal ergibt `offen`, nie „kein Entlassungsgrund“; ein feststehendes `nein` (etwa Adressat außerhalb des Kreises) schlägt jedes `offen`.
* **Beweislast ist keine Modellfrage:** RS0029754 und RS0029868 verteilen die Beweislast (Arbeitgeber: ehrverletzende Behauptung; Arbeitnehmer: Wahrheit, hinreichende Gründe, Schuldausschließung). **Lesart:** Dass Wahrheit oder hinreichende Gründe den Entlassungsgrund Z 6 entfallen lassen, ist eine Folgerung des Modells aus RS0029754 (Beweislast) und RS0029646 (berechtigte Interessen), nicht der Wortlaut eines Rechtssatzes. Das Modell kennt die Beweislast nicht; die Wertungen `wahrheitOderGutglaube` und `entschuldbar` sind nach dem Beweis zu setzen. Bleibt der Beweis aus, ist die Wertung `offen` oder `nein` je nach Beweisergebnis; das entscheidet der Aufrufer.
* `berechtigtOderNicht` liefert für `offen` `none`, nie `some false` (`offen_nicht_unberechtigt`).

## Befunde

* **Wortlaut und Rechtsprechung gehen bei der Entschuldbarkeit auseinander (Spannung unten):** Z 6 nennt „erhebliche Ehrverletzungen“; nach RS0060938 genügt auch eine an sich erhebliche Ehrverletzung nicht, wenn besondere Umstände sie als entschuldbar erscheinen lassen (`entschuldbar_kein_grund`).
* **Der Kreis der Adressaten ist geschlossen (`kreis_geschlossen`):** Dienstgeber, Stellvertreter, deren Angehörige und Mitbedienstete; Kunden und Dritte gehören nicht dazu (Wortlaut). Eine Äußerung über den Dienstgeber gegenüber Dritten kann trotzdem unter Z 1 fallen, das ist eine Wertung.
* **Nicht öffentlich oder nicht strafbar ist kein Gegengrund (RS0029876):** Öffentlichkeit und Strafbarkeit sind keine Voraussetzungen; das Modell hat dafür kein Feld, sondern die Wertung `erheblich`.

## Nicht modelliert

* Unverzüglichkeit der Entlassung, Verzicht auf das Entlassungsrecht, Folgen der berechtigten und der unberechtigten Entlassung (Kündigungsentschädigung, Abfertigung), die übrigen Ziffern 2 bis 5 des § 27, der Kündigungsschutz nach dem ArbVG und Sonderfälle (Betriebsrat).
* Die Meinungsfreiheit (Art 10 EMRK) im Arbeitsverhältnis: Der Arbeitgeber ist kein Staat; ob und wie die Meinungsfreiheit auf die Auslegung des § 27 wirkt (mittelbare Drittwirkung), ist hier nicht geprüft. Die Eingriffsprüfung in `StGG.Schranken` betrifft staatliche Eingriffe, nicht diese Entlassung.
* Betriebsgeheimnis und Verschwiegenheit (siehe `UWG.Geschaeftsgeheimnis`), Äußerungen eines Beamten (siehe `BDG.Dienstpflichten`).

## Spannungen

### Entschuldbare erhebliche Ehrverletzung als Entlassungsgrund
**Art:** Einschränkung

**Wortlaut:** § 27 Z 6 AngG „wenn der Angestellte sich … erhebliche Ehrverletzungen gegen den Dienstgeber … zuschulden kommen läßt“ (`NOR12092396`).

**Rechtsprechung:** OGH RS0060938: „Eine an sich erhebliche Ehrverletzung rechtfertigt die Entlassung nicht, wenn besondere Umstände … sie im Einzelfall als noch entschuldbar erscheinen lassen.“

**Modell:** Das Modell folgt der Rechtsprechung: `Z6.pruefe` verneint den Grund bei bejahter Entschuldbarkeit (`entschuldbar_kein_grund`). Nach dem Wortlaut allein wäre die erhebliche Ehrverletzung schon der Grund.

### Berechtigte Kritik ist keine Ehrverletzung im Sinn der Z 6
**Art:** Einschränkung

**Wortlaut:** § 27 Z 6 AngG „erhebliche Ehrverletzungen“ (`NOR12092396`).

**Rechtsprechung:** OGH RS0029646: Ehrenrührige Tatsachen, die „in Wahrung berechtigter Interessen oder in Ausübung einer berechtigten Kritik“ vorgebracht werden, dann „fehlt ihnen der Charakter einer Ehrverletzung im Sinne des zitierten Entlassungstatbestandes“.

**Modell:** `Z6.berechtigteKritik` ist eine eigene Wertung; bejaht, ist der Grund verneint (`berechtigte_kritik_kein_grund`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AngG.Entlassung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gegen wen richtet sich die Äußerung? Z 6 nennt den Dienstgeber, dessen Stellvertreter, deren Angehörige und Mitbedienstete. -/
inductive Adressat where
  | dienstgeber
  | stellvertreter
  | angehoerigeDesDienstgebers
  | angehoerigeDesStellvertreters
  | mitbediensteter
  /-- Jede andere Person (Kunden, Dritte, Behörden). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Gehört der Adressat zum Kreis der Z 6? -/
def Adressat.geschuetzt : Adressat → Bool
  | .sonstige => false
  | _ => true

/-- **Satz (geschlossener Kreis):** Die fünf genannten Adressaten sind geschützt, jede andere Person nicht. -/
theorem kreis_geschlossen :
    Adressat.dienstgeber.geschuetzt = true ∧ Adressat.stellvertreter.geschuetzt = true ∧
    Adressat.angehoerigeDesDienstgebers.geschuetzt = true ∧ Adressat.angehoerigeDesStellvertreters.geschuetzt = true ∧
    Adressat.mitbediensteter.geschuetzt = true ∧ Adressat.sonstige.geschuetzt = false := by
  decide

/-- Ergebnis der Prüfung, ob ein wichtiger Grund zur Entlassung vorliegt. -/
inductive Ergebnis where
  /-- Ein wichtiger Grund steht fest (nach den Wertungen des Aufrufers). -/
  | grundVorhanden
  /-- Kein wichtiger Grund nach Z 1 und Z 6 (feststehend). Das sagt nichts über die anderen Ziffern. -/
  | keinGrund
  /-- Nicht entschieden: eine Wertung ist offen. Nie wie „kein Grund“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Z 6: erhebliche Ehrverletzung gegen Dienstgeber, Stellvertreter, Angehörige oder Mitbedienstete. -/
structure Z6 where
  /-- Gegen wen richtet sich die Äußerung (Tatsache)? -/
  adressat : Adressat
  /-- Ist die Äußerung objektiv geeignet, ehrverletzend zu wirken, hat sie diese Wirkung gehabt, und liegt Verletzungsabsicht vor (RS0029845, RS0029827)? -/
  ehrverletzung : Wertung := .offen
  /-- Ist die Ehrverletzung erheblich (Umstände des Einzelfalls, Öffentlichkeit und Strafbarkeit haben in der Regel Bedeutung, RS0029876, RS0029630)? -/
  erheblich : Wertung := .offen
  /-- Wurde sie in Wahrung berechtigter Interessen oder in Ausübung berechtigter Kritik vorgebracht (RS0029646)? -/
  berechtigteKritik : Wertung := .offen
  /-- Ist die Wahrheit der Behauptung erwiesen oder sind hinreichende Gründe erwiesen, sie für wahr zu halten? RS0029754 verteilt dazu nur die Beweislast; dass beides die Ehrverletzung ausschließt, ist eine Lesart des Modells (Folgerung aus der Beweislastregel). -/
  wahrheitOderGutglaube : Wertung := .offen
  /-- Erscheint die Ehrverletzung nach besonderen Umständen als noch entschuldbar (Erregung, Verteidigung, lange Dienstzeit, Einmaligkeit; RS0060938)? -/
  entschuldbar : Wertung := .offen

namespace Z6

/-- Der Wertungskern der Z 6 als Kleene-Verknüpfung: Adressat im Kreis, Ehrverletzung, erheblich, und weder berechtigte Kritik noch Wahrheit oder Gutglaube noch Entschuldbarkeit. -/
def pruefe (s : Z6) : Wertung :=
  und (und (ofBool s.adressat.geschuetzt) (und s.ehrverletzung s.erheblich))
      (und (nicht s.berechtigteKritik) (und (nicht s.wahrheitOderGutglaube) (nicht s.entschuldbar)))

/-- Hilfssatz: Ein `nein` rechts macht jedes `und` zu `nein`. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by cases a <;> rfl

/-- Hilfssatz: Ein `nein` links macht jedes `und` zu `nein`. -/
theorem und_nein_links (a : Wertung) : und .nein a = .nein := by cases a <;> rfl

/-- **Satz (entschuldbar: kein Grund):** Ist die Ehrverletzung feststehend entschuldbar, besteht kein Entlassungsgrund nach Z 6, gleich wie die übrigen Merkmale ausgehen. -/
theorem entschuldbar_kein_grund (s : Z6) (h : s.entschuldbar = .ja) : pruefe s = .nein := by
  simp [pruefe, h, nicht, und_nein_rechts]

/-- **Satz (berechtigte Kritik: kein Grund):** Ist die Äußerung feststehend berechtigte Kritik, besteht kein Entlassungsgrund nach Z 6. -/
theorem berechtigte_kritik_kein_grund (s : Z6) (h : s.berechtigteKritik = .ja) : pruefe s = .nein := by
  simp [pruefe, h, nicht, und_nein_rechts, und_nein_links]

/-- **Satz (Adressat außerhalb des Kreises):** Richtet sich die Äußerung gegen eine sonstige Person, besteht kein Grund nach Z 6. -/
theorem sonstige_kein_grund (s : Z6) (h : s.adressat = .sonstige) : pruefe s = .nein := by
  simp [pruefe, h, Adressat.geschuetzt, ofBool, und_nein_links]

end Z6

/-- Der wichtige Grund aus Z 1 oder Z 6: Z 1 ist hier eine einzige Wertung (Untreue im Dienst, unberechtigter Vorteil oder eine Handlung, die den Angestellten des Vertrauens des Dienstgebers unwürdig erscheinen lässt). -/
def wichtigerGrund (z1 : Wertung) (z6 : Z6) : Wertung := oder z1 (Z6.pruefe z6)

/-- Das Ergebnis als `Ergebnis`: `ja` ist `grundVorhanden`, `nein` ist `keinGrund`, `offen` bleibt `offen`. -/
def Ergebnis.ofWertung : Wertung → Ergebnis
  | .ja => .grundVorhanden
  | .nein => .keinGrund
  | .offen => .offen

/-- Die Prüfung von Z 1 und Z 6. -/
def pruefe (z1 : Wertung) (z6 : Z6) : Ergebnis := Ergebnis.ofWertung (wichtigerGrund z1 z6)

/-- Die Brücke zu `AngG.Arbeitsvertrag.vorzeitigeAufloesungBerechtigt`: `some` nur bei entschiedenem Ergebnis, bei `offen` `none` (kein Bool für „offen“). -/
def berechtigtOderNicht : Ergebnis → Option Bool
  | .grundVorhanden => some (AngG.Arbeitsvertrag.vorzeitigeAufloesungBerechtigt true)
  | .keinGrund => some (AngG.Arbeitsvertrag.vorzeitigeAufloesungBerechtigt false)
  | .offen => none

/-- **Satz (offen bleibt offen in der Brücke):** Ein offenes Ergebnis wird nie als „nicht berechtigt“ weitergegeben. -/
theorem offen_nicht_unberechtigt : berechtigtOderNicht .offen = none := rfl

/-- Beispiel: Ehrverletzung gegen den Dienstgeber, erheblich, ohne Gegengrund (Beispiel; alle Wertungen entschieden). -/
def beispiel : Z6 :=
  { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := .ja, berechtigteKritik := .nein, wahrheitOderGutglaube := .nein, entschuldbar := .nein }

/-- Alle Ausgänge und die Brücke am Beispiel. -/
example :
    pruefe .nein beispiel = .grundVorhanden ∧
    pruefe .nein { beispiel with entschuldbar := .ja } = .keinGrund ∧
    pruefe .nein { beispiel with adressat := .sonstige } = .keinGrund ∧
    pruefe .nein { beispiel with erheblich := .offen } = .offen ∧
    pruefe .ja { beispiel with entschuldbar := .ja } = .grundVorhanden ∧
    berechtigtOderNicht (pruefe .nein beispiel) = some true ∧
    berechtigtOderNicht (pruefe .nein { beispiel with entschuldbar := .ja }) = some false ∧
    berechtigtOderNicht (pruefe .nein { beispiel with erheblich := .offen }) = none := by
  decide

/-- **Satz (Z 1 oder Z 6):** Steht Z 1 fest (`ja`), besteht ein wichtiger Grund, gleich wie Z 6 ausgeht (auch offen oder verneint). -/
theorem z1_genuegt (z6 : Z6) : pruefe .ja z6 = .grundVorhanden := by
  simp [pruefe, wichtigerGrund, oder, Ergebnis.ofWertung]

/-- **Satz (nur bei feststehendem Grund `grundVorhanden`):** Ist Z 1 verneint und Z 6 offen, ist das Ergebnis `offen`, nie `keinGrund`. -/
theorem offen_nie_kein_grund (z6 : Z6) (h : Z6.pruefe z6 = .offen) : pruefe .nein z6 = .offen := by
  simp [pruefe, wichtigerGrund, h, oder, Ergebnis.ofWertung]

end AustrianLawLean.AngG.Entlassung

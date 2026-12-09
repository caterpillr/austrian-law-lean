import AustrianLawLean.StVG.Strafzeit

/-!
# Strafvollzug: Unterbrechung der Freiheitsstrafe und Ausgang (§§ 99, 99a, 147 StVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG) § 99 (`NOR40281218`), § 99a (`NOR40281219`), § 147
(`NOR40145183`), § 93 (`NOR12037123`, nur Abs 2 als Verweisungsziel). Eine Abfrage mit `--datum 2030-01-01` liefert für diese Paragraphen dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. § 99 und § 99a gelten in dieser Fassung seit 1. November 2026.

Zitate:
* **§ 99 Abs 1 StVG:** „Ist ein Strafgefangener nach der Art und dem Beweggrund der strafbaren Handlung, derentwegen er verurteilt worden ist, sowie nach seinem Lebenswandel
  vor der Anhaltung und seiner Aufführung während dieser weder für die Sicherheit des Staates, noch für die der Person oder des Eigentums besonders gefährlich, so ist ihm auf
  seinen Antrag eine Unterbrechung der Freiheitsstrafe in der Dauer von höchstens acht Tagen, im Fall der Z 3 bis zu vierzehn Tagen, zu gewähren, 1. wenn die voraussichtlich noch
  zu verbüßende Strafzeit drei Jahre nicht übersteigt und der Strafgefangene die Unterbrechung benötigt, um im Inland a) einen Angehörigen oder einen anderen ihm besonders
  nahestehenden Menschen, der lebensgefährlich erkrankt oder verletzt ist, aufzusuchen, b) an dem Begräbnis einer dieser Personen teilzunehmen oder c) wichtige Familienangelegenheiten
  im Zusammenhang mit einem der in den lit. a und b angeführten Anlässe oder mit der Ehescheidung eines Angehörigen oder unaufschiebbare persönliche Angelegenheiten zu ordnen;
  2. wenn die voraussichtlich noch zu verbüßende Strafzeit ein Jahr nicht übersteigt und die Unterbrechung für den Wirtschaftsbetrieb, in dem der Strafgefangene tätig war,
  notwendig erscheint oder 3. soweit dies im Entlassungsvollzug zur Überführung eines Strafgefangenen in eine Einrichtung im Sinne des § 179a, die zum weiteren Aufenthalt nach einer
  Entlassung dient, notwendig ist.“ und „Die Unterbrechung darf nur gewährt werden, wenn eine Unterkunft und der Unterhalt des Strafgefangenen für die Zeit der Unterbrechung gesichert sind.“
* **§ 99 Abs 2 StVG:** „Die Unterbrechung ist zu widerrufen, wenn der Verurteilte versucht, sich dem weiteren Strafvollzug zu entziehen, wenn begründete Besorgnis besteht, daß er dies
  versuchen werde, oder wenn der dringende Verdacht besteht, daß er aufs neue eine gerichtlich strafbare Handlung begangen habe oder begehen werde.“
* **§ 99 Abs 4 StVG:** „Die Zeit der Unterbrechung ist in die Strafzeit einzurechnen. Wird jedoch die Unterbrechung widerrufen oder tritt der Verurteilte die Strafe nicht rechtzeitig wieder an,
  so ist die außerhalb der Strafhaft verbrachte Zeit in die Strafzeit nicht einzurechnen.“
* **§ 99a Abs 2 StVG:** „§ 99 Abs. 1 zweiter und dritter Satz sowie Abs. 2 bis 4 gilt dem Sinne nach.“ Der dritte Satz des § 99 Abs 1 verlangt gesicherte Unterkunft und gesicherten Unterhalt auch für den Ausgang.
* **§ 99a Abs 1 StVG:** „Einem im Sinne des § 99 Abs. 1 nicht besonders gefährlichen Strafgefangenen ist auf sein Ansuchen höchstens zweimal im Vierteljahr zu gestatten, die Anstalt in der
  Dauer von höchstens zwölf Stunden am Tag zu verlassen, wenn die voraussichtlich noch zu verbüßende Strafzeit drei Jahre nicht übersteigt, der Strafgefangene den Ausgang zu einem der im § 93
  Abs. 2 genannten Zwecke benötigt und wenn nach seiner Person, seinem Vorleben und seiner Aufführung während der Anhaltung zu erwarten ist, dass er den Ausgang nicht missbrauchen werde. Soweit
  es nach dem Zweck des Ausganges unter Bedachtnahme auf allfällige Reisebewegungen notwendig erscheint, darf die Dauer der Abwesenheit bis zu 48 Stunden betragen.“
* **§ 93 Abs 2 Satz 1 StVG (Verweisungsziel):** „Zur Regelung wichtiger persönlicher, wirtschaftlicher oder rechtlicher Angelegenheiten, die weder schriftlich erledigt noch bis zur Entlassung
  aufgeschoben werden können, sowie zur Aufrechterhaltung familiärer und sonstiger persönlicher Bindungen ist den Strafgefangenen in geeigneten Räumlichkeiten Gelegenheit zum Empfang von
  Besuchen in hiefür angemessener Häufigkeit und Dauer, erforderlichenfalls auch außerhalb der Besuchszeiten, zu geben.“
* **§ 147 Abs 1 StVG:** „Während des Entlassungsvollzuges sind einem Strafgefangenen auf sein Ansuchen zur Vorbereitung auf das Leben in Freiheit und zur Ordnung seiner Angelegenheiten ein oder
  mehrere Ausgänge im Inland in der Dauer von jeweils höchstens drei Tagen zuzüglich erforderlicher Reisebewegungen zu gestatten, wenn nach seiner Person, seinem Vorleben und seiner Aufführung
  während der Anhaltung zu erwarten ist, daß er den Ausgang nicht mißbrauchen werde, und wenn eine Unterkunft und der Unterhalt des Strafgefangenen für die Zeit des Ausganges gesichert sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StVG §99"` (fünf Treffer), `"StVG §99a"` (keine Treffer) und `"StVG §147"` (Justiz). Für das Modell von Belang:
* **RS0088402 (OGH 10Os160/75, 18.12.1975, zu § 99 StVG):** „Dem § 99 StVG läßt sich eine Begrenzung der Zahl der Strafunterbrechungen nicht entnehmen; es ist darin nur die Dauer der jeweils gewährten Strafunterbrechung
  mit höchstens acht Tagen begrenzt.“ Das Modell begrenzt deshalb nur die Dauer je Unterbrechung (`hoechstdauerTage`), nicht die Zahl der Unterbrechungen (der Rechtssatz stammt aus einer früheren Fassung des § 99; die
  Zahl der Ausgänge ist seit § 99a Abs 1 geregelt: `ausgang`).
* **RS0088399 (OGH 14Os33/92, 31.3.1992, zu §§ 99 Abs 4, 147 Abs 2 StVG):** „Die Anordnung und/oder der Vollzug der Nichteinrechnung der außerhalb der Strafhaft verbrachten Zeit einer Unterbrechung der Freiheitsstrafe oder
  eines Ausganges ist - ebenso wie die Nichteinrechnung einer im Hausarrest zugebrachten Zeit, jedoch aus anderen Gründen - nur bis zum Zeitpunkt der Entlassung (§ 148 StVG) möglich.“ Das Modell wendet die Nichteinrechnung auf das
  Strafende an (`nachUnterbrechung`, `widerruf_verschiebt_strafende`); der Zeitpunkt der Anordnung ist nicht modelliert.
* **RS0108630 (OGH 10ObS214/97m, 4.7.2018, zu §§ 99, 166 StVG):** „Während der Dauer der unwiderrufenen Unterbrechung des Strafvollzuges nach §§ 166, 99 StVG ruhen die Leistungen aus der Krankenversicherung gemäß § 89 Abs 1 Z 1 ASVG
  nicht. Diese Zeiten, zu welchem Zweck auch immer die Unterbrechung bewilligt wurde, sind nicht Zeiten der Anhaltung.“ Nicht modelliert (Sozialversicherungsrecht).
Die unbestimmten Begriffe („besonders gefährlich“, „nicht missbrauchen werde“, „benötigt“) sind Parameter des Modells.

## Befunde

* **Einrechnung (`widerruf_verschiebt_strafende`):** Die Zeit einer Unterbrechung oder eines Ausgangs zählt als verbüßt; wird sie widerrufen oder tritt der Verurteilte die Strafe nicht rechtzeitig an,
  zählt die außerhalb der Strafhaft verbrachte Zeit nicht, und das Strafende rückt um genau diese Tage nach hinten (Modell: Feld `nichtEingerechnet`).
* **Höchstdauer (`unterbrechung_hoechstens_vierzehn_tage`, `ausgang_hoechstens_48_stunden`):** Eine Unterbrechung ist höchstens acht Tage lang, zur Überführung in eine Einrichtung nach
  § 179a im Entlassungsvollzug bis zu vierzehn Tage; ein Ausgang nach § 99a höchstens zwölf Stunden, mit Reisebewegungen bis 48 Stunden.
* **Strafzeitgrenzen (`unterbrechung_restzeit_grenzen`):** Der Anlass in Z 1 (Angehörige, Begräbnis, Familienangelegenheiten) setzt voraus, dass die voraussichtlich noch zu verbüßende Strafzeit drei
  Jahre nicht übersteigt, der Anlass in Z 2 (Wirtschaftsbetrieb) ein Jahr; für die Überführung nach Z 3 gibt es keine Grenze.
* **Ehrliche Rechtsfolge (`Ergebnis`):** Es gibt mehrere Gründe für ein Nein (besonders gefährlich, Reststrafe zu lang, Dauer zu lang, Unterkunft ungesichert, Missbrauch zu erwarten); das Modell
  nennt den ersten, nicht ein bloßes „false“. Es gibt keinen Ausgang „zulässig“ bei Missbrauchsprognose (`ausgang_nie_bei_missbrauch`).

## Annahmen (Lesart)

* **Restzeit** „voraussichtlich noch zu verbüßende Strafzeit drei Jahre nicht übersteigt“: Das Modell vergleicht die Restzeit in Tagen (`Vollzug.rest`, Strafzeit ohne bedingte Entlassung) mit den Tagen
  bis `plusJahre` (Klemmregel). Das Gesetz sagt nicht, ob die voraussichtliche bedingte Entlassung die Restzeit verkürzt; das Modell nimmt die Strafzeit ohne bedingte Entlassung (Lesart).
* **Stunden und Tage:** Dauer in ganzen Stunden beziehungsweise Tagen; „höchstens zweimal im Vierteljahr“ zählt die Zahl der bereits bewilligten Ausgänge im laufenden Vierteljahr als Parameter.
* **Inland:** Die Anlässe der Z 1 (lit a bis c) setzen voraus, dass die Unterbrechung benötigt wird, um „im Inland“ tätig zu werden; das Modell hat dafür keinen Parameter (`Anlass` gilt nur für Zwecke im Inland).
  § 99 Abs 1 Satz 2 (die Unterbrechung zur Überführung nach Z 3 „kann auch mehrmals aufeinanderfolgend gewährt werden“) ist nicht modelliert: `hoechstdauerTage` gilt je Unterbrechung.
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `widerruf_verschiebt_strafende` und die Beispiele.
* **Wertungen** („nicht besonders gefährlich“, „Zweck des § 93 Abs 2“, ‚kein Missbrauch zu erwarten‘, ‚Unterkunft und Unterhalt gesichert‘) sind Parameter; die Reihenfolge der Prüfung ist
  Darstellungswahl.

## Nicht modelliert

* Die Entscheidung über Ausgang, Unterbrechung und Widerruf (§ 99 Abs 5, § 99a Abs 3, § 147 Abs 3), Auflagen, Bedingungen und die elektronische Aufsicht (§ 99 Abs 5 und 5a), die Verständigung der
  Sicherheitsbehörde, das Vorführen (§ 99 Abs 3) und die Entscheidung des Vollzugsgerichts über die Nichteinrechnung (§ 99 Abs 6, § 99a Abs 4, § 147 Abs 4).
* Die Ausgänge im gelockerten Vollzug nach § 126 Abs 2 Z 4 (bis zu vier im Monat auch zu anderen Zwecken: `StVG.Vollzugsformen`), Ausführungen und Ausgänge anderer Art, die Frage, wann ein Ausgang
  „widerrufen“ wird (§ 99a Abs 2 verweist dem Sinne nach auf § 99 Abs 2 bis 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVG.Ausgang

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.StVG.Strafzeit

/-- Die Anlässe einer Unterbrechung nach § 99 Abs 1 StVG. -/
inductive Anlass where
  /-- Z 1 lit a: einen lebensgefährlich erkrankten oder verletzten Angehörigen oder besonders nahestehenden Menschen aufsuchen. -/
  | angehoerigeAufsuchen
  /-- Z 1 lit b: am Begräbnis einer dieser Personen teilnehmen. -/
  | begraebnis
  /-- Z 1 lit c: wichtige Familienangelegenheiten oder unaufschiebbare persönliche Angelegenheiten ordnen. -/
  | familienangelegenheiten
  /-- Z 2: Unterbrechung für den Wirtschaftsbetrieb notwendig. -/
  | wirtschaftsbetrieb
  /-- Z 3: im Entlassungsvollzug zur Überführung in eine Einrichtung nach § 179a notwendig. -/
  | ueberfuehrung
  deriving DecidableEq, Repr

/-- § 99 Abs 1 StVG: Die Höchstdauer der Unterbrechung in Tagen: acht, im Fall der Z 3 vierzehn. -/
def hoechstdauerTage : Anlass → Nat
  | .ueberfuehrung => 14
  | _ => 8

/-- § 99 Abs 1 Z 1 und 2 StVG: Die Grenze der voraussichtlich noch zu verbüßenden Strafzeit in Jahren: drei bei Z 1, eins bei Z 2, keine bei Z 3. -/
def restzeitGrenzeJahre : Anlass → Option Nat
  | .angehoerigeAufsuchen | .begraebnis | .familienangelegenheiten => some 3
  | .wirtschaftsbetrieb => some 1
  | .ueberfuehrung => none

/-- Die Restzeit des Vollzugs am Tag `t` übersteigt `j` Jahre (Lesart: Strafzeit ohne bedingte Entlassung, `plusJahre` mit Klemmregel). -/
def restUebersteigtJahre (v : Vollzug) (t : Tag) (j : Nat) : Bool :=
  decide (Datum.toTag (plusJahre (Datum.ofTag t) j) - t < v.rest t)

/-- § 99 Abs 1 Z 1 und 2 StVG: Die voraussichtlich noch zu verbüßende Strafzeit übersteigt die Grenze des Anlasses (bei der Überführung gibt es keine Grenze). -/
def restzeitZuLang (v : Vollzug) (t : Tag) (anlass : Anlass) : Bool :=
  match restzeitGrenzeJahre anlass with
  | some j => restUebersteigtJahre v t j
  | none => false

/-- § 99a Abs 1 StVG: Die Höchstdauer des Ausgangs in Stunden: zwölf, mit notwendigen Reisebewegungen 48. -/
def hoechstStunden (reisebewegungen : Bool) : Nat := if reisebewegungen then 48 else 12

/-- Ergebnis eines Antrags auf Unterbrechung der Freiheitsstrafe oder auf Ausgang. -/
inductive Ergebnis where
  /-- Der Strafgefangene ist besonders gefährlich im Sinn des § 99 Abs 1: keine Unterbrechung, kein Ausgang. -/
  | besondersGefaehrlich
  /-- Die voraussichtlich noch zu verbüßende Strafzeit übersteigt die Grenze. -/
  | restzeitZuLang
  /-- Die beantragte Dauer übersteigt die Höchstdauer. -/
  | dauerZuLang
  /-- Eine Unterkunft oder der Unterhalt sind für die Zeit nicht gesichert. -/
  | unterkunftOderUnterhaltFehlt
  /-- Es ist nicht zu erwarten, dass der Ausgang nicht missbraucht wird, oder der Anlass beziehungsweise Zweck fehlt. -/
  | missbrauchOderZweckFehlt
  /-- Die Zahl der Ausgänge im Vierteljahr ist ausgeschöpft (§ 99a Abs 1: höchstens zweimal im Vierteljahr). -/
  | haeufigkeitErschoepft
  /-- Der Antrag ist zu bewilligen (auf Antrag zu gewähren beziehungsweise zu gestatten). -/
  | zuGewaehren
  deriving DecidableEq, Repr

/-- § 99 Abs 1 StVG: Unterbrechung der Freiheitsstrafe. `gefaehrlich`: besonders gefährlich im Sinn des Abs 1 (Wertung); `tage`: beantragte Dauer in Tagen; `unterkunftGesichert`:
    Unterkunft und Unterhalt für die Zeit gesichert. -/
def unterbrechung (v : Vollzug) (t : Tag) (anlass : Anlass) (gefaehrlich : Bool) (tage : Nat) (unterkunftGesichert : Bool) : Ergebnis :=
  if gefaehrlich then .besondersGefaehrlich
  else if restzeitZuLang v t anlass then .restzeitZuLang
  else if hoechstdauerTage anlass < tage then .dauerZuLang
  else if !unterkunftGesichert then .unterkunftOderUnterhaltFehlt
  else .zuGewaehren

/-- § 99a Abs 1 und 2 StVG: Ausgang. `bisherImVierteljahr`: schon bewilligte Ausgänge im Vierteljahr; `stunden`: beantragte Dauer; `reisebewegungen`: nach dem Zweck unter Bedachtnahme auf Reisebewegungen
    ist eine längere Abwesenheit (bis 48 Stunden) notwendig; `unterkunftGesichert`: Unterkunft und Unterhalt für die Zeit des Ausgangs gesichert (§ 99 Abs 1 dritter Satz, nach § 99a Abs 2 dem Sinne nach);
    `zweck`: Zweck im Sinn des § 93 Abs 2; `keinMissbrauch`: zu erwarten ist, dass er den Ausgang nicht missbrauchen wird. -/
def ausgang (v : Vollzug) (t : Tag) (gefaehrlich : Bool) (bisherImVierteljahr stunden : Nat) (reisebewegungen unterkunftGesichert zweck keinMissbrauch : Bool) : Ergebnis :=
  if gefaehrlich then .besondersGefaehrlich
  else if restUebersteigtJahre v t 3 then .restzeitZuLang
  else if 2 ≤ bisherImVierteljahr then .haeufigkeitErschoepft
  else if hoechstStunden reisebewegungen < stunden then .dauerZuLang
  else if !unterkunftGesichert then .unterkunftOderUnterhaltFehlt
  else if !(zweck && keinMissbrauch) then .missbrauchOderZweckFehlt
  else .zuGewaehren

/-- § 147 Abs 1 StVG: Ausgang im Entlassungsvollzug (im Inland, je höchstens drei Tage zuzüglich erforderlicher Reisebewegungen). `tage`: beantragte Dauer ohne die erforderlichen Reisebewegungen
    (die das Gesetz zusätzlich zulässt und nicht begrenzt); `unterkunftGesichert`: Unterkunft und Unterhalt gesichert. -/
def ausgangEntlassungsvollzug (tage : Nat) (inland keinMissbrauch unterkunftGesichert : Bool) : Ergebnis :=
  if !inland || !keinMissbrauch then .missbrauchOderZweckFehlt
  else if 3 < tage then .dauerZuLang
  else if !unterkunftGesichert then .unterkunftOderUnterhaltFehlt
  else .zuGewaehren

/-- § 99 Abs 4 StVG: Wie viele Tage der Zeit außerhalb der Strafhaft nicht in die Strafzeit eingerechnet werden: keine, wenn die Unterbrechung nicht widerrufen wurde und der Verurteilte
    rechtzeitig zurückkehrte, sonst die ganze Zeit. -/
def nichtEingerechnetZuwachs (tageAusserhalb : Nat) (widerrufenOderVerspaetet : Bool) : Nat :=
  if widerrufenOderVerspaetet then tageAusserhalb else 0

/-- Der Vollzug nach der Unterbrechung (oder dem Ausgang) von `tageAusserhalb` Tagen. -/
def nachUnterbrechung (v : Vollzug) (tageAusserhalb : Nat) (widerrufenOderVerspaetet : Bool) : Vollzug :=
  { v with nichtEingerechnet := v.nichtEingerechnet + nichtEingerechnetZuwachs tageAusserhalb widerrufenOderVerspaetet }

/-- § 99 Abs 1 StVG: Jede bewilligte Unterbrechung ist höchstens vierzehn Tage lang (`zuGewaehren` nur bei Dauer bis zur Höchstdauer des Anlasses). (ausgewiesen: entfaltet die Definition) -/
theorem unterbrechung_hoechstens_vierzehn_tage (v : Vollzug) (t : Tag) (a : Anlass) (g : Bool) (tage : Nat) (u : Bool)
    (h : unterbrechung v t a g tage u = .zuGewaehren) : tage ≤ hoechstdauerTage a ∧ hoechstdauerTage a ≤ 14 := by
  unfold unterbrechung at h
  have h14 : hoechstdauerTage a ≤ 14 := by cases a <;> simp [hoechstdauerTage]
  refine ⟨?_, h14⟩
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · omega

/-- Die Dauer ist bei Anlässen außer der Überführung höchstens acht Tage. (ausgewiesen: entfaltet die Definition) -/
theorem unterbrechung_acht_tage_ausser_ueberfuehrung (v : Vollzug) (t : Tag) (a : Anlass) (g : Bool) (tage : Nat) (u : Bool)
    (ha : a ≠ .ueberfuehrung) (h : unterbrechung v t a g tage u = .zuGewaehren) : tage ≤ 8 := by
  have := (unterbrechung_hoechstens_vierzehn_tage v t a g tage u h).1
  cases a <;> simp_all [hoechstdauerTage]

/-- Anlässe der Z 1 und Z 2 setzen eine Grenze der Restzeit, Z 3 nicht. (ausgewiesen: entfaltet die Definition) -/
theorem unterbrechung_restzeit_grenzen :
    restzeitGrenzeJahre .begraebnis = some 3 ∧ restzeitGrenzeJahre .wirtschaftsbetrieb = some 1 ∧ restzeitGrenzeJahre .ueberfuehrung = none := by
  decide

/-- Hilfssatz: Wer nicht über `hoechstStunden` liegt, bleibt unter 48 Stunden, ohne Reisebewegungen unter zwölf. -/
theorem hoechstStunden_grenze (r : Bool) (s : Nat) (hd : ¬ hoechstStunden r < s) : s ≤ 48 ∧ (r = false → s ≤ 12) := by
  cases r
  · unfold hoechstStunden at hd
    simp at hd
    exact ⟨by omega, fun _ => hd⟩
  · unfold hoechstStunden at hd
    simp at hd
    exact ⟨hd, fun h => by simp at h⟩

/-- § 99a Abs 1 StVG: Ein bewilligter Ausgang dauert höchstens 48 Stunden (und höchstens zwölf, wenn keine Reisebewegungen notwendig sind). (ausgewiesen: entfaltet die Definition) -/
theorem ausgang_hoechstens_48_stunden (v : Vollzug) (t : Tag) (g : Bool) (b s : Nat) (r u z m : Bool) (h : ausgang v t g b s r u z m = .zuGewaehren) :
    s ≤ 48 ∧ (r = false → s ≤ 12) := by
  unfold ausgang at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · simp at h
        · split at h
          · simp at h
          · split at h
            · simp at h
            · exact hoechstStunden_grenze r s (by assumption)

/-- § 99a Abs 2 StVG mit § 99 Abs 1 dritter Satz: Ohne gesicherte Unterkunft und gesicherten Unterhalt gibt es nie einen Ausgang (ausgewiesen: entfaltet die Definition). -/
theorem ausgang_nie_ohne_unterkunft (v : Vollzug) (t : Tag) (g : Bool) (b s : Nat) (r z m : Bool) :
    ausgang v t g b s r false z m ≠ .zuGewaehren := by
  unfold ausgang
  repeat' split
  all_goals simp_all

/-- § 99a Abs 1 StVG: Bei erwarteter Missbrauchsgefahr gibt es nie einen Ausgang (ausgewiesen: entfaltet die Definition). -/
theorem ausgang_nie_bei_missbrauch (v : Vollzug) (t : Tag) (g : Bool) (b s : Nat) (r u z : Bool) :
    ausgang v t g b s r u z false ≠ .zuGewaehren := by
  unfold ausgang
  repeat' split
  all_goals simp_all

/-- § 99 Abs 4 StVG: Wird die Unterbrechung widerrufen oder kehrt der Verurteilte verspätet zurück, rückt das Strafende genau um die Tage außerhalb der Strafhaft nach hinten;
    sonst bleibt es unverändert. -/
theorem widerruf_verschiebt_strafende (v : Vollzug) (d : Nat) :
    (nachUnterbrechung v d true).endeTag = v.endeTag + d ∧ (nachUnterbrechung v d false).endeTag = v.endeTag := by
  simp [nachUnterbrechung, nichtEingerechnetZuwachs, Vollzug.endeTag, Vollzug.zuVerbuessen, Vollzug.gesamtTage]
  ac_rfl

/-- Ein Antrag wird nie mit beiden Antworten „zu gewähren“ und „besonders gefährlich“ beantwortet: Wer besonders gefährlich ist, bekommt nie eine Unterbrechung. (ausgewiesen: entfaltet die Definition) -/
theorem gefaehrlich_nie_unterbrechung (v : Vollzug) (t : Tag) (a : Anlass) (tage : Nat) (u : Bool) :
    unterbrechung v t a true tage u = .besondersGefaehrlich := by
  simp [unterbrechung]

/-- Beispiele (Vollzug: 18 Monate ab 4. Jänner 2027, 547 Tage; am 5. Oktober 2027 sind 274 Tage verbüßt, Rest 273 Tage, weit unter drei Jahren): Eine Unterbrechung von sieben Tagen zum Begräbnis wird
    gewährt, von neun Tagen nicht (acht Tage Höchstdauer), die Überführung in eine Einrichtung nach § 179a darf bis zu vierzehn Tage dauern; ohne gesicherte Unterkunft nicht; wer besonders
    gefährlich ist, bekommt sie nie. Der Wirtschaftsbetrieb braucht eine Restzeit bis zu einem Jahr: am 5. Oktober 2027 mit 273 Tagen Rest ist das erfüllt, am Tag des Antritts
    (547 Tage Rest) nicht. -/
theorem unterbrechung_beispiele :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 7 true = .zuGewaehren ∧
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 9 true = .dauerZuLang ∧
    unterbrechung v (tagNr 2027 10 5) .ueberfuehrung false 14 true = .zuGewaehren ∧
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 7 false = .unterkunftOderUnterhaltFehlt ∧
    unterbrechung v (tagNr 2027 10 5) .begraebnis true 7 true = .besondersGefaehrlich ∧
    unterbrechung v (tagNr 2027 10 5) .wirtschaftsbetrieb false 3 true = .zuGewaehren ∧
    unterbrechung v (tagNr 2027 1 4) .wirtschaftsbetrieb false 3 true = .restzeitZuLang := by
  decide

/-- Beispiele zum Ausgang nach § 99a: zwölf Stunden gehen, 13 nicht; mit Reisebewegungen bis 48 Stunden; der dritte Ausgang im Vierteljahr nicht; bei einer Restzeit von mehr als drei Jahren
    (Strafe von fünf Jahren am Antrittstag) nicht; ohne gesicherte Unterkunft und gesicherten Unterhalt nicht (§ 99a Abs 2 mit § 99 Abs 1 dritter Satz); ohne Zweck oder bei Missbrauchsprognose nicht. -/
theorem ausgang_beispiele :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    let w : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 60 } }
    ausgang v (tagNr 2027 10 5) false 0 12 false true true true = .zuGewaehren ∧
    ausgang v (tagNr 2027 10 5) false 0 13 false true true true = .dauerZuLang ∧
    ausgang v (tagNr 2027 10 5) false 0 48 true true true true = .zuGewaehren ∧
    ausgang v (tagNr 2027 10 5) false 2 12 false true true true = .haeufigkeitErschoepft ∧
    ausgang w (tagNr 2027 1 4) false 0 12 false true true true = .restzeitZuLang ∧
    ausgang v (tagNr 2027 10 5) false 0 12 false false true true = .unterkunftOderUnterhaltFehlt ∧
    ausgang v (tagNr 2027 10 5) false 0 12 false true false true = .missbrauchOderZweckFehlt ∧
    ausgang v (tagNr 2027 10 5) true 0 12 false true true true = .besondersGefaehrlich := by
  decide

/-- Beispiele zum Ausgang im Entlassungsvollzug (§ 147): drei Tage gehen (die Reisebewegungen kommen hinzu), vier Tage nicht; ohne gesicherte Unterkunft nicht; im Ausland nicht. -/
theorem ausgang_entlassungsvollzug_beispiele :
    ausgangEntlassungsvollzug 3 true true true = .zuGewaehren ∧
    ausgangEntlassungsvollzug 4 true true true = .dauerZuLang ∧
    ausgangEntlassungsvollzug 3 true true false = .unterkunftOderUnterhaltFehlt ∧
    ausgangEntlassungsvollzug 3 false true true = .missbrauchOderZweckFehlt := by
  decide

/-- Beispiel zur Einrechnung: Der Vollzug (18 Monate ab 4. Jänner 2027) endet am 4. Juli 2028; eine widerrufene Unterbrechung von drei Tagen verschiebt das Ende auf den 7. Juli 2028, eine
    ordnungsgemäß beendete nicht. -/
theorem einrechnung_beispiel :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    v.endeTag = tagNr 2028 7 4 ∧ (nachUnterbrechung v 3 true).endeTag = tagNr 2028 7 7 ∧ (nachUnterbrechung v 3 false).endeTag = tagNr 2028 7 4 := by
  decide

end AustrianLawLean.StVG.Ausgang

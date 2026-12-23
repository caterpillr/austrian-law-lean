import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verzeihung, Fristen und spätere Geltendmachung (§§ 56, 59 EheG)

Wer eine Verfehlung verziehen oder nicht als ehezerstörend empfunden hat, kann sich darauf nicht mehr als Scheidungsgrund
berufen (§ 56). Nach Ablauf der Fristen des § 57 kann ein Grund unter zwei Bedingungen doch noch zählen (§ 59).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 56 (`NOR12024796`), § 59
(`NOR12024799`).

Zitate:
* **§ 56 EheG:** „Das Recht auf Scheidung wegen Verschuldens besteht nicht, wenn sich aus dem Verhalten des verletzten Ehegatten
  ergibt, daß er die Verfehlung des anderen verziehen oder sie als ehezerstörend nicht empfunden hat.“
* **§ 59 Abs 1 EheG:** „Nach Ablauf der in den §§ 57 und 58 bezeichneten Fristen kann während eines Scheidungsstreites ein
  Scheidungsgrund noch geltend gemacht werden, wenn die Frist bei der Klageerhebung noch nicht verstrichen war.“
* **§ 59 Abs 2 EheG:** „Eheverfehlungen, auf die eine Scheidungsklage nicht mehr gegründet werden kann, können nach Ablauf der
  Fristen des § 57 zur Unterstützung einer auf andere Eheverfehlungen gegründeten Scheidungsklage geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 56: 61 (30 gelesen); § 59: 30 Treffer. Die übrigen Treffer zu § 56 sind nicht gelesen.
* § 56, OGH **RS0106971** (`ECLI:AT:OGH0002:1997:RS0106971`, 7Ob23/97a): Verzeihung ist ein innerer Vorgang, ohne Willensmängel,
  nach außen geäußert, bei voller Kenntnis. **RS0057093** (`ECLI:AT:OGH0002:1988:RS0057093`), **RS0116058**
  (`ECLI:AT:OGH0002:2002:RS0116058`), **RS0057069**, **RS0014602**, **RS0057201**, **RS0057195**: Begriff der Verzeihung.
  **RS0056134** (`ECLI:AT:OGH0002:1987:RS0056134`): Nachsicht und frühere Verzeihung nehmen den Anspruch bei Fortsetzung des
  Verhaltens nicht. **RS0043497** (`ECLI:AT:OGH0002:1973:RS0043497`): Die Beweislast für ‚nicht ehezerstörend empfunden‘ trifft
  die beklagte Partei. **RS0057121** (`ECLI:AT:OGH0002:1982:RS0057121`, 6Ob550/82): »Die Vorschrift des § 56 EheG ist
  ausdrücklich auf Verschuldensscheidungen eingeschränkt. Bei Beurteilung der Frage des Verschuldens an der Zerrüttung der Ehe im
  Sinne des § 61 Abs 3 EheG kann sie daher keine Anwendung finden.« **RS0016541** (`ECLI:AT:OGH0002:1959:RS0016541`): Ein
  Verzicht auf künftige Scheidungsgründe ist unwirksam. **RS0056872**, **RS0043450**, **RS0005784**, **RS0057126**,
  **RS0056806**, **RS0057110**, **RS0057085**, **RS0057183**, **RS0110170**, **RS0102133**: Einzelfälle und Verfahren; nicht
  gesondert modelliert. Einordnung: `verschuldensrechtBesteht` mit den Eingaben `verziehen` und `nichtEhezerstoerendEmpfunden`.
* § 59, OGH **RS0057368** (`ECLI:AT:OGH0002:1954:RS0057368`, 2Ob684/54): »Eine Verfehlung, die der andere Ehegatte nicht als
  ehezerstörend empfunden hat, kann - zum Unterschied von verziehenen Eheverfehlungen - auch nicht hilfsweise im Sinne des § 59
  Abs 2 EheG herangezogen werden.« Einordnung: in `unterstuetzendVerwertbar`.
* § 59, OGH **RS0041299** (`ECLI:AT:OGH0002:1953:RS0041299`, 3Ob641/53, zuletzt 7Ob112/15v): »Verfehlungen, die in einer rechtskräftig abgewiesenen Scheidungsklage bereits ohne Erfolg geltend gemacht wurden, können auch nicht unterstützungsweise in einem späteren Scheidungsverfahren im Sinne des § 59 Abs 2 EheG herangezogen werden« Einordnung: Eingabe `bereitsAbgewiesen`. Für die Zerrüttungsfrage bei einer Klage ohne Verschulden nennt der Rechtssatz eine Ausnahme, hier nicht gerechnet.
* § 59, **RS0057405** (`ECLI:AT:OGH0002:1953:RS0057405`),
  **RS0057352** (`ECLI:AT:OGH0002:1955:RS0057352`): auch verziehene und verjährte Verfehlungen zählen unterstützend.
  **RS0057366** (`ECLI:AT:OGH0002:1959:RS0057366`), **RS0057357** (`ECLI:AT:OGH0002:1962:RS0057357`): die neue Verfehlung muss
  nicht schwer, aber erheblich sein. **RS0057283** (`ECLI:AT:OGH0002:1963:RS0057283`): Rechtzeitigkeit bei Wechsel von § 55 auf
  § 49 (im Modell über den Tag der Klageerhebung). **RS0041330**, **RS0057358**, **RS0039659**, **RS0044410**, **RS0057372**,
  **RS0057131**, **RS0057028**, **RS0057378**, **RS0040582**, **RS0056996**, **RS0057163**, **RS0105135**, **RS0056394**:
  Einzelfragen; nicht gesondert modelliert.

## Spannungen

### § 59 Abs 1 verweist auf § 58, der seit 1945 nicht mehr gilt

**Art:** Ergänzung
**Wortlaut:** § 59 Abs 1: „Nach Ablauf der in den §§ 57 und 58 bezeichneten Fristen“; die Überschrift nennt auch die Scheidung
wegen Unfruchtbarkeit.
**Rechtsprechung:** Zum toten Verweis wurde nichts gefunden (nur die oben genannten Treffer gelesen). StGBl. Nr. 31/1945, Abschnitt I § 1
Z 1, hat §§ 53 und 58 aufgehoben (BGBl-PDF gelesen); der RIS-Vermerk „Beachte“ zu § 59 sagt, der Bezug sei „materiell derogiert“.
**Modell:** `sechsMonateEnde57` rechnet nur die Frist des § 57; ein Verweis auf § 58 hat keine Wirkung. Siehe Fehlerseite
`eheg-59-abs-1-verweis-58`.

## Annahmen

* „Während eines Scheidungsstreites“: Eine Klage ist anhängig; der spätere Grund braucht die Rechtzeitigkeit am Tag der
  Klageerhebung (Eingabe `klageerhebung`).
* Verzeihung wirkt auf die Verschuldensscheidung, nicht auf den Ausspruch nach § 61 Abs 3 (RS0057121).
* „Nicht bedeutungslos“ für die unterstützende Verwertung ist die Wertung `erheblich` der neuen Verfehlung.

## Nicht modelliert

* §§ 57, 58: §§ 57 in `EheG.Scheidung`; § 58 ist aufgehoben.
* Verzicht auf künftige Scheidungsgründe (RS0016541).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 59 EheG (Verzeihung, spätere Geltendmachung, unterstützende Verwertung) | `ehegVerziehenNurUnterstuetzend`, `ehegNachFristNurMitRechtzeitigerKlage`

namespace AustrianLawLean.EheG.ScheidungsrechtAusschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)

/-- § 56: Besteht wegen dieser Verfehlung ein Scheidungsrecht wegen Verschuldens (soweit § 56 reicht)?
    `verziehen`, `nichtEhezerstoerendEmpfunden`: aus dem Verhalten des verletzten Ehegatten.
    * @key 10001871/p56/t1 -/
def verschuldensrechtBesteht (verziehen nichtEhezerstoerendEmpfunden : Bool) : Bool :=
  !verziehen && !nichtEhezerstoerendEmpfunden

/-- § 59 Abs 1: Kann der Grund während des Streits noch geltend gemacht werden? Geprüft wird die Frist des § 57 am Tag der
    Klageerhebung (`EheG.Scheidung.verschuldensklageZulaessig`, mit denselben Eingaben); ohne anhängigen Streit nicht.
    * @key 10001871/p59/abs1 -/
def nachtraeglichGeltend (k : Fristkalender) (streitAnhaengig : Bool) (kenntnis : Datum) (stillstandTage : Nat)
    (aufforderung : Option Datum) (eintritt klageerhebung : Datum) (hemmungBehauptet : Bool) : Wertung :=
  Wertung.und (.ofBool streitAnhaengig)
    (EheG.Scheidung.verschuldensklageZulaessig k kenntnis stillstandTage aufforderung eintritt klageerhebung hemmungBehauptet)

/-- § 59 Abs 2: Zählt eine Verfehlung, auf die allein nicht mehr geklagt werden kann, unterstützend? `andereBerechtigt`: die
    Klage stützt sich auf eine andere, rechtzeitige und nicht verziehene Eheverfehlung; `erheblich`: diese ist nicht
    bedeutungslos (Wertung); `nichtEhezerstoerendEmpfunden`: dann nie (RS0057368); `bereitsAbgewiesen`: sie wurde in einer
    rechtskräftig abgewiesenen Scheidungsklage ohne Erfolg geltend gemacht, dann nie (RS0041299).
    * @key 10001871/p59/abs2 -/
def unterstuetzendVerwertbar (andereBerechtigt : Bool) (erheblich : Wertung)
    (nichtEhezerstoerendEmpfunden bereitsAbgewiesen : Bool) : Wertung :=
  Wertung.und (.ofBool (andereBerechtigt && !nichtEhezerstoerendEmpfunden && !bereitsAbgewiesen)) erheblich

/-- Verzeihen schließt das Scheidungsrecht aus, die unterstützende Verwertung bei einer neuen Verfehlung nicht; was nie als
    ehezerstörend empfunden wurde oder schon rechtskräftig abgewiesen ist, zählt auch nicht unterstützend. -/
theorem ehegVerziehenNurUnterstuetzend :
    verschuldensrechtBesteht true false = false ∧ unterstuetzendVerwertbar true .ja false false = .ja ∧
    verschuldensrechtBesteht false true = false ∧ unterstuetzendVerwertbar true .ja true false = .nein ∧
    unterstuetzendVerwertbar true .ja false true = .nein ∧ unterstuetzendVerwertbar true .offen false false = .offen ∧
    unterstuetzendVerwertbar true .nein false false = .nein := by decide

/-- Für die unterstützende Verwertung braucht es eine andere, erhebliche Verfehlung. -/
theorem ehegUnterstuetzungBrauchtAnderen (e : Wertung) (n a : Bool) : unterstuetzendVerwertbar false e n a = .nein := by
  cases e <;> cases n <;> cases a <;> rfl

/-- § 59 Abs 1: War die Sechsmonatsfrist bei der Klageerhebung noch offen, bleibt der Grund im anhängigen Streit verwertbar,
    auch wenn die Frist inzwischen abgelaufen ist; ohne Streit nicht. -/
theorem ehegNachFristNurMitRechtzeitigerKlage :
    nachtraeglichGeltend argKalender true ⟨2027, 1, 11⟩ 0 none ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ false = .ja ∧
    nachtraeglichGeltend argKalender true ⟨2027, 1, 11⟩ 0 none ⟨2027, 1, 11⟩ ⟨2027, 7, 13⟩ false = .nein ∧
    nachtraeglichGeltend argKalender false ⟨2027, 1, 11⟩ 0 none ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ false = .nein := by decide +kernel

end AustrianLawLean.EheG.ScheidungsrechtAusschluss

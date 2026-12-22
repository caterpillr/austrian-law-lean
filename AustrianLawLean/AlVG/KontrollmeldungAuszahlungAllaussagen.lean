import AustrianLawLean.AlVG.KontrollmeldungAuszahlung

/-!
# Allaussagen zu §§ 49 bis 55 AlVG: Anspruchsverlust, Anzeigefrist, Auszahlung, Einbehalt und Dritte

Fassung: wie `AlVG.KontrollmeldungAuszahlung` (RIS, geltende Fassung vom 16. Dezember 2026, Arbeitslosenversicherungsgesetz 1977, Gesetzesnummer `10008407`;
Art. 3 § 49 `NOR40174007`, § 50 `NOR40149273`, § 51 `NOR40210710`, § 53 `NOR12109075`, § 55 `NOR40262567`). Dieses Modul ändert keine Definition; es beweist für alle
Eingaben, was `AlVG.KontrollmeldungAuszahlung` nur an einzelnen Werten prüft. Quellen und Wortlaut stehen im Kopf von `AlVG.KontrollmeldungAuszahlung`; hier werden Normen nur genannt, nicht neu zitiert. Die Lesarten und Wortlautfragen (Satz 1 gegen Satz 2 des § 49 Abs 2, „zwischen“) stehen in den `## Spannungen` und `## Befunde` jenes Moduls; dieses Modul führt keine eigenen.

## Was bewiesen ist

* **Anspruchsverlust (§ 49 Abs 2).** Der Anspruchsverlust ist `ja` genau dann, wenn belehrt, unterlassen und feststeht, dass kein triftiger Grund vorliegt (`verlust_ja_gdw`, ausgewiesen); fehlt
  Belehrung oder Unterlassung oder liegt ein triftiger Grund vor, ist er `nein`, auch wenn die übrige Wertung offen bliebe (`verlust_nein_unbelehrt`,
  `verlust_nein_nicht_unterlassen`, `verlust_nein_triftig`). Der Zeitraum über 62 Tage (Satz 2) und der um Beschäftigungstage verkürzte Verlustzeitraum (Satz 3) haben für alle Tage mit Geltendmachung nicht vor der versäumten Meldung (`v ≤ g`; davor ist das Ergebnis `none`, `ueber62_vor_meldung_none`) die geschlossene Form `Geltendmachung - versäumter Tag - 62`
  bzw. `… - Beschäftigungstage`; das Modell führt beide Größen getrennt, weil der Text offen lässt, wie Satz 2 zu Satz 1 steht (`ueber62_eq`, `verlorenTage_eq`); null genau, wenn die Geltendmachung höchstens 62 Tage (bzw. so viele Tage, wie Beschäftigung vorliegt) nach der
  versäumten Meldung liegt (`ueber62_null_gdw`, `verlorenTage_null_gdw`), mit der Zeit nie weniger (`ueber62_mono`), mit mehr Beschäftigungstagen nie mehr
  (`verlorenTage_anti`). **Lesarten von „zwischen“:** Das Modell zählt den Tag der versäumten Meldung mit, den Tag der Geltendmachung nicht; die modellierte Gegenlesart lässt beide Randtage aus. Diese beiden gehen genau dann verschieden aus, wenn die Geltendmachung mindestens 63 Tage
  nach der versäumten Meldung liegt, und dann um genau einen Tag (`lesarten_ueber62_gdw`, `lesarten_ueber62_unterschied`); sonst ist der übersteigende Zeitraum bei beiden null.
* **Kontrollmeldung (§ 49 Abs 1).** Bei Nachsicht und bei einer auf null herabgesetzten Vorschreibung ist die Pflicht für alle Personen und Meldungen erfüllt
  (`kontrollmeldung_nachsicht_ja`); eine weitere Meldung macht eine erfüllte Pflicht nie unerfüllt (`kontrollmeldung_weitere_meldung`); eine erfüllte Pflicht bleibt bei
  geringerer Vorschreibung erfüllt (`kontrollmeldung_geringere_vorschreibung`).
* **Anzeigefrist (§ 50 Abs 1 Satz 2).** Das Fristende liegt für jeden Kalender nie vor dem siebten Tag nach dem Ereignis (`anzeigeFristEnde_ge`), ist dieser ein Werktag, ist es
  dieser Tag (`anzeigeFristEnde_werktag`); die Übergabe am siebten Tag ist immer rechtzeitig, wenn „ohne Verzug“ erfüllt ist (`aenderung_siebter_tag`); verspätete Übergabe
  ist `nein`, auch bei offenem „ohne Verzug“ (`aenderung_verspaetet_nein`).
* **Auszahlung (§ 51).** Der Auszahlungsmonat ist für jeden Monat 1 bis 12 der Folgemonat, mit richtigem Jahreswechsel (`auszahlungsmonat_folgemonat`); ein Konto in einem
  Drittstaat gilt im Modell als nicht überweisbar (Lesart des Basismoduls: § 51 Abs 2 Satz 1 nennt Inland, EWR und Schweiz ohne „nur“), und eine nicht mögliche Überweisung führt zur anderen geeigneten Weise (`auszahlungsweg_drittstaat`, `auszahlungsweg_ohne_ueberweisung`); das Modell liefert beim Einbehalt genau dann einen Betrag, wenn er den Betrag nicht übersteigt (sonst schweigt der Text: `none`, kein „unzulässig“), und dann bleibt die Summe erhalten (`einbehalt_ergibt_betrag_gdw`, `einbehalt_summe`); das abzuführende Service-Entgelt
  liegt nie über dem Service-Entgelt und nie über der Novemberleistung (`abzufuehren_le`); nach Annahme (5) des Basismoduls (keine Verfahrensfrist, kein Text) wird die Frist des Dachverbands nicht verschoben, sie ist der Vergleich der Tageszahlen
  (`datenRechtzeitig_gdw`, `datenRechtzeitig_abwaerts`; Entfaltung, ausgewiesen). Der Höchstbetrag der vorzeitigen Auszahlung ist im Modell (Formel Tagessatz mal Anspruchstage ist eine Annahme des Basismoduls, kein Text) monoton (`hoechstbetrag_mono`, ausgewiesen). **Feststehend schlägt offen:** Eine wiederholte vorzeitige Auszahlung mit Umgehungsabsicht ist `nein`, welche Wertung auch offen bleibt
  (`vorzeitig_umgehung_nein`); ist sie nicht wiederholt, liest das Modell die Absicht nicht (`vorzeitig_nicht_wiederholt_absicht_egal`; der Text schweigt dort, das ist keine Aussage, die Absicht sei unerheblich). Ferner: `vorschreibung_oefter_ja_bei_verdacht`, `taetigkeit_nicht_angezeigt_nein`, `pflichtige_leistungsbezieher`.
* **Dritte und Gemeinden (§ 53, § 55).** Ein Schweigen des Textes bleibt `offen` bzw. `none`: die Anordnung bei Notstandshilfe (`anordnung_notstandshilfe_offen`), die Auszahlung
  an sonstige Dritte (`dritte_sonstige_offen`), der Empfänger ohne Vertreter (`empfaenger_none_gdw`). Das Basismodul gibt für Familienangehörige ohne Sucht `nein` (während es für sonstige Dritte `offen` lässt, obwohl Abs 3 nur ermächtigt und nichts verbietet: eine Unstimmigkeit im Basismodul, hier nur bewiesen, nicht gutgeheißen); dieses `nein` entscheidet, auch wenn die Verlässlichkeit offen ist (`dritte_familie_nein_schlaegt_offen`). Bei der Aufenthaltsgemeinde liest das Modell die Verlässlichkeit nicht (Satzbau-Lesart: „verlässlichen“ bezieht sich nur auf die Familienangehörigen; `dritte_gemeinde_verlaesslichkeit_egal`, ausgewiesen). Die Gemeinde
  hat nach § 55 Abs 1 keine Pflicht, wenn die Landesgeschäftsstelle es nicht verlangt (Lesart: „auf Verlangen“ ist notwendige Bedingung; `gemeinde_ohne_verlangen_nein`); bei Verlangen unterscheiden sich Arbeitslosengeld und Notstandshilfe nur bei der Auszahlung
  (`gemeinde_unterschied_nur_auszahlung`).

**Annahmen:** Tageszahlen sind fortlaufende Tageszahlen (`AVG.Fristen.Tag`); die Beträge sind Cent. Die Sätze über `KontrollmeldungAuszahlung.ohneAnspruchUeber62OhneRandtage` stellen eine
**Gegenlesart** dar (der Text sagt „zwischen“, nicht, ob die Randtage zählen); dass sie sich genau bei 63 Tagen trennen, ist eine Aussage über das Modell, keine Entscheidung der Lesart.

## Nicht bewiesen

* Eine obere Schranke für das Fristende der Anzeige (Zahl aufeinanderfolgender freier Tage in einem beliebigen Kalender; nur die Untergrenze und der Werktagsfall).
* Das Ermessen der regionalen Geschäftsstelle (§ 51 Abs 2 Satz 3, Abs 3) und die Höhe des „angemessenen Teils“ (§ 53 Abs 1) sind nicht modelliert.

## Nicht modelliert

Wie in `AlVG.KontrollmeldungAuszahlung`; dieses Modul fügt keine Norm hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49 bis 55 AlVG (Allaussagen) | `ueber62_null_gdw`, `lesarten_ueber62_gdw`, `ueber62_mono`, `anzeigeFristEnde_ge`, `auszahlungsmonat_folgemonat`

namespace AustrianLawLean.AlVG.KontrollmeldungAuszahlungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen rechtzeitigMitPostlauf tagNr kalender2026 frei verschiebe maxVerschiebung)
open AustrianLawLean.AlVG.KontrollmeldungAuszahlung

/-! ## § 49 Abs 2: Anspruchsverlust -/

/-- Ausgewiesen (entfaltet `zeitraum`): Liegt die Geltendmachung nicht vor der versäumten Meldung, ist der Zeitraum der Unterschied der Tageszahlen. -/
theorem zeitraum_eq (v g : Nat) (h : v ≤ g) : zeitraum v g = some (g - v) := by
  simp [zeitraum, h]

/-- **Satz (geschlossene Form, Satz 2):** Die Tage, die 62 übersteigen, sind für alle Tage `Geltendmachung - versäumter Tag - 62` (abgeschnitten bei null), wenn die
    Geltendmachung nicht vor der versäumten Meldung liegt. Ausgewiesen als Entfaltung. -/
theorem ueber62_eq (v g : Nat) (h : v ≤ g) : ohneAnspruchUeber62 v g = some (g - v - 62) := by
  simp [ohneAnspruchUeber62, zeitraum_eq v g h]

/-- **Satz (scharfe Grenze der 62 Tage, Satz 2):** Der übersteigende Zeitraum ist genau dann null, wenn die Geltendmachung höchstens 62 Tage nach der versäumten Meldung liegt: 62 Tage Unterschied
    ergeben null, 63 einen Tag. Der Anspruchsverlust nach Satz 1 ist eine eigene Größe (`verlorenTage`): Er umfasst den ganzen Zeitraum. -/
theorem ueber62_null_gdw (v g : Nat) (h : v ≤ g) : ohneAnspruchUeber62 v g = some 0 ↔ g ≤ v + 62 := by
  rw [ueber62_eq v g h]
  simp only [Option.some.injEq]
  omega

/-- **Satz (Monotonie):** Je später die Geltendmachung, desto größer der übersteigende Zeitraum (nie kleiner). -/
theorem ueber62_mono (v g g' : Nat) (h : v ≤ g) (hg : g ≤ g') :
    (ohneAnspruchUeber62 v g).getD 0 ≤ (ohneAnspruchUeber62 v g').getD 0 := by
  rw [ueber62_eq v g h, ueber62_eq v g' (by omega)]
  simp only [Option.getD_some]
  omega

/-- Beispiel zu `ueber62_null_gdw` und `ueber62_mono`: versäumt am Tag 100: Geltendmachung am Tag 162 ergibt nichts (62 Tage), am Tag 163 einen Tag, am Tag 200 achtunddreißig Tage. -/
example :
    ohneAnspruchUeber62 100 162 = some 0 ∧ ohneAnspruchUeber62 100 163 = some 1 ∧ ohneAnspruchUeber62 100 200 = some 38 := by decide

/-- Liegt die Geltendmachung vor der versäumten Meldung, gibt das Modell `none` (ausgewiesen; der Text sagt dazu nichts). -/
theorem ueber62_vor_meldung_none (v g : Nat) (h : g < v) :
    ohneAnspruchUeber62 v g = none ∧ ohneAnspruchUeber62OhneRandtage v g = none ∧ verlorenTage v g 0 = none := by
  simp [ohneAnspruchUeber62, ohneAnspruchUeber62OhneRandtage, verlorenTage, zeitraum, Nat.not_le.mpr h]

/-- **Satz (geschlossene Form der Gegenlesart):** Zählen beide Randtage nicht mit, übersteigen `Geltendmachung - versäumter Tag - 63` Tage. -/
theorem ueber62_randtage_eq (v g : Nat) (h : v ≤ g) : ohneAnspruchUeber62OhneRandtage v g = some (g - v - 63) := by
  have : g - v - 1 - 62 = g - v - 63 := by omega
  simp [ohneAnspruchUeber62OhneRandtage, zeitraum_eq v g h, this]

/-- **Satz (Lesarten von „zwischen“, genau, für `v ≤ g`):** Beide modellierten Lesarten (der Tag der versäumten Meldung zählt, der der Geltendmachung nicht / beide zählen nicht; eine Lesart, in der beide zählen, ist nicht modelliert) gehen genau dann gleich aus, wenn die Geltendmachung höchstens 62 Tage nach
    der versäumten Meldung liegt; sonst geht die zweite Lesart um genau einen Tag niedriger aus. Eine **Lesart**, keine Entscheidung (siehe Kopf). -/
theorem lesarten_ueber62_gdw (v g : Nat) (h : v ≤ g) :
    ohneAnspruchUeber62 v g = ohneAnspruchUeber62OhneRandtage v g ↔ g ≤ v + 62 := by
  rw [ueber62_eq v g h, ueber62_randtage_eq v g h]
  simp only [Option.some.injEq]
  omega

/-- Zu `lesarten_ueber62_gdw`: Bei 63 Tagen Unterschied und mehr ist die erste Lesart um genau einen Tag höher. -/
theorem lesarten_ueber62_unterschied (v g : Nat) (h : v + 63 ≤ g) :
    ohneAnspruchUeber62OhneRandtage v g = some (g - v - 63) ∧ ohneAnspruchUeber62 v g = some (g - v - 63 + 1) := by
  refine ⟨ueber62_randtage_eq v g (by omega), ?_⟩
  rw [ueber62_eq v g (by omega)]
  have : g - v - 62 = g - v - 63 + 1 := by omega
  rw [this]

/-- Beispiel zu `lesarten_ueber62_gdw`: Unterschied 62 Tage: beide null; 63 Tage: eins gegen null; 64 Tage: zwei gegen eins. -/
example :
    ohneAnspruchUeber62 100 162 = ohneAnspruchUeber62OhneRandtage 100 162 ∧
    ohneAnspruchUeber62 100 163 ≠ ohneAnspruchUeber62OhneRandtage 100 163 ∧
    ohneAnspruchUeber62 100 164 = some 2 ∧ ohneAnspruchUeber62OhneRandtage 100 164 = some 1 := by decide

/-- **Satz (geschlossene Form, Satz 3):** Der Verlustzeitraum verkürzt sich um die Beschäftigungstage, nie unter null. Ausgewiesen als Entfaltung. -/
theorem verlorenTage_eq (v g : Nat) (b : Nat) (h : v ≤ g) : verlorenTage v g b = some (g - v - b) := by
  simp [verlorenTage, zeitraum_eq v g h]

/-- **Satz (Satz 3, scharf):** Es bleibt genau dann nichts verloren, wenn die Beschäftigungstage den Zeitraum decken. -/
theorem verlorenTage_null_gdw (v g : Nat) (b : Nat) (h : v ≤ g) : verlorenTage v g b = some 0 ↔ g ≤ v + b := by
  rw [verlorenTage_eq v g b h]
  simp only [Option.some.injEq]
  omega

/-- **Satz (Antitonie):** Mit mehr Beschäftigungstagen gehen nie mehr Tage verloren. -/
theorem verlorenTage_anti (v g : Nat) (b b' : Nat) (h : v ≤ g) (hb : b ≤ b') :
    (verlorenTage v g b').getD 0 ≤ (verlorenTage v g b).getD 0 := by
  rw [verlorenTage_eq v g b h, verlorenTage_eq v g b' h]
  simp only [Option.getD_some]
  omega

/-- Ausgewiesen: Das Modell führt den Verlustzeitraum nach Satz 1 ohne Beschäftigungstage als den ganzen Zeitraum; wie Satz 2 darauf wirkt, lässt der Text offen (zwei getrennte Größen im Basismodul). -/
theorem verlorenTage_ohne_beschaeftigung (v g : Nat) : verlorenTage v g 0 = zeitraum v g := by
  simp [verlorenTage]

/-- Beispiel zu den Sätzen über `verlorenTage`: Zeitraum 10 Tage; 3 Beschäftigungstage: 7; 10: 0; 11: 0 (nicht negativ). -/
example :
    ohneAnspruchUeber62 110 100 = none ∧
    verlorenTage 100 110 3 = some 7 ∧ verlorenTage 100 110 10 = some 0 ∧ verlorenTage 100 110 11 = some 0 := by decide

/-- Ausgewiesen (Entfaltung der Definition). **Satz (Anspruchsverlust genau, Satz 1):** `ja` genau dann, wenn belehrt, unterlassen und kein triftiger Grund (`nein`). -/
theorem verlust_ja_gdw (v : Versaeumnis) :
    verlustTritt v = .ja ↔ v.belehrt = true ∧ v.unterlassen = true ∧ v.triftigerGrund = .nein := by
  rcases v with ⟨b, u, g⟩
  cases b <;> cases u <;> cases g <;> simp [verlustTritt, Wertung.und, Wertung.ofBool, Wertung.nicht]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (feststehend schlägt offen):** Ohne Belehrung kein Anspruchsverlust, welche Wertung auch offen bleibt. -/
theorem verlust_nein_unbelehrt (u : Bool) (g : Wertung) : verlustTritt ⟨false, u, g⟩ = .nein := by
  cases u <;> cases g <;> rfl

/-- Ausgewiesen (Entfaltung der Definition). **Satz (feststehend schlägt offen):** Ohne Unterlassen kein Anspruchsverlust. -/
theorem verlust_nein_nicht_unterlassen (b : Bool) (g : Wertung) : verlustTritt ⟨b, false, g⟩ = .nein := by
  cases b <;> cases g <;> rfl

/-- Ausgewiesen (Entfaltung der Definition). **Satz (feststehend schlägt offen):** Hat er sich mit einem triftigen Grund entschuldigt (`triftigerGrund := .ja`), tritt kein Verlust ein. -/
theorem verlust_nein_triftig (b u : Bool) : verlustTritt ⟨b, u, .ja⟩ = .nein := by
  cases b <;> cases u <;> rfl

/-- Beispiel zu den Sätzen über `verlustTritt`: Jede der drei Voraussetzungen fehlt einmal. -/
example :
    verlustTritt ⟨true, true, .nein⟩ = .ja ∧ verlustTritt ⟨false, true, .offen⟩ = .nein ∧
    verlustTritt ⟨true, false, .offen⟩ = .nein ∧ verlustTritt ⟨true, true, .ja⟩ = .nein := by decide

/-! ## § 49 Abs 1: Kontrollmeldung -/

/-- Hilfssatz (ausgewiesen): `Wertung.ofBool` einer Entscheidung ist `ja` genau dann, wenn die Aussage gilt. -/
theorem ofBool_decide_ja (p : Prop) [Decidable p] : Wertung.ofBool (decide p) = .ja ↔ p := by
  by_cases h : p <;> simp [Wertung.ofBool, h]

/-- **Satz (Nachsicht; ausgewiesen als Entfaltung):** Ist die Einhaltung nachgesehen oder auf null herabgesetzt, ist die Pflicht für jede Person und jede Liste von Meldungen erfüllt. -/
theorem kontrollmeldung_nachsicht_ja (p : ZustaendigkeitAntragVerfahren.Person) (ms : List Meldung) :
    kontrollmeldungErfuellt .nachgesehen p ms = .ja ∧ kontrollmeldungErfuellt (.herabgesetzt 0) p ms = .ja := by
  simp [kontrollmeldungErfuellt, sollProWoche]

/-- **Satz (Monotonie in den Meldungen):** Eine weitere Meldung macht eine erfüllte Pflicht nie unerfüllt. -/
theorem kontrollmeldung_weitere_meldung (v : Vorschreibung) (p : ZustaendigkeitAntragVerfahren.Person) (ms : List Meldung) (m : Meldung)
    (h : kontrollmeldungErfuellt v p ms = .ja) : kontrollmeldungErfuellt v p (m :: ms) = .ja := by
  unfold kontrollmeldungErfuellt at h ⊢
  by_cases h0 : sollProWoche v = 0
  · simp [h0]
  · simp only [h0, ite_false] at h ⊢
    cases hs : ZustaendigkeitAntragVerfahren.zustaendigeStelle p .kontrollmeldung with
    | regionaleGeschaeftsstelle g =>
      simp only [hs] at h ⊢
      have h1 : sollProWoche v ≤ (ms.filter fun m => m.persoenlich && m.stelle == g).length :=
        (ofBool_decide_ja _).1 h
      have h2 : (ms.filter fun m => m.persoenlich && m.stelle == g).length ≤ ((m :: ms).filter fun m => m.persoenlich && m.stelle == g).length := by
        simp only [List.filter_cons]
        split <;> simp
      exact (ofBool_decide_ja _).2 (by omega)
    | _ => simp [hs] at h

/-- **Satz (Monotonie in der Vorschreibung):** Verlangt eine Vorschreibung höchstens so viele Meldungen wie eine andere, ist ihre Pflicht erfüllt, wo die andere erfüllt ist. -/
theorem kontrollmeldung_geringere_vorschreibung (v v' : Vorschreibung) (p : ZustaendigkeitAntragVerfahren.Person) (ms : List Meldung)
    (hv : sollProWoche v ≤ sollProWoche v') (h : kontrollmeldungErfuellt v' p ms = .ja) : kontrollmeldungErfuellt v p ms = .ja := by
  unfold kontrollmeldungErfuellt at h ⊢
  by_cases h0 : sollProWoche v = 0
  · simp [h0]
  · have h0' : ¬ sollProWoche v' = 0 := by omega
    simp only [h0, h0', ite_false] at h ⊢
    cases hs : ZustaendigkeitAntragVerfahren.zustaendigeStelle p .kontrollmeldung with
    | regionaleGeschaeftsstelle g =>
      simp only [hs] at h ⊢
      have h1 : sollProWoche v' ≤ (ms.filter fun m => m.persoenlich && m.stelle == g).length :=
        (ofBool_decide_ja _).1 h
      exact (ofBool_decide_ja _).2 (by omega)
    | _ => simp [hs] at h

/-- Beispiel zu `kontrollmeldung_weitere_meldung` und `kontrollmeldung_geringere_vorschreibung`: eine Meldung erfüllt die Regel, mit einer zweiten bleibt es so; eine Vorschreibung von drei Meldungen ist mit
    drei Meldungen erfüllt, daher auch die Regel. -/
example :
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩] = .ja ∧
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [⟨false, 2⟩, ⟨true, 1⟩] = .ja ∧
    kontrollmeldungErfuellt (.oefter 3) ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩, ⟨true, 1⟩, ⟨true, 1⟩] = .ja ∧
    kontrollmeldungErfuellt .regel ZustaendigkeitAntragVerfahren.beispielPerson [⟨true, 1⟩, ⟨true, 1⟩, ⟨true, 1⟩] = .ja := by decide

/-- **Satz (§ 49 Abs 1 Satz 3):** Öftere Meldungen sind bei begründetem Verdacht zulässig, welche Wertung der Arbeitsmarktlage auch offen bleibt (feststehend schlägt offen). „Öftere“ meint mehr als eine je Woche (`2 ≤ n`); das Modell prüft `n` nicht. -/
theorem vorschreibung_oefter_ja_bei_verdacht (n : Nat) (a : Wertung) : vorschreibungZulaessig (.oefter n) a .ja = .ja := by
  cases a <;> rfl

/-- **Satz (§ 49 Abs 1 Satz 2):** Nachsicht ist nie `ja`, wenn die Arbeitsmarktlage nicht `ja` ist (die Wertung der Lage entscheidet allein). -/
theorem vorschreibung_nachsicht_nur_bei_lage (a v : Wertung) : vorschreibungZulaessig .nachgesehen a v = a := rfl

/-! ## § 50: Anzeigefrist -/

/-- **Satz (§ 50 Abs 1 Satz 1):** Wurde die Aufnahme der Tätigkeit nicht angezeigt, ist das Ergebnis `nein`, auch wenn „unverzüglich“ offen ist. -/
theorem taetigkeit_nicht_angezeigt_nein (w : Wertung) : taetigkeitAngezeigt false w = .nein := rfl

/-- **Satz (§ 50 Abs 1 Satz 1, 3, 4; ausgewiesen):** Der Leistungsbezieher ist bei jedem Bezug anzeigepflichtig. -/
theorem pflichtige_leistungsbezieher (b : Bezug) : Pflichtiger.leistungsbezieher ∈ pflichtige b := by
  cases b <;> simp [pflichtige]

/-- **Satz (nie früher, Abs 1 Satz 2):** Das Ende der Wochenfrist liegt für jeden Kalender nie vor dem siebten Tag nach dem Ereignis. -/
theorem anzeigeFristEnde_ge (k : Kalender) (e : Nat) : e + 7 ≤ anzeigeFristEnde k e := by
  have := AVG.Fristen.verschiebe_nie_frueher k maxVerschiebung (e + 7 * 1)
  simp only [anzeigeFristEnde, fristEndeWochen]
  omega

/-- **Satz (Werktag bleibt, Abs 1 Satz 2):** Ist der siebte Tag nach dem Ereignis kein freier Tag, endet die Frist an ihm (keine Verschiebung). -/
theorem anzeigeFristEnde_werktag (k : Kalender) (e : Nat) (h : frei k (e + 7) = false) : anzeigeFristEnde k e = e + 7 := by
  have := AVG.Fristen.werktag_bleibt k (maxVerschiebung - 1) (e + 7 * 1) (by simpa using h)
  simpa [anzeigeFristEnde, fristEndeWochen, maxVerschiebung] using this

/-- **Satz (Übergabe am siebten Tag, Abs 1 Satz 2):** Die Übergabe am siebten Tag nach dem Ereignis ist für jeden Kalender rechtzeitig, wenn „ohne Verzug“ erfüllt ist. -/
theorem aenderung_siebter_tag (k : Kalender) (e : Nat) : aenderungRechtzeitig k e (e + 7) .ja = .ja := by
  have := anzeigeFristEnde_ge k e
  simp [aenderungRechtzeitig, rechtzeitigMitPostlauf, Wertung.und, Wertung.ofBool, this]

/-- **Satz (feststehend schlägt offen, Abs 1 Satz 2):** Eine Übergabe nach dem Fristende ist `nein`, auch wenn „ohne Verzug“ offen ist. -/
theorem aenderung_verspaetet_nein (k : Kalender) (e u : Nat) (w : Wertung) (h : anzeigeFristEnde k e < u) :
    aenderungRechtzeitig k e u w = .nein := by
  have : rechtzeitigMitPostlauf (anzeigeFristEnde k e) u = false := by simp [rechtzeitigMitPostlauf]; omega
  cases w <;> simp [aenderungRechtzeitig, this, Wertung.und, Wertung.ofBool]

/-- Beispiel zu den Sätzen über `anzeigeFristEnde`: Ereignis am Dienstag 1. 12. 2026 (`kalender2026`): siebter Tag der 8. 12. (Feiertag), Fristende der 9. 12.; Übergabe am 8. 12. rechtzeitig, am 10. 12. nicht. -/
example :
    tagNr 2026 12 1 + 7 ≤ anzeigeFristEnde kalender2026 (tagNr 2026 12 1) ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 1 + 7) .ja = .ja ∧
    anzeigeFristEnde kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 9 ∧
    aenderungRechtzeitig kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 10) .offen = .nein := by decide +kernel

/-! ## § 51: Auszahlung -/

/-- **Satz (Folgemonat, Abs 2 Satz 1):** Für jeden Monat 1 bis 12 ist der Auszahlungsmonat der Folgemonat mit richtigem Jahreswechsel, und liegt wieder in 1 bis 12. -/
theorem auszahlungsmonat_folgemonat (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    (auszahlungsmonat j m).1 * 12 + (auszahlungsmonat j m).2 = j * 12 + m + 1 ∧
    1 ≤ (auszahlungsmonat j m).2 ∧ (auszahlungsmonat j m).2 ≤ 12 := by
  by_cases hm : m = 12
  · subst hm; simp [auszahlungsmonat]; omega
  · simp [auszahlungsmonat, hm]; omega

/-- **Satz (Weg, Abs 2; Lesart des Basismoduls):** Im Modell gilt ein Konto in einem anderen Staat als Inland, EWR oder Schweiz als nicht überweisbar (der Text nennt die drei Staaten ohne „nur“). -/
theorem auszahlungsweg_drittstaat (m : Bool) : auszahlungsweg (some .andererStaat) m = .andereGeeigneteWeise := by
  cases m <;> rfl

/-- **Satz (Weg, Abs 2):** Ist die Überweisung nicht möglich, wird in jedem Fall auf andere geeignete Weise ausgezahlt. -/
theorem auszahlungsweg_ohne_ueberweisung (k : Option Kontoort) : auszahlungsweg k false = .andereGeeigneteWeise := by
  cases k with
  | none => rfl
  | some o => cases o <;> rfl

/-- Beispiel zu den Sätzen über `auszahlungsweg`: Konto in der Schweiz mit Überweisung; Konto in einem Drittstaat. -/
example :
    auszahlungsweg (some .schweiz) true = .ueberweisungAufKonto ∧ auszahlungsweg (some .andererStaat) true = .andereGeeigneteWeise := by decide

/-- **Satz (Einbehalt ergibt Betrag genau dann, Abs 4 Satz 1):** Das Modell liefert genau dann einen Betrag (sonst `none`: der Text schweigt), wenn Gebühr und Service-Entgelt den Betrag nicht übersteigen
    (scharf: gleich ist erlaubt, ein Cent mehr nicht). -/
theorem einbehalt_ergibt_betrag_gdw (b g s : Nat) : (auszahlungNachEinbehalt b g s).isSome ↔ g + s ≤ b := by
  simp only [auszahlungNachEinbehalt]
  split <;> simp_all

/-- **Satz (Summe bleibt, Abs 4 Satz 1):** Was ausgezahlt wird, plus Gebühr und Service-Entgelt, ist der Ausgangsbetrag. -/
theorem einbehalt_summe (b g s x : Nat) (h : auszahlungNachEinbehalt b g s = some x) : x + g + s = b := by
  by_cases hc : g + s ≤ b
  · simp [auszahlungNachEinbehalt, hc] at h
    have h' : b - g - s = x := h
    omega
  · simp [auszahlungNachEinbehalt, hc] at h

/-- **Satz (Deckel, Abs 4 Satz 2; ausgewiesen als Entfaltung):** Das abzuführende Service-Entgelt liegt nie über dem Service-Entgelt und nie über der Novemberleistung. -/
theorem abzufuehren_le (s n : Nat) : abzufuehrendesEntgelt s n ≤ s ∧ abzufuehrendesEntgelt s n ≤ n := by
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- **Satz (Frist des Dachverbands, Abs 4 Satz 3; ausgewiesen als Entfaltung):** Nach Annahme (5) des Basismoduls (keine Verfahrensfrist) wird die Frist nicht verschoben: rechtzeitig genau, wenn die Tageszahl höchstens die des 20. November ist. -/
theorem datenRechtzeitig_gdw (j : Nat) (d : Datum) :
    datenRechtzeitig j d = true ↔ Datum.toTag d ≤ Datum.toTag ⟨j, 11, 20⟩ := by
  simp [datenRechtzeitig]

/-- **Satz (abwärts abgeschlossen):** Wer an einem Tag rechtzeitig liefert, war auch an jedem früheren Tag rechtzeitig. -/
theorem datenRechtzeitig_abwaerts (j : Nat) (d d' : Datum) (h : Datum.toTag d ≤ Datum.toTag d') (h' : datenRechtzeitig j d' = true) :
    datenRechtzeitig j d = true := by
  rw [datenRechtzeitig_gdw] at h' ⊢
  omega

/-- **Satz (Monotonie, Abs 3 Satz 1; ausgewiesen):** Der Höchstbetrag der vorzeitigen Auszahlung wächst im Modell (Annahme des Basismoduls: Tagessatz mal Anspruchstage; der Text nennt keine Formel) in Tagessatz und Anspruchstagen. -/
theorem hoechstbetrag_mono (t t' a a' : Nat) (ht : t ≤ t') (ha : a ≤ a') : hoechstbetragVorzeitig t a ≤ hoechstbetragVorzeitig t' a' :=
  Nat.mul_le_mul ht ha

/-- Ausgewiesen (Entfaltung der Definition). **Satz (feststehend schlägt offen, Abs 3 Satz 3):** Eine wiederholte vorzeitige Auszahlung in der Absicht, die monatliche Auszahlung zu umgehen, ist unzulässig,
    welche der übrigen Wertungen auch offen bleibt. -/
theorem vorzeitig_umgehung_nein (b : Wertung) (z : Bool) (e : Wertung) :
    vorzeitigeAuszahlungZulaessig b z e true .ja = .nein := by
  cases b <;> cases z <;> cases e <;> rfl

/-- **Satz (im Modell ohne Wirkung, Abs 3 Satz 3):** Ist die Auszahlung nicht wiederholt, liest das Modell die Umgehungsabsicht nicht; der Text schweigt dort (kein Umkehrschluss, keine Aussage, sie sei unerheblich). -/
theorem vorzeitig_nicht_wiederholt_absicht_egal (b : Wertung) (z : Bool) (e a a' : Wertung) :
    vorzeitigeAuszahlungZulaessig b z e false a = vorzeitigeAuszahlungZulaessig b z e false a' := by
  simp [vorzeitigeAuszahlungZulaessig]

/-- Beispiel zu den Sätzen über `vorzeitigeAuszahlungZulaessig` und `auszahlungNachEinbehalt`: wiederholt mit Absicht `nein`; nicht wiederholt `ja` mit und ohne Absicht; Einbehalt genau am Betrag. -/
example :
    vorzeitigeAuszahlungZulaessig .offen false .offen true .ja = .nein ∧
    vorzeitigeAuszahlungZulaessig .ja true .ja false .ja = .ja ∧ vorzeitigeAuszahlungZulaessig .ja true .ja false .nein = .ja ∧
    auszahlungNachEinbehalt 1600 600 1000 = some 0 ∧ auszahlungNachEinbehalt 1599 600 1000 = none ∧
    auszahlungsmonat 2026 12 = (2027, 1) ∧ datenRechtzeitig 2026 ⟨2026, 11, 20⟩ = true ∧ datenRechtzeitig 2026 ⟨2026, 11, 21⟩ = false := by
  decide +kernel

/-! ## §§ 53 und 55: Dritte und Gemeinden -/

/-- **Satz (Schweigen ist nicht „nein“, Abs 1; ausgewiesen als Entfaltung):** Bei der Notstandshilfe nennt § 53 Abs 1 nur das Arbeitslosengeld; das Ergebnis ist für alle Eingaben `offen`. -/
theorem anordnung_notstandshilfe_offen (a b : Bool) : anordnungZulaessig .notstandshilfe a b = .offen := rfl

/-- **Satz (Schweigen, Abs 3; ausgewiesen als Entfaltung):** Für sonstige Dritte sagt der Text nichts: das Ergebnis ist für alle Eingaben `offen`. -/
theorem dritte_sonstige_offen (s v : Wertung) : auszahlungAnDritten s .sonstiger v = .offen := rfl

/-- **Satz (Abs 2):** Es gibt keinen Empfänger genau dann, wenn der Bezugsberechtigte handlungsunfähig ist und keinen Vertreter hat. -/
theorem empfaenger_none_gdw (h : Bool) (v : Vertretung) : empfaenger h v = none ↔ h = true ∧ v = .keine := by
  cases h <;> cases v <;> simp [empfaenger]

/-- **Satz (feststehend schlägt offen, Abs 3):** Steht fest, dass keine Sucht vorliegt, gibt das Basismodul `nein` für Familienangehörige, auch wenn die Verlässlichkeit offen ist. Abs 3 ermächtigt nur bei Sucht und verbietet sonst nichts; das `nein` ist hier das des Basismoduls (dort für sonstige Dritte `offen`, uneinheitlich), nicht eine Aussage über ein Verbot. -/
theorem dritte_familie_nein_schlaegt_offen (v : Wertung) : auszahlungAnDritten .nein .familienangehoeriger v = .nein := by
  cases v <;> rfl

/-- **Satz (Satzbau-Lesart, Abs 3; ausgewiesen als Entfaltung):** „verlässlichen“ bezieht sich im Modell nur auf die Familienangehörigen (Lesart des Satzbaus); bei der Aufenthaltsgemeinde ändert die Verlässlichkeit das Ergebnis nie. -/
theorem dritte_gemeinde_verlaesslichkeit_egal (s v v' : Wertung) :
    auszahlungAnDritten s .aufenthaltsgemeinde v = auszahlungAnDritten s .aufenthaltsgemeinde v' := rfl

/-- **Satz (Abs 1 § 55; Lesart: „auf Verlangen“ ist notwendige Bedingung):** Ohne Verlangen der Landesgeschäftsstelle besteht nach § 55 Abs 1 keine Pflicht der Gemeinde; andere Pflichten schließt der Satz nicht aus. -/
theorem gemeinde_ohne_verlangen_nein (art : Leistungsart) (a : Aufgabe) : gemeindeMussMitwirken art false a = .nein := by
  cases art <;> cases a <;> rfl

/-- **Satz (Abs 1 § 55, bei Verlangen der Landesgeschäftsstelle):** Arbeitslosengeld und Notstandshilfe gehen bei jeder Aufgabe außer der Auszahlung gleich aus (ohne Verlangen sind alle Ergebnisse `nein`); bei der Auszahlung unterscheiden sie sich (`ja` gegen `offen`). -/
theorem gemeinde_unterschied_nur_auszahlung (a : Aufgabe) :
    (a ≠ .auszahlung → gemeindeMussMitwirken .notstandshilfe true a = gemeindeMussMitwirken .arbeitslosengeld true a) ∧
    gemeindeMussMitwirken .notstandshilfe true .auszahlung ≠ gemeindeMussMitwirken .arbeitslosengeld true .auszahlung := by
  refine ⟨?_, by decide⟩
  intro h
  cases a <;> first | rfl | exact absurd rfl h

/-- Beispiel zu den Sätzen über §§ 53 und 55: Notstandshilfe offen; Familie ohne Sucht `nein` trotz offener Verlässlichkeit; Gemeinde bei der Auszahlung. -/
example :
    anordnungZulaessig .notstandshilfe true true = .offen ∧ auszahlungAnDritten .nein .familienangehoeriger .offen = .nein ∧
    gemeindeMussMitwirken .notstandshilfe true .auszahlung = .offen ∧ gemeindeMussMitwirken .arbeitslosengeld true .auszahlung = .ja := by decide

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := zeitraum_eq 100 170 (by decide)
example := ueber62_eq 100 170 (by decide)
example := ueber62_null_gdw 100 162 (by decide)
example := ueber62_mono 100 170 180 (by decide) (by decide)
example := ueber62_vor_meldung_none 100 99 (by decide)
example := ueber62_randtage_eq 100 170 (by decide)
example := lesarten_ueber62_gdw 100 163 (by decide)
example := lesarten_ueber62_unterschied 100 163 (by decide)
example := verlorenTage_eq 100 170 3 (by decide)
example := verlorenTage_null_gdw 100 150 0 (by decide)
example := verlorenTage_anti 100 170 2 5 (by decide) (by decide)
example := verlorenTage_ohne_beschaeftigung 100 170
example := verlust_ja_gdw ⟨true, true, .nein⟩
example := verlust_nein_unbelehrt true .nein
example := verlust_nein_nicht_unterlassen true .nein
example := verlust_nein_triftig true true
example := ofBool_decide_ja (3 ≤ 4)
example := kontrollmeldung_nachsicht_ja ZustaendigkeitAntragVerfahren.beispielPerson []
example := kontrollmeldung_weitere_meldung .nachgesehen ZustaendigkeitAntragVerfahren.beispielPerson [] ⟨true, 1⟩ (by decide)
example := kontrollmeldung_geringere_vorschreibung .nachgesehen .nachgesehen ZustaendigkeitAntragVerfahren.beispielPerson [] (by decide) (by decide)
example := vorschreibung_oefter_ja_bei_verdacht 2 .nein
example := vorschreibung_nachsicht_nur_bei_lage .ja .nein
example := taetigkeit_nicht_angezeigt_nein .offen
example := pflichtige_leistungsbezieher .weiterbildungsgeld
example := anzeigeFristEnde_ge kalender2026 (tagNr 2026 1 5)
example := anzeigeFristEnde_werktag kalender2026 (tagNr 2026 1 5) (by decide +kernel)
example := aenderung_siebter_tag kalender2026 (tagNr 2026 1 5)
example := aenderung_verspaetet_nein kalender2026 (tagNr 2026 1 5) (tagNr 2026 1 20) .ja (by decide +kernel)
example := auszahlungsmonat_folgemonat 2026 12 (by decide) (by decide)
example := auszahlungsweg_drittstaat true
example := auszahlungsweg_ohne_ueberweisung (some .inland)
example := einbehalt_ergibt_betrag_gdw 100000 5000 200
example := einbehalt_summe 100000 5000 200 94800 (by decide)
example := abzufuehren_le 5000 30
example := datenRechtzeitig_gdw 2026 ⟨2027, 1, 15⟩
example := datenRechtzeitig_abwaerts 2026 ⟨2026, 5, 10⟩ ⟨2026, 6, 15⟩ (by decide +kernel) (by decide +kernel)
example := hoechstbetrag_mono 10 20 3000 4000 (by decide) (by decide)
example := vorzeitig_umgehung_nein .ja true .ja
example := vorzeitig_nicht_wiederholt_absicht_egal .ja true .ja .ja .nein
example := anordnung_notstandshilfe_offen true false
example := dritte_sonstige_offen .ja .nein
example := empfaenger_none_gdw true .keine
example := dritte_familie_nein_schlaegt_offen .offen
example := dritte_gemeinde_verlaesslichkeit_egal .ja .ja .nein
example := gemeinde_ohne_verlangen_nein .arbeitslosengeld .geltendmachung
example := gemeinde_unterschied_nur_auszahlung .auszahlung

end AustrianLawLean.AlVG.KontrollmeldungAuszahlungAllaussagen

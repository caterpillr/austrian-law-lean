import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entscheidungsfrist der Berufungsbehörde nach dem Devolutionsantrag: zählt der Tag des Einlangens mit? (§ 73 Abs 3 AVG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Allgemeines Verwaltungsverfahrensgesetz 1991 (AVG, Gesetzesnummer `10005768`): § 32 (`NOR12063019`), § 73 (`NOR40205611`); Verwaltungsgerichtsverfahrensgesetz
(VwGVG): § 8 (`NOR40147921`).

Zitate:
* **§ 73 Abs 1 Satz 1 AVG:** „Die Behörden sind verpflichtet, wenn in den Verwaltungsvorschriften nicht anderes bestimmt ist, über Anträge von Parteien (§ 8) und Berufungen ohne unnötigen Aufschub, spätestens aber sechs Monate nach
  deren Einlangen den Bescheid zu erlassen.“
* **§ 73 Abs 2 AVG (Satz 1 und 2):** „Wird ein Bescheid, gegen den Berufung erhoben werden kann, nicht innerhalb der Entscheidungsfrist erlassen, so geht auf schriftlichen Antrag der Partei die Zuständigkeit zur Entscheidung auf die
  Berufungsbehörde über (Devolutionsantrag). Der Devolutionsantrag ist bei der Berufungsbehörde einzubringen.“
* **§ 73 Abs 3 AVG:** „Für die Berufungsbehörde beginnt die Entscheidungsfrist mit dem Tag des Einlangens des Devolutionsantrages zu laufen.“
* **§ 32 Abs 1 AVG:** „Bei der Berechnung von Fristen, die nach Tagen bestimmt sind, wird der Tag nicht mitgerechnet, in den der Zeitpunkt oder das Ereignis fällt, wonach sich der Anfang der Frist richten soll.“
* **§ 32 Abs 2 AVG:** „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablauf desjenigen Tages der letzten Woche oder des letzten Monats, der durch seine Benennung oder Zahl dem Tag entspricht, an dem die Frist begonnen
  hat. Fehlt dieser Tag im letzten Monat, so endet die Frist mit Ablauf des letzten Tages dieses Monats.“
* **§ 8 Abs 1 Satz 2 VwGVG:** „Die Frist beginnt mit dem Zeitpunkt, in dem der Antrag auf Sachentscheidung bei der Stelle eingelangt ist, bei der er einzubringen war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung und Materialien

Abfragen am 14. 12. 2026: `ris.py judikatur "AVG §73 Abs3" --gericht Vwgh --text` (10 Treffer, alle gelesen), `ris.py judikatur "AVG §32 Abs2" --gericht Vwgh --suchworte Entscheidungsfrist` (ein Treffer), dazu der Entscheidungstext
VwGH 2001/17/0207 im RIS (`JWT_2001170207_20020625X00`). **Zu § 73 Abs 3 AVG selbst fand sich keine Entscheidung, die das Fristende berechnet.** Zur gleich gebauten Regelung in § 27 Abs 1 VwGG (alt) gibt es eine:
* **VwGH 2001/17/0207** (25. 6. 2002, Rechtssatz `ECLI:AT:VWGH:2002:2001170207.X01`): Der Devolutionsantrag war am 11. Juni 2001 bei der Behörde eingelangt. Der VwGH (Entscheidungstext `ECLI:AT:VWGH:2002:2001170207.X00`): »Aus dem Grunde des § 27 Abs. 1 letzter Satz VwGG ist dieser Tag der Beginn
  der sechsmonatigen Entscheidungsfrist des § 27 Abs. 1 VwGG. Der letzte Tag dieser Frist war daher der 11. Dezember 2001. Die Frist lief somit um 24.00 Uhr des 11. Dezember 2001 ab.« Das ist die Rechnung der Lesart `nichtGezaehlt`
  (`vwgh_2001_17_0207`). Die Norm dort lautet nicht wie § 73 Abs 3 AVG (sie spricht vom Tag, an dem der Antrag eingelangt ist: „Die Frist läuft von dem Tag, an dem der Antrag auf Sachentscheidung bei der Stelle eingelangt ist, bei der er
  einzubringen war“, wie der VwGH sie wiedergibt); die Übertragung auf § 73 Abs 3 ist **Analogie**. Der Gerichtshof nennt dort außerdem § 32 Abs 2 AVG und die entsprechende Bestimmung der Burgenländischen Landesabgabenordnung
  (gleichlautend zu § 32 Abs 2 AVG).
* **VwGH 2012/12/0138** (17. 4. 2013, Rechtssatz `ECLI:AT:VWGH:2013:2012120138.X01`): Der Gerichtshof hat »die dem § 73 Abs. 1 AVG entsprechende Regelung des Abs. 3 leg. cit. dahingehend ausgelegt, dass die Entscheidungsfrist über
  einen Devolutionsantrag mit Einlangen desselben bei der obersten Dienstbehörde zu laufen beginnt«. Abs 3 wird also als gleichartig zu Abs 1 verstanden (dort: „sechs Monate nach deren Einlangen“), nicht als Sonderregel für den Tag.
* **VwGH 90/11/0212** (8. 3. 1991) und **87/07/0038** (16. 6. 1987): Mit dem zeitgerechten Einlangen des Devolutionsantrags bei der Oberbehörde verliert die Unterbehörde die Zuständigkeit; allein maßgebend ist der Zeitpunkt des Einlangens
  bei der in Betracht kommenden Oberbehörde. Sie sagen nichts zum Fristende.
* **Gesetzgebung:** § 8 Abs 1 Satz 2 VwGVG sagt für die Säumnisbeschwerde dasselbe in der Fassung „Zeitpunkt, in dem der Antrag … eingelangt ist“; das Modell dazu (`VwGVG.Beschwerde.entscheidungsfristEnde`) rechnet das Ende mit dem Monatsende nach
  § 32 Abs 2 AVG, also wie `nichtGezaehlt` (`gleich_wie_vwgvg_8`).

## Lesarten: zählt der Tag des Einlangens mit?

Der Wortlaut „mit dem Tag des Einlangens des Devolutionsantrages zu laufen“ legt nicht ausdrücklich fest, ob der Einlangenstag in die Frist von sechs Monaten fällt. Zwei Möglichkeiten (`Lesart`):
* **`nichtGezaehlt`:** Die allgemeine Regel des § 32 AVG. Die Frist hat am Einlangenstag begonnen; sie endet mit Ablauf des Tages des sechsten Folgemonats, der durch seine Zahl dem Einlangenstag entspricht (§ 32 Abs 2: „dem Tag
  entspricht, an dem die Frist begonnen hat“). Einlangen am 1. 6. 2026 ergibt den 1. 12. 2026.
* **`gezaehlt`:** Der Einlangenstag ist der erste Tag der Frist von sechs Monaten, sie endet einen Tag früher (30. 11. 2026).
`gezaehlt` ist eine Gegenprobe des Modells, keine vertretene Auslegung: Sie lässt sich mit § 32 Abs 2 AVG nicht vereinbaren, denn nach seinem Wortlaut hängt das Ende der Monatsfrist von der Zahl des Tages ab, an dem sie begonnen hat, und
dieser Tag ist nach § 73 Abs 3 der Einlangenstag. Wo „Zählen“ des Anfangstages einen Unterschied macht, ist bei nach Tagen bestimmten Fristen (§ 32 Abs 1), nicht bei einer Frist von sechs Monaten.
**Ergebnis der Prüfung:** Der Wortlaut des Abs 3 allein lässt die Frage formal offen (Offenes Recht hat sie so gemeldet, https://offenesrecht.at/#/code/befund/6); mit § 32 Abs 2 AVG, der Auslegung des Abs 3 als Entsprechung zu Abs 1
(VwGH 2012/12/0138) und der Rechnung des VwGH zu § 27 VwGG (2001/17/0207) ist die Lesart `nichtGezaehlt` die einzige, die sich auf etwas stützt. Es bleibt eine Lücke im Beleg: eine Entscheidung zu § 73 Abs 3 AVG selbst fehlt.

## Befunde

* **Mehrdeutigkeit (`lesarten_weichen_um_einen_tag_ab`, `beispiel_juni_2026`):** Die Lesarten unterscheiden sich beim rechnerischen Ende immer um genau einen Tag. Einlangen Montag, 1. 6. 2026: `nichtGezaehlt` endet Dienstag,
  1. 12. 2026, `gezaehlt` Montag, 30. 11. 2026.
* **Mit der Verschiebung nach § 33 Abs 2 AVG kann der Unterschied verschwinden (`verschoben_verschieden_wenn_vortag_werktag`, `verschoben_gleich_wenn_vortag_frei_und_tag_werktag`, `beispiel_verschoben`):** Ist der Vortag des
  Endes ein Werktag, bleiben die Enden verschieden. Ist der Vortag frei (Samstag, Sonntag, Feiertag) und das Ende selbst ein Werktag, fallen beide auf dasselbe Ende (Einlangen Samstag, 6. 6. 2026: 6. 12. ist ein Sonntag, 5. 12. ein
  Samstag, beide enden am Montag, 7. 12. 2026). Das gilt ohne Rücksicht darauf, welche Lesart gilt.
* **Maßgeblich ist das Einlangen, nicht die Postaufgabe (VwGH 2012/12/0138, 2001/17/0207):** Der Tag des Einlangens ist ein Parameter des Modells (`einlangen`); die Postaufgabe ist nicht modelliert.

**Annahmen:** Zeiten sind ganze Tage; die Entscheidungsfrist ist sechs Monate (Abs 1; „wenn in den Verwaltungsvorschriften nicht anderes bestimmt ist“, dann ist die Zahl der Monate ein Parameter, `monate`). Nicht eingerechnete Zeiten
(etwa nach § 8 Abs 2 VwGVG für die Säumnisbeschwerde) sind nicht modelliert.

## Nicht modelliert

* Vom Devolutionsantrag nur Zulässigkeit und Abweisung (`devolutionAusgang`, § 73 Abs 2); nicht modelliert: die Folgen des Zuständigkeitsübergangs, Fristverlängerung, Fristen nach Tagen oder Wochen.
* Die Frage, ob die Frist mit Ablauf des Einlangenstags oder der Uhrzeit nach beginnt (der VwGH rechnet auf Tage).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 73 Abs 3 AVG (Devolutionsantrag), § 32 Abs 2 AVG, § 8 VwGVG, VwGH 2001/17/0207 | `gleich_wie_vwgvg_8`, `lesarten_weichen_um_einen_tag_ab`, `vwgh_2001_17_0207`, `verschoben_verschieden_wenn_vortag_werktag`

namespace AustrianLawLean.AVG.Entscheidungsfrist

open AustrianLawLean.AVG.Fristen

/-! @nicht-modelliert 10005768/p32/abs1: Fristen nach Tagen (hier nur Monatsfristen).
    @nicht-modelliert 10005768/p73/abs1/satz1: Die Frist von sechs Monaten ist als Zahl der Monate Eingabe.
    @nicht-modelliert 10005768/p73/abs1/satz2: Verbundene Verfahren.
    @nicht-modelliert 10005768/p73/abs2/satz2: Der Antrag ist bei der Berufungsbehörde einzubringen. -/

/-! ## Die zwei Lesarten -/

/-- Die Lesarten zu § 73 Abs 3 AVG (siehe Dateikopf). -/
inductive Lesart where
  /-- Der Einlangenstag zählt nicht mit: § 32 Abs 2 AVG, das Ende hat die Zahl des Einlangenstags im letzten Monat. -/
  | nichtGezaehlt
  /-- Der Einlangenstag ist der erste Tag der Frist: das Ende liegt einen Tag früher (Gegenprobe, keine vertretene Auslegung). -/
  | gezaehlt
  deriving DecidableEq, Repr

/-- § 73 Abs 3 AVG mit § 32 Abs 2 AVG: Das rechnerische Ende der Entscheidungsfrist von `monate` Monaten (sechs nach Abs 1), die am Tag `einlangen` des Devolutionsantrags beginnt, je nach Lesart.
    @key 10005768/p32/abs2
    @key 10005768/p73/abs3 -/
def fristEndeRechnerisch (l : Lesart) (monate : Nat) (einlangen : Datum) : Tag :=
  match l with
  | .nichtGezaehlt => (plusMonate einlangen monate).toTag
  | .gezaehlt => (plusMonate einlangen monate).toTag - 1

/-- Das Ende der Entscheidungsfrist mit der Verschiebung nach § 33 Abs 2 AVG (Fristende auf einen freien Tag: nächster anderer Tag). -/
def fristEnde (k : Kalender) (l : Lesart) (monate : Nat) (einlangen : Datum) : Tag :=
  verschiebe k maxVerschiebung (fristEndeRechnerisch l monate einlangen)

/-- *Ausgewiesen:* Die Lesart `nichtGezaehlt` rechnet das Ende wie `VwGVG.Beschwerde.entscheidungsfristEnde` ohne nicht eingerechnete Zeit (Entfaltung der Definitionen): Die Säumnisfrist nach § 8 VwGVG und die
    Entscheidungsfrist nach § 73 Abs 3 AVG enden gleich. -/
theorem gleich_wie_vwgvg_8 (k : Kalender) (monate : Nat) (e : Datum) :
    fristEnde k .nichtGezaehlt monate e = AustrianLawLean.VwGVG.Beschwerde.entscheidungsfristEnde k e monate 0 := by
  simp [fristEnde, fristEndeRechnerisch, AustrianLawLean.VwGVG.Beschwerde.entscheidungsfristEnde]

/-! ## Wann die Lesarten abweichen -/

/-- **Befund (Mehrdeutigkeit):** Das rechnerische Ende nach `gezaehlt` liegt genau einen Tag vor dem nach `nichtGezaehlt` (sobald das Ende nicht der Tag 0 ist, was für jeden Antrag ab dem Jahr 2000 gilt). -/
theorem lesarten_weichen_um_einen_tag_ab (monate : Nat) (e : Datum) (h : 1 ≤ fristEndeRechnerisch .nichtGezaehlt monate e) :
    fristEndeRechnerisch .gezaehlt monate e + 1 = fristEndeRechnerisch .nichtGezaehlt monate e := by
  exact Nat.sub_add_cancel h

/-- **Befund (Beispiel):** Einlangen am Montag, 1. Juni 2026: nach `nichtGezaehlt` endet die Frist am 1. Dezember 2026 (Dienstag), nach `gezaehlt` am 30. November 2026 (Montag); beide Tage sind Werktage, die Verschiebung ändert nichts. -/
theorem beispiel_juni_2026 :
    fristEndeRechnerisch .nichtGezaehlt 6 ⟨2026, 6, 1⟩ = tagNr 2026 12 1 ∧
    fristEndeRechnerisch .gezaehlt 6 ⟨2026, 6, 1⟩ = tagNr 2026 11 30 ∧
    wtNr (tagNr 2026 12 1) = 1 ∧ wtNr (tagNr 2026 11 30) = 0 ∧
    fristEnde kalender2026 .nichtGezaehlt 6 ⟨2026, 6, 1⟩ = tagNr 2026 12 1 ∧
    fristEnde kalender2026 .gezaehlt 6 ⟨2026, 6, 1⟩ = tagNr 2026 11 30 := by
  decide

/-- **Befund (Rechnung des VwGH):** Einlangen am 11. Juni 2001, sechs Monate: letzter Tag der Frist ist der 11. Dezember 2001 (VwGH 2001/17/0207, zu § 27 Abs 1 VwGG; Analogie), nicht der 10. Dezember. -/
theorem vwgh_2001_17_0207 :
    fristEndeRechnerisch .nichtGezaehlt 6 ⟨2001, 6, 11⟩ = tagNr 2001 12 11 ∧
    fristEndeRechnerisch .gezaehlt 6 ⟨2001, 6, 11⟩ = tagNr 2001 12 10 := by
  decide

/-- **Befund (Vortag ein Werktag):** Ist der Vortag des Endes nach `nichtGezaehlt` ein Werktag, bleiben die Enden nach der Verschiebung verschieden. -/
theorem verschoben_verschieden_wenn_vortag_werktag (k : Kalender) (monate : Nat) (e : Datum)
    (h1 : 1 ≤ fristEndeRechnerisch .nichtGezaehlt monate e)
    (hw : frei k (fristEndeRechnerisch .gezaehlt monate e) = false) :
    fristEnde k .gezaehlt monate e ≠ fristEnde k .nichtGezaehlt monate e := by
  have hd := lesarten_weichen_um_einen_tag_ab monate e h1
  have h1' : fristEnde k .gezaehlt monate e = fristEndeRechnerisch .gezaehlt monate e := by
    simp only [fristEnde]
    have := werktag_bleibt k (maxVerschiebung - 1) _ hw
    simpa [maxVerschiebung] using this
  have h2 : fristEndeRechnerisch .nichtGezaehlt monate e ≤ fristEnde k .nichtGezaehlt monate e :=
    verschiebe_nie_frueher k maxVerschiebung _
  intro hgl
  have h3 : fristEndeRechnerisch .nichtGezaehlt monate e ≤ fristEndeRechnerisch .gezaehlt monate e := by
    rw [← h1', hgl]; exact h2
  have h4 : fristEndeRechnerisch .gezaehlt monate e + 1 ≤ fristEndeRechnerisch .gezaehlt monate e := by
    rw [hd] at *; exact h3
  exact Nat.not_succ_le_self _ h4

/-- **Befund (Vortag frei, Ende ein Werktag):** Ist der Vortag des Endes ein freier Tag und das Ende selbst keiner, fallen beide Lesarten nach der Verschiebung auf dasselbe Ende. -/
theorem verschoben_gleich_wenn_vortag_frei_und_tag_werktag (k : Kalender) (monate : Nat) (e : Datum)
    (h1 : 1 ≤ fristEndeRechnerisch .nichtGezaehlt monate e)
    (hf : frei k (fristEndeRechnerisch .gezaehlt monate e) = true)
    (hw : frei k (fristEndeRechnerisch .nichtGezaehlt monate e) = false) :
    fristEnde k .gezaehlt monate e = fristEnde k .nichtGezaehlt monate e := by
  have hd := lesarten_weichen_um_einen_tag_ab monate e h1
  have hA : fristEnde k .nichtGezaehlt monate e = fristEndeRechnerisch .nichtGezaehlt monate e := by
    simp only [fristEnde]
    have := werktag_bleibt k (maxVerschiebung - 1) _ hw
    simpa [maxVerschiebung] using this
  have hB : fristEnde k .gezaehlt monate e = fristEndeRechnerisch .nichtGezaehlt monate e := by
    simp only [fristEnde, maxVerschiebung]
    have e1 : verschiebe k 14 (fristEndeRechnerisch .gezaehlt monate e) =
        verschiebe k 13 (fristEndeRechnerisch .gezaehlt monate e + 1) := by
      simp [verschiebe, hf]
    rw [e1, hd]
    have := werktag_bleibt k 12 _ hw
    simpa using this
  rw [hA, hB]

/-- **Befund (Beispiel):** Einlangen am Samstag, 6. Juni 2026: Das rechnerische Ende nach `nichtGezaehlt` ist der Sonntag, 6. Dezember 2026, nach `gezaehlt` der Samstag, 5. Dezember; beide enden nach der Verschiebung am Montag, 7. Dezember 2026. Einlangen am
    Freitag, 5. Juni 2026: Samstag, 5. Dezember, gegen Freitag, 4. Dezember; die Enden sind Montag, 7. Dezember, und Freitag, 4. Dezember. -/
theorem beispiel_verschoben :
    fristEnde kalender2026 .nichtGezaehlt 6 ⟨2026, 6, 6⟩ = tagNr 2026 12 7 ∧
    fristEnde kalender2026 .gezaehlt 6 ⟨2026, 6, 6⟩ = tagNr 2026 12 7 ∧
    fristEnde kalender2026 .nichtGezaehlt 6 ⟨2026, 6, 5⟩ = tagNr 2026 12 7 ∧
    fristEnde kalender2026 .gezaehlt 6 ⟨2026, 6, 5⟩ = tagNr 2026 12 4 := by
  decide

/-! ## Der Devolutionsantrag selbst (§ 73 Abs 2 AVG) -/

/-- Was der Devolutionsantrag bewirkt. -/
inductive DevolutionAusgang where
  /-- Nicht möglich: gegen den Bescheid gibt es keine Berufung, oder die Entscheidungsfrist läuft noch. -/
  | nichtMoeglich
  /-- Abzuweisen: die Verzögerung beruht nicht überwiegend auf Verschulden der Behörde. -/
  | abzuweisen
  /-- Die Zuständigkeit zur Entscheidung geht auf die Berufungsbehörde über. -/
  | uebergang
  /-- Ob die Behörde überwiegend schuld ist, steht noch nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 73 Abs 2 Satz 1 und 3 AVG: Antrag der Partei auf Übergang der Zuständigkeit. Er setzt voraus, dass gegen den Bescheid Berufung erhoben werden kann
    (`berufungMoeglich`) und die Entscheidungsfrist abgelaufen ist (`fristAbgelaufen`, der Bescheid fehlt); beruht die Verzögerung nicht überwiegend auf
    Verschulden der Behörde (Wertung des Aufrufers), ist er abzuweisen. Das Verschulden ist ein unbestimmter Begriff: ungeklärt heißt `offen`.
    @key p73/abs2/satz1
    @key p73/abs2/satz3 -/
def devolutionAusgang (berufungMoeglich fristAbgelaufen : Bool) (ueberwiegendesVerschulden : Grundlagen.Wertung.Wertung) : DevolutionAusgang :=
  if !berufungMoeglich || !fristAbgelaufen then .nichtMoeglich
  else match ueberwiegendesVerschulden with
    | .ja => .uebergang
    | .nein => .abzuweisen
    | .offen => .offen

/-- Befund (alle Ausgänge): ohne Berufung oder vor Fristablauf nicht möglich; sonst entscheidet das Verschulden. -/
theorem devolution_beispiele :
    devolutionAusgang false true .ja = .nichtMoeglich ∧ devolutionAusgang true false .ja = .nichtMoeglich ∧ devolutionAusgang true false .offen = .nichtMoeglich ∧
    devolutionAusgang true true .nein = .abzuweisen ∧ devolutionAusgang true true .ja = .uebergang ∧ devolutionAusgang true true .offen = .offen := by
  decide

end AustrianLawLean.AVG.Entscheidungsfrist

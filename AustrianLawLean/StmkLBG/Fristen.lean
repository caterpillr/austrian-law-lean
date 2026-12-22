import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010 (StLBG): Bestattungsfrist

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024,
Fassung vom 13. Dezember 2026, CC BY 4.0.

**§ 23 StLBG** (`LST40035726`, Fassung LGBl. Nr. 19/2026, in Kraft seit 27. Februar 2026): „Eine Leiche ist
frühestens nach Vorliegen des Totenbeschauscheines und vor Ablauf von 14 Tagen nach dem Eintritt des Todes zu
bestatten. Ein längerer Aufschub der Bestattung ist nur zulässig, wenn sanitätspolizeiliche Bedenken nicht
dagegenstehen bzw. wenn durch geeignete Konservierungsmaßnahmen eine ausreichende Verzögerung des Zerfalles der
Leiche gewährleistet ist. […]“

## Rechnung der Frist (Lesart)

* **Tage statt Stunden (Lesart):** Der Wortlaut sagt „Ablauf von 14 Tagen nach dem Eintritt des Todes“. Das Modell
  rechnet in ganzen Kalendertagen: Der Todestag zählt nicht mit: „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“ (§ 902 Abs 1 ABGB, `NOR12018626`, Fassung vom 13. Dezember 2026).
  Die Frist läuft dann mit dem Ende des 14. Tages nach dem Todestag ab; am 14. Tag ist die Bestattung noch
  rechtzeitig, am 15. nicht mehr (`rechtzeitig_plusTage`). Eine Lesart, die schon den 14. Tag ausschließt, wäre
  eine andere Rechnung; der Wortlaut entscheidet die Frage nicht, und die Uhrzeit des Todes bleibt außer Betracht.
* **Sonntag und Feiertag (offene Lesart):** **§ 903 Satz 3 ABGB** (`NOR12018627`): „Fällt der für die Abgabe einer
  Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen
  Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ Ob das für die Bestattungsfrist gilt,
  sagen weder § 23 StLBG noch § 903 ABGB. `rechtzeitig` rechnet ohne Verschiebung; `rechtzeitigW` rechnet beide Enden und
  gibt dazwischen `offen`. Welche Verschiebung in Betracht kommt, ist ein Parameter (`Regel`): Art 5 EuFrÜb (`Regel.art5`),
  dessen Anwendung auf diese öffentlich-rechtliche Pflicht ebenso ungeklärt ist, erfasst auch den Samstag. Die Beispiele mit
  § 903 Satz 3 ABGB sagen nichts über ein Ende am Samstag.
* **Der 14. Tag selbst:** Auch `rechtzeitigW` sagt am 14. Tag `ja`: § 23 bestimmt die Frist nur in Tagen, das Modell folgt
  dafür § 902 Abs 1 ABGB (die Lesart oben). In Oberösterreich und im Burgenland steht der letzte Tag dagegen `offen`, weil dort
  daneben die Lesart der Module in Stunden steht.
* **Totenbeschauschein (Tatsache):** Die Bestattung setzt das Vorliegen des Totenbeschauscheins voraus. Das Modell
  übernimmt das als Eingabe (`scheinVorliegt`), ohne Vorgabe.
* **Aufschub (nicht modelliert):** Ein längerer Aufschub ist nach dem zweiten Satz „nur zulässig, wenn
  sanitätspolizeiliche Bedenken nicht dagegenstehen bzw. wenn durch geeignete Konservierungsmaßnahmen eine ausreichende
  Verzögerung des Zerfalles der Leiche gewährleistet ist“. Ob „bzw.“ eine der beiden Bedingungen genügen lässt oder beide
  verlangt, ist offen; beide sind Wertungen und werden nicht modelliert, ebenso nicht die Anzeige des Aufschubs an die
  Gemeinde. `nein` heißt hier deshalb nur „nicht nach Satz 1“; `false` sagt noch weniger, nämlich „nicht nach Satz 1 ohne
  Verschiebung des Endes“ (`rechtzeitigW` kann dort `offen` sein).

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Ein Tag mehr oder weniger entscheidet (`rechtzeitig_plusTage`):** Bei jedem Todesdatum ist eine Bestattung am
  Tag `Tod + n` ohne Verschiebung des Endes genau dann rechtzeitig, wenn `n ≤ 14` ist.
* **Frühere Bestattung bleibt zulässig, wenn die Frist gewahrt ist (`erlaubt_fruehere_bestattung`):** Hat der Schein
  vorgelegen und ist die Bestattung an einem Tag nach dem Tod und rechtzeitig, so ist jeder Tag zwischen Tod und
  Bestattung ebenfalls zulässig (sofern der Schein dann auch vorliegt).
* **Am Sonntag am Ende kommt es auf § 903 ABGB an (`sonntag_offen`):** Beim Tod am 13. Dezember 2026 ist der 14. Tag ein
  Sonntag; für den Montag danach gibt `rechtzeitigW` mit der Regel des § 903 Satz 3 `offen`, für den Dienstag `nein`.
* **Ohne Schein nie zulässig (`ohne_schein_nie`).**

## Nicht modelliert

* Aufschub über 14 Tage (§ 23 Satz 2), Anzeige des Aufschubs, Bestattungsart und -ort (§ 17, eigene Datei
  `StmkLBG/Angehoerige.lean`), Obduktion und Anatomie (§§ 12 ff., 17 Abs 2).
-/

-- Modultabelle: § 23 StLBG (Steiermark), §§ 902, 903 ABGB | `rechtzeitig_plusTage`, `sonntag_offen`, `erlaubt_fruehere_bestattung`, `ohne_schein_nie`

namespace AustrianLawLean.StmkLBG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-- § 23 StLBG, Lesart: Die Bestattung an dem Tag `bestattung` ist nach dem Tod am Tag `tod` rechtzeitig, wenn
sie nicht vor dem Todestag liegt und spätestens am 14. Tag nach dem Todestag erfolgt (der Todestag zählt nicht mit). -/
def rechtzeitig (tod bestattung : Datum) : Bool :=
  decide (tod.toTag ≤ bestattung.toTag) && decide (bestattung.toTag ≤ tod.toTag + 14)

/-- Eine Höchstfrist mit zwei offenen Enden: bis zum Tag `sicher` `ja`, nach dem Ende, das die Regel `r` aus dem Tag
`letzter` macht, `nein`, dazwischen `offen`. Vor dem Ereignistag `ab` immer `nein`. Baustein auch für Oberösterreich und das
Burgenland. -/
def hoechstfristW (k : Fristkalender) (r : Regel) (ab sicher letzter tag : Tag) : Wertung :=
  if tag < ab then .nein else (Ende.aus sicher (r.ende k letzter).spaet).rechtzeitig tag

/-- § 23 Satz 1 StLBG mit der offenen Frage, ob ein Ende auf einem freien Tag nach der Regel `r` rückt (Lesart, siehe Kopf):
`ja` bis zum 14. Tag, `offen` bis zum verschobenen Ende, `nein` danach und vor dem Todestag. -/
def rechtzeitigW (k : Fristkalender) (r : Regel) (tod bestattung : Datum) : Wertung :=
  hoechstfristW k r tod.toTag (tod.toTag + 14) (tod.toTag + 14) bestattung.toTag

/-- Ohne Verschiebungsregel (`Regel.keine`) gibt `rechtzeitigW` für jeden Kalender genau die Antwort von `rechtzeitig`. -/
theorem rechtzeitigW_keine (k : Fristkalender) (tod bestattung : Datum) :
    rechtzeitigW k .keine tod bestattung = Wertung.ofBool (rechtzeitig tod bestattung) := by
  have h : (Regel.keine.ende k (tod.toTag + 14)).spaet = tod.toTag + 14 := by
    have hv : ∀ b, Regel.keine.verschiebe k b (tod.toTag + 14) = tod.toTag + 14 := by
      intro b
      unfold Regel.verschiebe
      generalize AustrianLawLean.AVG.Fristen.maxVerschiebung = n
      cases n <;> rfl
    unfold Regel.ende
    cases k.karfreitagNotifiziert <;> simp [hv, Ende.aus, Ende.spaet]
  unfold rechtzeitigW hoechstfristW rechtzeitig
  rw [h]
  by_cases h1 : bestattung.toTag < tod.toTag
  · have h2 : ¬ tod.toTag ≤ bestattung.toTag := by omega
    simp [h1, h2, Wertung.ofBool]
  · have h2 : tod.toTag ≤ bestattung.toTag := by omega
    simp [h1, h2, Ende.aus, Ende.rechtzeitig]

/-- Beispiel zu `rechtzeitigW_keine`. -/
example : rechtzeitigW (argKalender .offen) .keine ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = .nein := by decide +kernel

/-- Tod am 13. Dezember 2026, der 14. Tag ist Sonntag, der 27. Dezember: an ihm `ja`, am Montag `offen`, am Dienstag `nein`
(Regel des § 903 Satz 3 ABGB). -/
theorem sonntag_offen :
    rechtzeitigW (argKalender .offen) .abgb903 ⟨2026, 12, 13⟩ ⟨2026, 12, 27⟩ = .ja ∧
    rechtzeitigW (argKalender .offen) .abgb903 ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = .offen ∧
    rechtzeitigW (argKalender .offen) .abgb903 ⟨2026, 12, 13⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Tod am Samstag, dem 5. Dezember 2026, der 14. Tag ist Samstag, der 19.: am Montag, dem 21., sagt die Regel des § 903 Satz 3
ABGB `nein`, die des Art 5 EuFrÜb `offen`. -/
example : rechtzeitigW (argKalender .offen) .abgb903 ⟨2026, 12, 5⟩ ⟨2026, 12, 21⟩ = .nein ∧
    rechtzeitigW (argKalender .offen) .art5 ⟨2026, 12, 5⟩ ⟨2026, 12, 21⟩ = .offen := by decide +kernel

/-- § 23 Satz 1 StLBG: Die Bestattung ist zulässig, wenn der Totenbeschauschein vorliegt (`scheinVorliegt`, Tatsache)
und die Frist des § 23 Satz 1 gewahrt ist (Lesart, `rechtzeitig`). Ein Aufschub über die Frist hinaus ist nicht
modelliert. -/
def erlaubt (scheinVorliegt : Bool) (tod bestattung : Datum) : Bool :=
  scheinVorliegt && rechtzeitig tod bestattung

/-- Am 14. Tag nach dem Tod ist die Bestattung noch rechtzeitig, am 15. Tag nicht mehr (für jeden Tag `d`,
Lesart des Tages, siehe Kopf). -/
theorem rechtzeitig_plusTage (d : Datum) (n : Nat) :
    rechtzeitig d (Datum.plusTage d n) = decide (n ≤ 14) := by
  unfold rechtzeitig
  rw [Datum.toTag_plusTage]
  by_cases h : n ≤ 14
  · simp [h]
  · simp [h]

/-- Die Grenze am 14. Tag und am 15. Tag für ein konkretes Todesdatum (13. Dezember 2026). -/
example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 27⟩ = true := by decide

example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = false := by decide

/-- Die Bestattung am Todestag selbst ist rechtzeitig (für jeden Tag; ob sie tatsächlich vor dem Schein möglich ist, regelt
der Schein, nicht die Frist). -/
theorem todestag_rechtzeitig (d : Datum) : rechtzeitig d d = true := by
  unfold rechtzeitig
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiel zu `todestag_rechtzeitig`. -/
example : erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 13⟩ = true := by decide

/-- Ohne Totenbeschauschein ist die Bestattung nie zulässig, auch innerhalb der Frist (ausgewiesen: Entfaltung der Definition
`erlaubt`). -/
theorem ohne_schein_nie (tod bestattung : Datum) : erlaubt false tod bestattung = false := by
  simp [erlaubt]

/-- Wurde die Frist gewahrt und ist der Schein da, ist jede frühere Bestattung nach dem Tod ebenso zulässig: Liegt der Tag
`a` zwischen dem Todestag und dem Tag `b` einer zulässigen Bestattung, ist `a` zulässig (Monotonie der Tage vor der Frist). -/
theorem erlaubt_fruehere_bestattung (tod b a : Datum)
    (hb : erlaubt true tod b = true) (ha : tod.toTag ≤ a.toTag) (hab : a.toTag ≤ b.toTag) :
    erlaubt true tod a = true := by
  unfold erlaubt rechtzeitig at hb ⊢
  simp only [Bool.true_and, Bool.and_eq_true, decide_eq_true_eq] at hb ⊢
  omega

/-- Vor dem Todestag ist die Bestattung nie rechtzeitig (für alle Tage). -/
theorem vor_tod_nie (tod bestattung : Datum) (h : bestattung.toTag < tod.toTag) :
    rechtzeitig tod bestattung = false := by
  unfold rechtzeitig
  have h' : ¬ (tod.toTag ≤ bestattung.toTag) := by omega
  simp [h']

/-- Beispiel zu `vor_tod_nie`: der 12. Dezember 2026 liegt vor dem Tod am 13. Dezember. -/
example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 12⟩ = false := by decide

/-- Beispiel: Der Tod am 13. Dezember 2026, der Schein liegt vor, die Bestattung am 27. Dezember (14. Tag) ist
rechtzeitig; am 28. Dezember (15. Tag) nicht mehr. -/
example : erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 27⟩ = true ∧
    erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = false := by decide

end AustrianLawLean.StmkLBG.Fristen

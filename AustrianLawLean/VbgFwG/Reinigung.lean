import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Feuerpolizeiordnung: Reinigung der Feuerungsanlagen und Feuerwache (§§ 2 bis 6, 13, 29)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Feuerpolizeiordnung (Vorarlberg, Gesetzesnummer 20000264), Gesamtfassung abgerufen am 27. Dezember 2026.
Dokumente: § 2 `LVB40003630`, § 3 `LVB40003631`, § 4 `LVB40003632`, § 5 `LVB40003633`, § 6 `LVB40042743` (frühere Fassung
`LVB40003634`), § 13 `LVB40003603`, § 29 `LVB40003616`.

## Geltungsbeginn

§§ 2 bis 5, 13 und 29 sind in der Fassung vom 2. Jänner 2005 dieselben Dokumente; die Funktionen geben davor `none`
(frühere Stände nicht gelesen). § 6 wurde mit 1. Jänner 2023 geändert (LGBl. Nr. 43/2022, § 59 Abs 4): Vorher ging die
schriftliche Meldung an den Bürgermeister, seither an die Baubehörde.

**§ 2 Abs 2 Feuerpolizeiordnung (Auszug):** „Feuerungsanlagen für Heizöl „leicht“ und „extra leicht“ sind bei ganzjährigem
Betrieb mindestens alle sechs Monate, sonst mindestens einmal jährlich zu reinigen.“
**§ 2 Abs 3 Feuerpolizeiordnung (Auszug):** „Bei Verwendung von Heizöl „leicht“ und „extra leicht“ verdoppeln sich die
Reinigungsfristen.“
**§ 4 Abs 4 Feuerpolizeiordnung:** „Schliefbare Rauchfänge sollen nicht ausgebrannt werden.“
**§ 29 Abs 2 Feuerpolizeiordnung (Auszug):** „… binnen einer Woche nach dem Brande an die Bezirksverwaltungsbehörde zu
berichten.“

## Lesarten

* **§ 2 Abs 3:** ‚verdoppeln sich die Reinigungsfristen‘ heißt doppelt so lange Abstände (2, 4 und 6 Monate).
* **§ 2 Abs 3, Betriebsdauer:** Der Text nennt durchgehenden, zwölfstündigen und schwächeren Betrieb. Für mehr als zwölf,
  aber weniger als 24 Stunden gibt das Modell keine Frist an (`none`).
* **§ 2 Abs 2, ‚einmal jährlich‘:** als Höchstabstand von 12 Monaten gelesen, nicht als einmal je Kalenderjahr.
* **§ 3 Abs 4, ‚einmal im Jahr‘:** ebenso.
* **§ 4 Abs 2:** ‚soll‘ (keine nassen oder verschneiten Dächer) ist nicht als Verbot abgebildet, siehe unten.
* **§ 2 Abs 5:** Kürzere Fristen der Gemeinde gehen den gesetzlichen vor (kleinere Zahl gilt).
* **§ 29 Abs 2:** endet die Woche an einem Wochenende oder Feiertag, werden beide Enden gerechnet.
* **§ 4 Abs 4:** ‚sollen nicht‘ ist kein Verbot; das Modell gibt dort `offen`.
* **§ 4 Abs 1:** ein Gebot für den Fall, dass es nötig ist und der bauliche Zustand es gestattet. Gestattet der Zustand es
  nicht, liest das Modell das als `nein`; ist es nicht nötig, sagt der Text nichts (`offen`).

## Nicht modelliert

* § 2 Abs 1 Sätze 2 und 3 (Zweck; Entfernen der Rückstände an der Sohle mindestens einmal jährlich),
  § 3 Abs 2 (Verwahrung des Rußes), § 4 Abs 1 und 3 (Verständigungen), § 5 Abs 1 (Nachweis der fristgerechten Reinigung auf
  Verlangen), § 5 Abs 2 (Meldung nach dem Luftreinhaltegesetz).
* § 4 Abs 2 Halbsatz 2 (nasse oder verschneite Dächer: ‚soll‘).
* §§ 23 bis 28 (Brandplatz); die Übertretungen: `VbgFwG.Strafen`.
* Ob eine Verordnung nach § 2 Abs 4 längere Gasfristen festsetzt: Eingabe.

@nicht-modelliert 20000264/p2@LVB40003630/abs1: Grundpflicht zur regelmäßigen Reinigung, Zweck und jährliches Entfernen der Rückstände an der Sohle.
@nicht-modelliert 20000264/p2@LVB40003630/abs4: Verordnung über längere Gasfristen; ihr Inhalt ist Eingabe von `hoechstabstand`.
@nicht-modelliert 20000264/p3@LVB40003631/abs2: Verwahrung des Rußes, ohne Rechengröße.
@nicht-modelliert 20000264/p4@LVB40003632/abs1: Wann ein Rauchfang auszubrennen ist, ist die Eingabe `noetig`/`zustandGestattet` von `ausbrennenZulaessig`.
@nicht-modelliert 20000264/p4@LVB40003632/abs3: Verständigungen vor dem Ausbrennen.
@nicht-modelliert 20000264/p6@LVB40042743/abs1: Aufmerksamkeitspflicht des Rauchfangkehrers auf augenscheinliche grobe Mängel.
@nicht-modelliert 20000264/p13/abs2: Betriebsfeuerwache im Ermessen der Gemeinde.
@nicht-modelliert 20000264/p29/abs1: Ermittlungsauftrag an den Bürgermeister, ohne Frist.

## Rechtsprechung

Abfragen im RIS am 27. Dezember 2026 (Entscheidungstexte): ‚Feuerpolizeiordnung Vorarlberg‘ (VwGH 8, LVwG 6 Treffer) und
‚Feuerpolizeiordnung Rauchfangkehrer Vorarlberg‘ (ordentliche Gerichte 1 Treffer). Die Treffer der Verwaltungsgerichte zur
Vorarlberger Ordnung betreffen das Baurecht oder die Feuerbeschau (§§ 6 bis 9 in früheren Fassungen; auch § 6 Abs 1),
nicht die hier modellierte Meldung des § 6 Abs 2.

* OGH 21. 2. 2023, 7 Ob 204/22h (ECLI:AT:OGH0002:2023:0070OB00204.22H.0221.000), Feuerversicherung: die Reinigungspflicht
  nach § 2 Abs 1 ist eine Sicherheitsvorschrift im Sinn der Versicherungsbedingungen. Ob sie wirksam auf den Mieter
  übertragen werden kann, »muss im vorliegenden Fall nicht beantwortet werden« (7 Ob 204/22h). Das Modell sagt dazu nichts.
-/

-- Modultabelle: §§ 2 bis 6, 13, 29 Feuerpolizeiordnung Vorarlberg (Reinigungsfristen, Rauchfangkehrer, Ausbrennen, Feuerwache, Brandbericht) | `heizoel_verdoppelt`, `gemeinde_nie_laenger`, `dampfkessel_luecke`

namespace AustrianLawLean.VbgFwG.Reinigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Ab diesem Tag sind die Dokumente der §§ 2 bis 5, 13 und 29 gelesen. -/
def giltAb : Datum := ⟨2005, 1, 2⟩

/-- § 59 Abs 4: Änderung des § 6. -/
def neuAb6 : Datum := ⟨2023, 1, 1⟩

/-- Brennstoff nach der Einteilung des § 2. -/
inductive Brennstoff where
  /-- Feste und flüssige Brennstoffe außer Heizöl leicht und extra leicht. -/
  | fest
  /-- Heizöl „leicht“ und „extra leicht“. -/
  | heizoelLeicht
  /-- Gas. -/
  | gas
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Höchstabstand der Reinigungen (bei Gas: der Überprüfungen, gereinigt wird nur nötigenfalls) in Monaten bei Feuerungsanlagen (nicht Dampfkessel); `verordnung` ist die
längere Gasfrist einer Verordnung nach Abs 4, `gemeinde` eine kürzere nach Abs 5. `none`: der Text nennt keinen
Höchstabstand (nicht ganzjährig mit festem Brennstoff: je einmal in und außerhalb der Heizperiode).
@key 20000264/p2@LVB40003630/abs2
@key 20000264/p2@LVB40003630/abs5 -/
def hoechstabstand (tag : Datum) (b : Brennstoff) (ganzjaehrig : Bool) (verordnung gemeinde : Option Nat) : Option Nat :=
  if Datum.lt tag giltAb then none else
  let gesetz : Option Nat := match b with
    | .fest => if ganzjaehrig then some 3 else none
    | .heizoelLeicht => some (if ganzjaehrig then 6 else 12)
    | .gas => some (max 12 (verordnung.getD 12))
  match gemeinde, gesetz with
    | some g, some m => some (min g m)
    | some g, none => some g
    | none, m => m

/-- § 2 Abs 2 Satz 1 Fall 2: Bei festem (oder anderem flüssigem) Brennstoff ohne ganzjährigen Betrieb mindestens je eine
Reinigung während und außerhalb der Heizperiode.
@key 20000264/p2@LVB40003630/abs2/satz1 -/
def nichtGanzjaehrigGenuegt (tag : Datum) (waehrendHeizperiode ausserhalb : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (waehrendHeizperiode && ausserhalb)

/-- § 2 Abs 3: Reinigungsfrist für Feuerungsraum und Rauchzüge eines Dampfkessels (Monate) nach Betriebsstunden je Tag.
`gemeinde` ist eine kürzere Frist nach Abs 5. `none` außerhalb von 24, 12 und weniger als 12 Stunden ohne solche.
@key 20000264/p2@LVB40003630/abs3
@key 20000264/p2@LVB40003630/abs5 -/
def dampfkesselFrist (tag : Datum) (b : Brennstoff) (stunden : Nat) (gemeinde : Option Nat) : Option Nat :=
  if Datum.lt tag giltAb then none else
  let gesetz : Option Nat := match b with
    | .gas => some 12
    | _ =>
      let basis : Option Nat :=
        if stunden = 24 then some 1 else if stunden = 12 then some 2 else if stunden < 12 then some 3 else none
      basis.map (fun m => if b = .heizoelLeicht then 2 * m else m)
  match gemeinde, gesetz with
    | some g, some m => some (min g m)
    | some g, none => some g
    | none, m => m

/-- § 2 Abs 6: Nicht oder nur selten benützte Anlagen jedes Jahr prüfen; reinigen, soweit sie zeitweilig benützt werden.
`(prüfen, reinigen)`.
@key 20000264/p2@LVB40003630/abs6 -/
def seltenBenuetzt (tag : Datum) (zeitweiligBenuetzt : Bool) : Option (Bool × Bool) :=
  if Datum.lt tag giltAb then none else some (true, zeitweiligBenuetzt)

/-- Wer reinigt. -/
inductive Reiniger where
  /-- Der befugte und für das Gebiet zuständige Rauchfangkehrer (§ 3 Abs 1 Satz 1); beides ist vorausgesetzt. -/
  | rauchfangkehrer
  | andererGewerbetreibender
  | eigentuemerMitBewilligung
  | eigentuemerOhneBewilligung
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 3: Darf diese Person reinigen? Andere Gewerbetreibende nur Gasfeuerstätten im
Rahmen ihrer gewerberechtlichen Befugnis, nicht Fänge und Verbindungsstücke.
@key 20000264/p3@LVB40003631/abs1 -/
def darfReinigen (tag : Datum) (w : Reiniger) (gasfeuerstaette gewerberechtlichBefugt : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else
  some (match w with
    | .rauchfangkehrer => true
    | .andererGewerbetreibender => gasfeuerstaette && gewerberechtlichBefugt
    | .eigentuemerMitBewilligung => true
    | .eigentuemerOhneBewilligung => false)

/-- § 3 Abs 3 und 4: Bewilligung zum Selberreinigen nur für einzeln und vom Verkehr weit ab liegende Gebäude, und nicht ohne
Gewähr für zuverlässige Reinigung.
@key 20000264/p3@LVB40003631/abs3
@key 20000264/p3@LVB40003631/abs4 -/
def selbstreinigungBewilligbar (tag : Datum) (abgelegen : Bool) (zuverlaessig : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (Wertung.und (Wertung.ofBool abgelegen) zuverlaessig)

/-- § 3 Abs 4: Auflage jeder Bewilligung: mindestens einmal im Jahr Überprüfung durch den zuständigen Rauchfangkehrer;
`monate` seit der letzten.
@key 20000264/p3@LVB40003631/abs4 -/
def selbstreinigungAuflageErfuellt (tag : Datum) (monate : Nat) : Option Bool :=
  if Datum.lt tag giltAb then none else some (decide (monate ≤ 12))

/-- § 4 Abs 1, 2 und 4: Ausbrennen. Bei Wind oder anhaltender Trockenheit verboten; bei einem Zustand, der es nicht gestattet,
`nein` (Lesart); ohne Nötigkeit und für schliefbare Rauchfänge („sollen nicht“) `offen`.
@key 20000264/p4@LVB40003632/abs2
@key 20000264/p4@LVB40003632/abs4 -/
def ausbrennenZulaessig (tag : Datum) (noetig zustandGestattet wind anhaltendTrocken schliefbar : Bool) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (if !zustandGestattet || wind || anhaltendTrocken then .nein
    else if !noetig || schliefbar then .offen else .ja)

/-- Wohin der Rauchfangkehrer schriftlich meldet. -/
inductive Meldestelle where
  | buergermeister
  | baubehoerde
  /-- Keine schriftliche Meldung nach § 6 Abs 2. -/
  | keine
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Wahrgenommene Mängel mündlich zur sofortigen Behebung; soweit nicht sofort behebbar, schriftlich an die
Behörde. `none`: Stand vor dem 2. Jänner 2005 (nicht modelliert).
@key 20000264/p6@LVB40042743/abs2 -/
def schriftlicheMeldungAn (tag : Datum) (mangel sofortBehoben : Bool) : Option Meldestelle :=
  if Datum.lt tag giltAb then none
  else if !mangel || sofortBehoben then some .keine
  else some (if Datum.lt tag neuAb6 then .buergermeister else .baubehoerde)

/-- § 13 Abs 1: Die Gemeinde hat eine Ortsfeuerwache anzuordnen bei Gefahr von Brandlegungen oder wenn anhaltende
Trockenheit oder starker Wind die Brandgefahr vergrößern.
@key 20000264/p13/abs1 -/
def ortsfeuerwacheAnzuordnen (tag : Datum) (brandlegungsgefahr : Wertung) (anhaltendTrocken starkerWind : Bool) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.oder brandlegungsgefahr (Wertung.ofBool (anhaltendTrocken || starkerWind)))

/-- § 13 Abs 3: Wache der Ortsfeuerwehr bei öffentlichen Veranstaltungen mit erhöhter Gefahr in geschlossenen Räumen.
@key 20000264/p13/abs3 -/
def veranstaltungswache (tag : Datum) (oeffentlich geschlossenerRaum : Bool) (erhoehteGefahr : Wertung) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.und (Wertung.ofBool (oeffentlich && geschlossenerRaum)) erhoehteGefahr)

/-- § 29 Abs 2: Bericht des Bürgermeisters binnen einer Woche nach dem Brand. Fällt das Ende auf einen Samstag, Sonntag oder
Feiertag, ist offen, ob sich die Frist verlängert (der Text ordnet keine Verfahrensregel an).
@key 20000264/p29/abs2 -/
def brandberichtRechtzeitig (brand bericht : Datum) : Option Wertung :=
  if Datum.lt brand giltAb then none else
  some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage brand 7) bericht)

/-! ## Sätze -/

/-- Bei Heizöl „leicht“ verdoppelt sich die Dampfkesselfrist gegenüber festen Brennstoffen. -/
theorem heizoel_verdoppelt (s : Nat) :
    dampfkesselFrist ⟨2026, 1, 1⟩ .heizoelLeicht s none =
      (dampfkesselFrist ⟨2026, 1, 1⟩ .fest s none).map (fun m => 2 * m) := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide
  simp only [dampfkesselFrist, hd]
  by_cases a : s = 24
  · simp [a]
  · by_cases b : s = 12
    · simp [b]
    · by_cases c : s < 12 <;> simp [a, b, c]

/-- Zwischen zwölf und 24 Stunden Betrieb nennt der Text keine Frist. -/
theorem dampfkessel_luecke (s : Nat) (h : 12 < s) (h' : s < 24) :
    dampfkesselFrist ⟨2026, 1, 1⟩ .fest s none = none := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide
  have a : s ≠ 24 := by omega
  have b : s ≠ 12 := by omega
  have c : ¬ s < 12 := by omega
  simp [dampfkesselFrist, hd, a, b, c]

/-- Eine Festsetzung der Gemeinde verlängert die gesetzliche Höchstfrist nie. -/
theorem gemeinde_nie_laenger (b : Brennstoff) (g : Bool) (v : Option Nat) (k m : Nat)
    (h : hoechstabstand ⟨2026, 1, 1⟩ b g v none = some m) :
    ∃ n, hoechstabstand ⟨2026, 1, 1⟩ b g v (some k) = some n ∧ n ≤ m := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide
  cases b <;> cases g <;> simp [hoechstabstand, hd] at h ⊢ <;> omega

/-! ## Beispiele -/

example : hoechstabstand ⟨2026, 1, 1⟩ .fest true none none = some 3 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .fest false none none = none := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .heizoelLeicht true none none = some 6 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .heizoelLeicht false none none = some 12 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .gas false none none = some 12 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .gas true (some 24) none = some 24 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .gas true (some 6) none = some 12 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .gas true (some 24) (some 6) = some 6 := by decide +kernel
example : hoechstabstand ⟨2026, 1, 1⟩ .fest false none (some 2) = some 2 := by decide +kernel
example : hoechstabstand ⟨2004, 1, 1⟩ .gas true none none = none := by decide +kernel
example : ∃ n, hoechstabstand ⟨2026, 1, 1⟩ .fest true none (some 2) = some n ∧ n ≤ 3 :=
  gemeinde_nie_laenger _ _ _ _ _ (by decide +kernel)
example : nichtGanzjaehrigGenuegt ⟨2026, 1, 1⟩ true false = some false := by decide +kernel
example : nichtGanzjaehrigGenuegt ⟨2026, 1, 1⟩ false true = some false := by decide +kernel
example : nichtGanzjaehrigGenuegt ⟨2026, 1, 1⟩ true true = some true := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .fest 24 none = some 1 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .fest 12 none = some 2 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .fest 8 none = some 3 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .heizoelLeicht 24 none = some 2 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .gas 24 none = some 12 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .heizoelLeicht 8 none =
    (dampfkesselFrist ⟨2026, 1, 1⟩ .fest 8 none).map (fun m => 2 * m) :=
  heizoel_verdoppelt 8
example : dampfkesselFrist ⟨2026, 1, 1⟩ .fest 8 (some 1) = some 1 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .fest 16 (some 2) = some 2 := by decide +kernel
example : dampfkesselFrist ⟨2026, 1, 1⟩ .fest 16 none = none := dampfkessel_luecke _ (by decide) (by decide)
example : seltenBenuetzt ⟨2026, 1, 1⟩ false = some (true, false) := by decide +kernel
example : darfReinigen ⟨2026, 1, 1⟩ .andererGewerbetreibender false true = some false := by decide +kernel
example : darfReinigen ⟨2026, 1, 1⟩ .andererGewerbetreibender true true = some true := by decide +kernel
example : darfReinigen ⟨2026, 1, 1⟩ .rauchfangkehrer false false = some true := by decide +kernel
example : darfReinigen ⟨2026, 1, 1⟩ .eigentuemerMitBewilligung false false = some true := by decide +kernel
example : darfReinigen ⟨2026, 1, 1⟩ .eigentuemerOhneBewilligung true true = some false := by decide +kernel
example : selbstreinigungBewilligbar ⟨2026, 1, 1⟩ true .ja = some .ja := by decide +kernel
example : selbstreinigungBewilligbar ⟨2026, 1, 1⟩ false .ja = some .nein := by decide +kernel
example : selbstreinigungBewilligbar ⟨2026, 1, 1⟩ true .nein = some .nein := by decide +kernel
example : selbstreinigungAuflageErfuellt ⟨2026, 1, 1⟩ 12 = some true := by decide +kernel
example : selbstreinigungAuflageErfuellt ⟨2026, 1, 1⟩ 13 = some false := by decide +kernel
example : ausbrennenZulaessig ⟨2026, 1, 1⟩ true true false false false = some .ja := by decide +kernel
example : ausbrennenZulaessig ⟨2026, 1, 1⟩ true true true false false = some .nein := by decide +kernel
example : ausbrennenZulaessig ⟨2026, 1, 1⟩ true true false true false = some .nein := by decide +kernel
example : ausbrennenZulaessig ⟨2026, 1, 1⟩ true false false false false = some .nein := by decide +kernel
example : ausbrennenZulaessig ⟨2026, 1, 1⟩ false true false false false = some .offen := by decide +kernel
example : ausbrennenZulaessig ⟨2026, 1, 1⟩ true true false false true = some .offen := by decide +kernel
example : schriftlicheMeldungAn ⟨2022, 12, 31⟩ true false = some .buergermeister := by decide +kernel
example : schriftlicheMeldungAn ⟨2023, 1, 1⟩ true false = some .baubehoerde := by decide +kernel
example : schriftlicheMeldungAn ⟨2026, 1, 1⟩ true true = some .keine := by decide +kernel
example : schriftlicheMeldungAn ⟨2026, 1, 1⟩ false false = some .keine := by decide +kernel
example : schriftlicheMeldungAn ⟨2004, 1, 1⟩ true false = none := by decide +kernel
example : ortsfeuerwacheAnzuordnen ⟨2026, 1, 1⟩ .nein false true = some .ja := by decide +kernel
example : ortsfeuerwacheAnzuordnen ⟨2026, 1, 1⟩ .nein true false = some .ja := by decide +kernel
example : ortsfeuerwacheAnzuordnen ⟨2026, 1, 1⟩ .offen false false = some .offen := by decide +kernel
example : veranstaltungswache ⟨2026, 1, 1⟩ true true .ja = some .ja := by decide +kernel
example : veranstaltungswache ⟨2026, 1, 1⟩ true false .ja = some .nein := by decide +kernel
example : veranstaltungswache ⟨2026, 1, 1⟩ false true .ja = some .nein := by decide +kernel
example : brandberichtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja := by decide +kernel
example : brandberichtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel
-- Brand am 7. März 2026 (Samstag): die Woche endet am Samstag, 14. März.
example : brandberichtRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 16⟩ = some .offen := by decide +kernel
example : brandberichtRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
example : brandberichtRechtzeitig ⟨2026, 3, 8⟩ ⟨2026, 3, 16⟩ = some .offen := by decide +kernel
example : brandberichtRechtzeitig ⟨2026, 3, 8⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
-- Brand am 18. Dezember 2026: die Woche endet am Christtag, dahinter Stefanitag und Sonntag.
example : brandberichtRechtzeitig ⟨2026, 12, 18⟩ ⟨2026, 12, 28⟩ = some .offen := by decide +kernel
example : brandberichtRechtzeitig ⟨2026, 12, 18⟩ ⟨2026, 12, 29⟩ = some .nein := by decide +kernel

end AustrianLawLean.VbgFwG.Reinigung

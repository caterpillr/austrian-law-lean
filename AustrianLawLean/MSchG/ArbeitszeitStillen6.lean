import AustrianLawLean.Grundlagen.Wertung

/-!
# Mutterschutzgesetz 1979: Nacht, Sonntag, Überstunden, Ruheraum, Stillzeit (§§ 6 bis 9)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 6 (`NOR40196034`), § 7 (`NOR40196035`) (je in Kraft seit 1. 8. 2017), § 8 (`NOR12099214`), § 8a (`NOR12110930`),
§ 9 (`NOR12110931`). Allgemeines Arbeitszeit- und Arbeitsruherecht (AZG, ARG) ist nicht Gegenstand dieses Moduls.

Zitate:
* **§ 6 Abs 1 MSchG:** „Werdende und stillende Mütter dürfen - abgesehen von den durch die Abs. 2 und 3 zugelassenen Ausnahmen - von zwanzig bis sechs Uhr nicht beschäftigt werden.“
* **§ 6 Abs 2 MSchG:** „Werdende und stillende Mütter, die im Verkehrswesen, bei Musikaufführungen, Theatervorstellungen, öffentlichen Schaustellungen, Darbietungen, Lustbarkeiten, Filmaufnahmen und in Lichtspieltheatern oder als Krankenpflegepersonal in Kranken-, Heil-, Pflege- oder Wohlfahrtsanstalten oder in mehrschichtigen Betrieben beschäftigt sind, dürfen bis zweiundzwanzig Uhr, Dienstnehmerinnen im Sinne des § 1 Abs. 1 und 2 des Theaterarbeitsgesetzes (TAG), BGBl. I Nr. 100/2010, bis vierundzwanzig Uhr beschäftigt werden, sofern im Anschluß an die Nachtarbeit eine ununterbrochene Ruhezeit von mindestens elf Stunden gewährt wird.“
* **§ 6 Abs 3 MSchG:** „Auf Antrag des Dienstgebers kann das Arbeitsinspektorat im Einzelfall die Beschäftigung werdender und stillender Mütter im Gastgewerbe bis zweiundzwanzig Uhr, bei Musikaufführungen, Theatervorstellungen, öffentlichen Schaustellungen, Darbietungen, Lustbarkeiten und in Lichtspieltheatern bis dreiundzwanzig Uhr, soweit nicht nach Abs. 2 eine längere Beschäftigung zulässig ist, bewilligen, wenn dies aus betrieblichen Gründen notwendig ist und es der Gesundheitszustand der Dienstnehmerin erlaubt. Diese Bewilligung darf nur erteilt werden, wenn der Dienstnehmerin im Anschluß an die Nachtarbeit eine ununterbrochene Ruhezeit von mindestens elf Stunden gesichert ist.“
* **§ 6 Abs 4 MSchG:** „Die Ausnahmen der Abs. 2 und 3 gelten nur insoweit, als Nachtarbeit für Dienstnehmerinnen nicht auf Grund anderer Vorschriften verboten ist.“
* **§ 7 Abs 1 MSchG:** „Werdende und stillende Mütter dürfen - abgesehen von den durch die Abs. 2 und 3 zugelassenen Ausnahmen - an Sonn- und gesetzlichen Feiertagen nicht beschäftigt werden.“
* **§ 7 Abs 2 MSchG:** „Das Verbot nach Abs. 1 gilt nicht 1. für die Beschäftigung bei Musikaufführungen, Theatervorstellungen, öffentlichen Schaustellungen, Darbietungen, Lustbarkeiten, Filmaufnahmen, im Gastgewerbe und in Betrieben, in denen ununterbrochen mit Schichtwechsel gearbeitet wird, im Rahmen der sonst zulässigen Sonn- und Feiertagsarbeit; 2. für die Beschäftigung in Betrieben, für die Sonn- und Feiertagsarbeit zugelassen ist, wenn die wöchentliche Ruhezeit für die gesamte Belegschaft auf einen bestimmten Werktag fällt; 3. für die Beschäftigung in Betrieben, für die Sonn- und Feiertagsarbeit zugelassen ist, wenn im Betrieb insgesamt nicht mehr als fünf Dienstnehmer regelmäßig beschäftigt sind und außer der werdenden oder stillenden Mutter nur noch ein Dienstnehmer beschäftigt ist, der eine gleichartige Beschäftigung ausüben kann; 4. für die Beschäftigung von Dienstnehmerinnen, die vor der Meldung der Schwangerschaft ausschließlich an Samstagen, Sonntagen oder Feiertagen beschäftigt wurden, im bisherigen Ausmaß.“
* **§ 7 Abs 3 bis 5 MSchG:** „Auf Antrag des Dienstgebers kann das Arbeitsinspektorat im Einzelfall weitere Ausnahmen bewilligen, wenn dies aus betrieblichen Gründen unerläßlich ist.“ „Die Dienstnehmerin hat in der auf die Sonntagsarbeit folgenden Kalenderwoche Anspruch auf eine ununterbrochene Ruhezeit von mindestens 36 Stunden (Wochenruhe), in der auf die Feiertagsarbeit folgenden Woche Anspruch auf eine ununterbrochene Ruhezeit von mindestens 24 Stunden im Anschluß an eine Nachtruhe. Die Ruhezeit hat einen ganzen Wochentag einzuschließen. Während dieser Ruhezeit darf die Dienstnehmerin nicht beschäftigt werden.“ „Die Ausnahmen der Abs. 2 und 3 gelten nur, soweit Sonn- und Feiertagsarbeit für Dienstnehmerinnen nicht auf Grund anderer Vorschriften verboten ist.“
* **§ 8 MSchG:** „Werdende und stillende Mütter dürfen über die gesetzlich oder in einem Kollektivvertrag festgesetzte tägliche Normalarbeitszeit hinaus nicht beschäftigt werden. Keinesfalls darf die tägliche Arbeitszeit neun Stunden, die wöchentliche Arbeitszeit 40 Stunden übersteigen.“
* **§ 8a MSchG:** „Werdenden und stillenden Müttern, die in Arbeitsstätten sowie auf Baustellen beschäftigt sind, ist es zu ermöglichen, sich unter geeigneten Bedingungen hinzulegen und auszuruhen.“
* **§ 9 Abs 1 und 2 MSchG:** „Stillenden Müttern ist auf Verlangen die zum Stillen ihrer Kinder erforderliche Zeit freizugeben. Diese Freizeit hat an Tagen, an denen die Dienstnehmerin mehr als viereinhalb Stunden arbeitet, fünfundvierzig Minuten zu betragen; bei einer Arbeitszeit von acht oder mehr Stunden ist auf Verlangen zweimal eine Stillzeit von je fünfundvierzig Minuten oder, wenn in der Nähe der Arbeitsstätte keine Stillgelegenheit vorhanden ist, einmal eine Stillzeit von neunzig Minuten zu gewähren.“ „Durch die Gewährung der Stillzeit darf kein Verdienstausfall eintreten. Die Stillzeit darf von stillenden Müttern nicht vor- oder nachgearbeitet und nicht auf die in anderen gesetzlichen Vorschriften oder kollektivvertraglichen Bestimmungen vorgesehenen Ruhepausen angerechnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim Gericht `Justiz` in den Rechtssätzen: `"MSchG 1979 §6"`, `§7`, `§8`, `§8a`, `§9`
(je 0 Treffer); `"MuttSchG §6"` und `"MuttSchG §8"` (je 1 Treffer), `§7`, `§8a`, `§9` (je 0 Treffer). Die
Entscheidungstexte sind nicht durchsucht; `VfGH` ist zu diesen Paragraphen nicht abgefragt, beim `VwGH`
sind sie nicht eigens gesucht. Zum Verbot von Journaldiensten nach § 8 und zum Entgelt dabei siehe VwGH 2009/12/0187
in `MSchG.BefristungEntgelt10`.

* **OGH RS0016838** (4Ob92/70, ECLI:AT:OGH0002:1970:RS0016838, älterer Gesetzesstand): »Ein gesetzliches Verbot, die bedungenen Dienste während der im Mutterschutzgesetz vorgesehenen Zeiträume zu erbringen, macht den Dienstvertrag keineswegs nichtig (so auch schon SZ 41/144).«
* RS0130178 (zu `"MuttSchG §8"`) betrifft die Elternteilzeit und ist nicht herangezogen.

## Spannungen

**Wortlautfragen:**

* § 7 Abs 4 Satz 2 verlangt, dass die Ruhezeit einen ganzen Wochentag einschließt. Ob das auch für die 24-stündige Ruhe
  nach Feiertagsarbeit gilt, die ‚im Anschluß an eine Nachtruhe‘ liegen soll, sagt der Wortlaut nicht ausdrücklich; fehlt der
  ganze Wochentag, gibt das Modell ‚offen‘ aus.
* § 9 Abs 1 nennt ‚mehr als viereinhalb Stunden‘; für genau viereinhalb Stunden und weniger nennt er keine Minutenzahl,
  es bleibt bei der erforderlichen Zeit.

## Befunde

* **Nacht (`mschg_nacht_grenzen`):** Grundsätzlich Schluss um 20 Uhr; im Gastgewerbe auch mit Bewilligung nicht nach 22 Uhr.
* **Sonntag (`mschg_sonntag_kleinbetrieb`):** Die Ausnahme für Kleinbetriebe braucht beides: höchstens fünf Dienstnehmer und
  außer ihr nur noch einen, der die Arbeit machen kann.
* **Überstunden (`mschg_mehrarbeit_grenzen`):** Nicht über die Normalarbeitszeit, nie über neun Stunden am Tag und 40 in der
  Woche.
* **Stillzeit (`mschg_stillzeit_grenzen`):** Mehr als viereinhalb Stunden Arbeit: 45 Minuten; ab acht Stunden zweimal 45 oder
  einmal 90.

## Nicht modelliert

@nicht-modelliert p9/abs3: Die Verwaltungsbehörde kann die Verteilung der Stillzeiten auftragen (Ermessen).
@nicht-modelliert p9/abs4: Die Verwaltungsbehörde kann Stillräume vorschreiben (Ermessen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 9 MSchG 1979, OGH RS0016838 | `mschg_nacht_grenzen`, `mschg_sonntag_kleinbetrieb`, `mschg_ruhe_nach_sonntag`, `mschg_mehrarbeit_grenzen`, `mschg_stillzeit_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.ArbeitszeitStillen6

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Nachtarbeit (§ 6) -/

/-- Branche für die Ausnahmen nach § 6 Abs 2 und 3. -/
inductive Branche where
  /-- Verkehrswesen, Krankenpflege in Anstalten, mehrschichtige Betriebe, Filmaufnahmen (Abs 2). -/
  | verkehrPflegeSchichtFilm
  /-- Musik, Theater, Schaustellung, Darbietung, Lustbarkeit, Lichtspieltheater (Abs 2 und 3). -/
  | buehneKino
  /-- Dienstnehmerinnen nach dem Theaterarbeitsgesetz (Abs 2, 24 Uhr). -/
  | theaterArbeitsgesetz
  /-- Gastgewerbe (nur mit Bewilligung, Abs 3). -/
  | gastgewerbe
  /-- Jede andere Branche. -/
  | andere
  deriving DecidableEq, Repr

/-- § 6: Bis zu welcher Stunde darf an diesem Tag beschäftigt werden? `ruhe`: danach elf Stunden ununterbrochene Ruhe
    gewährt; `bewilligt`: das Arbeitsinspektorat hat im Einzelfall bewilligt (die Voraussetzungen des Abs 3 prüft dessen
    Verfahren; ohne Bewilligung `false`); `sonstVerboten`: andere Vorschriften verbieten die Nachtarbeit (Abs 4).
    @key p6/abs1, p6/abs2, p6/abs3, p6/abs4 -/
def schlussStunde (b : Branche) (ruhe bewilligt sonstVerboten : Bool) : Nat :=
  if !ruhe || sonstVerboten then 20
  else match b with
    | .verkehrPflegeSchichtFilm => 22
    | .buehneKino => if bewilligt then 23 else 22
    | .theaterArbeitsgesetz => 24
    | .gastgewerbe => if bewilligt then 22 else 20
    | .andere => 20

/-- § 6 Abs 1: Ist ein Einsatz von `beginn` (Minuten ab Mitternacht) über `dauer` Minuten erlaubt? Beginn ab 6 Uhr, Ende
    spätestens zur Schlussstunde. Ein Beginn außerhalb eines Tages oder eine Dauer von null ist keine Arbeitszeit
    (`none`).
    @key p6/abs1 -/
def einsatzErlaubt (schluss beginn dauer : Nat) : Option Bool :=
  if 1440 ≤ beginn || dauer == 0 then none
  else some (decide (360 ≤ beginn) && decide (beginn + dauer ≤ schluss * 60))

theorem mschg_nacht_grenzen :
    schlussStunde .andere true true false = 20 ∧ schlussStunde .gastgewerbe true false false = 20 ∧
    schlussStunde .gastgewerbe true true false = 22 ∧ schlussStunde .buehneKino true false false = 22 ∧
    schlussStunde .buehneKino true true false = 23 ∧ schlussStunde .theaterArbeitsgesetz true false false = 24 ∧
    schlussStunde .verkehrPflegeSchichtFilm true true false = 22 ∧ schlussStunde .gastgewerbe false true false = 20 ∧
    schlussStunde .buehneKino true true true = 20 ∧ einsatzErlaubt 22 960 360 = some true ∧
    einsatzErlaubt 22 960 361 = some false ∧ einsatzErlaubt 20 359 60 = some false ∧ einsatzErlaubt 20 360 60 = some true ∧
    einsatzErlaubt 24 1320 120 = some true ∧ einsatzErlaubt 22 1320 480 = some false ∧ einsatzErlaubt 22 1440 60 = none ∧
    einsatzErlaubt 22 600 0 = none := by decide

/-! ## Sonn- und Feiertage (§ 7) -/

/-- Welche Ausnahme ergibt die Lage? -/
structure Betrieb where
  /-- Z 1: Musik, Theater, Schaustellung, Darbietung, Lustbarkeit, Film, Gastgewerbe oder Betrieb mit ununterbrochenem
      Schichtwechsel, und die Arbeit liegt im Rahmen der sonst zulässigen Sonntagsarbeit. -/
  brancheZ1 : Bool
  /-- Für den Betrieb ist Sonn- und Feiertagsarbeit zugelassen (Z 2 und 3). -/
  sonntagsarbeitZugelassen : Bool
  /-- Z 2: die wöchentliche Ruhezeit der ganzen Belegschaft fällt auf einen bestimmten Werktag. -/
  ruhetagFuerAlle : Bool
  /-- Z 3: regelmäßig beschäftigte Dienstnehmer im Betrieb insgesamt. -/
  dienstnehmer : Nat
  /-- Z 3: außer ihr beschäftigte Dienstnehmer mit gleichartiger Beschäftigung. -/
  gleichartigeAndere : Nat
  /-- Z 4: vor der Meldung ausschließlich an Samstagen, Sonn- oder Feiertagen beschäftigt, und nur im bisherigen Ausmaß. -/
  nurWochenendeBisher : Bool
  /-- Abs 3: das Arbeitsinspektorat hat eine weitere Ausnahme bewilligt. -/
  bewilligt : Bool
  /-- Abs 5: andere Vorschriften verbieten die Sonn- und Feiertagsarbeit. -/
  sonstVerboten : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 1 bis 3 und 5: Darf an einem Sonn- oder Feiertag beschäftigt werden? `none`: unmögliche Zahlen (die anderen
    mit gleichartiger Beschäftigung sind weniger als alle Dienstnehmer, zu denen sie selbst zählt).
    @key p7/abs1, p7/abs2, p7/abs3, p7/abs5 -/
def sonntagErlaubt (b : Betrieb) : Option Bool :=
  if b.dienstnehmer ≤ b.gleichartigeAndere then none
  else some (!b.sonstVerboten &&
    (b.brancheZ1 || (b.sonntagsarbeitZugelassen && b.ruhetagFuerAlle) ||
      (b.sonntagsarbeitZugelassen && decide (b.dienstnehmer ≤ 5) && b.gleichartigeAndere == 1) ||
      b.nurWochenendeBisher || b.bewilligt))

/-- Betrieb ohne jede Ausnahme. -/
def ohneAusnahme : Betrieb := ⟨false, false, false, 10, 0, false, false, false⟩

theorem mschg_sonntag_kleinbetrieb :
    sonntagErlaubt ohneAusnahme = some false ∧
    sonntagErlaubt { ohneAusnahme with brancheZ1 := true } = some true ∧
    sonntagErlaubt { ohneAusnahme with sonntagsarbeitZugelassen := true, ruhetagFuerAlle := true } = some true ∧
    sonntagErlaubt { ohneAusnahme with ruhetagFuerAlle := true } = some false ∧
    sonntagErlaubt { ohneAusnahme with sonntagsarbeitZugelassen := true, dienstnehmer := 5, gleichartigeAndere := 1 } = some true ∧
    sonntagErlaubt { ohneAusnahme with sonntagsarbeitZugelassen := true, dienstnehmer := 6, gleichartigeAndere := 1 } = some false ∧
    sonntagErlaubt { ohneAusnahme with sonntagsarbeitZugelassen := true, dienstnehmer := 5, gleichartigeAndere := 2 } = some false ∧
    sonntagErlaubt { ohneAusnahme with sonntagsarbeitZugelassen := true, dienstnehmer := 5, gleichartigeAndere := 0 } = some false ∧
    sonntagErlaubt { ohneAusnahme with nurWochenendeBisher := true } = some true ∧
    sonntagErlaubt { ohneAusnahme with bewilligt := true } = some true ∧
    sonntagErlaubt { ohneAusnahme with brancheZ1 := true, sonstVerboten := true } = some false ∧
    sonntagErlaubt { ohneAusnahme with dienstnehmer := 3, gleichartigeAndere := 3 } = none ∧
    sonntagErlaubt { ohneAusnahme with dienstnehmer := 3, gleichartigeAndere := 2 } = some false := by decide

/-- § 7 Abs 4: Genügt die Ruhezeit in der folgenden Woche? Nach Sonntagsarbeit 36 Stunden mit einem ganzen Wochentag, nach
    Feiertagsarbeit 24 Stunden im Anschluss an eine Nachtruhe (fehlt dort der ganze Wochentag, ist es `offen`).
    @key p7/abs4/satz1, p7/abs4/satz2 -/
def ruheGenuegt (sonntag : Bool) (stunden : Nat) (ganzerWochentag nachNachtruhe : Bool) : Wertung :=
  if sonntag then Wertung.ofBool (decide (36 ≤ stunden) && ganzerWochentag)
  else if !(decide (24 ≤ stunden) && nachNachtruhe) then .nein
  else if ganzerWochentag then .ja else .offen

theorem mschg_ruhe_nach_sonntag :
    ruheGenuegt true 36 true false = .ja ∧ ruheGenuegt true 35 true true = .nein ∧ ruheGenuegt true 48 false true = .nein ∧
    ruheGenuegt false 24 true true = .ja ∧ ruheGenuegt false 23 true true = .nein ∧ ruheGenuegt false 36 true false = .nein ∧
    ruheGenuegt false 24 false true = .offen := by decide

/-- § 7 Abs 4 Satz 3: Während dieser Ruhezeit darf nicht beschäftigt werden.
    @key p7/abs4/satz3 -/
def waehrendRuheVerboten (inRuhezeit : Bool) : Option Bool := if inRuhezeit then some true else none

/-! ## Mehrarbeit (§ 8) -/

/-- § 8: Ist die Arbeitszeit zulässig? Minuten an diesem Tag und in der Woche, `normalTag`: die gesetzlich oder im
    Kollektivvertrag festgesetzte tägliche Normalarbeitszeit. Unmöglich (`none`), wenn der Tag mehr Minuten hat als die
    Woche.
    @key p8/t1 -/
def arbeitszeitErlaubt (tag woche normalTag : Nat) : Option Bool :=
  if woche < tag then none
  else some (decide (tag ≤ normalTag) && decide (tag ≤ 540) && decide (woche ≤ 2400))

theorem mschg_mehrarbeit_grenzen :
    arbeitszeitErlaubt 480 2400 480 = some true ∧ arbeitszeitErlaubt 481 2400 480 = some false ∧
    arbeitszeitErlaubt 540 2400 600 = some true ∧ arbeitszeitErlaubt 541 2400 600 = some false ∧
    arbeitszeitErlaubt 480 2401 480 = some false ∧ arbeitszeitErlaubt 480 400 480 = none := by decide

/-! ## Ausruhen (§ 8a) und Stillzeit (§ 9) -/

/-- § 8a: Muss das Hinlegen und Ausruhen ermöglicht werden? Für Arbeitsstätten und Baustellen; für andere Einsatzorte sagt
    die Bestimmung nichts.
    @key p8a/t1 -/
def ausruhenErmoeglichen (inArbeitsstaette aufBaustelle : Bool) : Option Bool :=
  if inArbeitsstaette || aufBaustelle then some true else none

theorem mschg_ausruhen :
    ausruhenErmoeglichen true false = some true ∧ ausruhenErmoeglichen false true = some true ∧
    ausruhenErmoeglichen false false = none ∧ waehrendRuheVerboten true = some true ∧ waehrendRuheVerboten false = none := by
  decide

/-- Die freizugebende Stillzeit. -/
inductive Stillzeit where
  /-- Nur die erforderliche Zeit; das Gesetz nennt keine Minutenzahl. -/
  | erforderlich
  /-- 45 Minuten. -/
  | einmal45
  /-- Zweimal 45 Minuten. -/
  | zweimal45
  /-- Einmal 90 Minuten (keine Stillgelegenheit in der Nähe). -/
  | einmal90
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Stillzeit an einem Tag mit `minuten` Arbeit; `stillgelegenheit`: in der Nähe gibt es eine; `none` ohne
    Verlangen. Die zwei Stillzeiten ab acht Stunden stehen ebenfalls unter dem Verlangen.
    @key p9/abs1 -/
def stillzeit (verlangt : Bool) (minuten : Nat) (stillgelegenheit : Bool) : Option Stillzeit :=
  if !verlangt then none
  else if 480 ≤ minuten then some (if stillgelegenheit then .zweimal45 else .einmal90)
  else if 270 < minuten then some .einmal45
  else some .erforderlich

theorem mschg_stillzeit_grenzen :
    stillzeit true 270 true = some .erforderlich ∧ stillzeit true 271 true = some .einmal45 ∧
    stillzeit true 479 false = some .einmal45 ∧ stillzeit true 480 true = some .zweimal45 ∧
    stillzeit true 480 false = some .einmal90 ∧ stillzeit false 480 true = none := by decide

/-- § 9 Abs 2: Ist die Behandlung der Stillzeit zulässig? Kein Verdienstausfall, nicht vor- oder nacharbeiten, nicht auf
    Ruhepausen anrechnen.
    @key p9/abs2 -/
def stillzeitBehandlungZulaessig (verdienstAusfall nacharbeit aufPausenAngerechnet : Bool) : Bool :=
  !verdienstAusfall && !nacharbeit && !aufPausenAngerechnet

theorem mschg_stillzeit_ohne_nachteil :
    stillzeitBehandlungZulaessig false false false = true ∧ stillzeitBehandlungZulaessig true false false = false ∧
    stillzeitBehandlungZulaessig false true false = false ∧ stillzeitBehandlungZulaessig false false true = false := by decide

/-- Ränder der Eingaben: ein Beginn um 23.59 Uhr ist möglich; ein Tag so lang wie die Woche auch; das Beispiel
    `ohneAusnahme` ist ein Betrieb mit zehn Beschäftigten. -/
theorem mschg_eingabe_raender :
    (einsatzErlaubt 20 1439 1).isSome = true ∧ einsatzErlaubt 20 1440 1 = none ∧
    arbeitszeitErlaubt 480 480 480 = some true ∧
    ohneAusnahme.dienstnehmer = 10 ∧ ohneAusnahme.gleichartigeAndere = 0 := by decide

end AustrianLawLean.MSchG.ArbeitszeitStillen6

import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ Parteienfinanzierungsgesetz 2012: Förderung der politischen Parteien

Keine Rechtsauskunft. Siehe README.

Fassung: § 2 (`LNO40000064`), § 3 (`LNO40000065`), § 4 (`LNO40000066`); Gesetzesnummer 20000010; geltende Fassung am 30. Dezember 2026.
Dazu die authentische Interpretation des Gesetzes, § 1 (`LNO40000073`, seit 6. November 2013; Gesetzesnummer 20000011):
„§ 2 Z 2 des NÖ Parteienfinanzierungsgesetzes 2012, LGBl. 0301–0, ist so auszulegen, dass davon Parteien
gemäß § 2 Z 1 nicht erfasst sind. Eine Förderung nach § 3 schließt eine Förderung nach § 4 aus.“

## Geltungsbeginn

Die §§ 2 bis 4 gelten seit 1. Juli 2012 (Inkrafttreten nach § 9). Die Beträge sind die Grundbeträge
‚zum 1. Juli 2012‘. Nach § 6 erhöhen sie sich wie das Gehalt eines Beamten der Dienstklasse VII,
Gehaltsstufe 1. Die erhöhten Beträge stehen nicht im Gesetz; die Funktionen rechnen nur die Grundbeträge
und geben keine Valorisierung aus.

## Rechtsprechung

Suche im RIS nach dem Titel ‚NÖ Parteienfinanzierungsgesetz‘ (Vwgh, Lvwg, Vfgh): keine Entscheidung.
Die Suche nach einzelnen Paragraphen ist nicht gemacht. Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Eine im Landtag vertretene Partei (§ 2 Z 1) ist keine wahlwerbende Partei nach § 2 Z 2 und bekommt keine
  Förderung nach § 4 (authentische Interpretation; `landtagspartei_keine_foerderung`).
* Eine nicht im Landtag vertretene Partei bekommt nach § 4 Abs 2 den Betrag je gültiger Stimme nur, wenn sie
  mehr als zwei Prozent der abgegebenen gültigen Stimmen erreicht und in mindestens 15 Wahlkreisen einen
  gültigen Wahlvorschlag eingereicht hat (`wahlwerbendGilt_ja_gdw`, `wahlwerbendeFoerderung`).
* Die Schwelle ist ‚mehr als 2 %‘: Bei genau zwei Prozent ist die Antwort `nein` (Beispiel unten).
* Der Anteil einer Landtagspartei am Jahresbetrag (§ 3 Abs 1) ist höchstens der Jahresbetrag
  (`anteil_hoechstens_jahresbetrag`). Das Gesetz rundet nicht; ergibt sich kein ganzer Cent-Betrag,
  ist das Ergebnis `nichtGanzzahlig`.

## Annahmen

* Die Stimmen sind die bei der jeweils letzten Landtagswahl erreichten gültigen Stimmen; die Summe
  ‚gültige Stimmen aller Landtagsparteien‘ ist eine Eingabe.
* ‚Abgegebene gültige Stimmen‘ im Sinne des § 2 Z 2 ist die Summe aller gültigen Stimmen der Wahl.
* Der Prüfbericht nach § 4 Abs 1 ist eine Tatsache (Eingabe, ob er vorliegt und ob er bestätigt, dass die
  Mittel ausschließlich für Wahlwerbung verwendet wurden). Die Prüfung selbst ist nicht modelliert.
* Die Frist des § 4 Abs 1 rechnet `antragRechtzeitigW`; `wahlwerbendeFoerderung` nimmt ihr Ergebnis als Eingabe ‚Antrag
  rechtzeitig‘ (bei offen liegt die Beurteilung beim Aufrufer).
* Ob die Partei im Landtag vertreten ist, ist eine Eingabe (`imLandtag`, ohne Voreinstellung).
* Die Stimmen je Wahlkreis gehen nicht ein; nur die Zahl der Wahlkreise mit gültigem Wahlvorschlag.

## Nicht modelliert

* § 2 Z 1 (im Landtag vertretene Parteien): als Voraussetzung von § 3 nicht eigens geprüft; für § 4 ist es eine Eingabe.
* § 3 Abs 2 (Verteilung des Organisationsbeitrags von 116 432,14 Euro): das Gesetz sagt nicht, wie er auf die
  Parteien verteilt wird; nicht gerechnet.
* § 3 Abs 3 und 4 (Beginn und Ende der Förderung nach Quartalen): nicht modelliert.
* § 5 Abs 1 (Kontrolle durch Wirtschaftsprüfer): Pflicht ohne Betragsregel.
* § 5 Abs 2 (Einstellung bei Auflösung, Weitergewährung an Rechtsnachfolger im bisherigen Umfang, Stimmenschlüssel
  bei Vereinigung): nicht gerechnet; ändert den Betrag nach § 3, die Funktionen gelten nur für eine Partei ohne Nachfolge.
* § 6 (Valorisierung): siehe ‚Geltungsbeginn‘.
* § 7 und § 8 (Spenden, Sponsoring und Inserate): verweisen auf § 6 und § 7 des Bundesgesetzes über die
  Finanzierung politischer Parteien (BGBl. I Nr. 56/2012); dort nicht Gegenstand dieses Moduls.

@nicht-modelliert 20000010/p2/z1: Vertretung im Landtag ist Eingabe `imLandtag`
@nicht-modelliert 20000010/p3/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Beginn und Ende nach Quartalen
@nicht-modelliert 20000010/p3/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Berücksichtigung von Änderungen ab dem Quartalsbeginn
@nicht-modelliert 20000010/p3/abs5/satz3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Neuberechnung der Teilbeträge
@nicht-modelliert 20000010/p4/abs3/satz1: einmalig: die Funktion rechnet die Gesamtsumme, keine Wiederholung

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOePartFinG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist)

/-- Ergebnis der letzten Landtagswahl für eine wahlwerbende Partei (§ 2 Z 2). Alle Felder sind
Tatsachen (Eingaben). -/
structure Wahlergebnis where
  /-- gültige Stimmen der Partei -/
  stimmenPartei : Nat
  /-- abgegebene gültige Stimmen insgesamt -/
  stimmenGesamt : Nat
  /-- Wahlkreise, in denen die Partei einen gültigen Wahlvorschlag eingereicht hat -/
  wahlkreise : Nat
  /-- die Partei ist im Landtag von Niederösterreich vertreten (§ 2 Z 1) -/
  imLandtag : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 2 Z 2. -/
inductive Gilt where
  | ja
  | nein
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 2 Z 2 (`LNO40000064`): wahlwerbende Partei, wenn sie „mehr als 2 %“ der abgegebenen gültigen
Stimmen erreicht (also `100 · Partei > 2 · Gesamt`) und in „mindestens 15 Wahlkreisen“ einen gültigen
Wahlvorschlag eingereicht hat (`15 ≤ Wahlkreise`). Im Landtag vertretene Parteien sind nach der
authentischen Interpretation (`LNO40000073`) nicht erfasst. Mehr Stimmen der Partei als gültige Stimmen insgesamt
ist unmöglich.
    @key 20000010/p2/t1 @key 20000010/p2/z2 @key 20000011/p1@LNO40000073/t1 -/
def wahlwerbendGilt (e : Wahlergebnis) : Gilt :=
  if e.stimmenGesamt < e.stimmenPartei then .unmoeglich
  else if e.imLandtag then .nein
  else if 2 * e.stimmenGesamt < 100 * e.stimmenPartei ∧ 15 ≤ e.wahlkreise then .ja
  else .nein

/-- Ergebnis der Förderung nach § 4 (Wahlwerbung). -/
inductive Ergebnis where
  /-- Grundbetrag zum 1. Juli 2012 in Cent; der geltende Betrag ist nach § 6 angepasst. -/
  | grundbetrag2012 (cent : Nat)
  | keinAnspruch
  | antragVerspaetet
  | antragUnvollstaendig
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 4 Abs 2 (`LNO40000066`): „€ 5,43“ je gültiger Stimme, zum 1. Juli 2012, in Cent. -/
def stimmenBetragCent : Nat := 543

/-- § 4 Abs 1 und 2: Anspruch nur, wenn § 2 Z 2 erfüllt ist (`.ja`). Der Antrag muss „innerhalb von 6 Monaten
ab dem Tag der Landtagswahl“ gestellt sein (Eingabe `antragRechtzeitig`; sonst Anspruchsverlust). Dem Antrag
ist ein Prüfbericht beizulegen, aus dem die ausschließliche Verwendung für die Wahlwerbung hervorgeht
(Eingabe `pruefberichtBestaetigt`: `false`, wenn er fehlt oder das nicht bestätigt; das Modell führt beides als
`antragUnvollstaendig`, die Rechtsfolge nennt das Gesetz nicht). Das Ergebnis ist der Grundbetrag zum
1. Juli 2012 (ohne Valorisierung).
    @key 20000010/p4/abs1/satz1 @key 20000010/p4/abs1/satz2 @key 20000010/p4/abs2 -/
def wahlwerbendeFoerderung (e : Wahlergebnis) (pruefberichtBestaetigt antragRechtzeitig : Bool) : Ergebnis :=
  match wahlwerbendGilt e with
  | .unmoeglich => .unmoeglich
  | .nein => .keinAnspruch
  | .ja =>
    if !antragRechtzeitig then .antragVerspaetet
    else if pruefberichtBestaetigt then .grundbetrag2012 (stimmenBetragCent * e.stimmenPartei)
    else .antragUnvollstaendig

/-- § 3 Abs 1 Satz 1 (`LNO40000065`): „€ 11,16 zum 1. Juli 2012 je Wahlberechtigten“, in Cent,
als Jahresbetrag der Förderung für die Landtagsparteien. Grundbetrag zum 1. Juli 2012 (ohne § 6).
    @key 20000010/p3/abs1/satz1 -/
def grundbetragJahrCent (wahlberechtigte : Nat) : Nat := 1116 * wahlberechtigte

/-- Anteil einer Landtagspartei am Jahresbetrag. -/
inductive Anteil where
  | cent (n : Nat)
  | nichtGanzzahlig
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Satz 2 (`LNO40000065`): Jede Partei erhält den Anteil einer gültigen Stimme am Jahresbetrag,
also `Jahresbetrag · Stimmen / Summe`. Das Gesetz rundet nicht: Ergibt sich kein ganzer Cent-Betrag,
ist das Ergebnis `nichtGanzzahlig` (Rundung nicht geregelt, nicht gerundet). Die Summe ist die Zahl
der gültigen Stimmen aller Landtagsparteien; mehr Stimmen der Partei als die Summe ist unmöglich.
    @key 20000010/p3/abs1/satz2 -/
def anteilCent (gesamtbetrag stimmen summe : Nat) : Anteil :=
  if summe = 0 ∨ summe < stimmen then .unmoeglich
  else if (gesamtbetrag * stimmen) % summe = 0 then .cent (gesamtbetrag * stimmen / summe)
  else .nichtGanzzahlig

/-- § 3 Abs 2 (`LNO40000065`): jährlicher Beitrag zum Organisationsaufwand aller Landtagsparteien, 116.432,14 Euro zum
1. Juli 2012, in Cent. Wie er auf die Parteien verteilt wird, sagt der Absatz nicht.
    @key 20000010/p3/abs2 -/
def organisationsbeitragCent : Nat := 11643214

/-- § 3 Abs 5 Satz 1 und 2: vierteljährliche Teilbeträge. Ergebnis: (erster Teilbetrag, jeder weitere); geht der Jahresbetrag
nicht durch vier auf, wird der Rest beim ersten Teilbetrag ausgeglichen.
    @key 20000010/p3/abs5/satz1 @key 20000010/p3/abs5/satz2 -/
def vierteljahresbetraege (jahresbetragCent : Nat) : Nat × Nat :=
  (jahresbetragCent / 4 + jahresbetragCent % 4, jahresbetragCent / 4)

/-- § 4 Abs 1 Satz 3: Ist der Antrag am Tag `antrag` rechtzeitig, innerhalb von sechs Monaten ab dem Tag der Landtagswahl? Bei
Fristende an einem arbeitsfreien Tag offen zwischen den Verschiebungsregeln. Vor dem 1. Juli 2012 `offen`.
    @key 20000010/p4/abs1/satz3 -/
def antragRechtzeitigW (wahltag antrag : Datum) : Wertung :=
  if Datum.lt wahltag ⟨2012, 7, 1⟩ then offen else antragsfrist wahltag (Datum.plusMonate wahltag 6) antrag

/-- § 4 Abs 3 Satz 2: Ist die Überweisung am Tag `zahlung` noch innerhalb von drei Monaten ab dem Vorliegen sämtlicher
Voraussetzungen (`vollstaendig`)?
    @key 20000010/p4/abs3/satz2 -/
def zahlungRechtzeitig (vollstaendig zahlung : Datum) : Wertung :=
  if Datum.lt vollstaendig ⟨2012, 7, 1⟩ then offen else behoerdenfrist vollstaendig (Datum.plusMonate vollstaendig 3) zahlung

/-- Sechs Monate ab der Wahl am 29. 1. 2023 (Sonntag): 29. 7. 2023 ist ein Samstag, das Ende rückt auf Montag, 31. 7. -/
theorem noe_partfing_antrag_sechs_monate :
    antragRechtzeitigW ⟨2023, 1, 29⟩ ⟨2023, 7, 28⟩ = ja ∧ antragRechtzeitigW ⟨2023, 1, 29⟩ ⟨2023, 8, 1⟩ = nein ∧
    antragRechtzeitigW ⟨2012, 6, 30⟩ ⟨2012, 7, 1⟩ = offen := by decide +kernel

theorem noe_partfing_zahlung_und_raten :
    zahlungRechtzeitig ⟨2023, 3, 2⟩ ⟨2023, 6, 2⟩ = ja ∧ zahlungRechtzeitig ⟨2023, 3, 2⟩ ⟨2023, 6, 6⟩ = nein ∧
    zahlungRechtzeitig ⟨2012, 6, 30⟩ ⟨2012, 7, 1⟩ = offen ∧
    vierteljahresbetraege organisationsbeitragCent = (2910805, 2910803) := by decide +kernel

/-- Am 1. Juli 2012 selbst rechnet das Modul schon. -/
example : antragRechtzeitigW ⟨2012, 7, 1⟩ ⟨2012, 8, 1⟩ = ja ∧ zahlungRechtzeitig ⟨2012, 7, 1⟩ ⟨2012, 8, 1⟩ = ja := by
  decide +kernel

/-- Der Anteil einer Partei ist höchstens der Jahresbetrag, wenn ihre Stimmen höchstens die Summe sind. -/
theorem anteil_hoechstens_jahresbetrag (j s t n : Nat) (h : anteilCent j s t = .cent n) :
    n ≤ j := by
  unfold anteilCent at h
  split at h
  · contradiction
  · rename_i h0
    split at h
    · injection h with hn
      subst hn
      have hs : s ≤ t := by omega
      have hm : j * s ≤ t * j := by
        rw [Nat.mul_comm t j]
        exact Nat.mul_le_mul_left j hs
      exact Nat.div_le_of_le_mul hm
    · contradiction

/-- Ausgewiesen (entfaltet die Definition): wahlwerbend ist genau, wer nicht im Landtag vertreten ist, mehr als
zwei Prozent und mindestens 15 Wahlkreise hat (bei möglichen Stimmenzahlen). -/
theorem wahlwerbendGilt_ja_gdw (e : Wahlergebnis) :
    wahlwerbendGilt e = .ja ↔ e.stimmenPartei ≤ e.stimmenGesamt ∧ e.imLandtag = false ∧
      2 * e.stimmenGesamt < 100 * e.stimmenPartei ∧ 15 ≤ e.wahlkreise := by
  unfold wahlwerbendGilt
  by_cases h1 : e.stimmenGesamt < e.stimmenPartei
  · simp [h1]
    omega
  · cases h2 : e.imLandtag
    · by_cases h3 : 2 * e.stimmenGesamt < 100 * e.stimmenPartei ∧ 15 ≤ e.wahlkreise
      · simp [h1, h3]; omega
      · simp [h1, h3]
    · simp [h1]

/-- Eine im Landtag vertretene Partei bekommt nach § 4 nie einen Betrag (authentische Interpretation). -/
theorem landtagspartei_keine_foerderung (e : Wahlergebnis) (b a : Bool) (n : Nat) (h : e.imLandtag = true) :
    wahlwerbendeFoerderung e b a ≠ .grundbetrag2012 n := by
  unfold wahlwerbendeFoerderung wahlwerbendGilt
  by_cases h1 : e.stimmenGesamt < e.stimmenPartei
  · simp [h1]
  · simp [h1, h]

example : wahlwerbendGilt ⟨2000, 100000, 15, false⟩ = .nein := by decide
example : wahlwerbendGilt ⟨2001, 100000, 15, false⟩ = .ja := by decide
example : wahlwerbendGilt ⟨3000, 100000, 14, false⟩ = .nein := by decide
example : wahlwerbendGilt ⟨3000, 100000, 15, true⟩ = .nein := by decide
example : wahlwerbendGilt ⟨100001, 100000, 15, false⟩ = .unmoeglich := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15, false⟩ true true = .grundbetrag2012 1629000 := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15, true⟩ true true = .keinAnspruch := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15, false⟩ false true = .antragUnvollstaendig := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15, false⟩ true false = .antragVerspaetet := by decide
example : wahlwerbendeFoerderung ⟨2000, 100000, 15, false⟩ true true = .keinAnspruch := by decide
example : grundbetragJahrCent 100000 = 111600000 := by decide
example : anteilCent 111600000 3000 100000 = .cent 3348000 := by decide
example : anteilCent 1116000 1 7 = .nichtGanzzahlig := by decide
example : anteilCent 1116000 300 1000 = .cent 334800 := by decide
example : anteilCent 100 5 3 = .unmoeglich := by decide

end AustrianLawLean.NOePartFinG
